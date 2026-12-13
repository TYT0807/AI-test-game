# -*- coding: utf-8 -*-
"""S47・票B 自证调试19（改写）：用 monkeypatch 从真 decode_block 里取出 eps/grid/seed，
求「真实分区图」，再问 1024 个 seed 里有没有能命中它的。
只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

ORIG_CE = ac._compute_endpoints
ORIG_UW = ac._unquantize_weights
ORIG_SP = ac._select_partition


def run_block(b16, bx, by):
    cap = {"eps": [], "calls": 0, "seed": None, "np": None, "small": None}
    ce = ac._compute_endpoints

    def spy_ce(cv, pos, mod, _c=cap):
        e, adv = ce(cv, pos, mod)
        _c["eps"].append(e)
        _c["calls"] += 1
        return e, adv

    uw = ac._unquantize_weights

    def spy_uw(*a, **k):
        g = uw(*a, **k)
        cap["grid"] = g
        return g

    sp = ac._select_partition

    def spy_sp(seed, x, y, z, nparts, small, _c=cap):
        _c["seed"] = seed
        _c["np"] = nparts
        _c["small"] = small
        return sp(seed, x, y, z, nparts, small)

    ac._compute_endpoints = spy_ce
    ac._unquantize_weights = spy_uw
    ac._select_partition = spy_sp
    try:
        cols = ac.decode_block(b16, None, bx, by)
    finally:
        ac._compute_endpoints = ce
        ac._unquantize_weights = uw
        ac._select_partition = sp
    cap["cols"] = cols
    return cap


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "rgb_4x4"
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    tx, ty = (aw + bx - 1) // bx, (ah + by - 1) // by
    shown = nclean = 0
    stats = {"reachable": 0, "unreachable": 0}
    for tyy in range(ty):
        for txx in range(tx):
            b16 = blob[(tyy * tx + txx) * 16:(tyy * tx + txx) * 16 + 16]
            x = int.from_bytes(b16, "little")
            if (x & 0x1FF) == 0x1FC:
                continue
            if ((x >> 11) & 3) + 1 < 3:
                continue
            cap = run_block(b16, bx, by)
            eps, grid = cap["eps"], cap.get("grid")
            if not eps or not grid or len(eps) < 3:
                continue
            np_, seed, small = cap["np"], cap["seed"], cap["small"]
            cons = []
            nX = 0
            for j in range(by):
                yy = ah - 1 - (tyy * by + j)
                for i in range(bx):
                    xx = txx * bx + i
                    if xx >= bw or yy < 0 or yy >= bh:
                        continue
                    w = ref[yy * bw + xx]
                    hits = []
                    for pn in range(np_):
                        got = []
                        for ch in range(3):
                            a, b = eps[pn][0][ch] * 0x101, eps[pn][1][ch] * 0x101
                            wv = grid[0][j * bx + i]
                            col = (a * (64 - wv) + b * wv + 32) // 64
                            got.append(((col * 255) + 32767) // 65536)
                        if max(abs(got[k] - w[k]) for k in range(3)) <= 1:
                            hits.append(pn)
                    if not hits:
                        nX += 1
                    else:
                        cons.append((i, j, set(hits)))
            if nX or len(cons) < bx * by // 2:
                continue
            if not clean:
                continue
            nclean += 1
            seeds = [s2 for s2 in range(1024)
                     if all(str(ORIG_SP(s2, i, j, 0, np_, small)) in hs
                            for i, j, hs in cons)]
            stats["reachable" if seeds else "unreachable"] += 1
            if shown < int(os.environ.get("SHOW", "4")):
                mine = ["".join(str(ORIG_SP(seed, i, j, 0, np_, small))
                                for i in range(bx)) for j in range(by)]
                print("blk(%d,%d) np=%d seed=%d cons=%d hit_seeds=%s mine=%s"
                      % (txx, tyy, np_, seed, len(cons), seeds[:6], mine), flush=True)
                shown += 1
            if nclean >= 40:
                break
        if nclean >= 40:
            break
    print("干净可判定的 np3 块=%d  reachable=%d  unreachable=%d"
          % (nclean, stats["reachable"], stats["unreachable"]))


if __name__ == "__main__":
    main()
