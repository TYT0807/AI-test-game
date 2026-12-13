# -*- coding: utf-8 -*-
"""S47・票B B1 解码器自证调试：逐块差异定位（只读，纯标准库）。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE,):
    if p not in sys.path:
        sys.path.insert(0, p)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

name = sys.argv[1] if len(sys.argv) > 1 else "footprint_4x4"
top = int(sys.argv[2]) if len(sys.argv) > 2 else 6
ap = os.path.join(st.DATA, name + ".astc")
bp = os.path.join(st.DATA, name + ".bmp")
bx, by, aw, ah, magic = st.astc_header(ap)
blob = open(ap, "rb").read()[16:]
bw, bh, bu, has_a, ref = st.read_bmp(bp)
w, h = aw, ah
if ((w + bx - 1) // bx) * ((h + by - 1) // by) * 16 > len(blob):
    w, h = bw, bh
tx = (w + bx - 1) // bx
ty = (h + by - 1) // by
rows = []
stats = {}
for tyy in range(ty):
    for txx in range(tx):
        off = (tyy * tx + txx) * 16
        cols = ac.decode_block(blob[off:off + 16], stats, bx, by)
        s = 0
        mx = 0
        for j in range(by):
            y = tyy * by + j
            ry = h - 1 - y
            for i in range(bx):
                x = txx * bx + i
                if x >= w or y >= h or x >= bw or ry >= bh:
                    continue
                r, g, b, a = cols[j * bx + i]
                rr, gr, br, ar = ref[ry * bw + x]
                d = max(abs(r - rr), abs(g - gr), abs(b - br))
                s += d
                mx = max(mx, d)
        mode = int.from_bytes(blob[off:off + 16], "little") & 0x7FF
        rows.append((mx, s, off, mode, blob[off:off + 16].hex()))
rows.sort(reverse=True)
print("name=%s fp=%dx%d w=%d h=%d blocks=%d stats=%s" % (name, bx, by, w, h, len(rows), stats))
for mx, s, off, mode, hx in rows[:top]:
    x = (off // 16) % tx
    y = (off // 16) // tx
    print(" blk(%d,%d) off=%-6d maxd=%-4d sumd=%-6d mode=0x%03X %s" % (x, y, off, mx, s, mode, hx))
good = [r for r in rows if r[0] <= 1]
print("blocks maxd<=1: %d / %d" % (len(good), len(rows)))
for mx, s, off, mode, hx in rows[-3:]:
    print(" best blk off=%d mode=0x%03X maxd=%d" % (off, mode, mx))
