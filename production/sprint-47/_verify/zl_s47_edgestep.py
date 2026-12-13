import io
import json
import sys

sys.path.insert(0, 'production/sprint-47/_verify')
src = io.open('production/sprint-47/_verify/zl_s47_png.py', encoding='utf-8').read().split('P = ')[0]
ns = {}
exec(compile(src, 'z', 'exec'), ns)
grid, lum = ns['grid'], ns['lum']

BASE = '_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json'
TAB = '_tools/spr47_art/trials_s47_v2/tables/'
P = '_tools/spr47_art/trials_s47_v2/png/'
RGB = dict((s['name'], tuple(s['rgb'])) for s in json.load(io.open(BASE, encoding='utf-8'))['slots'])


def cols_from_grid(g):
    H = len(g)
    W = len(g[0])
    out = []
    for x in range(W):
        v = [lum(g[y][x]) for y in range(H) if g[y][x] is not None]
        out.append(sum(v) / len(v) if v else None)
    return out


def cols_from_table(cell, ops, remap=None):
    W, H = cell
    g = [[None] * W for _ in range(H)]

    def put(x, y, cn):
        if 0 <= x < W and 0 <= y < H:
            g[y][x] = RGB[cn if remap is None else remap.get(cn, cn)]
    for o in ops:
        t = o['op']
        if t == 'box':
            for y in range(o['y'], o['y'] + o['h']):
                for x in range(o['x'], o['x'] + o['w']):
                    put(x, y, o['c'])
        elif t == 'hline':
            for i in range(o['n']):
                put(o['x'] + i, o['y'], o['c'])
        elif t == 'vline':
            for i in range(o['n']):
                put(o['x'], o['y'] + i, o['c'])
        elif t == 'put':
            put(o['x'], o['y'], o['c'])
        elif t == 'erase':
            if 0 <= o['x'] < W and 0 <= o['y'] < H:
                g[o['y']][o['x']] = None
    return cols_from_grid(g)


def judge(name, cm):
    W = len(cm)
    left = abs(cm[1] - cm[0])
    right = abs(cm[W - 2] - cm[W - 1])
    seam = abs(cm[W - 1] - cm[0])
    inner = [abs(cm[x + 1] - cm[x]) for x in range(1, W - 2)]
    imax = max(inner)
    ic = sorted(cm[1:W - 1])
    med = ic[len(ic) // 2]
    dip = med - min(cm[0], cm[W - 1])
    print('%-16s 左缘跳=%5.1f 右缘跳=%5.1f 缝内跳=%5.1f | 内列最大跳=%5.1f | 比值(左/内)=%4.1f (右/内)=%4.1f | 暗缘跌落=%5.1f'
          % (name, left, right, seam, imax, left / max(imax, 0.5), right / max(imax, 0.5), dip))
    return left, right, imax, dip


print('== 出厂 PNG 直读（列均亮度・16 逻辑列）==')
for k in ['a', 'b', 'c', 'd']:
    w, h, ct, g = grid(P + 'tile_v2_%s_x8.png' % k)
    judge('tile_v2_' + k, cols_from_grid(g))

print('== 我按表自渲（与 PNG 已证 0/256 不符）・丁档换色族 ==')
d = json.load(io.open(TAB + 'GEN_tile_v2_d.json', encoding='utf-8'))
judge('丁 原样(渲)', cols_from_table(d['cell'], d['ops']))
for tgt in ['窟底', '炭木', '湿泥', '焦墨']:
    judge('丁->' + tgt, cols_from_table(d['cell'], d['ops'], remap={'石脉': tgt}))
print('== 负控与参照 ==')
w, h, ct, g = grid(P + 'neg_n11_salt_x8.png')
judge('neg_n11_salt', cols_from_grid(g))
w, h, ct, g = grid(P + 'ref_tile_v2_d_x8.png')
judge('ref(=丁副本)', cols_from_grid(g))
