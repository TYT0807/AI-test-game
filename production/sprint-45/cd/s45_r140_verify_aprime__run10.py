# -*- coding: utf-8 -*-
# r140：阶段 A′ 独立核验（它的三枚新件＋尺面原文＋我自己重算 box 读数）
import io, os, re, zlib, struct, hashlib, collections, datetime

ROOT = r"D:/Create/Game/test-1"
T = os.path.join(ROOT, "_tools")


def ident(rel):
    p = os.path.join(ROOT, rel.replace("/", os.sep))
    if not os.path.exists(p):
        return None
    b = io.open(p, "rb").read()
    t = b.decode("utf-8", "replace")
    mt = datetime.datetime.fromtimestamp(os.stat(p).st_mtime).strftime("%m-%d %H:%M:%S")
    return dict(p=p, md5=hashlib.md5(b).hexdigest()[:8], n=len(b), lf=t.count("\n"),
                cr=t.count("\r"), mt=mt, t=t)


print("==== 1 它交来的三枚件（磁盘现读）====")
for rel in ("_tools/s45v6_a_prime_v8.py", "_tools/s45v6_a_prime_v8_run2.log",
            "_tools/s45v6_v8_baseline.json", "_tools/s45v6_a_prime_v8_run1.log"):
    d = ident(rel)
    if d is None:
        print("   %-42s MISSING" % rel)
    else:
        print("   %-42s %s /%d B /LF %d /CR %d /mtime %s" % (rel, d["md5"], d["n"], d["lf"], d["cr"], d["mt"]))

print("\n==== 2 被量件与产物（红线核查）====")
for rel in ("resources/texture/generated/cellar_bg.png",
            "production/sprint-45/scene/cellar_bg_p2_v1.png",
            "production/sprint-45/scene", "resources/texture/generated/hero128_atlas.png",
            "production/sprint-21/SPR21-FROZEN.md5", "AGENTS.md"):
    d = ident(rel)
    if d is None:
        print("   %-56s 不存在" % rel)
    else:
        print("   %-56s %s /%d B /mtime %s" % (rel, d["md5"], d["n"], d["mt"]))

print("\n==== 3 它的尺面原文（关键词逐条命中）====")
k = ident("_tools/s45v6_a_prime_v8.py")
if k:
    src = k["t"]
    pats = [u"0.299R+0.587G+0.114B", u"0.299", u"0.587", u"0.114", u"0.117",
            u"139", u"80", u"180", u"120", u"17.0531", u"0.01", u"17.0631",
            u"subset", u"<= bound", u"equality", u"components", u"bbox", u"max(", u"PIL", u"Image.open"]
    for pt in pats:
        print("   %-18s 命中 %d" % (pt, src.count(pt)))
    print("   ---- 关键行现读 ----")
    for i, l in enumerate(src.split("\n")):
        if re.search(r"(BOUND|bound|CORE|BOX|box\s*=|17\.05|subset|verdict|colors|<=)", l) and not l.strip().startswith("#"):
            print("   :%d %s" % (i + 1, l.strip()[:150]))

print("\n==== 4 它的日志（V8 判定行＋manifest＋XCHECK）====")
lg = ident("_tools/s45v6_a_prime_v8_run2.log")
if lg:
    for l in lg["t"].split("\n"):
        if re.search(r"(V8|XCHECK|MANIFEST|verdict|CMD|CWD|ENV|EXIT|domain|CELL|WEB|CHAIN)", l, re.I):
            print("   %s" % l.strip()[:170])

print("\n==== 5 它自己的 json 原文 ====")
js = ident("_tools/s45v6_v8_baseline.json")
if js:
    print("   " + js["t"].replace("\n", " ⏎ ")[:700])

# ══════════ 六、我自己的刀重算（⛔ 复用它任何一行代码）
print("\n==== 6 我独立重算 DOOR_CORE（stdlib 解码・闭区间）====")
p = os.path.join(ROOT, r"resources/texture/generated/cellar_bg.png")
d = io.open(p, "rb").read()
i, plte, idat = 8, b"", b""
while i < len(d):
    ln = struct.unpack(">I", d[i:i + 4])[0]
    ty = d[i + 4:i + 8]
    da = d[i + 8:i + 8 + ln]
    if ty == b"IHDR":
        W, H, BD, CT = struct.unpack(">IIBB", da[:10])
    if ty == b"PLTE":
        plte = da
    if ty == b"IDAT":
        idat += da
    i += 12 + ln
raw = zlib.decompress(idat)
stride = W
rows, pos, prev = [], 0, [0] * stride
for _ in range(H):
    f = raw[pos]; pos += 1
    line = bytearray(raw[pos:pos + stride]); pos += stride
    if f == 1:
        for x in range(1, stride):
            line[x] = (line[x] + line[x - 1]) & 255
    elif f == 2:
        for x in range(stride):
            line[x] = (line[x] + prev[x]) & 255
    elif f == 3:
        for x in range(stride):
            a = line[x - 1] if x >= 1 else 0
            line[x] = (line[x] + ((a + prev[x]) >> 1)) & 255
    elif f == 4:
        for x in range(stride):
            a = line[x - 1] if x >= 1 else 0
            b0, c0 = prev[x], (prev[x - 1] if x >= 1 else 0)
            pp = a + b0 - c0
            pa, pb, pc = abs(pp - a), abs(pp - b0), abs(pp - c0)
            pr = a if (pa <= pb and pa <= pc) else (b0 if pb <= pc else c0)
            line[x] = (line[x] + pr) & 255
    rows.append(list(line)); prev = line
PAL = {q: (plte[3 * q], plte[3 * q + 1], plte[3 * q + 2]) for q in range(len(plte) // 3)}
def hx(q):
    return "#%02X%02X%02X" % PAL[q]
def lum(q):
    return 0.299 * PAL[q][0] + 0.587 * PAL[q][1] + 0.114 * PAL[q][2]
BOX = (139, 80, 180, 120)
area = (BOX[2] - BOX[0] + 1) * (BOX[3] - BOX[1] + 1)
tot, hist = 0, collections.Counter()
for y in range(BOX[1], BOX[3] + 1):
    for x in range(BOX[0], BOX[2] + 1):
        q = rows[y][x]
        tot += lum(q); hist[q] += 1
mean = tot / area
dark2 = {q for q in PAL if hx(q) in ("#131011", "#1B1617")}
print("   box=%s 闭区间・面积=%d・均值=%.4f・与 17.0531 差=%.6f" % (str(BOX), area, mean, abs(mean - 17.0531)))
print("   色集=%s" % "・".join("%s x%d" % (hx(q), n) for q, n in hist.most_common()))
print("   色集 ⊆ 最暗两支 = %s" % (set(hist) <= dark2))
print("   界=17.0531+0.01=17.0631・均值<=界 = %s" % (mean <= 17.0531 + 0.01 + 1e-9))
st = 0
for q in hist:
    if hx(q) == "#131011":
        a13 = q
    if hx(q) == "#1B1617":
        a1b = q
step = lum(a1b) - lum(a13)
print("   单像素提亮抬均值=%.6f・Δ=0.01 可抓 %.2f 枚（取整 %d）" % (step / area, 0.01 * area / step, int(0.01 * area / step)))
print("   PIL 侧对照（第二腿）：")
try:
    from PIL import Image
    import numpy  # noqa
    im = Image.open(p).convert("P")
    pal = im.getpalette()
    ii = 0
    s = 0
    n = 0
    for y in range(BOX[1], BOX[3] + 1):
        for x in range(BOX[0], BOX[2] + 1):
            q = im.getpixel((x, y))
            s += 0.299 * pal[3 * q] + 0.587 * pal[3 * q + 1] + 0.114 * pal[3 * q + 2]
            n += 1
    print("      PIL 面积=%d・均值=%.4f・与 stdlib 全等=%s" % (n, s / n, abs(s / n - mean) < 1e-9))
except Exception as e:
    print("      PIL 腿跳过：%s" % e)

print("\n==== 7 G7 两枚 CSV 现读（dup_kind 到底在不在）====")
for rel in ("_tools/s45v5_G7_tree.csv", "_tools/s45v5_G7_slots.csv"):
    dd = ident(rel)
    if dd is None:
        print("   %s 不存在" % rel)
        continue
    hdr = dd["t"].split("\n")[0]
    cols = hdr.split(",")
    tru = sum(1 for l in dd["t"].split("\n")[1:] if len(l.split(",")) == len(cols) and l.split(",")[cols.index("pixel_same_as_prev")] == "true") if "pixel_same_as_prev" in cols else -1
    print("   %s %s /%d B・列数=%d・dup_kind 在列=%s・pixel_same_as_prev=true 行数=%d" % (
        rel, dd["md5"], dd["n"], len(cols), "dup_kind" in cols, tru))
print("DONE r140")
