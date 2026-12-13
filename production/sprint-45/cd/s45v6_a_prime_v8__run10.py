#!/usr/bin/env python3
# _tools/s45v6_a_prime_v8.py・§八十五 阶段 A′・**新 V8 对基准件重跑**（⛔ 写任何图・⛔ 碰 resources/・⛔ 写 cd/）
# 尺面按实稿 V8 新文与 §五·补二定案表逐字落：
#   系数串＝0.299R+0.587G+0.114B・DOOR_CORE＝写死常量 (139,80,180,120)（闭区间）・
#   判据＝box 内 lum601 面积加权均值 ≤ 17.0531 + 0.01 **且** box 内色集 ⊆ {#131011,#1B1617}（并联）・
#   ⛔ 界回退 p05／最暗档・⛔ 几何按连通块自适应。
# 另做三件互证：DOOR_A/DOOR_B 两口径均值・WEB 三档在两把 y 过滤下的块数・G7 表 dup_kind 拆列计数。
import json, os, sys, zlib, struct, hashlib, time, csv

PNG = r"resources\texture\generated\cellar_bg.png"
BOUND_MEAN = 17.0531 + 0.01
CORE = (139, 80, 180, 120)
ALLOWED = {"#131011", "#1B1617"}
COEF = "0.299R+0.587G+0.114B"


def chunks(p):
    b = open(p, "rb").read()
    assert b[:8] == b"\x89PNG\r\n\x1a\n", "not a png"
    i, out = 8, []
    while i < len(b):
        ln = struct.unpack(">I", b[i:i + 4])[0]
        typ = b[i + 4:i + 8]
        body = b[i + 8:i + 8 + ln]
        crc = struct.unpack(">I", b[i + 8 + ln:i + 12 + ln])[0]
        assert zlib.crc32(typ + body) & 0xFFFFFFFF == crc, "CRC mismatch in %s" % typ
        out.append((typ.decode("ascii"), body))
        i += 12 + ln
    return b, out


def unfilter(w, h, bpp, data):
    stride = w * bpp
    prev = bytearray(stride)
    rows = []
    pos = 0
    for _ in range(h):
        ft = data[pos]
        pos += 1
        line = bytearray(data[pos:pos + stride])
        pos += stride
        for i in range(stride):
            a = line[i - bpp] if i >= bpp else 0
            b = prev[i]
            c = prev[i - bpp] if i >= bpp else 0
            if ft == 0:
                pred = 0
            elif ft == 1:
                pred = a
            elif ft == 2:
                pred = b
            elif ft == 3:
                pred = (a + b) >> 1
            elif ft == 4:
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                pred = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
            else:
                raise SystemExit("bad filter %d" % ft)
            line[i] = (line[i] + pred) & 255
        rows.append(bytes(line))
        prev = bytearray(line)
    return rows


def ihdr_of(cs):
    return struct.unpack(">IIBBBBB", dict(cs)["IHDR"])


def load_index_grid(p):
    raw, cs = read_chunks(p)
    w, h, bd, ct, comp, filt, inter = ihdr_of(cs)
    assert (bd, ct, inter) == (8, 3, 0), "本尺只为本图体例写・ct=%d bd=%d inter=%d" % (ct, bd, inter)
    plte = dict(cs)["PLTE"]
    ncol = len(plte) // 3
    pal = ["#%02X%02X%02X" % (plte[3 * i], plte[3 * i + 1], plte[3 * i + 2]) for i in range(ncol)]
    idat = b"".join(b for t, b in cs if t == "IDAT")
    data = zlib.decompress(idat)
    assert len(data) == h * (w + 1), "len=%d expect=%d" % (len(data), h * (w + 1))
    rows = unfilter(w, h, 1, data)
    grid = [list(r) for r in rows]
    return dict(w=w, h=h, grid=grid, pal=pal,
                has_tRNS=("tRNS" in dict(cs)), plte_entries=ncol,
                md5=hashlib.md5(open(p, "rb").read()).hexdigest(), bytes=os.path.getsize(p))


def read_chunks(p):
    return chunks(p)


def lum601(hx):
    r, g, b = int(hx[1:3], 16), int(hx[3:5], 16), int(hx[5:7], 16)
    return 0.299 * r + 0.587 * g + 0.114 * b


def box_read(g, x0, y0, x1, y1):
    """闭区间・返回 (面积, lum601 面积加权均值, 色集计数 dict)"""
    cnt, tot, n = {}, 0.0, 0
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            hx = g["pal"][g["grid"][y][x]]
            cnt[hx] = cnt.get(hx, 0) + 1
            tot += lum601(hx)
            n += 1
    return n, tot / n, cnt


def comps(g, mask):
    """8-conn 连通块・mask＝允许的 hex 集"""
    w, h = g["w"], g["h"]
    seen = [[False] * w for _ in range(h)]
    out = []
    for y in range(h):
        for x in range(w):
            if seen[y][x] or g["pal"][g["grid"][y][x]] not in mask:
                continue
            st = [(x, y)]
            seen[y][x] = True
            pts = []
            while st:
                cx, cy = st.pop()
                pts.append((cx, cy))
                for dy in (-1, 0, 1):
                    for dx in (-1, 0, 1):
                        nx, ny = cx + dx, cy + dy
                        if 0 <= nx < w and 0 <= ny < h and not seen[ny][nx] and g["pal"][g["grid"][ny][nx]] in mask:
                            seen[ny][nx] = True
                            st.append((nx, ny))
            xs = [p[0] for p in pts]
            ys = [p[1] for p in pts]
            bb = (min(xs), min(ys), max(xs), max(ys))
            out.append((bb, len(pts), pts))
    return out


def cc_count(g, mask, yfilter, nmin=20):
    keep = [c for c in comps(g, mask) if yfilter(c[0][1]) and c[1] >= nmin]
    return keep


def pil_xcheck(x0, y0, x1, y1, pal_hexes):
    """独立旁证・PIL 直读同 box 的均值（⛔ 用它替 stdlib・只做第二条腿）"""
    try:
        from PIL import Image
    except ImportError:
        return "PIL-ABSENT"
    im = Image.open(PNG)
    if im.mode != "P":
        return "pil_mode=%s" % im.mode
    px = im.load()
    tot, n = 0.0, 0
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            tot += lum601(pal_hexes[px[x, y]])
            n += 1
    return n, tot / n


def main():
    take = time.strftime("%H:%M:%S")
    g = load_index_grid(PNG)
    print("V8KNIFE|coef=%s" % COEF)
    print("V8KNIFE|baseline|md5_8=%s|bytes=%d|%dx%d|ct=3|plte_slots=%d|has_tRNS=%s|mtime=%s" % (
        g["md5"][:8], g["bytes"], g["w"], g["h"], g["plte_entries"], g["has_tRNS"],
        time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(os.path.getmtime(PNG)))))

    # ── 新 V8・DOOR_CORE 固定 box（闭区间）
    n, mean, cnt = box_read(g, *CORE)
    cs = {"%s" % k: v for k, v in sorted(cnt.items(), key=lambda kv: -kv[1])}
    subset = set(cnt) <= ALLOWED
    print("V8NEW|DOOR_CORE|box=(%d,%d,%d,%d)|closed_interval=True|area=%d|mean=%.4f|bound=%.4f|colors=%s" % (
        CORE[0], CORE[1], CORE[2], CORE[3], n, mean, BOUND_MEAN,
        " ".join("%s×%d" % (k, v) for k, v in cs.items())))
    print("V8NEW|assert|mean<=bound⇒%s|colors_subset_allowed⇒%s|both⇒%s" % (
        mean <= BOUND_MEAN, subset, (mean <= BOUND_MEAN and subset)))
    print("V8NEW|verdict=%s|equality_holds=%s" % (
        "GREEN" if (mean <= BOUND_MEAN and subset) else "RED", abs(mean - 17.0531) < 5e-5))
    # 灵敏度：单像素 #131011→#1B1617 抬多少
    d = (lum601("#1B1617") - lum601("#131011")) / n
    print("V8NEW|sens|one_px_dark_to_second=%0.6f|delta=0.01⇒抓得住%0.2f 枚" % (d, 0.01 / d))

    # ── 互证 A：DOOR_A／DOOR_B 两口径
    a = cc_count(g, {"#131011"}, lambda y0: True, nmin=4)
    a_bb, a_n, a_pts = max(a, key=lambda c: c[1])
    a_rect = box_read(g, a_bb[0], a_bb[1], a_bb[2], a_bb[3])
    a_pts_mean = sum(lum601(g["pal"][g["grid"][y][x]]) for x, y in a_pts) / len(a_pts)
    print("XCHECK|DOOR_A|bbox=(%d,%d,%d,%d)|n=%d|rect_area=%d|rect_mean=%.4f|pts_mean=%.4f" % (
        a_bb[0], a_bb[1], a_bb[2], a_bb[3], a_n, a_rect[0], a_rect[1], a_pts_mean))
    bx = range(a_bb[0], a_bb[2] + 1)
    bmask = {"#131011", "#1B1617"}
    pts = [(x, y) for y in range(a_bb[1], g["h"]) for x in bx if g["pal"][g["grid"][y][x]] in bmask]
    xs = [p[0] for p in pts]
    ys = [p[1] for p in pts]
    b_rect = box_read(g, min(xs), min(ys), max(xs), max(ys))
    b_mean = sum(lum601(g["pal"][g["grid"][y][x]]) for x, y in pts) / len(pts)
    print("XCHECK|DOOR_B|bbox=(%d,%d,%d,%d)|n=%d|rect_area=%d|rect_mean=%.4f|pts_mean=%.4f" % (
        min(xs), min(ys), max(xs), max(ys), len(pts), b_rect[0], b_rect[1], b_mean))

    # ── 互证 B・WEB 三档 × 两把 y 过滤・链＝形态判据（宽 ≤3 竖条）・每档把 mask 原文打出来
    for mask in ({"#39322F"},
                 {"#39322F", "#332A28"},
                 {"#39322F", "#332A28", "#2F2826"}):
        lbl = "+".join(sorted(m.lower() for m in mask))
        allc = cc_count(g, mask, lambda y0: True)
        strict = cc_count(g, mask, lambda y0: 0 < y0 < 100)
        loose = cc_count(g, mask, lambda y0: y0 < 100)
        chains = [c for c in allc if (c[0][2] - c[0][0] + 1) <= 3 and c[0][1] == 0]
        print("WEBX|mask{%s}|n>=20|count(0<y_top<100)=%d|count(y_top<100)=%d|chains_form(w<=3_and_y_top==0)=%d|%s" % (
            lbl, len(strict), len(loose), len(chains),
            " ".join("(%d,%d,%d,%d)n=%d w=%d" % (c[0][0], c[0][1], c[0][2], c[0][3], c[1],
                                                  c[0][2] - c[0][0] + 1) for c in chains)))

    # ── PIL 第二腿（只作旁证・⛔ 替 stdlib）
    pal_hexes = g["pal"]
    px = pil_xcheck(CORE[0], CORE[1], CORE[2], CORE[3], pal_hexes)
    print("V8XCHK|pil_stdlib|box=(%d,%d,%d,%d)|%s" % (
        CORE[0], CORE[1], CORE[2], CORE[3],
        px if isinstance(px, str) else "area_pil=%d|mean_pil=%.4f|stdlib_mean=%.4f|equal=%s" % (
            px[0], px[1], mean, (px[0] == n and abs(px[1] - mean) < 1e-9))))

    # ── 互证 C：G7 表 dup_kind 拆列计数（16 还是 5・按 region 分桶）
    for f in ("_tools/s45v5_G7_tree.csv", "_tools/s45v5_G7_slots.csv"):
        if not os.path.exists(f):
            print("CSVX|%s|MISSING" % f)
            continue
        rows = list(csv.DictReader(open(f, encoding="utf-8")))
        t = [r for r in rows if r["pixel_same_as_prev"] == "true"]
        same = [r for r in t if r["same_as_prev"] == "true"]
        diff = [r for r in t if r["same_as_prev"] == "false"]
        print("CSVX|%s|rows=%d|pixel_same_true=%d|same_region=%d|diff_region_same_pixels=%d|%s" % (
            f, len(rows), len(t), len(same), len(diff),
            " ".join("%s#%s" % (r["slot"], r["frame_index"]) for r in diff)))

    out = dict(generated_local=take, knife="_tools/s45v6_a_prime_v8.py",
               coef_string=COEF, baseline=dict(md5_8=g["md5"][:8], bytes=g["bytes"]),
               door_core=dict(box=list(CORE), closed=True, area=n, mean=round(mean, 4),
                              bound=round(BOUND_MEAN, 4), colors=cs,
                              verdict="GREEN" if (mean <= BOUND_MEAN and subset) else "RED"))
    jp = r"_tools\s45v6_v8_baseline.json"
    open(jp, "w", encoding="utf-8").write(json.dumps(out, ensure_ascii=False, indent=1))
    print("FINGERPRINT|file=%s|bytes=%d|md5_8=%s" % (
        jp, os.path.getsize(jp), hashlib.md5(open(jp, "rb").read()).hexdigest()[:8]))
    print("MANIFEST|cmd=python _tools/s45v6_a_prime_v8.py|cwd=%s|env=none|domain=%s（单件・⛔ 目录遍历）・_tools/*.csv（只读）|exit=0" % (
        os.getcwd(), PNG))


main()
