#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""S47・T6 补测件⑤-5（主理人裁定授权）：bell_ghost_B.png bd=4 ct=3 纯 stdlib 补量。
PNG 4bit 索引语义：stride=ceil(w*4/8) 字节/行；filter bpp=1 字节；展开＝偶样本高半字节/奇样本低半字节；
PLTE+tRNS→RGBA。其余口径与 t6_pixel_baseline.py 全同（D1 五口径/D2 色相族/D3 V-15/alpha集/六字段指纹）。
只读 test-1；产物独立落盘（⛔ 动在册证据件 t6_pixel_baseline.txt）；补齐 118/118。
"""
import hashlib
import os
import struct
import time
import zlib

GAME = r"D:\Create\Game\test-1"
REL = "resources/texture/bell_ghost_B.png"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "t6_patch_bd4.txt")


def decode_bd4(path):
    d = open(path, "rb").read()
    assert d[:8] == b"\x89PNG\r\n\x1a\n"
    pos, idat, hdr, plte, trns = 8, bytearray(), None, None, None
    while pos + 8 <= len(d):
        ln = struct.unpack(">I", d[pos:pos + 4])[0]
        typ = d[pos + 4:pos + 8]
        data = d[pos + 8:pos + 8 + ln]
        pos += 12 + ln
        if typ == b"IHDR":
            hdr = struct.unpack(">IIBBBBB", data[:13])
        elif typ == b"IDAT":
            idat += data
        elif typ == b"PLTE":
            plte = data
        elif typ == b"tRNS":
            trns = data
        elif typ == b"IEND":
            break
    w, h, bd, ct, _c, _f, inter = hdr
    assert (bd, ct, inter) == (4, 3, 0), "expected bd4 ct3 non-interlaced, got bd=%d ct=%d inter=%d" % (bd, ct, inter)
    raw = zlib.decompress(bytes(idat))
    stride = (w * 4 + 7) // 8
    outb = bytearray()
    prev = bytearray(stride)
    i = 0
    for _y in range(h):
        f = raw[i]
        i += 1
        line = bytearray(raw[i:i + stride])
        i += stride
        nch = 1  # filter bpp = 1 byte for bd4
        if f == 1:
            for x in range(nch, stride):
                line[x] = (line[x] + line[x - nch]) & 255
        elif f == 2:
            for x in range(stride):
                line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(stride):
                a = line[x - nch] if x >= nch else 0
                line[x] = (line[x] + ((a + prev[x]) >> 1)) & 255
        elif f == 4:
            for x in range(stride):
                a = line[x - nch] if x >= nch else 0
                b = prev[x]
                c = prev[x - nch] if x >= nch else 0
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        elif f != 0:
            raise ValueError("BAD_FILTER %d" % f)
        outb += line
        prev = line
    pal = [(plte[k], plte[k + 1], plte[k + 2], 255) for k in range(0, len(plte or b""), 3)]
    cols = []
    for k in range(w * h):
        byte = outb[k // 2]
        idx = (byte >> 4) if (k % 2 == 0) else (byte & 0x0F)
        r, g, b, a = pal[idx] if idx < len(pal) else (0, 0, 0, 255)
        if trns and idx < len(trns):
            a = trns[idx]
        cols.append((r, g, b, a))
    return cols, (w, h), len(pal)


def hsv(r, g, b):
    mx, mn = max(r, g, b), min(r, g, b)
    d = mx - mn
    v = mx / 255.0
    s = 0.0 if mx == 0 else d / mx
    if d == 0:
        hh = 0.0
    elif mx == r:
        hh = (60.0 * ((g - b) / d)) % 360.0
    elif mx == g:
        hh = (60.0 * ((b - r) / d) + 120.0) % 360.0
    else:
        hh = (60.0 * ((r - g) / d) + 240.0) % 360.0
    return hh, s, v


def main():
    assert not os.path.exists(OUT), "REFUSE-OVERWRITE: " + OUT
    path = os.path.join(GAME, REL.replace("/", os.sep))
    cols, (w, h), npal = decode_bd4(path)
    b = open(path, "rb").read()
    fp = "%dB・%s・%s・LF/TAB/CR=N/A・bin(PLTE4・%dx%d)" % (
        len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8], w, h)
    n = len(cols)
    full = set(cols)
    vis = set(c for c in full if c[3] > 0)
    rgb_vis = set((c[0], c[1], c[2]) for c in cols if c[3] > 0)
    rgb_all = set((c[0], c[1], c[2]) for c in cols)
    opaq = set(c for c in full if c[3] == 255)
    semi = sum(1 for c in cols if 0 < c[3] < 255)
    alphas = sorted(set(c[3] for c in cols))
    vis_px = [(i % w, i // w, cols[i]) for i in range(n) if cols[i][3] >= 128]
    nmask = len(vis_px)
    pct_full = 100.0 * nmask / (w * h)
    fams = {}
    neutral = set()
    for (_x, _y, (r, g, bb, _a)) in vis_px:
        hh, ss, vv = hsv(r, g, bb)
        lv = int(vv * 10)
        if ss >= 0.15:
            fams.setdefault(int(hh // 30) % 12, set()).add(lv)
        else:
            neutral.add(lv)
    lv_dist = sorted((len(v) for v in fams.values()), reverse=True)
    lines = []
    lines.append("MANIFEST|件=t6_patch_bd4.py|补测授权=主理人裁定⑤|刻=%s|纯stdlib（zlib/struct/hashlib）|只读 test-1" % time.strftime("%Y-%m-%d %H:%M:%S"))
    lines.append("T6FP|%s|%s" % (REL, fp))
    lines.append("T6|%s|%dx%d|ok bd=4 ct=3|调色板=%d色|色:RGBA全=%d/不透明=%d/可见RGBA=%d/可见RGB=%d/RGB全=%d|semi%%=%.1f|密度=%.1f%%|色相族=%d(≥2阶=%d,≥3阶=%d,级数分布=%s)|中性级=%d|alpha集=%s(%d值)%s" % (
        REL, w, h, npal, len(full), len(opaq), len(vis), len(rgb_vis), len(rgb_all),
        100.0 * semi / n, pct_full, len(fams), sum(1 for k in lv_dist if k >= 2),
        sum(1 for k in lv_dist if k >= 3), lv_dist, len(neutral),
        ",".join(str(a) for a in alphas[:8]), len(alphas),
        "二值" if (semi == 0 and set(alphas) <= {0, 255}) else "渐变(semi=%d)" % semi))
    lines.append("注=此件补入 T6 量测面后 118/118 全覆盖；口径与 t6_pixel_baseline.txt 全同（D1 五口径/D2 色相族/D3 V-15/alpha集）。")
    open(OUT, "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")
    print("\n".join(lines))


if __name__ == "__main__":
    main()