#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r155：刀 1 未避让的确切落点——r1／r2 两带分开、逐枚坐标与底色，并判它落在哪些连通体里。"""
import os

ROOT = r"D:/Create/Game/test-1"
import zlib, struct


def read_idx(rel):
    b = open(os.path.join(ROOT, rel), "rb").read()
    p, plte, idat, hdr = 8, b"", b"", None
    while p < len(b):
        ln = struct.unpack(">I", b[p:p + 4])[0]; typ = b[p + 4:p + 8].decode(); data = b[p + 8:p + 8 + ln]
        if typ == "IHDR": hdr = struct.unpack(">IIBBBBB", data)
        elif typ == "PLTE": plte = data
        elif typ == "IDAT": idat += data
        p += 12 + ln
    W, H = hdr[0], hdr[1]
    raw = zlib.decompress(idat); grid, prev, q = [], bytearray(W), 0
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
                a = line[x - 1] if x else 0; bb = prev[x - 1] if x else 0; c = prev[x]
                pa, pb, pc = abs(bb - c), abs(a - c), abs(a + bb - 2 * c)
                pr = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        grid.append(list(line)); prev = line
    return W, H, [plte[k * 3:k * 3 + 3] for k in range(len(plte) // 3)], grid


W, H, pal, g = read_idx("resources/texture/generated/cellar_bg.png")
W2, H2, pal2, g2 = read_idx("production/sprint-45/scene/cellar_bg_p2_v1.png")
DOM = {"lamp_l": (37, 37, 68, 76, (53.2976, 28.5238)), "lamp_r": (252, 37, 283, 76, (268.5061, 28.3780))}
LAMP = set("604035 6E594B A58266".split()); WEB = set("39322F 332A28".split())
R1, R2 = 13.0, 21.0

print("=== 逐带逐枚：域内发射像素里底色∈mask 的落点 ===")
for nm, (x0, y0, x1, y1, (cx, cy)) in DOM.items():
    for band, lo, hi in (("r1(#2F2826)", 0.0, R1), ("r2(#262020)", R1, R2)):
        sel = []
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1):
                d = ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5
                if lo <= d < hi:
                    c = pal[g[y][x]].hex().upper()
                    if c in LAMP or c in WEB:
                        sel.append((x, y, c, "LAMP" if c in LAMP else "WEB", pal2[g2[y][x]].hex().upper()))
        tot = sum(1 for y in range(y0, y1 + 1) for x in range(x0, x1 + 1)
                  if lo <= ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5 < hi)
        print("%s %s 域内发射=%d・其中底色∈mask=%d" % (nm, band, tot, len(sel)))
        for s in sel:
            print("      (%3d,%3d) 底色 #%s %s → 产物色 #%s" % s)

print()
print("=== 这些落点是否在任何 ≥9 连通体里（底色色族自成一体的块） ===")


def comps(mask):
    seen, out = set(), []
    pts = {(x, y) for y in range(H) for x in range(W) if pal[g[y][x]].hex().upper() in mask}
    for s in pts:
        if s in seen: continue
        st = [s]; seen.add(s); blk = []
        while st:
            x, y = st.pop(); blk.append((x, y))
            for dx in (-1, 0, 1):
                for dy in (-1, 0, 1):
                    n = (x + dx, y + dy)
                    if n in pts and n not in seen: seen.add(n); st.append(n)
        xs = [p[0] for p in blk]; ys = [p[1] for p in blk]
        out.append((min(xs), min(ys), max(xs), max(ys), len(blk), set(blk)))
    return out


webc = comps(WEB); lampc = comps(LAMP)
for nm, (x0, y0, x1, y1, (cx, cy)) in DOM.items():
    hits = []
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            d = ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5
            if d < R2:
                c = pal[g[y][x]].hex().upper()
                fam = webc if c in WEB else (lampc if c in LAMP else None)
                if fam:
                    for (bx0, by0, bx1, by1, bn, st) in fam:
                        if (x, y) in st:
                            hits.append((x, y, c, bn, (bx0, by0, bx1, by1)))
    print("%s 落点所在连通体的 n 分布＝%s" % (nm, sorted({h[3] for h in hits})))
    for h in hits:
        print("      (%3d,%3d) #%s 所在块 n=%d bbox=%s%s" % (h[0], h[1], h[2], h[3], h[4],
              "  ←≥9 真块" if h[3] >= 9 else ""))
print()
print("=== 全图改动枚数与域归属（复核 V4=510・V5 域外 0） ===")
diff = [(x, y) for y in range(H) for x in range(W) if g[y][x] != g2[y][x]]
print("改动=%d 枚・占全图 %.4f%%" % (len(diff), 100.0 * len(diff) / (W * H)))
per = {}
for nm, (x0, y0, x1, y1, c) in DOM.items():
    per[nm] = sum(1 for (x, y) in diff if x0 <= x <= x1 and y0 <= y <= y1)
dx0, dy0, dx1, dy1 = 127, 68, 192, 161
per["door"] = sum(1 for (x, y) in diff if dx0 <= x <= dx1 and dy0 <= y <= dy1)
outside = [p for p in diff if not any(
    (a <= p[0] <= c and b <= p[1] <= d) for (a, b, c, d) in ((37, 37, 68, 76), (252, 37, 283, 76), (127, 68, 192, 161)))]
print("分域=%s・三域之外=%d 枚 %s" % (per, len(outside), outside[:12]))
