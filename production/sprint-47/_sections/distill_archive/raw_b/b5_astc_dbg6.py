# -*- coding: utf-8 -*-
"""S47・票B 自证调试6：单块全字段解剖（按 blk 坐标）。"""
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
    print("block (%d,%d) fp=%dx%d off=%d bytes=%s" % (txx, tyy, bx, by, off, b16.hex()))
    s = ac._BS(x)
    mode = s.rb(11)
    print("mode=0x%03X bin=%s" % (mode, format(mode, "011b")))
    if mode & 1 or mode & 2:
        layout = (3 if not (mode & 0x100) else 4) if (mode & 4) else 2 if (mode & 8) else \
            (1 if (mode & 4) else 0)
    layout = None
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
    non = nwb + s.n
    ex = ({2: 2, 3: 5, 4: 8}[n_parts] if n_parts > 1 else 0) if bm else 0
    non += ex
    psb = 2 if dual else 0
    non += psb
    cbits = 128 - non
    print("layout=%d r=%d pw=%d ph=%d dual=%d pbit=%d maxw=%d wenc=%s nwb=%d "
          "nparts=%d pidx=%d base=0x%X bm=%d cbits=%d"
          % (layout, r, pw, ph, dual, pbit, mw, enc, nwb, n_parts, pidx, base, bm, cbits))
    edata = s.rb(cbits)
    print("endpoint_data=%d bits=%s" % (edata, format(edata, "0%db" % cbits)))
    psel = s.rb(psb)
    if bm:
        s.rb(ex)
    n_values = sum(((m >> 2) + 1) * 2 for m in emods)
    seq = [e for e in ac.ENCODING_SEQ if ac._enc_bitlen(e, n_values) <= cbits]
    print("n_values=%d chosen_enc=%s (all fitting: %s)" % (n_values, seq[-1] if seq else None,
                                                            [str(e) for e in seq[-3:]]))
    cv = ac._decode_color_values(edata, n_values, cbits)
    print("color_values=%s" % (cv,))
    pos = 0
    for i, m in enumerate(emods):
        e, pos = ac._compute_endpoints(cv, pos, m)
        print("  partition %d emod=%d ep0=%s ep1=%s" % (i, m, e[0], e[1]))
    rev = int.from_bytes(bytes(ac._BITREV[c] for c in b16[::-1]), "little")
    rev &= (1 << nwb) - 1
    wf = ac._decode_weights(rev, nwb, enc, nwv)
    print("weights_flat=%s" % (wf,))
    print("  as %dx%d grid rows:" % (ph, pw))
    for j in range(ph):
        print("     row%d %s" % (j, wf[j * pw:(j + 1) * pw]))
    grid = ac._unquantize_weights(rev, wf, dual, pw, ph, bx, by)[0]
    print("  infilled %dx%d rows:" % (by, bx))
    for j in range(by):
        print("     y%d %s" % (j, grid[j * bx:(j + 1) * bx]))
    print("  partition map (per row y):", ["".join(
        str(ac._select_partition(pidx, i, j, 0, n_parts, (bx * by) < 32))
        for i in range(bx)) for j in range(by)])
    cols = ac.decode_block(b16, None, bx, by)
    print("  decoded rows:")
    for j in range(by):
        print("     y%d %s" % (j, [cols[j * bx + i][:3] for i in range(bx)]))
    print("  answer rows (flip):")
    for j in range(by):
        y = h - 1 - (tyy * by + j)
        print("     y%d %s" % (j, [ref[y * bw + txx * bx + i][:3] if 0 <= y < bh
                                   else None for i in range(bx)]))


if __name__ == "__main__":
    main()
