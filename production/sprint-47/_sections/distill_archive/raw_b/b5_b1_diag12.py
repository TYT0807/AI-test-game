# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断12：行跨度（stride）真实性检验。
指标＝blob[i] 与 blob[i+s] 的平均绝对差（真实图像相邻行相似 ⇒ 正确 s 处取极小）。
同时扫 16 倍数与非 16 倍数。只读；纯标准库。"""
import json
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
from b5_scan_modes import get_blob  # noqa: E402

TARGETS = ("unit_hero_youzi.asset", "unit_hero_hillding_warrior_black.psd")
SAMPLE_ROWS = 60


def cost(blob, s, nrow):
    """在全 blob 上均匀取 nrow 个『相邻行对』比较（避开顶部纯背景区）。"""
    tot = cnt = 0
    span = len(blob) - 2 * s
    if span <= 0:
        return 1e9
    for k in range(nrow):
        base = (k * span) // nrow
        for i in range(0, min(s, 2048), 4):
            if base + i + s < len(blob):
                tot += abs(blob[base + i] - blob[base + i + s])
                cnt += 1
    return tot / max(1, cnt)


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
        true_s = tx * 16
        print("== %s %dx%d tx=%d ty=%d true_stride=%d len=%d" % (core, w, h, tx, ty, true_s, len(blob)))
        best = []
        tc = cost(blob, true_s, SAMPLE_ROWS)
        for tx2 in range(1, tx * 2 + 1):
            s = tx2 * 16
            if s * 2 > len(blob):
                continue
            c = cost(blob, s, SAMPLE_ROWS)
            best.append((c, tx2))
        best.sort()
        print("   true tx=%d cost=%.1f | top5 candidates:" % (tx, tc),
              [("tx=%d" % t, round(c, 1)) for c, t in best[:5]])
        # 起点字节偏移检验（若 blob_start 偏了几字节，正确 s 下也应有更低极小）
        offs = []
        for o in range(0, 16):
            offs.append((cost(blob[o:], true_s, SAMPLE_ROWS), o))
        offs.sort()
        print("   offset@true_stride top3:", [(o, round(c, 1)) for c, o in offs[:3]])
    zf.close()


if __name__ == "__main__":
    main()