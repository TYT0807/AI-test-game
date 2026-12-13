# -*- coding: utf-8 -*-
"""S47・票B 自证调试15：单块逐 texel 归因。
对每个 texel 打印：我用的平面/权重、答案反推的权重、端点。
判定误差来自 权重解码 / infill 取样位置 / 端点 / 平面选择 哪一环。只读。"""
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
    eps, dual, psel, pw, ph, grid = d["eps"], d["dual"], d["psel"], d["pw"], d["ph"], d["grid"]
    e = eps[0]
    print("blk(%d,%d) fp=%dx%d lay=%d grid=%dx%d dual=%d psel=%d wenc=%s np=%d emods=%s"
          % (txx, tyy, bx, by, d["layout"], pw, ph, dual, psel, d["enc"], d["n_parts"],
             d["emods"]))
    print("eps0=%s  eps1=%s" % (eps[0], eps[1] if len(eps) > 1 else None))
    cols_all = ac.decode_block(b16, None, bx, by)
    for j in range(by):
        yy = ah - 1 - (tyy * by + j)
        line = []
        for i in range(bx):
            xx = txx * bx + i
            got = cols_all[j * bx + i]
            want = ref[yy * bw + xx] if (xx < bw and 0 <= yy < bh) else None
            if want is None:
                line.append("  .   ")
                continue
            line.append("g(%3d,%3d) w(%3d,%3d)" % (got[0], got[2], want[0], want[2]))
        print("   y%d %s" % (j, " ".join(line)))
    print("infill plane0 网格 rows(y over by):")
    for j in range(by):
        print("   y%d %s" % (j, grid[0][j * bx:(j + 1) * bx]))
    if dual:
        print("infill plane1 网格 rows(y over by):")
        for j in range(by):
            print("   y%d %s" % (j, grid[1][j * bx:(j + 1) * bx]))


if __name__ == "__main__":
    main()
