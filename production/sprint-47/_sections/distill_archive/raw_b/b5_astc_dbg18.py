# -*- coding: utf-8 -*-
"""S47・票B 自证调试18：坏 np3 块的「逐 texel 是否存在精确匹配分区」判定。
对每个 texel 用三套端点+本块权重算出 3 个候选色，问：参考色能否被某个分区精确命中（tol<=1）？
 - 全部能命中 ⇒ 端点/权重正确，错在分区图（seed/hash）；
 - 大量命中不了 ⇒ 端点解码本身错了。
只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402
from b5_astc_dbg8 import parse   # noqa: E402


def main():
    name, txx, tyy = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    tx = (aw + bx - 1) // bx
    off = (tyy * tx + txx) * 16
    b16 = blob[off:off + 16]
    d = parse(b16, bx, by)
    eps, grid, dual, psel, np_ = d["eps"], d["grid"], d["dual"], d["psel"], d["n_parts"]
    print("blk(%d,%d) np=%d bm=%d emods=%s eps=%s" % (txx, tyy, np_, d["bm"], d["emods"], eps))
    n_hit = n_miss = 0
    per = []
    for j in range(by):
        row = ""
        yy = ah - 1 - (tyy * by + j)
        for i in range(bx):
            xx = txx * bx + i
            want = ref[yy * bw + xx]
            hits = []
            for pn in range(np_):
                c0, c1 = eps[pn][0], eps[pn][1]
                wv = grid[1 if (dual and (psel & 3) == 3) else 0][j * bx + i]
                got = []
                for ch in range(3):
                    a, b = c0[ch] * 0x101, c1[ch] * 0x101
                    col = (a * (64 - wv) + b * wv + 32) // 64
                    got.append(((col * 255) + 32767) // 65536)
                if max(abs(got[k] - want[k]) for k in range(3)) <= 1:
                    hits.append(pn)
            if hits:
                n_hit += 1
            else:
                n_miss += 1
            row += (str(hits[0]) if len(hits) == 1 else ("*" if hits else "X"))
            per.append((i, j, want[:3], hits))
        print("   y%d %s" % (j, row))
    print("hit=%d miss=%d" % (n_hit, n_miss))
    for p in per[:6]:
        print("   (%d,%d) want=%s exact_parts=%s" % p)
    # 本块解析出的分区图
    small = (bx * by) < 32
    for tag, fn in (("seed=%d" % d["pidx"], lambda i, j: ac._select_partition(
            d["pidx"], i, j, 0, np_, small))):
        print("%s 图:" % tag)
        for j in range(by):
            print("   y%d %s" % (j, "".join(str(fn(i, j)) for i in range(bx))))


if __name__ == "__main__":
    main()
