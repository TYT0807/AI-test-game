# -*- coding: utf-8 -*-
"""_gen_light_vote_ticket_v2.py — 作者票面②重出（§66.4「砖界肋」上岗后・v2）
v1 只印了「左上亮片质心」这一个**局部量**・没印「铺开后每 16 格一道亮肋」这个**周期量**・
而后者才是「方向焊死在砖内」代价多大的正面证据。v2 全部现算现填（@@TOKEN@@ 替换・⛔ 硬编码数值）。
另附两图＝乙档砖 **4×4 真实平铺**（最近邻・⛔ 间距・⛔ 格框）・红框＝lum≥200 亮片。
"""
import base64
import collections
import hashlib
import io
import json
import os
import time

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, u"..", u"..", u"..", u".."))
V1D = os.path.join(ROOT, u"_tools", u"spr47_art", u"trials_s47_floor_route_a_v1", u"png")
V2D = os.path.join(ROOT, u"_tools", u"spr47_art", u"trials_s47_floor_route_a_v2", u"png")
PAL = os.path.join(ROOT, u"_tools", u"spr42_gemini_inbox", u"_palette", u"project_baseline_v4.json")
TIERS = [u"b", u"c", u"d"]
LUMA = (0.2126, 0.7152, 0.0722)
TPL = u"_tpl_light_vote_v2.html"
OUT = u"_ticket_s47_light_dir_v2.html"


def full(p):
    b = open(p, "rb").read()
    t = b.decode("utf-8", "replace")
    return u"`%s`＝%d B／<code>%s</code>／LF %d／CR %d／%s" % (
        os.path.basename(p), len(b), hashlib.md5(b).hexdigest()[:8], t.count(u"\n"), b.count(b"\r"),
        time.strftime("%H:%M:%S", time.localtime(os.path.getmtime(p))))


def fold(path):
    """128×128 → 16×16・步长 8 点采样（取每 8×8 块原点）・同时留 RGBA 全幅供 alpha 检查。"""
    im = Image.open(path)
    a4 = np.asarray(im, dtype=np.uint8)
    a = a4[:, :, :3][0:128:8, 0:128:8, :]
    al = int(a4[:, :, 3].min()) if a4.shape[2] == 4 else 255
    return a.astype(np.float64), al, im.size, im.mode


def luma(a):
    return LUMA[0] * a[:, :, 0] + LUMA[1] * a[:, :, 1] + LUMA[2] * a[:, :, 2]


def tile4x4_marked(a, bright):
    """4×4 真铺（⛔ 间距・⛔ 格框）・亮片描红框・再最近邻放大到 256×256。"""
    rgb = np.tile(a.astype(np.uint8), (4, 4, 1))
    bmask = np.tile(bright, (4, 4))
    out = np.zeros((64, 64, 3), dtype=np.uint8)
    out[:, :, 0] = 255
    out[:, :, 1] = 255
    out[:, :, 2] = 255
    for y in range(64):
        for x in range(64):
            r, g, bl = rgb[y, x]
            onb = (y % 16 == 0) or (y % 16 == 15) or (x % 16 == 0) or (x % 16 == 15)
            inside = bmask[y, x] and onb
            out[y, x] = (255, 92, 92) if inside else (r, g, bl)
    im = Image.fromarray(out, u"RGB").resize((256, 256), Image.NEAREST)
    bio = io.BytesIO()
    im.save(bio, u"PNG", optimize=True)
    return base64.b64encode(bio.getvalue()).decode("ascii"), len(bio.getvalue())


def pal():
    d = json.load(io.open(PAL, encoding="utf-8"))
    s = set()
    for sl in d[u"slots"]:
        r = sl[u"rgb"]
        s.add(tuple(int(v) for v in (r if not isinstance(r, str) else bytes.fromhex(r.lstrip(u"#")))))
    return d, s


base, PS = pal()
REP = {u"@@NOW@@": time.strftime("%H:%M:%S", time.localtime()),
       u"@@PAL@@": full(PAL) + u"・在册槽数 %d" % len(base[u"slots"]),
       u"@@SELF@@": full(os.path.abspath(__file__)),
       u"@@STICK@@": full(os.path.join(HERE, u"_pixdiff_recount_v1.py"))}
rows = []
for t in TIERS:
    po = os.path.join(V1D, u"tile_v3_%s_x8.png" % t)
    pn = os.path.join(V2D, u"tile_rr1_%s_x8.png" % t)
    for tag, path in ((u"O", po), (u"N", pn)):
        a, al, size, mode = fold(path)
        L = luma(a)
        mk = L >= 200
        ys, xs = np.nonzero(mk)
        n = int(mk.sum())
        cnt = collections.Counter(tuple(int(v) for q in a.reshape(-1, 3) for v in q)
                                  for _ in [0]) if False else collections.Counter(
            tuple(int(v) for v in q) for q in a.reshape(-1, 3))
        stray = [k for k in cnt if k not in PS]
        REP[u"@@%s%s_N@@" % (tag, t)] = str(n)
        cx = u"%.2f" % xs.mean() if n else u"—"
        cy = u"%.2f" % ys.mean() if n else u"—"
        REP[u"@@%s%s_CX@@" % (tag, t)] = cx
        REP[u"@@%s%s_CY@@" % (tag, t)] = cy
        REP[u"@@%s%s_TL@@" % (tag, t)] = u"%.1f" % (100.0 * int(((xs < 8) & (ys < 8)).sum()) / n) if n else u"—"
        REP[u"@@%s%s_RIBX@@" % (tag, t)] = u"%+.2f" % ((L.mean(axis=0)[0] + L.mean(axis=0)[15]) / 2.0 - L.mean(axis=0)[1:15].mean())
        REP[u"@@%s%s_RIBY@@" % (tag, t)] = u"%+.2f" % ((L.mean(axis=1)[0] + L.mean(axis=1)[15]) / 2.0 - L.mean(axis=1)[1:15].mean())
        REP[u"@@%s%s_NCOLOR@@" % (tag, t)] = str(len(cnt))
        REP[u"@@%s%s_STRAY@@" % (tag, t)] = u"／".join(u"(%d,%d,%d)" % k for k in stray) if stray else u"0 枚"
        REP[u"@@%s%s_MD5@@" % (tag, t)] = hashlib.md5(open(path, "rb").read()).hexdigest()[:8]
        REP[u"@@%s%s_SIZE@@" % (tag, t)] = u"%d×%d" % (size[0], size[1])
        REP[u"@@%s%s_ALPHA@@" % (tag, t)] = str(al)
        if t == u"b":
            b64, nb = tile4x4_marked(a, mk)
            REP[u"@@IMG%s@@" % (u"OLD" if tag == u"O" else u"NEW")] = b64
            rows.append(u"  %s 乙档砖 4×4 平铺（%s）＝%d B png・base64 内嵌" % (tag, path, nb))
        rows.append(u"  %s %s・亮 px %d・质心 (%s, %s)・左上 %s %%・横肋 %s・纵肋 %s・色 %d 枚・越色 %d・alpha_min %d・`%s`"
                    % (tag, t, n, cx, cy,
                       (u"%.1f" % (100.0 * int(((xs < 8) & (ys < 8)).sum()) / n)) if n else u"—",
                       REP[u"@@%s%s_RIBX@@" % (tag, t)], REP[u"@@%s%s_RIBY@@" % (tag, t)], len(cnt), len(stray), al,
                       REP[u"@@%s%s_MD5@@" % (tag, t)]))

T = io.open(os.path.join(HERE, TPL), encoding="utf-8").read()
for k, v in REP.items():
    T = T.replace(k, v)
left = [k for k in REP if k in T]
outp = os.path.join(HERE, OUT)
io.open(outp, u"w", encoding="utf-8", newline=u"").write(T)
for l in rows:
    print(u"TICK2|" + l)
print(u"TICK2|票面 v2＝%s・%d B／md5-8 `%s`／CR %d・未替换残留＝%s"
      % (outp, os.path.getsize(outp), hashlib.md5(open(outp, "rb").read()).hexdigest()[:8],
         open(outp, "rb").read().count(b"\r"), left if left else 0))
