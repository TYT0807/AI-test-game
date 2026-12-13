# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断8：真 4× 近邻放大裁块（hillding 中部 240×240 → 960×960）。
只读；纯标准库。"""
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


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    for core, (x0, y0) in (("unit_hero_hillding_warrior_black.psd", (80, 200)),
                           ("unit_magic_bossdemonform.asset", (400, 600))):
        blob = get_blob(zf, core, bundles[core])
        w, h = probe[core]["w"], probe[core]["h"]
        rgba, _ = dec.decode_image(blob, w, h)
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
                    v = rgba[i + k] * a // 255
                    out[o + k] = v
                out[o + 3] = 255
        stem = core.replace("unit_", "").replace(".asset", "").replace(".psd", "")
        p = os.path.join(OUT, stem + "_zoom4.png")
        png_write(p, cw * S, ch * S, out)
        print("wrote", p, flush=True)
    zf.close()


if __name__ == "__main__":
    main()