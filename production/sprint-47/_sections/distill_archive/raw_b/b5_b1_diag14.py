# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断14：真实数据统计判定（不出图，纯指标）。
关键判据：真实美术的 ETC2 编码，修饰符表 index 必偏向小值（平色区多），
且解码后『完全相同的 RGB 三元组』会大量重复（平色+同表+同图案＝同色）。
若表 index 均匀散布于 0..15、色三元组几乎不重复 ⇒ 位域读错（解码器坏）。
同时扫表字段的候选位序，看哪个位序让表 index 最偏小。只读；纯标准库。"""
import json
import os
import sys
import zipfile
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
import b5_etc2dec as dec     # noqa: E402
from b5_scan_modes import get_blob  # noqa: E402

TARGETS = ("unit_hero_youzi.asset", "unit_hero_hillding_warrior_black.psd")
TAB_POS = (39, 38, 37, 40, 36, 35, 41, 34)


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    for core in TARGETS:
        blob = get_blob(zf, core, bundles[core])
        w, h = probe[core]["w"], probe[core]["h"]
        tx = (w + 3) // 4
        ty = (h + 3) // 4
        n = tx * ty
        rgba, stats = dec.decode_image(blob, w, h)
        print("== %s %dx%d tiles=%d modes=%s" % (core, w, h, n, dict(stats)), flush=True)

        # 1) 表 index：候选位序扫描（仅 indiv 块，避开 filler）
        for hi in TAB_POS:
            acc = 0
            cnt = 0
            hist = Counter()
            for k in range(n):
                off = k * 16
                rgb8 = blob[off:off + 8]
                if rgb8 == bytes.fromhex("fcfdffffffffffff"):
                    continue
                blk = int.from_bytes(rgb8, "big")
                if (blk >> 33) & 1:
                    continue
                t1 = dec._gb(blk, hi, 3) << 1
                t2 = dec._gb(blk, hi - 3, 3) << 1
                acc += t1 + t2
                cnt += 2
                hist[t1] += 1
            if cnt:
                top = " ".join("%d:%d" % (k, v) for k, v in sorted(hist.items()))
                print("   tbits@%d mean_idx=%.1f  t1hist %s" % (hi, acc / cnt, top), flush=True)

        # 2) 完全相同 RGB 三元组的重复度
        trip = Counter()
        for i in range(0, len(rgba), 4):
            trip[(rgba[i], rgba[i + 1], rgba[i + 2])] += 1
        tot = w * h
        top = trip.most_common(10)
        cov = sum(c for _, c in top) * 100.0 / tot
        print("   distinct_rgb=%d  top10_cover=%.1f%%  top: %s"
              % (len(trip), cov, [(tuple(k), v) for k, v in top[:6]]), flush=True)

        # 3) alpha：byte1 拆解分布 + 解码 alpha 直方
        b1 = Counter()
        mul = Counter()
        tab = Counter()
        abase = Counter()
        for k in range(n):
            a8 = blob[k * 16 + 8:k * 16 + 16]
            b1[a8[1]] += 1
            mul[a8[1] >> 4] += 1
            tab[a8[1] & 15] += 1
            abase[a8[0]] += 1
        print("   alpha byte1: distinct=%d mul_hist=%s tab_hist=%s"
              % (len(b1), " ".join("%d:%d" % (k, v) for k, v in sorted(mul.items())),
                 " ".join("%d:%d" % (k, v) for k, v in sorted(tab.items()))), flush=True)
        print("   alpha base top6:", abase.most_common(6), flush=True)
        ah = Counter()
        for i in range(3, len(rgba), 4):
            ah[min(7, rgba[i] // 32)] += 1
        print("   alpha px hist(32 bins):", " ".join("%d-%d:%d" % (k * 32, k * 32 + 31, v)
                                                    for k, v in sorted(ah.items())), flush=True)

        # 4) 块内 vs 块边界 平滑度（真图两者接近；错位解码边界远差于内部）
        din = dout = nin = nout = 0
        for y in range(h):
            row = y * w
            for x in range(1, w):
                i = (row + x) * 4
                j = (row + x - 1) * 4
                d = abs(rgba[i] - rgba[j]) + abs(rgba[i + 1] - rgba[j + 1]) + abs(rgba[i + 2] - rgba[j + 2])
                if x % 4:
                    din += d
                    nin += 1
                else:
                    dout += d
                    nout += 1
        print("   mean|dRGB| intra=%.1f boundary=%.1f ratio=%.2f"
              % (din / max(1, nin), dout / max(1, nout),
                 (dout / max(1, nout)) / max(0.001, din / max(1, nin))), flush=True)
    zf.close()


if __name__ == "__main__":
    main()
