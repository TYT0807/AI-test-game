# -*- coding: utf-8 -*-
"""S47・票B 自证调试14：单块「真实分区图 vs 可达 seed」精确定位。
1) 用最近端点标注反推真实分区图（比对方向已修正，不再转置）；
2) 穷举 1024 个 seed，分列出「map 与真实图一致」和「整块像素全对」的 seed；
3) 打印本块解析出的 pidx 及其图。用于判定 pidx 位提取错还是 select_partition 错。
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
    n_parts, eps, grid, dual, psel = d["n_parts"], d["eps"], d["grid"], d["dual"], d["psel"]
    print("blk(%d,%d) bytes=%s nparts=%d parsed_pidx=%d emods=%s bm=%d"
          % (txx, tyy, b16.hex(), n_parts, d["pidx"], d["emods"], d["bm"]))
    print("eps=%s" % (eps,))

    def col_at(pn, i, j):
        out = []
        for ch in range(4):
            c0 = eps[pn][0][ch] * 0x101
            c1 = eps[pn][1][ch] * 0x101
            plane = 1 if (dual and (psel & 3) == ch) else 0
            wv = grid[plane][j * bx + i]
            col = (c0 * (64 - wv) + c1 * wv + 32) // 64
            out.append(((col * 255) + 32767) // 65536)
        return out

    truth = []
    for j in range(by):
        row = ""
        yy = ah - 1 - (tyy * by + j)
        for i in range(bx):
            xx = txx * bx + i
            if xx >= bw or yy < 0 or yy >= bh:
                row += "?"
                continue
            ar, ag, ab, aa = ref[yy * bw + xx]
            cand = []
            for pn in range(n_parts):
                c = col_at(pn, i, j)
                cand.append((abs(c[0] - ar) + abs(c[1] - ag) + abs(c[2] - ab), pn))
            cand.sort()
            row += str(cand[0][1]) + ("." if cand[0][0] > 12 or cand[1][0] - cand[0][0] < 6 else "")
        truth.append(row)
    print("真实分区图（.=不确定）:")
    for t in truth:
        print("   ", t)
    small = (bx * by) < 32

    def mymap(seed):
        return ["".join(str(ac._select_partition(seed, i, j, 0, n_parts, small))
                        for i in range(bx)) for j in range(by)]

    print("parsed pidx=%d 图=%s" % (d["pidx"], mymap(d["pidx"])))
    if any("." in t for t in truth):
        print("真实图不确定，仅做像素级穷举")
        clean = None
    else:
        tgt = [list(t) for t in truth]
        map_hits = [s for s in range(1024)
                    if all(int(tgt[j][i]) == ac._select_partition(s, i, j, 0, n_parts, small)
                           for j in range(by) for i in range(bx))]
        print("能复现真实分区图的 seed:", map_hits[:24], "共", len(map_hits))
    px_hits = []
    orig = ac._select_partition
    for s in range(1024):
        ac._select_partition = (lambda seed, x, y, z, nparts, sm, _s=s:
                                orig(_s, x, y, z, nparts, sm))
        cols = ac.decode_block(b16, None, bx, by)
        bad = 0
        for j in range(by):
            yy = ah - 1 - (tyy * by + j)
            for i in range(bx):
                xx = txx * bx + i
                if xx >= bw or yy < 0 or yy >= bh:
                    continue
                g = cols[j * bx + i]
                r = ref[yy * bw + xx]
                if max(abs(g[0] - r[0]), abs(g[1] - r[1]), abs(g[2] - r[2])) > 1:
                    bad += 1
        if bad == 0:
            px_hits.append(s)
    ac._select_partition = orig
    print("整块像素全对的 seed:", px_hits[:24], "共", len(px_hits))
    for s in px_hits[:4]:
        print("   seed=%d 图=%s" % (s, mymap(s)))


if __name__ == "__main__":
    main()
