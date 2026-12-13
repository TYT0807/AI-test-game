# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断6：hillding 不透明区真块逐字段 dump＋全书 escape 位统计。
只读 APK；纯标准库。"""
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

CORE = "unit_hero_hillding_warrior_black.psd"


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    blob = get_blob(zf, CORE, bundles[CORE])
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    tx = (w + 3) // 4
    ty = (h + 3) // 4
    # escape 位统计（GL 规范口径：bit63-62==0b10 → ETC2 扩展模式）
    top2 = {}
    esc_sel = {}
    for i in range(0, tx * ty * 16, 16):
        b0 = blob[i]
        t = b0 >> 6
        top2[t] = top2.get(t, 0) + 1
        if t == 2:
            esc_sel[(b0 >> 3) & 7] = esc_sel.get((b0 >> 3) & 7, 0) + 1
    print("top2 hist:", top2, " escape sel(59T=0,58H=1,planar=2):", esc_sel)
    # 找 alpha 全 255 附近的彩色块 dump
    dumped = 0
    for tyy in range(60, 70):
        for txx in range(60, 70):
            off = (tyy * tx + txx) * 16
            rgb8 = blob[off:off + 8]
            a8 = blob[off + 8:off + 16]
            if rgb8 == bytes.fromhex("fcfdffffffffffff"):
                continue
            blk = int.from_bytes(rgb8, "big")
            diffbit = (blk >> 33) & 1
            info = ["tile(%d,%d)" % (txx, tyy), rgb8.hex(), a8.hex(),
                    "diff=%d flip=%d" % (diffbit, (blk >> 32) & 1)]
            if diffbit:
                r = dec._gb(blk, 63, 5) + dec._s3(dec._gb(blk, 58, 3))
                g = dec._gb(blk, 55, 5) + dec._s3(dec._gb(blk, 50, 3))
                b = dec._gb(blk, 47, 5) + dec._s3(dec._gb(blk, 42, 3))
                mode = ("T" if (r < 0 or r > 31) else "H" if (g < 0 or g > 31)
                        else "planar" if (b < 0 or b > 31) else "diff")
                info.append("rgbsum=%d,%d,%d mode=%s" % (r, g, b, mode))
            px = dec.decode_block(rgb8, a8)
            info.append("px0=%s px5=%s px10=%s px15=%s" % (px[0][:3], px[5][:3], px[10][:3], px[15][:3]))
            print(" ", " | ".join(info))
            dumped += 1
            if dumped >= 12:
                break
        if dumped >= 12:
            break
    zf.close()


if __name__ == "__main__":
    main()