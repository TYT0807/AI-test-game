# -*- coding: utf-8 -*-
"""S47・票F・F5 步 6：MonoBehaviour 字段面（特效参数・帧数档・驱动类・全从 TypeTree 现读）。
路线：每册先把 class 115（MonoScript）的 `m_ClassName` 建成 path_id→脚本名表・再走 class 114
物件・**按 PPtr 指向哪条 MonoScript 认脚本**（本包 MonoBehaviour 的 `m_Script` 字段名是
CommonString 索引・读不出字面名）・只留名录内脚本・落**一级字段**（标量原值・数组只记长度・
PPtr 只记 fileID/pathID）。单字段包装结构（LayerMask／UnityEvent 等）由本件内的 walk 补丁接住・
⛔ 动票E 正典件。这样「序列帧特效几帧・每帧多快」是读出来的・
⛔ 用帧图硬猜・⛔ 凭字段名印象填值。

    python an_f5_mono.py [--budget 900] [--watch SpriteFrameAnim,GraphicEffect] [--unit]
产物：`f5_mono.jsonl`（逐物件）・`f5_mono_census.json`（脚本→字段名录＋帧数/速度档）。"""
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

# 票E 的 walk() 只认「≥2 子节点」的 struct・本包 MonoBehaviour 里有**单字段包装结构**
# （LayerMask／UnityEvent`1／KerningTable／managed ref）会抛 unhandled node・
# 这里在本件内存里补一条分支（⛔ 改 blade5_motion 的票E 正典件）・仍逐对象对账 consumed。
_base_walk = mt.walk


def walk1(node, buf, pos, endian, depth=0):
    ch = node.get("children") or []
    if len(ch) == 1 and mt._arr_marker(node) is None:
        c = ch[0]
        v, pos = walk1(c, buf, pos, endian, depth + 1)
        if node["meta_flag"] & 0x4000:
            pos = mt._align(pos)
        return {"1:%s" % mt.name_of(c): v}, pos
    return _base_walk(node, buf, pos, endian, depth)


mt.walk = walk1

ADDR = os.path.join(HERE, "f5_addr.jsonl")
O_M = os.path.join(HERE, "f5_mono.jsonl")
O_C = os.path.join(HERE, "f5_mono_census.json")
WATCH_DEFAULT = ["SpriteFrameAnim", "GraphicEffect", "CompositeGraphicEffect",
                 "LineRendererGraphicEffect", "RandomPickGameObject", "GrabOpaqueTexture",
                 "LevelRootScaleTool", "TransformShadow", "NetworkSprite", "ParticleEx_Audio",
                 "SpriteAnimPackage"]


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


def sval(v):
    """标量归一・数值一律同时落 int 与 float 两个读数并保留票E 走位器的原始标签：
    `('num', i, f, tag)`・tag ∈ `v1 v2 v4 f4 v8 f8`（`f*`＝TypeTree 叶类型名内联可读且是
    float/double・本包实测**叶类型名全是 CommonString 索引・永不出现 `f*`**）・
    所以 int/float 只能按位形态判（见 `view()`）・⛔ 只取一个读数当真值。"""
    if isinstance(v, tuple):
        t = v[0]
        if t == "v4":
            return ("num", v[1], v[2], t)
        if t == "f4":
            return ("num", v[2], v[1], t)
        if t == "v8":
            return ("num", v[1], v[2], t)
        if t == "f8":
            return ("num", v[2], v[1], t)
        if t == "v1":
            return ("num", v[2], None, t)
        if t == "v2":
            return ("num", v[1], None, t)
        if t == "string":
            return v[1]
        if t in ("array", "array-scalar", "bytes"):
            return ("len", v[1])
        return t
    if isinstance(v, dict):
        return ("dict", len(v))
    return None


def _tagstr(vv):
    if isinstance(vv, tuple):
        return ("shape", vv[0])
    if isinstance(vv, dict):
        return ("shape", "dict%d" % len(vv))
    return ("shape", type(vv).__name__)


def view(name, ivs, fvs, tags=()):
    """一个字段在该脚本内的读数判读：票E 标签里有 `f*`＝TypeTree 自己说是浮点・直接采信；
    否则按位形态：float 位形态（有限・量级合理）且 int 值全部 > 2**20 → float・其余按 int。"""
    if any(t in ("f4", "f8") for t in tags):
        return "float(tree)"
    big = [x for x in fvs if isinstance(x, float) and x == x and abs(x) < 1e12]
    far = [x for x in ivs if isinstance(x, int) and abs(x) > (1 << 20)]
    if big and ivs and len(far) == len(ivs):
        return "float(bits)"
    return "int"


def flatten(d):
    out = {}
    for k, v in d.items():
        nm = k.split(":", 1)[-1]
        if nm.startswith("<"):
            nm = "_" + nm.strip("<>")
        out[nm] = v
    return out


def pptr(v):
    if isinstance(v, dict):
        f = {}
        for k, x in v.items():
            y = sval(x)
            if isinstance(y, tuple) and y and y[0] == "num":
                y = y[1]
            f[k.split(":", 1)[-1]] = y
        if "m_PathID" in f and "m_FileID" in f:
            return (f["m_FileID"], f["m_PathID"])
    return None


def scan_bundle(cab, sf, watch):
    """→ ([(脚本名, 一级字段表)], 本册全部 114 物件的脚本名计数)・脚本名靠本册 MonoScript 物件的
    path_id 反查。⛔ 靠字段名印象或顺序硬填。"""
    nm, ms_pid = {}, set()
    any_cnt = collections.Counter()
    for o in sf["objects"]:
        if sf["types"][o["type_id"]]["class_id"] != 115:
            continue
        ms_pid.add(o["path_id"])
        try:
            d = flatten(mt.read_obj(cab, sf, o))
        except Exception:
            continue
        cn = d.get("m_ClassName")
        nm[o["path_id"]] = (cn[1] if isinstance(cn, tuple) and cn and cn[0] == "string" else "?")
    got = []
    for o in sf["objects"]:
        if sf["types"][o["type_id"]]["class_id"] != 114:
            continue
        try:
            d = flatten(mt.read_obj(cab, sf, o))
        except Exception as ex:
            got.append(("?walk", {"_err": "%s:%s" % (type(ex).__name__, str(ex)[:60])}))
            any_cnt["?walk"] += 1
            continue
        sn = None
        for v in d.values():
            p = pptr(v)
            if p and p[1] in ms_pid:
                sn = nm.get(p[1])
                break
        any_cnt[sn or "?noscript"] += 1
        if sn is None or (watch and sn not in watch):
            continue
        flat = {}
        for k, v in d.items():
            if k == "m_Script":
                continue
            p = pptr(v)
            if p:
                flat[k] = ("pptr", p[0], p[1])
            elif isinstance(v, tuple) and v[0] == "array" and all(pptr(x) for x in v[2] if x is not None) \
                    and v[2] and isinstance(v[2][0], dict):
                flat[k] = ("pptrarr", v[1], [pptr(x)[1] for x in v[2]])
            else:
                sv = sval(v)
                flat[k] = sv
                if isinstance(sv, tuple) and sv and sv[0] == "dict" and isinstance(v, dict):
                    for kk, vv in v.items():
                        y = sval(vv)
                        sub = "%s.%s" % (k, kk.split(":", 1)[-1])
                        if isinstance(y, tuple) and y and y[0] in ("num", "len"):
                            flat[sub] = y
                        elif isinstance(y, str):
                            flat[sub] = y
                        else:
                            flat[sub + ".__shape__"] = _tagstr(vv)
        got.append((sn, flat))
    return got, any_cnt


def main():
    av = sys.argv
    watch = set(WATCH_DEFAULT)
    if "--watch" in av:
        watch = set(x for x in av[av.index("--watch") + 1].split(",") if x)
    budget = float(av[av.index("--budget") + 1]) if "--budget" in av else 900.0
    todo = [("fx", r["path"], r["group"], r["addr"]) for r in rows(ADDR)]
    if "--unit" in av:
        zf0 = zipfile.ZipFile(pe.APK, "r")
        todo += [("unit", e, "unit-family", c) for c, e in sorted(pe.list_unit_bundles(zf0).items())]
        zf0.close()
    zf = zipfile.ZipFile(pe.APK, "r")
    t0 = time.time()
    out = open(O_M, "w", encoding="utf-8", newline="\n")
    per = collections.defaultdict(lambda: collections.defaultdict(collections.Counter))
    arr = collections.defaultdict(lambda: collections.defaultdict(list))
    scal = collections.defaultdict(lambda: collections.defaultdict(collections.Counter))
    nums = collections.defaultdict(lambda: collections.defaultdict(
        lambda: {"i": [], "f": [], "t": []}))
    scr_any = collections.defaultdict(collections.Counter)
    n = nerr = 0
    trunc = False
    for fam, path, grp, addr in todo:
        if time.time() - t0 > budget:
            trunc = True
            break
        try:
            data, table, files, cab, sf = mt.open_cab(zf, path)
            got, any_cnt = scan_bundle(cab, sf, watch)
        except Exception as ex:
            nerr += 1
            continue
        scr_any[fam] += any_cnt
        for sn, flat in got:
            out.write(json.dumps({"fam": fam, "group": grp, "addr": addr, "script": sn,
                                 "fields": {k: (v if not isinstance(v, tuple) else
                                                [x for x in v])
                                            for k, v in flat.items()}},
                                 ensure_ascii=False, default=str) + "\n")
            n += 1
            for k, v in flat.items():
                per[sn][k]["__present__"] += 1
                if isinstance(v, tuple) and v and v[0] == "pptrarr":
                    arr[sn][k + "__len"].append(v[1])
                elif isinstance(v, tuple) and v and v[0] in ("len",):
                    arr[sn][k + "__len"].append(v[1])
                elif isinstance(v, tuple) and v and v[0] == "pptr":
                    per[sn][k]["nonzero_fileID" if v[1] else "fileID0"] += 1
                elif isinstance(v, tuple) and v and v[0] == "shape":
                    per[sn][k][v[1]] += 1
                elif isinstance(v, tuple) and v and v[0] == "num":
                    if v[1] is not None:
                        nums[sn][k]["i"].append(v[1])
                    if isinstance(v[2], (int, float)):
                        nums[sn][k]["f"].append(v[2])
                    nums[sn][k]["t"].append(v[3])
                elif isinstance(v, (int, float, str)):
                    scal[sn][k][v] += 1
        if n % 500 == 0:
            print("[mono %d objs] %.0fs err=%d" % (n, time.time() - t0, nerr), flush=True)
    out.close()
    zf.close()

    def q(v, p):
        if not v:
            return None
        v = sorted(v)
        return v[min(len(v) - 1, int(round(p * (len(v) - 1))))]
    def dist(vals):
        if not vals:
            return None
        return {"n": len(vals), "p10": q(vals, .1), "p50": q(vals, .5), "p90": q(vals, .9),
                "min": min(vals), "max": max(vals), "uniq": len(set(vals)),
                "nz_n": sum(1 for x in vals if x), "nz_uniq": len(set(x for x in vals if x)),
                "top": collections.Counter(vals).most_common(8)}

    objs = collections.Counter()
    objs_fam = collections.Counter()
    for l in open(O_M, encoding="utf-8"):
        try:
            r = json.loads(l)
            objs[r["script"]] += 1
            objs_fam[(r["script"], r["fam"])] += 1
        except Exception:
            pass
    cen = {"objects": n, "errors": nerr, "truncated": trunc,
           "seconds": round(time.time() - t0, 1), "watch": sorted(watch), "scripts": {},
           "all_scripts_by_family": {f: {"mono_behaviour_objs": sum(c.values()),
                                         "script_uniq": len(c),
                                         "top": c.most_common(30),
                                         "all_names": sorted(c)}
                                     for f, c in scr_any.items()}}
    for sn in per:
        cen["scripts"][sn] = {
            "objs": objs.get(sn, 0),
            "objs_by_family": {f: objs_fam.get((sn, f), 0) for f in scr_any},
            "fields": {k: dict(v) for k, v in sorted(per[sn].items())},
            "array_len": {k: {"n": len(v), "p10": q(v, .1), "p50": q(v, .5), "p90": q(v, .9),
                              "max": max(v), "min": min(v), "uniq": len(set(v)),
                              "hist": sorted(collections.Counter(v).items())[:24]}
                          for k, v in arr[sn].items()}}
        cen["scripts"][sn]["scalar_top"] = {k: v.most_common(10) for k, v in scal[sn].items()}
        cen["scripts"][sn]["num_fields"] = {}
        for k, dd in sorted(nums[sn].items()):
            vd = view(k, dd["i"], dd["f"], dd["t"])
            sel = dd["f"] if vd.startswith("float") else dd["i"]
            cen["scripts"][sn]["num_fields"][k] = {
                "view": vd, "tags": collections.Counter(dd["t"]).most_common(),
                "sel": dist(sel), "int": dist(dd["i"]), "float": dist(dd["f"]),
                "tags": collections.Counter(dd["t"]).most_common()}
    cen["num_tags_all"] = collections.Counter(
        t for sn in nums for dd in nums[sn].values() for t in dd["t"]).most_common()
    json.dump(cen, open(O_C, "w", encoding="utf-8", newline="\n"), ensure_ascii=False, indent=1)
    print("mono objs=%d err=%d truncated=%s in %.0fs -> %s / %s"
          % (n, nerr, trunc, time.time() - t0, O_M, O_C))
    for f, c in cen["all_scripts_by_family"].items():
        print("  fam %-5s 114objs=%d uniq_scripts=%d top=%s"
              % (f, c["mono_behaviour_objs"], c["script_uniq"], c["top"][:8]))
    for sn, v in cen["scripts"].items():
        al = {k: (d["p50"], d["p90"], d["max"]) for k, d in v["array_len"].items()}
        nf = {k: (d["view"], d["sel"]["p10"], d["sel"]["p50"], d["sel"]["p90"], d["sel"]["max"],
                  d["sel"]["uniq"]) if d["sel"] else (d["view"], None)
              for k, d in v["num_fields"].items()}
        print("  %-28s fams=%s arr=%s" % (sn, v["objs_by_family"], al))
        print("      num p10/p50/p90/max/uniq: %s" % nf)


if __name__ == "__main__":
    main()
