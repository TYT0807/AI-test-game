# -*- coding: utf-8 -*-
"""S47・票B 自证调试3：单块解剖（自含，不依赖 dbg2）。
打印解析字段＋端点＋权重＋分区图，并对每个分区/每端点组合算与已知答案的偏差，
用于把误差归因到 端点解码 / 权重解码 / 分区选择 三者之一。只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402


def parse(b16, bw=4, bh=4):
    x = int.from_bytes(b16, "little")
    s = ac._BS(x)
    d = {}
    mode = s.rb(11)
    d["mode"] = mode
    if (mode & 0x1FF) == 0x1FC:
        d["void"] = True
        return d, None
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
    d["layout"] = layout
    r = (mode >> 4) & 1
    r |= (mode & 3) << 1 if layout < 5 else (mode & 0xC) >> 1
    d["r"] = r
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
    non = nwb + s.n
    ex = ({2: 2, 3: 5, 4: 8}[n_parts] if n_parts > 1 else 0) if bm else 0
    non += ex
    psb = 2 if dual else 0
    non += psb
    cbits = 128 - non
    d.update(pw=pw, ph=ph, dual=dual, pbit=pbit, mw=mw, wenc=enc, nwv=nwv,
             nwb=nwb, n_parts=n_parts, pidx=pidx, base=base, bm=bm, ex=ex,
             cbits=cbits, psb=psb)
    edata = s.rb(cbits)
    psel = s.rb(psb)
    if bm:
        extra = s.rb(ex)
        cem = ((extra << 6) | base) >> 2
        cf = [(cem >> i) & 1 for i in range(n_parts)]
        rest = cem >> n_parts
        mm = [(rest >> (2 * i)) & 3 for i in range(n_parts)]
        for i in range(n_parts):
            emods[i] = ((bm - (0 if cf[i] else 1)) << 2) | mm[i]
        d["cf"] = cf
        d["mm"] = mm
    elif n_parts > 1:
        emods = [base >> 2] * n_parts
    d["emods"] = emods
    d["budget_ok"] = (s.n + nwb) == 128
    n_values = sum(((m >> 2) + 1) * 2 for m in emods)
    d["n_values"] = n_values
    cv = ac._decode_color_values(edata, n_values, cbits)
    d["cv"] = cv
    pos = 0
    eps = []
    for m in emods:
        e, pos = ac._compute_endpoints(cv, pos, m)
        eps.append(e)
    d["eps"] = eps
    rev = int.from_bytes(bytes(ac._BITREV[c] for c in b16[::-1]), "little")
    rev &= (1 << nwb) - 1
    wf = ac._decode_weights(rev, nwb, enc, nwv)
    d["wf"] = wf
    d["grid"] = ac._unquantize_weights(rev, wf, dual, pw, ph, bw, bh)
    d["psel"] = psel
    return d, None


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "footprint_4x4"
    want = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    w, h = aw, ah
    if ((w + bx - 1) // bx) * ((h + by - 1) // by) * 16 > len(blob):
        w, h = bw, bh
    tx = (w + bx - 1) // bx
    ty = (h + by - 1) // by
    targets = []
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            d, _ = parse(blob[off:off + 16], bx, by)
            if d.get("void") or d.get("n_parts", 1) < 2:
                continue
            cols = ac.decode_block(blob[off:off + 16], None, bx, by)
            mx = 0
            for j in range(by):
                y = tyy * by + j
                for i in range(bx):
                    x = txx * bx + i
                    if x < bw and h - 1 - y < bh:
                        rr, gr, br, _ = ref[(h - 1 - y) * bw + x]
                        mx = max(mx, abs(cols[j * bx + i][0] - rr))
            targets.append((mx, off, txx, tyy, d))
    targets.sort(reverse=True)
    print("%s: %d multi-partition blocks" % (name, len(targets)))
    for mx, off, txx, tyy, d in targets[:want]:
        print("== blk(%d,%d) off=%d maxd=%d mode=0x%03X layout=%d r=%d pw=%d ph=%d "
              "dual=%d pbit=%d wenc=%s nwb=%d nwv=%d nparts=%d pidx=%d base=0x%X "
              "bm=%d cf=%s mm=%s emods=%s n_values=%d cbits=%d budget=%s"
              % (txx, tyy, off, mx, d["mode"], d["layout"], d["r"], d["pw"], d["ph"],
                 d["dual"], d["pbit"], d["wenc"], d["nwb"], d["nwv"], d["n_parts"],
                 d["pidx"], d["base"], d["bm"], d.get("cf"), d.get("mm"), d["emods"],
                 d["n_values"], d["cbits"], d["budget_ok"]))
        print("   cv=%s" % (d["cv"],))
        print("   eps=%s" % (d["eps"],))
        print("   weights=%s" % (d["wf"],))
        print("   grid0=%s" % (d["grid"][0],))
        pm = [[ac._select_partition(d["pidx"], i, j, d["n_parts"], True)
               for j in range(by)] for i in range(bx)]
        print("   partmap(rows of j)=", ["".join(str(pm[i][j]) for j in range(by))
                                        for i in range(bx)])
        print("   decoded=%s" % (ac.decode_block(blob[off:off + 16], None, bx, by),))
        print("   answer =", [(ref[(h - 1 - (tyy * by + j)) * bw + txx * bx + i][:3])
                              for j in range(by) for i in range(bx)])


if __name__ == "__main__":
    main()
