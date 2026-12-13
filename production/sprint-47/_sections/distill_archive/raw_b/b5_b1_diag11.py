# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断11：按模式归因。每块分类（filler/indiv/diff/T/H/planar），
统计各类的『块内离散色数』与『块内相邻不同色率』，出模式掩码图（每块按类涂色），
并 dump 若干高噪 indiv 块供手工核规范。只读；纯标准库。"""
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
CORE = "unit_hero_hillding_warrior_black.psd"
MODE_COL = {"filler": (255, 255, 255), "indiv": (255, 0, 0), "diff": (0, 255, 0),
            "T": (0, 0, 255), "H": (255, 255, 0), "planar": (255, 0, 255),
            "other": (128, 128, 128)}


def classify(rgb8):
    if rgb8 == bytes.fromhex("fcfdffffffffffff"):
        return "filler", None
    blk = int.from_bytes(rgb8, "big")
    diffbit = (blk >> 33) & 1
    if not diffbit:
        return "indiv", None
    r = dec._gb(blk, 63, 5) + dec._s3(dec._gb(blk, 58, 3))
    g = dec._gb(blk, 55, 5) + dec._s3(dec._gb(blk, 50, 3))
    b = dec._gb(blk, 47, 5) + dec._s3(dec._gb(blk, 42, 3))
    if r < 0 or r > 31:
        return "T", (blk >> 59) & 1
    if g < 0 or g > 31:
        return "H", (blk >> 58) & 1
    if b < 0 or b > 31:
        return "planar", None
    return "diff", None


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    blob = get_blob(zf, CORE, bundles[CORE])
    zf.close()
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    tx = (w + 3) // 4
    ty = (h + 3) // 4
    rgba, _ = dec.decode_image(blob, w, h)

    stats = {}
    mask = bytearray(w * h * 4)
    noisy_indiv = []
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            mode, sel = classify(blob[off:off + 8])
            px = [tuple(rgba[((tyy * 4 + p // 4) * w + txx * 4 + p % 4) * 4:
                             ((tyy * 4 + p // 4) * w + txx * 4 + p % 4) * 4 + 3])
                  for p in range(16)]
            nd = len(set(px))
            diff_adj = 0
            tot_adj = 0
            for p in range(16):
                x, y = p % 4, p // 4
                if x + 1 < 4:
                    tot_adj += 1
                    diff_adj += px[p] != px[p + 1]
                if y + 1 < 4:
                    tot_adj += 1
                    diff_adj += px[p] != px[p + 4]
            st = stats.setdefault(mode, [0, 0, 0, {}])
            st[0] += 1
            st[1] += nd
            st[2] += diff_adj * 100 // max(1, tot_adj)
            st[3][sel] = st[3].get(sel, 0) + 1
            mc = MODE_COL[mode]
            for yy in range(4):
                Y = tyy * 4 + yy
                if Y >= h:
                    break
                for xx in range(4):
                    X = txx * 4 + xx
                    if X >= w:
                        continue
                    i = (Y * w + X) * 4
                    mask[i:i + 4] = bytes(mc + (255,))
            if mode == "indiv" and nd >= 7 and len(set(c[0] for c in px)) <= 2:
                noisy_indiv.append((tyy, txx, nd))
    png_write(os.path.join(OUT, CORE.split(".")[0] + "_modes.png"), w, h, mask)
    for m, (n, s_nd, s_adj, sels) in sorted(stats.items()):
        print("%-7s n=%-6d avg_distinct=%.2f avg_intra_diffadj=%.1f%% sels=%s"
              % (m, n, s_nd / n, s_adj / n, dict(sorted(sels.items(), key=lambda kv: -kv[1])[:4])))
    print("noisy indiv candidates:", len(noisy_indiv), noisy_indiv[:6])
    # dump 前 6 个高噪 indiv 块（若不足放宽条件）
    if len(noisy_indiv) < 6:
        noisy_indiv = [(tyy, txx, len(set(
            tuple(rgba[((tyy * 4 + p // 4) * w + txx * 4 + p % 4) * 4:
                       ((tyy * 4 + p // 4) * w + txx * 4 + p % 4) * 4 + 3])
            for p in range(16))))
            for tyy in range(50, ty - 1) for txx in range(50, tx - 1)
            if classify(blob[(tyy * tx + txx) * 16:(tyy * tx + txx) * 16 + 8])[0] == "indiv"][:6]
    for (tyy, txx, nd) in noisy_indiv[:6]:
        off = (tyy * tx + txx) * 16
        rgb8 = blob[off:off + 8]
        blk = int.from_bytes(rgb8, "big")
        c1 = (dec._exp4(dec._gb(blk, 63, 4)), dec._exp4(dec._gb(blk, 55, 4)), dec._exp4(dec._gb(blk, 47, 4)))
        c2 = (dec._exp4(dec._gb(blk, 59, 4)), dec._exp4(dec._gb(blk, 51, 4)), dec._exp4(dec._gb(blk, 43, 4)))
        print("tile(%d,%d) %s nd=%d c1=%s c2=%s t1=%d t2=%d flip=%d" % (
            txx, tyy, rgb8.hex(), nd, c1, c2,
            dec._gb(blk, 39, 3) << 1, dec._gb(blk, 36, 3) << 1, (blk >> 32) & 1))
        for p in range(16):
            print("   p%2d (%d,%d) %s" % (p, p % 4, p // 4,
                  tuple(rgba[((tyy * 4 + p // 4) * w + txx * 4 + p % 4) * 4:
                             ((tyy * 4 + p // 4) * w + txx * 4 + p % 4) * 4 + 3])))


if __name__ == "__main__":
    main()