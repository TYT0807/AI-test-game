# -*- coding: utf-8 -*-
"""S47・票B 自证调试20：np3 块逐 texel 反解「需要的权重」。
对每个 texel：固定 eps，扫 w=0..63，问是否存在 w 使三色都命中参考（tol<=1）。
 - 存在 ⇒ 端点对、权重错（打印 需要的 w 与我算的 w）；
 - 不存在 ⇒ 该分区的端点本身就错。
再按「最佳 (p,w)」拼出真值图，检验 1024 seed 可达性。只读。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

CAP = {}


def _spy_install():
    ce = ac._compute_endpoints
    uw = ac._unquantize_weights
    sp = ac._select_partition

    def spy(cv, pos, mod):
        e, adv = ce(cv, pos, mod)
        CAP.setdefault("eps", []).append(e)
        return e, adv

    def spyw(*a, **k):
        g = uw(*a, **k)
        CAP["grid"] = g
        CAP["gw"] = a[1] if len(a) > 1 else None
        return g

    def spis(seed, x, y, z, n, s):
        CAP["seed"] = seed
        CAP["np"] = n
        CAP["small"] = s
        return sp(seed, x, y, z, n, s)

    ac._compute_endpoints = spy
    ac._unquantize_weights = spyw
    ac._select_partition = spis
    return ce, uw, sp


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "rgb_4x4"
    show = int(sys.argv[2]) if len(sys.argv) > 2 else 3
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    tx, ty = (aw + bx - 1) // bx, (ah + by - 1) // by
    ce, uw, sp = _spy_install()
    nshow = 0
    for tyy in range(ty):
        for txx in range(tx):
            b16 = blob[(tyy * tx + txx) * 16:(tyy * tx + txx) * 16 + 16]
            x = int.from_bytes(b16, "little")
            if (x & 0x1FF) == 0x1FC or ((x >> 11) & 3) + 1 < 3:
                continue
            CAP.clear()
            ac.decode_block(b16, None, bx, by)
            eps, grid = CAP.get("eps"), CAP.get("grid")
            np_, seed, small = CAP.get("np"), CAP.get("seed"), CAP.get("small")
            if not eps or not grid or len(eps) < 3:
                continue
            ac._compute_endpoints, ac._unquantize_weights = ce, uw
            rows_ok = []
            nweird = 0
            for j in range(by):
                line = []
                yy = ah - 1 - (tyy * by + j)
                for i in range(bx):
                    xx = txx * bx + i
                    if xx >= bw or yy < 0 or yy >= bh:
                        continue
                    w0 = ref[yy * bw + xx]
                    mine = grid[0][j * bx + i]
                    best = []
                    for pn in range(np_):
                        for wv in range(64):
                            got = []
                            for ch in range(3):
                                a, b = eps[pn][0][ch] * 0x101, eps[pn][1][ch] * 0x101
                                col = (a * (64 - wv) + b * wv + 32) // 64
                                got.append(((col * 255) + 32767) // 65536)
                            if max(abs(got[k] - w0[k]) for k in range(3)) <= 1:
                                best.append((pn, wv))
                    if not best:
                        nweird += 1
                        line.append("X")
                    else:
                        line.append("%d:%d/%d" % (best[0][0], best[0][1], mine))
                rows_ok.append(" ".join(line))
            print("blk(%d,%d) np=%d seed=%d weird=%d eps=%s" % (txx, tyy, np_, seed, nweird, eps))
            for rr in rows_ok:
                print("    ", rr)
            nshow += 1
            ce, uw = ac._compute_endpoints, ac._unquantize_weights
            _spy_install()
            if nshow >= show:
                return


if __name__ == "__main__":
    main()
