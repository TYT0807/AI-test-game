# r146_look —— 我自己编码的放大对照图（⛔ 尺子・给眼睛看的）
# 纯标准库：自解 ct=3 索引 PNG ＋ 自写 RGBA PNG（filter 0・zlib）
import io, os, zlib, struct, hashlib

ROOT = r"D:/Create/Game/test-1"
os.chdir(ROOT)
OUTD = "_tmp/s45_r146_look"
if not os.path.isdir(OUTD): os.makedirs(OUTD)

def read_png(path):
    d = io.open(path, "rb").read()
    assert d[:8] == b"\x89PNG\r\n\x1a\n"
    i, idat, plte, trns, hdr = 8, b"", None, None, None
    while i < len(d):
        ln = int.from_bytes(d[i:i+4], "big"); typ = d[i+4:i+8]; data = d[i+8:i+8+ln]; i += 12 + ln
        if typ == b"IHDR": hdr = (int.from_bytes(data[0:4],"big"), int.from_bytes(data[4:8],"big"), data[8], data[9], data[10], data[11], data[12])
        elif typ == b"PLTE": plte = data
        elif typ == b"tRNS": trns = data
        elif typ == b"IDAT": idat += data
        elif typ == b"IEND": break
    W, H, bd, ct, comp, filt, inter = hdr
    assert bd == 8 and ct == 3 and inter == 0, "只处理 bd8/ct3/inter0，实际 %r" % (hdr,)
    raw = zlib.decompress(idat); stride = W
    grid = []; prev = bytearray(stride); p = 0
    for y in range(H):
        f = raw[p]; p += 1; line = bytearray(raw[p:p+stride]); p += stride
        if f == 1:
            for x in range(1, stride): line[x] = (line[x] + line[x-1]) & 255
        elif f == 2:
            for x in range(stride): line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(stride): line[x] = (line[x] + ((line[x-1] if x else 0) + prev[x]) >> 1) & 255
        elif f == 4:
            for x in range(stride):
                a = line[x-1] if x else 0; bb = prev[x-1] if x else 0; c = prev[x]
                pa, pb, pc = abs(bb-c), abs(a-c), abs(a+bb-2*c)
                pr = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        grid.append(list(line)); prev = line
    pal = [plte[k*3:k*3+3] for k in range(len(plte)//3)]
    return W, H, grid, pal

def write_png(path, px, W, H):
    raw = bytearray()
    for y in range(H):
        raw.append(0); raw += px[y]
    def chunk(t, d): return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xffffffff)
    out = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 6, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(bytes(raw), 9)) + chunk(b"IEND", b"")
    io.open(path, "wb").write(out)
    return hashlib.md5(out).hexdigest()[:8], len(out)

BASE = "resources/texture/generated/cellar_bg.png"
PROD = "production/sprint-45/scene/cellar_bg_p2_v1.png"
W, H, gb, pb_ = read_png(BASE)
W2, H2, gp, pp = read_png(PROD)
assert (W, H) == (W2, H2), (W, H, W2, H2)
print("尺寸 %dx%d・基准色板 %d 支・产物色板 %d 支" % (W, H, len(pb_), len(pp)))
print("基准十支:", [c.hex().upper() for c in pb_[:10]])
print("产物十支:", [c.hex().upper() for c in pp[:10]])
print("色板逐值集合相等:", set(pb_[:16]) == set(pp[:16]))

diff = [(x, y) for y in range(H) for x in range(W) if gb[y][x] != gp[y][x]]
print("改动像素总数:", len(diff))
REG = {"lamp_l": (37, 37, 68, 76), "lamp_r": (252, 37, 283, 76), "door_frame": (127, 68, 192, 161)}  # 它刀 :22 DOMAINS 原文
def near(x, y):
    for k, (x0, y0, x1, y1) in REG.items():
        if x0 <= x <= x1 and y0 <= y <= y1: return k
    return "OUT"
from collections import Counter
print("分布:", Counter(near(x, y) for x, y in diff))
print("底行 y=160 改动:", sorted(set(x for x, y in diff if y == 160)))
print("顶边 y=69 改动:", len([1 for x, y in diff if y == 69]), "最左列 x=128 改动:", len([1 for x, y in diff if x == 128]))
print("产物上 y=160 行 x[129,190] 的色:", Counter(pp[gp[160][x]].hex().upper() for x in range(129, 191)))
print("基准上 y=160 行 x[129,190] 的色:", Counter(pb_[gb[160][x]].hex().upper() for x in range(129, 191)))
print("基准上 y=161 行 x[129,190] 的色:", Counter(pb_[gb[161][x]].hex().upper() for x in range(129, 191)))
print("灯域 y 起点 37 ⇒ 环只落在灯罩下方（灯罩 bbox y[22,35]）・非整圆")

def crop_scaled(g, pal, x0, y0, x1, y1, k, mark=False):
    out = []
    for y in range(y0, y1):
        row = []
        for x in range(x0, x1):
            if mark:
                c = b"\xff\x00\xbf\xff" if (x, y) in set(diff) else bytes(pal[g[y][x]]) + b"\xff"
            else:
                c = bytes(pal[g[y][x]]) + b"\xff"
            row.append(c * k)
        out.append([b"".join(r) for r in [row]])
    rows = []
    for y in range(y0, y1):
        for rep in range(k): rows.append(out[y-y0][0])
    return rows

def compose(name, x0, y0, x1, y1, k, three=True):
    a = crop_scaled(gb, pb_, x0, y0, x1, y1, k)
    b = crop_scaled(gp, pp, x0, y0, x1, y1, k)
    c = crop_scaled(gp, pp, x0, y0, x1, y1, k, mark=True) if three else None
    cw = (x1-x0)*k; gap = b"\x80\x80\x80\xff" * 2
    rows = []
    for i, r in enumerate(a):
        line = b"".join([bytes(r), gap, bytes(b[i])]) + (gap + bytes(c[i]) if c else b"")
        rows.append([line])
    # 顶部加一条 6px 灰带做分隔
    hdr = [b"\x55\x55\x55\xff" * (len(rows[0][0]) // 4)]
    px = [hdr[0]] + [r[0] for r in rows]
    Wc = len(px[0]) // 4; Hc = len(px)
    m, n = write_png(os.path.join(OUTD, name), px, Wc, Hc)
    print("  %-28s %dx%d md5-8 %s %d B" % (name, Wc, Hc, m, n))

compose("cmp_lamp_l_6x.png", 26, 8, 86, 78, 6)
compose("cmp_lamp_r_6x.png", 240, 8, 300, 78, 6)
compose("cmp_door_5x.png", 112, 55, 208, 175, 5)
compose("cmp_full_3x.png", 0, 0, W, H, 3, three=False)
print("  说明：每张三联＝左「现典」｜中「产物」｜右「产物・510 枚改动涂品红」（cmp_full 只有两联）")
