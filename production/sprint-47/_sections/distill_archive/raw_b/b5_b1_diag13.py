# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断13：换样本对照。用不同单位（宠物/灯/堆/狼/角色）解码，
出全图阈值缩略＋中心 3× 放大裁块＋统计，判定『噪点』是解码器坏还是这批贴图本就如此。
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
TARGETS = ["unit_pet_cat.psd", "unit_arab_lamp.asset", "unit_other_pile.psd",
           "unit_forest_graywolf.asset", "unit_cn_li.asset", "unit_bat_bite.asset"]


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    for core in TARGETS:
        entry = bundles.get(core)
        if not entry:
            print(core, "MISSING")
            continue
        rec = pe.extract_one(zf, entry, core)
        texs = rec.get("textures") or []
        if not texs:
            print(core, "no texture:", rec.get("errors"))
            continue
        t = texs[0]
        w, h = t["width"], t["height"]
        blob = get_blob(zf, core, entry)
        if blob is None:
            print(core, "no blob")
            continue
        need = ((w + 3) // 4) * ((h + 3) // 4) * 16
        rgba, stats = dec.decode_image(blob, w, h)
        stem = core.replace("unit_", "")
        # 统计
        n_op = sum(1 for i in range(3, len(rgba), 4) if rgba[i] >= 128)
        sr = sg = sb = 0
        for i in range(0, len(rgba), 4):
            if rgba[i + 3] >= 128:
                sr += rgba[i]
                sg += rgba[i + 1]
                sb += rgba[i + 2]
        n_op = max(1, n_op)
        print("%-28s %dx%d len=%d need=%d opaque%%=%.1f meanRGB=(%d,%d,%d) modes=%s"
              % (core, w, h, len(blob), need, 100.0 * n_op / (w * h),
                 sr // n_op, sg // n_op, sb // n_op, dict(stats)), flush=True)
        # 全图阈值视图（半尺寸）
        sw, sh = w // 2 or 1, h // 2 or 1
        th = bytearray(sw * sh * 4)
        for y in range(sh):
            for x in range(sw):
                i = ((y * 2) * w + x * 2) * 4
                o = (y * sw + x) * 4
                th[o:o + 4] = bytes((rgba[i], rgba[i + 1], rgba[i + 2], 255)) if rgba[i + 3] >= 128 else b"\xff\xff\xff\xff"
        png_write(os.path.join(OUT, stem + "_half.png"), sw, sh, th)
        # 中心 3× 放大（120×120 → 360×360）
        cw = ch = 120
        S = 3
        x0, y0 = max(0, w // 2 - cw // 2), max(0, h // 2 - ch // 2)
        z = bytearray(cw * S * ch * S * 4)
        for cy in range(ch * S):
            sy = y0 + cy // S
            for cx in range(cw * S):
                sx = x0 + cx // S
                i = (sy * w + sx) * 4
                o = (cy * cw * S + cx) * 4
                z[o:o + 4] = bytes((rgba[i], rgba[i + 1], rgba[i + 2], 255)) if rgba[i + 3] >= 128 else b"\xff\xff\xff\xff"
        png_write(os.path.join(OUT, stem + "_zoom3.png"), cw * S, ch * S, z)
        json.dump({"core": core, "w": w, "h": h, "opaque_frac": round(100.0 * n_op / (w * h), 1),
                   "mean_rgb": [sr // n_op, sg // n_op, sb // n_op], "modes": dict(stats)},
                  open(os.path.join(OUT, "diag13_" + stem + ".json"), "w", encoding="utf-8"))
    zf.close()


if __name__ == "__main__":
    main()