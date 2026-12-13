# -*- coding: utf-8 -*-
"""S47・票F・F5 步 2：特效族 bundle 的类面扫描（结构为主・时间盒・⛔ 全量硬解像素）。
口径＝`f5_addr.jsonl` 里的 3943 件（组名×册数由 `an_f5_groups.py` 定）・逐件只做
bundle 头 → blocks → CAB SerializedFile → **对象表 class_id 直方图**（不 walk 像素）・
类名一律从盘上现取（root 名可读则记名・不可读只留 id・⛔ 凭记忆贴类名表）。
用法：python an_f5_scan.py --probe 6      ＝只打印前 6 件的 (class_id, root 名) 对照
      python an_f5_scan.py [--budget 600]  ＝全量类面扫描（超时即截断并如实记 truncated）
产物：f5_scan.jsonl（逐件）・f5_class_census.json（聚合）・f5_probe.txt（对照）"""
import collections
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
import an_source as an  # noqa: E402

an.check()
pe = an.apply()
import b5m_typetree as mt  # noqa: E402

ADDR = os.path.join(HERE, "f5_addr.jsonl")
OUT = os.path.join(HERE, "f5_scan.jsonl")
OUTC = os.path.join(HERE, "f5_class_census.json")
OUTP = os.path.join(HERE, "f5_probe.txt")


def rows(p):
    out = []
    if not os.path.exists(p):
        return out
    for ln in open(p, encoding="utf-8"):
        ln = ln.strip()
        if ln:
            try:
                out.append(json.loads(ln))
            except Exception:
                pass
    return out


def tname(t):
    """类型名・盘上现取：v22 的 TypeTree root 节点把**类名**放在 `type` 字段里（`name`
    走 CommonString 索引・本包不可全局解・故只认 inline 形态）・拿不到就只留 `#class_id`・
    ⛔ 凭记忆贴类名表（这张对照表本身就是本轮的产物・见 f5_class_census.json 的 id_to_name）."""
    nd = t.get("node") or {}
    for key in ("type", "name"):
        v = nd.get(key)
        if isinstance(v, (list, tuple)) and len(v) == 2 and v[0] == "inline" \
                and isinstance(v[1], str) and v[1]:
            return v[1]
    try:
        nm = pe.name_of(nd)
    except Exception:
        nm = ""
    if nm and not nm.startswith("<"):
        return nm
    return "#%d" % t["class_id"]


def probe(zf, addrs, n=6):
    """每 group 取首件・最多 n 件・看类名可解度与脚本名形态。"""
    seen, pick = set(), []
    for r in addrs:
        if r["group"] in seen:
            continue
        seen.add(r["group"])
        pick.append(r)
        if len(pick) >= n:
            break
    L = []
    for r in pick:
        try:
            data, table, files, cab, sf = mt.open_cab(zf, r["path"])
        except Exception as ex:
            L.append("%s ERR %s:%s" % (r["addr"], type(ex).__name__, str(ex)[:80]))
            continue
        cnt = collections.Counter()
        for o in sf["objects"]:
            t = sf["types"][o["type_id"]]
            cnt[(t["class_id"], tname(t))] += 1
        L.append("%s  obj=%d  ver=%s" % (r["addr"], len(sf["objects"]), sf["version"]))
        for (cid, nm), k in cnt.most_common():
            L.append("      %-4d %-28s x%d" % (cid, nm, k))
    txt = "\n".join(L) + "\n"
    open(OUTP, "w", encoding="utf-8", newline="\n").write(txt)
    print(txt)


def str_of(v):
    if isinstance(v, tuple) and len(v) == 2 and v[0] == "string":
        return v[1]
    return ""


def fname(c):
    """TypeTree 子节点的字段名・inline 才认（common 索引形态本包不可全局解）。"""
    v = c.get("name")
    if isinstance(v, (list, tuple)) and len(v) == 2 and v[0] == "inline" and isinstance(v[1], str):
        return v[1]
    return "?"


def fnames(nd, cap=14):
    return [fname(c) for c in (nd.get("children") or [])][:cap]


def scripts(cab, sf, cap=24):
    """MonoScript（class 115）物件の m_ClassName／m_AssemblyName を盘上から・名は切り詰めない。"""
    out = []
    for o in sf["objects"]:
        if sf["types"][o["type_id"]]["class_id"] != 115:
            continue
        try:
            d = mt.read_obj(cab, sf, o)
        except Exception:
            out.append("?")
            continue
        cn = an_ = ""
        for k, v in d.items():
            if k.endswith(":m_ClassName"):
                cn = str_of(v)
            elif k.endswith(":m_AssemblyName"):
                an_ = str_of(v)
        out.append("%s|%s" % (cn, an_))
        if len(out) >= cap:
            break
    return out


def scan(zf, addrs, budget=600.0):
    t0 = time.time()
    fh = open(OUT, "w", encoding="utf-8", newline="\n")
    gstat = collections.defaultdict(lambda: {"bundles": 0, "bytes": 0, "objs": 0,
                                             "err": 0, "cls": collections.Counter(),
                                             "scr": collections.Counter()})
    idname = collections.defaultdict(collections.Counter)
    idsig = collections.defaultdict(collections.Counter)
    n = nerr = 0
    truncated = False
    for r in addrs:
        if time.time() - t0 > budget:
            truncated = True
            break
        try:
            data, table, files, cab, sf = mt.open_cab(zf, r["path"])
        except Exception as ex:
            fh.write(json.dumps({"addr": r["addr"], "group": r["group"],
                                 "err": "%s:%s" % (type(ex).__name__, str(ex)[:90])},
                                ensure_ascii=False) + "\n")
            nerr += 1
            gstat[r["group"]]["err"] += 1
            continue
        cnt = collections.Counter()
        names = [tname(t) for t in sf["types"]]
        for i, t in enumerate(sf["types"]):
            if names[i].startswith("#"):
                idsig[t["class_id"]][",".join(fnames(t.get("node") or {}))] += 1
        for o in sf["objects"]:
            cid = sf["types"][o["type_id"]]["class_id"]
            cnt["%d|%s" % (cid, names[o["type_id"]])] += 1
            idname[cid][names[o["type_id"]]] += 1
        scr = scripts(cab, sf)
        rec = {"addr": r["addr"], "group": r["group"], "ext": r["ext"],
               "bytes": r["bytes"], "ver": sf["version"], "nobj": len(sf["objects"]),
               "ntype": len(sf["types"]), "cls": dict(cnt), "scripts": scr}
        fh.write(json.dumps(rec, ensure_ascii=False) + "\n")
        g = gstat[r["group"]]
        g["bundles"] += 1
        g["bytes"] += r["bytes"]
        g["objs"] += len(sf["objects"])
        n += 1
        for k, v in cnt.items():
            g["cls"][k] += v
        for s in scr:
            g["scr"][s] += 1
        if n % 250 == 0:
            print("[%d scanned] %.0fs err=%d" % (n, time.time() - t0, nerr), flush=True)
    fh.close()
    out = {"scanned": n, "errors": nerr, "truncated": truncated,
           "seconds": round(time.time() - t0, 1),
           "id_to_name": {str(k): v.most_common(3) for k, v in sorted(idname.items())},
           "id_field_sig": {str(k): v.most_common(2) for k, v in sorted(idsig.items())},
           "groups": {g: {"bundles": v["bundles"], "bytes": v["bytes"], "objs": v["objs"],
                          "err": v["err"], "cls_top": v["cls"].most_common(30),
                          "scripts_top": v["scr"].most_common(40), "scripts_uniq": len(v["scr"])}
                      for g, v in sorted(gstat.items(), key=lambda x: -x[1]["bundles"])}}
    json.dump(out, open(OUTC, "w", encoding="utf-8", newline="\n"),
              ensure_ascii=False, indent=1)
    print("scanned=%d err=%d truncated=%s in %.0fs -> %s / %s"
          % (n, nerr, truncated, time.time() - t0, OUT, OUTC))


def main():
    addrs = rows(ADDR)
    zf = zipfile.ZipFile(pe.APK, "r")
    av = sys.argv
    if "--probe" in av:
        probe(zf, addrs, int(av[av.index("--probe") + 1]))
    else:
        b = float(av[av.index("--budget") + 1]) if "--budget" in av else 600.0
        scan(zf, addrs, b)
    zf.close()


if __name__ == "__main__":
    main()
