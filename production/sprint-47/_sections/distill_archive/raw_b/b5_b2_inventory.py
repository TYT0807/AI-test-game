# -*- coding: utf-8 -*-
"""S47・票B B2 前置：全 bundle 内联贴图清点。
对每个 unit bundle 解析 SerializedFile，找出所有 class_id=28 的 Texture2D，
记录 (core, w, h, image_count, mip_count, image_data_len, blob_ok)，
只读不存图；产物 b5_inventory.json。纯标准库。"""
import json
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402

OUT = os.path.join(HERE, "b5_inventory.json")


def scan_one(zf, entry, core):
    """返回该 bundle 内所有 Texture2D 的元信息＋image data 长度列表。"""
    out = []
    try:
        data = zf.read(entry)
        hdr = pe.parse_bundle(data)
        bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]], hdr["ubs"], hdr["comp"])
        blocks, files = pe.parse_blocks_info(bi)
        table, _t = pe.build_block_table(data, hdr, blocks)
        cabs = [f for f in files if f[3].startswith("CAB-")]
        if not cabs:
            return out
        off, size, _fl, _nm = cabs[0]
        cab = pe.read_stream_range(data, table, off, off + size)
        sf = pe.parse_serialized_file(cab, size)
        tex_types = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
        for o in sf["objects"]:
            if o["type_id"] not in tex_types:
                continue
            node = sf["types"][o["type_id"]].get("node")
            if node is None:
                continue
            pos = o["byte_start"]
            meta = {}
            blob_len = -1
            for c in node["children"]:
                p0 = pos
                try:
                    v, pos = pe.read_value(c, cab, pos, sf["endian"], 1)
                except ValueError:
                    pos = o["byte_start"] + o["byte_size"]
                    break
                nm = pe.name_of(c)
                if nm == "m_Width":
                    meta["w"] = v
                elif nm == "m_Height":
                    meta["h"] = v
                elif nm == "m_ImageCount":
                    meta["image_count"] = v
                elif nm == "m_MipCount":
                    meta["mip_count"] = v
                elif nm == "m_Format":
                    meta["format"] = v
                elif nm == "image data":
                    blob_len = v[1] if isinstance(v, tuple) else -1
            out.append(dict(meta))
            out[-1]["blob_len"] = blob_len
            out[-1]["byte_size"] = o["byte_size"]
    except Exception as ex:
        out.append({"error": "%s: %s" % (type(ex).__name__, ex)})
    return out


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    res = []
    for i, (core, entry) in enumerate(sorted(bundles.items())):
        sz = zf.getinfo(entry).file_size
        if sz > 24 * 1024 * 1024:
            res.append({"core": core, "tex": [{"error": "skip_large %d" % sz}]})
            print("skip large %s (%d)" % (core, sz), flush=True)
            continue
        recs = scan_one(zf, entry, core)
        rec = {"core": core, "tex": recs}
        res.append(rec)
        if (i + 1) % 50 == 0:
            print("scanned %d/%d" % (i + 1, len(bundles)), flush=True)
    zf.close()
    good = [r for r in res if any(t.get("blob_len", -1) > 0 for t in r["tex"])]
    print("bundles=%d  with_inline_image=%d" % (len(res), len(good)))
    for r in good[:20]:
        print(" ", r["core"], [(t.get("w"), t.get("h"), t.get("format"), t["blob_len"]) for t in r["tex"]])
    json.dump(res, open(OUT, "w", encoding="utf-8"), ensure_ascii=False)


if __name__ == "__main__":
    main()