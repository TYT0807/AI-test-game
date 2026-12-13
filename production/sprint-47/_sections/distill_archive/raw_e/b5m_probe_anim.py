# -*- coding: utf-8 -*-
"""S47・票E ④：SpriteAnimPackage（MonoBehaviour 114）对象树结构与取值探针。
用法：python b5m_probe_anim.py [core]"""
import json
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, "..", "phase3"))
import phase3_extract as pe  # noqa: E402
import b5m_typetree as mt  # noqa: E402


def tree(node, d=0, cap=4):
    if d > cap:
        return "…"
    out = []
    for i, c in enumerate(node.get("children", []) or []):
        nm = pe.name_of(c)
        out.append("%d:%s/%s(%d)" % (i, nm, pe.type_of(c), c["byte_size"]))
        sub = tree(c, d + 1, cap)
        if sub:
            out.append(sub)
    return out


def shape(v, d=0):
    if d > 5:
        return "…"
    if isinstance(v, tuple):
        if v[0] == "array":
            return ["arr:%d" % v[1]] + [shape(x, d + 1) for x in v[2][:3]]
        if v[0] == "array-scalar":
            return "arrs:%d*%dB" % (v[1], v[2])
        if v[0] in ("v4", "v8"):
            return round(v[1], 4) if isinstance(v[1], float) else (v[1], round(v[2], 4))
        if v[0] in ("f4", "f8"):
            return round(v[1], 5)
        return list(v)
    if isinstance(v, dict):
        return {k: shape(x, d + 1) for k, x in v.items()}
    return v


def main():
    core = sys.argv[1] if len(sys.argv) > 1 else "unit_arab_fat.asset"
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    data, table, files, cab, sf = mt.open_cab(zf, bundles[core])
    print("== %s objs=%d" % (core, len(sf["objects"])))
    for ti, t in enumerate(sf["types"]):
        if t["class_id"] == 114:
            print("-- type[%d] 114 tree（前 4 层）" % ti)
            print(json.dumps(tree(t["node"]), ensure_ascii=False)[:3000])
    shown = 0
    for o in sf["objects"]:
        if sf["types"][o["type_id"]]["class_id"] != 114 or shown >= 1:
            continue
        try:
            v = mt.read_obj(cab, sf, o)
        except Exception as ex:
            print("!! 114 walk fail %s: %s" % (type(ex).__name__, str(ex)[:200]))
            continue
        shown += 1
        print("-- 114 值（截 4000 字）")
        print(json.dumps(shape(v), ensure_ascii=False)[:4000])
    zf.close()


if __name__ == "__main__":
    main()
