import json, io

BASE = '_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json'
TAB = '_tools/spr47_art/trials_s47_v2/tables/'
B = json.load(io.open(BASE, encoding='utf-8'))
RGB = dict((s['name'], tuple(s['rgb'])) for s in B['slots'])


def lum(c):
    return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]


def render(cell, ops, remap=None):
    W, H = cell
    g = [[None] * W for _ in range(H)]

    def put(x, y, cn):
        if 0 <= x < W and 0 <= y < H:
            nm = cn if remap is None else remap.get(cn, cn)
            g[y][x] = RGB[nm]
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
    return g


def prof(g):
    H = len(g)
    W = len(g[0])
    cm, rm = [], []
    for x in range(W):
        v = [lum(g[y][x]) for y in range(H) if g[y][x] is not None]
        cm.append(sum(v) / len(v) if v else None)
    for y in range(H):
        v = [lum(g[y][x]) for x in range(W) if g[y][x] is not None]
        rm.append(sum(v) / len(v) if v else None)
    return cm, rm


def report(name, g):
    W = len(g[0])
    H = len(g)
    cm, rm = prof(g)
    ic = sorted(cm[1:W - 1])
    ir = sorted(rm[1:H - 1])
    inner_med_c = ic[len(ic) // 2]
    inner_med_r = ir[len(ir) // 2]
    # 接缝 = 平铺后 col(W-1) 与下一格 col(0) 相邻；取二者均值与内部中位之比
    seam_c = (cm[W - 1] + cm[0]) / 2.0
    seam_r = (rm[H - 1] + rm[0]) / 2.0
    dip_c = inner_med_c - seam_c
    dip_r = inner_med_r - seam_r
    amp_c = max(cm) - min(cm)
    amp_r = max(rm) - min(rm)
    argmin_c = cm.index(min(cm))
    argmin_r = rm.index(min(rm))
    at_edge_c = argmin_c in (0, W - 1)
    at_edge_r = argmin_r in (0, H - 1)
    print('%-14s 内列中位=%.1f 接缝列均=%.1f 跌落=%+.1f | 内行中位=%.1f 接缝行均=%.1f 跌落=%+.1f | 列振幅=%.1f 最暗列=%d%s 行振幅=%.1f 最暗行=%d%s'
          % (name, inner_med_c, seam_c, dip_c, inner_med_r, seam_r, dip_r,
             amp_c, argmin_c, '(边界)' if at_edge_c else '', amp_r, argmin_r,
             '(边界)' if at_edge_r else ''))
    return dict(dip_c=dip_c, dip_r=dip_r, amp_c=amp_c, amp_r=amp_r,
                argmin_c=argmin_c, argmin_r=argmin_r)


tabs = {}
for k in ['a', 'b', 'c', 'd']:
    d = json.load(io.open(TAB + 'GEN_tile_v2_%s.json' % k, encoding='utf-8'))
    tabs[k] = d
    report('tile_v2_' + k, render(d['cell'], d['ops']))

print('--- 丁档：dup 换色八候选，接缝剖面是否变动 ---')
base = report('丁 原样', render(tabs['d']['cell'], tabs['d']['ops']))
for tgt in ['窟底', '漆影', '暗墨', '重墨', '焦墨', '灰络', '炭木', '湿泥']:
    m = report('丁->' + tgt, render(tabs['d']['cell'], tabs['d']['ops'], remap={'石脉': tgt}))
    print('     Δ(接缝跌落 列/行) = %+.1f / %+.1f   Δ(振幅) = %+.1f / %+.1f'
          % (m['dip_c'] - base['dip_c'], m['dip_r'] - base['dip_r'],
             m['amp_c'] - base['amp_c'], m['amp_r'] - base['amp_r']))

print('--- 铃：几何是否落在边界 ---')
for nm in ['bell_v2', 'bell_a2']:
    d = json.load(io.open(TAB + 'GEN_%s.json' % nm, encoding='utf-8'))
    report(nm, render(d['cell'], d['ops']))
