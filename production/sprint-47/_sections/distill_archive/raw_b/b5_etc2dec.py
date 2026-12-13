# -*- coding: utf-8 -*-
"""S47・票B B1：纯标准库 ETC2_RGBA8（Unity format 48＝GL_COMPRESSED_RGBA8_ETC2_EAC）解码器。
结构：16B/块＝RGB 8B（ETC2：individual/diff/T/H/planar/flip）＋ alpha 8B（EAC）。
格式参考＝Ericsson/ETCPACK etcdec.cxx 公开 RE 资料（只读文本参考；本文件为自写实现，
不导入不执行任何参考代码）。位序：64 位大端、MSB first（bit63＝首字节最高位）。
像素序：p = y*4+x（行主序）；块序：tile 行主序（GL 约定）。
EAC alpha 像素序＝列主序（x 外 y 内），3 bit/像素自 data[2..7] MSB first 读取。
"""

COMPRESS_PARAMS = [
    (-8, -2, 2, 8), (-8, -2, 2, 8), (-17, -5, 5, 17), (-17, -5, 5, 17),
    (-29, -9, 9, 29), (-29, -9, 9, 29), (-42, -13, 13, 42), (-42, -13, 13, 42),
    (-60, -18, 18, 60), (-60, -18, 18, 60), (-80, -24, 24, 80), (-80, -24, 24, 80),
    (-106, -33, 33, 106), (-106, -33, 33, 106), (-183, -47, 47, 183), (-183, -47, 47, 183)]
UNSCRAMBLE = (2, 3, 1, 0)
TABLE_59T = (3, 6, 11, 16, 23, 32, 41, 64)
TABLE_58H = (3, 6, 11, 16, 23, 32, 41, 64)
ALPHA_BASE = [
    (-15, -9, -6, -3), (-13, -10, -7, -3), (-13, -8, -5,  -2), (-13, -6, -4, -2),
    (-12, -8, -6, -3), (-11, -9, -7, -3), (-11, -8, -7, -4), (-11, -8, -5, -3),
    (-10, -8, -6, -2), (-10, -8, -5, -2), (-10, -8, -4, -2), (-10, -7, -5, -2),
    (-10, -7, -4, -3), (-10, -3, -2, -1), (-9, -8, -6, -4), (-9, -7, -5, -3)]


def _build_alpha_table():
    # ETCPACK setupAlphaTable：行0-15 全零（mul=0）；行16-31＝ALPHA_BASE 模式×1；
    # 行32-255＝对应模式×(i//16)。行内 j 序＝row[3-j%4]（反序），j>=4 取 -buf-1。
    tbl = []
    for i in range(256):
        mul = i // 16
        row = ALPHA_BASE[i % 16]
        r = []
        for j in range(8):
            buf = row[3 - j % 4]
            v = buf if j < 4 else -buf - 1
            r.append(v * mul)
        tbl.append(r)
    return tbl


ALPHA_TABLE = _build_alpha_table()


def _gb(blk, hi, size):
    """64 位块中取字段：字段最高位在 bit 位置 hi（hi 从 0 计，63＝首字节最高位）。"""
    return (blk >> (hi - size + 1)) & ((1 << size) - 1)


def _clamp(v):
    return 0 if v < 0 else (255 if v > 255 else v)


def _s3(v):
    """3 位有符号扩展（ETCPACK (d<<5)>>5）。"""
    return v - 8 if v >= 4 else v


def _exp4(c):
    return (c << 4) | c


def _exp5(c):
    return (c << 3) | (c >> 2)


def _exp6(c):
    return (c << 2) | (c >> 4)


def _exp7(c):
    return (c << 1) | (c >> 6)


def decode_block(rgb8, alpha8, stats=None):
    """解码一个 16 字节块 → 16 个 (r,g,b,a)，行主序 p=y*4+x。
    stats：可选 dict，累计 RGB 部分模式计数。"""
    blk = int.from_bytes(rgb8, "big")
    p2 = blk & 0xFFFFFFFF
    diffbit = (blk >> 33) & 1
    flipbit = (blk >> 32) & 1
    if diffbit == 0:
        mode = "indiv"
    else:
        r = _gb(blk, 63, 5) + _s3(_gb(blk, 58, 3))
        g = _gb(blk, 55, 5) + _s3(_gb(blk, 50, 3))
        b = _gb(blk, 47, 5) + _s3(_gb(blk, 42, 3))
        if r < 0 or r > 31:
            mode = "T"
        elif g < 0 or g > 31:
            mode = "H"
        elif b < 0 or b > 31:
            mode = "planar"
        else:
            mode = "diff"
    if stats is not None:
        stats[mode] = stats.get(mode, 0) + 1
    if mode == "T":
        px = _decode_t(blk, p2)
    elif mode == "H":
        px = _decode_h(blk, p2)
    elif mode == "planar":
        px = _decode_planar(blk)
    else:
        px = _decode_diffflip(blk, flipbit, diffbit)
    # EAC alpha（列主序消费 48 bit，映射回行主序输出）
    base = alpha8[0]
    tbl = alpha8[1]
    at = ALPHA_TABLE[tbl]
    out = []
    for p in range(16):
        x = p % 4
        y = p // 4
        g = x * 4 + y            # 列主序组号
        b0 = g * 3
        idx = (((alpha8[2 + b0 // 8] >> (7 - b0 % 8)) & 1) << 2) | \
              (((alpha8[2 + (b0 + 1) // 8] >> (7 - (b0 + 1) % 8)) & 1) << 1) | \
              ((alpha8[2 + (b0 + 2) // 8] >> (7 - (b0 + 2) % 8)) & 1)
        out.append((px[p][0], px[p][1], px[p][2], _clamp(base + at[idx])))
    return out


def _decode_diffflip(blk, flipbit, diffbit):
    """individual（diffbit=0）/ differential（diffbit=1 无溢出）共用的双 subblock 解码。
    flipbit=0：左右分（half=x//2）；flipbit=1：上下分（half=y//2）。
    掩码位位序两模式同＝4x+y（ETCPACK DiffFlipC：flip1 上子块 shift 自 0、下子块自 2、
    每列后 shift+=2 ⇒ 位序仍列主序 4x+y；见参考 L787-825/L843-880）。"""
    p2 = blk & 0xFFFFFFFF
    msb = p2 >> 16
    lsb = p2 & 0xFFFF
    if diffbit == 0:
        c1 = (_exp4(_gb(blk, 63, 4)), _exp4(_gb(blk, 55, 4)), _exp4(_gb(blk, 47, 4)))
        c2 = (_exp4(_gb(blk, 59, 4)), _exp4(_gb(blk, 51, 4)), _exp4(_gb(blk, 43, 4)))
    else:
        base = (_gb(blk, 63, 5), _gb(blk, 55, 5), _gb(blk, 47, 5))
        d = (_s3(_gb(blk, 58, 3)), _s3(_gb(blk, 50, 3)), _s3(_gb(blk, 42, 3)))
        c1 = tuple(_exp5(v) for v in base)
        c2 = tuple(_exp5(max(0, min(31, base[i] + d[i]))) for i in range(3))
    tabs = (_gb(blk, 39, 3) << 1, _gb(blk, 36, 3) << 1)
    out = []
    for p in range(16):
        x = p % 4
        y = p // 4
        half = (x >> 1) if flipbit == 0 else (y >> 1)
        shift = 4 * x + y
        raw = (((msb >> shift) & 1) << 1) | ((lsb >> shift) & 1)
        idx = UNSCRAMBLE[raw]
        mod = COMPRESS_PARAMS[tabs[half]][idx]
        col = (c1, c2)[half]
        out.append((_clamp(col[0] + mod), _clamp(col[1] + mod), _clamp(col[2] + mod)))
    return out


def _decode_t(blk, p2):
    """T-mode（59T）：unstuff59 位重排后解。"""
    p1 = blk >> 32
    w1 = p1 >> 1
    w1 = (w1 & ~1) | (p1 & 1)                       # bit32 ← 原 bit32（ETCPACK "Fix db"）
    r0a = (p1 >> 27) & 3                             # bits 60-59
    w1 = (w1 & ~(3 << 25)) | ((r0a << 25) & (3 << 25))   # → bits 58-57
    w1 &= ~(31 << 27)                                # 清零 bits 63-59
    wt = (w1 << 32) | p2
    c0 = [_exp4(_gb(wt, 58, 4)), _exp4(_gb(wt, 54, 4)), _exp4(_gb(wt, 50, 4))]
    c1 = [_exp4(_gb(wt, 46, 4)), _exp4(_gb(wt, 42, 4)), _exp4(_gb(wt, 38, 4))]
    t = TABLE_59T[_gb(wt, 34, 3)]
    paint = [tuple(c0), tuple(_clamp(v + t) for v in c1), tuple(c1),
             tuple(_clamp(v - t) for v in c1)]
    out = []
    for p in range(16):
        x = p % 4
        y = p // 4
        bit = y + 4 * x
        hi = (p2 >> (bit + 16)) & 1
        lo = (p2 >> bit) & 1
        out.append(paint[(hi << 1) | lo])
    return out


def _decode_h(blk, p2):
    """H-mode（58H）：unstuff58 位重排后解。"""
    part0 = _gb(blk, 62, 7)
    part1 = _gb(blk, 52, 2)
    part2 = _gb(blk, 49, 16)
    part3 = _gb(blk, 32, 1)
    wh = (part0 << 51) | (part1 << 49) | (part2 << 33) | (part3 << 32)
    c0 = [_exp4(_gb(wh, 57, 4)), _exp4(_gb(wh, 53, 4)), _exp4(_gb(wh, 49, 4))]
    c1 = [_exp4(_gb(wh, 45, 4)), _exp4(_gb(wh, 41, 4)), _exp4(_gb(wh, 37, 4))]
    col0 = _gb(wh, 57, 12)
    col1 = _gb(wh, 45, 12)
    dist = (_gb(wh, 33, 2) << 1) | (1 if col0 >= col1 else 0)
    t = TABLE_58H[dist]
    paint = [tuple(_clamp(v + t) for v in c0), tuple(_clamp(v - t) for v in c0),
             tuple(_clamp(v + t) for v in c1), tuple(_clamp(v - t) for v in c1)]
    out = []
    for p in range(16):
        x = p % 4
        y = p // 4
        bit = y + 4 * x
        hi = (p2 >> (bit + 16)) & 1
        lo = (p2 >> bit) & 1
        out.append(paint[(hi << 1) | lo])
    return out


def _decode_planar(blk):
    """Planar（57）：unstuff57 位重排后解。"""
    RO = _gb(blk, 62, 6)
    GO1 = _gb(blk, 56, 1)
    GO2 = _gb(blk, 54, 6)
    BO1 = _gb(blk, 48, 1)
    BO2 = _gb(blk, 44, 2)
    BO3 = _gb(blk, 41, 3)
    RH1 = _gb(blk, 38, 5)
    RH2 = _gb(blk, 32, 1)
    GH = _gb(blk, 31, 7)
    BH = _gb(blk, 24, 6)
    RV = _gb(blk, 18, 6)
    GV = _gb(blk, 12, 7)
    BV = _gb(blk, 5, 6)
    w1 = ((RO << 58) | (GO1 << 57) | (GO2 << 51) | (BO1 << 50) |
          (BO2 << 48) | (BO3 << 45) | (RH1 << 40) | (RH2 << 39) | (GH << 32))
    w2 = ((BH << 26) | (RV << 20) | (GV << 13) | (BV << 7))
    cO = [_exp6(_gb(w1, 63, 6)), _exp7(_gb(w1, 57, 7)), _exp6(_gb(w1, 50, 6))]
    cH = [_exp6(_gb(w1, 44, 6)), _exp7(_gb(w1, 38, 7)), _exp6(_gb(w2, 31, 6))]
    cV = [_exp6(_gb(w2, 25, 6)), _exp7(_gb(w2, 19, 7)), _exp6(_gb(w2, 12, 6))]
    out = []
    for p in range(16):
        x = p % 4
        y = p // 4
        r = _clamp((x * (cH[0] - cO[0]) + y * (cV[0] - cO[0]) + 4 * cO[0] + 2) >> 2)
        g = _clamp((x * (cH[1] - cO[1]) + y * (cV[1] - cO[1]) + 4 * cO[1] + 2) >> 2)
        b = _clamp((x * (cH[2] - cO[2]) + y * (cV[2] - cO[2]) + 4 * cO[2] + 2) >> 2)
        out.append((r, g, b))
    return out


def decode_image(blob, w, h, stats=None):
    """整图解码：blob＝tx*ty*16 字节（tile 行主序，每 tile RGB8+alpha8）。
    返回 bytearray(w*h*4) RGBA ＋ 模式统计（stats 可外部传入累计）。"""
    tx = (w + 3) // 4
    ty = (h + 3) // 4
    need = tx * ty * 16
    if len(blob) < need:
        raise ValueError("blob too short: %d < %d" % (len(blob), need))
    out = bytearray(w * h * 4)
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            px = decode_block(blob[off:off + 8], blob[off + 8:off + 16], stats)
            for p, (r, g, b, a) in enumerate(px):
                x = txx * 4 + (p % 4)
                y = tyy * 4 + (p // 4)
                if x < w and y < h:
                    i = (y * w + x) * 4
                    out[i] = r
                    out[i + 1] = g
                    out[i + 2] = b
                    out[i + 3] = a
    return out, (stats if stats is not None else {})