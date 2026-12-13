import io
import struct
import zlib
import json


def png(p):
    d = io.open(p, 'rb').read()
    assert d[:8] == b'\x89PNG\r\n\x1a\n', 'not png'
    i = 8
    idat = b''
    w = h = bd = ct = None
    while i < len(d):
        ln = struct.unpack('>I', d[i:i + 4])[0]
        typ = d[i + 4:i + 8]
        body = d[i + 8:i + 8 + ln]
        i += 12 + ln
        if typ == b'IHDR':
            w, h, bd, ct = struct.unpack('>IIBB', body[:10])
        elif typ == b'IDAT':
            idat += body
    raw = zlib.decompress(idat)
    ch = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ct]
    bp = max(1, ch * bd // 8)
    st = w * bp
    out = []
    prev = bytearray(st)
    pos = 0
    for _ in range(h):
        f = raw[pos]
        pos += 1
        cur = bytearray(raw[pos:pos + st])
        pos += st
        for x in range(st):
            a = cur[x - bp] if x >= bp else 0
            b = prev[x]
            c = prev[x - bp] if x >= bp else 0
            if f == 1:
                cur[x] = (cur[x] + a) & 255
            elif f == 2:
                cur[x] = (cur[x] + b) & 255
            elif f == 3:
                cur[x] = (cur[x] + (a + b) // 2) & 255
            elif f == 4:
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                cur[x] = (cur[x] + pr) & 255
        out.append(bytes(cur))
        prev = cur
    return w, h, bd, ct, ch, out


def grid(p, scale=8):
    w, h, bd, ct, ch, rows = png(p)
    W = w // scale
    H = h // scale
    g = []
    for y in range(H):
        r = []
        src = rows[y * scale]
        for x in range(W):
            o = (x * scale) * ch
            if ct == 6:
                a = src[o + 3]
                r.append((src[o], src[o + 1], src[o + 2]) if a >= 128 else None)
            elif ct == 2:
                r.append((src[o], src[o + 1], src[o + 2]))
            else:
                r.append(None)
        g.append(r)
    return w, h, ct, g


def lum(c):
    return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]


def seam(g):
    H = len(g)
    W = len(g[0])
    cm = []
    for x in range(W):
        v = [lum(g[y][x]) for y in range(H) if g[y][x] is not None]
        cm.append(sum(v) / len(v) if v else None)
    rm = []
    for y in range(H):
        v = [lum(g[y][x]) for x in range(W) if g[y][x] is not None]
        rm.append(sum(v) / len(v) if v else None)
    ic = sorted(v for v in cm[1:W - 1] if v is not None)
    ir = sorted(v for v in rm[1:H - 1] if v is not None)
    if not ic or not ir:
        return None
    mc = ic[len(ic) // 2]
    mr = ir[len(ir) // 2]
    def am(xs):
        vs = [v for v in xs if v is not None]
        return min(range(len(xs)), key=lambda i: xs[i] if xs[i] is not None else 9e9)
    sc = (cm[W - 1] + cm[0]) / 2.0 if cm[0] and cm[W - 1] else min(cm[0], cm[W - 1])
    sr = (rm[H - 1] + rm[0]) / 2.0 if rm[0] and rm[H - 1] else min(rm[0], rm[H - 1])
    return dict(W=W, H=H, mc=mc, mr=mr, dip_c=mc - sc, dip_r=mr - sr,
                amin=am(cm), rmin=am(rm),
                edges_c=[round(cm[0], 1), round(cm[W - 1], 1)],
                edges_r=[round(rm[0], 1), round(rm[H - 1], 1)])


P = '_tools/spr47_art/trials_s47_v2/png/'
TAB = '_tools/spr47_art/trials_s47_v2/tables/'
BASE = '_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json'


def render_table(cell, ops):
    B = json.load(io.open(BASE, encoding='utf-8'))
    rgb = dict((s['name'], tuple(s['rgb'])) for s in B['slots'])
    W, H = cell
    g = [[None] * W for _ in range(H)]

    def put(x, y, cn):
        if 0 <= x < W and 0 <= y < H:
            g[y][x] = rgb[cn]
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


def uniform(p, scale=8):
    w, h, bd, ct, ch, rows = png(p)
    bad = 0
    for by in range(h // scale):
        for bx in range(w // scale):
            ref = None
            for dy in range(scale):
                src = rows[by * scale + dy]
                for dx in range(scale):
                    o = (bx * scale + dx) * ch
                    v = tuple(src[o:o + 4])
                    if ref is None:
                        ref = v
                    elif v != ref:
                        bad += 1
    return bad


for k in ['a', 'b', 'c', 'd']:
    f = P + 'tile_v2_%s_x8.png' % k
    d = json.load(io.open(TAB + 'GEN_tile_v2_%s.json' % k, encoding='utf-8'))
    w, h, ct, g = grid(f)
    rt = render_table(d['cell'], d['ops'])
    diff = sum(1 for y in range(16) for x in range(16)
               if (g[y][x] is None) != (rt[y][x] is None)
               or (g[y][x] is not None and g[y][x] != rt[y][x]))
    print('自校 tile_v2_%s: 8x8 块内不同色像素数=%d ・我按表重渲 vs 出厂 PNG 不同的逻辑格=%d/256'
          % (k, uniform(f), diff))

for f in ['ref_tile_v2_d_x8.png', 'neg_n11_salt_x8.png']:
    w, h, ct, g = grid(P + f)
    s = seam(g)
    print('%-24s %dx%d ct=%d 逻辑%d x %d | 接缝跌落 列%+.1f 行%+.1f | 最暗列=%d 最暗行=%d | 边界列%s 边界行%s'
          % (f, w, h, ct, s['W'], s['H'], s['dip_c'], s['dip_r'], s['amin'], s['rmin'],
             s['edges_c'], s['edges_r']) if s else ('%-24s 不可测' % f))

for f in ['tile_v2_a_x8.png', 'tile_v2_b_x8.png', 'tile_v2_c_x8.png', 'tile_v2_d_x8.png']:
    w, h, ct, g = grid(P + f)
    s = seam(g)
    print('%-24s 接缝跌落 列%+.1f 行%+.1f | 最暗列=%d 最暗行=%d | 边界列%s 边界行%s'
          % (f, s['dip_c'], s['dip_r'], s['amin'], s['rmin'], s['edges_c'], s['edges_r']))

