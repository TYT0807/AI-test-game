# -*- coding: utf-8 -*-
"""S47・票B 自证调试12：单件逐块全字段 + 误差（用 dbg8 的正确 cem 推导）。
先攻 footprint_4x4（maxd 只有 7，最接近全对的一件），把误差归因到
端点/权重/分区/位预算 中的哪一类。只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402
from b5_astc_dbg8 import parse   # noqa: E402


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "footprint_4x4"
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    w, h = (aw, ah) if ((aw + bx - 1) // bx) * ((ah + by - 1) // by) * 16 <= len(blob) \
        else (bw, bh)
    tx = (w + bx - 1) // bx
    ty = (h + by - 1) // by
    print("%s fp=%dx%d img=%dx%d blocks=%dx%d" % (name, bx, by, w, h, tx, ty))
    nbad = 0
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            b16 = blob[off:off + 16]
            cols = ac.decode_block(b16, None, bx, by)
            mx = 0
            pairs = []
            for j in range(by):
                y = h - 1 - (tyy * by + j)
                for i in range(bx):
                    x = txx * bx + i
                    if x >= bw or y < 0 or y >= bh:
                        continue
                    g = cols[j * bx + i]
                    r = ref[y * bw + x]
                    d = max(abs(g[0] - r[0]), abs(g[1] - r[1]), abs(g[2] - r[2]))
                    if has_a:
                        d = max(d, abs(g[3] - r[3]))
                    mx = max(mx, d)
                    pairs.append((d, g[:3], r[:3]))
            if mx <= 1:
                continue
            nbad += 1
            d = parse(b16, bx, by)
            pairs.sort(reverse=True)
            pm = ["".join(str(ac._select_partition(d["pidx"], i, j, 0, d["n_parts"],
                                                   (bx * by) < 32))
                          for i in range(bx)) for j in range(by)]
            print("blk(%d,%d) maxd=%d mode=0x%03X lay=%d %dx%d dual=%d pbit=%d wenc=%s nwb=%d "
                  "np=%d pidx=%d base=0x%X bm=%d emods=%s cbits=%d"
                  % (txx, tyy, mx, d["mode"], d["layout"], d["pw"], d["ph"], d["dual"],
                     d["pbit"] if "pbit" in d else -1, d["enc"], d["nwb"], d["n_parts"],
                     d["pidx"], d["base"], d["bm"], d["emods"], d["cbits"]))
            print("     eps=%s" % (d["eps"],))
            print("     partmap=%s  psel=%d  wf0=%s" % (pm, d["psel"], d["grid"][0]))
            for dd, g, r in pairs[:3]:
                print("     d=%-4d got=%s want=%s" % (dd, g, r))
    print("bad blocks: %d / %d" % (nbad, tx * ty))


if __name__ == "__main__":
    main()
