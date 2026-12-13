#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r156：底图↔产物 的 WEB／LAMP 连通体逐块对账（修好 r155 尾段我把底图当产物的错）
F1 两幅图各自 8-conn census・按 bbox 重叠配对・列出所有 n 变化的块
F2 变化像素的坐标・底色・产物色・落在哪条刀规上
F3 灯环落点在**产物**里的真实归属（不再误读）
"""
import os
import struct
import zlib

ROOT = r"D:/Create/Game/test-1"


def read_idx(rel):
    b = open(os.path.join(ROOT, rel), "rb").read()
    p, plte, idat, hdr = 8, b"", b"", None
    while p < len(b):
        ln = struct.unpack(">I", b[p:p + 4])[0]
        typ = b[p + 4:p + 8].decode()
        data = b[p + 8:p + 8 + ln]
        if typ == "IHDR":
            hdr = struct.unpack(">IIBBBBB", data)
        elif typ == "PLTE":
            plte = data
        elif typ == "IDAT":
            idat += data
        p += 12 + ln
    W, H = hdr[0], hdr[1]
    raw = zlib.decompress(idat)
    grid, prev, q = [], bytearray(W), 0
    for y in range(H):
        f = raw[q]; q += 1
        line = bytearray(raw[q:q + W]); q += W
        if f == 1:
            for x in range(1, W): line[x] = (line[x] + line[x - 1]) & 255
        elif f == 2:
            for x in range(W): line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(W):
                left = line[x - 1] if x else 0
                line[x] = (line[x] + ((left + prev[x]) >> 1)) & 255
        elif f == 4:
            for x in range(W):
                a = line[x - 1] if x else 0
                bb = prev[x - 1] if x else 0
                c = prev[x]
                pa, pb, pc = abs(bb - c), abs(a - c), abs(a + bb - 2 * c)
                pr = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        grid.append(list(line)); prev = line
    return W, H, [plte[k * 3:k * 3 + 3] for k in range(len(plte) // 3)], grid


W, H, pal, gA = read_idx("resources/texture/generated/cellar_bg.png")
_, _, palB, gB = read_idx("production/sprint-45/scene/cellar_bg_p2_v1.png")
WEB = set("39322F 332A28".split())
LAMP = set("604035 6E594B A58266".split())


def census(gr, pl, fam):
    seen, out = set(), []
    pts = {(x, y) for y in range(H) for x in range(W) if pl[gr[y][x]].hex().upper() in fam}
    for s in pts:
        if s in seen:
            continue
        st = [s]; seen.add(s); blk = set()
        while st:
            x, y = st.pop(); blk.add((x, y))
            for dx in (-1, 0, 1):
                for dy in (-1, 0, 1):
                    n = (x + dx, y + dy)
                    if n in pts and n not in seen:
                        seen.add(n); st.append(n)
        xs = [q[0] for q in blk]; ys = [q[1] for q in blk]
        out.append({"bbox": (min(xs), min(ys), max(xs), max(ys)), "n": len(blk), "pts": blk})
    return out


for fam, nm in ((WEB, "WEB 蛛网"), (LAMP, "LAMP 灯罩暖色")):
    A = census(gA, pal, fam)
    B = census(gB, palB, fam)
    changed = []
    for a in A:
        # 找产物里与它重叠的块
        ov = [b for b in B if not (b["bbox"][2] < a["bbox"][0] - 1 or b["bbox"][0] > a["bbox"][2] + 1 or
                                   b["bbox"][3] < a["bbox"][1] - 1 or b["bbox"][1] > a["bbox"][3] + 1)]
        lost = a["pts"] - set().union(*[b["pts"] for b in ov]) if ov else a["pts"]
        if len(lost) > 0:
            changed.append((a, ov, lost))
    print("=== %s：底图块=%d・产物块=%d・有损失的块=%d ===" % (nm, len(A), len(B), len(changed)))
    for a, ov, lost in sorted(changed, key=lambda t: -t[0]["n"])[:8]:
        print("   bbox=%s n=%d → 产物同名域块 %s・损失 %d 枚" % (
            a["bbox"], a["n"], [(b["bbox"], b["n"]) for b in ov], len(lost)))
        xs = sorted(lost)
        print("      损失像素样本（前 18 枚）：%s" % xs[:18])
        cols = {}
        for (x, y) in lost:
            cols.setdefault(pal[gA[y][x]].hex().upper(), 0)
            cols[pal[gA[y][x]].hex().upper()] += 1
        print("      损失像素的底色分布＝%s ・产物色分布＝%s" % (
            cols, sorted({palB[gB[y][x]].hex().upper() for (x, y) in lost})))
        print("      行分布＝%s・列分布＝%s" % (
            sorted({y for (_, y) in lost}), sorted({x for (x, _) in lost})))
    print()

print("=== F3 灯环落点在产物里的归属（修 r155 的错读） ===")
DOM = {"lamp_l": (37, 37, 68, 76, (53.2976, 28.5238)), "lamp_r": (252, 37, 283, 76, (268.5061, 28.3780))}
Aweb = census(gA, pal, WEB)
for nm, (x0, y0, x1, y1, (cx, cy)) in DOM.items():
    for band, lo, hi in (("r1", 0.0, 13.0), ("r2", 13.0, 21.0)):
        sel = []
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1):
                d = ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5
                if lo <= d < hi:
                    cA = pal[gA[y][x]].hex().upper()
                    cB = palB[gB[y][x]].hex().upper()
                    if cA in LAMP or cA in WEB:
                        blk = next((b for b in Aweb if (x, y) in b["pts"]), None)
                        sel.append((x, y, cA, cB, blk["n"] if blk else None))
        print("   %s %s 带域内发射・底色∈mask＝%d 枚・其中所在底图块 n≥9＝%d 枚" % (
            nm, band, len(sel), sum(1 for s in sel if (s[4] or 0) >= 9)))
        for s in sel:
            print("      (%3d,%3d) 底#%s → 产#%s・所在底图 WEB 块 n=%s" % s)
