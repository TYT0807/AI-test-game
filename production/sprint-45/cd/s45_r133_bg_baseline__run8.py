# -*- coding: utf-8 -*-
# r133：主理人自己现算 cellar_bg 基准件（灯／门洞／蛛网／许可域／V8）＋新 G7 表像素列互证＋孤儿格＋死指针＋写账抽验
import io, os, re, csv, json, hashlib, collections, glob

ROOT = r"D:/Create/Game/test-1"
BG = os.path.join(ROOT, "resources/texture/generated/cellar_bg.png")
BT = chr(96)


def lum601(rgb):
    return 0.299 * rgb[0] + 0.587 * rgb[1] + 0.114 * rgb[2]


def ident(p):
    b = io.open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


from PIL import Image
im = Image.open(BG).convert("RGBA")
W, H = im.size
px = list(im.getdata())
print("== 0 基准件 %s /%d B・%dx%d ==" % (ident(BG)[0], ident(BG)[1], W, H))
op = [(x, y, px[y * W + x][:3]) for y in range(H) for x in range(W) if px[y * W + x][3] > 0]
bycol = collections.Counter(p for _, _, p in op)
print("   不透明像素=%d／总 %d・alpha 值集=%s・半透=%d" % (
    len(op), W * H, sorted({q[3] for q in px}), sum(1 for q in px if 0 < q[3] < 255)))
for p, n in sorted(bycol.items(), key=lambda z: -lum601(z[0])):
    print("     #%02X%02X%02X lum=%7.2f n=%d" % (p[0], p[1], p[2], lum601(p), n))
lums = sorted(lum601(p) for _, _, p in op)
p05 = lums[int(0.05 * len(lums))]
print("   全图 p05 lum=%.4f・全图均值=%.4f" % (p05, sum(lums) / len(lums)))
dark = [p for p in bycol if lum601(p) == min(lum601(q) for q in bycol)]
print("   最暗支=#%02X%02X%02X lum=%.4f・该支像素均值=%.4f n=%d" % (
    dark[0][0], dark[0][1], dark[0][2], lum601(dark[0]), lum601(dark[0]), bycol[dark[0]]))


def comps(maskfn, nmin=20):
    seen = [[False] * W for _ in range(H)]
    out = []
    for y in range(H):
        for x in range(W):
            if seen[y][x] or not maskfn(x, y):
                continue
            st = [(x, y)]; seen[y][x] = True; pts = []
            while st:
                cx, cy = st.pop(); pts.append((cx, cy))
                for dx in (-1, 0, 1):
                    for dy in (-1, 0, 1):
                        nx, ny = cx + dx, cy + dy
                        if 0 <= nx < W and 0 <= ny < H and not seen[ny][nx] and maskfn(nx, ny):
                            seen[ny][nx] = True; st.append((nx, ny))
            if len(pts) >= nmin:
                xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
                out.append(dict(n=len(pts), bbox=(min(xs), min(ys), max(xs), max(ys)),
                                cx=sum(xs) / len(xs), cy=sum(ys) / len(ys), pts=pts))
    return out


def at(x, y):
    return px[y * W + x][:3]


def hx(c):
    return "#%02X%02X%02X" % c


LAMP = {(0x60, 0x40, 0x35), (0x6E, 0x59, 0x4B), (0xA5, 0x82, 0x66)}
lc = [c for c in comps(lambda x, y: at(x, y) in LAMP) if c["bbox"][1] < 45]
print("\n== 1 吊灯（mask 三支 ∩ 8conn ∩ n>=20 ∩ y0<45）==")
for c in sorted(lc, key=lambda z: z["cx"]):
    print("   n=%d bbox=%s cx=%.4f cy=%.4f" % (c["n"], str(c["bbox"]), c["cx"], c["cy"]))
print("   块数=%d・cx 和=%.2f・图心应=%.1f・dx=%.2f" % (
    len(lc), sum(c["cx"] for c in lc), (W - 1), sum(c["cx"] for c in lc) - (W - 1)))

DARK1 = (0x13, 0x10, 0x11); DARK2 = (0x1B, 0x16, 0x17)
ca = max(comps(lambda x, y: at(x, y) == DARK1), key=lambda z: z["n"])
print("\n== 2 门洞 ==")
print("   A（最暗支最大块）bbox=%s n=%d・均值=%.4f" % (str(ca["bbox"]), ca["n"],
      sum(lum601(at(x, y)) for x, y in ca["pts"]) / ca["n"]))
bx0, by0, bx1, by1 = ca["bbox"]
sel = [(x, y) for y in range(by0, H) for x in range(bx0, bx1 + 1) if at(x, y) in (DARK1, DARK2)]
print("   B（两支∩x∈A∩y>=A.y0）bbox=%s n=%d・均值=%.4f" % (
    str((min(x for x, y in sel), min(y for x, y in sel), max(x for x, y in sel), max(y for x, y in sel))),
    len(sel), sum(lum601(at(x, y)) for x, y in sel) / len(sel)))
union_all = [p for p in op if p[2] in (DARK1, DARK2)]
print("   无序并集（废掉的第三把）bbox=%s n=%d" % (
    str((min(p[0] for p in union_all), min(p[1] for p in union_all),
         max(p[0] for p in union_all), max(p[1] for p in union_all))), len(union_all)))

print("\n== 3 🔴 我的 V8 在基线上到底红不红（自算・⛔ 采信它的数）==")
core = [(x, y) for y in range(by0 + 10, by1 - 9) for x in range(bx0 + 10, bx1 - 9)]
cm = sum(lum601(at(x, y)) for x, y in core) / len(core)
print("   旧 V8 判据「洞内(A bbox 全体)均值 %.4f ≤ 全图 p05 %.4f」⇒ %s" % (
    sum(lum601(at(x, y)) for x, y in ca["pts"]) / ca["n"], p05,
    "🔴 恒红（我的尺错）" if sum(lum601(at(x, y)) for x, y in ca["pts"]) / ca["n"] > p05 else "绿"))
print("   新口径内核 box=(%d,%d,%d,%d)・n=%d・均值=%.4f・内核色集=%s" % (
    bx0 + 10, by0 + 10, bx1 - 10, by1 - 10, len(core), cm,
    ",".join(sorted(hx(c) for c in {at(x, y) for x, y in core}))))
print("   内核色集 ⊆ {最暗两支}？＝%s" % ({at(x, y) for x, y in core} <= {DARK1, DARK2}))

print("\n== 4 许可域 obj_hits 自证 ==")
WEB = {(0x39, 0x32, 0x2F), (0x33, 0x2A, 0x28)}
web = [c for c in comps(lambda x, y: at(x, y) in WEB) if 0 < c["bbox"][1] < 100]
web8 = [c for c in comps(lambda x, y: at(x, y) == (0x39, 0x32, 0x2F)) if 0 < c["bbox"][1] < 100]
web13 = [c for c in comps(lambda x, y: at(x, y) in (WEB | {(0x2F, 0x28, 0x26)})) if 0 < c["bbox"][1] < 100]
chains = [c for c in comps(lambda x, y: at(x, y) in WEB) if c["bbox"][1] == 0]
print("   蛛网块数：只#39322F=%d・+#332A28=%d（提案）・+#2F2826=%d" % (len(web8), len(web), len(web13)))
print("   吊链（y0==0）：%s" % [str(c["bbox"]) + " n=%d w=%d" % (c["n"], c["bbox"][2] - c["bbox"][0] + 1) for c in chains])
print("   蛛网各块 bbox／宽／高：%s" % " ".join("%s(w%d,h%d,n%d)" % (str(c["bbox"]), c["bbox"][2] - c["bbox"][0] + 1,
      c["bbox"][3] - c["bbox"][1] + 1, c["n"]) for c in sorted(web, key=lambda z: z["bbox"])))
DOMAINS = {"lamp_l": (37, 37, 68, 76), "lamp_r": (252, 37, 283, 76), "door_frame": (127, 68, 192, 161)}
for nm, (x0, y0, x1, y1) in DOMAINS.items():
    hits = []
    for c in sorted(web, key=lambda z: z["bbox"]) + chains + lc:
        ov = not (c["bbox"][2] < x0 or c["bbox"][0] > x1 or c["bbox"][3] < y0 or c["bbox"][1] > y1)
        if ov:
            hits.append(str(c["bbox"]))
    area = (x1 - x0 + 1) * (y1 - y0 + 1)
    print("   %s=%s 面积=%d・撞入物体块=%d %s" % (nm, str((x0, y0, x1, y1)), area, len(hits), hits))
for hw, hh in ((18, 60), (14, 60), (16, 40)):
    for lx in (53, 268):
        x0, x1 = int(lx - hw), int(lx + hw)
        y0, y1 = 37, 37 + hh - 1
        hits = [str(c["bbox"]) for c in web if not (c["bbox"][2] < x0 or c["bbox"][0] > x1 or c["bbox"][3] < y0 or c["bbox"][1] > y1)]
        print("   敏感性 x=%d hw=%d h=%d → 撞蛛网 %d 块 %s" % (lx, hw, hh, len(hits), hits))

print("\n== 5 新 G7 表像素列互证（拓扑同＝可互证・哈希值不同＝口径不同）==")
for rel in ("_tools/s45v5_G7_tree.csv", "production/sprint-45/cd/s45v5_G7_tree__run7.csv"):
    q = os.path.join(ROOT, rel)
    if os.path.exists(q):
        print("   %s・%s /%dB /LF%d" % (rel, ident(q)[0], ident(q)[1], ident(q)[2]))
q = os.path.join(ROOT, "_tools/s45v5_G7_tree.csv")
rows = list(csv.DictReader(io.open(q, encoding='utf-8')))
cols = list(rows[0].keys())
print("   列数=%d・含像素列=%s %s" % (len(cols), "pixel_md5" in cols, "pixel_same_as_prev" in cols))
ntrue = sum(1 for r in rows if r.get("pixel_same_as_prev") == "true")
print("   pixel_same_as_prev=true 行数=%d（它报 5）" % ntrue)
for r in rows:
    if r.get("pixel_same_as_prev") == "true" and r["fam"] == "die":
        print("      %s f%s region=(%s,%s,%s,%s) pixel_md5=%s" % (r["slot"], r["frame_index"],
              r["region_x"], r["region_y"], r["region_w"], r["region_h"], str(r.get("pixel_md5"))[:8]))
ref = {("r" + str(r["grid_row"]) + "c" + str(r["grid_col"])) for r in rows}
allc = {"r%dc%d" % (rr, cc) for rr in range(6) for cc in range(4)}
print("   被引用格=%d・孤儿格=%d・孤儿=%s" % (len(ref), len(allc - ref), sorted(allc - ref)))
# 文件侧拓扑
from PIL import Image as I2
fim = I2.open(os.path.join(ROOT, "resources/texture/hero128_atlas.png")).convert("RGBA")
fw = fim.size[0] // 4
ft = {}
for rr in range(6):
    for cc in range(4):
        ft["r%dc%d" % (rr, cc)] = hashlib.md5(fim.crop((cc * fw, rr * fw, cc * fw + fw, rr * fw + fw)).tobytes()).hexdigest()[:8]
grp = collections.defaultdict(list)
for k, v in ft.items():
    grp[v].append(k)
print("   文件侧：不同像素=%d・重复组=%d %s" % (len(set(ft.values())), sum(1 for v in grp.values() if len(v) > 1),
      " ".join(",".join(sorted(ks)) for ks in grp.values() if len(ks) > 1)))

print("\n== 6 背景两刀单的死指针 ==")
q = os.path.join(ROOT, r"production/sprint-45/SPR45_实施单_编程侧_背景件程序化两刀_v1.md")
t = io.open(q, encoding='utf-8').read()
_i = ident(q)
print("   单身份 %s /%d B /LF%d・命中 cc8f5283=%d・命中 e3c09b57=%d" % (
    _i[0], _i[1], _i[2], t.count("cc8f5283"), t.count("e3c09b57")))
for i, l in enumerate(t.split("\n")):
    if "cc8f5283" in l:
        print("     :%d %s" % (i + 1, l[:180]))

print("\n== 7 写账抽验（只读 jsonl・player.gd 当日写） ==")
base = r"C:/Users/TangUser/.qoder/projects"
files = glob.glob(os.path.join(base, "*", "*.jsonl"))
print("   jsonl 枚数=%d" % len(files))
cnt = collections.Counter(); times = collections.defaultdict(list)
for f in files:
    sid = os.path.basename(f)[:8]
    try:
        for line in io.open(f, encoding='utf-8', errors='replace'):
            if "player.gd" not in line:
                continue
            if '"Edit"' in line or 'edit_file' in line or '"Write"' in line:
                m = re.search(r'"(2026-12-09T[0-9:.]+)Z"', line)
                if m and ("scripts/player.gd" in line or "scripts\\\\player.gd" in line):
                    cnt[sid] += 1
                    times[sid].append(m.group(1)[11:19])
    except Exception as e:
        print("   读失败 " + sid + repr(e))
for sid, n in cnt.most_common(6):
    ts = sorted(times[sid])
    print("   会话 %s・player.gd 写记录=%d・时段 %s–%s" % (sid, n, ts[0], ts[-1]))
print("\nDONE r133")
