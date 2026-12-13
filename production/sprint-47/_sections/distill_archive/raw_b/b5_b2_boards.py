# -*- coding: utf-8 -*-
"""S47・票B B2：内联贴图提取 → 双解码 A/B → 4×目视板 → 快统。
数据落点实测：Texture2D 的 "image data" 长度为 0，像素在**同 bundle 的 .resS 流**里
（m_StreamData.path = archive:/CAB-xxx/CAB-xxx.resS，offset 相对该流）。
纪律：APK 只读、流式取条目、不执行 APK 字节；纯标准库（无 PIL/imageio）；产物只落 Temp。
用法：python b5_b2_boards.py [limit] [name_filter] [keep_blobs(0/1)]
"""
import hashlib
import json
import os
import re
import struct
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
import b5_astcdec as astc  # noqa: E402
import b5_etc2dec as etc2  # noqa: E402
import b5_b1_selftest as b1  # noqa: E402  (png_write / checker_composite)

BOARD_DIR = os.path.join(HERE, "boards")
TEX_DIR = os.path.join(HERE, "tex")
IDX = os.path.join(HERE, "b5_tex_index.json")
RES_S_RE = re.compile(r"(CAB-[0-9a-f]+\.resS)")


def is_typeless(c):
    ch = c["children"]
    return (c["byte_size"] == -1 and len(ch) == 2
            and not ch[0]["children"] and not ch[1]["children"]
            and ch[0]["byte_size"] == 4 and ch[1]["byte_size"] == 1)


def read_scalar_map(cab, node, pos, endian):
    """走 Texture2D 顶层字段，返回 (meta, blob_or_None, stream_dict)。"""
    meta = {}
    blob = None
    stream = {}
    for c in node["children"]:
        nm = pe.name_of(c)
        p0 = pos
        if is_typeless(c):
            n = struct.unpack_from(endian + "i", cab, p0)[0]
            if n < 0 or p0 + 4 + n > len(cab):
                return meta, None, stream
            if n:
                blob = cab[p0 + 4:p0 + 4 + n]
            pos = pe._align(p0 + 4 + n) if (c["meta_flag"] & 0x4000) else p0 + 4 + n
            meta["image_data_len"] = n
            continue
        try:
            v, pos = pe.read_value(c, cab, p0, endian, 1)
        except ValueError:
            return meta, blob, stream
        if isinstance(v, tuple) and v[0] == "string" and "name" not in meta:
            meta["name"] = v[1]
        elif nm in ("m_Width", "m_Height", "m_TextureFormat", "m_MipCount",
                    "m_ImageCount", "m_CompleteImageSize", "m_ColorSpace"):
            meta[nm.lstrip("m_").lower()] = v[1] if isinstance(v, tuple) else v
        elif nm == "m_StreamData" and isinstance(v, dict):
            stream = {k: (val[1] if isinstance(val, tuple) else val) for k, val in v.items()}
    return meta, blob, stream


def iter_textures(zf, entry, core):
    data = zf.read(entry)
    hdr = pe.parse_bundle(data)
    if hdr["enc"]:
        return
    bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]],
                           hdr["ubs"], hdr["comp"])
    blocks, files = pe.parse_blocks_info(bi)
    table, total = pe.build_block_table(data, hdr, blocks)
    by_name = {f[3]: f for f in files}
    cabs = [f for f in files if f[3].startswith("CAB-") and not f[3].endswith(".resS")]
    if not cabs:
        return
    off, size, _fl, _nm = cabs[0]
    cab = pe.read_stream_range(data, table, off, off + size)
    sf = pe.parse_serialized_file(cab, size)
    endian = sf["endian"]
    tex = {i for i, t in enumerate(sf["types"]) if t["class_id"] == 28}
    for o in sf["objects"]:
        if o["type_id"] not in tex:
            continue
        node = sf["types"][o["type_id"]].get("node")
        if node is None:
            continue
        meta, blob, stream = read_scalar_map(cab, node, o["byte_start"], endian)
        meta["core"] = core
        meta["stream"] = {k: v for k, v in stream.items() if k in ("offset", "path")} or stream
        if blob is None or len(blob) == 0:
            path = str(stream.get("path") or "")
            m = RES_S_RE.search(path)
            if m and m.group(1) in by_name:
                so, ssz, _f, snm = by_name[m.group(1)]
                base = int(stream.get("offset") or 0)
                need = int(stream.get("size") or stream.get("<c795>") or 0)
                raw = pe.read_stream_range(data, table, so, so + ssz)
                blob = raw[base:base + (need or len(raw) - base)]
                meta["resS"] = snm
                meta["resS_size"] = ssz
            else:
                meta["no_payload"] = path or "none"
                continue
        yield meta, blob


def scale_for(w, h, cap=2048):
    m = max(w, h)
    for k in (4, 2, 1):
        if m * k <= cap:
            return k
    return 1


def upscale(rgba, w, h, k):
    if k == 1:
        return rgba, w, h
    W, H = w * k, h * k
    out = bytearray(W * H * 4)
    row_src_len = w * 4
    for y in range(H):
        src = (y // k) * row_src_len
        dst = y * W * 4
        line = bytearray()
        for x in range(w):
            line += rgba[src + x * 4:src + x * 4 + 4] * k
        out[dst:dst + W * 4] = line
    return bytes(out), W, H


def stats_rgba(rgba, w, h):
    n = w * h
    az = ap = af = 0
    uniq = set()
    lum_sum = 0
    lums = []
    hi = 0
    nrow = 0
    for i in range(n):
        o = i * 4
        r, g, b, a = rgba[o], rgba[o + 1], rgba[o + 2], rgba[o + 3]
        if a == 0:
            az += 1
        elif a == 255:
            af += 1
        else:
            ap += 1
        if len(uniq) < 4096:
            uniq.add((r >> 2, g >> 2, b >> 2))
        lu = (r * 77 + g * 150 + b * 28) >> 8
        lum_sum += lu
        lums.append(lu)
    for y in range(h - 1):
        base = y * w
        nrow += w - 1
        for x in range(w - 1):
            if abs(lums[base + x] - lums[base + x + 1]) > 24:
                hi += 1
    mean = lum_sum / max(1, n)
    var = sum((v - mean) ** 2 for v in lums) / max(1, n)
    return {"n_px": n, "alpha_zero": az, "alpha_part": ap, "alpha_full": af,
            "uniq_rgb6b": len(uniq), "lum_mean": round(mean, 1),
            "lum_std": round(var ** 0.5, 1),
            "hf_ratio": round(hi / max(1, nrow), 4)}


def fp(path):
    b = open(path, "rb").read()
    txt = b.decode("utf-8", "replace") if path.endswith((".json", ".md", ".txt")) else None
    tail = ""
    if txt is not None:
        tail = "・LF=%d・TAB=%d・CR=%d" % (txt.count("\n"), txt.count("\t"), txt.count("\r"))
    return "%dB・md5-8=%s・sha256-8=%s%s" % (
        len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8], tail)


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "count"
    limit = 10 ** 9 if mode == "all" else (0 if mode == "count" else int(mode))
    filt = sys.argv[2] if len(sys.argv) > 2 else ""
    keep = len(sys.argv) > 3 and sys.argv[3] == "1"
    for d in (BOARD_DIR,):
        if not os.path.isdir(d):
            os.makedirs(d)
    if keep and not os.path.isdir(TEX_DIR):
        os.makedirs(TEX_DIR)
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    rows = []
    n = 0
    for core in sorted(bundles):
        if filt and filt not in core:
            continue
        try:
            it = list(iter_textures(zf, bundles[core], core))
        except Exception as ex:
            print("ERR %s %s: %s" % (core, type(ex).__name__, ex), flush=True)
            continue
        for meta, blob in it:
            w, h = meta.get("width") or 0, meta.get("height") or 0
            row = dict(meta)
            row["blob_len"] = len(blob)
            row["blob_md5"] = hashlib.md5(blob).hexdigest()[:8]
            row["need_astc"] = ((w + 3) // 4) * ((h + 3) // 4) * 16
            row["fmt"] = meta.get("textureformat")
            if keep:
                p = os.path.join(TEX_DIR, "%s_%dx%d.bin"
                                 % (re.sub(r"\W+", "_", str(meta.get("name")))[:48], w, h))
                with open(p, "wb") as f:
                    f.write(blob)
                row["bin"] = os.path.basename(p)
            if n < limit and w and h and len(blob) >= row["need_astc"]:
                k = scale_for(w, h)
                row["scale"] = k
                decs = [("astc", lambda: astc.decode_image(blob, w, h))]
                if mode not in ("all", "count"):
                    decs.append(("etc2", lambda: etc2.decode_image(blob, w, h)))
                for tag, dec in decs:
                    try:
                        rgba, st = dec()
                        s = stats_rgba(rgba, w, h)
                        row[tag] = s
                        comp = b1.checker_composite(rgba, w, h)
                        up, W, H = upscale(comp, w, h, k)
                        out = os.path.join(BOARD_DIR, "%s__%s__%s_%dx%d_x%d.png"
                                           % (tag, core.replace("/", "_"), meta.get("name"), w, h, k))
                        b1.png_write(out, W, H, up)
                        row[tag + "_png"] = os.path.basename(out)
                        row[tag + "_png_fp"] = fp(out)
                    except Exception as ex:
                        row[tag] = {"err": "%s: %s" % (type(ex).__name__, ex)}
            rows.append(row)
            n += 1
            print("[%d] %s %s %dx%d fmt=%s blob=%d" % (n, core, meta.get("name"), w, h,
                                                       row["fmt"], len(blob)), flush=True)
            for t in ("astc", "etc2"):
                if t in row:
                    print("      %-4s %s" % (t, row[t]), flush=True)
            if limit > 0 and n >= limit:
                break
        if limit > 0 and n >= limit:
            break
    zf.close()
    out_json = os.path.join(HERE, "b5_tex_index.json" if mode == "count"
                            else "b5_b2_boards.json")
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(rows, f, ensure_ascii=False, indent=1)
    print("rows=%d -> %s" % (len(rows), out_json))
    print("pilot fp: %s" % fp(out_json))


if __name__ == "__main__":
    main()
