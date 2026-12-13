#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r194_zoom128.py · 世界格 128 的视野算术 + 现盘源格规模普查（纯只读・自带 IHDR 解析）

⛔ 不 import 受控件（自带 struct/zlib 解 IHDR）・⛔ 写任何件
"""
import hashlib
import os
import struct

ROOT = "D:/Create/Game/test-1"
TEX = os.path.join(ROOT, "resources", "texture")
VIEW_W, VIEW_H = 1280, 720  # project.godot:29-30（编程侧报，本趟自核见 [C]）


def ihdr(path):
    b = open(path, "rb").read(33)
    assert b[:8] == b"\x89PNG\r\n\x1a\n", path
    w, h, bd, ct = struct.unpack(">IIBB", b[16:26])
    return w, h, bd, ct


print("[A] 视口与 ZOOM 现读（⛔ 抄编程侧的号）")
pg = os.path.join(ROOT, "project.godot")
t = open(pg, encoding="utf-8", errors="replace").read().replace("\r\n", "\n").split("\n")
for k, l in enumerate(t):
    if "viewport_width" in l or "viewport_height" in l or "stretch/mode" in l or "stretch/aspect" in l:
        print("[A]|project.godot:%d| %s" % (k + 1, l.strip()))
gm = os.path.join(ROOT, "scripts", "game_main.gd")
b = open(gm, "rb").read()
print("[A]|game_main.gd|%s/%d B/LF %d/CR %d" % (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)))
gl = b.decode("utf-8", "replace").replace("\r\n", "\n").split("\n")
for k, l in enumerate(gl):
    if "const TILE :=" in l or "const ZOOM :=" in l or "const ARENA_W :=" in l or "const ARENA_H :=" in l:
        print("[A]|game_main.gd:%d| %s" % (k + 1, l.strip()))

print("\n[B] 现盘源格普查（全仓 PNG・我自己解 IHDR）")
buckets, files = {}, []
for r, _d, fs in os.walk(TEX):
    for fn in sorted(fs):
        if fn.lower().endswith(".png"):
            p = os.path.join(r, fn)
            w, h, bd, ct = ihdr(p)
            files.append((os.path.relpath(p, ROOT).replace("\\", "/"), w, h, bd, ct, os.path.getsize(p)))
for _p, w, h, _b, _c, _s in files:
    key = "square:%d" % w if w == h else "nonsquare"
    buckets[key] = buckets.get(key, 0) + 1
print("[B]|全仓 PNG 枚数=%d（编程侧报 113）" % len(files))
for k in sorted(buckets, key=lambda x: (-1 if x == "nonsquare" else int(x.split(":")[1]))):
    print("[B]|  %-12s|%d 枚" % (k, buckets[k]))
sq16 = sum(1 for _p, w, h, _b, _c, _s in files if w == h == 16)
sq32 = sum(1 for _p, w, h, _b, _c, _s in files if w == h == 32)
nonsq = sum(1 for _p, w, h, _b, _c, _s in files if w != h)
bigger = [(p, w, h) for p, w, h, _b, _c, _s in files if max(w, h) >= 64]
print("[B]|16×16=%d・32×32=%d・非方=%d・边长≥64=%d" % (sq16, sq32, nonsq, len(bigger)))
for p, w, h in bigger:
    print("[B]|  >=64| %dx%d| %s" % (w, h, p))

print("\n[C] 世界格 128 下的视野算术（ZOOM 扫描）")
print("[C]|屏上每格 px = 128 × ZOOM）・视野格数 = floor(1280/每格) × floor(720/每格)")
cur_w, cur_h = VIEW_W / (16 * 3.0), VIEW_H / (16 * 3.0)
print("[C]|现状基准 TILE=16 ZOOM=3.0|每格 48.0 屏 px|视野 %.2f×%.2f 格＝%.1f 格・可见世界 %.2f×%.2f 世界 px"
      % (cur_w, cur_h, cur_w * cur_h, VIEW_W / 3.0, VIEW_H / 3.0))
for z in (1.0, 0.75, 0.5, 0.375, 0.25, 0.1875):
    cell = 128 * z
    fw, fh = VIEW_W / cell, VIEW_H / cell
    int_ratio = (128 % cell == 0) if cell <= 128 else None
    print("[C]|ZOOM=%.4f|每格 %6.2f 屏 px|视野 %.2f×%.2f 格（floor %d×%d＝%.0f 格）|源→屏比 %s"
          % (z, cell, fw, fh, int(fw), int(fh), int(fw) * int(fh),
             ("整数 %s" % (128 // cell if cell and 128 % cell == 0 else "×")) if int_ratio else "非整数比→⛔ 硬边破"))
print("[C]|视野等同现状（400 格）所需 ZOOM=%.4f|每格 %.2f 屏 px"
      % (1280 / (26.666 * 128), 128 * (1280 / (26.666 * 128))))
print("[C]|硬边律：Godot 纹理缩放只在 **整数比** 下保硬边（÷2 ÷4 ÷1）；128→48 非整数比 ⇒ 需另定过滤/重采样口径")

print("\n[D] 重画规模（按族估枚数・只数不改）")
fam = {"monsters/": 0, "generated/": 0, "瓦片/浮游炮等 texture 根": 0, "hero128_atlas": 0, "其它": 0}
for p, w, h, _b, _c, _s in files:
    if "/monsters/" in p:
        fam["monsters/"] += 1
    elif "/generated/" in p:
        fam["generated/"] += 1
    elif p.endswith("hero128_atlas.png"):
        fam["hero128_atlas"] += 1
    elif p.startswith("resources/texture/"):
        fam["瓦片/浮游炮等 texture 根"] += 1
    else:
        fam["其它"] += 1
for k, v in fam.items():
    print("[D]|%-26s|%d 枚" % (k, v))
print("[D]|⇒ 16 档（%.0f%% 的在盘枚数）是「世界格 128」最直接的重画面" % (100.0 * sq16 / len(files)))
print("\n[done] r194")
