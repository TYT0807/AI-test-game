# -*- coding: utf-8 -*-
"""S47・票B B1（修正版）：纯标准库 ASTC 4x4 LDR 解码器。

勘误：本窗此前按 Unity m_TextureFormat=48 假定为 ETC2_RGBA8；块首字节直方图证明
该假设错误——unit 贴图的 16 字节块首字节只有 20~30 个取值（0xFC 占 50~60%，
另有 0x42/0x51/0x13/0x43/0x52/0xDE…），这是 ASTC 块模式字节的分布，不是 ETC2 的
红色基准分布。0xFC＝ASTC void-extent（纯色块），其 16 位 RGBA 字（如 7a7a 8f8f
9e9e 0000）解释了此前看到的『成对字节』。故本文件为正确的格式实现。

算法依据＝ASTC 规范 C.2 的公开参考实现（wwylele/astc-decode 0.3.1，Apache-2.0，
只读文本参考；本文件为自写 Python 实现，不导入不执行任何第三方代码）。
位序：把 16 字节按小端拼成 128 位整数，自最低位起读（规范约定）。
权重域：把整块位反转后再取 packed_bit_size 位（规范 C.2.18）。

自检：b5_astc_selftest.py 用该 crate test-data 的 .astc/.bmp 已知答案对拍。
"""

# ---------- 整数序列编码（规范 C.2.12） ----------


def _popcount(v):
    return bin(v).count("1")


def _pow2(v):
    return v > 0 and (v & (v - 1)) == 0


def _create_encoding(max_val):
    while max_val > 0:
        check = max_val + 1
        if _pow2(check):
            return ("b", _popcount(max_val))
        if check % 3 == 0 and _pow2(check // 3):
            return ("t", _popcount(check // 3 - 1))
        if check % 5 == 0 and _pow2(check // 5):
            return ("q", _popcount(check // 5 - 1))
        max_val -= 1
    return ("b", 0)


ENCODING_MAP = [_create_encoding(i) for i in range(256)]
ENCODING_SEQ = []
for _e in ENCODING_MAP:
    if not ENCODING_SEQ or ENCODING_SEQ[-1] != _e:
        ENCODING_SEQ.append(_e)


def _enc_bitlen(enc, n_vals):
    kind, nb = enc
    tot = nb * n_vals
    if kind == "t":
        tot += (n_vals * 8 + 4) // 5
    elif kind == "q":
        tot += (n_vals * 7 + 2) // 3
    return tot


class _BS(object):
    """最低位优先的位流。"""
    __slots__ = ("d", "n")

    def __init__(self, d):
        self.d = d
        self.n = 0

    def rb(self, k):
        if k <= 0:
            return 0
        v = self.d & ((1 << k) - 1)
        self.d >>= k
        self.n += k
        return v


def _replicate(val, num_bits, to_bit):
    if num_bits == 0 or to_bit == 0:
        return 0
    res = val << (to_bit - num_bits)
    shift = num_bits
    while True:
        nxt = res >> shift
        if nxt == 0:
            return res
        res |= nxt
        shift *= 2


# ---------- trit / quint ----------


def _dec_color(a, b, c, d):
    t = (d * c + b) ^ a
    return (a & 0x80) | (t >> 2)


def _dec_weight(a, b, c, d):
    t = (d * c + b) ^ a
    return (a & 0x20) | (t >> 2)


_TRIT_COL = {
    1: (204, 0), 2: (93, "8421"), 3: (44, "720"), 4: (22, "60"),
    5: (11, "5n2"), 6: (5, "4n4")}
_QUINT_COL = {
    1: (113, 0), 2: (54, "832"), 3: (26, "71n1"), 4: (13, "6n1"), 5: (6, "5n3")}


def _trit_decode_color(bitval, trit, bitlen):
    a = (bitval & 1) * 0x1FF
    x = bitval >> 1
    if bitlen == 1:
        c, b = 204, 0
    elif bitlen == 2:
        c, b = 93, (x << 8) | (x << 4) | (x << 2) | (x << 1)
    elif bitlen == 3:
        c, b = 44, (x << 7) | (x << 2) | x
    elif bitlen == 4:
        c, b = 22, (x << 6) | x
    elif bitlen == 5:
        c, b = 11, (x << 5) | (x >> 2)
    elif bitlen == 6:
        c, b = 5, (x << 4) | (x >> 4)
    else:
        raise ValueError("invalid trit color bitlen %d" % bitlen)
    return _dec_color(a, b, c, trit)


def _trit_decode_weight(bitval, trit, bitlen):
    if bitlen == 0:
        return (0, 32, 63)[trit]
    a = (bitval & 1) * 0x7F
    x = bitval >> 1
    if bitlen == 1:
        c, b = 50, 0
    elif bitlen == 2:
        c, b = 23, (x << 6) | (x << 2) | x
    elif bitlen == 3:
        c, b = 11, (x << 5) | x
    else:
        raise ValueError("invalid trit weight bitlen %d" % bitlen)
    return _dec_weight(a, b, c, trit)


def _quint_decode_color(bitval, quint, bitlen):
    a = (bitval & 1) * 0x1FF
    x = bitval >> 1
    if bitlen == 1:
        c, b = 113, 0
    elif bitlen == 2:
        c, b = 54, (x << 8) | (x << 3) | (x << 2)
    elif bitlen == 3:
        c, b = 26, (x << 7) | (x << 1) | (x >> 1)
    elif bitlen == 4:
        c, b = 13, (x << 6) | (x >> 1)
    elif bitlen == 5:
        c, b = 6, (x << 5) | (x >> 3)
    else:
        raise ValueError("invalid quint color bitlen %d" % bitlen)
    return _dec_color(a, b, c, quint)


def _quint_decode_weight(bitval, quint, bitlen):
    a = (bitval & 1) * 0x7F
    if bitlen == 0:
        return (0, 16, 32, 47, 63)[quint]
    if bitlen == 1:
        c, b = 28, 0
    elif bitlen == 2:
        c = 13
        x = bitval >> 1
        b = (x << 6) | (x << 1)
    else:
        raise ValueError("invalid quint weight bitlen %d" % bitlen)
    return _dec_weight(a, b, c, quint)


def _decode_trit_block(bs, bits_per_value):
    m = [bs.rb(bits_per_value)]
    tt = bs.rb(2)
    m.append(bs.rb(bits_per_value))
    tt |= bs.rb(2) << 2
    m.append(bs.rb(bits_per_value))
    tt |= bs.rb(1) << 4
    m.append(bs.rb(bits_per_value))
    tt |= bs.rb(2) << 5
    m.append(bs.rb(bits_per_value))
    tt |= bs.rb(1) << 7
    t = [0] * 5
    if (tt >> 2) & 7 == 7:
        c = ((tt >> 5) & 7) << 2 | (tt & 3)
        t[3] = 2
        t[4] = 2
    else:
        c = tt & 0x1F
        if (tt >> 5) & 3 == 3:
            t[4] = 2
            t[3] = (tt >> 7) & 1
        else:
            t[4] = (tt >> 7) & 1
            t[3] = (tt >> 5) & 3
    if c & 3 == 3:
        t[2] = 2
        t[1] = (c >> 4) & 1
        b3 = (c >> 3) & 1
        b2 = (c >> 2) & 1
        t[0] = (b3 << 1) | (b2 & ~b3 & 1)
    elif (c >> 2) & 3 == 3:
        t[2] = 2
        t[1] = 2
        t[0] = c & 3
    else:
        t[2] = (c >> 4) & 1
        t[1] = (c >> 2) & 3
        b1 = (c >> 1) & 1
        b0 = c & 1
        t[0] = (b1 << 1) | (b0 & ~b1 & 1)
    return list(zip(m, t))


def _decode_quint_block(bs, bits_per_value):
    m = [bs.rb(bits_per_value)]
    qq = bs.rb(3)
    m.append(bs.rb(bits_per_value))
    qq |= bs.rb(2) << 3
    m.append(bs.rb(bits_per_value))
    qq |= bs.rb(2) << 5
    q = [0] * 3
    b0 = qq & 1
    if (qq >> 1) & 3 == 3 and (qq >> 5) & 3 == 0:
        q[0] = 4
        q[1] = 4
        q[2] = (b0 << 2) | (((((qq >> 4) & 1) & ~b0) & 1) << 1) | ((((qq >> 3) & 1) & ~b0) & 1)
    else:
        if (qq >> 1) & 3 == 3:
            q[2] = 4
            inv = (~(qq >> 5)) & 3
            c = (((qq >> 3) & 3) << 3) | (inv << 1) | b0
        else:
            q[2] = (qq >> 5) & 3
            c = qq & 0x1F
        if c & 7 == 5:
            q[1] = 4
            q[0] = (c >> 3) & 3
        else:
            q[1] = (c >> 3) & 3
            q[0] = c & 7
    return list(zip(m, q))


def _decode_color_values(data, n_values, n_bits):
    enc = None
    for e in ENCODING_SEQ:
        if _enc_bitlen(e, n_values) <= n_bits:
            enc = e
        else:
            break
    if enc is None:
        enc = ENCODING_SEQ[0]
    cs = _BS(data)
    out = []
    kind, nb = enc
    if kind == "b":
        for _ in range(n_values):
            out.append(_replicate(cs.rb(nb), nb, 8))
    elif kind == "t":
        i = 0
        while i < n_values:
            for bitval, trit in _decode_trit_block(cs, nb):
                if i >= n_values:
                    break
                out.append(_trit_decode_color(bitval, trit, nb))
                i += 1
    else:
        i = 0
        while i < n_values:
            for bitval, quint in _decode_quint_block(cs, nb):
                if i >= n_values:
                    break
                out.append(_quint_decode_color(bitval, quint, nb))
                i += 1
    return out


# ---------- 权重解量（规范 C.2.18） ----------


def _unquantize_weights(wbs, w, htw, pw, ph, bw, bh):
    """返回 [[16 个 0..63 权重], [第二平面]]；w,htw＝已解量的序列值。"""
    nvals = pw * ph
    scale = 2 if htw else 1
    out = [[0] * (bw * bh) for _ in range(scale)]
    ds = (1024 + bw // 2) // (bw - 1)
    dt = (1024 + bh // 2) // (bh - 1)
    for plane in range(scale):
        for t in range(bh):
            for s in range(bw):
                cs = ds * s
                ct = dt * t
                gs = (cs * (pw - 1) + 32) >> 6
                gt = (ct * (ph - 1) + 32) >> 6
                js = gs >> 4
                fs = gs & 0xF
                jt = gt >> 4
                ft = gt & 0xF
                w11 = (fs * ft + 8) >> 4
                w10 = ft - w11
                w01 = fs - w11
                w00 = 16 + w11 - fs - ft
                v0 = js + jt * pw
                p00 = w[plane + scale * v0] if v0 < nvals else 0
                p01 = w[plane + scale * (v0 + 1)] if v0 + 1 < nvals else 0
                p10 = w[plane + scale * (v0 + pw)] if v0 + pw < nvals else 0
                p11 = w[plane + scale * (v0 + pw + 1)] if v0 + pw + 1 < nvals else 0
                out[plane][t * bw + s] = (p00 * w00 + p01 * w01 + p10 * w10 + p11 * w11 + 8) >> 4
    return out


def _decode_weights(raw, packed_bits, enc, n_vals):
    """raw＝已位反转并掩位的 128 位权重域。"""
    bs = _BS(raw)
    kind, nb = enc
    vals = []
    if kind == "b":
        for _ in range(n_vals):
            vals.append(_replicate(bs.rb(nb), nb, 6))
    elif kind == "t":
        i = 0
        while i < n_vals:
            for bitval, trit in _decode_trit_block(bs, nb):
                if i >= n_vals:
                    break
                vals.append(_trit_decode_weight(bitval, trit, nb))
                i += 1
    else:
        i = 0
        while i < n_vals:
            for bitval, quint in _decode_quint_block(bs, nb):
                if i >= n_vals:
                    break
                vals.append(_quint_decode_weight(bitval, quint, nb))
                i += 1
    for i, v in enumerate(vals):
        if v > 32:
            vals[i] = v + 1
    return vals


# ---------- 端点（规范 C.2.14） ----------


def _clamp4(r, g, b, a):
    return (min(255, max(0, r)), min(255, max(0, g)), min(255, max(0, b)), min(255, max(0, a)))


def _blue_contract(r, g, b, a):
    return (min(255, max(0, (r + b) >> 1)), min(255, max(0, (g + b) >> 1)),
            min(255, max(0, b)), min(255, max(0, a)))


def _bts(a, b):
    b = (b >> 1) | (a & 0x80)
    a = (a >> 1) & 0x3F
    if a & 0x20:
        a -= 0x40
    return a, b


def _compute_endpoints(cv, pos, mod):
    v = cv[pos:pos + 8]
    if mod == 0:
        return [_clamp4(v[0], v[0], v[0], 255), _clamp4(v[1], v[1], v[1], 255)], 2
    if mod == 1:
        l0 = (v[0] >> 2) | (v[1] & 0xC0)
        l1 = min(l0 + (v[1] & 0x3F), 255)
        return [_clamp4(l0, l0, l0, 255), _clamp4(l1, l1, l1, 255)], 2
    if mod == 4:
        return [_clamp4(v[0], v[0], v[0], v[2]), _clamp4(v[1], v[1], v[1], v[3])], 4
    if mod == 5:
        v1, v0 = _bts(v[1], v[0])
        v[0], v[1] = v0, v1
        v3, v2 = _bts(v[3], v[2])
        v[2], v[3] = v2, v3
        return [_clamp4(v[0], v[0], v[0], v[2]),
                _clamp4(v[0] + v[1], v[0] + v[1], v[0] + v[1], v[2] + v[3])], 4
    if mod == 6:
        return [_clamp4((v[0] * v[3]) >> 8, (v[1] * v[3]) >> 8, (v[2] * v[3]) >> 8, 255),
                _clamp4(v[0], v[1], v[2], 255)], 4
    if mod == 8:
        if v[1] + v[3] + v[5] >= v[0] + v[2] + v[4]:
            eps = [_clamp4(v[0], v[2], v[4], 255), _clamp4(v[1], v[3], v[5], 255)]
        else:
            eps = [_blue_contract(v[1], v[3], v[5], 255), _blue_contract(v[0], v[2], v[4], 255)]
        return eps, 6
    if mod == 9:
        for hi, lo in ((1, 0), (3, 2), (5, 4)):
            a, b = _bts(v[hi], v[lo])
            v[hi], v[lo] = a, b
        if v[1] + v[3] + v[5] >= 0:
            eps = [_clamp4(v[0], v[2], v[4], 255),
                   _clamp4(v[0] + v[1], v[2] + v[3], v[4] + v[5], 255)]
        else:
            eps = [_blue_contract(v[0] + v[1], v[2] + v[3], v[4] + v[5], 255),
                   _blue_contract(v[0], v[2], v[4], 255)]
        return eps, 6
    if mod == 10:
        return [_clamp4((v[0] * v[3]) >> 8, (v[1] * v[3]) >> 8, (v[2] * v[3]) >> 8, v[4]),
                _clamp4(v[0], v[1], v[2], v[5])], 6
    if mod == 12:
        if v[1] + v[3] + v[5] >= v[0] + v[2] + v[4]:
            eps = [_clamp4(v[0], v[2], v[4], v[6]), _clamp4(v[1], v[3], v[5], v[7])]
        else:
            eps = [_blue_contract(v[1], v[3], v[5], v[7]), _blue_contract(v[0], v[2], v[4], v[6])]
        return eps, 8
    if mod == 13:
        for hi, lo in ((1, 0), (3, 2), (5, 4), (7, 6)):
            a, b = _bts(v[hi], v[lo])
            v[hi], v[lo] = a, b
        if v[1] + v[3] + v[5] >= 0:
            eps = [_clamp4(v[0], v[2], v[4], v[6]),
                   _clamp4(v[0] + v[1], v[2] + v[3], v[4] + v[5], v[6] + v[7])]
        else:
            eps = [_blue_contract(v[0] + v[1], v[2] + v[3], v[4] + v[5], v[6] + v[7]),
                   _blue_contract(v[0], v[2], v[4], v[6])]
        return eps, 8
    return [(255, 0, 255, 255), (255, 0, 255, 255)], 0   # HDR 端点模式：本窗不解 HDR


# ---------- 分区选择（规范 C.2.21） ----------


_M32 = 0xFFFFFFFF


def _hash52(p):
    p &= _M32
    p ^= (p >> 15)
    p = (p - ((p << 17) & _M32)) & _M32
    p = (p + ((p << 7) & _M32)) & _M32
    p = (p + ((p << 4) & _M32)) & _M32
    p ^= (p >> 5)
    p = (p + ((p << 16) & _M32)) & _M32
    p ^= (p >> 7)
    p ^= (p >> 3)
    p ^= ((p << 6) & _M32)
    p ^= (p >> 17)
    return p


def _select_partition(seed, x, y, z, nparts, small):
    if nparts == 1:
        return 0
    if small:
        x <<= 1
        y <<= 1
        z <<= 1
    seed = (seed + (nparts - 1) * 1024) & _M32
    rnum = _hash52(seed)
    s = [0] * 12
    for i, sh in enumerate((0, 4, 8, 12, 16, 20, 24, 28, 18, 22, 26)):
        s[i] = (rnum >> sh) & 0xF
    s[11] = ((rnum >> 30) | ((rnum << 2) & _M32)) & 0xF
    s = [v * v for v in s]
    if seed & 1:
        sh1 = 4 if (seed & 2) else 5
        sh2 = 6 if nparts == 3 else 5
    else:
        sh1 = 6 if nparts == 3 else 5
        sh2 = 4 if (seed & 2) else 5
    sh3 = sh1 if (seed & 0x10) else sh2
    for i in (0, 2, 4, 6, 8, 9, 10, 11):
        s[i] >>= sh1 if i in (0, 2, 4, 6) else sh3
    for i in (1, 3, 5, 7):
        s[i] >>= sh2
    a = (s[0] * x + s[1] * y + s[10] * z + (rnum >> 14)) & 0x3F
    b = (s[2] * x + s[3] * y + s[11] * z + (rnum >> 10)) & 0x3F
    c = (s[4] * x + s[5] * y + s[8] * z + (rnum >> 6)) & 0x3F
    d = (s[6] * x + s[7] * y + s[9] * z + (rnum >> 2)) & 0x3F
    if nparts < 4:
        d = 0
    if nparts < 3:
        c = 0
    if a >= b and a >= c and a >= d:
        return 0
    if b >= c and b >= d:
        return 1
    if c >= d:
        return 2
    return 3


# ---------- 块解码 ----------

_BITREV = bytes(int('{:08b}'.format(i)[::-1], 2) for i in range(256))


def decode_block(b16, stats=None, bw=4, bh=4):
    """16 字节 ASTC 块 → bw*bh 个 (r,g,b,a)（块内行主序）。
    非法块返回洋红色并在 stats['error'] 计数。"""
    x = int.from_bytes(b16, "little")
    strm = _BS(x)
    mode = strm.rb(11)
    if (mode & 0x1FF) == 0x1FC:
        hdr = bool(mode & 0x200)
        bad = (mode & 0x400) == 0 or strm.rb(1) == 0
        if hdr or bad:
            if stats is not None:
                k = "hdr_void" if hdr else "error"
                stats[k] = stats.get(k, 0) + 1
            return _err_colors(bw * bh)
        if stats is not None:
            stats["void"] = stats.get("void", 0) + 1
        for _ in range(4):
            strm.rb(13)
        r = strm.rb(16) >> 8
        g = strm.rb(16) >> 8
        b = strm.rb(16) >> 8
        a = strm.rb(16) >> 8
        return [(r, g, b, a)] * (bw * bh)
    if (mode & 0xF) == 0 or ((mode & 3) == 0 and (mode & 0x1C0) == 0x1C0):
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    if (mode & 1) or (mode & 2):
        if mode & 8:
            layout = (3 if not (mode & 0x100) else 4) if (mode & 4) else 2
        else:
            layout = 1 if (mode & 4) else 0
    else:
        if mode & 0x100:
            if mode & 0x80:
                layout = 8 if (mode & 0x20) else 7
            else:
                layout = 9
        else:
            layout = 6 if (mode & 0x80) else 5
    r = (mode >> 4) & 1
    if layout < 5:
        r |= (mode & 3) << 1
    else:
        r |= (mode & 0xC) >> 1
    if not 2 <= r <= 7:
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    a5 = (mode >> 5) & 3
    b7 = (mode >> 7) & 3
    b1 = (mode >> 7) & 1
    if layout == 0:
        pw, ph = b7 + 4, a5 + 2
    elif layout == 1:
        pw, ph = b7 + 8, a5 + 2
    elif layout == 2:
        pw, ph = a5 + 2, b7 + 8
    elif layout == 3:
        pw, ph = a5 + 2, b1 + 6
    elif layout == 4:
        pw, ph = b1 + 2, a5 + 2
    elif layout == 5:
        pw, ph = 12, a5 + 2
    elif layout == 6:
        pw, ph = a5 + 2, 12
    elif layout == 7:
        pw, ph = 6, 10
    elif layout == 8:
        pw, ph = 10, 6
    else:
        pw, ph = a5 + 6, ((mode >> 9) & 3) + 6
    dual = (layout != 9) and bool(mode & 0x400)
    pbit = (layout != 9) and bool(mode & 0x200)
    max_weight = ([9, 11, 15, 19, 23, 31] if pbit else [1, 2, 3, 4, 5, 7])[r - 2]
    enc = ENCODING_MAP[max_weight]
    n_wvals = pw * ph * (2 if dual else 1)
    if pw > bw or ph > bh or n_wvals > 64:
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    n_weight_bits = _enc_bitlen(enc, n_wvals)
    if not 24 <= n_weight_bits <= 96:
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    n_parts = strm.rb(2) + 1
    if n_parts == 4 and dual:
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    emods = [0, 0, 0, 0]
    base_cem = 0
    if n_parts == 1:
        emods[0] = strm.rb(4)
        part_idx = 0
    else:
        part_idx = strm.rb(10)
        base_cem = strm.rb(6)
    base_mode = base_cem & 3
    non_color = n_weight_bits + strm.n
    extra_cem_bits = 0
    if base_mode:
        extra_cem_bits = {2: 2, 3: 5, 4: 8}[n_parts]
    non_color += extra_cem_bits
    plane_sel_bits = 2 if dual else 0
    non_color += plane_sel_bits
    if non_color >= 128:
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    color_bits = 128 - non_color
    endpoint_data = strm.rb(color_bits)
    plane_idx = strm.rb(plane_sel_bits)
    if base_mode:
        extra = strm.rb(extra_cem_bits)
        cem = ((extra << 6) | base_cem) >> 2
        cflag, mm = [], []
        for _ in range(n_parts):
            cflag.append(cem & 1)
            cem >>= 1
        for _ in range(n_parts):
            mm.append(cem & 3)
            cem >>= 2
        for i in range(n_parts):
            m = base_mode - (0 if cflag[i] else 1)
            emods[i] = (m << 2) | mm[i]
    elif n_parts > 1:
        for i in range(n_parts):
            emods[i] = base_cem >> 2
    if any(e >= 16 for e in emods):
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    if stats is not None:
        k = "p%d" % n_parts
        stats[k] = stats.get(k, 0) + 1
    n_values = sum(((e >> 2) + 1) * 2 for e in emods[:n_parts])
    if n_values > 18 or (n_values * 13 + 4) // 5 > color_bits:
        if stats is not None:
            stats["error"] = stats.get("error", 0) + 1
        return _err_colors(bw * bh)
    cv = _decode_color_values(endpoint_data, n_values, color_bits)
    pos = 0
    eps = []
    for i in range(n_parts):
        e, adv = _compute_endpoints(cv, pos, emods[i])
        eps.append(e)
        pos += adv
    # 权重域：整块位反转后取 packed_bits 个低位
    rev = int.from_bytes(bytes(_BITREV[c] for c in b16[::-1]), "little")
    rev &= (1 << n_weight_bits) - 1
    wflat = _decode_weights(rev, n_weight_bits, enc, n_wvals)
    grid = _unquantize_weights(rev, wflat, dual, pw, ph, bw, bh)
    small = (bw * bh) < 32
    out = []
    for j in range(bh):
        for i in range(bw):
            pn = _select_partition(part_idx, i, j, 0, n_parts, small)
            px = []
            for ch in range(4):
                e0, e1 = eps[pn][0][ch], eps[pn][1][ch]
                c0 = e0 * 0x101
                c1 = e1 * 0x101
                plane = 1 if (dual and (plane_idx & 3) == ch) else 0
                wv = grid[plane][j * bw + i]
                col = (c0 * (64 - wv) + c1 * wv + 32) // 64
                px.append(((col * 255) + 32767) // 65536)
            out.append(tuple(px))
    return out


_ERR_CACHE = {}


def _err_colors(n):
    v = _ERR_CACHE.get(n)
    if v is None:
        v = [(255, 0, 255, 255)] * n
        _ERR_CACHE[n] = v
    return v



def decode_image(blob, w, h, stats=None, bw=4, bh=4):
    """blob＝ceil(w/bw)*ceil(h/bh)*16 字节（块行主序）→ bytearray(w*h*4) RGBA。"""
    if stats is None:
        stats = {}
    tx = (w + bw - 1) // bw
    ty = (h + bh - 1) // bh
    need = tx * ty * 16
    if len(blob) < need:
        raise ValueError("blob too short: %d < %d" % (len(blob), need))
    out = bytearray(w * h * 4)
    stats["blocks"] = 0
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            px = decode_block(blob[off:off + 16], stats, bw, bh)
            stats["blocks"] += 1
            for p, (r, g, b, a) in enumerate(px):
                x = txx * bw + (p % bw)
                y = tyy * bh + (p // bw)
                if x < w and y < h:
                    i = (y * w + x) * 4
                    out[i] = r
                    out[i + 1] = g
                    out[i + 2] = b
                    out[i + 3] = a
    return out, stats
