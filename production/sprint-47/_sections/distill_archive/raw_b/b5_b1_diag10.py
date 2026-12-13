# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断10：alpha 阈值视图（a<128→白底隐藏，其余显 RGB）＋4× 放大。
假设：彩噪＝透明区下的 don't-care RGB；不透明区应现 coherent 美术。只读；纯标准库。"""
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
TARGETS = [("unit_hero_hillding_warrior_black.psd", 2, (100, 300, 240, 240)),
           ("unit_hero_youzi.asset", 2, (60, 200, 240, 240))]


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    for core, S, (x0, y0, cw, ch) in TARGETS:
        blob = get_blob(zf, core, bundles[core])
        w, h = probe[core]["w"], probe[core]["h"]
        rgba, _ = dec.decode_image(blob, w, h)
        stem = core.replace("unit_", "").replace(".asset", "").replace(".psd", "")
        # 全图阈值视图
        out = bytearray(w * h * 4)
        for i in range(0, len(rgba), 4):
            if rgba[i + 3] >= 128:
                out[i:i + 4] = bytes((rgba[i], rgba[i + 1], rgba[i + 2], 255))
            else:
                out[i:i + 4] = b"\xff\xff\xff\xff"
        png_write(os.path.join(OUT, stem+"_thresh.png"), w, h, out)
        # 放大裁块
        z = cw * S * ch * S * 4
        zbuf = bytearray(z)
        for cy in range(ch * S):
            sy = y0 + cy // S
            for cx in range(cw * S):
                sx = x0 + cx // S
                i = (sy * w + sx) * 4
                o = (cy * cw * S + cx) * 4
                if rgba[i + 3] >= 128:
                    zbuf[o:o + 4] = bytes((rgba[i], rgba[i + 1], rgba[i + 2], 255))
                else:
                    zbuf[o:o + 4] = b"\xff\xff\xff\xff"
        png_write(os.path.join(OUT, stem + "_thresh_zoom.png"), cw * S, ch * S, zbuf)
        print("wrote", stem, flush=True)
    zf.close()


if __name__ == "__main__":
    main()