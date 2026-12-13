# -*- coding: utf-8 -*-
"""_tile_intra_recount_v1.py — 我侧独立重算（⛔ import 美术侧任何件）
口径＝我 §59.1 定版：源纸 `RELAY_R1_cool.png`（`405d90df`）・窗 (384,128)-(1152,896)・折 16 px＝素材尺 2 304 枚・
亮度＝Rec.709 分数系数・分档＝我 §59.1 的三档带・逐档 intra_cell_range_median＝该档单元内 (max−min) 的中位数・
全局另算（§59.2「两个都要」）。同时跑判读尺 48 px／256 格做对照。
"""
import hashlib
import io
import json
import os
import sys

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, u"..", u"..", u"..", u".."))
PNG = os.path.join(ROOT, u"_tools", u"spr47_art", u"s47_floor_relay_v1", u"full", u"RELAY_R1_cool.png")
WIN = (128, 384, 896, 1152)   # ＝(y0,x0,y1,x1)・票面写法 (384,128)-(1152,896)＝(x0,y0)-(x1,y1)
BANDS = [(185, 210), (210, 220), (220, 10 ** 9)]
P = u"TILE-RC1|"


def load():
    raw = open(PNG, u"rb").read()
    im = Image.open(io.BytesIO(raw)).convert(u"RGB")
    a = np.asarray(im, dtype=np.float64)
    y0, x0, y1, x1 = WIN
    sub = a[y0:y1, x0:x1]                     # 数组＝[row=y, col=x]・窗＝(384,128)-(1152,896)＝768×768
    lum = 0.2126 * sub[:, :, 0] + 0.7152 * sub[:, :, 1] + 0.0722 * sub[:, :, 2]
    return hashlib.md5(raw).hexdigest()[:8], sub.shape, lum


def cells(lum, u):
    h, w = lum.shape
    n_r, n_c = h // u, w // u
    v = lum[:n_r * u, :n_c * u].reshape(n_r, u, n_c, u).transpose(0, 2, 1, 3)
    return v                                   # (n_r, n_c, u, u)


def med_range(v):
    rng = v.max(axis=(2, 3)) - v.min(axis=(2, 3))
    return rng


def report(u):
    cv = cells(lum, u)
    mean = cv.mean(axis=(2, 3))
    flat = mean.reshape(-1)
    rng = med_range(cv).reshape(-1)
    tiers = []
    for lo, hi in BANDS:
        m = (flat >= lo) & (flat < hi)
        tiers.append((lo, hi, int(m.sum()), float(np.median(rng[m])) if m.sum() else None))
    tot = sum(t[2] for t in tiers)
    print(P + u"%d px・折后＝%d×%d＝%d 枚・三档计数＝%s（合计 %d）・逐档 intra 中位＝%s"
          % (u, cv.shape[0], cv.shape[1], flat.size, [t[2] for t in tiers], tot,
             [round(t[3], 2) for t in tiers]))
    print(P + u"%d px・全局 intra：p5 %.2f／中位 %.2f／p95 %.2f／均值 %.2f／≥8 占比 %.2f %%・≥12 占比 %.2f %%"
          % (u, np.percentile(rng, 5), np.median(rng), np.percentile(rng, 95), rng.mean(),
             100.0 * (rng >= 8).mean(), 100.0 * (rng >= 12).mean()))
    return tiers, rng


md5, shape, lum = load()
print(P + u"源＝`RELAY_R1_cool.png` md5-8 %s・全幅 shape=%s・窗后 shape=%s" % (md5, u"?", str(shape)))
r16, _ = report(16)
r48, _ = report(48)
json.dump({u"tier16": [[a, b, c, d] for a, b, c, d in r16],
           u"tier48": [[a, b, c, d] for a, b, c, d in r48]},
          io.open(os.path.join(HERE, u"_tile_intra_recount_v1.json"), u"w", encoding=u"utf-8"),
          ensure_ascii=False, indent=1)
print(P + u"落盘＝_tile_intra_recount_v1.json・rc＝0")
