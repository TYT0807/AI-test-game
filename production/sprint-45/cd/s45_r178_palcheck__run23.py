# -*- coding: utf-8 -*-
# s45_r178_palcheck.py —— 现网图集到底几色 / 有没有羽化（run23，只读；纯标准库自解 PNG）
import zlib, struct, os, collections, sys

def png(p):
    d = open(p, 'rb').read()
    assert d[:8] == b'\x89PNG\r\n\x1a\n', p
    idat = b''; plte = b''; w = h = bit = ct = 0
    i = 8
    while i < len(d):
        ln = struct.unpack('>I', d[i:i+4])[0]; typ = d[i+4:i+8]; data = d[i+8:i+8+ln]
        if typ == b'IHDR': w, h, bit, ct = struct.unpack('>IIBB', data[0:10])
        elif typ == b'PLTE': plte = data
        elif typ == b'IDAT': idat += data
        i += 12 + ln
    raw = zlib.decompress(idat)
    ch = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ct]
    bpp = max(1, ch * bit // 8); stride = (w * ch * bit + 7) // 8
    out = bytearray(); prev = bytearray(stride); pos = 0
    for y in range(h):
        f = raw[pos]; pos += 1
        line = bytearray(raw[pos:pos+stride]); pos += stride
        for x in range(stride):
            a = line[x-bpp] if x >= bpp else 0; b = prev[x]; c = prev[x-bpp] if x >= bpp else 0
            if f == 1: line[x] = (line[x] + a) & 255
            elif f == 2: line[x] = (line[x] + b) & 255
            elif f == 3: line[x] = (line[x] + (a + b) // 2) & 255
            elif f == 4:
                pp = a + b - c; pa = abs(pp-a); pb = abs(pp-b); pc = abs(pp-c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        out += line; prev = line
    return w, h, bit, ct, plte, bytes(out), stride, bpp

def report(p, cell=128):
    if not os.path.exists(p):
        print('  %-52s \u4e0d\u5728\u76d8' % p); return None
    w, h, bit, ct, plte, out, stride, bpp = png(p)
    cols = {0: 'gray', 2: 'RGB', 3: 'PAL', 4: 'GA', 6: 'RGBA'}[ct]
    rgb = set(); semi = 0; total = w * h; opaque = 0; hist = collections.Counter()
    for y in range(h):
        base = y * stride
        for x in range(w):
            o = base + x * bpp
            if ct == 3:
                k = out[o]
                if plte and k * 3 + 2 < len(plte): c = plte[k*3:k*3+3]
                else: c = bytes([k, k, k])
                rgb.add(bytes(c)); opaque += 1; continue
            if ct == 6:
                c = out[o:o+3]; a = out[o+3]
            elif ct == 2:
                c = out[o:o+3]; a = 255
            elif ct == 4:
                c = bytes([out[o], out[o], out[o]]); a = out[o+1]
            else:
                c = bytes([out[o]]*3); a = 255
            if a == 0: continue
            if 0 < a < 255: semi += 1
            rgb.add(bytes(c)); opaque += 1; hist[a] += 1
    print('  %-52s %4dx%-4d bit%d %-5s  \u8272=%4d  \u534a\u900f\u660e=%5d (%.1f%%)  \u4e0d\u900f\u660e=%6d' %
          (p, w, h, bit, cols, len(rgb), semi, 100.0*semi/max(1, total), opaque))
    return len(rgb), semi

print('== A. \u4e3b\u89d2 128 \u73b0\u94fe vs \u53e3\u5f84\u5199\u7684\u300c10 \u8272\u7d22\u5f15\u3001\u65e0\u6297\u952f\u9f7f\u300d==')
for p in ['resources/texture/hero128_atlas.png']:
    report(p)
print('')
print('== B. \u540c\u53e3\u5f84\u4e0b\u7684\u5bf9\u7167\u7ec4\uff08\u7a0b\u5e8f\u5316\u4ea7\u7269\uff09==')
for p in ['resources/texture/wraithswarm.png', 'resources/texture/\u52a8\u6001\u74e6\u7247.png',
          'resources/texture/\u6d6e\u6e38\u70ae.png', 'resources/texture/\u7206\u70b8\u7279\u6548.png',
          'resources/texture/\u74e6\u7247.png', 'resources/texture/\u9053\u5177ui.png',
          'resources/texture/jie_shou_overlay.png']:
    report(p)
print('')
print('== C. generated/ \u91cc\u53d6 12 \u679a\u6253\u6837 ==')
g = 'resources/texture/generated'
fs = sorted([x for x in os.listdir(g) if x.endswith('.png')])[:12]
for x in fs: report(os.path.join(g, x).replace('\\', '/'))
print('')
print('== D. monsters/ \u5168 21 \u679a\uff08CC0 \u65cf\uff09==')
m = 'resources/texture/monsters'
for x in sorted(os.listdir(m)):
    if x.endswith('.png'): report(os.path.join(m, x).replace('\\', '/'))
