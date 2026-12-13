# -*- coding: utf-8 -*-
"""裁-ZA3 复核：判别「I 的端点歧义」还是「含不含缘跳」。
主理人自算・⛔ 引帧表工坊的 steps 数。两件事：
  (1) 对盘上现存的 tile png 实算 steps，并列出三种候选读法各得什么值；
  (2) 造一枚**合成判据测试向量**（interior 不平），证明哪种读法能判别。
合成向量只测尺子，⛔ 当试片实测数据用。
"""
import glob
import io
import json
import os
import sys

BASE = '_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json'
PNGDIR = '_tools/spr47_art/trials_s47_v2/png/'
LUM_W = (0.2126, 0.7152, 0.0722)


def decode(path):
    """纯标准库 PNG 解码（chunk walk i += 12 + ln・逆滤波 0-4）。"""
    b = io.open(path, 'rb').read()
    assert b[:8] == b'\x89PNG\r\n\x1a\n', 'not png'
    i = 8
    w = h = bd = ct = None
    idat = []
    while i < len(b):
        ln = int.from_bytes(b[i:i + 4], 'big')
        typ = b[i + 4:i + 8]
        dat = b[i + 8:i + 8 + ln]
        if typ == b'IHDR':
            w, h, bd, ct = int.from_bytes(dat[0:4], 'big'), int.from_bytes(dat[4:8], 'big'), dat[8], dat[9]
        elif typ == b'IDAT':
            idat.append(dat)
        elif typ == b'IEND':
            break
        i += 12 + ln
    assert bd == 8 and ct in (2, 6), (bd, ct)
    import zlib
    raw = zlib.decompress(b''.join(idat))
    ch = 3 if ct == 2 else 4
    stride = w * ch
    out = []
    prev = bytearray(stride)
    p = 0
    for y in range(h):
        ft = raw[p]
        p += 1
        line = bytearray(raw[p:p + stride])
        p += stride
        for x in range(stride):
            a = line[x - ch] if x >= ch else 0
            bb = prev[x]
            c = prev[x - ch] if x >= ch else 0
            if ft == 1:
                line[x] = (line[x] + a) & 0xFF
            elif ft == 2:
                line[x] = (line[x] + bb) & 0xFF
            elif ft == 3:
                line[x] = (line[x] + ((a + bb) >> 1)) & 0xFF
            elif ft == 4:
                pa, pb, pc = abs(bb - c), abs(a - c), abs(a + bb - 2 * c)
                pr = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
                line[x] = (line[x] + pr) & 0xFF
        out.append(bytes(line))
        prev = line
    return w, h, ch, out


def col_lums(path):
    w, h, ch, rows = decode(path)
    lums = []
    for x in range(w):
        s = 0.0
        for y in range(h):
            r = rows[y][x * ch]
            g = rows[y][x * ch + 1]
            bl = rows[y][x * ch + 2]
            s += LUM_W[0] * r + LUM_W[1] * g + LUM_W[2] * bl
        lums.append(s / h)
    return w, lums


def steps_of(lums):
    return [abs(lums[i + 1] - lums[i]) for i in range(len(lums) - 1)]


def report(tag, st):
    W2 = len(st) - 1          # 右缘跳所在下标
    E = max(st[0], st[W2])
    r_col1 = max(st[1:W2])          # [1, W-2] 读成"列 1..W-2 之间的跳"→ 排除两端缘跳
    r_col2 = max(st[2:W2])          # [2, W-2] 同上、再排除一个内列
    r_withR = max(st[1:W2 + 1])     # 把右缘跳算进 I
    r_withL = max(st[0:W2])         # 把左缘跳算进 I
    print('%-26s E=%.1f  I([1,W-2])=%.1f  I([2,W-2])=%.1f  I含右缘=%.1f  I含左缘=%.1f' %
          (tag, E, r_col1, r_col2, r_withR, r_withL))
    s = ['%.1f' % v for v in st]
    shown = s if len(s) <= 15 else s[:15] + ['…(%d 枚)' % len(s)]
    print('%-26s steps=%s' % ('', shown))
    return dict(E=E, r_col1=r_col1, r_col2=r_col2, r_withR=r_withR, r_withL=r_withL)


print('=== 一、盘上现存地砖 png 实算（**texel** 分辨率・⛔ 逐像素） ===')
print('（8× 放大图逐像素量是空读数：steps[0] 落在第一个 texel 内部而非 texel 边界 ⇒ E 恒 0。）')


def block_means(lums, n):
    """把 W*n 像素的列均亮度压回 W 个 texel 的块均值。"""
    W = len(lums) // n
    return [sum(lums[i * n:(i + 1) * n]) / n for i in range(W)]


for p in sorted(glob.glob(os.path.join(PNGDIR, 'tile_v2_*_x8.png'))):
    w, lums = col_lums(p)
    n = w // 16
    tl = block_means(lums, n)
    assert len(tl) == 16, len(tl)
    report(os.path.basename(p) + ' [n=%d]' % n, steps_of(tl))

print()
print('=== 一b、对照：同一批图**逐像素**量（证明那是空读数） ===')
for p in sorted(glob.glob(os.path.join(PNGDIR, 'tile_v2_*_x8.png'))):
    w, lums = col_lums(p)
    st = steps_of(lums)
    print('%-26s 逐像素 E=%.1f（steps[0]=%.1f・steps[-1]=%.1f）⇒ 恒 0＝空读数' %
          (os.path.basename(p), max(st[0], st[-1]), st[0], st[-1]))

print()
print('=== 二、合成判据测试向量（⛔ 当试片数据・只测尺） ===')
# W=16 ⇒ 15 枚 steps。左缘 steps[0]=136.7・右缘 steps[14]=66.4・
# 内列 steps[1..13] 里只有一枚不平：steps[12]=50.0，其余 0。
st = [136.7] + [0.0] * 11 + [50.0, 0.0] + [66.4]
assert len(st) == 15, len(st)
r = report('SYNTH_interior_nonflat', st)
print()
print('判别力：I([1,W-2])=%.1f・I([2,W-2])=%.1f・I含右缘=%.1f・I含左缘=%.1f' %
      (r['r_col1'], r['r_col2'], r['r_withR'], r['r_withL']))
print('内列真值＝50.0 ⇒ 端点取 1 还是 2 **不**改变结果；含不含缘跳**才**改变结果。')

