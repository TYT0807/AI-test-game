# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断4：取真数据块逐字段打印（模式/基色/掩码位/像素），供手工对规格复核。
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

CORE = "unit_firedance_butterflyboss.asset"


def dump(zf, bundles, probe, px, py):
    blob = get_blob(zf, CORE, bundles[CORE])
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    tx = (w + 3) // 4
    txx, tyy = px // 4, py // 4
    off = (tyy * tx + txx) * 16
    blk = int.from_bytes(blob[off:off + 8], "big")
    a8 = blob[off + 8:off + 16]
    p1, p2 = blk >> 32, blk & 0xFFFFFFFF
    diffbit = (blk >> 33) & 1
    flipbit = (blk >> 32) & 1
    print("== pixel (%d,%d) tile (%d,%d) off=%d ==" % (px, py, txx, tyy, off))
    print("  rgb8:", blob[off:off + 8].hex(), " alpha8:", a8.hex())
    print("  diffbit=%d flipbit=%d" % (diffbit, flipbit))
    if diffbit == 0:
        c1 = tuple(dec._exp4(dec._gb(blk, b, 4)) for b in (63, 55, 47))
        c2 = tuple(dec._exp4(dec._gb(blk, b, 4)) for b in (59, 51, 43))
        print("  indiv c1=%s c2=%s" % (c1, c2))
    else:
        base = tuple(dec._gb(blk, b, 5) for b in (63, 55, 47))
        d = tuple(dec._s3(dec._gb(blk, b, 3)) for b in (58, 50, 42))
        print("  base=%s diff=%s -> r=%d g=%d b=%d" % (
            base, d, base[0] + d[0], base[1] + d[1], base[2] + d[2]))
    t1 = dec._gb(blk, 39, 3)
    t2 = dec._gb(blk, 36, 3)
    print("  table1=%d table2=%d (idx<<1)" % (t1, t2))
    msb = p2 >> 16
    lsb = p2 & 0xFFFF
    px_out = dec.decode_block(blob[off:off + 8], a8)
    for yy in range(4):
        line = []
        for xx in range(4):
            p = yy * 4 + xx
            s = 4 * xx + yy
            raw = (((msb >> s) & 1) << 1) | ((lsb >> s) & 1)
            line.append("(%d,%d)s=%draw=%d->%s" % (xx, yy, s, raw, px_out[p][:3]))
        print("   ", " ".join(line))
    print("  alpha bytes->plane:", [px_out[p][3] for p in range(16)])


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    dump(zf, bundles, probe, 100, 100)   # 噪点区
    dump(zf, bundles, probe, 400, 20)    # 平背景区
    zf.close()


if __name__ == "__main__":
    main()