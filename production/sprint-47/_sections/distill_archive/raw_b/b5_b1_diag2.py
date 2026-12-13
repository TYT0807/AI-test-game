# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断2：①blob 起始字节偏移扫描（错位⇒块界错⇒全盘噪点）；
②逐模式 distinct-color 违例（indiv/diff 每块≤2、T/H≤4 为规格硬限，违例＝该模式解码坏）。
只读 APK；纯标准库；产物只落 blade5/selftest/diag/。"""
import collections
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

OUT = os.path.join(HERE, "selftest", "diag")
CORE = "unit_hero_youzi.asset"


def metrics(rgba, w, h):
    same = tot = 0
    for y in range(h):
        row = y * w * 4
        for x in range(w - 1):
            i = row + x * 4
            tot += 1
            if rgba[i] == rgba[i + 4] and rgba[i + 1] == rgba[i + 5] and rgba[i + 2] == rgba[i + 6]:
                same += 1
    rgb_smooth = round(100.0 * same / tot, 1)
    asame = atot = 0
    for y in range(h):
        row = y * w
        for x in range(w - 1):
            atot += 1
            if rgba[(row + x) * 4 + 3] == rgba[(row + x + 1) * 4 + 3]:
                asame += 1
    return rgb_smooth, round(100.0 * asame / atot, 1)


def main():
    os.makedirs(OUT, exist_ok=True)
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    blob = get_blob(zf, CORE, bundles[CORE])
    zf.close()
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    tx = (w + 3) // 4
    print("== shift sweep (blob len %d, need %d) ==" % (len(blob), tx * ((h + 3) // 4) * 16))
    for sh in range(-8, 9):
        if sh < 0 or sh + tx * ((h + 3) // 4) * 16 > len(blob):
            continue
        sub = blob[sh:sh + tx * ((h + 3) // 4) * 16]
        rgba, _ = dec.decode_image(sub, w, h)
        rs, als = metrics(rgba, w, h)
        print("  shift %+d: rgb_smooth=%s alpha_smooth=%s" % (sh, rs, als), flush=True)

    print("== per-mode distinct-color violation (shift 0) ==")
    rgba, stats = dec.decode_image(blob, w, h)
    viol = collections.Counter()
    totm = collections.Counter()
    for tyy in range((h + 3) // 4):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            blk = int.from_bytes(blob[off:off + 8], "big")
            diffbit = (blk >> 33) & 1
            if diffbit == 0:
                mode = "indiv"
            else:
                r = dec._gb(blk, 63, 5) + dec._s3(dec._gb(blk, 58, 3))
                g = dec._gb(blk, 55, 5) + dec._s3(dec._gb(blk, 50, 3))
                b = dec._gb(blk, 47, 5) + dec._s3(dec._gb(blk, 42, 3))
                mode = ("T" if (r < 0 or r > 31) else
                        "H" if (g < 0 or g > 31) else
                        "planar" if (b < 0 or b > 31) else "diff")
            px = dec.decode_block(blob[off:off + 8], blob[off + 8:off + 16])
            d = len({(t[0], t[1], t[2]) for t in px})
            totm[mode] += 1
            cap = {"indiv": 2, "diff": 2, "T": 4, "H": 4}.get(mode, 99)
            if d > cap:
                viol[mode] += 1
    print("  blocks per mode:", dict(totm))
    print("  violation blocks:", dict(viol))


if __name__ == "__main__":
    main()