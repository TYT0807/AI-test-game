#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r154：平头环的完整口径重算（我自己・⛔ 用他俩的尺）＋守卫归属核实＋探针件身份核实。
E1 刀身结构现读（刀 1 到底有没有调 v6_guard・:403 是不是模块层 main()）
E2 环几何全口径：整圈／域内／按切因分解（左右 vs 上边）
E3 域内发射像素的底色归属（LAMP_MASK／WEB_MASK／纯墙）＋是否真落在 WEB9 连通块上
E4 他们报的四个块 bbox 与 n 逐枚复核
E5 探针三件身份＋watch_register 现读
"""
import hashlib
import os
import re
import struct
import time
import zlib

ROOT = r"D:/Create/Game/test-1"


def id8(rel):
    p = os.path.join(ROOT, rel)
    b = open(p, "rb").read()
    return "md5-8=%s bytes=%d LF=%d CR=%d mtime=%s" % (
        hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13),
        time.strftime("%H:%M:%S", time.localtime(os.path.getmtime(p))))


# ---------- PNG 索引色自解（沿用 r148 的解码器） ----------
def read_idx(rel):
    b = open(os.path.join(ROOT, rel), "rb").read()
    assert b[:8] == b"\x89PNG\r\n\x1a\n"
    p, plte, idat, hdr, trns = 8, b"", b"", None, b""
    while p < len(b):
        ln = struct.unpack(">I", b[p:p + 4])[0]
        typ = b[p + 4:p + 8].decode()
        data = b[p + 8:p + 8 + ln]
        if typ == "IHDR":
            hdr = struct.unpack(">IIBBBBB", data)
        elif typ == "PLTE":
            plte = data
        elif typ == "tRNS":
            trns = data
        elif typ == "IDAT":
            idat += data
        p += 12 + ln
    W, H, depth, ct, comp, filt, inter = hdr
    assert (depth, ct, inter) == (8, 3, 0), hdr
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


W, H, pal, g = read_idx("resources/texture/generated/cellar_bg.png")
W2, H2, pal2, g2 = read_idx("production/sprint-45/scene/cellar_bg_p2_v1.png")
print("E0| 被量件 %dx%d・产物 %dx%d" % (W, H, W2, H2))

DOM = {"lamp_l": (37, 37, 68, 76, (53.2976, 28.5238)), "lamp_r": (252, 37, 283, 76, (268.5061, 28.3780))}
LAMP = set("604035 6E594B A58266".split())
WEB = set("39322F 332A28".split())
R1, R2 = 13.0, 21.0

print()
print("=== E2/E3 环几何全口径（质心用我自己 r147 的 8-conn 质心算法已核・此处只重算切因） ===")
for nm, (x0, y0, x1, y1, (cx, cy)) in DOM.items():
    full = []
    for y in range(0, H):
        for x in range(0, W):
            d = ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5
            if R1 <= d < R2:
                full.append((x, y))
    inside = [(x, y) for (x, y) in full if x0 <= x <= x1 and y0 <= y <= y1]
    out = [(x, y) for (x, y) in full if not (x0 <= x <= x1 and y0 <= y <= y1)]
    cut_top = [(x, y) for (x, y) in out if y < y0]
    cut_bot = [(x, y) for (x, y) in out if y > y1]
    cut_side = [(x, y) for (x, y) in out if (x < x0 or x > x1) and y0 <= y <= y1]
    print("%s 整圈 r2 带=%d・域内=%d・域外=%d（上边切=%d・下边切=%d・左右切=%d）" % (
        nm, len(full), len(inside), len(out), len(cut_top), len(cut_bot), len(cut_side)))
    r1in = [(x, y) for (x, y) in inside if ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5 < R1]
    r2in = [(x, y) for (x, y) in inside if ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5 >= R1]
    print("   域内按圈分：r1 带=%d・r2 带=%d（对照 V7 报数应等）" % (len(r1in), len(r2in)))
    for lbl, sel in (("域内发射", inside), ("切剩之前整圈", full)):
        cl = {"LAMP": 0, "WEB": 0, "墙": 0}
        for (x, y) in sel:
            c = pal[g[y][x]].hex().upper()
            cl["LAMP" if c in LAMP else ("WEB" if c in WEB else "墙")] += 1
        print("   %s(%d 枚) 底色归属＝%s" % (lbl, len(sel), cl))

print()
print("=== E1 刀身结构现读・守卫归属 ===")
L = open(os.path.join(ROOT, "_tools", "s45v6_bg_knife_b.py"), encoding="utf-8").read().split("\n")
print("E1| :403＝%r" % L[402].strip())
print("E1| v6_guard 定义在 :%d・全文件调用点＝%s" % (
    241, [i + 1 for i, l in enumerate(L) if re.search(r"\bv6_guard\s*\(", l)]))
print("E1| 环发射段（:218–:236）逐行：")
for i in range(217, 236):
    print("     :%d %s" % (i + 1, L[i].strip()[:160]))
print("E1| 该段是否出现 guard／MASK 字样＝%s" % any(
    ("guard" in l.lower() or "MASK" in l) for l in L[217:236]))

print()
print("=== E4 连通块复核（我自己的 8-conn・WEB=蛛网两色・LAMP=灯罩三色・n 阈值随报数） ===")


def comps(mask, xmin=0):
    seen = set()
    out = []
    pts = [(x, y) for y in range(H) for x in range(xmin, W) if pal[g[y][x]].hex().upper() in mask]
    pset = set(pts)
    for s in pts:
        if s in seen:
            continue
        stack = [s]; seen.add(s); blk = []
        while stack:
            x, y = stack.pop(); blk.append((x, y))
            for dx in (-1, 0, 1):
                for dy in (-1, 0, 1):
                    n = (x + dx, y + dy)
                    if n in pset and n not in seen:
                        seen.add(n); stack.append(n)
        xs = [p[0] for p in blk]; ys = [p[1] for p in blk]
        out.append((min(xs), min(ys), max(xs), max(ys), len(blk)))
    return out


web = comps(WEB)
big = sorted([c for c in web if c[4] >= 9], key=lambda c: -c[4])[:10]
for c in big:
    print("   WEB n>=9 bbox=[%d,%d,%d,%d] n=%d" % c)
lamp = comps(LAMP)
for c in sorted(lamp, key=lambda c: -c[4])[:6]:
    print("   LAMP n>=9 bbox=[%d,%d,%d,%d] n=%d" % c)
print("   ⇒ 环带像素落进 WEB9 大块内的枚数：")
for nm, (x0, y0, x1, y1, (cx, cy)) in DOM.items():
    inb = 0
    for y in range(0, H):
        for x in range(0, W):
            d = ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5
            if R1 <= d < R2 and pal[g[y][x]].hex().upper() in WEB:
                for (bx0, by0, bx1, by1, bn) in big:
                    if bx0 <= x <= bx1 and by0 <= y <= by1:
                        inb += 1; break
    print("      %s 整圈里底色∈WEB 且落在 WEB9 大块 bbox 内＝%d 枚" % (nm, inb))

print()
print("=== E5 探针／登记件／刀态身份现读 ===")
for rel in ("_tools/s45v6_r2clip_probe.py", "_tools/s45v6_r2clip_probe_run1.log",
            "_tools/s45v6_r2clip_probe_run2.log", "_tools/spr45_b/watch_register.md",
            "_tools/s45v6_bg_knife_b.py", "_tools/s45v6_bg_knife_b_run3.log",
            "_tools/s45v6_bg_knife_b_cert_run3.json", "_tools/s45v6_bg_knife_b_cert_run1.json",
            "production/sprint-45/scene/cellar_bg_p2_v1.png",
            "_tools/zhuliren_scratch/build_hero128.py"):
    try:
        print("   %-56s %s" % (rel, id8(rel)))
    except OSError as e:
        print("   %-56s ERR %s" % (rel, e))
wr = open(os.path.join(ROOT, "_tools/spr45_b/watch_register.md"), "rb").read().decode("utf-8").split("\n")
print("   watch_register 首行＝%s" % wr[0][:110])
print("   行数=%d・每行前 40 字：%s" % (len([x for x in wr if x.strip()]), [x[:40] for x in wr if x.strip()]))
