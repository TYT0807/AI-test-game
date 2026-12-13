# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断9：diffflip 掩码位映射变体全扫（h/v 邻同 RGB 指标）＋最优者出放大裁块。
只读；纯标准库。"""
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
import b5_etc2dec as dec     # noqa: E402
from b5_scan_modes import get_blob  # noqa: E402
from b5_b1_selftest import png_write  # noqa: E402

OUT = os.path.join(HERE, "selftest", "diag")
CORE = "unit_hero_hillding_warrior_black.psd"
UN = dec.UNSCRAMBLE
CP = dec.COMPRESS_PARAMS
EX = dec._exp4
E5 = dec._exp5
CL = dec._clamp


def df_variant(blk, flipbit, diffbit, sfn, swap):
    p2 = blk & 0xFFFFFFFF
    msb = p2 >> 16
    lsb = p2 & 0xFFFF
    if swap:
        msb, lsb = lsb, msb
    if diffbit == 0:
        c = ((EX(dec._gb(blk, 63, 4)), EX(dec._gb(blk, 55, 4)), EX(dec._gb(blk, 47, 4))),
             (EX(dec._gb(blk, 59, 4)), EX(dec._gb(blk, 51, 4)), EX(dec._gb(blk, 43, 4))))
    else:
        base = (dec._gb(blk, 63, 5), dec._gb(blk, 55, 5), dec._gb(blk, 47, 5))
        d = (dec._s3(dec._gb(blk, 58, 3)), dec._s3(dec._gb(blk, 50, 3)), dec._s3(dec._gb(blk, 42, 3)))
        c = (tuple(E5(v) for v in base),
             tuple(E5(max(0, min(31, base[i] + d[i]))) for i in range(3)))
    tabs = (dec._gb(blk, 39, 3) << 1, dec._gb(blk, 36, 3) << 1)
    out = []
    for p in range(16):
        x = p % 4
        y = p // 4
        half = (x >> 1) if flipbit == 0 else (y >> 1)
        s = sfn(x, y)
        raw = (((msb >> s) & 1) << 1) | ((lsb >> s) & 1)
        idx = UN[raw]
        mod = CP[tabs[half]][idx]
        col = c[half]
        out.append((CL(col[0] + mod), CL(col[1] + mod), CL(col[2] + mod)))
    return out


def decode_variant(blob, w, h, sfn, swap):
    tx = (w + 3) // 4
    out = bytearray(w * h * 4)
    for tyy in range((h + 3) // 4):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            blk = int.from_bytes(blob[off:off + 8], "big")
            diffbit = (blk >> 33) & 1
            flipbit = (blk >> 32) & 1
            if diffbit:
                r = dec._gb(blk, 63, 5) + dec._s3(dec._gb(blk, 58, 3))
                g = dec._gb(blk, 55, 5) + dec._s3(dec._gb(blk, 50, 3))
                b = dec._gb(blk, 47, 5) + dec._s3(dec._gb(blk, 42, 3))
                if r < 0 or r > 31 or g < 0 or g > 31 or b < 0 or b > 31:
                    px = dec.decode_block(blob[off:off + 8], blob[off + 8:off + 16])
                    for p, t in enumerate(px):
                        X = txx * 4 + p % 4
                        Y = tyy * 4 + p // 4
                        if X < w and Y < h:
                            i = (Y * w + X) * 4
                            out[i:i + 4] = bytes(t)
                    continue
            px = df_variant(blk, flipbit, diffbit, sfn, swap)
            for p, t in enumerate(px):
                X = txx * 4 + p % 4
                Y = tyy * 4 + p // 4
                if X < w and Y < h:
                    i = (Y * w + X) * 4
                    a8 = blob[off + 8:off + 16]
                    base = a8[0]
                    at = dec.ALPHA_TABLE[a8[1]]
                    g0 = (p % 4) * 4 + p // 4
                    b0 = g0 * 3
                    idx = (((a8[2 + b0 // 8] >> (7 - b0 % 8)) & 1) << 2) | \
                          (((a8[2 + (b0 + 1) // 8] >> (7 - (b0 + 1) % 8)) & 1) << 1) | \
                          ((a8[2 + (b0 + 2) // 8] >> (7 - (b0 + 2) % 8)) & 1)
                    out[i] = t[0]
                    out[i + 1] = t[1]
                    out[i + 2] = t[2]
                    out[i + 3] = CL(base + at[idx]) if base < 128 else CL(base - 256 + at[idx])
    return out


def smoothness(rgba, w, h):
    sh = sv = th = tv = 0
    for y in range(h):
        row = y * w * 4
        for x in range(w - 1):
            i = row + x * 4
            th += 1
            if rgba[i] == rgba[i + 4] and rgba[i + 1] == rgba[i + 5] and rgba[i + 2] == rgba[i + 6]:
                sh += 1
        if y + 1 < h:
            n = row + w * 4
            for x in range(w):
                i = row + x * 4
                j = n + x * 4
                tv += 1
                if rgba[i] == rgba[j] and rgba[i + 1] == rgba[j + 1] and rgba[i + 2] == rgba[j + 2]:
                    sv += 1
    return round(100.0 * sh / th, 1), round(100.0 * sv / tv, 1)


VARIANTS = {
    "cur_4x_y": (lambda x, y: 4 * x + y, False),
    "row_y4x": (lambda x, y: y * 4 + x, False),
    "flip_y4x": (lambda x, y: 4 * x + y, True),
    "flip_row": (lambda x, y: y * 4 + x, True),
    "bitrev": (lambda x, y: 15 - (4 * x + y), False),
    "bitrev_row": (lambda x, y: 15 - (y * 4 + x), False),
}


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    blob = get_blob(zf, CORE, bundles[CORE])
    zf.close()
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    best = None
    for name, (sfn, swap) in VARIANTS.items():
        t0 = time.time()
        rgba = decode_variant(blob, w, h, sfn, swap)
        sh, sv = smoothness(rgba, w, h)
        print("%-12s h=%s v=%s (%.0fs)" % (name, sh, sv, time.time() - t0), flush=True)
        if best is None or sh + sv > best[1]:
            best = (name, sh + sv, rgba)
    print("best:", best[0])
    # 最优者放大裁块
    rgba = best[2]
    x0, y0 = 80, 200
    cw = ch = 240
    S = 4
    out = bytearray(cw * S * ch * S * 4)
    for cy in range(ch * S):
        sy = y0 + cy // S
        for cx in range(cw * S):
            sx = x0 + cx // S
            i = (sy * w + sx) * 4
            a = rgba[i + 3]
            o = (cy * cw * S + cx) * 4
            for k in range(3):
                out[o + k] = rgba[i + k] * a // 255
            out[o + 3] = 255
    png_write(os.path.join(OUT, "hillding_best_%s.png" % best[0]), cw * S, ch * S, out)


if __name__ == "__main__":
    main()