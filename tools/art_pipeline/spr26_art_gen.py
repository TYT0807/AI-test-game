#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR26-ART-01 · 六道卷调性图集程序化生成（纯标准库 struct + zlib，无 Pillow / 无文生图）

在 S25「去第三方」的矿窟调基础上二次赋魂，同名同路径同尺寸同格式覆盖：
  W.png       160x288  5x9 格 32px （col0-3；行 0/1/2/3/6/8 用，行 4/5/7 + 第4列空）
  源石虫.png   96x192   3x6 格 32px （行0-4 三帧行走；行5 GIB 共享死亡）
  浮游炮.png  384x32    三 Rect2：A(2,1,12,30)=214 / SHOT(34,2,12,18)=28 / A2(50,1,12,30)=212

视觉口径（SPR26 规划草案 §二/§四 + team-lead 裁定）：
  拾痕者（执灯执笔留痕、身后残影）/ 残念·游魂聚合体（半透明幽影凝结核）/
  残响悬铃·引魂片（一点冷光、锈铁）。
  仅取《六道卷》自有 IP 的世界观骨架与母题（见痕/残响/游魂/往生脉），
  不取原文正文/段落/文风/句式，不落真实人名机构；无字无 logo；
  与《明日方舟》造型配色无相似性。10 色低饱和、最近邻硬边。
  FLOOR_THEMES.tint 会染色 —— 源石虫主体保持中性灰明度、不自带强色偏。

用法：
  python _tools/spr26_art_gen.py --out /tmp/spr26art/dry --preview --prevdir /tmp/spr26art/prev
  python _tools/spr26_art_gen.py --out resources/texture        # 正式覆盖
脚本自带 verify()：IHDR 逐字段 + alpha 档位 + 逐格透明/内容 + rect 精确计数 + 递减语义。
"""
import argparse
import os
import random
import struct
import zlib

PNG_SIG = b'\x89PNG\r\n\x1a\n'

# ---- 10 色低饱和（含透明）；2 档固定 alpha 只用于「半透明幽影」，仍为硬边无抗锯齿 ----
CLR = (0, 0, 0, 0)
INK = (24, 27, 34, 255)        # 冷近黑轮廓
ASH = (58, 63, 72, 255)        # 中性冷灰 · 残响
MIST = (116, 124, 132, 255)    # 中性浅灰 · 凝结核
BONE = (198, 197, 188, 255)    # 骨白 · 留痕
HALO = (96, 102, 112, 112)     # 半透明幽影（外层）
HALO2 = (74, 80, 88, 64)       # 更淡残响（最外层）
COOL = (150, 190, 196, 255)    # 一点冷光（悬铃灯芯）
RUST = (122, 96, 76, 255)      # 锈铁
RUST_D = (86, 72, 60, 255)     # 暗锈铁
PALETTE = (CLR, INK, ASH, MIST, BONE, HALO, HALO2, COOL, RUST, RUST_D)
ALPHA_ALLOWED = {0, 64, 112, 255}
RECT_TARGETS = {'A': (2, 1, 12, 30, 214),
                'SHOT': (34, 2, 12, 18, 28),
                'A2': (50, 1, 12, 30, 212)}


class Sheet:
    def __init__(self, w, h):
        self.w, self.h = w, h
        self.buf = bytearray(w * h * 4)

    def put(self, x, y, c):
        if 0 <= x < self.w and 0 <= y < self.h and c[3] != 0:
            i = (y * self.w + x) * 4
            self.buf[i:i + 4] = bytes(c)

    def erase(self, x, y):
        if 0 <= x < self.w and 0 <= y < self.h:
            i = (y * self.w + x) * 4
            self.buf[i:i + 4] = b'\x00\x00\x00\x00'

    def box(self, x, y, w, h, c):
        for yy in range(y, y + h):
            for xx in range(x, x + w):
                self.put(xx, yy, c)


# ------------------------------------------------------------------ W.png
def _echo(P, off, bob):
    """身后残影：先画的半透明简化轮廓，随后实体覆盖重叠部分。"""
    ey = 8 + bob
    P(off + 5, ey, HALO2)
    P(off + 6, ey, HALO)
    for dy in range(4):
        P(off + 4, ey + 1 + dy, HALO2)
        P(off + 5, ey + 1 + dy, HALO)
        P(off + 6, ey + 1 + dy, HALO if dy < 2 else HALO2)
    for i in range(3):
        P(off + 3 - i, ey + 6 + i, HALO2)
    P(off + 6, ey + 8, HALO2)


def _lantern(P, B, x, y):
    """拾痕者的冷光灯：锈铁壳 + 一点冷光，全图唯一冷色高亮。"""
    B(x, y, 5, 5, RUST)
    B(x + 1, y + 1, 3, 3, INK)
    B(x + 2, y + 2, 2, 2, COOL)
    P(x + 2, y + 2, BONE)


def _trace_body(P, B, E, direction, phase, pose):
    bob = 1 if (pose == 'walk' and phase in (1, 3)) else 0
    _echo(P, -4 if direction == 'side' else -3, bob)
    # 靴 / 腿
    B(11, 24 + bob, 4, 5, ASH)
    B(17, 24 + bob, 4, 5, ASH)
    B(10 + (-1 if pose == 'walk' and phase == 1 else 0), 28, 6, 3, INK)
    B(16 + (-1 if pose == 'walk' and phase == 3 else 0), 28, 6, 3, INK)
    # 折角记录袍
    B(9, 15 + bob, 14, 10, ASH)
    B(9, 15 + bob, 2, 10, RUST_D)
    B(21, 15 + bob, 2, 10, RUST_D)
    B(7, 16 + bob, 2, 7, INK)
    B(23, 16 + bob, 2, 7, INK)
    B(13, 19 + bob, 6, 1, BONE)       # 胸前留痕一道（无字）
    # 折纸状兜帽：硬边折面，无角无尾无长发
    B(10, 7 + bob, 12, 4, ASH)
    B(11, 6 + bob, 10, 1, MIST)
    P(13, 6 + bob, BONE)
    P(18, 6 + bob, BONE)
    B(9, 10 + bob, 14, 2, INK)
    if direction == 'up':
        B(13, 11 + bob, 6, 4, INK)
        B(16, 11 + bob, 1, 4, MIST)   # 背面中缝
    elif direction == 'side':
        B(17, 11 + bob, 6, 4, INK)
        P(20, 12 + bob, BONE)
    else:
        B(12, 11 + bob, 8, 4, INK)
        P(13, 12 + bob, BONE)
        P(18, 12 + bob, BONE)
    # 执灯 / 执笔：攻击帧举灯前照，不画枪、不画枪口闪光
    if pose == 'attack':
        B(23, 11 + bob, 2, 7, RUST_D)
        _lantern(P, B, 24, 8 + bob)
        B(14, 17 + bob, 5, 5, ASH)    # 胸前空灯座
        B(6, 14 + bob, 2, 8, BONE)
    else:
        swing = 1 if phase == 1 else (-1 if phase == 3 else 0)
        _lantern(P, B, 14 + swing, 17 + bob)
        B(7, 15 + bob, 1, 7, BONE)
        B(6, 14 + bob, 3, 1, INK)
    E(9, 15 + bob)
    E(22, 24 + bob)
    E(9, 10 + bob)


def _trace_die(P, B, E, phase):
    """倒地 4 帧：越被记住越缺损，逐帧严格减少，终归几粒残响。"""
    if phase == 0:
        _trace_body(P, B, E, 'down', 0, 'idle')
        for p in [(11, 6), (20, 6), (9, 20), (22, 20), (16, 28)]:
            E(*p)
    elif phase == 1:
        B(9, 20, 14, 6, ASH)
        B(9, 20, 2, 6, RUST_D)
        B(11, 15, 10, 5, ASH)
        B(9, 18, 14, 2, INK)
        B(13, 24, 6, 1, BONE)
        B(10, 26, 5, 3, INK)
        B(18, 26, 5, 3, INK)
        for p in [(9, 20), (22, 25), (11, 15)]:
            E(*p)
    elif phase == 2:
        B(8, 24, 16, 4, ASH)
        B(10, 22, 12, 2, MIST)
        B(12, 26, 8, 2, RUST_D)
        B(14, 26, 4, 1, BONE)
        for p in [(8, 24), (23, 27), (15, 22)]:
            E(*p)
    else:
        chips = [(9, 26), (13, 24), (18, 25), (22, 27), (11, 29), (20, 29)]
        for (x, y) in chips:
            B(x, y, 2, 1, MIST)
        B(14, 27, 4, 1, BONE)
        P(6, 22, HALO2)
        P(25, 23, HALO2)


def build_w():
    sh = Sheet(160, 288)
    plan = {0: ('down', 'walk'), 1: ('down', 'attack'), 2: ('down', 'idle'),
            3: ('up', 'walk'), 6: ('side', 'walk'), 8: ('down', 'die')}
    for row, (direction, pose) in plan.items():
        ncols = 2 if row == 2 else 4
        for col in range(ncols):
            ox, oy = col * 32, row * 32
            P = lambda x, y, c, o=ox, q=oy: sh.put(o + x, q + y, c)
            B = lambda x, y, w, h, c, o=ox, q=oy: sh.box(o + x, q + y, w, h, c)
            E = lambda x, y, o=ox, q=oy: sh.erase(o + x, q + y)
            if pose == 'die':
                _trace_die(P, B, E, col)
            else:
                _trace_body(P, B, E, direction, col, pose)
    return sh


# -------------------------------------------------------------- 源石虫.png
def _ghost_core(P, E, rnd, cx, cy, rx, ry):
    # 半透明残响外晕（先画）：只在核心轮廓之外
    for dy in range(-ry - 2, ry + 3):
        half = max(1, int((rx + 2) * (1 - abs(dy) / (ry + 3.5))))
        for dx in range(-half, half + 1):
            if abs(dx) > rx or abs(dy) > ry:
                P(cx + dx, cy + dy, HALO if (dx + dy) % 4 else HALO2)
    # 中性凝结核：低饱和明度，tint 染色后仍可辨，无强色偏
    for dy in range(-ry, ry + 1):
        half = max(1, int(rx * (1 - abs(dy) / (ry + 1.6))) + rnd.randint(-1, 0))
        for dx in range(-half, half + 1):
            P(cx + dx, cy + dy, ASH if dx < -half + 2 else MIST)
    P(cx, cy - 1, BONE)
    P(cx + 1, cy, BONE)
    E(cx - rx, cy + ry - 1)           # 越被记住越缺损


def _wisp_cell(sh, ox, oy, variant, frame):
    rnd = random.Random(26100 + variant * 100 + frame)
    P = lambda x, y, c: sh.put(ox + x, oy + y, c)
    E = lambda x, y: sh.erase(ox + x, oy + y)
    shape = [(16, 18, 7, 4), (16, 17, 5, 8), (16, 17, 8, 6),
             (16, 17, 10, 4), (16, 17, 7, 7)]
    cx, cy, rx, ry = shape[variant]
    cx += [0, 1, 2][frame]            # 三帧逐帧前移
    if variant == 2:                  # 双核：残念分裂
        _ghost_core(P, E, rnd, cx - 4, cy, 4, 5)
        _ghost_core(P, E, rnd, cx + 4, cy - 1, 4, 5)
    else:
        _ghost_core(P, E, rnd, cx, cy, rx, ry)
    for i in range(2 + frame):        # 左向拖尾 = 残响
        P(cx - rx - 2 - i, cy + rnd.randint(-2, 2), HALO2)
    P(cx + rx + 2, cy - 1, HALO)      # 一粒脱离的残念
    if variant == 4:                  # 将散：核心多处缺口
        for p in [(cx - 3, cy - 2), (cx + 2, cy + 2), (cx, cy + 4)]:
            E(*p)


def _gib_cell(sh, ox, oy, frame):
    rnd = random.Random(99260 + frame)
    B = lambda x, y, w, h, c: sh.box(ox + x, oy + y, w, h, c)
    count = [12, 7, 4][frame]
    spread = [5, 10, 15][frame]
    for i in range(count):
        x = 16 + rnd.randint(-spread, spread)
        y = 16 + rnd.randint(-spread, spread)
        B(x, y, 2, 2, [MIST, ASH, HALO, HALO2, BONE][i % 5])
    if frame == 0:
        B(14, 16, 4, 1, BONE)         # 最后一枚留痕


def build_slug():
    sh = Sheet(96, 192)
    for row in range(5):
        for col in range(3):
            _wisp_cell(sh, col * 32, row * 32, row, col)
    for col in range(3):
        _gib_cell(sh, col * 32, 5 * 32, col)
    return sh


# -------------------------------------------------------------- 浮游炮.png
def _chime(sh, x, y, variant):
    """残响悬铃：悬绳 + 锈铁竖片 + 一点冷光；非无人机、非炮管、非环形阵列。"""
    P = lambda a, b, c: sh.put(x + a, y + b, c)
    B = lambda a, b, w, h, c: sh.box(x + a, y + b, w, h, c)
    E = lambda a, b: sh.erase(x + a, y + b)
    B(5, 0, 2, 4, INK)
    P(4, 4, ASH)
    P(7, 4, ASH)
    for dy in range(5, 26):
        half = 4 + (1 if 8 <= dy <= 20 else 0)
        lean = 0 if variant == 0 else (1 if dy >= 14 else -1)
        for dx in range(-half, half + 1):
            c = RUST_D if dx == -half else (MIST if dx == half else RUST)
            B(5 + dx + lean, dy, 1, 1, c)
    ly = 12 if variant == 0 else 15
    B(3, ly, 4, 4, INK)
    B(4, ly + 1, 2, 2, COOL)
    P(4, ly + 1, BONE)
    E(9, 9 if variant == 0 else 11)
    E(1, 20)
    E(8, 24)
    P(3, 27, HALO2)
    P(6, 28, HALO)
    P(8, 26, HALO2)


def _soul_slip(sh, x, y):
    """引魂片：一枚细长残片下落 + 短拖痕，无发光弹道、无魔法色。"""
    P = lambda a, b, c: sh.put(x + a, y + b, c)
    B = lambda a, b, w, h, c: sh.box(x + a, y + b, w, h, c)
    P(5, 2, HALO2)
    P(5, 3, HALO)
    P(6, 4, HALO2)
    B(4, 6, 4, 7, RUST_D)
    B(4, 6, 1, 7, INK)
    B(5, 7, 2, 5, RUST)
    P(5, 8, COOL)
    P(6, 9, COOL)
    P(4, 13, ASH)
    P(7, 13, HALO2)
    P(3, 16, HALO2)


def _tune_rect(sh, rect, target):
    """残响尘密度校准：把 rect 内不透明像素数精确收敛到 S25 基线值。"""
    x0, y0, w, h = rect
    coord = [(x, y) for y in range(y0, y0 + h) for x in range(x0, x0 + w)]

    def cnt():
        return sum(1 for x, y in coord if sh.buf[(y * sh.w + x) * 4 + 3] != 0)

    n = cnt()
    if n > target:
        # 按「最不重要 → 较重要」顺序磨损：残响尘 → 亮棱 → 暗边 → 锈铁；
        # 冷光 COOL 永不擦，保证 rect 语义中心不丢。磨损本身即「越被记住越缺损」。
        for prio in (HALO2, HALO, BONE, MIST, RUST_D, RUST):
            for x, y in coord:
                if cnt() <= target:
                    return
                i = (y * sh.w + x) * 4
                if bytes(sh.buf[i:i + 4]) == bytes(prio):
                    sh.erase(x, y)
    if n < target:
        order = list(coord)
        random.Random(26015).shuffle(order)
        for x, y in order:
            if cnt() >= target:
                break
            i = (y * sh.w + x) * 4
            if sh.buf[i + 3] == 0:
                sh.put(x, y, HALO2 if cnt() % 3 else HALO)


def build_turret():
    sh = Sheet(384, 32)
    _chime(sh, 2, 1, 0)          # A
    _soul_slip(sh, 34, 2)        # SHOT
    _chime(sh, 50, 1, 1)         # A2
    for key in ('A', 'SHOT', 'A2'):
        x, y, w, h, target = RECT_TARGETS[key]
        _tune_rect(sh, (x, y, w, h), target)
    return sh


# ------------------------------------------------------------------ PNG I/O
def chunk(typ, data):
    return (struct.pack('>I', len(data)) + typ + data
            + struct.pack('>I', zlib.crc32(typ + data) & 0xffffffff))


def write_png(path, w, h, buf):
    raw = bytearray()
    stride = w * 4
    for y in range(h):
        raw.append(0)
        raw.extend(buf[y * stride:(y + 1) * stride])
    out = (PNG_SIG
           + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
           + chunk(b'IDAT', zlib.compress(bytes(raw), 9))
           + chunk(b'IEND', b''))
    with open(path, 'wb') as f:
        f.write(out)
    return len(out)


def read_png_rgba(path):
    d = open(path, 'rb').read()
    assert d[:8] == PNG_SIG, 'bad signature'
    pos, idat, hdr = 8, bytearray(), None
    while pos < len(d):
        ln = struct.unpack('>I', d[pos:pos + 4])[0]
        typ = d[pos + 4:pos + 8]
        data = d[pos + 8:pos + 8 + ln]
        pos += 12 + ln
        if typ == b'IHDR':
            hdr = struct.unpack('>IIBBBBB', data)
        elif typ == b'IDAT':
            idat += data
        elif typ == b'IEND':
            break
    w, h, bd, ct, cm, fm, im = hdr
    raw = zlib.decompress(bytes(idat))
    stride = w * 4
    buf = bytearray(w * h * 4)
    for y in range(h):
        assert raw[y * (stride + 1)] == 0
        s = y * (stride + 1) + 1
        buf[y * stride:(y + 1) * stride] = raw[s:s + stride]
    return hdr, buf


def region_all_transparent(buf, w, x0, y0, x1, y1):
    for y in range(y0, y1):
        for x in range(x0, x1):
            if buf[(y * w + x) * 4 + 3] != 0:
                return False, (x, y)
    return True, None


def region_has_content(buf, w, x0, y0, x1, y1):
    return sum(1 for y in range(y0, y1) for x in range(x0, x1)
               if buf[(y * w + x) * 4 + 3] != 0)


def verify(outdir):
    print('=== 门控1 IHDR 逐字段 (w,h,bit,ctype,comp,filter,interlace) ===')
    expected = {'W.png': (160, 288), '源石虫.png': (96, 192), '浮游炮.png': (384, 32)}
    decoded = {}
    for name, (ew, eh) in expected.items():
        hdr, buf = read_png_rgba(os.path.join(outdir, name))
        ok = hdr == (ew, eh, 8, 6, 0, 0, 0)
        print('  %-14s %s -> %s' % (name, hdr, 'OK' if ok else 'FAIL'))
        assert ok
        alphas = set(buf[3::4])
        assert alphas <= ALPHA_ALLOWED, 'alpha 越界 %s' % sorted(alphas)
        px = {tuple(buf[i:i + 4]) for i in range(0, len(buf), 4) if buf[i + 3]}
        assert px <= set(PALETTE), '调色板越界 %s' % (px - set(PALETTE))
        print('    alpha 档位 %s / 用色 %d 色 <=10  OK' % (sorted(alphas), len(px)))
        decoded[name] = (buf, hdr[0])

    print('=== W.png 逐格透明 / 内容 / 递减 ===')
    buf, w = decoded['W.png']
    for label, (x0, y0, x1, y1) in {
        '第4列 x128-159': (128, 0, 160, 288), '行4': (0, 128, 160, 160),
        '行5': (0, 160, 160, 192), '行7': (0, 224, 160, 256),
        '行2 col2-3': (64, 64, 128, 96),
    }.items():
        ok, bad = region_all_transparent(buf, w, x0, y0, x1, y1)
        print('  %-18s 全透明 %s' % (label, 'OK' if ok else 'FAIL at %s' % (bad,)))
        assert ok
    for row in (0, 1, 2, 3, 6, 8):
        ncols = 2 if row == 2 else 4
        counts = [region_has_content(buf, w, c * 32, row * 32, (c + 1) * 32, (row + 1) * 32)
                  for c in range(ncols)]
        floor = 12 if row == 8 else 60
        assert all(n >= floor for n in counts), '行%d %s' % (row, counts)
        print('  行%d (%d帧) %s OK' % (row, ncols, counts))
        if row == 8:
            assert counts == sorted(counts, reverse=True), '倒地帧未严格递减'
            print('    倒地 4 帧严格递减 → 越被记住越缺损  OK')

    print('=== 源石虫.png 3x6 / GIB 递减 ===')
    buf, w = decoded['源石虫.png']
    for row in range(6):
        counts = [region_has_content(buf, w, c * 32, row * 32, (c + 1) * 32, (row + 1) * 32)
                  for c in range(3)]
        floor = 12 if row == 5 else 30
        assert all(n >= floor for n in counts), '行%d %s' % (row, counts)
        print('  行%d (3帧) %s OK' % (row, counts))
        if row == 5:
            assert counts == sorted(counts, reverse=True), 'GIB 未严格递减'
            print('    GIB 3 帧严格递减 → 散作残响  OK')

    print('=== 浮游炮.png rect 精确计数 / x>=64 全透明 ===')
    buf, w = decoded['浮游炮.png']
    ok, bad = region_all_transparent(buf, w, 64, 0, 384, 32)
    print('  x>=64 全透明 %s' % ('OK' if ok else 'FAIL at %s' % (bad,)))
    assert ok
    for key in ('A', 'SHOT', 'A2'):
        x, y, rw, rh, target = RECT_TARGETS[key]
        n = region_has_content(buf, w, x, y, x + rw, y + rh)
        print('  %-5s (%d,%d,%d,%d) = %d / %d  %s'
              % (key, x, y, rw, rh, n, target, 'OK' if n == target else 'FAIL'))
        assert n == target
    print('=== verify 全通过 ===')


def preview(outdir, prevdir, scale=4):
    os.makedirs(prevdir, exist_ok=True)
    for name, (w, h) in {'W.png': (160, 288), '源石虫.png': (96, 192),
                         '浮游炮.png': (384, 32)}.items():
        _, buf = read_png_rgba(os.path.join(outdir, name))
        pw, ph = w * scale, h * scale
        out = bytearray(pw * ph * 4)
        for y in range(h):
            for x in range(w):
                px = buf[(y * w + x) * 4:(y * w + x) * 4 + 4]
                for dy in range(scale):
                    row = ((y * scale + dy) * pw + x * scale) * 4
                    for dx in range(scale):
                        out[row + dx * 4:row + dx * 4 + 4] = px
        p = os.path.join(prevdir, 'prev_' + name)
        write_png(p, pw, ph, out)
        print('  preview ->', p)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default='resources/texture')
    ap.add_argument('--preview', action='store_true')
    ap.add_argument('--prevdir', default='/tmp/spr26art/prev')
    ap.add_argument('--no-verify', action='store_true')
    args = ap.parse_args()
    os.makedirs(args.out, exist_ok=True)
    sheets = [('W.png', build_w(), 160, 288),
              ('源石虫.png', build_slug(), 96, 192),
              ('浮游炮.png', build_turret(), 384, 32)]
    for name, sh, w, h in sheets:
        n = write_png(os.path.join(args.out, name), w, h, sh.buf)
        print('WROTE %-14s %dx%d %d bytes opaque=%d'
              % (name, w, h, n, sum(1 for a in sh.buf[3::4] if a)))
    if not args.no_verify:
        verify(args.out)
    if args.preview:
        preview(args.out, args.prevdir)


if __name__ == '__main__':
    main()
