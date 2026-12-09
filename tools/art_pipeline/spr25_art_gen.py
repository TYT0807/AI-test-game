#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR25 批一 · 原创图集程序化生成（纯标准库：struct + zlib，无 Pillow / 无 AI 文生图）

覆盖式生成 3 张像素图集，同名同路径同尺寸同格式，换图不改代码：
  W.png       160x288   5x9 格 32px
  源石虫.png   96x192    3x6 格 32px
  浮游炮.png  384x32    8x48 格（代码只读 x<64）

视觉口径（SPR25_美术合规与原创规格.md §2.2 / §3）：
  废弃矿窟 · 克制不煽情 · 只取「见 / 记 / 留痕 / 代价」母题做造型锚点；
  矿灯记录员 / 矿屑聚集体 / 悬吊测风片；
  不含任何文字字母 logo、不含角尾结晶、不含浅色长发+红黑主色、不含徽章制服。
  索引色感 10 色（含透明），纯透明底，硬边像素，无抗锯齿、无半透明、无羽化。

用法：
  python _tools/spr25_art_gen.py --out resources/texture          # 正式覆盖
  python _tools/spr25_art_gen.py --out /tmp/spr25art/prev --preview  # 预览（4x 放大到 --prevdir）
脚本自带 verify()：IHDR 逐字段核对 + 逐格 alpha 抽样 + 无半透明检查。
"""
import argparse
import os
import random
import struct
import zlib

PNG_SIG = b'\x89PNG\r\n\x1a\n'

# ---- 调色板：10 色（含透明），全部低饱和矿色；唯一暖色给矿灯 ----
CLR = (0, 0, 0, 0)            # 全透明
INK = (26, 26, 31, 255)       # 近黑轮廓（非纯黑）
GREY = (43, 43, 51, 255)      # 矿灰 #2B2B33
BROWN = (74, 64, 56, 255)     # 岩褐 #4A4038
STONE = (110, 105, 96, 255)   # 中间调
BONE = (220, 213, 196, 255)   # 骨白 #DCD5C4
RUST = (194, 114, 58, 255)    # 灯锈橙 #C2723A
RUST_DIM = (146, 100, 64, 255)  # 锈褐（低饱和，主体用，避免 tint 后糊成一片）
LIT = (232, 178, 96, 255)     # 灯芯（唯一高亮）
CYAN = (95, 140, 134, 255)    # 巷道青 #5F8C86
COPPER = (150, 116, 76, 255)  # 空白编号铜牌


class Sheet:
    def __init__(self, w, h):
        self.w, self.h = w, h
        self.buf = bytearray(w * h * 4)  # 全 0 = 全透明

    def put(self, x, y, c):
        if 0 <= x < self.w and 0 <= y < self.h and c[3] != 0:
            i = (y * self.w + x) * 4
            self.buf[i:i + 4] = bytes(c)

    def erase(self, x, y):
        """「越被记住越缺损」：主动抹掉边角像素，形成断裂轮廓。"""
        if 0 <= x < self.w and 0 <= y < self.h:
            i = (y * self.w + x) * 4
            self.buf[i:i + 4] = b'\x00\x00\x00\x00'

    def box(self, x, y, w, h, c):
        for yy in range(y, y + h):
            for xx in range(x, x + w):
                self.put(xx, yy, c)

    def hline(self, x, y, n, c):
        for xx in range(x, x + n):
            self.put(xx, y, c)

    def vline(self, x, y, n, c):
        for yy in range(y, y + n):
            self.put(x, yy, c)


# ---------------------------------------------------------------- W.png
def _lamp(P, B, x, y):
    """胸前方形矿灯：锈铁壳 + 一点灯芯光，全图唯一暖色。"""
    B(x, y, 5, 5, RUST)
    B(x + 1, y + 1, 3, 3, LIT)
    P(x + 2, y + 2, BONE)


def _recorder_body(P, B, E, direction, phase, pose):
    bob = 1 if (pose == 'walk' and phase in (1, 3)) else 0
    # 腿 / 靴（走帧交替抬脚）
    lshift = -1 if (pose == 'walk' and phase == 1) else 0
    rshift = -1 if (pose == 'walk' and phase == 3) else 0
    B(11, 24 + bob, 4, 5, BROWN)
    B(17, 24 + bob, 4, 5, BROWN)
    B(10 + lshift, 28, 6, 3, INK)
    B(16 + rshift, 28, 6, 3, INK)
    # 工装躯干
    B(9, 15 + bob, 14, 10, GREY)
    B(9, 15 + bob, 2, 10, BROWN)
    B(21, 15 + bob, 2, 10, BROWN)
    B(7, 16 + bob, 2, 7, BROWN)      # 左臂
    B(23, 16 + bob, 2, 7, BROWN)     # 右臂
    # 腰间空白编号铜牌（无数字、无字母）
    B(13, 24 + bob, 6, 2, COPPER)
    # 无字护目帽
    B(11, 6 + bob, 10, 5, GREY)
    B(12, 6 + bob, 8, 1, STONE)
    B(9, 10 + bob, 14, 2, INK)       # 帽檐
    if direction == 'up':
        # 背面：不见五官，只有帽与后颈
        B(12, 11 + bob, 8, 4, GREY)
        B(13, 12 + bob, 6, 1, STONE)
    elif direction == 'side':
        B(17, 11 + bob, 6, 4, STONE)
        P(20, 12 + bob, INK)         # 单眼
        B(23, 11 + bob, 2, 1, INK)  # 前伸帽檐
    else:
        B(12, 11 + bob, 8, 4, STONE)
        P(13, 12 + bob, INK)
        P(18, 12 + bob, INK)
    # 矿灯：攻击帧「举灯照」——灯上移到抬起的右手，不画枪、不画枪口闪光
    if pose == 'attack':
        B(23, 11 + bob, 2, 7, BROWN)
        _lamp(P, B, 24, 8 + bob)
        B(14, 17 + bob, 5, 5, GREY)  # 胸口留下空灯座
    else:
        swing = 1 if phase == 1 else (-1 if phase == 3 else 0)
        _lamp(P, B, 14 + swing, 17 + bob)
    # 断裂边角：暗部吃掉一角，不做完整闭合描边
    E(9, 15 + bob)
    E(22, 24 + bob)
    E(9, 10 + bob)


def _recorder_die(P, B, E, phase):
    """倒地 4 帧：越被记住越缺损，最终只剩碎石与一枚铜牌残片。"""
    if phase == 0:
        _recorder_body(P, B, E, 'down', 0, 'idle')
        for p in [(11, 6), (20, 6), (9, 20), (22, 20), (16, 28)]:
            E(*p)
    elif phase == 1:
        B(9, 20, 14, 6, GREY)
        B(9, 20, 2, 6, BROWN)
        B(11, 15, 10, 5, GREY)
        B(9, 18, 14, 2, INK)
        B(13, 24, 6, 2, COPPER)
        B(10, 26, 5, 3, INK)
        B(18, 26, 5, 3, INK)
        for p in [(9, 20), (22, 25), (11, 15)]:
            E(*p)
    elif phase == 2:
        B(8, 24, 16, 4, GREY)
        B(10, 22, 12, 2, STONE)
        B(12, 26, 8, 2, BROWN)
        B(14, 26, 4, 1, COPPER)
        for p in [(8, 24), (23, 27), (15, 22)]:
            E(*p)
    else:
        chips = [(9, 26), (13, 24), (18, 25), (22, 27), (11, 29), (20, 29)]
        for (x, y) in chips:
            B(x, y, 2, 2, STONE)
            P(x, y, BONE)
        B(14, 27, 4, 1, COPPER)


def build_w():
    sh = Sheet(160, 288)
    # 仅 col0-3 的 行 0/1/2/3/6/8 有帧；行 4/5/7 与第 4 列保持全透明
    plan = {
        0: ('down', 'walk'),
        1: ('down', 'attack'),
        2: ('down', 'idle'),
        3: ('up', 'walk'),
        6: ('side', 'walk'),
        8: ('down', 'die'),
    }
    for row, (direction, pose) in plan.items():
        ncols = 2 if row == 2 else 4
        for col in range(ncols):
            ox, oy = col * 32, row * 32
            P = lambda x, y, c, o=ox, q=oy: sh.put(o + x, q + y, c)
            B = lambda x, y, w, h, c, o=ox, q=oy: sh.box(o + x, q + y, w, h, c)
            E = lambda x, y, o=ox, q=oy: sh.erase(o + x, q + y)
            if pose == 'die':
                _recorder_die(P, B, E, col)
            else:
                _recorder_body(P, B, E, direction, col, pose)
    return sh


# ------------------------------------------------------------ 源石虫.png
def _blob(B, P, E, cx, cy, rx, ry, base, dark, light, rnd, pitted=False, tilt=0):
    """角状矿屑团：逐行变宽形成折线轮廓，左/下压暗、顶边留亮棱。"""
    for dy in range(-ry, ry + 1):
        jitter = rnd.randint(-1, 1)
        half = max(2, int(rx * (1.0 - abs(dy) / (ry + 1.5))) + jitter)
        x0 = cx - half + (tilt if dy < 0 else 0)
        y = cy + dy
        for xx in range(x0, x0 + half * 2):
            c = base
            if dy <= -ry + 1:
                c = light
            elif dy >= ry - 1 or xx == x0:
                c = dark
            B(xx, y, 1, 1, c)
        if pitted and dy % 3 == 0:
            E(cx + rnd.randint(-2, 2), y)  # 酸蚀孔洞


def _debris_cell(sh, ox, oy, variant, frame):
    """矿屑聚集体：碎石 / 断镐头 / 塌方木屑被看不见的东西推着走。
    无昆虫足、无甲壳、无复眼；5 行靠轮廓与低饱和色相区分。"""
    rnd = random.Random(7100 + variant * 100 + frame)
    P = lambda x, y, c: sh.put(ox + x, oy + y, c)
    B = lambda x, y, w, h, c: sh.box(ox + x, oy + y, w, h, c)
    E = lambda x, y: sh.erase(ox + x, oy + y)

    palette = [
        (GREY, INK, BONE),       # 0 碎屑 · 灰
        (BROWN, INK, STONE),     # 1 整块 · 褐
        (CYAN, GREY, BONE),      # 2 酸蚀 · 青
        (STONE, INK, BONE),      # 3 巨岩 · 灰黑
        (RUST_DIM, INK, STONE),  # 4 将散 · 锈褐（低饱和，tint 后仍可辨）
    ]
    base, dark, light = palette[variant]
    shape = [  # (cx, cy, rx, ry, 碎块数, 孔洞, 倾斜)
        (16, 18, 7, 5, 6, False, 0),   # 0 低矮散碎
        (16, 17, 9, 8, 2, False, 0),   # 1 一整块
        (16, 17, 8, 7, 4, True, 0),    # 2 酸蚀孔洞
        (16, 16, 9, 10, 3, False, 1),  # 3 高大锯齿
        (16, 17, 8, 7, 7, False, 0),   # 4 将散（缝隙最多）
    ]
    cx, cy, rx, ry, nchip, pitted, tilt = shape[variant]
    push = [0, 1, 2][frame]          # 被推着走：三帧逐帧前移
    _blob(B, P, E, cx + push, cy, rx, ry, base, dark, light, rnd, pitted, tilt)
    # 前缘（右侧）更尖、更碎，暗示朝向；附带几粒脱离主体的碎屑
    for i in range(nchip):
        sx = 20 + rnd.randint(0, 8) + (i % 2)
        sy = 8 + rnd.randint(0, 18)
        w = rnd.choice([1, 2, 2, 3])
        B(sx, sy, w, 1, light if i % 3 == 0 else base)
        if i % 3 == 1:
            P(sx, sy + 1, dark)
    # 断镐头 / 木屑：一条短斜硬边，无任何武器化造型
    B(9, 10, 3, 1, COPPER if variant in (1, 4) else STONE)
    P(8, 11, dark)
    # 缺损：暗部吃掉一角
    E(10 + push, cy + ry)
    E(cx + rx + push, cy - 1)


def _gib_cell(sh, ox, oy, frame):
    """行 5 共用死亡 3 帧：散落成普通碎石，逐帧稀疏。"""
    rnd = random.Random(9900 + frame)
    B = lambda x, y, w, h, c: sh.box(ox + x, oy + y, w, h, c)
    P = lambda x, y, c: sh.put(ox + x, oy + y, c)
    count = [12, 7, 4][frame]
    spread = [5, 10, 14][frame]
    for i in range(count):
        x = 16 + rnd.randint(-spread, spread)
        y = 16 + rnd.randint(-spread, spread)
        c = [STONE, GREY, BROWN, BONE][i % 4]
        B(x, y, 2, 2, c)
        P(x, y, BONE if i % 2 == 0 else INK)
    if frame == 0:
        B(14, 16, 4, 1, COPPER)   # 只剩一枚铜牌残片


def build_slug():
    sh = Sheet(96, 192)
    for row in range(5):
        for col in range(3):
            _debris_cell(sh, col * 32, row * 32, row, col)
    for col in range(3):
        _gib_cell(sh, col * 32, 5 * 32, col)
    return sh


# ------------------------------------------------------------ 浮游炮.png
def _hanging_plate(sh, x, y, variant):
    """悬吊的矿灯残件 / 测风片：锈铁竖片 + 一点灯芯光，非无人机、非炮管。"""
    P = lambda a, b, c: sh.put(x + a, y + b, c)
    B = lambda a, b, w, h, c: sh.box(x + a, y + b, w, h, c)
    E = lambda a, b: sh.erase(x + a, y + b)
    # 悬吊细绳 + 挂钩
    B(5, 0, 2, 5, INK)
    P(4, 5, GREY); P(7, 5, GREY)
    # 竖片：逐行微变宽，形成折边；左缘压暗、右缘提亮
    for dy in range(6, 26):
        half = 4 + (1 if 9 <= dy <= 19 else 0)
        lean = 1 if (variant == 1 and dy >= 15) else (0 if variant == 0 else -1 if dy < 12 else 0)
        for dx in range(-half, half + 1):
            c = BROWN
            if dx == -half:
                c = INK
            elif dx == half:
                c = STONE
            B(5 + dx + lean, dy, 1, 1, c)
    # 灯芯：唯一暖色，只给一小块
    ly = 13 if variant == 0 else 15
    B(3, ly, 4, 4, RUST)
    B(4, ly + 1, 2, 2, LIT)
    # 断裂缺口（留痕 / 代价）
    E(9, 9 if variant == 0 else 11)
    E(1, 20)
    E(8, 24)
    # 下缘磨损的几粒碎铁
    P(3, 27, STONE); P(6, 28, INK); P(8, 26, BROWN)


def _ore_grain(sh, x, y):
    """掉落的一粒矿砂（子弹帧）：小角状碎屑 + 短拖痕，无发光、无弹道特效。"""
    B = lambda a, b, w, h, c: sh.box(x + a, y + b, w, h, c)
    P = lambda a, b, c: sh.put(x + a, y + b, c)
    # 拖痕（掉落方向）
    P(5, 3, GREY); P(5, 4, GREY); P(6, 5, GREY)
    # 角状矿砂主体：5x4，左/下压暗，顶部留亮棱
    B(4, 7, 5, 4, STONE)
    B(4, 7, 4, 1, BONE)
    B(4, 10, 5, 1, INK)
    P(4, 7, INK)
    # 两粒更细的伴随碎屑
    B(9, 6, 2, 2, GREY)
    P(3, 12, STONE)


def build_turret():
    sh = Sheet(384, 32)
    # 代码只读 x∈[0,64)：A=(2,1,12,30) / SHOT=(34,2,12,18) / A2=(50,1,12,30)
    # x>=64 保持全透明（规格 §2.1 / §4 口径），宽度仍为 384，不得缩小。
    _hanging_plate(sh, 2, 1, 0)     # TURRET_FRAME_A  → 大残件
    _ore_grain(sh, 34, 2)           # TURRET_SHOT_RECT → 矿砂
    _hanging_plate(sh, 50, 1, 1)    # TURRET_FRAME_A2 → 小残件（微倾，hover 两帧有别）
    return sh


# ------------------------------------------------------------ PNG I/O
def chunk(typ, data):
    return (struct.pack('>I', len(data)) + typ + data
            + struct.pack('>I', zlib.crc32(typ + data) & 0xffffffff))


def write_png(path, w, h, buf):
    raw = bytearray()
    stride = w * 4
    for y in range(h):
        raw.append(0)  # filter type 0 (None)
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
        assert raw[y * (stride + 1)] == 0, 'unexpected PNG filter'
        s = y * (stride + 1) + 1
        buf[y * stride:(y + 1) * stride] = raw[s:s + stride]
    return (w, h, bd, ct, cm, fm, im), buf


def alpha_at(buf, w, x, y):
    return buf[(y * w + x) * 4 + 3]


def region_all_transparent(buf, w, x0, y0, x1, y1):
    for y in range(y0, y1):
        for x in range(x0, x1):
            if alpha_at(buf, w, x, y) != 0:
                return False, (x, y)
    return True, None


def region_has_content(buf, w, x0, y0, x1, y1):
    n = 0
    for y in range(y0, y1):
        for x in range(x0, x1):
            if alpha_at(buf, w, x, y) != 0:
                n += 1
    return n


def verify(outdir):
    print('=== IHDR 逐字段核对 (w,h,bit,ctype,comp,filter,interlace) ===')
    expected = {'W.png': (160, 288), '源石虫.png': (96, 192), '浮游炮.png': (384, 32)}
    decoded = {}
    for name, (ew, eh) in expected.items():
        hdr, buf = read_png_rgba(os.path.join(outdir, name))
        w, h, bd, ct, cm, fm, im = hdr
        ok = (w, h, bd, ct, cm, fm, im) == (ew, eh, 8, 6, 0, 0, 0)
        print('  %-14s %s  -> %s' % (name, hdr, 'OK' if ok else 'FAIL'))
        assert ok
        # 无半透明：alpha 只能是 0 或 255
        alphas = set(buf[3::4])
        assert alphas <= {0, 255}, 'alpha 出现半透明值 %s' % sorted(alphas)[:6]
        decoded[name] = (buf, w, h)
    print('  半透明检查：3 张全部 alpha∈{0,255}  OK')

    print('=== W.png 逐格透明 / 内容检查 ===')
    buf, w, h = decoded['W.png']
    for label, (x0, y0, x1, y1) in {
        '第4列 x128-159 全透明': (128, 0, 160, 288),
        '行4 y128-159 全透明': (0, 128, 160, 160),
        '行5 y160-191 全透明': (0, 160, 160, 192),
        '行7 y224-255 全透明': (0, 224, 160, 256),
        '行2 col2-3 全透明': (64, 64, 128, 96),
    }.items():
        ok, bad = region_all_transparent(buf, w, x0, y0, x1, y1)
        print('  %-26s %s%s' % (label, 'OK' if ok else 'FAIL', '' if ok else ' at %s' % (bad,)))
        assert ok
    for row in (0, 1, 2, 3, 6, 8):
        ncols = 2 if row == 2 else 4
        counts = []
        for col in range(ncols):
            n = region_has_content(buf, w, col * 32, row * 32, (col + 1) * 32, (row + 1) * 32)
            counts.append(n)
            # 行8 是「越被记住越缺损」的倒地帧，逐帧递减属设计意图，阈值相应放低
            floor = 20 if row == 8 else 60
            assert n >= floor, 'W 行%d 列%d 内容过少 (%d px < %d)' % (row, col, n, floor)
        print('  行%d (%d帧) opaque px = %s  OK' % (row, ncols, counts))
        if row == 8:
            assert counts == sorted(counts, reverse=True), '倒地帧未按「越被记住越缺损」递减'
            print('    倒地 4 帧 opaque px 严格递减 → 代价可视化  OK')
    print('  6 个使用行 × 各自帧数：全部达到下限  OK')

    print('=== 源石虫.png 3x6 逐格内容检查 ===')
    buf, w, h = decoded['源石虫.png']
    for row in range(6):
        counts = [region_has_content(buf, w, c * 32, row * 32, (c + 1) * 32, (row + 1) * 32)
                  for c in range(3)]
        # 行5 (GIB) 是「散落成普通碎石」共用死亡帧，逐帧稀疏属设计意图
        floor = 12 if row == 5 else 30
        assert all(n >= floor for n in counts), '源石虫 行%d 内容过少 %s' % (row, counts)
        print('  行%d (3帧) opaque px = %s  OK' % (row, counts))
        if row == 5:
            assert counts == sorted(counts, reverse=True), 'GIB 死亡帧未逐帧稀疏'
            print('    GIB 3 帧 opaque px 严格递减 → 散落成碎石  OK')

    print('=== 浮游炮.png rect 与透明区检查 ===')
    buf, w, h = decoded['浮游炮.png']
    ok, bad = region_all_transparent(buf, w, 64, 0, 384, 32)
    print('  x>=64 全透明: %s%s' % ('OK' if ok else 'FAIL', '' if ok else ' at %s' % (bad,)))
    assert ok
    for label, (x, y, rw, rh) in {
        'TURRET_FRAME_A  (2,1,12,30)': (2, 1, 12, 30),
        'TURRET_SHOT_RECT(34,2,12,18)': (34, 2, 12, 18),
        'TURRET_FRAME_A2 (50,1,12,30)': (50, 1, 12, 30),
    }.items():
        n = region_has_content(buf, w, x, y, x + rw, y + rh)
        print('  %-30s opaque px = %d  %s' % (label, n, 'OK' if n >= 20 else 'FAIL'))
        assert n >= 20
    print('=== verify 全通过 ===')


def preview(outdir, prevdir, scale=4):
    os.makedirs(prevdir, exist_ok=True)
    for name in ('W.png', '源石虫.png', '浮游炮.png'):
        _, buf = read_png_rgba(os.path.join(outdir, name))
        w, h = {'W.png': (160, 288), '源石虫.png': (96, 192), '浮游炮.png': (384, 32)}[name]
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
    ap.add_argument('--prevdir', default='/tmp/spr25art/prev')
    ap.add_argument('--no-verify', action='store_true')
    args = ap.parse_args()
    os.makedirs(args.out, exist_ok=True)
    sheets = [
        ('W.png', build_w(), 160, 288),
        ('源石虫.png', build_slug(), 96, 192),
        ('浮游炮.png', build_turret(), 384, 32),
    ]
    for name, sh, w, h in sheets:
        p = os.path.join(args.out, name)
        n = write_png(p, w, h, sh.buf)
        print('WROTE %-14s %dx%d  %d bytes  opaque=%d px'
              % (name, w, h, n, sum(1 for a in sh.buf[3::4] if a != 0)))
    if not args.no_verify:
        verify(args.out)
    if args.preview:
        print('=== 4x 最近邻预览 ===')
        preview(args.out, args.prevdir)


if __name__ == '__main__':
    main()
