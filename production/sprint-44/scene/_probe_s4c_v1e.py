# -*- coding: utf-8 -*-
"""SPR44・S4-丙｜v1e（⛔ 朱砂族・52 支可用槽）＋ v1 通道参照改钉 ＋ 40 支集出表复算
依据＝12:46 信 §二（新规②：场景／背景类可用槽集⛔ 含 B 朱砂族・槽集来源＝现读 project_baseline_v3.json 的 slots・⛔ 用文档转抄的表）
写域＝production/sprint-44/scene/ 新增 cellar_bg_s4c_v1e.png ＋ 本件日志・⛔ 动 v1／v1d・⛔ 写 resources/
本件不进门控表（另记另收）・G-RED 这里是**算分**的（v1e 的准入）、通道仍只报数。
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
V1 = "production/sprint-44/scene/cellar_bg_s4c_v1.png"
V1E = "production/sprint-44/scene/cellar_bg_s4c_v1e.png"
SELF = "production/sprint-44/scene/_probe_s4c_v1e.py"
SLASH = "#3F5B8E"
REF_DARK = (14, 11, 18)      # #0E0B12・现图原四色之一・⛔ 在表内
REF_TABLE = (17, 12, 14)     # #110C0E・现图暗部在表内的最近槽
BAND_TOP, BAND_H = 304, 360
CD = 24.0
AT = time.strftime("%Y-%m-%d %H:%M:%S", time.localtime())
STAMP = time.strftime("%H%M%S", time.localtime())
LOGREL = "production/sprint-44/scene/logs/_probe_s4c_v1e_" + STAMP + ".out.txt"
LOG = []
fails = []


def say(s):
    LOG.append(s)
    print(s)


def live(rel):
    b = io.open(os.path.join(P, rel), "rb").read()
    cr = b.count(b"\r\n")
    return (hashlib.md5(b).hexdigest()[:8], len(b), b.count(b"\n") - cr, cr,
            time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(os.path.join(P, rel)))))


def idstr(t):
    return t[0] + "／" + str(t[1]) + " B／LF " + str(t[2]) + "／CR " + str(t[3]) + "・mtime " + t[4]


def dd(a, b):
    return math.sqrt((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2)


def corridor(rgb, ref):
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
    return cnt, tot, 100.0 * cnt / tot, worst, wy


def corridor_adaptive(rgb):
    W, H = rgb.size
    px = rgb.load()
    bg = Counter(px[x, y] for y in range(H) for x in range(W)).most_common(1)[0][0]
    r = corridor(rgb, bg)
    return (bg,) + r


def gred_M(rgb):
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
    return tot, mx[0], mx[1], 100.0 * mx[0] / W, sum(1 for n, y in rows if n > 0.5 * W), hist


say("# SPR44・S4-丙・v1e（⛔ B 朱砂族 52 支）＋ 通道参照改钉・探针输出")
say("at=" + AT + "・扫描域＝本程只读 3 枚（" + SRC + "／" + REG + "／" + V1 + "）・扩展名集＝{.png,.json}・剔集＝无（不做全仓检索）・时刻＝上 at")
say("口径钉：尺名＝d（欧氏 RGB）・⛔ 写作 ΔE（ΔE＝CIE76 Lab・是另一把尺・两把不可互代）")
say("本体 " + SELF + "＝" + idstr(live(SELF)))
h_src, n_src = live(SRC)[:2]
h_reg, n_reg = live(REG)[:2]
h_v1, n_v1 = live(V1)[:2]
say("现读身份・" + SRC + "＝" + h_src + "／" + str(n_src) + "・" + REG + "＝" + h_reg + "／" + str(n_reg)
    + "（信内钉 24020744／42739）・" + V1 + "＝" + h_v1 + "／" + str(n_v1))
if (h_reg, n_reg) != ("24020744", 42739):
    say("ABORT・色板正本与信内钉不符・⛔ 在移动过的表上算槽集")
    io.open(os.path.join(P, LOGREL), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
    sys.exit(1)

reg = json.loads(io.open(os.path.join(P, REG), "rb").read().decode("utf-8-sig"))
avail = [s for s in reg["slots"] if s["hex"].upper() != SLASH]
availH = [s["hex"].upper() for s in avail]


def isred(s):
    r, g, b = s["rgb"]
    return r >= 121 and r - g >= 41 and r - b >= 41


selfred = [s for s in avail if isred(s)]
bfam = [s for s in avail if s["fam"].split()[0] == "B"]
set52 = [s for s in avail if not isred(s)]
set40 = [s for s in avail if s["fam"].split()[0] != "B"]
h52 = set(s["hex"].upper() for s in set52)
h40 = set(s["hex"].upper() for s in set40)
say("")
say("== 步 1・槽集现读推导（⛔ 抄文档转抄表）")
say("  slots 实枚＝" + str(len(reg["slots"])) + "・剔 SLASH " + SLASH + " 后可用＝" + str(len(avail)))
say("  M 尺（r>=121 且 r-g>=41 且 r-b>=41）自红支＝" + str(len(selfred)) + "・族计数＝"
    + str(dict(Counter(s["fam"].split()[0] for s in selfred))) + "・字面＝" + " ".join(s["hex"] for s in selfred))
say("  ⇒ 52 支集＝64 − 自红 " + str(len(selfred)) + " ＝ " + str(len(set52)) + " 支（信内钉 52・相符＝"
    + str(len(set52) == 52) + "）")
say("  对照另一刀：fam 首字＝B 的族计数＝" + str(len(bfam)) + " 支（信里 §二-1 说盘上「B 朱砂族」枚数与文档 40 不符）・剔全族后＝"
    + str(len(set40)) + " 支")
say("  52 支的族计数＝" + str(dict(Counter(s["fam"].split()[0] for s in set52)))
    + "・⚠ 信里写「A9・D8・C25・E10」＝本程按 slots[].fam 首字读不到 E 族（fam 只有 A/B/C/D 四族）・照实报")
if os.path.exists(os.path.join(P, V1E)):
    say("ABORT・v1e 位已占（⛔ 覆盖自己已报出去的身份）：" + V1E + "＝" + idstr(live(V1E)))
    io.open(os.path.join(P, LOGREL), "w", encoding="utf-8", newline="\n").write("\n".join(LOG) + "\n")
    sys.exit(1)

rgba = Image.open(os.path.join(P, SRC)).convert("RGBA")
W, H = rgba.size
px = rgba.load()
opq = Counter(px[x, y][:3] for y in range(H) for x in range(W) if px[x, y][3] == 255)
band = Counter(px[x, y][:3] for y in range(H) for x in range(W) if px[x, y][3] == 110)
tot_opq = sum(opq.values())
say("")
say("== 步 2・源图基线复现（⛔ 抄上一步的读数・这里重新现读）・不透明 px＝" + str(tot_opq)
    + "・不同色＝" + str(len(opq)) + "・a=110 那批＝" + str(sum(band.values())) + " px／" + str(len(band)) + " 色")


def mk_snap(pool):
    rgb_pool = [tuple(s["rgb"]) for s in pool]
    hex_pool = [s["hex"] for s in pool]
    cache = {}

    def near(c):
        if c not in cache:
            best, bi = 1e9, -1
            for i, s in enumerate(rgb_pool):
                v = dd(c, s)
                if v < best:
                    best, bi = v, i
            cache[c] = (bi, best)
        return cache[c]
    return rgb_pool, hex_pool, near


rgb52, hex52, near52 = mk_snap(set52)
rgb64, hex64, near64 = mk_snap(avail)
rgb40, hex40, near40 = mk_snap(set40)

say("  64 支吸附复核：d 加权＝" + ("%.2f" % (sum(n * near64(c)[1] for c, n in opq.items()) / tot_opq))
    + "・最大＝" + ("%.2f" % max(near64(c)[1] for c in opq)) + "・落点数＝" + str(len({near64(c)[0] for c in opq})))
d52w = sum(n * near52(c)[1] for c, n in opq.items()) / tot_opq
d52m = max(near52(c)[1] for c in opq)
n52 = len({near52(c)[0] for c in opq})
say("  52 支吸附（本程）：d 加权＝" + ("%.2f" % d52w) + "・最大＝" + ("%.2f" % d52m) + "・落点数＝" + str(n52)
    + " 支・⛔ 与信内 27.0／69.9／11 混同（那是文档转抄表算的另一件）")

off40 = []
for c, n in opq.items():
    i, dist = near40(c)
    if dist > 0 and c not in rgb40:
        pass
for c, n in list(opq.items()) + list(band.items()):
    if c not in rgb40:
        off40.append((c, n))
px40 = sum(n for c, n in off40)
say("  🔴 40 支集（fam⛔ B）出表复算：源图不透明＋半透明里**不在 40 支字面集内**的色种＝" + str(len(off40))
    + "・px＝" + str(px40) + "・占比＝" + ("%.2f%%" % (100.0 * px40 / (tot_opq + sum(band.values()))))
    + "（信里钉 1204 px・美术侧转抄 232・本程现算见左）")

say("")
say("== 步 3・v1e 落盘（严格最近邻吸附到 52 支・128 个 a=110 转 a=255・⛔ median-cut・⛔ 自造色）")
v1e = Image.new("RGBA", (W, H))
pe = v1e.load()
for y in range(H):
    for x in range(W):
        r, g, b, a = px[x, y]
        i, _ = near52((r, g, b))
        pe[x, y] = rgb52[i] + (255,)
v1e.save(os.path.join(P, V1E))
say("  落盘＝" + V1E + "・" + idstr(live(V1E)))


def png_ihdr(rel):
    raw = io.open(os.path.join(P, rel), "rb").read()
    i, cs = 8, []
    while i < len(raw):
        ln = struct.unpack(">I", raw[i:i + 4])[0]
        cs.append(raw[i + 4:i + 8].decode("latin1"))
        i += 12 + ln
    w, h, bd, ct, cm, fl, il = struct.unpack(">IIBBBBB", raw[16:29])
    return w, h, bd, ct, il, "tRNS" in cs, ",".join(cs)


say("")
say("== 步 4・v1e 三门（算分）・通道（只报数）・身份（现读落盘字节）")
w, h, bd, ct, il, trns, order = png_ihdr(V1E)
say("  G1 IHDR・" + str(w) + "×" + str(h) + "・bd" + str(bd) + "・ct" + str(ct) + "・inter" + str(il) + "・tRNS=" + str(trns) + "・块序＝" + order)
if (w, h, bd, ct, il, trns) != (320, 180, 8, 6, 0, False):
    fails.append("G1 v1e IHDR")
ar = Image.open(os.path.join(P, V1E)).convert("RGBA")
pa = ar.load()
land = Counter(pa[x, y][:3] for y in range(H) for x in range(W))
avals = sorted({pa[x, y][3] for y in range(H) for x in range(W)})
off_k = sum(1 for c in land if c not in rgb52)
off_px = sum(n for c, n in land.items() if c not in rgb52)
say("  G2 ③・表外色种＝" + str(off_k) + "・表外 px＝" + str(off_px) + "・exact＝"
    + ("%.2f%%" % (100.0 * (sum(land.values()) - off_px) / sum(land.values()))) + "・实到槽＝" + str(len(land)) + " 支")
if (off_k, off_px) != (0, 0) or len(land) > 52:
    fails.append("G2 v1e 表外／实到槽")
say("  G3 ④・alpha 值集＝" + str(avals) + "・半透明 px＝" + str(sum(1 for y in range(H) for x in range(W) if pa[x, y][3] != 255)))
if avals != [255]:
    fails.append("G3 v1e alpha")
rgbs = ar.convert("RGB")
tot_r, mx_r, my_r, mxp_r, over_r, hist_r = gred_M(rgbs)
say("  G5 G-RED（v1e 算分）・红＝" + str(tot_r) + " px・最红一行 " + str(mx_r) + " @y=" + str(my_r)
    + "＝" + ("%.1f%%" % mxp_r) + " 行宽・超 50% 行宽的行＝" + str(over_r) + "・线 ≤864 且 无行超 50%")
if tot_r > 864 or over_r:
    fails.append("G5 v1e")
say("  ↳ 来源槽：" + ("无红像素" if not hist_r else "、".join("#%02X%02X%02X×%d" % (c[0], c[1], c[2], n) for c, n in hist_r.most_common(4))))
say("  ↳ 52 支里 M 尺自红支＝" + str(sum(1 for s in set52 if isred(s))) + " 支・⛔ 零 ⇒ v1e 的红只能为 0 是集合性质、不是运气")
say("  前 5 大落点：" + "・".join("#%02X%02X%02X×%d（%.2f%%）" % (c[0], c[1], c[2], n, 100.0 * n / sum(land.values())) for c, n in land.most_common(5)))
for rel, lbl in ((SRC, "源图"), (V1, "v1（64 支）"), (V1E, "v1e（52 支）")):
    img = Image.open(os.path.join(P, rel)).convert("RGBA").convert("RGB")
    ad = corridor_adaptive(img)
    p0 = corridor(img, REF_DARK)
    p1 = corridor(img, REF_TABLE)
    say("  G4 通道・只报数・" + lbl + "：自适配参照＝#" + "%02X%02X%02X" % ad[0] + " " + ("%.1f%%" % ad[3])
        + "（" + str(ad[1]) + "/" + str(ad[2]) + "）・最差行 " + ("%.1f%%" % ad[4]) + "（y=" + str(ad[5]) + "）"
        + " ‖ 钉死 #0E0B12：" + ("%.1f%%" % p0[2]) + "（" + str(p0[0]) + "/" + str(p0[1]) + "）・最差行 " + ("%.1f%%" % p0[3]) + "（y=" + str(p0[4]) + "）"
        + " ‖ 钉死 #110C0E（表内最近・新规②要求改用的那把）：" + ("%.1f%%" % p1[2]) + "（" + str(p1[0]) + "/" + str(p1[1]) + "）・最差行 "
        + ("%.1f%%" % p1[3]) + "（y=" + str(p1[4]) + "）")
say("  参照色字面现读核・#0E0B12＝" + str(REF_DARK) + " 在 65 slots 内＝" + str(REF_DARK in [tuple(s['rgb']) for s in reg['slots']])
    + "・#110C0E＝" + str(REF_TABLE) + " 在可用 64 内＝" + str(REF_TABLE in rgb64)
    + "・后者到前者 d＝" + ("%.2f" % dd(REF_DARK, REF_TABLE)))

say("")
say("== 步 5・现网未动（本程零写入除 v1e＋日志）")
t = live(SRC)
say("  " + SRC + "＝" + idstr(t))
if (t[0], t[1]) != (h_src, n_src) or (t[0], t[1]) != ("7f231fad", 2280):
    fails.append("G6 现图")
t = live("scripts/menu.gd")
say("  " + "scripts/menu.gd" + "＝" + idstr(t))
if (t[0], t[1], t[2], t[3]) != ("3b07fb70", 46059, 1101, 0):
    fails.append("G6 menu.gd")
t = live(V1)
say("  " + V1 + " 复核未被本程动过＝" + str((t[0], t[1]) == (h_v1, n_v1)) + "・" + idstr(t))

say("")
say("== 断言汇总・失败项＝" + str(len(fails)))
for f in fails:
    say("  ! " + f)
say("  VERDICT＝" + ("S4C_V1E_OK" if not fails else "S4C_V1E_RED"))
body = "\n".join(LOG) + "\n"
io.open(os.path.join(P, LOGREL), "w", encoding="utf-8", newline="\n").write(body)
print("")
print("LOGREL=" + LOGREL)
print("VERDICT=" + ("S4C_V1E_OK" if not fails else "S4C_V1E_RED"))
