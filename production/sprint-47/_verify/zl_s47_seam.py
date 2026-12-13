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

    def put(x, y, cname):
        if 0 <= x < W and 0 <= y < H:
            nm = cname if remap is None else remap.get(cname, cname)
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
            x, y = o['x'], o['y']
            if 0 <= x < W and 0 <= y < H:
                g[y][x] = None
    return g


def metrics(g):
    H = len(g)
    W = len(g[0])
    L = [[lum(c) if c is not None else None for c in row] for row in g]
    vals = sorted(v for row in L for v in row if v is not None)
    med = vals[len(vals) // 2]
    thr = med - 20.0

    def frac_col(x):
        n = [L[y][x] for y in range(H) if L[y][x] is not None]
        return sum(1 for v in n if v <= thr) / float(max(1, len(n)))

    def frac_row(y):
        n = [L[y][x] for x in range(W) if L[y][x] is not None]
        return sum(1 for v in n if v <= thr) / float(max(1, len(n)))

    fc = [frac_col(x) for x in range(W)]
    fr = [frac_row(y) for y in range(H)]
    ic = max(fc[1:W - 1])
    ir = max(fr[1:H - 1])
    ec = max(fc[0], fc[W - 1])
    er = max(fr[0], fr[H - 1])
    one = 1.0 / W
    return dict(med=med, thr=thr, fc=fc, fr=fr,
                Jc=ec / max(ic, one), Jr=er / max(ir, one),
                ic=ic, ir=ir, ec=ec, er=er)


for k in ['a', 'b', 'c', 'd']:
    d = json.load(io.open(TAB + 'GEN_tile_v2_%s.json' % k, encoding='utf-8'))
    m = metrics(render(d['cell'], d['ops']))
    print('%s 底lum=%.1f thr=%.1f | 边界列暗占比 c0=%.2f c15=%.2f 内列峰=%.2f Jc=%.2f | 边界行 r0=%.2f r15=%.2f 内行峰=%.2f Jr=%.2f'
          % (k, m['med'], m['thr'], m['fc'][0], m['fc'][15], m['ic'], m['Jc'],
             m['fr'][0], m['fr'][15], m['ir'], m['Jr']))

d = json.load(io.open(TAB + 'GEN_tile_v2_d.json', encoding='utf-8'))
print('--- 丁档 dup 换色后（石脉 -> 八枚候选）接缝指数 ---')
for tgt in ['窟底', '漆影', '暗墨', '重墨', '焦墨', '灰络', '炭木', '湿泥']:
    m = metrics(render(d['cell'], d['ops'], remap={'石脉': tgt}))
    print('  ->%-3s #%02X%02X%02X lum=%.1f  Jc=%.2f Jr=%.2f  c0=%.2f c15=%.2f r0=%.2f r15=%.2f'
          % (tgt, RGB[tgt][0], RGB[tgt][1], RGB[tgt][2], lum(RGB[tgt]),
             m['Jc'], m['Jr'], m['fc'][0], m['fc'][15], m['fr'][0], m['fr'][15]))
