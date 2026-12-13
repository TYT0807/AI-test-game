# -*- coding: utf-8 -*-
"""_pixdiff_recount_v1.py — 我侧独立复算（⛔ import 美术侧任何件・⛔ 采信其 JSON 常量）
口径＝我 §64.3 定的那道：两批 x8 单枚砖（128×128＝16 格 @8×）・**点采样**折回 16×16＝素材尺 16 px／256 枚・
逐色计数 旧⇄新 差值・门＝单色 |Δ| ≤ 4 且 总覆盖 256/256 不变・色名集合与槽名⛔ 变。
另独立复算 §59.5：基线 v4 在册正主 ⇄ v3 的槽名序列与逐枚 RGB 是否同值。
按 §64.1 新章法：每处「窗＋折后枚数」都同时印纸幅与折后行列数。
"""
import collections
import hashlib
import io
import json
import os

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, u"..", u"..", u"..", u".."))
OLD = os.path.join(ROOT, u"_tools", u"spr47_art", u"trials_s47_floor_route_a_v1", u"png")
NEW = os.path.join(ROOT, u"_tools", u"spr47_art", u"trials_s47_floor_route_a_v2", u"png")
PAL = os.path.join(ROOT, u"_tools", u"spr42_gemini_inbox", u"_palette")
P = u"PIXRC|"
TIERS = [(u"b", u"tile_v3_b_x8.png", u"tile_rr1_b_x8.png"),
         (u"c", u"tile_v3_c_x8.png", u"tile_rr1_c_x8.png"),
         (u"d", u"tile_v3_d_x8.png", u"tile_rr1_d_x8.png")]
# 我 §64.3 明引的 10 枚配对（tier, rgb, 旧, 新）
CITED = [(u"b", (140, 113, 92), 5, 2), (u"b", (190, 150, 123), 14, 16),
         (u"b", (208, 173, 146), 27, 31), (u"b", (212, 183, 155), 183, 180),
         (u"c", (225, 196, 168), 17, 18), (u"c", (212, 183, 155), 178, 174),
         (u"d", (45, 36, 34), 7, 6), (u"d", (190, 150, 123), 14, 15),
         (u"d", (193, 166, 139), 13, 14), (u"d", (212, 183, 155), 193, 192)]


def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest()[:8]


def fold(path):
    """折 16×16＝每 8×8 块取原点（步长切片・与逐点取数同义）・同时印纸幅与折后行列数（§64.1）。"""
    im = Image.open(path).convert(u"RGB")
    a = np.asarray(im, dtype=np.uint8)
    h, w = a.shape[0], a.shape[1]
    g = a[0:h - h % 8:8, 0:w - w % 8:8, :]           # (16,16,3)
    assert g.shape[0] == 16 and g.shape[1] == 16, g.shape
    return g, (w, h)


def counts(g):
    flat = g.reshape(-1, 3)
    return collections.Counter([tuple(int(v) for v in px) for px in flat])


print(P + u"两批六枚 png 的身份（现读）：")
ids = {}
for t, o, n in TIERS:
    po, pn = os.path.join(OLD, o), os.path.join(NEW, n)
    ids[t] = (md5(po), md5(pn))
    print(P + u"  %s・旧 `%s`／%d B ⇄ 新 `%s`／%d B" % (t, ids[t][0], os.path.getsize(po), ids[t][1], os.path.getsize(pn)))

print(P + u"逐档逐色差值（门＝单色 |Δ| ≤ 4・总覆盖 256/256）：")
allok, cited_ok, rows = True, 0, {}
for t, o, n in TIERS:
    go, sh_o = fold(os.path.join(OLD, o))
    gn, sh_n = fold(os.path.join(NEW, n))
    co, cn = counts(go), counts(gn)
    keys = sorted(set(co) | set(cn))
    deltas = {k: (co.get(k, 0), cn.get(k, 0)) for k in keys}
    mx = max(abs(b - a) for a, b in deltas.values())
    to, tn = sum(co.values()), sum(cn.values())
    set_same = sorted(co) == sorted(cn)
    ok = (mx <= 4) and (to == 256) and (tn == 256) and set_same
    allok = allok and ok
    print(P + u"  %s・纸幅 %s⇄%s・折后 %d×%d＝%d 枚⇄%d 枚・色枚数 %d⇄%d・色名集合不变＝%s・max|Δ|＝%d・门＝%s"
          % (t, u"%dx%d" % sh_o, u"%dx%d" % sh_n, go.shape[0], go.shape[1], to, tn, len(co), len(cn), set_same, mx,
             u"🟢" if ok else u"🔴"))
    for k in keys:
        a, b = deltas[k]
        flag = u"" if b - a == 0 else (u" Δ=%+d" % (b - a))
        print(P + u"      %s %d⇄%d%s" % (u"(%d,%d,%d)" % k, a, b, flag))
    rows[t] = {u"deltas": {u"%d,%d,%d" % k: [v[0], v[1]] for k, v in deltas.items()},
               u"max_abs_delta": mx, u"total": [to, tn], u"gate_pass": ok, u"png_md5": list(ids[t])}

print(P + u"我 §64.3 明引 10 配对逐值对账（我此刻自己折的数）：")
for t, rgb, wo, wn in CITED:
    got = rows[t][u"deltas"][u"%d,%d,%d" % rgb]
    same = (got == [wo, wn])
    cited_ok += 1 if same else 0
    print(P + u"  %s %s 我旧文 [%d, %d] ⇄ 我现算 %s・同值＝%s" % (t, u"(%d,%d,%d)" % rgb, wo, wn, got, same))
print(P + u"明引对账＝%d／10" % cited_ok)

print(P + u"基线复算（§59.5）：")
for ver in (u"v3", u"v4"):
    p = os.path.join(PAL, u"project_baseline_%s.json" % ver)
    if not os.path.isfile(p):
        print(P + u"  %s・盘上查无＝%s" % (ver, p))
        continue
    d = json.load(io.open(p, encoding=u"utf-8"))
    sl = d[u"slots"]
    print(P + u"  project_baseline_%s.json＝%d B／md5-8 `%s`／槽数 %d・字段并集＝%s"
          % (ver, os.path.getsize(p), md5(p), len(sl), u"／".join(sorted(sl[0].keys()))))
p3 = os.path.join(PAL, u"project_baseline_v3.json")
p4 = os.path.join(PAL, u"project_baseline_v4.json")
if os.path.isfile(p3) and os.path.isfile(p4):
    s3 = json.load(io.open(p3, encoding=u"utf-8"))[u"slots"]
    s4 = json.load(io.open(p4, encoding=u"utf-8"))[u"slots"]
    nm = [s[u"name"] for s in s3] == [s[u"name"] for s in s4]
    rg = [s[u"rgb"] for s in s3] == [s[u"rgb"] for s in s4]
    print(P + u"  v3⇄v4：槽名序列同值＝%s・逐枚 RGB 同值＝%s・ differing 槽＝%d 枚"
          % (nm, rg, sum(1 for a, b in zip(s3, s4) if a != b)))
    for a, b in zip(s3, s4):
        if a != b:
            print(P + u"      差异槽＝%s・v3 %s ⇄ v4 %s" % (a.get(u"name"), a, b))
print(P + u"SUM・三档全过＝%s・明引同值＝%d／10・rc＝%d" % (allok, cited_ok, 0 if (allok and cited_ok == 10) else 1))
