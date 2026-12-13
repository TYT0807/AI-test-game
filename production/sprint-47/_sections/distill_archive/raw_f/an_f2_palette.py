# -*- coding: utf-8 -*-
"""S47・票F・F2 像素面：逐 unit 图集页的色板族与明度/饱和分布（自写 ASTC 解码・内存内统计）。
口径直接复用票B 的 `b5_t6_cross.d12`（T6 同标尺：D1 可见RGB／D2 色相族明度级数）・另加
色相 12 族像素占比、饱和/明度直方图、暖冷比・**只落聚合数・零像素入表**。
⛔ 写 _distill_raw（只读）・⛔ 图像解码库（用票B 自写解码器）・产物只落 anatomy/。"""
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
import an_source as an  # noqa: E402

an.check()
pe = an.apply()
import b5_astcdec as astc  # noqa: E402
import b5_b2_boards as bb  # noqa: E402
from b5_t6_cross import d12  # noqa: E402
from t6_pixel_baseline import hsv  # noqa: E402

BLK = {48: 4, 50: 6, 51: 8}
OUT = os.path.join(HERE, "f2_palette.jsonl")
STRIDE = 4


def hue_stats(rgba, w, h, stride=STRIDE):
    fam = [0] * 12
    achro = 0
    vis = set()
    sat = [0] * 8
    val = [0] * 8
    warm = cool = 0
    n = 0
    step = max(1, stride)
    for y in range(h):
        row = y * w * 4
        for x in range(0, w, step):
            i = row + x * 4
            r, g, b, a = rgba[i], rgba[i + 1], rgba[i + 2], rgba[i + 3]
            if a < 128:
                continue
            n += 1
            vis.add((r, g, b))
            hh, ss, vv = hsv(r, g, b)
            sat[min(7, int(ss * 8))] += 1
            val[min(7, int(vv * 8))] += 1
            if ss < 0.15:
                achro += 1
            else:
                k = int(hh * 12) % 12
                fam[k] += 1
                warm += 1 if (k <= 3 or k >= 10) else 0
                cool += 1 if 4 <= k <= 9 else 0
    return {"samp_px": n, "samp_rgb": len(vis), "fam_px": fam, "achro_px": achro,
            "sat_hist": sat, "val_hist": val, "warm_px": warm, "cool_px": cool}


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    fh = open(OUT, "w", encoding="utf-8", newline="\n")
    t0 = time.time()
    n = nerr = 0
    for core, entry in sorted(bundles.items()):
        try:
            got = list(bb.iter_textures(zf, entry, core))
        except Exception as ex:
            fh.write(json.dumps({"core": core, "err": "%s:%s" % (type(ex).__name__, str(ex)[:100])},
                                ensure_ascii=False) + "\n")
            nerr += 1
            continue
        for meta, blob in got:
            w, h = meta.get("width"), meta.get("height")
            f = meta.get("fmt") or meta.get("textureformat")
            if not w or not h:
                continue
            try:
                if f == 4:
                    rgba = blob[:w * h * 4]
                else:
                    rgba, _st = astc.decode_image(blob, w, h, bw=BLK[f], bh=BLK[f])
            except Exception as ex:
                fh.write(json.dumps({"core": core, "name": meta.get("name"),
                                     "err": "decode:%s:%s" % (type(ex).__name__, str(ex)[:90])},
                                    ensure_ascii=False) + "\n")
                nerr += 1
                continue
            rec = {"core": core, "name": meta.get("name"), "w": w, "h": h, "fmt": f,
                   "stride": STRIDE, "px": w * h}
            rec.update(d12(rgba, w, h))
            rec.update(hue_stats(rgba, w, h))
            fh.write(json.dumps(rec, ensure_ascii=False) + "\n")
            n += 1
        if n % 50 == 0:
            print("[%d tex] %.0fs err=%d" % (n, time.time() - t0, nerr), flush=True)
    fh.close()
    zf.close()
    print("done tex=%d err=%d in %.0fs -> %s" % (n, nerr, time.time() - t0, OUT))


if __name__ == "__main__":
    main()
