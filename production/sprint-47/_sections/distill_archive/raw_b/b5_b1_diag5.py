# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断5：换样本（hillding_warrior / bossdemonform 板化）＋youzi 转置对照。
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
from b5_b1_selftest import png_write, checker_composite  # noqa: E402

OUT = os.path.join(HERE, "selftest", "diag")


def board(zf, bundles, probe, core, transpose=False):
    blob = get_blob(zf, core, bundles[CORE_IDX[core]] if False else bundles[core])
    w, h = probe[core]["w"], probe[core]["h"]
    if transpose:
        w, h = h, w
    rgba, stats = dec.decode_image(blob, w, h)
    stem = core.replace("unit_", "").replace(".asset", "").replace(".psd", "")
    if transpose:
        stem += "_T"
    png_write(os.path.join(OUT, stem + "_checker.png"), w, h,
              checker_composite(rgba, w, h))
    print(core, "transpose=", transpose, "modes=", stats, flush=True)


CORE_IDX = {}


def main():
    os.makedirs(OUT, exist_ok=True)
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    board(zf, bundles, probe, "unit_hero_hillding_warrior_black.psd")
    board(zf, bundles, probe, "unit_magic_bossdemonform.asset")
    board(zf, bundles, probe, "unit_hero_youzi.asset", transpose=True)
    zf.close()


if __name__ == "__main__":
    main()