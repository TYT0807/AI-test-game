# -*- coding: utf-8 -*-
"""
pngio.py · 纯 stdlib 的 RGBA PNG 解码/编码 + 确定性 median-cut 量化器。

为什么自带一份：`_tools/spr25_art_gen.py:352 read_png_rgba` 里 assert 只吃 filter 0，
而 hero128_atlas 用的是 Sub/Average，读不了。这里补齐 5 种 filter。

确定性纪律（这套代码要给门禁用，任何隐式随机都会让「同表两渲必同像素」的 R2 自检破产）：
  · median-cut 的候选序列一律先 sorted() 再切，平局按 (体积, 像素数, 最小键) 定序。
  · 量化器不读时钟、不读 hash 种序（dict 只用于计数，遍历前排序）。
"""
import struct
import zlib
from collections import Counter


# ----------------------------------------------------------------- 解码
def read_png(path):
    """返回 (w, h, rgba_bytes, meta)。支持 8bit RGBA / RGB / GA / G，含全部 5 种 filter。"""
    d = open(path, 'rb').read()
    assert d[:8] == b'\x89PNG\r\n\x1a\n', 'not a PNG: ' + path
    pos, idat, hdr, plte, trns = 8, bytearray(), None, None, None
    while pos + 8 <= len(d):
        ln = struct.unpack('>I', d[pos:pos + 4])[0]
        typ = d[pos + 4:pos + 8]
        data = d[pos + 8:pos + 8 + ln]
        pos += 12 + ln
        if typ == b'IHDR':
            hdr = struct.unpack('>IIBBBBB', data)
        elif typ == b'IDAT':
            idat += data
        elif typ == b'PLTE':
            plte = data
        elif typ == b'tRNS':
            trns = data
        elif typ == b'IEND':
            break
    w, h, bd, ct, cm, fm, inter = hdr
    assert bd == 8, 'only 8bit supported: %s' % path
    assert inter == 0, 'interlaced unsupported: %s' % path
    ch = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ct]
    assert ch in (1, 2, 3, 4)
    if ct == 3:
        assert plte is not None, 'palette PNG without PLTE: %s' % path
    stride = w * ch
    raw = zlib.decompress(bytes(idat))
    assert len(raw) == stride * h + h, 'IDAT size mismatch in %s' % path

    def paeth(a, b, c):
        p = a + b - c
        pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
        return a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)

    out = bytearray()
    prev = bytearray(stride)
    o = 0
    for _y in range(h):
        f = raw[o]
        o += 1
        cur = bytearray(raw[o:o + stride])
        o += stride
        if f == 1:
            for i in range(stride):
                cur[i] = (cur[i] + (cur[i - ch] if i >= ch else 0)) & 255
        elif f == 2:
            for i in range(stride):
                cur[i] = (cur[i] + prev[i]) & 255
        elif f == 3:
            for i in range(stride):
                a = cur[i - ch] if i >= ch else 0
                cur[i] = (cur[i] + ((a + prev[i]) >> 1)) & 255
        elif f == 4:
            for i in range(stride):
                a = cur[i - ch] if i >= ch else 0
                c = prev[i - ch] if i >= ch else 0
                cur[i] = (cur[i] + paeth(a, prev[i], c)) & 255
        elif f != 0:
            raise AssertionError('bad filter type %d in %s' % (f, path))
        out += cur
        prev = cur

    if ct == 6:
        rgba = bytes(out)
    elif ct == 2:
        rgba = bytearray(w * h * 4)
        for i in range(w * h):
            rgba[i * 4:i * 4 + 4] = bytes((out[i * 3], out[i * 3 + 1], out[i * 3 + 2], 255))
        rgba = bytes(rgba)
    elif ct == 0:
        rgba = bytes().join(b'\x00\x00\x00\xff' for _ in range(0))  # placeholder, unused
        b = bytearray(w * h * 4)
        for i in range(w * h):
            g = out[i]
            b[i * 4:i * 4 + 4] = bytes((g, g, g, 255))
        rgba = bytes(b)
    elif ct == 4:
        b = bytearray(w * h * 4)
        for i in range(w * h):
            g, a = out[i * 2], out[i * 2 + 1]
            b[i * 4:i * 4 + 4] = bytes((g, g, g, a))
        rgba = bytes(b)
    else:  # ct == 3, indexed
        b = bytearray(w * h * 4)
        for i in range(w * h):
            j = out[i] * 3
            b[i * 4:i * 4 + 4] = bytes((plte[j], plte[j + 1], plte[j + 2], 255))
        if trns is not None:
            for i in range(w * h):
                idx = out[i]
                if idx < len(trns):
                    b[i * 4 + 3] = trns[idx]
        rgba = bytes(b)
    return w, h, rgba, {'bitdepth': bd, 'colortype': ct, 'interlace': inter,
                        'has_tRNS': trns is not None,
                        'tRNS_on_RGB': (trns is not None and ct == 2),
                        'filters_used': None}


def pixels_rgba(rgba_bytes, w, h):
    """迭代 (x, y, r, g, b, a)。"""
    for y in range(h):
        base = y * w * 4
        for x in range(w):
            i = base + x * 4
            yield x, y, rgba_bytes[i], rgba_bytes[i + 1], rgba_bytes[i + 2], rgba_bytes[i + 3]


# ----------------------------------------------------------------- 编码
def write_png(path, w, h, rgba):
    """filter 0 + zlib level 9，单遍，确定性。"""
    assert len(rgba) == w * h * 4
    raw = bytearray()
    for y in range(h):
        raw.append(0)
        raw += rgba[y * w * 4:(y + 1) * w * 4]
    comp = zlib.compress(bytes(raw), 9)

    def chunk(typ, data):
        c = typ + data
        return struct.pack('>I', len(data)) + c + struct.pack('>I', zlib.crc32(c) & 0xffffffff)

    blob = (b'\x89PNG\r\n\x1a\n'
            + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', comp)
            + chunk(b'IEND', b''))
    open(path, 'wb').write(blob)
    return len(blob)


# ----------------------------------------------------------------- 量化
def median_cut(colors, K):
    """
    colors: dict {(r,g,b): count}
    返回长度 <=K 的调色板 [(r,g,b)]，按第一个通道排序，确定性。
    """
    if K < 1:
        raise ValueError('K must be >=1')
    keys = sorted(colors)
    if len(keys) <= K:
        return list(keys)
    weights = {k: colors[k] for k in keys}

    def volume(box):
        v = []
        for c in range(3):
            lo = min(k[c] for k in box)
            hi = max(k[c] for k in box)
            v.append(hi - lo)
        return max(v), v.index(max(v))

    boxes = [keys]
    while len(boxes) < K:
        cand = []
        for i, bx in enumerate(boxes):
            if len(bx) < 2:
                continue
            vr, ax = volume(bx)
            tot = sum(weights[k] for k in bx)
            cand.append((-vr, -tot, bx[0], i, ax))
        if not cand:
            break
        cand.sort()
        _, _, _, bi, ax = cand[0]
        bx = boxes[bi]
        bx = sorted(bx, key=lambda k: (k[ax], k))
        half = len(bx) // 2
        boxes[bi] = bx[:half]
        boxes.append(bx[half:])
    pal = []
    for bx in boxes:
        r = g = b = n = 0
        for k in bx:
            c = weights[k]
            r += k[0] * c
            g += k[1] * c
            b += k[2] * c
            n += c
        pal.append((round(r / n), round(g / n), round(b / n)))
    return sorted(set(pal))


def nearest_map(colors, pal):
    """colors 去重后每个色 → 板内最近色。返回 dict 与逐色距离 Counter。"""
    out = {}
    for k in sorted(colors):
        best = None
        bd = None
        for p in pal:                     # 平局取板内靠前者（板已排序 ⇒ 确定）
            d = (k[0] - p[0]) ** 2 + (k[1] - p[1]) ** 2 + (k[2] - p[2]) ** 2
            if bd is None or d < bd:
                bd = d
                best = p
        out[k] = best
    return out


def jaccard(a, b):
    sa, sb = set(a), set(b)
    if not sa and not sb:
        return None
    return len(sa & sb) / len(sa | sb)
