# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断：RGB 平面与 alpha 平面分离渲染＋alpha 消费序对照（col vs row）。
只读 APK；纯标准库；产物只落 blade5/selftest/diag/。"""
import collections
import json
import os
import sys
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
TARGETS = ["unit_firedance_butterflyboss.asset", "unit_hero_youzi.asset"]


def alpha_plane(blob, w, h, order):
    tx = (w + 3) // 4
    ty = (h + 3) // 4
    out = bytearray(w * h)
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            a8 = blob[off + 8:off + 16]
            base = a8[0]
            at = dec.ALPHA_TABLE[a8[1]]
            for x in range(4):
                for y in range(4):
                    g = x * 4 + y if order == "col" else y * 4 + x
                    b0 = g * 3
                    idx = (((a8[2 + b0 // 8] >> (7 - b0 % 8)) & 1) << 2) | \
                          (((a8[2 + (b0 + 1) // 8] >> (7 - (b0 + 1) % 8)) & 1) << 1) | \
                          ((a8[2 + (b0 + 2) // 8] >> (7 - (b0 + 2) % 8)) & 1)
                    X = txx * 4 + x
                    Y = tyy * 4 + y
                    if X < w and Y < h:
                        out[Y * w + X] = dec._clamp(base + at[idx])
    return out


def smooth(plane, w, h):
    same = tot = 0
    for y in range(h):
        row = y * w
        for x in range(w - 1):
            tot += 1
            if plane[row + x] == plane[row + x + 1]:
                same += 1
    return round(100.0 * same / tot, 1)


def buckets(plane):
    c = collections.Counter()
    for v in plane:
        if v == 0:
            c["a0"] += 1
        elif v == 255:
            c["a255"] += 1
        elif v < 64:
            c["lo"] += 1
        elif v < 192:
            c["mid"] += 1
        else:
            c["hi"] += 1
    n = len(plane)
    return {k: round(100.0 * c[k] / n, 1) for k in ("a0", "lo", "mid", "hi", "a255") if c[k]}


def gray(plane, w, h):
    out = bytearray(w * h * 4)
    for i, v in enumerate(plane):
        out[4 * i] = out[4 * i + 1] = out[4 * i + 2] = v
        out[4 * i + 3] = 255
    return out


def main():
    os.makedirs(OUT, exist_ok=True)
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    for core in TARGETS:
        stem = core.replace("unit_", "").replace(".asset", "").replace(".psd", "")
        blob = get_blob(zf, core, bundles[core])
        w, h = probe[core]["w"], probe[core]["h"]
        rgba, _ = dec.decode_image(blob, w, h)
        rgbop = bytearray(rgba)
        for i in range(3, len(rgbop), 4):
            rgbop[i] = 255
        png_write(os.path.join(OUT, stem + "_rgb_opaque.png"), w, h, rgbop)
        acol = alpha_plane(blob, w, h, "col")
        arow = alpha_plane(blob, w, h, "row")
        print(core, "h-smooth col:", smooth(acol, w, h), " row:", smooth(arow, w, h))
        print("  buckets col:", buckets(acol), " row:", buckets(arow))
        png_write(os.path.join(OUT, stem + "_alpha_col.png"), w, h, gray(acol, w, h))
        png_write(os.path.join(OUT, stem + "_alpha_row.png"), w, h, gray(arow, w, h))
        print("  wrote:", stem + "_rgb_opaque/_alpha_col/_alpha_row", flush=True)
    zf.close()
    print("diag done")


if __name__ == "__main__":
    main()