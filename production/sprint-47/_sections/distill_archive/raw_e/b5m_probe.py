# -*- coding: utf-8 -*-
"""S47・票E 探针：解 PreloadData(142)/Sprite(213)/SpriteAtlas(687078895) 对象树，
验证"复杂元素数组"分支可用＋对象级字节对账通过，并看资产名能否取到。
用法：python b5m_probe.py [core ...]"""
import json
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, "..", "phase3"))
import phase3_extract as pe  # noqa: E402
import b5m_typetree as mt  # noqa: E402


def shape(v, d=0, cap=3):
    if d > cap:
        return "…"
    if isinstance(v, tuple):
        if v[0] == "array":
            return ["arr:%d" % v[1], [shape(x, d + 1, cap) for x in v[2][:2]]]
        if v[0] == "array-scalar":
            return "arrs:%d*%dB" % (v[1], v[2])
        return list(v)
    if isinstance(v, dict):
        return {k: shape(x, d + 1, cap) for k, x in v.items()}
    return v


def main():
    cores = sys.argv[1:] or ["unit_arab_fat.asset", "unit_arab_fatstatue.spriteatlas"]
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    for core in cores:
        if core not in bundles:
            print("!! %s 不在册" % core)
            continue
        try:
            data, table, files, cab, sf = mt.open_cab(zf, bundles[core])
        except Exception as ex:
            print("!! %s open: %s: %s" % (core, type(ex).__name__, ex))
            continue
        print("== %s  ver=%d endian=%s objs=%d types=%d"
              % (core, sf["version"], sf["endian"], len(sf["objects"]), len(sf["types"])))
        done = set()
        for o in sf["objects"]:
            cid = sf["types"][o["type_id"]]["class_id"]
            if cid not in (142, 213, 687078895) or cid in done:
                continue
            done.add(cid)
            try:
                v = mt.read_obj(cab, sf, o)
            except Exception as ex:
                print("  cid=%d path_id=%d WALK-FAIL %s: %s"
                      % (cid, o.get("path_id", -1), type(ex).__name__, str(ex)[:160]))
                continue
            print("  cid=%d path_id=%d size=%d 对账OK" % (cid, o.get("path_id", -1), o["byte_size"]))
            print("   ", json.dumps(shape(v), ensure_ascii=False)[:1600])
            if cid == 142:
                cont = v.get("1:m_Container") or list(v.values())[1]
                if cont and cont[0] == "array":
                    print("   container n=%d 前 6 项：" % cont[1])
                    for it in cont[2][:6]:
                        print("     ", json.dumps(shape(it, 0, 4), ensure_ascii=False)[:200])
    zf.close()


if __name__ == "__main__":
    main()
