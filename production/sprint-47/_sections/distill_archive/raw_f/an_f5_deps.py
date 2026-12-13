# -*- coding: utf-8 -*-
"""S47・票F・F5 步 5：依赖面（特效怎么挂到角色身上＝bundle 级 PPtr 依赖图・不是命名猜测）。
盘上事实：每个 bundle 的 SerializedFile 里都有一个 class 142（`AssetBundle`）物件・其
`m_AssetBundleName`／`m_Dependencies`／`m_Container` 三个字段就是「本包身份＋依赖了谁的 CAB＋
装了多少个资产・各自源路径」・所以挂载关系可全量硬解・⛔ 靠目录同名推断。

    python an_f5_deps.py --mode index   [--budget 1200] → f5_cabindex.jsonl （7056 册：路径→组→CAB 名・只解 blockInfo）
    python an_f5_deps.py --mode deps    [--budget 900]  → f5_deps.jsonl     （特效 3943 ＋ unit 533 的 142 物件三字段）
    python an_f5_deps.py --mode join                    → f5_dep_graph.json  （组×组依赖矩阵・⛔ 需要重扫）

纪律：纯标准库・只读源件・⛔ 写 _distill_raw・⛔ 解像素・CAB 名只作内部标识不落交付面。"""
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
O_IDX = os.path.join(HERE, "f5_cabindex.jsonl")
O_DEP = os.path.join(HERE, "f5_deps.jsonl")
O_G = os.path.join(HERE, "f5_dep_graph.json")
PRE = "assets/aa/Android/"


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


def group_of(path):
    r = path[len(PRE):]
    return r.split("_assets_")[0] if "_assets_" in r else "(flat)"


def s(v):
    return v[1] if isinstance(v, tuple) and v[0] == "string" else ""


def lst(v):
    """walk 出来的 array → 值列表（tuple ('array', n, items)）。"""
    if isinstance(v, tuple) and len(v) == 3 and v[0] == "array":
        return v[2]
    if isinstance(v, (list, tuple)):
        return list(v)
    return []


def mode_index(zf, budget):
    t0 = time.time()
    n = nerr = 0
    out = open(O_IDX, "w", encoding="utf-8", newline="\n")
    for i in zf.infolist():
        if not (i.filename.startswith(PRE) and i.filename.lower().endswith(".bundle")):
            continue
        if time.time() - t0 > budget:
            break
        try:
            data = zf.read(i.filename)
            hdr = pe.parse_bundle(data)
            bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]],
                                   hdr["ubs"], hdr["comp"])
            _blocks, files = pe.parse_blocks_info(bi)
            cabs = [f[3] for f in files if f[3].startswith("CAB-")]
        except Exception as ex:
            out.write(json.dumps({"path": i.filename, "err": "%s:%s" % (type(ex).__name__,
                                                                       str(ex)[:80])},
                                 ensure_ascii=False) + "\n")
            nerr += 1
            continue
        out.write(json.dumps({"path": i.filename, "group": group_of(i.filename),
                              "bytes": i.file_size, "cabs": cabs}, ensure_ascii=False) + "\n")
        n += 1
        if n % 1000 == 0:
            print("[index %d] %.0fs err=%d" % (n, time.time() - t0, nerr), flush=True)
    out.close()
    print("index bundles=%d err=%d in %.0fs -> %s" % (n, nerr, time.time() - t0, O_IDX))


def mode_deps(zf, budget):
    """142 物件三字段・特效族全量＋unit 族全量（unit 侧用来验「反向依赖」是否存在）。"""
    targets = [(r["path"], r["group"], r["addr"], "fx") for r in rows(ADDR)]
    for core, entry in sorted(pe.list_unit_bundles(zf).items()):
        targets.append((entry, "unit-family", core, "unit"))
    t0 = time.time()
    n = nerr = 0
    out = open(O_DEP, "w", encoding="utf-8", newline="\n")
    for path, grp, addr, fam in targets:
        if time.time() - t0 > budget:
            break
        try:
            data, table, files, cab, sf = mt.open_cab(zf, path)
            ab = None
            for o in sf["objects"]:
                if sf["types"][o["type_id"]]["class_id"] == 142:
                    ab = mt.read_obj(cab, sf, o)
                    break
            if ab is None:
                raise ValueError("no AssetBundle object")
        except Exception as ex:
            out.write(json.dumps({"path": path, "group": grp, "addr": addr, "fam": fam,
                                  "err": "%s:%s" % (type(ex).__name__, str(ex)[:80])},
                                 ensure_ascii=False) + "\n")
            nerr += 1
            continue
        bn = deps = cont = None
        for k, v in ab.items():
            if k.endswith(":m_AssetBundleName"):
                bn = s(v)
            elif k.endswith(":m_Dependencies"):
                deps = [s(x) for x in lst(v)]
            elif k.endswith(":m_Container"):
                items = lst(v)
                names = []
                for it in items:
                    if not isinstance(it, dict):
                        continue
                    kk = list(it.keys())
                    nm = s(it[kk[0]]) if kk else ""
                    if nm:
                        names.append(nm)
                exts = collections.Counter(os.path.splitext(x)[1].lower() or "(noext)"
                                           for x in names)
                cont = {"n": len(items), "n_named": len(names),
                        "ext": exts.most_common(6), "names": names[:40]}
        rec = {"path": path, "group": grp, "addr": addr, "fam": fam, "bundle_name": bn,
               "deps": deps or [], "ndeps": len(deps or []), "container": cont}
        out.write(json.dumps(rec, ensure_ascii=False) + "\n")
        n += 1
        if n % 400 == 0:
            print("[deps %d] %.0fs err=%d" % (n, time.time() - t0, nerr), flush=True)
    out.close()
    print("deps rows=%d err=%d in %.0fs -> %s" % (n, nerr, time.time() - t0, O_DEP))


def mode_join():
    cab2 = {}
    for r in rows(O_IDX):
        for c in r.get("cabs", []):
            cab2[c.lower()] = {"path": r["path"], "group": r.get("group"),
                               "bytes": r.get("bytes")}
    dep = rows(O_DEP)
    matrix = collections.defaultdict(collections.Counter)
    stats = collections.defaultdict(lambda: {"rows": 0, "zero_dep": 0, "dep_total": 0,
                                             "unresolved": 0, "assets": 0, "err": 0})
    resolved_names = collections.Counter()
    for r in dep:
        st = stats[r["group"]]
        if r.get("err"):
            st["err"] += 1
            continue
        st["rows"] += 1
        st["dep_total"] += r["ndeps"]
        st["zero_dep"] += 1 if r["ndeps"] == 0 else 0
        st["assets"] += (r.get("container") or {}).get("n", 0)
        for d in r["deps"]:
            hit = cab2.get(str(d).lower())
            if not hit:
                st["unresolved"] += 1
                continue
            matrix[r["group"]][hit["group"]] += 1
            resolved_names[hit["group"]] += 1
    out = {"cab_index": len(cab2), "dep_rows": len(dep),
           "per_source": {g: v for g, v in sorted(stats.items())},
           "matrix": {g: dict(c.most_common(12)) for g, c in matrix.items()}}
    json.dump(out, open(O_G, "w", encoding="utf-8", newline="\n"),
              ensure_ascii=False, indent=1)
    print("-> %s (cab=%d rows=%d)" % (O_G, len(cab2), len(dep)))
    for g, c in matrix.items():
        print("%-40s -> %s" % (g, ", ".join("%s×%d" % (k, v) for k, v in c.most_common(6))))


def main():
    av = sys.argv
    mode = av[av.index("--mode") + 1] if "--mode" in av else "index"
    budget = float(av[av.index("--budget") + 1]) if "--budget" in av else 1200.0
    if mode == "join":
        mode_join()
        return
    zf = zipfile.ZipFile(pe.APK, "r")
    (mode_index if mode == "index" else mode_deps)(zf, budget)
    zf.close()


if __name__ == "__main__":
    main()
