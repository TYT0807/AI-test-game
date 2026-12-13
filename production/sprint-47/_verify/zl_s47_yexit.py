# -*- coding: utf-8 -*-
"""裁-YZ 出口丁可行性探针（主理人自算・合成可满足性测试・⛔ 当试片数据）。
问：正典 §五 强制的「最下 1 行用较暗色」能不能**不整行贯通**地满足？
若能，则 裁-ZG 的 y 向缝与 闸② 的行占空比可同时过，且**正典一个字不用改**。
四个变体：V0 原样・V1 摘掉底缘整行（违正典・对照）・V2 底缘改断续 ≤13/16・V3 底缘断续且错位。
口径显式双写：*_adj＝相邻列/行跳（max(steps[0],steps[W-2])）・*_seam＝跨格界跳（|cm[W-1]-cm[0]|）。
"""
import io
import json

BASE = '_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json'
TAB = '_tools/spr47_art/trials_s47_v2/tables/GEN_tile_v2_a.json'
LUM_W = (0.2126, 0.7152, 0.0722)
DARK = 120.0

RGB = dict((s['name'], tuple(s['rgb'])) for s in
           json.load(io.open(BASE, encoding='utf-8'))['slots'])


def render(ops):
    g = [[None] * 16 for _ in range(16)]
    for o in ops:
        op = o['op']
        if op == 'box':
            for y in range(o['y'], o['y'] + o['h']):
                for x in range(o['x'], o['x'] + o['w']):
                    g[y][x] = o['c']
        elif op == 'hline':
            for x in range(o['x'], o['x'] + o['n']):
                g[o['y']][x] = o['c']
        elif op == 'vline':
            for y in range(o['y'], o['y'] + o['n']):
                g[y][o['x']] = o['c']
        elif op == 'put':
            g[o['y']][o['x']] = o['c']
        elif op == 'erase':
            g[o['y']][o['x']] = None
        else:
            raise SystemExit('unknown op ' + op)
    return g


def lum_of(name):
    r, gg, b = RGB[name]
    return LUM_W[0] * r + LUM_W[1] * gg + LUM_W[2] * b


def prof(g):
    cm = [sum(lum_of(g[y][x]) for y in range(16)) / 16 for x in range(16)]
    rm = [sum(lum_of(g[y][x]) for x in range(16)) / 16 for y in range(16)]
    return cm, rm


def steps(v):
    return [abs(v[i + 1] - v[i]) for i in range(len(v) - 1)]


def judge(tag, g):
    cm, rm = prof(g)
    sc, sr = steps(cm), steps(rm)
    ex_adj = max(sc[0], sc[14])
    ey_adj = max(sr[0], sr[14])
    ex_seam = abs(cm[15] - cm[0])
    ey_seam = abs(rm[15] - rm[0])
    ix = max(sc[1:14])
    iy = max(sr[1:14])
    dark_cols = [x for x in range(16) if sum(1 for y in range(16) if lum_of(g[y][x]) < DARK) >= 14]
    dark_rows = [y for y in range(16) if sum(1 for x in range(16) if lum_of(g[y][x]) < DARK) >= 14]
    yb = [x for x in range(16)
          if lum_of(g[0][x]) < DARK and lum_of(g[15][x]) < DARK]
    row15_dark = sum(1 for x in range(16) if lum_of(g[15][x]) < DARK)
    gate2 = bool(dark_cols or dark_rows)
    yb_red = bool(yb)
    yy_red = any([ex_adj >= 60.0 or ex_adj >= 2.0 * ix, ey_adj >= 60.0 or ey_adj >= 2.0 * iy,
                  ex_seam >= 60.0 or ex_seam >= 2.0 * ix, ey_seam >= 60.0 or ey_seam >= 2.0 * iy])
    print('%-34s Ex_adj=%6.1f Ex_seam=%6.1f Ix=%5.1f | Ey_adj=%6.1f Ey_seam=%6.1f Iy=%5.1f | '
          '闸②列%s行%s row15暗=%2d/16 YBx=%d => %s' %
          (tag, ex_adj, ex_seam, ix, ey_adj, ey_seam, iy,
           dark_cols, dark_rows, row15_dark, len(yb),
           'RED' if (gate2 or yb_red or yy_red) else 'GREEN'))
    print('%-34s 判据：闸②%s・裁-YB%s・裁-ZG(双向,含跨格界)%s' %
          ('', '红' if gate2 else '绿', '红' if yb_red else '绿', '红' if yy_red else '绿'))


ops = json.load(io.open(TAB, encoding='utf-8'))['ops']
print('=== 原表 ops=%d 枚・底缘笔＝%s ===' % (len(ops), ops[2]))
judge('V0 原样', render(ops))

o1 = [o for i, o in enumerate(ops) if i != 2]
judge('V1 摘底缘整行(违正典)', render(o1))

o2 = list(ops)
o2[2] = {'op': 'hline', 'x': 2, 'y': 15, 'n': 12, 'c': '石脉'}
judge('V2 底缘断续12/16', render(o2))

o3 = list(ops)
o3[2] = {'op': 'hline', 'x': 1, 'y': 15, 'n': 10, 'c': '石脉'}
judge('V3 底缘断续10/16错位', render(o3))

# 由 V2/V3 斜率估：每枚暗格约贡献 (112-13)/12 ≈ 8.2 的行均跌落 ⇒ 求过闸的枚数边界
for nn in (6, 5, 4, 3, 2):
    o = list(ops)
    o[2] = {'op': 'hline', 'x': 2, 'y': 15, 'n': nn, 'c': '石脉'}
    judge('V4 底缘断续%d/16' % nn, render(o))

print()
print('说明：V2／V3 若判 GREEN ⇒ 「最下 1 行用较暗色」可以**不贯通**地满足')
print('      ⇒ 存在一条**不改正典**的出口（＝裁-YZ 出口丁）。')
print('      V1 只作对照：它证明摘掉底缘确实能绿，但那一步违正典 §五、本批 ⛔ 走。')
