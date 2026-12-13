# -*- coding: utf-8 -*-
"""SPR44・S4-丙｜现典背景程序化合规化（裁-546 §六 链路一字不动 ＋ 裁-547 §二 门控改两条）

写域＝production/sprint-44/scene/ 下**只新增**：cellar_bg_s4c_v1.png／cellar_bg_s4c_v1d.png／本件日志。
⛔ 写 resources/　⛔ 覆盖现图　⛔ 动任何在册件　⛔ 扩 65 槽表　⛔ 判收（目视由作者收、G7 实机截图另跑）。

全值同次现读现算・⛔ 手填：信内钉值只作「期望断言」列，实际值一律本程算出。
"""
import hashlib
import io
import json
import math
import os
import struct
import sys
import time
from collections import Counter

sys.stdout.reconfigure(encoding="utf-8", errors="replace", newline="\n")
from PIL import Image

P = r"D:/Create/Game/test-1"
SRC = "resources/texture/generated/cellar_bg.png"
REG = "_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json"
MENU = "scripts/menu.gd"
DOC546 = "production/sprint-44/SPR44_裁定_裁546_作者令先程序化修现图与S4丙实施单及通道闸错域自纠.md"
DOC547 = "production/sprint-44/SPR44_裁定_裁547_作者裁菜单身份与S4丙门控改两条及出图额度评估.md"
OUTD = "production/sprint-44/scene"
SELF = OUTD + "/_probe_s4c_v1.py"
V1 = OUTD + "/cellar_bg_s4c_v1.png"
V1D = OUTD + "/cellar_bg_s4c_v1d.png"
STAMP = time.strftime("%H%M%S", time.localtime())
LOGREL = OUTD + "/logs/_probe_s4c_v1_" + STAMP + ".out.txt"

SLASH = "#3F5B8E"
PIN_HEX = "#0E0B12"
PIN_REF = (14, 11, 18)
CD = 24.0
CAP_TOT, CAP_ROW = 10.0, 25.0
BAND_TOP, BAND_H = 304, 360
RED_CAP, RED_ROW = 864, 0.5
G2_SLOT11 = (96, 64, 53)  # #604035・裁-548 §三-1 子判据那支（半透明带 128 px 的最近邻槽）

AT = time.strftime("%Y-%m-%d %H:%M:%S", time.localtime())
LOG = []


def say(s):
    LOG.append(s)
    print(s)


def live(rel):
    b = io.open(os.path.join(P, rel), "rb").read()
    cr = b.count(b"\r\n")
    return {"md5": hashlib.md5(b).hexdigest(), "b": len(b), "cr": cr,
            "lf": b.count(b"\n") - cr, "mt": time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(os.path.join(P, rel))))}


def idstr(d):
    return d["md5"][:8] + "／" + str(d["b"]) + " B／LF " + str(d["lf"]) + "／CR " + str(d["cr"]) + "・mtime " + d["mt"]


def png_chunks(path):
    raw = io.open(path, "rb").read()
    assert raw[:8] == b"\x89PNG\r\n\x1a\n", "不是 PNG 签名：" + path
    i, out = 8, []
    while i < len(raw):
        ln = struct.unpack(">I", raw[i:i + 4])[0]
        typ = raw[i + 4:i + 8].decode("latin1")
        out.append((typ, ln, raw[i + 8:i + 8 + ln]))
        i += 12 + ln
    return out


def ihdr(path):
    cs = png_chunks(path)
    d = dict((t, v) for (t, n, v) in cs)
    w, h, bd, ct, cm, fl, il = struct.unpack(">IIBBBBB", d["IHDR"])
    return {"W": w, "H": h, "bd": bd, "ct": ct, "cm": cm, "fl": fl, "il": il,
            "chunks": [t for (t, n, v) in cs], "tRNS": "tRNS" in d, "order": ",".join(t for (t, n, v) in cs)}


def dd(a, b):
    return math.sqrt((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2)


def corridor(rgb, ref):
    """W3＝x∈[40%,60%)・y∈[60%, H*304/360)・前景判据 dist(px,ref)>24・线 总≤10%／最差行≤25%"""
    W, H = rgb.size
    px = rgb.load()
    yb = int(round(H * BAND_TOP / float(BAND_H)))
    x0, x1, y0 = int(W * .40), int(W * .60), int(H * .60)
    tot = cnt = 0
    worst, wy = 0.0, None
    for y in range(y0, yb):
        rw = rt = 0
        for x in range(x0, x1):
            rt += 1
            if dd(px[x, y], ref) > CD:
                rw += 1
        tot += rt
        cnt += rw
        if 100.0 * rw / rt > worst:
            worst, wy = 100.0 * rw / rt, y
    return {"bg": ref, "cnt": cnt, "tot": tot, "pct": 100.0 * cnt / tot, "worst": worst, "wy": wy,
            "win": "x" + str(x0) + "-" + str(x1) + "・y" + str(y0) + "-" + str(yb)}


def corridor_adaptive(rgb):
    W, H = rgb.size
    px = rgb.load()
    bg = Counter(px[x, y] for y in range(H) for x in range(W)).most_common(1)[0][0]
    r = corridor(rgb, bg)
    r["bg"] = bg
    return r


def gred_M(rgb):
    """M 尺（裁-539 现读自 裁-542 依赖件）：r>=121 且 r-g>=41 且 r-b>=41"""
    W, H = rgb.size
    px = rgb.load()
    tot = 0
    rows = []
    hist = Counter()
    for y in range(H):
        n = 0
        for x in range(W):
            r, g, b = px[x, y]
            if r >= 121 and r - g >= 41 and r - b >= 41:
                n += 1
                hist[(r, g, b)] += 1
        tot += n
        rows.append((n, y))
    mx = max(rows)
    return {"tot": tot, "pct": 100.0 * tot / (W * H), "mx": mx[0], "my": mx[1],
            "mx_pct": 100.0 * mx[0] / W, "over": sum(1 for n, y in rows if n > RED_ROW * W), "hist": hist}


def rgba_to_rgb_a(img):
    """PIL convert('RGB') 丢弃 alpha（不合成）・与 主理人 v3/v4 口径同"""
    return img.convert("RGBA").convert("RGB")


fails = []


def chk(tag, exp, act):
    ok = (exp == act)
    say("  " + ("✅" if ok else "🔴") + " " + tag + "・期望=" + str(exp) + "・实=" + str(act))
    if not ok:
        fails.append(tag + " 期望 " + str(exp) + "・实 " + str(act))
    return ok


say("# SPR44・S4-丙・现典背景程序化合规化・探针输出")
say("at=" + AT + "・本程 STAMP=" + STAMP)
say("扫描域＝本程只读这 5 枚件（" + SRC + "／" + REG + "／" + MENU + "／" + DOC546 + "／" + DOC547 + "）・扩展名集＝{.png,.json,.gd,.md}・剔集＝无（不做全仓检索）・时刻见上 at=")
say("口径钉：身份＝md5-8／字节／LF／CR・LF＝裸 \\n 数＝count(\\n)-count(\\r\\n)・CR＝\\r\\n 对数（主理人信里「LF 1905／CR 1905」是 CR＝行数的另一种写法・本件按裸 LF 报）・行数一律 count(b\"\\n\")")
say("口径补（裁-548 §三-4）：**凡 .png 皆二进制件・其 LF／CR 两列无意义**（字节流里出现 0x0D／0x0A 纯属巧合）・二进制身份＝md5-8＋字节数＋IHDR 逐字段・LF／CR 只对人读的文本件有判读价值・本件按裁定**⛔ 删字段・只加此句**")
say("Python " + sys.version.split()[0] + "・PIL " + Image.__version__ + "・本体 " + SELF + "＝" + idstr(live(SELF)))
for t in (V1, V1D, LOGREL):
    if not t.startswith(OUTD + "/"):
        say("ABORT・写路径越界（只准落 " + OUTD + "）：" + t)
        sys.exit(1)
say("写域断言＝三枚产出全部在 " + OUTD + "/ 内・resources/／scripts/／scene/ 零写入")
say("")
say("== 步 0・依赖件身份现读（⛔ 抄信内值・信内值只进断言列）")
d_src, d_reg, d_menu, d_546, d_547 = (live(x) for x in (SRC, REG, MENU, DOC546, DOC547))
# 信内钉值（只进断言列・⛔ 当实测值引用）＝(md5-8, 字节)
E_ID = {SRC: ("7f231fad", 2280), REG: ("24020744", 42739), MENU: ("3b07fb70", 46059),
        DOC546: ("5f7c118f", 11545), DOC547: ("1d4a8c16", 4855)}
E_CR = {SRC: None, REG: 1905, MENU: 0, DOC546: 0, DOC547: 0}
# 候选件在册登记身份（＝本程 12:42 那一跑落盘值・也是 裁-548 受文件头钉的值・来源＝现读日志 bb29730b 而非手抄）
E_OUT = {V1: ("c386f9f4", 1526), V1D: ("91657f75", 12469)}
say("  ⚠ 口径：PNG 是二进制件・按字节扫 \\r\\n 会撞出偶然序列（现图实测含 1 处）・故二进制的身份只用 md5＋字节・LF/CR 只对文本件有意义（E_CR 里 None＝跳过）")
for nm, dd_ in ((SRC, d_src), (REG, d_reg), (MENU, d_menu), (DOC546, d_546), (DOC547, d_547)):
    say("  " + nm + "＝" + idstr(dd_))
    if E_CR[nm] is None:
        chk("身份 " + os.path.basename(nm), (E_ID[nm][0], E_ID[nm][1]), (dd_["md5"][:8], dd_["b"]))
    else:
        chk("身份 " + os.path.basename(nm), (E_ID[nm][0], E_ID[nm][1], E_CR[nm]), (dd_["md5"][:8], dd_["b"], dd_["cr"]))
if fails:
    say("ABORT・步 0 身份就对不上信内钉值・⛔ 在移动过的盘上出候选：")
    for f in fails:
        say("  ! " + f)
    io.open(os.path.join(P, LOGREL.replace(".out.txt", "_abort.out.txt")), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
    sys.exit(1)

say("")
say("== 步 1・源图 IHDR 逐字段现解（裁-546 §六-1）")
ih = ihdr(SRC)
say("  IHDR・W=" + str(ih["W"]) + " H=" + str(ih["H"]) + " bd=" + str(ih["bd"]) + " ct=" + str(ih["ct"])
    + " compression=" + str(ih["cm"]) + " filter=" + str(ih["fl"]) + " interlace=" + str(ih["il"])
    + " tRNS=" + str(ih["tRNS"]) + "・块序＝" + ih["order"])
chk("G1 源 IHDR", (320, 180, 8, 6, 0, 0, False), (ih["W"], ih["H"], ih["bd"], ih["ct"], ih["cm"], ih["il"], ih["tRNS"]))

im = Image.open(os.path.join(P, SRC))
say("  PIL 读・mode=" + im.mode + " size=" + str(im.size))
rgba = im.convert("RGBA")
W, H = rgba.size
px = rgba.load()
chk("步 2・已在目标网格（⛔ 任何重采样・NEAREST 未触发）", (320, 180), (W, H))

say("")
say("== 步 3・可用槽集装配（65 → 剔 SLASH → 64）・LEGACY 骨干剔集现证")
reg = json.loads(io.open(os.path.join(P, REG), "rb").read().decode("utf-8-sig"))
allslots = reg["slots"]
al = [s for s in allslots if s["hex"].upper() != SLASH]
alrgb = [tuple(s["rgb"]) for s in al]
alhex = [s["hex"] for s in al]
legacy = [b for b in reg["transitional_backbone"]]
legacy_rgb = [tuple(b["rgb"]) for b in legacy]
inter = [b["hex"] for b in legacy if tuple(b["rgb"]) in alrgb]
say("  slot_count 字段＝" + str(reg["slot_count"]) + "・slots 实枚＝" + str(len(allslots)) + "・SLASH＝" + SLASH
    + "（在 slots 内＝" + str(any(s["hex"].upper() == SLASH for s in allslots)) + "）・可用＝" + str(len(al)))
chk("可用槽枚数", 64, len(al))
say("  transitional_backbone（LEGACY・新资产禁用・裁-196）＝" + str(len(legacy)) + " 枚＝"
    + " ".join(b["hex"] for b in legacy))
say("  🔴 与可用槽集的字面交集＝" + str(len(inter)) + " 枚 ⇒ 8 支 LEGACY 骨干本就不在 65 slots 里・「⛔ 用 LEGACY」由集合定义自动满足（⛔ 我再另剔）・quantize 表也只用这 64 支")
chk("LEGACY 混入可用槽", 0, len(inter))
cache = {}


def near(c):
    if c not in cache:
        best, bi = 1e9, -1
        for i, s in enumerate(alrgb):
            v = dd(c, s)
            if v < best:
                best, bi = v, i
        cache[c] = (bi, best)
    return cache[c]


say("")
say("== 步 4・现典基线复测（裁-546 §二 那一列・差一枚即停手）")
opq = Counter(px[x, y][:3] for y in range(H) for x in range(W) if px[x, y][3] == 255)
aset = sorted({px[x, y][3] for y in range(H) for x in range(W)})
semi = {a: 0 for a in aset if a != 255}
for y in range(H):
    for x in range(W):
        a = px[x, y][3]
        if a != 255:
            semi[a] = semi.get(a, 0) + 1
tot_opq = sum(opq.values())
say("  不透明 px＝" + str(tot_opq) + "・不同不透明色＝" + str(len(opq)) + "・alpha 值集＝" + str(aset)
    + "・非 255 alpha 逐值 px＝" + str(semi))
chk("现典 不透明 px", 57472, tot_opq)
chk("现典 不同色种", 58, len(opq))
chk("现典 半透明 px（a=110）", 128, semi.get(110, 0))
wt = sum(n * near(c)[1] for c, n in opq.items()) / tot_opq
mx = max(near(c)[1] for c in opq)
in0 = sum(1 for c in opq if near(c)[1] == 0)
exact_px = sum(n for c, n in opq.items() if near(c)[1] == 0)
say("  到 64 槽最近距离：像素加权平均＝" + ("%.2f" % wt) + "・最大＝" + ("%.2f" % mx)
    + "・逐值命中表内（d==0）的色种＝" + str(in0) + "/" + str(len(opq))
    + "・表外 px＝" + str(tot_opq - exact_px) + "・exact＝" + ("%.2f%%" % (100.0 * exact_px / tot_opq)))
chk("现典 加权平均色距", "11.96", ("%.2f" % wt))
chk("现典 最大色距", "106.2", ("%.1f" % mx))
chk("现典 表内色种", 0, in0)
chk("现典 exact 命中 px", 0, exact_px)
slotpx = Counter()
for c, n in opq.items():
    slotpx[near(c)[0]] += n
top_i, top_n = slotpx.most_common(1)[0]
say("  58 色并槽后落到 " + str(len(slotpx)) + " 个不同槽・最大一槽＝" + alhex[top_i] + " 吃 " + str(top_n)
    + " px＝" + ("%.1f%%" % (100.0 * top_n / tot_opq)) + "（裁-546 §二 那句 76.2%／43772）")
chk("现典 并槽后落点数", 10, len(slotpx))
say("  ⚠ 口径（新规⑤）：此 10＝**只在 a==255 域**（57 472 px）数的落点数・那 128 个 a=110「待转像素」不在计数域内；"
    "候选 v1 的槽数是在**全 57 600 px** 上数＝11・两值不同系数域・**⛔ 直接相减当结论**（裁-548 §二 归因＝主理人 12-06 预检把前者当后者用了）")
chk("现典 最大槽字面", "#262020", alhex[top_i])
chk("现典 最大槽 px", 43772, top_n)
if fails:
    say("ABORT・现典基线与信内值不符・按「差一枚＝停手报我」即刻收刀・⛔ 自己挪线：")
    for f in fails:
        say("  ! " + f)
    io.open(os.path.join(P, LOGREL.replace(".out.txt", "_abort.out.txt")), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
    sys.exit(1)

a110 = [(x, y, px[x, y]) for y in range(H) for x in range(W) if px[x, y][3] == 110]
xs = [t[0] for t in a110]
ys = sorted({t[1] for t in a110})
rgbset = Counter(t[2][:3] for t in a110)
edge = sum(1 for x, y, _ in a110 if x in (0, W - 1) or y in (0, H - 1))
say("  a=110 那批：枚数＝" + str(len(a110)) + "・RGB 种＝" + str(dict(rgbset)) + "・y 行＝" + str(ys)
    + "・x∈[" + str(min(xs)) + "," + str(max(xs)) + "]・贴图像边＝" + str(edge))
chk("a=110 RGB 唯一", 1, len(rgbset))
chk("a=110 y 行数", 4, len(ys))
chk("a=110 贴边 px", 0, edge)
band_target = near(list(rgbset.keys())[0])[0]
say("  ⇒ 该装饰带 RGB 吸附目标槽＝" + alhex[band_target] + "（本程算）・转 a=255 后与同槽不透明像素同值（裁-546 §六-4・⛔ 转全透）")

src_rgb = rgba_to_rgb_a(im)
g_src_ad, g_src_pin = corridor_adaptive(src_rgb), corridor(src_rgb, PIN_REF)
say("  现典通道 W3・自适配参照＝#" + "%02X%02X%02X" % g_src_ad["bg"] + "：" + str(g_src_ad["cnt"]) + "/" + str(g_src_ad["tot"])
    + "＝" + ("%.1f%%" % g_src_ad["pct"]) + "・最差行 " + ("%.1f%%" % g_src_ad["worst"]) + "（y=" + str(g_src_ad["wy"]) + "）")
say("  现典通道 W3・钉死参照 " + PIN_HEX + "：" + str(g_src_pin["cnt"]) + "/" + str(g_src_pin["tot"])
    + "＝" + ("%.1f%%" % g_src_pin["pct"]) + "・最差行 " + ("%.1f%%" % g_src_pin["worst"]) + "（y=" + str(g_src_pin["wy"]) + "）")
say("  窗口字面＝" + g_src_pin["win"] + "（44 行 × 64 列＝2816）")
chk("正对照（尺上岗）现典自适配 W3", (44, 2816, 1.6, 108), (g_src_ad["cnt"], g_src_ad["tot"], round(g_src_ad["pct"], 1), g_src_ad["wy"]))
chk("正对照（尺上岗）现典钉死 W3", (44, 2816, 1.6, 108), (g_src_pin["cnt"], g_src_pin["tot"], round(g_src_pin["pct"], 1), g_src_pin["wy"]))
gs_src = gred_M(src_rgb)
say("  现典 G-RED M 尺＝" + str(gs_src["tot"]) + " px・最红行 " + str(gs_src["mx"]) + " @y=" + str(gs_src["my"]))
chk("现典 M 尺红 px", 0, gs_src["tot"])
if fails:
    say("ABORT・正对照不破（裁-479②）・尺不上岗・即刻收刀报主理人：")
    for f in fails:
        say("  ! " + f)
    io.open(os.path.join(P, LOGREL.replace(".out.txt", "_abort.out.txt")), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
    sys.exit(1)

say("")
say("== 步 5・候选 v1（严格最近邻吸附・⛔ median-cut・⛔ 自造色・全 a=255）")
for t in (V1, V1D):
    if os.path.exists(os.path.join(P, t)):
        # 裁-548 §三-3 令「改后重跑同一条命令」⇒ 候选位必已被自己上一枚占着。
        # 处置＝⛔ 无条件覆盖・也⛔ 因撞位停刀：先断言**现存枚＝已登记身份**・再重生・步 7 复测落盘枚仍是同一身份
        # ⇒ 这一跑顺带证「同一条命令・候选字节级可复现」。若现存枚不等于登记值＝有第三只手写过・即刻 ABORT 报主理人。
        pin = E_OUT.get(t)
        cur = live(t)
        if pin is None or (cur["md5"][:8], cur["b"]) != pin:
            say("ABORT・候选位已被占且身份≠在册登记值（⛔ 覆盖他人写入・即刻停手报主理人）：" + t
                + "＝" + idstr(cur) + "・登记期望＝" + str(pin))
            io.open(os.path.join(P, LOGREL.replace(".out.txt", "_abort.out.txt")), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
            sys.exit(1)
        say("  候选位已存在＝**在册同一枚**（" + idstr(cur) + "）・本跑按 裁-548 重生成后须仍是此身份（可复现断言）・非第三方写入")
v1 = Image.new("RGBA", (W, H))
p1 = v1.load()
for y in range(H):
    for x in range(W):
        r, g, b, a = px[x, y]
        i, _ = near((r, g, b))
        p1[x, y] = alrgb[i] + (255,)
n255 = sum(1 for y in range(H) for x in range(W) if px[x, y][3] == 255)
say("  逐像素吸附・不透明 " + str(n255) + " 个 a==255 走同一路径・" + str(len(a110)) + " 个 a=110 → a=255・其余 alpha 枚数＝"
    + str(W * H - n255 - len(a110)))
chk("全像素覆盖闭合", W * H, n255 + len(a110))
v1.save(os.path.join(P, V1))
say("  落盘＝" + V1 + "・" + idstr(live(V1)))

say("")
say("== 步 6・候选 v1d（Floyd-Steinberg 抖动对照・同一 64 支表）")
solid = Image.new("RGB", (W, H))
ps = solid.load()
for y in range(H):
    for x in range(W):
        ps[x, y] = px[x, y][:3]
flat = []
for s in alrgb:
    flat += list(s)
pal = Image.new("P", (1, 1))
pal.putpalette(flat + [0] * (768 - 3 * 64))
q = solid.quantize(colors=64, palette=pal, dither=Image.Dither.FLOYDSTEINBERG)
v1d = Image.new("RGBA", (W, H))
pd = v1d.load()
qq = q.convert("RGB").load()
for y in range(H):
    for x in range(W):
        pd[x, y] = qq[x, y] + (255,)
v1d.save(os.path.join(P, V1D))
say("  表＝同 64 支・顺序＝JSON 原序・colors=64・Dither.FLOYDSTEINBERG・alpha 一律 255")
say("  落盘＝" + V1D + "・" + idstr(live(V1D)))

say("")
say("== 步 7・六道门（对**落盘后重新现读**的字节量・⛔ 拿内存对象当交付）")
gate_rows = []
for rel in (SRC, V1, V1D):
    drel = live(rel)
    say("  件＝" + rel + "・" + idstr(drel))
    say("    （二进制件・上行 LF／CR 两列无意义・身份＝md5-8＋字节数＋下面的 IHDR 逐字段・裁-548 §三-4）")
    if rel in E_OUT:
        chk("重跑可复现・" + os.path.basename(rel) + " 落盘枚＝在册身份", E_OUT[rel], (drel["md5"][:8], drel["b"]))
    ihx = ihdr(rel)
    img = Image.open(os.path.join(P, rel))
    ar = img.convert("RGBA")
    pa = ar.load()
    avals = sorted({pa[x, y][3] for y in range(H) for x in range(W)})
    opx = Counter(pa[x, y][:3] for y in range(H) for x in range(W) if pa[x, y][3] == 255)
    off_k = sum(1 for c in opx if c not in alrgb)
    off_px = sum(n for c, n in opx.items() if c not in alrgb)
    n_in = sum(n for c, n in opx.items() if c in alrgb)
    semi_px = sum(1 for y in range(H) for x in range(W) if pa[x, y][3] not in (255,))
    zero_px = sum(1 for y in range(H) for x in range(W) if pa[x, y][3] == 0)
    rgbs = ar.convert("RGB")
    ad, pin = corridor_adaptive(rgbs), corridor(rgbs, PIN_REF)
    gm = gred_M(rgbs)
    say("    G1 IHDR・" + str(ihx["W"]) + "×" + str(ihx["H"]) + "・bd" + str(ihx["bd"]) + "・ct" + str(ihx["ct"])
        + "・inter" + str(ihx["il"]) + "・tRNS=" + str(ihx["tRNS"]) + "・块序＝" + ihx["order"])
    if rel != SRC:
        chk("G1 " + os.path.basename(rel), (320, 180, 8, 6, 0, False),
            (ihx["W"], ihx["H"], ihx["bd"], ihx["ct"], ihx["il"], ihx["tRNS"]))
    say("    G2 ③・表外色种＝" + str(off_k) + "・表外 px＝" + str(off_px) + "・exact＝"
        + ("%.2f%%" % (100.0 * n_in / max(1, sum(opx.values())))) + "・实到槽＝" + str(len(set(c for c in opx)))
        + "・不同色种＝" + str(len(opx)) + "・总 px＝" + str(sum(opx.values())))
    if rel != SRC:
        chk("G2 " + os.path.basename(rel) + " 表外", (0, 0), (off_k, off_px))
        if rel == V1:
            # 裁-548 §三-1・基准由 10 改 **11**（归因＝主理人 12-06 预检的计数域只走 a==255・把 128 个待转像素剔在基准外）
            # ⛔ 改实现・⛔ 挪线・只改这一格期望值・并加那条**可证伪子判据**：第 11 支必须＝#604035・枚数必须＝128
            chk("G2 v1 实到槽（裁-548 基准 10→11）", 11, len(opx))
            band = opx.get(G2_SLOT11, 0)
            chk("G2 v1 第 11 支＝#604035・枚数＝128（裁-548 §三-1 子判据）", ("#604035", 128),
                (alhex[alrgb.index(G2_SLOT11)] if G2_SLOT11 in alrgb else "表外", band))
            say("    v1 逐槽分布＝" + "／".join(alhex[alrgb.index(c)] + "×" + str(n) for c, n in opx.most_common())
                + "・（半透明带那 128 px 的 RGB＝(90,70,30)・到 #604035 d=24.5 vs 到 #7A4C3D d=44.9 ⇒ 最近邻必落）")
        else:
            say("    （v1d・抖动件・实到槽 " + str(len(opx)) + " 支＝允许多于 10・判据只看表外须 0）")
    say("    G3 ④・alpha 值集＝" + str(avals) + "・半透明 px＝" + str(semi_px) + "・a==0 px＝" + str(zero_px))
    if rel != SRC:
        chk("G3 " + os.path.basename(rel) + " alpha", ([255], 0, 0), (avals, semi_px, zero_px))
    say("    G4 通道（裁-547 §二・只报数・⛔ 判据）・自适配参照＝#" + "%02X%02X%02X" % ad["bg"] + "："
        + ("%.1f%%" % ad["pct"]) + "（" + str(ad["cnt"]) + "/" + str(ad["tot"]) + "）・最差行 " + ("%.1f%%" % ad["worst"])
        + "（y=" + str(ad["wy"]) + "）‖ 钉死参照 " + PIN_HEX + "：" + ("%.1f%%" % pin["pct"])
        + "（" + str(pin["cnt"]) + "/" + str(pin["tot"]) + "）・最差行 " + ("%.1f%%" % pin["worst"]) + "（y=" + str(pin["wy"]) + "）")
    say("    G5 G-RED M 尺・红＝" + str(gm["tot"]) + " px＝" + ("%.2f%%" % gm["pct"]) + " 幅・最红一行 "
        + str(gm["mx"]) + " px @y=" + str(gm["my"]) + "＝" + ("%.1f%%" % gm["mx_pct"]) + " 行宽・超 50% 行宽的行＝" + str(gm["over"]))
    if rel != SRC:
        if rel == V1:
            chk("G5 v1（裁-546 预期）", (192, 24, 0, 7.5), (gm["tot"], gm["mx"], gm["over"], round(gm["mx_pct"], 1)))
            say("    （G4 按 裁-547 §二＝**只报数**・⛔ 计入判据・⛔ 因该读数红停刀・上面两把各带自身参照色字面；正对照「现典＝44/2816＝1.6%」已在步 4 断过・那是尺上岗条件、不是候选的生死判）")
        else:
            chk("G5 v1d 只判线（≤864・无行超 50% 行宽）", True, gm["tot"] <= RED_CAP and gm["over"] == 0)
        if gm["tot"]:
            say("    ↳ 红像素来源槽：" + "、".join("#%02X%02X%02X×%d" % (c[0], c[1], c[2], n) for c, n in gm["hist"].most_common(4)))
        gate_rows.append((os.path.basename(rel), ihx, off_k, off_px, len(opx), avals, semi_px, pin, ad, gm))

say("  G6 现网未动（写完后现读）・" + SRC + "＝" + idstr(live(SRC)) + "・" + MENU + "＝" + idstr(live(MENU)))
d_src2, d_menu2 = live(SRC), live(MENU)
chk("G6 现图未动", ("7f231fad", 2280), (d_src2["md5"][:8], d_src2["b"]))
chk("G6 menu.gd 未动", ("3b07fb70", 46059, 1101, 0), (d_menu2["md5"][:8], d_menu2["b"], d_menu2["lf"], d_menu2["cr"]))

say("")
say("== 附・64 支可用槽里「分离即红」的自带红槽（登记用・⛔ 据此改闸）")
selfred = [s for s in al if (s["rgb"][0] >= 121 and s["rgb"][0] - s["rgb"][1] >= 41 and s["rgb"][0] - s["rgb"][2] >= 41)]
byfam = Counter(s["fam"].split()[0] for s in selfred)
say("  枚数＝" + str(len(selfred)) + "・家族计数＝" + str(dict(byfam)) + "・字面＝" + " ".join(s["hex"] for s in selfred))
say("  ⚖ 与 裁-546 §六 那句「B 朱砂 7／C 暖木 5＝12 支」比对：本程现算 M 尺口径＝" + str(len(selfred)) + " 支（若不等＝两把尺的判据差・照实报・⛔ 挪线）")

say("")
say("== 断言汇总")
say("  失败项枚数＝" + str(len(fails)))
for f in fails:
    say("  ! " + f)
say("  VERDICT＝" + ("S4C_OK" if not fails else "S4C_RED_BASELINE_MISMATCH（停手报主理人・⛔ 自己挪线）"))
import re as _re
_bad = [i + 1 for i, s in enumerate(LOG) if _re.search(r"%[sdfg]\b|\{\}", s)]
if _bad:
    say("ABORT・未渲染格式串 行＝" + str(_bad[:6]))
    LOG.append("ABORT・未渲染格式串 行＝" + str(_bad[:6]))
    LOG.append("VERDICT＝S4C_RED_FORMAT_LEAK")
    io.open(os.path.join(P, LOGREL.replace(".out.txt", "_abort.out.txt")), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
    sys.exit(1)
body = "\n".join(LOG) + "\n"
io.open(os.path.join(P, LOGREL), "w", encoding="utf-8", newline="\n").write(body)
hl = live(LOGREL)
say("  日志＝" + LOGREL + "・" + idstr(hl) + "・行数 count(\\n)＝" + str(body.count("\n")))
print("")
print("LOGREL=" + LOGREL)
print("VERDICT=" + ("S4C_OK" if not fails else "S4C_RED"))
