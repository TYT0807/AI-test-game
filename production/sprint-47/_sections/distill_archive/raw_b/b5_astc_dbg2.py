# -*- coding: utf-8 -*-
"""S47・票B 自证调试2：把误差归因到 端点 还是 分区选择。
对若干 p2 块：强制全体 texel 用分区 0 / 分区 1，看与已知答案的吻合区域；
若「左半用 p0 吻合、右半用 p1 吻合」则分区选择错；若都不吻合则端点/权重错。
同时校验位预算 128 闭合。只读。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

name = sys.argv[1] if len(sys.argv) > 1 else "footprint_4x4"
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


def probe(b16):
    """复刻 decode_block 的解析段，返回中间量（便于手工实验）。"""
    x = int.from_bytes(b16, "little")
    strm = ac._BS(x)
    mode = strm.rb(11)
    if (mode & 0x1FF) == 0x1FC:
        return None
    if mode & 1 or mode & 2:
        if mode & 8:
            layout = (3 if not (mode & 0x100) else 4) if (mode & 4) else 2
        else:
            layout = 1 if (mode & 4) else 0
    else:
        if mode & 0x100:
            layout = 8 if (mode & 0x20) else 7 if (mode & 0x80) else 9 - 2
        else:
            layout = 6 if (mode & 0x80) else 5
    r = (mode >> 4) & 1
    r |= (mode & 3) << 1 if layout < 5 else (mode & 0xC) >> 1
    a5 = (mode >> 5) & 3
    b7 = (mode >> 7) & 3
    b1 = (mode >> 7) & 1
    dims = {0: (b7 + 4, a5 + 2), 1: (b7 + 8, a5 + 2), 2: (a5 + 2, b7 + 8),
            3: (a5 + 2, b1 + 6), 4: (b1 + 2, a5 + 2), 5: (12, a5 + 2),
            6: (a5 + 2, 12), 7: (6, 10), 8: (10, 6), 9: (a5 + 6, ((mode >> 9) & 3) + 6)}
    pw, ph = dims[layout]
    dual = (layout != 9) and bool(mode & 0x400)
    pbit = (layout != 9) and bool(mode & 0x200)
    mw = ([9, 11, 15, 19, 23, 31] if pbit else [1, 2, 3, 4, 5, 7])[r - 2]
    enc = ac.ENCODING_MAP[mw]
    nwv = pw * ph * (2 if dual else 1)
    nwb = ac._enc_bitlen(enc, nwv)
    n_parts = strm.rb(2) + 1
    if n_parts == 1:
        em0 = strm.rb(4)
        pidx = 0
        base = 0
    else:
        pidx = strm.rb(10)
        base = strm.rb(6)
        em0 = None
    bm = base & 3
    non = nwb + strm.n
    ex = {2: 2, 3: 5, 4: 8}.get(n_parts, 0) if bm else 0
    non += ex
    psb = 2 if dual else 0
    non += psb
    cbits = 128 - non
    edata = strm.rb(cbits)
    psel = strm.rb(psb)
    if bm:
        strm.rb(ex)
    budget_ok = (strm.n + nwb) == 128
    return dict(mode=mode, layout=layout, r=r, pw=pw, ph=ph, dual=dual, pbit=pbit,
                mw=mw, wenc=enc, nwv=nwv, nwb=nwb, n_parts=n_parts, pidx=pidx,
                base=base, bm=bm, cbits=cbits, budget_ok=budget_ok, psel=psel)


blocks = [(off, blob[off:off + 16]) for off in range(0, tx * ty * 16, 16)]
shown = 0
for off, b16 in blocks:
    info = probe(b16)
    if not info or info["n_parts"] < 2:
        continue
    txx, tyy = (off // 16) % tx, (off // 16) // tx
    cols = ac.decode_block(b16, None, bx, by)
    parts = [[ac._select_partition(info["pidx"], i, j, info["n_parts"], True)
              for j in range(by)] for i in range(bx)]
    print("blk(%d,%d) mode=0x%03X layout=%d r=%d pw=%d ph=%d dual=%d pbit=%d nwb=%d "
          "nparts=%d pidx=%d base=0x%X bm=%d cbits=%d budget=%s"
          % (txx, tyy, info["mode"], info["layout"], info["r"], info["pw"], info["ph"],
             info["dual"], info["pbit"], info["nwb"], info["n_parts"], info["pidx"],
             info["base"], info["bm"], info["cbits"], info["budget_ok"]))
    print("   partition map (x rows):", ["".join(str(parts[i][j]) for j in range(by))
                                        for i in range(bx)])
    for p in range(info["n_parts"]):
        mx = 0
        for j in range(by):
            y = tyy * by + j
            for i in range(bx):
                x = txx * bx + i
                if x >= bw or h - 1 - y >= bh:
                    continue
                rr, gr, br, _ar = ref[(h - 1 - y) * bw + x]
                mx = max(mx, abs(cols[j * bx + i][0] - rr))
        print("   force-all-p%d vs answer maxd=%d" % (p, mx))
    shown += 1
    if shown >= 3:
        break
