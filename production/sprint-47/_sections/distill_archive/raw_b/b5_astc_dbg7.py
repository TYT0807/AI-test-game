# -*- coding: utf-8 -*-
"""S47・票B 自证调试7：由已知答案反推真实分区图，再穷举 partition_index。
若某个 pidx 能复现真实图 → 我的 pidx 位提取错；若无任何 pidx 能复现 → select_partition 错。
只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402


def main():
    name, txx, tyy = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    w, h = (aw, ah) if ((aw + bx - 1) // bx) * ((ah + by - 1) // by) * 16 <= len(blob) \
        else (bw, bh)
    tx = (w + bx - 1) // bx
    off = (tyy * tx + txx) * 16
    b16 = blob[off:off + 16]
    x = int.from_bytes(b16, "little")

    # --- 复刻解码器解析，但保留 emods 的正确推导 ---
    s = ac._BS(x)
    mode = s.rb(11)
    if mode & 1 or mode & 2:
        if mode & 8:
            layout = (3 if not (mode & 0x100) else 4) if (mode & 4) else 2
        else:
            layout = 1 if (mode & 4) else 0
    else:
        if mode & 0x100:
            layout = 9 if not (mode & 0x80) else (8 if (mode & 0x20) else 7)
        else:
            layout = 6 if (mode & 0x80) else 5
    r = (mode >> 4) & 1
    r |= (mode & 3) << 1 if layout < 5 else (mode & 0xC) >> 1
    a5 = (mode >> 5) & 3
    b7 = (mode >> 7) & 3
    b1 = (mode >> 7) & 1
    dims = {0: (b7 + 4, a5 + 2), 1: (b7 + 8, a5 + 2), 2: (a5 + 2, b7 + 8),
            3: (a5 + 2, b1 + 6), 4: (b1 + 2, a5 + 2), 5: (12, a5 + 2),
            6: (a5 + 2, 12), 7: (6, 10), 8: (10, 6),
            9: (a5 + 6, ((mode >> 9) & 3) + 6)}
    pw, ph = dims[layout]
    dual = (layout != 9) and bool(mode & 0x400)
    pbit = (layout != 9) and bool(mode & 0x200)
    mw = ([9, 11, 15, 19, 23, 31] if pbit else [1, 2, 3, 4, 5, 7])[r - 2]
    enc = ac.ENCODING_MAP[mw]
    nwv = pw * ph * (2 if dual else 1)
    nwb = ac._enc_bitlen(enc, nwv)
    n_parts = s.rb(2) + 1
    if n_parts == 1:
        emods = [s.rb(4)]
        pidx = 0
        base = 0
    else:
        pidx = s.rb(10)
        base = s.rb(6)
        emods = [0] * n_parts
    bm = base & 3
    ex = ({2: 2, 3: 5, 4: 8}[n_parts] if n_parts > 1 else 0) if bm else 0
    psb = 2 if dual else 0
    cbits = 128 - (nwb + s.n + ex + psb)
    edata = s.rb(cbits)
    s.rb(psb)
    if bm:
        extra = s.rb(ex)
        cem = ((extra << 6) | base) >> 2
        cf, mm = [], []
        for _ in range(n_parts):
            cf.append(cem & 1)
            cem >>= 1
        for _ in range(n_parts):
            mm.append(cem & 3)
            cem >>= 2
        for i in range(n_parts):
            emods[i] = ((bm - (0 if cf[i] else 1)) << 2) | mm[i]
    elif n_parts > 1:
        emods = [base >> 2] * n_parts
    n_values = sum(((m >> 2) + 1) * 2 for m in emods)
    cv = ac._decode_color_values(edata, n_values, cbits)
    pos = 0
    eps = []
    for m in emods:
        e, pos = ac._compute_endpoints(cv, pos, m)
        eps.append(e)
    rev = int.from_bytes(bytes(ac._BITREV[c] for c in b16[::-1]), "little")
    rev &= (1 << nwb) - 1
    wf = ac._decode_weights(rev, nwb, enc, nwv)
    grid = ac._unquantize_weights(rev, wf, dual, pw, ph, bx, by)
    print("fp=%dx%d mode=0x%X layout=%d pw=%d ph=%d nwb=%d wenc=%s" % (bx, by, mode, layout, pw, ph, nwb, enc))
    print("nparts=%d pidx=%d base=0x%X bm=%d cf=%s mm=%s emods=%s" % (n_parts, pidx, base, bm, cf, mm, emods))
    print("cv=%s" % (cv,))
    print("eps=%s" % (eps,))
    print("grid=%s" % (grid,))

    def interp(pn, i, j):
        out = []
        for ch in range(4):
            c0 = eps[pn][0][ch] * 0x101
            c1 = eps[pn][1][ch] * 0x101
            plane = 1 if (dual and (0) == ch) else 0
            wv = grid[plane][j * bx + i]
            col = (c0 * (64 - wv) + c1 * wv + 32) // 64
            out.append(((col * 255) + 32767) // 65536)
        return out

    # --- 由答案判定每个 texel 更像哪个分区 ---
    truth = []
    for j in range(by):
        row = ""
        yy = h - 1 - (tyy * by + j)
        for i in range(bx):
            xx = txx * bx + i
            if xx >= bw or yy < 0 or yy >= bh:
                row += "?"
                continue
            ar, ag, ab, aa = ref[yy * bw + xx]
            best, bd = -1, 10 ** 9
            for pn in range(n_parts):
                c = interp(pn, i, j)
                d = abs(c[0] - ar) + abs(c[1] - ag) + abs(c[2] - ab)
                if d < bd:
                    bd, best = d, pn
            row += str(best) + ("." if bd > 12 else "")
        truth.append(row)
    print("真实分区（按答案最近端点，.=该分区也差得多）:")
    for t in truth:
        print("   ", t)
    print("我的 select_partition(pidx=%d):" % pidx, [
        "".join(str(ac._select_partition(pidx, i, j, 0, n_parts, (bx * by) < 32))
                for i in range(bx)) for j in range(by)])
    # --- 穷举 pidx 找能复现真实图者 ---
    clean = [[int(c) for c in t if c != "?"] for t in truth if "." not in t]
    if len(clean) == by and all(len(r) == bx for r in clean):
        tgt = [[clean[j][i] for j in range(by)] for i in range(bx)]
        hits = []
        for cand in range(1024):
            ok = all(ac._select_partition(cand, i, j, 0, n_parts, (bx * by) < 32) == tgt[j][i]
                     for j in range(by) for i in range(bx))
            if ok:
                hits.append(cand)
        print("能复现真实分区图的 pidx:", hits[:20], "共", len(hits))
    else:
        print("答案无法用单一分区标注（端点/权重也有错）")


if __name__ == "__main__":
    main()
