# -*- coding: utf-8 -*-
"""S47・票B B2 前置探针：把一个 unit bundle 里 Texture2D 的 TypeTree 字段名、
值、字节偏移全打出来，用来确定 image data / m_TextureFormat / m_Name 的落点。只读。"""
import os
import struct
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402


def bundle_cab(zf, entry):
    data = zf.read(entry)
    hdr = pe.parse_bundle(data)
    bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]],
                           hdr["ubs"], hdr["comp"])
    blocks, files = pe.parse_blocks_info(bi)
    table, _t = pe.build_block_table(data, hdr, blocks)
    cabs = [f for f in files if f[3].startswith("CAB-")]
    if not cabs:
        return None
    off, size, _fl, _nm = cabs[0]
    cab = pe.read_stream_range(data, table, off, off + size)
    sf = pe.parse_serialized_file(cab, size)
    return cab, sf, data


def main():
    want = sys.argv[1] if len(sys.argv) > 1 else "unit_arab_fat.asset"
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    keys = sorted(bundles)
    targets = [k for k in keys if want == k] or keys[:1]
    for core in targets:
        got = bundle_cab(zf, bundles[core])
        if not got:
            print("== %s no CAB" % core)
            continue
        cab, sf, _data = got
        tex = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
        print("== %s sf_ver=%d types=%d objects=%d tex_types=%s"
              % (core, sf["version"], len(sf["types"]), len(sf["objects"]), sorted(tex)))
        for ti in sorted(tex):
            node = sf["types"][ti]["node"]
            print("   type[%d] bs=%d nch=%d" % (ti, sf["types"][ti].get("byte_size", -1),
                                                len(node["children"])))
            for c in node["children"]:
                print("      bs=%-4d nch=%d meta=%04x  %s :: %s"
                      % (c["byte_size"], len(c["children"]), c["meta_flag"],
                         pe.type_of(c), pe.name_of(c)))
        for o in sf["objects"]:
            if o["type_id"] not in tex:
                continue
            node = sf["types"][o["type_id"]]["node"]
            pos = o["byte_start"]
            print("   obj path_id=%d bs=%d at %d" % (o["path_id"], o["byte_size"], pos))
            for c in node["children"]:
                p0 = pos
                nm = pe.name_of(c)
                if c["byte_size"] == -1 and len(c["children"]) == 2 \
                        and not c[0]["children"] and not c[1]["children"] \
                        and c[0]["byte_size"] == 4 and c[1]["byte_size"] == 1:
                    size = struct.unpack_from(sf["endian"] + "i", cab, p0)[0]
                    print("      %-24s @%d TYPELESS size=%d" % (nm, p0, size))
                    pos = p0 + 4 + size
                else:
                    try:
                        v, pos = pe.read_value(c, cab, p0, sf["endian"], 1)
                    except ValueError as ex:
                        print("      %-24s @%d ERR %s" % (nm, p0, ex))
                        break
                    print("      %-24s @%d %r" % (nm, p0, v))
            break
        break
    zf.close()


if __name__ == "__main__":
    main()
