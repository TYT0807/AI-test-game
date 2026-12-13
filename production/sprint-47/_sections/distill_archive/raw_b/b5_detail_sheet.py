# -*- coding: utf-8 -*-
"""S47・票B：像素级细节表。从指定板里取 1:1（板空间＝源图 2x/4x 放大）方形窗，拼成网格，
用来看真实像素结构（抖动、描边、色阶过渡），而不是缩略图轮廓。
用法：python b5_detail_sheet.py <out.png> <side_px> <cols> board_glob[,board_glob...]"""
import fnmatch
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "t6")):
    if p not in sys.path:
        sys.path.insert(0, p)
import b5_b1_selftest as b1  # noqa: E402
from t6_pixel_baseline import decode_rgba  # noqa: E402

BOARDS = os.path.join(HERE, "boards")


def find(glob):
    hits = sorted(fnmatch.filter(os.listdir(BOARDS), glob))
    return [os.path.join(BOARDS, h) for h in hits]


def main():
    out = sys.argv[1]
    side = int(sys.argv[2])
    cols = int(sys.argv[3])
    globs = [g for g in sys.argv[4].split(",") if g]
    cells, names = [], []
    for g in globs:
        paths = find(g)
        if not paths:
            names.append((len(cells), g, "NO-MATCH"))
            continue
        path = paths[0]
        cols_, note, (w, h) = decode_rgba(path)
        if cols_ is None:
            names.append((len(cells), g, "FAIL " + str(note)))
            continue
        rgba = bytearray()
        for (cr, cg, cb, _ca) in cols_:
            rgba += bytes((cr, cg, cb, 255))
        s = min(side, w, h)
        x0, y0 = (w - s) // 2, (h - s) // 2
        cells.append((s, w, rgba, x0, y0))
        names.append((len(cells) - 1, os.path.basename(path), "%dx%d win=%d" % (w, h, s)))
    rows = (len(cells) + cols - 1) // cols
    W, H = cols * side, rows * side
    buf = bytearray()
    for y in range(H):
        band = 250 if (y // 24) % 2 == 0 else 240
        buf += bytes((band, band, band, 255)) * W
    for i, (s, sw, rgba, x0, y0) in enumerate(cells):
        cx, cy = (i % cols) * side, (i // cols) * side
        for y in range(min(side, H - cy)):
            for x in range(min(side, W - cx)):
                if x >= s or y >= s:
                    continue
                si = ((y0 + y) * sw + x0 + x) * 4
                di = ((cy + y) * W + cx + x) * 4
                buf[di:di + 4] = rgba[si:si + 4]
    b1.png_write(os.path.join(HERE, out), W, H, buf)
    print("%s %dx%d cells=%d" % (out, W, H, len(cells)))
    for n in names:
        print("  [%02d] %s  %s" % n)


if __name__ == "__main__":
    main()
