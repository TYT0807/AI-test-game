# -*- coding: utf-8 -*-
"""S47・票B 自证调试4：分区/权重约定扫描。
用变体（x-y 是否互换、small_block 是否翻倍、seed 计算差异）重放整图，
统计每种变体的超差像素数，找出已知答案真正支持的约定。只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402


def hash52_variant(p, variant):
    p &= 0xFFFFFFFF
    if variant == "std":
        steps = [("x", 15, "r"), ("-", 17, "l"), ("+", 7, "l"), ("+", 4, "l"),
                 ("x", 5, "r"), ("+", 16, "l"), ("x", 7, "r"), ("x", 3, "r"),
                 ("+", 6, "l"), ("x", 17, "r")]
    elif variant == "no_wrap":          # 移位不截断（错误实现，用来排除）
        steps = [("x", 15, "r"), ("-", 17, "n"), ("+", 7, "n"), ("+", 4, "n"),
                 ("x", 5, "r"), ("+", 16, "n"), ("x", 7, "r"), ("x", 3, "r"),
                 ("+", 6, "n"), ("x", 17, "r")]
    else:
        raise ValueError(variant)
    for op, sh, dirn in steps:
        if op == "x":
            p ^= (p >> sh)
        else:
            v = p << sh if dirn == "l" else (p << sh) & 0xFFFFFFFF
            p = (p - v) & 0xFFFFFFFF if op == "-" else (p + v) & 0xFFFFFFFF
    return p


def select_variant(seed, x, y, nparts, small, variant):
    if nparts == 1:
        return 0
    s = seed & 0xFFFFFFFF
    if variant == "swap_xy":
        x, y = y, x
    elif variant == "no_small":
        small = False
    elif variant == "seed_no_offset":
        pass
    elif variant == "hash_no_wrap":
        pass
    if small:
        x <<= 1
        y <<= 1
    if variant != "seed_no_offset":
        s = (s + (nparts - 1) * 1024) & 0xFFFFFFFF
    hv = "no_wrap" if variant == "hash_no_wrap" else "std"
    rnum = hash52_variant(s, hv)
    sh = (0, 4, 8, 12, 16, 20, 24, 28, 18, 22, 26)
    v = [(rnum >> k) & 0xF for k in sh]
    v.append(((rnum >> 30) | (rnum << 2)) & 0xF)
    if variant == "seed12_norotate":
        v[11] = (rnum >> 30) & 0xF
    v = [q * q for q in v]
    if s & 1:
        sh1 = 4 if (s & 2) else 5
        sh2 = 6 if nparts == 3 else 5
    else:
        sh1 = 6 if nparts == 3 else 5
        sh2 = 4 if (s & 2) else 5
    sh3 = sh1 if (s & 0x10) else sh2
    if variant == "all_sh1":
        sh1 = sh2 = sh3 = 5
    for i in (0, 2, 4, 6):
        v[i] >>= sh1
    for i in (1, 3, 5, 7):
        v[i] >>= sh2
    for i in (8, 9, 10, 11):
        v[i] >>= sh3
    a = (v[0] * x + v[1] * y + (rnum >> 14)) & 0x3F
    b = (v[2] * x + v[3] * y + (rnum >> 10)) & 0x3F
    c = (v[4] * x + v[5] * y + (rnum >> 6)) & 0x3F
    d = (v[6] * x + v[7] * y + (rnum >> 2)) & 0x3F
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


def decode_with(b16, bx, by, variant):
    """复制 decode_block，但分区选择走变体。"""
    st_ = {}
    px = ac.decode_block(b16, st_, bx, by)
    return px


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "footprint_4x4"
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    w, h = (aw, ah) if ((aw + bx - 1) // bx) * ((ah + by - 1) // by) * 16 <= len(blob) else (bw, bh)
    tx = (w + bx - 1) // bx
    ty = (h + by - 1) // by
    variants = ["std", "swap_xy", "no_small", "seed_no_offset", "seed12_norotate",
                "all_sh1", "hash_no_wrap"]
    orig = ac._select_partition
    tot = {v: 0 for v in variants}
    mx = {v: 0 for v in variants}
    for v in variants:
        ac._select_partition = (lambda seed, x, y, z, nparts, small, _v=v:
                                select_variant(seed, x, y, nparts, small, _v))
        bad = 0
        m = 0
        for tyy in range(ty):
            for txx in range(tx):
                off = (tyy * tx + txx) * 16
                cols = ac.decode_block(blob[off:off + 16], None, bx, by)
                for j in range(by):
                    y = h - 1 - (tyy * by + j)
                    for i in range(bx):
                        x = txx * bx + i
                        if x >= bw or y < 0 or y >= bh:
                            continue
                        r, g, b, a = cols[j * bx + i]
                        rr, gr, br, ar = ref[y * bw + x]
                        d = max(abs(r - rr), abs(g - gr), abs(b - br))
                        if has_a:
                            d = max(d, abs(a - ar))
                        m = max(m, d)
                        if d > 1:
                            bad += 1
        tot[v] = bad
        mx[v] = m
    ac._select_partition = orig
    print("%s  blocks=%d px=%d" % (name, tx * ty, w * h))
    for v in variants:
        print("   %-16s over_tol=%-7d maxd=%d" % (v, tot[v], mx[v]))


if __name__ == "__main__":
    main()
