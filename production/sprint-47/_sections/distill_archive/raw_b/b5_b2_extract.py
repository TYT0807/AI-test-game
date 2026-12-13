# -*- coding: utf-8 -*-
"""S47・票B B2：从 APK 的 unit bundle 里提取全部内联 Texture2D 元信息＋像素块。
只读 APK（流式读取条目，不执行任何 APK 字节）；产物只落 Temp 区：
  b5_tex_index.json  —— 逐件元信息（core/name/w/h/format/mip/image_count/complete/len/sha1）
  tex/<seq>_<core>_<name>.bin —— 像素块原样落盘
纯标准库，零图像库。"""
import hashlib
import json
import os
import struct
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402

def safe_name(s):
    return "".join(ch if ch.isalnum() or ch in "._-" else "_" for ch in s)[:48]


OUT_JSON = os.path.join(HERE, "b5_tex_index.json")
TEX_DIR = os.path.join(HERE, "tex")
MAX_BLOB = 8 * 1024 * 1024


def is_typeless(c):
    ch = c["children"]
    return (c["byte_size"] == -1 and len(ch) == 2
            and not ch[0]["children"] and not ch[1]["children"]
            and ch[0]["byte_size"] == 4 and ch[1]["byte_size"] == 1)


def scan_bundle(zf, entry, core):
    recs = []
    data = zf.read(entry)
    hdr = pe.parse_bundle(data)
    if hdr["enc"]:
        return recs, ["encrypted"]
    bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]],
                           hdr["ubs"], hdr["comp"])
    blocks, files = pe.parse_blocks_info(bi)
    table, _t = pe.build_block_table(data, hdr, blocks)
    cabs = [f for f in files if f[3].startswith("CAB-")]
    if not cabs:
        return recs, ["no CAB"]
    off, size, _fl, _nm = cabs[0]
    cab = pe.read_stream_range(data, table, off, off + size)
    sf = pe.parse_serialized_file(cab, size)
    endian = sf["endian"]
    tex = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
    errs = []
    for o in sf["objects"]:
        if o["type_id"] not in tex:
            continue
        node = sf["types"][o["type_id"]]["node"]
        pos = o["byte_start"]
        meta = {"core": core, "path_id": str(o["path_id"])}
        blob = None
        for c in node["children"]:
            nm = pe.name_of(c)
            p0 = pos
            if is_typeless(c):
                n = struct.unpack_from(endian + "i", cab, p0)[0]
                if n < 0 or p0 + 4 + n > len(cab):
                    errs.append("typeless implausible %d @%d" % (n, p0))
                    pos = o["byte_start"] + o["byte_size"]
                    break
                blob = cab[p0 + 4:p0 + 4 + n]
                pos = p0 + 4 + n
                if c["meta_flag"] & 0x4000:
                    pos = pe._align(pos)
                meta["image_data_len"] = n
                continue
            try:
                v, pos = pe.read_value(c, cab, p0, endian, 1)
            except ValueError as ex:
                errs.append("%s: %s" % (nm, ex))
                pos = o["byte_start"] + o["byte_size"]
                break
            if isinstance(v, tuple) and v[0] == "string" and "name" not in meta:
                meta["name"] = v[1]
            elif nm in ("m_Width", "m_Height", "m_TextureFormat", "m_MipCount",
                        "m_ImageCount", "m_CompleteImageSize", "m_MipsStripped",
                        "m_ColorSpace"):
                meta[nm.lstrip("m_").lower()] = v[1] if isinstance(v, tuple) else v
            elif nm == "m_StreamData" and isinstance(v, dict):
                meta["stream"] = {k: (val[1] if isinstance(val, tuple) else val)
                                  for k, val in v.items()}
        consumed = pos - o["byte_start"]
        meta["walk_ok"] = (consumed == o["byte_size"])
        if blob is not None:
            meta["blob_sha1"] = hashlib.sha1(blob).hexdigest()[:12]
            meta["blob_len"] = len(blob)
            recs.append((meta, blob))
        else:
            meta["blob_len"] = 0
            recs.append((meta, None))
    return recs, errs


def main():
    limit = int(sys.argv[1]) if len(sys.argv) > 1 else 0
    only = sys.argv[2] if len(sys.argv) > 2 else ""
    if not os.path.isdir(TEX_DIR):
        os.makedirs(TEX_DIR)
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    keys = sorted(bundles)
    if only:
        keys = [k for k in keys if only in k]
    out = []
    nerr = 0
    total = 0
    for i, core in enumerate(keys):
        try:
            recs, errs = scan_bundle(zf, bundles[core], core)
        except Exception as ex:
            recs, errs = [], ["%s: %s" % (type(ex).__name__, ex)]
        if errs:
            nerr += 1
            print("ERR %s: %s" % (core, errs[:3]), flush=True)
        for j, (meta, blob) in enumerate(recs):
            total += 1
            meta["seq"] = "%04d_%d" % (i, j)
            if blob:
                fn = "%s__%s__%sx%s.bin" % (meta["seq"],
                                            safe_name(meta.get("name") or "tex"),
                                            meta.get("width"), meta.get("height"))
                meta["bin"] = fn
                p = os.path.join(TEX_DIR, fn)
                if not os.path.exists(p) and len(blob) <= MAX_BLOB:
                    with open(p, "wb") as f:
                        f.write(blob)
                elif len(blob) > MAX_BLOB:
                    meta["bin"] = None
                    meta["too_big"] = len(blob)
            out.append(meta)
        if limit and total >= limit:
            break
        if (i + 1) % 100 == 0:
            print("# %d/%d tex_total=%d err_bundles=%d" % (i + 1, len(keys), total, nerr),
                  flush=True)
    zf.close()
    with open(OUT_JSON, "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, indent=0)
    print("textures=%d  err_bundles=%d  -> %s" % (len(out), nerr, OUT_JSON))


if __name__ == "__main__":
    main()
