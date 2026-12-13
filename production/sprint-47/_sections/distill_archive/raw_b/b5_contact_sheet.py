# -*- coding: utf-8 -*-
"""S47・票B：目视联络表（contact sheet）。把 boards/ 里的板最近邻缩进网格，一张图看一批件。
纯标准库（复用 t6 的 PNG 解码 + b5_b1_selftest.png_write）；只读板，产物落 sheets/。
用法：python b5_contact_sheet.py [每表边长格数=5] [每格像素=200]"""
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3"), os.path.join(HERE, "..", "t6")):
    if p not in sys.path:
        sys.path.insert(0, p)
import b5_b1_selftest as b1  # noqa: E402
from t6_pixel_baseline import decode_rgba  # noqa: E402

MF = os.path.join(HERE, "b5_board_manifest.jsonl")
OUT = os.path.join(HERE, "sheets")


def load():
    rows = []
    for ln in open(MF, encoding="utf-8"):
        ln = ln.strip()
        if ln:
            r = json.loads(ln)
            if r.get("board"):
                rows.append(r)
    return rows


def pick(rows, per_sheet):
    """分层：按 texel 数排序后等距抽样，另加全部疑似噪点件与最大件。"""
    rows = sorted(rows, key=lambda r: (-(r["w"] * r["h"]), r["key"]))
    n_sheet = 6
    step = max(1, len(rows) // (n_sheet * per_sheet))
    sel = rows[::step][:n_sheet * per_sheet]
    extra = [r for r in rows if r["stats"]["hf_ratio"] > 0.30] + rows[:8]
    seen = {r["key"] for r in sel}
    for r in extra:
        if r["key"] not in seen:
            sel.append(r)
            seen.add(r["key"])
    out = []
    for i in range(0, len(sel), per_sheet):
        blk = sel[i:i + per_sheet]
        cols = int(math.ceil(math.sqrt(len(blk))))
        out.append((cols, blk))
    return out


def place(buf, stride, cell, idx, rgba, w, h, pad=4):
    cols = stride // cell
    cx, cy = (idx % cols) * cell, (idx // cols) * cell
    k = min((cell - pad) / w, (cell - pad) / h)
    tw, th = max(1, int(w * k)), max(1, int(h * k))
    ox, oy = cx + (cell - tw) // 2, cy + (cell - th) // 2
    for y in range(th):
        sy = min(h - 1, y * h // th)
        for x in range(tw):
            sx = min(w - 1, x * w // tw)
            si = (sy * w + sx) * 4
            di = ((oy + y) * stride + ox + x) * 4
            buf[di] = rgba[si]
            buf[di + 1] = rgba[si + 1]
            buf[di + 2] = rgba[si + 2]
            buf[di + 3] = 255


def main():
    side = int(sys.argv[1]) if len(sys.argv) > 1 else 5
    cell = int(sys.argv[2]) if len(sys.argv) > 2 else 200
    if not os.path.isdir(OUT):
        os.makedirs(OUT)
    rows = load()
    groups = pick(rows, side * side)
    idx = []
    for si, (cols, blk) in enumerate(groups, 1):  # noqa
        SW = max(cols, int(math.ceil(len(blk) / cols)))
        SH = int(math.ceil(len(blk) / SW))
        W, H = SW * cell, SH * cell
        buf = bytearray()
        for y in range(H):
            band = 235 if (y // 24) % 2 == 0 else 225
            buf += bytes((band, band, band, 255)) * W
        names = []
        for i, r in enumerate(blk):
            cols_, note, (w, h) = decode_rgba(os.path.join(HERE, "boards", r["board"]))
            if cols_ is None:
                names.append((i, r, "DECODE-FAIL " + str(note)))
                continue
            rgba = bytearray()
            for (cr, cg, cb, _ca) in cols_:
                rgba += bytes((cr, cg, cb, 255))
            place(buf, W, cell, i, rgba, w, h)
            names.append((i, r, "%dx%d f%s hf=%.2f u=%d" %
                          (r["w"], r["h"], r["fmt"], r["stats"]["hf_ratio"],
                           r["stats"]["uniq_rgb6b"])))
        out = os.path.join(OUT, "sheet_%02d.png" % si)
        b1.png_write(out, W, H, buf)
        idx.append((out, W, H, SW, names))
        print("sheet %d -> %s %dx%d (%d cells)" % (si, os.path.basename(out), W, H, len(blk)))
    with open(os.path.join(OUT, "index.md"), "w", encoding="utf-8", newline="\n") as fh:
        fh.write("# 目视联络表索引（格子序号 = 行优先，%d 列）\n\n" % side)
        for out, W, H, SW, names in idx:
            fh.write("## %s（%dx%d）\n\n" % (os.path.basename(out), W, H))
            for i, r, tag in names:
                fh.write("- [%02d] r%d c%d  `%s`  ← `%s`  %s\n"
                         % (i, i // SW, i % SW, r["name"], r["core"], tag))
    print("index -> %s" % os.path.join(OUT, "index.md"))


if __name__ == "__main__":
    main()
