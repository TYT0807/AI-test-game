#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""S47・蒸馏子窗口・T6 我方像素质量实测基线（只读量测・产物只落 scratch）

口径来源（全部在册件，自写复现，⛔ 抄号）：
  D1 色幅   = spr25 五口径并列（B3・s46_artpipe_baseline.py decode_rgba/palstat 语义）：
              RGBA全／不透明(a=255)／可见RGBA(a>0)／可见RGB(a>0 的 RGB)／RGB全＋semi%
  D2 明暗阶 = 色相族明度级数（自定口径，纯 stdlib HSV）：
              可见像素(a>=128・与 V-15 同 mask)；彩色像素(S>=0.15)按 hue//30 分 12 族；
              族内 V 量化 10% 步（int(v*10)）计不同级数；中性像素(S<0.15)单列中性级数。
              ≥2 级＝底＋影；≥3 级＝有中间调（丑因①缺的就是中间调与 rim）。
  D3 密度   = V-15 口径（_v15_recount.py 定义：alpha>=128 枚数／格面积，阈值 25%）
              ＋紧框密度（mask bbox 内占比）；walk/idle 横条另按 32px 格逐格报密度与帧数（供 D6）。
  alpha 集  = 不同 alpha 值集合＋semi 枚数（供 D4 硬边二值判定：alpha⊆{0,255} 且 semi=0）。
  六字段指纹 = bytes・md5-8・sha256-8・LF/TAB/CR（二进制件按 S47-C2_指纹_v3 体例＝N/A・bin(mode・WxH)）。

纪律：纯标准库（hashlib/os/struct/sys/time/zlib/collections/colorsys 不用——HSV 自写）；
     ⛔ PIL/numpy/imageio（0 用）；只读 D:/Create/Game/test-1；⛔ 写游戏仓任何件；⛔ 像素入任何交付物。
用法：python t6_pixel_baseline.py
"""
import hashlib
import os
import struct
import sys
import time
import zlib

GAME = r"D:\Create\Game\test-1"
TEX = os.path.join(GAME, "resources", "texture")
OUTDIR = os.path.dirname(os.path.abspath(__file__))
OUTF = os.path.join(OUTDIR, "t6_pixel_baseline.txt")

LOG = []


def out(s):
    LOG.append(s)


# ---------- PNG 解码（逐语义复刻 s46_artpipe_baseline.py decode_rgba：bd8・non-interlaced・ct 2/3/6） ----------
def decode_rgba(path):
    d = open(path, "rb").read()
    assert d[:8] == b"\x89PNG\r\n\x1a\n", "not a PNG: " + path
    pos, idat, hdr, plte, trns = 8, bytearray(), None, None, None
    while pos + 8 <= len(d):
        ln = struct.unpack(">I", d[pos:pos + 4])[0]
        typ = d[pos + 4:pos + 8]
        data = d[pos + 8:pos + 8 + ln]
        pos += 12 + ln
        if typ == b"IHDR":
            hdr = struct.unpack(">IIBBBBB", data[:13])
        elif typ == b"IDAT":
            idat += data
        elif typ == b"PLTE":
            plte = data
        elif typ == b"tRNS":
            trns = data
        elif typ == b"IEND":
            break
    w, h, bd, ct, _comp, _filt, inter = hdr
    if bd != 8 or inter != 0 or ct not in (2, 3, 6):
        return None, "UNSUPPORTED bd=%d ct=%d inter=%d" % (bd, ct, inter), (w, h)
    raw = zlib.decompress(bytes(idat))
    nch = {2: 3, 3: 1, 6: 4}[ct]
    stride = w * nch
    outb = bytearray()
    prev = bytearray(stride)
    i = 0
    for _y in range(h):
        f = raw[i]
        i += 1
        line = bytearray(raw[i:i + stride])
        i += stride
        if f == 1:
            for x in range(nch, stride):
                line[x] = (line[x] + line[x - nch]) & 255
        elif f == 2:
            for x in range(stride):
                line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(stride):
                a = line[x - nch] if x >= nch else 0
                line[x] = (line[x] + ((a + prev[x]) >> 1)) & 255
        elif f == 4:
            for x in range(stride):
                a = line[x - nch] if x >= nch else 0
                b = prev[x]
                c = prev[x - nch] if x >= nch else 0
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        elif f != 0:
            return None, "BAD_FILTER %d" % f, (w, h)
        outb += line
        prev = line
    if ct == 3:
        pal = [(plte[k], plte[k + 1], plte[k + 2], 255) for k in range(0, len(plte or b""), 3)]
        cols = []
        for k in range(w * h):
            idx = outb[k]
            r, g, b, a = pal[idx] if idx < len(pal) else (0, 0, 0, 255)
            if trns and idx < len(trns):
                a = trns[idx]
            cols.append((r, g, b, a))
    elif ct == 6:
        cols = [(outb[k], outb[k + 1], outb[k + 2], outb[k + 3]) for k in range(0, len(outb), 4)]
    else:
        cols = [(outb[k], outb[k + 1], outb[k + 2], 255) for k in range(0, len(outb), 3)]
    return cols, "ok ct=%d" % ct, (w, h)


def ident(path):
    b = open(path, "rb").read()
    return (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8])


def fp6(path, w, h, ct):
    """六字段指纹（二进制体例・S47-C2_指纹_v3 在册格式）。"""
    size, m8, s8 = ident(path)
    mode = {2: "RGB", 3: "PLTE", 6: "RGBA"}.get(ct, "ct%d" % ct)
    return "%dB・%s・%s・LF/TAB/CR=N/A・bin(%s・%dx%d)" % (size, m8, s8, mode, w, h)


def hsv(r, g, b):
    mx = max(r, g, b)
    mn = min(r, g, b)
    d = mx - mn
    v = mx / 255.0
    s = 0.0 if mx == 0 else d / mx
    if d == 0:
        h = 0.0
    elif mx == r:
        h = (60.0 * ((g - b) / d)) % 360.0
    elif mx == g:
        h = (60.0 * ((b - r) / d) + 120.0) % 360.0
    else:
        h = (60.0 * ((r - g) / d) + 240.0) % 360.0
    return h, s, v


def measure(rel, path):
    """返回该件的量测 dict（全口径）。"""
    cols, note, (w, h) = decode_rgba(path)
    if cols is None:
        return {"rel": rel, "err": note, "w": w, "h": h}
    n = len(cols)
    full = set(cols)
    opaq = set(c for c in full if c[3] == 255)
    vis = set(c for c in full if c[3] > 0)
    rgb_vis = set((c[0], c[1], c[2]) for c in cols if c[3] > 0)
    rgb_all = set((c[0], c[1], c[2]) for c in cols)
    trans = sum(1 for c in cols if c[3] == 0)
    semi = sum(1 for c in cols if 0 < c[3] < 255)
    alphas = sorted(set(c[3] for c in cols))
    # D3 密度（V-15：alpha>=128／w*h）＋紧框
    vis_px = [(i % w, i // w, cols[i]) for i in range(n) if cols[i][3] >= 128]
    nmask = len(vis_px)
    pct_full = 100.0 * nmask / (w * h) if w * h else 0.0
    if nmask:
        xs = [p[0] for p in vis_px]
        ys = [p[1] for p in vis_px]
        bbox = (min(xs), min(ys), max(xs), max(ys))
        barea = (bbox[2] - bbox[0] + 1) * (bbox[3] - bbox[1] + 1)
        pct_bbox = 100.0 * nmask / barea
    else:
        bbox, pct_bbox = None, 0.0
    # D2 明暗阶（mask 同 V-15；彩色 S>=0.15 按 hue//30 分族；V 量化 10%）
    fams = {}
    neutral = set()
    for (_x, _y, (r, g, b, _a)) in vis_px:
        hh, ss, vv = hsv(r, g, b)
        lv = int(vv * 10)
        if ss >= 0.15:
            fams.setdefault(int(hh // 30) % 12, set()).add(lv)
        else:
            neutral.add(lv)
    lv_counts = sorted((len(v) for v in fams.values()), reverse=True)
    n_ge2 = sum(1 for k in lv_counts if k >= 2)
    n_ge3 = sum(1 for k in lv_counts if k >= 3)
    # walk/idle 横条：w%32==0 且 w>32 → 32px 逐格（D6 帧数＋逐格密度）
    cells = None
    if w % 32 == 0 and w > 32 and h % 32 == 0:
        cw, ch = 32, 32
        cells = []
        for cy in range(0, h, ch):
            for cx in range(0, w, cw):
                cnt = 0
                for yy in range(cy, cy + ch):
                    base = yy * w
                    for xx in range(cx, cx + cw):
                        if cols[base + xx][3] >= 128:
                            cnt += 1
                cells.append(100.0 * cnt / (cw * ch))
    return {"rel": rel, "err": None, "w": w, "h": h, "note": note,
            "d1": {"rgba_all": len(full), "opaq": len(opaq), "vis_rgba": len(vis),
                   "vis_rgb": len(rgb_vis), "rgb_all": len(rgb_all),
                   "px": n, "alpha0": trans, "semi": semi,
                   "semi_pct": 100.0 * semi / n if n else 0.0},
            "alphas": alphas, "nmask": nmask, "pct_full": pct_full,
            "bbox": bbox, "pct_bbox": pct_bbox,
            "d2": {"fams": len(fams), "lv_dist": lv_counts, "n_ge2": n_ge2,
                   "n_ge3": n_ge3, "neutral_lv": len(neutral)},
            "cells": cells, "fp": fp6(path, w, h, decode_ct(path))}


_DECODE_CT = {}


def decode_ct(path):
    if path in _DECODE_CT:
        return _DECODE_CT[path]
    d = open(path, "rb").read(33)
    ct = d[25]
    _DECODE_CT[path] = ct
    return ct


def main():
    assert not os.path.exists(OUTF), "REFUSE-OVERWRITE: " + OUTF
    t0 = time.time()
    out("MANIFEST|件=t6_pixel_baseline.py|S47蒸馏子窗口T6|取数刻=%s" % time.strftime("%Y-%m-%d %H:%M:%S"))
    out("MANIFEST|cmd=python t6_pixel_baseline.py|python=%s|被量域=resources/texture/**/*.png 全量" % sys.version.split()[0])
    out("MANIFEST|模式=只读（⛔ 写游戏仓・⛔ 改像素・⛔ PIL/numpy/imageio）|口径=D1 spr25五口径(B3)・D2 色相族明度级数(自定・纯stdlib HSV)・D3 V-15(alpha>=128/面积・阈值25%)＋紧框・alpha集・六字段指纹")
    out("MANIFEST|D2注=彩色像素(S>=0.15)按hue//30分12族・族内V量化10%步计级数；≥2=底＋影・≥3=有中间调；中性(S<0.15)单列")

    groups = [("monsters", os.path.join(TEX, "monsters")),
              ("top", TEX),
              ("generated", os.path.join(TEX, "generated"))]
    all_rows = {}
    for gname, gdir in groups:
        if gname == "top":
            fs = sorted(f for f in os.listdir(gdir) if f.lower().endswith(".png"))
            rels = [f.replace("\\", "/") for f in fs]
        else:
            fs = sorted(f for f in os.listdir(gdir) if f.lower().endswith(".png"))
            rels = ["%s/%s" % (gname, f) for f in fs]
        out("")
        out("== 组 %s（%d 枚）==" % (gname, len(rels)))
        rows = []
        for rel in rels:
            path = os.path.join(GAME, "resources", "texture", rel.replace("/", os.sep))
            try:
                r = measure(rel, path)
            except Exception as e:
                r = {"rel": rel, "err": "EXC %s: %s" % (type(e).__name__, e)}
            rows.append(r)
            if r.get("err"):
                out("T6|%s|ERR|%s|%s" % (rel, r["err"], r["fp"] if "fp" in r else ""))
                continue
            d1 = r["d1"]
            d2 = r["d2"]
            astar = "二值" if (d1["semi"] == 0 and set(r["alphas"]) <= {0, 255}) else "渐变(semi=%d)" % d1["semi"]
            cell_txt = ""
            if r["cells"]:
                cell_txt = "|格数=%d|逐格密度min=%.1f%%/max=%.1f%%" % (
                    len(r["cells"]), min(r["cells"]), max(r["cells"]))
            out("T6|%s|%dx%d|%s|色:RGBA全=%d/不透明=%d/可见RGBA=%d/可见RGB=%d/RGB全=%d|semi%%=%.1f"
                "|密度=%.1f%%(紧框%.1f%%)|色相族=%d(≥2阶=%d,≥3阶=%d,级数分布=%s)|中性级=%d|alpha集=%s(%d值)%s"
                "|%s" % (rel, r["w"], r["h"], r["note"], d1["rgba_all"], d1["opaq"], d1["vis_rgba"],
                         d1["vis_rgb"], d1["rgb_all"], d1["semi_pct"], r["pct_full"], r["pct_bbox"],
                         d2["fams"], d2["n_ge2"], d2["n_ge3"], d2["lv_dist"], d2["neutral_lv"],
                         ",".join(str(a) for a in r["alphas"][:8]) + ("…" if len(r["alphas"]) > 8 else ""),
                         len(r["alphas"]), astar + cell_txt, r["fp"]))
            out("T6FP|%s|%s" % (rel, r["fp"]))
        all_rows[gname] = [r for r in rows if not r.get("err")]
        # RANGE 汇总（B3 体例＋D2/D3）
        if all_rows[gname]:
            rs = all_rows[gname]
            def rng(key):
                vs = [(key(r), r["rel"]) for r in rs]
                lo = min(vs)
                hi = max(vs)
                return lo[0], lo[1], hi[0], hi[1]
            for label, key in [("RGBA全", lambda r: r["d1"]["rgba_all"]),
                               ("可见RGB", lambda r: r["d1"]["vis_rgb"]),
                               ("密度full%", lambda r: r["pct_full"]),
                               ("紧框密度%", lambda r: r["pct_bbox"]),
                               ("色相族≥2阶数", lambda r: r["d2"]["n_ge2"]),
                               ("色相族≥3阶数", lambda r: r["d2"]["n_ge3"])]:
                lo, lor, hi, hir = rng(key)
                out("RANGE|%s|%s|%s=%d（%s）..%d（%s）" % (gname, label, label, lo, lor, hi, hir))
            dens = sorted(r["pct_full"] for r in rs)
            mid = dens[len(dens) // 2]
            lt25 = sum(1 for d in dens if d < 25.0)
            out("RANGE|%s|密度full中位=%.1f%%|<25%%件数=%d/%d" % (gname, mid, lt25, len(rs)))
            # D1 色数分档（按可见RGB 与 RGBA全 两主口径）
            band = {}
            for r in rs:
                for k in ("vis_rgb", "rgba_all"):
                    v = r["d1"][k]
                    b = "<=10" if v <= 10 else ("11-16" if v <= 16 else ("17-25" if v <= 25 else ">25"))
                    band.setdefault(k + b, 0)
                    band[k + b] += 1
            out("RANGE|%s|色数分档(件数)|%s" % (gname, "・".join("%s=%d" % kv for kv in sorted(band.items()))))
            semi_n = sum(1 for r in rs if r["d1"]["semi"] > 0)
            out("RANGE|%s|含半透明件=%d/%d" % (gname, semi_n, len(rs)))
            walkish = [r for r in rs if r["cells"]]
            if walkish:
                out("RANGE|%s|横条件(w%%32=0且w>32)=%d|帧数分布=%s" % (
                    gname, len(walkish),
                    sorted(set(len(r["cells"]) for r in walkish))))

    out("")
    out("== D1/D2/D3 现基线 vs 提案档（SPR47框架_v1 §二 对照・现列=T6 实测）==")
    allr = [r for g in all_rows for r in all_rows[g]]
    if allr:
        vr = sorted(r["d1"]["vis_rgb"] for r in allr)
        ra = sorted(r["d1"]["rgba_all"] for r in allr)
        de = sorted(r["pct_full"] for r in allr)
        g2 = sorted(r["d2"]["n_ge2"] for r in allr)
        g3 = sorted(r["d2"]["n_ge3"] for r in allr)
        out("BASE|全仓n=%d|可见RGB中位=%d p90=%d max=%d|RGBA全中位=%d max=%d" % (
            len(allr), vr[len(vr) // 2], vr[int(len(vr) * 0.9)], vr[-1], ra[len(ra) // 2], ra[-1]))
        out("BASE|密度full中位=%.1f%% p10=%.1f%%|<25%%件=%d/%d" % (
            de[len(de) // 2], de[int(len(de) * 0.1)], sum(1 for d in de if d < 25), len(de)))
        out("BASE|色相族≥2阶中位=%d max=%d|≥3阶中位=%d max=%d|≥3阶全零件=%d/%d" % (
            g2[len(g2) // 2], g2[-1], g3[len(g3) // 2], g3[-1], sum(1 for x in g3 if x == 0), len(g3)))
        semi_all = sum(1 for r in allr if r["d1"]["semi"] > 0)
        out("BASE|含半透明件=%d/%d（D4硬边二值面）" % (semi_all, len(allr)))
    out("")
    tb = open(os.path.abspath(__file__), "rb").read()
    out("MANIFEST|出口刻=%s|耗时=%.2fs|本件指纹=%dB・%s・%s・LF=%d・TAB=%d・CR=%d" % (
        time.strftime("%Y-%m-%d %H:%M:%S"), time.time() - t0,
        len(tb), hashlib.md5(tb).hexdigest()[:8], hashlib.sha256(tb).hexdigest()[:8],
        tb.count(b"\n"), tb.count(b"\t"), tb.count(b"\r")))
    with open(OUTF, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(LOG) + "\n")
    print("written:", OUTF, len(LOG), "lines")


if __name__ == "__main__":
    main()