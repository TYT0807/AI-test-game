# -*- coding: utf-8 -*-
# r135：V8 口径钉死刀（点集 vs 矩形・直方图・Δ 灵敏度・蛛网两口径复算）
import io, zlib, struct, collections

PNG = r"D:/Create/Game/test-1/resources/texture/generated/cellar_bg.png"


def parse(p):
    d = io.open(p, "rb").read()
    assert d[:8] == b"\x89PNG\r\n\x1a\n"
    i, idat, w = 8, b"", 0
    plte = None
    while i < len(d):
        ln = struct.unpack(">I", d[i:i + 4])[0]
        typ = d[i + 4:i + 8]
        data = d[i + 8:i + 8 + ln]
        if typ == b"IHDR":
            w, h, depth, ct = struct.unpack(">IIBB", data[:10])
        elif typ == b"PLTE":
            plte = data
        elif typ == b"IDAT":
            idat += data
        i += 12 + ln
    depth, bit, ct, comp, filt = ihdr_fields(d)[2:]
    raw = zlib.decompress(idat)
    bpp = 1
    stride = w * bpp
    out, pos = [], 0
    prev = [0] * stride
    for _ in range(h):
        f = raw[pos]; pos += 1
        line = bytearray(raw[pos:pos + stride]); pos += stride
        if f == 1:
            for x in range(bpp, stride):
                line[x] = (line[x] + line[x - bpp]) & 255
        elif f == 2:
            for x in range(stride):
                line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(stride):
                a = line[x - bpp] if x >= bpp else 0
                line[x] = (line[x] + ((a + prev[x]) >> 1)) & 255
        elif f == 4:
            for x in range(stride):
                a = line[x - bpp] if x >= bpp else 0
                c = prev[x - bpp] if x >= bpp else 0
                b = prev[x]
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        out.append(list(line))
        prev = line
    return w, h, out, plte, depth, bit, ct, comp, filt


def ihdr_fields(d):
    ln = struct.unpack(">I", d[8:12])[0]
    return struct.unpack(">IIBBBBB", d[16:16 + ln])


W, H, rows, PLTE, DEPTH, BIT, CT, COMP, FILT = parse(PNG)
IDX = {}
for k in range(len(PLTE) // 3):
    IDX[k] = (PLTE[3 * k], PLTE[3 * k + 1], PLTE[3 * k + 2])


def lum(i):
    r, g, b = IDX[i]
    return 0.299 * r + 0.587 * g + 0.114 * b


def hx(i):
    return "#%02X%02X%02X" % IDX[i]


at = lambda x, y: rows[y][x]
print("件=%s %dx%d・DEPTH=%d BIT=%d COLORTYPE=%d・调色板=%d 色" % (
    PNG, W, H, DEPTH, BIT, CT, len(IDX)))
print("lum601 全表：" + "・".join("%s=%.4f" % (hx(i), lum(i)) for i in sorted(IDX, key=lambda k: lum(k))))

DA = [129, 70, 190, 130]


def rect_area(b):
    return (b[2] - b[0] + 1) * (b[3] - b[1] + 1)


def rect_mean(b):
    s = 0
    for y in range(b[1], b[3] + 1):
        for x in range(b[0], b[2] + 1):
            s += lum(at(x, y))
    return s / rect_area(b)


def rect_hist(b):
    c = collections.Counter()
    for y in range(b[1], b[3] + 1):
        for x in range(b[0], b[2] + 1):
            c[at(x, y)] += 1
    return c


print("\n== 1 门洞 A 矩形口径（它的路）==")
print("   DOOR_A=%s 面积=%d・矩形均值=%.4f（它报 17.8885）" % (str(DA), rect_area(DA), rect_mean(DA)))
h = rect_hist(DA)
print("   矩形色集（降序）：%s" % "・".join("%s x%d (%.1f%%)" % (hx(i), n, 100.0 * n / rect_area(DA))
                                    for i, n in h.most_common()))
print("   矩形内最亮支=%s lum=%.4f・出现 %d px" % (
    hx(max(h, key=lambda i: lum(i))), lum(max(h, key=lambda i: lum(i))), h[max(h, key=lambda i: lum(i))]))

CORE = [139, 80, 180, 120]
print("\n== 2 内核 box（我的提案几何）==")
print("   CORE=%s 面积=%d・矩形均值=%.4f・内核 ⊆ DOOR_A=%s" % (
    str(CORE), rect_area(CORE), rect_mean(CORE),
    CORE[0] >= DA[0] and CORE[1] >= DA[1] and CORE[2] <= DA[2] and CORE[3] <= DA[3]))
hc = rect_hist(CORE)
print("   内核色集：%s" % "・".join("%s x%d (%.2f%%)" % (hx(i), n, 100.0 * n / rect_area(CORE))
                             for i, n in hc.most_common()))
DARKEST = {"#131011", "#1B1617"}
print("   内核色集 ⊆ 最暗两支 %s = %s" % (
    sorted(DARKEST), set(hx(i) for i in hc) <= DARKEST))

print("\n== 3 Δ 灵敏度（每提亮 1 px 的均值代价）==")
d12 = lum([i for i in IDX if hx(i) == "#131011"][0])
d1b = lum([i for i in IDX if hx(i) == "#1B1617"][0])
step = d1b - d12
for area, nm in ((rect_area(DA), "DOOR_A 矩形"), (rect_area(CORE), "内核矩形")):
    print("   %s：单像素 #131011→#1B1617 均值 +%.6f・Δ=0.01 可抓 %d px・Δ=0.02 可抓 %d px" % (
        nm, step / area, int(0.01 * area / step), int(0.02 * area / step)))

print("\n== 4 p05 / 最暗档 当界为何必红 ==")
lums = sorted(lum(at(x, y)) for y in range(H) for x in range(W))
p05 = lums[int(len(lums) * 0.05)]
print("   全图 p05=%.4f・最暗支 lum=%.4f" % (p05, min(lums)))
for nm, m in (("DOOR_A 矩形", rect_mean(DA)), ("内核矩形", rect_mean(CORE))):
    print("   %s 均值=%.4f → ≤p05 ? %s（False 即恒红）" % (nm, m, m <= p05 + 1e-9))
D13 = [i for i in IDX if hx(i) == "#131011"][0]
print("   点集口径（最暗支连通块・全体像素同为 #131011）均值=%.4f（恒等＝该支 lum）→ ≤p05 ? %s" % (
    lum(D13), lum(D13) <= p05 + 1e-9))

print("\n== 5 蛛网两口径复算（我 6/9/11・它 8/9/13）==")


def comps(mask):
    seen = [[False] * W for _ in range(H)]
    out = []
    for y0 in range(H):
        for x0 in range(W):
            if seen[y0][x0] or not mask(x0, y0):
                continue
            st, pts = [(x0, y0)], []
            seen[y0][x0] = True
            while st:
                x, y = st.pop()
                pts.append((x, y))
                for dy in (-1, 0, 1):
                    for dx in (-1, 0, 1):
                        nx, ny = x + dx, y + dy
                        if 0 <= nx < W and 0 <= ny < H and not seen[ny][nx] and mask(nx, ny):
                            seen[ny][nx] = True
                            st.append((nx, ny))
            if len(pts) < 20:
                continue
            xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
            out.append({"n": len(pts), "bbox": (min(xs), min(ys), max(xs), max(ys))})
    return out


C1 = {k for k in IDX if hx(k) == "#39322F"}
C2 = {k for k in IDX if hx(k) == "#332A28"}
C3 = {k for k in IDX if hx(k) == "#2F2826"}
for nm, mk in (("只#39322F", C1), ("+#332A28", C1 | C2), ("+#2F2826", C1 | C2 | C3)):
    allc = [c for c in comps(lambda x, y: at(x, y) in mk) if c["bbox"][1] < 100]
    strict = [c for c in allc if c["bbox"][1] > 0]
    print("   %-10s 仅y0<100=%d・再加y0>0=%d・差=%d・被剔者=%s" % (
        nm, len(allc), len(strict), len(allc) - len(strict),
        [str(c["bbox"]) + " n=" + str(c["n"]) for c in allc if c["bbox"][1] == 0]))

print("\nDONE r135")
