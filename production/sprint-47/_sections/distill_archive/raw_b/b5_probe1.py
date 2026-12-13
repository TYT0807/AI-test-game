# -*- coding: utf-8 -*-
"""S47・票B探针①：内联 image data 字段坐实（格式/尺寸对账/首字节）。
复用 phase3_extract（只读 import・⛔ 改原件）；walk_capture＝pe.read_value 语义零改动，
仅在外层记录 ("bytes", size) 分支的 blob 起点（size i32 之后）。
样本跨四类：enemy/skin/hero/boss 各一枚。纯 stdlib。只读 APK。
"""
import json
import math
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "phase3"))
# 注意：phase3_extract import 时会重绑 sys.stdout（其 W 包装原始 buffer 并存活）；
# 本件自不再建包装器——自建包装器被 GC 时会关掉共享 buffer（探针①实测踩中）。
import phase3_extract as pe  # noqa: E402

APK = pe.APK

TARGETS = [
    "unit_firedance_butterflyboss.asset",   # enemy 424x344  146000B
    "unit_hero_youzi.asset",                # skin?/hero 740x1000 740140B
    "unit_hero_hillding_warrior_black.psd", # hero 640x1068 683668B
    "unit_magic_bossdemonform.asset",       # boss 1552x2452 3805644B
]


def walk_capture(node, buf, pos, endian, budget):
    """struct 字段逐个走（pe.read_value 原语义）；bytes 分支记 blob=(start,size)。"""
    out = {}
    for c in node["children"]:
        p0 = pos
        v, pos = pe.read_value(c, buf, pos, endian, 1)
        nm = pe.name_of(c)
        if isinstance(v, tuple) and v[0] == "bytes":
            out[nm] = ("blob", p0 + 4, v[1])  # i32 size 在 p0，数据在 p0+4
        elif isinstance(v, tuple):
            out[nm] = v[1] if len(v) > 1 else None
        else:
            out[nm] = v
    return out, pos


def probe(zf, core, entry):
    rec = {"core": core}
    data = zf.read(entry)
    hdr = pe.parse_bundle(data)
    bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]], hdr["ubs"], hdr["comp"])
    blocks, files = pe.parse_blocks_info(bi)
    table, _t = pe.build_block_table(data, hdr, blocks)
    off, size, _fl, _nm = [f for f in files if f[3].startswith("CAB-")][0][:4]
    cab = pe.read_stream_range(data, table, off, off + size)
    sf = pe.parse_serialized_file(cab, size)
    tex_types = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
    for o in sf["objects"]:
        if o["type_id"] not in tex_types:
            continue
        node = sf["types"][o["type_id"]].get("node")
        vals, end = walk_capture(node, cab, o["byte_start"], sf["endian"], o["byte_size"])
        rec["walk_exact"] = (end == o["byte_start"] + o["byte_size"])
        w, h = vals.get("m_Width"), vals.get("m_Height")
        rec.update(w=w, h=h,
                   complete_image_size=vals.get("m_CompleteImageSize"),
                   format=vals.get("m_TextureFormat"),
                   mip_count=vals.get("m_MipCount"),
                   image_count=vals.get("m_ImageCount"),
                   color_space=vals.get("m_ColorSpace"),
                   platform_blob=vals.get("m_PlatformBlob"),
                   stream_data=vals.get("m_StreamData"),
                   obj_byte_size=o["byte_size"])
        blob = vals.get("image data")
        if isinstance(blob, tuple):
            _tag, start, bs = blob
            rec["blob_start"] = start
            rec["blob_size"] = bs
            rec["blob_head_hex"] = cab[start:start + 32].hex()
            bx, by = math.ceil(w / 4), math.ceil(h / 4)
            rec["etc2_expect"] = bx * by * 16
            rec["rgba32_expect"] = w * h * 4
            rec["match_etc2"] = (bs == rec["etc2_expect"])
            rec["match_rgba32"] = (bs == rec["rgba32_expect"])
            rec["match_complete"] = (bs == rec["complete_image_size"])
            rec["tail_after_blob"] = o["byte_size"] - (start + bs - o["byte_start"])
        else:
            rec["blob"] = None
        break  # 一束一纹理（phase3 证 469/533 单纹理）
    return rec


def main():
    zf = zipfile.ZipFile(APK, "r")
    bundles = pe.list_unit_bundles(zf)
    out = []
    for core in TARGETS:
        if core not in bundles:
            out.append({"core": core, "err": "bundle not found"})
            continue
        try:
            out.append(probe(zf, core, bundles[core]))
        except Exception as e:
            out.append({"core": core, "err": "%s: %s" % (type(e).__name__, e)})
    p = os.path.join(HERE, "b5_probe1.json")
    with open(p, "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, indent=1, default=str)
    print("written: %s" % p)
    zf.close()


if __name__ == "__main__":
    main()