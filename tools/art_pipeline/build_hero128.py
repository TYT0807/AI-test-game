#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""从概念图切出新主角 128x128 图集（第一版）。

源：`production/sprint-44/hero/liudao_player_concept_flare.png`
做法：按排检测每帧 → 抠掉石地背景 → 归一化（身体等高、脚底对齐同一地面线）→
      墨水色相青绿转蓝 → 只对人物像素做 64 色量化 → 拼 4 列 × 6 行图集。

六组动作（行）：idle / walk_down / walk_up / walk_side / attack / die。
概念图只有：正面、背面、侧面跑、挥刀。walk_down 与 die 用占位帧顶。
"""
# ⛔ 本件是 hero128_atlas_v1.png 的产出器，⛔ 是盘上任一枚在架图集的产出器。
#    实测脱钩（12-09・主理人 r144/r147・尺＝wf_TK_v4_union_bound_gate_v3__run13.py/62d7948f）：
#    rows 段里 ('die', [idle] * 4) 那一行 声明不同源帧＝1，而 resources/texture/hero128_atlas.png(c8e6dc5f)
#    与 _tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png(4dc9d24b) 的 die 带实测都＝3 形。
#    ⇒ 重产前先跑那把尺逐行对账；对不上停手报主理人，⛔「我记得后来改过」。
#    ⇒ atlas.save('hero128_atlas_v1.png') 那一行与它下面那行 json.dump(...) 保存相对路径 hero128_atlas_v1.png（CWD 依赖），接位到 resources/ 需人为一步。
import colorsys
import json
import os
from collections import deque

from PIL import Image

SRC = 'D:/Create/Game/test-1/production/sprint-44/hero/liudao_player_concept_flare.png'
CELL = 128
BODY_H = 84          # 归一化后的身体高度（像素）
GROUND_Y = 118       # 脚底落在格子里的 y
CENTER_X = 64
K = 64

BANDS = {'A': (140, 285), 'B': (470, 575), 'C': (598, 700), 'D': (730, 840), 'E': (885, 995)}
RUNS = {
    'A': [(561, 682), (719, 837), (871, 991)],
    'B': [(82, 193), (254, 353), (433, 530), (609, 710), (795, 902)],
    'C': [(45, 158), (202, 308), (343, 465), (491, 629), (655, 809), (835, 998)],
    'D': [(59, 154), (234, 330), (392, 518), (570, 699), (769, 872)],
    'E': [(47, 155), (210, 320), (369, 525), (579, 738), (796, 987)],
}


def load():
    im = Image.open(SRC).convert('RGB')
    W, H = im.size
    px = im.load()
    edge = [px[x, y] for x in range(W) for y in (0, H - 1)] + \
           [px[x, y] for y in range(H) for x in (0, W - 1)]
    bg = tuple(sorted(e[i] for e in edge)[len(edge) // 2] for i in range(3))
    return im, px, W, H, bg


def cutout(px, W, H, bg, x0, x1, y0, y1, tol=22):
    """在给定窗口内从四边洪泛抠掉背景，返回 (rgb 图, alpha 图)。"""
    def near(c):
        return abs(c[0] - bg[0]) <= tol and abs(c[1] - bg[1]) <= tol and abs(c[2] - bg[2]) <= tol
    w, h = x1 - x0 + 1, y1 - y0 + 1
    mask = [[False] * w for _ in range(h)]
    q = deque()
    for x in range(w):
        for y in (0, h - 1):
            if near(px[x0 + x, y0 + y]) and not mask[y][x]:
                mask[y][x] = True; q.append((x, y))
    for y in range(h):
        for x in (0, w - 1):
            if near(px[x0 + x, y0 + y]) and not mask[y][x]:
                mask[y][x] = True; q.append((x, y))
    while q:
        x, y = q.popleft()
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nx, ny = x + dx, y + dy
            if 0 <= nx < w and 0 <= ny < h and not mask[ny][nx] and near(px[x0 + nx, y0 + ny]):
                mask[ny][nx] = True; q.append((nx, ny))
    rgb = Image.new('RGB', (w, h), (0, 0, 0))
    al = Image.new('L', (w, h), 0)
    rp, ap = rgb.load(), al.load()
    for y in range(h):
        for x in range(w):
            if not mask[y][x]:
                rp[x, y] = px[x0 + x, y0 + y]
                ap[x, y] = 255
    return rgb, al


def body_metrics(rgb, al):
    """身体上下沿与斗笠中心：斗笠在身体最上面那一截，取它的水平中心。"""
    w, h = rgb.size
    ap = al.load()
    rows = [y for y in range(h) if any(ap[x, y] > 128 for x in range(w))]
    if not rows:
        return None
    top, bot = min(rows), max(rows)
    body_h = bot - top + 1
    band = max(3, int(body_h * 0.28))
    xs = [x for y in range(top, top + band) for x in range(w) if ap[x, y] > 128]
    cx = (min(xs) + max(xs)) // 2 if xs else w // 2
    return top, bot, body_h, cx


def to_blue(c):
    r, g, b = c[0] / 255.0, c[1] / 255.0, c[2] / 255.0
    hh, ss, vv = colorsys.rgb_to_hsv(r, g, b)
    if 130.0 <= hh * 360.0 <= 200.0 and ss > 0.04:
        r, g, b = colorsys.hsv_to_rgb(218.0 / 360.0, ss, vv)
        return (int(r * 255), int(g * 255), int(b * 255))
    return c


def normalize(rgb, al, m):
    top, bot, body_h, cx = m
    s = BODY_H / float(body_h)
    w, h = rgb.size
    nw, nh = max(1, int(round(w * s))), max(1, int(round(h * s)))
    rp, ap = rgb.load(), al.load()
    pre = Image.new('RGB', (w, h), (0, 0, 0))
    pp = pre.load()
    for y in range(h):
        for x in range(w):
            a = ap[x, y]
            if a:
                c = rp[x, y]
                pp[x, y] = (c[0] * a // 255, c[1] * a // 255, c[2] * a // 255)
    pre_s = pre.resize((nw, nh), Image.LANCZOS)
    al_s = al.resize((nw, nh), Image.LANCZOS)
    cell = Image.new('RGB', (CELL, CELL), (0, 0, 0))
    cell_a = Image.new('L', (CELL, CELL), 0)
    ox = CENTER_X - int(round(cx * s))
    oy = GROUND_Y - int(round(bot * s))
    cell.paste(pre_s, (ox, oy)); cell_a.paste(al_s, (ox, oy))
    cp, cap = cell.load(), cell_a.load()
    for y in range(CELL):
        for x in range(CELL):
            a = cap[x, y]
            if a > 0:
                r, g, b = cp[x, y]
                cp[x, y] = (min(255, r * 255 // a), min(255, g * 255 // a), min(255, b * 255 // a))
                cp[x, y] = to_blue(cp[x, y])
    return cell, cell_a


def quantize(cell, cell_a, k=K):
    cp, cap = cell.load(), cell_a.load()
    chars = [(x, y) for y in range(CELL) for x in range(CELL) if cap[x, y] > 128]
    s = Image.new('RGB', (len(chars), 1)); d = s.load()
    for i, (x, y) in enumerate(chars):
        d[i, 0] = cp[x, y]
    pal = s.quantize(colors=k, method=Image.MEDIANCUT, dither=Image.NONE).getpalette()[:k * 3]
    pal = [tuple(pal[i * 3:i * 3 + 3]) for i in range(k)]
    out = Image.new('RGBA', (CELL, CELL), (0, 0, 0, 0)); op = out.load()
    for (x, y) in chars:
        c = cp[x, y]
        best = min(pal, key=lambda p: (p[0] - c[0]) ** 2 + (p[1] - c[1]) ** 2 + (p[2] - c[2]) ** 2)
        op[x, y] = (best[0], best[1], best[2], 255)
    return out


def main():
    im, px, W, H, bg = load()
    print('背景中位色', bg)
    frames = {}
    for band, runs in RUNS.items():
        y0, y1 = BANDS[band]
        for i, (x0, x1) in enumerate(runs):
            rgb, al = cutout(px, W, H, bg, x0, x1, y0 - 6, y1 + 6)
            m = body_metrics(rgb, al)
            if m is None:
                print('  %s%d 抠不出内容，跳过' % (band, i)); continue
            cell, cell_a = normalize(rgb, al, m)
            frames['%s%d' % (band, i)] = quantize(cell, cell_a)
            print('  %s%d 源身高 %d → 归一 %d' % (band, i, m[2], BODY_H))

    idle = frames['A0']
    back = frames['A2']
    side = [frames['B0'], frames['B1'], frames['B2'], frames['B3']]
    atk = [frames['C0'], frames['C2'], frames['C4'], frames['C5']]
# ⛔ 本件是 hero128_atlas_v1.png 的产出器，⛔ 是盘上任一枚在架图集的产出器。
#    实测脱钩（12-09・主理人 r144/r147・尺＝wf_TK_v4_union_bound_gate_v3__run13.py/62d7948f）：
#    rows 段里 ('die', [idle] * 4) 那一行 声明不同源帧＝1，而 resources/texture/hero128_atlas.png(c8e6dc5f)
#    与 _tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png(4dc9d24b) 的 die 带实测都＝3 形。
#    ⇒ 重产前先跑那把尺逐行对账；对不上停手报主理人，⛔「我记得后来改过」。
#    ⇒ atlas.save('hero128_atlas_v1.png') 那一行与它下面那行 json.dump(...) 保存相对路径 hero128_atlas_v1.png（CWD 依赖），接位到 resources/ 需人为一步。
    rows = [
        ('idle', [idle, idle]),
        ('walk_down', [idle] * 4),          # 占位：概念图没有正面走
        ('walk_up', [back] * 4),            # 概念图只有背面一帧，暂静态
        ('walk_side', side),
        ('attack', atk),
        ('die', [idle] * 4),                # 占位：概念图没有倒地
    ]
    atlas = Image.new('RGBA', (CELL * 4, CELL * 6), (0, 0, 0, 0))
    manifest = {'cell': CELL, 'columns': 4, 'rows': 6, 'anims': {}}
    for r, (name, fs) in enumerate(rows):
        manifest['anims'][name] = []
        for c, f in enumerate(fs):
            atlas.paste(f, (c * CELL, r * CELL))
            manifest['anims'][name].append([c * CELL, r * CELL, CELL, CELL])
    atlas.save('hero128_atlas_v1.png')
    json.dump(manifest, open('hero128_atlas_v1.json', 'w'), ensure_ascii=False, indent=1)
    print('图集 hero128_atlas_v1.png', atlas.size, '｜ 六行：', [r[0] for r in rows])


if __name__ == '__main__':
    main()
