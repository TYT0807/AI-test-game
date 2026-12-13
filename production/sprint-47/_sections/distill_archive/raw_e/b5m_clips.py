# -*- coding: utf-8 -*-
"""S47・票E ①②④：全量提取 SpriteAnimPackage（MonoBehaviour 114）＝动作册。
每条 clip 一行：{core, pkg, clip, n_frames, pids, 其它标量字段}。
产物：b5m_clips.jsonl（逐 clip）・b5m_clip_fields.json（unit 结构众数・证 ④ 帧率字段有无）。
只读 APK・零执行。"""
import collections
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for _p in (HERE, os.path.join(HERE, "..", "phase3")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import phase3_extract as pe  # noqa: E402
import b5m_typetree as mt  # noqa: E402

F_CLIP = os.path.join(HERE, "b5m_clips.jsonl")
F_FLD = os.path.join(HERE, "b5m_clip_fields.json")
UNIT_TYPE = "StringSpriteAnimUnit"


def find_unit_type(node):
    """在 type-tree 里找元素类型为 StringSpriteAnimUnit 的数组字段节点。"""
    for c in node.get("children", []) or []:
        if pe.type_of(c) == UNIT_TYPE:
            return c
        for gc in c.get("children", []) or []:
            if pe.type_of(gc) == UNIT_TYPE:
                return c
    return None


def sval(v):
    if isinstance(v, tuple):
        if v[0] == "string":
            return v[1]
        if v[0] in ("v1",):
            return v[1]
        if v[0] in ("v4", "v8"):
            return v[1]
        if v[0] in ("f4", "f8"):
            return v[1]
    return None


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    fh = open(F_CLIP, "w", encoding="utf-8", newline="\n")
    field_shape = collections.Counter()
    extra_keys = collections.Counter()
    n_pkg = n_clip = n_fail = 0
    t0 = time.time()
    for core, entry in sorted(bundles.items()):
        try:
            data, table, files, cab, sf = mt.open_cab(zf, entry)
        except Exception:
            continue
        for o in sf["objects"]:
            cid = sf["types"][o["type_id"]]["class_id"]
            if cid != 114:
                continue
            node = sf["types"][o["type_id"]]["node"]
            un = find_unit_type(node)
            if un is None:
                continue
            uidx = [i for i, c in enumerate(node["children"]) if c is un]
            if not uidx:
                for i, c in enumerate(node["children"]):
                    if any(gc is un for gc in c.get("children") or []):
                        uidx = [i]
                        break
            ukey = str(uidx[0]) if uidx else None
            try:
                v = mt.read_obj(cab, sf, o)
            except Exception as ex:
                n_fail += 1
                continue
            pkg = ""
            units = None
            for k, x in v.items():
                if k.split(":", 1)[0] == ukey and isinstance(x, tuple) and x[0] == "array":
                    units = x[2]
                elif sval(x) and isinstance(sval(x), str) and len(sval(x)) > 1:
                    pkg = sval(x)
            if not units:
                continue
            n_pkg += 1
            for ci, u in enumerate(units):
                if not isinstance(u, dict):
                    continue
                nm = ""
                pids = []
                for k, x in u.items():
                    if isinstance(x, tuple) and x[0] == "string":
                        nm = x[1]
                    elif isinstance(x, tuple) and x[0] == "array" and x[2] \
                            and isinstance(x[2][0], dict):
                        for it in x[2]:
                            p = it.get("1:m_PathID")
                            if isinstance(p, tuple):
                                pids.append(p[1])
                    else:
                        extra_keys[k.split(":", 1)[1]] += 1
                field_shape[tuple(sorted(k.split(":", 1)[1] for k in u))] += 1
                fh.write(json.dumps({"core": core, "pkg": pkg, "clip": nm, "ci": ci,
                                     "n_frames": len(pids), "pids": pids},
                                    ensure_ascii=False) + "\n")
                n_clip += 1
        if n_pkg % 100 == 0 and n_pkg:
            print("[%d pkg] %.0fs clips=%d fail=%d" % (n_pkg, time.time() - t0, n_clip, n_fail),
                  flush=True)
    fh.close()
    zf.close()
    with open(F_FLD, "w", encoding="utf-8", newline="\n") as f:
        json.dump({"unit_field_shapes": [{"fields": list(k), "n": v}
                                         for k, v in field_shape.most_common(20)],
                   "non_name_sprite_keys": extra_keys.most_common(30),
                   "packages": n_pkg, "clips": n_clip, "walk_fail": n_fail},
                  f, ensure_ascii=False, indent=1)
    print("packages=%d clips=%d walk_fail=%d in %.0fs" % (n_pkg, n_clip, n_fail, time.time() - t0))
    print("unit 字段形状 top:", [list(k) for k, v in field_shape.most_common(5)])
    print("除 name/sprite 外的键:", extra_keys.most_common(12))


if __name__ == "__main__":
    main()
