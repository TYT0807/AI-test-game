# -*- coding: utf-8 -*-
"""S47・票B 自证调试16：np3 专属两处的变体扫描。
np1/np2 全对、np3/np4 全错 ⇒ 嫌疑只在 select_partition 里 "partition_count==3→shift 6"
与 post-info 里 "3 分区 → 5 个 extra CEM 位"。本件穷举这两处的变体，
统计各变体下「np3 块完全正确」的数量。只读，纯标准库。"""
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

ORIG = ac._select_partition
DEC = ac.decode_block


def make_shift(variant):
    """variant: (which, val, cond) —— which 决定 6 放在 sh1 还是 sh2 分支。"""
    def sp(seed, x, y, z, nparts, small):
        if nparts == 1:
            return 0
        if small:
            x <<= 1
            y <<= 1
            z <<= 1
        s = (seed + (nparts - 1) * 1024) & ac._M32
        rnum = ac._hash52(s)
        v = [0] * 12
        for i, sh in enumerate((0, 4, 8, 12, 16, 20, 24, 28, 18, 22, 26)):
            v[i] = (rnum >> sh) & 0xF
        v[11] = ((rnum >> 30) | ((rnum << 2) & ac._M32)) & 0xF
        v = [q * q for q in v]
        hit = (nparts == 3) if variant[2] == "eq3" else (nparts >= 3)
        if s & 1:
            sh1 = 4 if (s & 2) else 5
            sh2 = variant[1] if hit else 5
        else:
            sh1 = variant[1] if hit and variant[0] == "sh1" else 5
            sh2 = variant[1] if hit and variant[0] == "sh2" else (4 if (s & 2) else 5)
        if variant[0] == "both":
            sh1 = variant[1] if hit else 5
            sh2 = variant[1] if hit else 5
        sh3 = sh1 if (s & 0x10) else sh2
        for i in (0, 2, 4, 6):
            v[i] >>= sh1
        for i in (1, 3, 5, 7):
            v[i] >>= sh2
        for i in (8, 9, 10, 11):
            v[i] >>= sh3
        a = (v[0] * x + v[1] * y + v[10] * z + (rnum >> 14)) & 0x3F
        b = (v[2] * x + v[3] * y + v[11] * z + (rnum >> 10)) & 0x3F
        c = (v[4] * x + v[5] * y + v[8] * z + (rnum >> 6)) & 0x3F
        d = (v[6] * x + v[7] * y + v[9] * z + (rnum >> 2)) & 0x3F
        if nparts < 4:
            d = 0
        if nparts < 3:
            c = 0
        if a >= b and a >= c and a >= d:
            return 0
        if b >= c and b >= d:
            return 1
        if c >= d:
            return 2
        return 3
    return sp


def main():
    names = sys.argv[1:] or ["rgb_4x4", "atlas_small_4x4", "rgb_8x8"]
    variants = [("sh2", 5, "eq3"), ("sh2", 6, "eq3"), ("sh2", 7, "eq3"),
                ("sh1", 6, "eq3"), ("both", 6, "eq3"), ("sh2", 6, "ge3"),
                ("identity", 0, "")]
    data = []
    for name in names:
        ap = os.path.join(st.DATA, name + ".astc")
        bp = os.path.join(st.DATA, name + ".bmp")
        bx, by, aw, ah, _m = st.astc_header(ap)
        blob = open(ap, "rb").read()[16:]
        bw, bh, _bu, has_a, ref = st.read_bmp(bp)
        tx, ty = (aw + bx - 1) // bx, (ah + by - 1) // by
        blocks = []
        for tyy in range(ty):
            for txx in range(tx):
                b16 = blob[(tyy * tx + txx) * 16:(tyy * tx + txx) * 16 + 16]
                np_ = ((int.from_bytes(b16, "little") >> 11) & 3) + 1
                if (int.from_bytes(b16, "little") & 0x1FF) == 0x1FC:
                    continue
                if np_ < 3:
                    continue
                want = []
                for j in range(by):
                    y = ah - 1 - (tyy * by + j)
                    for i in range(bx):
                        x = txx * bx + i
                        if x >= bw or y < 0 or y >= bh:
                            continue
                        want.append((j * bx + i, ref[y * bw + x]))
                blocks.append((b16, want))
        data.append((name, blocks))
        print("%s np>=3 blocks=%d" % (name, len(blocks)))
    for v in variants:
        tot = ok = 0
        for name, blocks in data:
            bx, by, _a, _b, _c = st.astc_header(os.path.join(st.DATA, name + ".astc"))
            if v[0] == "identity":
                ac._select_partition = ORIG
            else:
                ac._select_partition = make_shift(v)
            for b16, want in blocks:
                cols = DEC(b16, None, bx, by)
                good = len(cols) >= bx * by
                if good:
                    for idx, r in want:
                        g = cols[idx]
                        if max(abs(g[0] - r[0]), abs(g[1] - r[1]), abs(g[2] - r[2])) > 1:
                            good = False
                            break
                ok += 1 if good else 0
                tot += 1
        print("   shift-variant %-18s np34 correct=%d/%d (%.2f%%)"
              % (str(v), ok, tot, 100.0 * ok / max(1, tot)), flush=True)
    ac._select_partition = ORIG


if __name__ == "__main__":
    main()
