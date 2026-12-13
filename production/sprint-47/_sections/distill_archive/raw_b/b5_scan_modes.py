# -*- coding: utf-8 -*-
"""S47・票B探针②：ETC2 块模式直方图（4 样本内联 blob）。
判据：首字节 top2 bits != 0b10 → ETC1 兼容；== 0b10 → ETC2 escape（再读 bits[2:4] 模式）。
只读；复用探针①提取路径；产物 b5_scan_modes.json。
"""
import collections
import json
import math
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "phase3"))
import phase3_extract as pe  # noqa: E402

TARGETS = ["unit_firedance_butterflyboss.asset", "unit_hero_youzi.asset",
           "unit_hero_hillding_warrior_black.psd", "unit_magic_bossdemonform.asset"]


def get_blob(zf, core, entry):
    data = zf.read(entry)
    hdr = pe.parse_bundle(data)
    bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]], hdr["ubs"], hdr["comp"])
    blocks, files = pe.parse_blocks_info(bi)
    table, _t = pe.build_block_table(data, hdr, blocks)
    off, size = [f for f in files if f[3].startswith("CAB-")][0][:2]
    cab = pe.read_stream_range(data, table, off, off + size)
    sf = pe.parse_serialized_file(cab, size)
    tex_types = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
    for o in sf["objects"]:
        if o["type_id"] not in tex_types:
            continue
        node = sf["types"][o["type_id"]].get("node")
        pos = o["byte_start"]
        blob = None
        for c in node["children"]:
            p0 = pos
            v, pos = pe.read_value(c, cab, pos, sf["endian"], 1)
            if pe.name_of(c) == "image data" and isinstance(v, tuple) and v[0] == "bytes":
                blob = cab[p0 + 4:p0 + 4 + v[1]]
        return blob
    return None


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    out = []
    for core in TARGETS:
        blob = get_blob(zf, core, bundles[core])
        hist = collections.Counter()
        esc_modes = collections.Counter()
        for i in range(0, len(blob), 16):
            b0 = blob[i]
            top2 = b0 >> 6
            hist[top2] += 1
            if top2 == 2:
                esc_modes[(b0 >> 3) & 0x7] += 1  # bits[2:4] = escape mode selector
        out.append({"core": core, "blocks": len(blob) // 16,
                    "top2_hist": dict(hist), "escape_mode_hist": dict(esc_modes)})
        print(core, out[-1], flush=True)
    with open(os.path.join(HERE, "b5_scan_modes.json"), "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, indent=1)
    zf.close()


if __name__ == "__main__":
    main()