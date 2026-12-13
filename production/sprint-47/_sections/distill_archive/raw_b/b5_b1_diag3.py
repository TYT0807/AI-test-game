# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断3：块内字节布局变体（rgb/alpha 半区互换、64 位小端）渲染对照。
只读 APK；纯标准库；产物只落 blade5/selftest/diag/。"""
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
CORE = "unit_hero_youzi.asset"


def remap(blob, tx, ty, mode):
    """按布局变体重排 16B 块：rgb 半区与 alpha 半区顺序、64 位端序。"""
    out = bytearray(len(blob))
    for i in range(0, len(blob), 16):
        r = blob[i:i + 8]
        a = blob[i + 8:i + 16]
        if mode == "be":            # 现状：[rgb BE][alpha]
            out[i:i + 8] = r
            out[i + 8:i + 16] = a
        elif mode == "swap":        # [alpha][rgb]
            out[i:i + 8] = a
            out[i + 8:i + 16] = r
        elif mode == "le":          # 整块 64 位小端
            out[i:i + 8] = r[::-1]
            out[i + 8:i + 16] = a
        elif mode == "le_swap":
            out[i:i + 8] = a[::-1]
            out[i + 8:i + 16] = r[::-1]
    return out


def main():
    os.makedirs(OUT, exist_ok=True)
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    blob = get_blob(zf, CORE, bundles[CORE])
    zf.close()
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    for mode in ("be", "swap", "le", "le_swap"):
        rb = remap(blob, (w + 3) // 4, (h + 3) // 4, mode)
        rgba, _ = dec.decode_image(rb, w, h)
        rgbop = bytearray(rgba)
        for i in range(3, len(rgbop), 4):
            rgbop[i] = 255
        p = os.path.join(OUT, "youzi_layout_%s.png" % mode)
        png_write(p, w, h, rgbop)
        # 平滑度粗指标：水平邻同 RGB
        same = tot = 0
        for y in range(h):
            row = y * w * 4
            for x in range(w - 1):
                i = row + x * 4
                tot += 1
                if rgba[i] == rgba[i + 4] and rgba[i + 1] == rgba[i + 5] and rgba[i + 2] == rgba[i + 6]:
                    same += 1
        print(mode, "rgb_smooth=", round(100.0 * same / tot, 1), flush=True)


if __name__ == "__main__":
    main()