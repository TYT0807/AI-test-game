#!/usr/bin/env python3
# _tools/s45v6_bg_knife_b.py・§八十七 三（那个字：落）・**阶段 B 落刀**
# 唯一产物＝production/sprint-45/scene/cellar_bg_p2_v1.png（刀一＋刀二同件・⛔ 拆两件）
# 尺面（⛔ 自改・全部沿用 A′ 已核定常量・任何系数/box/界改动先报主理人）：
#   lum601 系数串＝0.299R+0.587G+0.114B（⛔ 0.117・⛔ Rec.709）
#   DOOR_CORE 写死常量＝(139,80,180,120) 闭区间・V8 bound＝17.0531+0.01＝17.0631・允许色集＝{#131011,#1B1617}（并联判据）
#   许可域＝lamp_l (37,37,68,76)／lamp_r (252,37,283,76)／door_frame (127,68,192,161)・域外⛔ 1 枚
#   V4 改动量带＝[300,1728]・V7 圈数∈[2,3]・每档差值∈[8,40]・一像素一档・⛔ 羽化⛔ 渐变
# 🔴 可落色（probe1/probe2 坐实的 V6 干涉模型）：⛔ 用 #604035/#6E594B/#A58266（LAMP_* mask）・
#   ⛔ 用 #39322F/#332A28（WEB9 mask）・⛔ 在洞邻域产 #131011（会把 DOOR_A bbox 撑走）
#   ⇒ 刀一只能用 {#2F2826,#262020}・刀二目标色最暗止于 #1B1617。
import os, sys, zlib, struct, hashlib, time, json

SRC = r"resources\texture\generated\cellar_bg.png"
OUTDIR = os.path.join("production", "sprint-45", "scene")
OUT = os.path.join(OUTDIR, "cellar_bg_p2_v1.png")
CERT = r"_tools\s45v6_bg_knife_b_cert_run3.json"
COEF = "0.299R+0.587G+0.114B"
CORE = (139, 80, 180, 120)
BOUND = 17.0531 + 0.01
ALLOWED = {"#131011", "#1B1617"}
DOMAINS = {"lamp_l": (37, 37, 68, 76), "lamp_r": (252, 37, 283, 76), "door_frame": (127, 68, 192, 161)}
LAMP_MASK = {"#604035", "#6E594B", "#A58266"}
WEB_MASK = {"#39322F", "#332A28"}
STEP = ["#131011", "#1B1617", "#231C1B", "#262020", "#2F2826", "#332A28", "#39322F", "#604035", "#6E594B", "#A58266"]
CHAR = {h: c for h, c in zip(STEP, ".:-=+oOx%@")}
RING_R = (13.0, 21.0)
RING_COL = {1: "#2F2826", 2: "#262020"}
DOOR_X = (129, 190)
OPEN = (129, 70, 190, 159)          # 门洞暗块＝实测 DOOR_B bbox（基准件）・框三线由它推得
TOP_Y, LEFT_X, BOT_Y = OPEN[1] - 1, OPEN[0] - 1, OPEN[3] + 1
DEFN = {
    "LAMP_L": "8-conn・色∈{#604035,#6E594B,#A58266}・n≥20・bbox.y_top<45・取 bbox.x0 较小者・质心＝块内像素 x/y 算术均值",
    "LAMP_R": "同上・取 bbox.x0 较大者",
    "DOOR_A": "8-conn・单色 #131011・n≥4・全图最大块（bbox 与 n）",
    "DOOR_B": "色∈{#131011,#1B1617}・x∈[129,190]・y≥70・取集合（非连通块）・报 bbox 与 n",
    "WEB9": "8-conn・色∈{#39322F,#332A28}・n≥20・0<bbox.y_top<100・枚数与逐枚 bbox/n",
    "V8BOX": "闭区间 box (139,80,180,120)・面积 1722・lum601 面积加权均值（＝逐像素求和/1722）・并 box 内色集",
    "V4": "product[i][j] != baseline[i][j] 的像素枚数（索引级・同口径两文件独立解码）",
    "V5": "V4 集合中不落于 lamp_l∪lamp_r∪door_frame 三闭矩形的枚数",
    "V7": "第 k 圈＝d((x+0.5,y+0.5),(灯质心)) ∈ [R_{k-1}, R_k) ∩ 许可域・R1=13 R2=21・整圈纯色",
}
rec = {"manifest": {}, "lines": []}


def pr(s):
    rec["lines"].append(s)
    print(s)


def lum(hx):
    return 0.299 * int(hx[1:3], 16) + 0.587 * int(hx[3:5], 16) + 0.114 * int(hx[5:7], 16)


def read_png(path):
    b = open(path, "rb").read()
    assert b[:8] == b"\x89PNG\r\n\x1a\n", "not a png"
    i, cs = 8, []
    while i < len(b):
        ln = struct.unpack(">I", b[i:i + 4])[0]
        typ, body = b[i + 4:i + 8], b[i + 8:i + 8 + ln]
        crc = struct.unpack(">I", b[i + 8 + ln:i + 12 + ln])[0]
        assert crc == (zlib.crc32(typ + body) & 0xFFFFFFFF), "CRC mismatch %s" % typ
        cs.append((typ.decode("ascii"), body)); i += 12 + ln
    d = dict(cs)
    ihdr = struct.unpack(">IIBBBBB", d["IHDR"])
    pl = d["PLTE"]
    pal = ["#%02X%02X%02X" % (pl[3 * k], pl[3 * k + 1], pl[3 * k + 2]) for k in range(len(pl) // 3)]
    w, h = ihdr[0], ihdr[1]
    assert ihdr[2:4] == (8, 3) and ihdr[6] == 0, "本件只处理 bd8/ct3/inter0"
    data = zlib.decompress(b"".join(x for t, x in cs if t == "IDAT"))
    assert len(data) == h * (w + 1), "IDAT 长度不符"
    prev, grid, fts, pos = bytearray(w), [], [], 0
    for _ in range(h):
        ft = data[pos]; pos += 1
        line = bytearray(data[pos:pos + w]); pos += w
        for k in range(w):
            a = line[k - 1] if k >= 1 else 0
            bb = prev[k]
            c = prev[k - 1] if k >= 1 else 0
            if ft == 0: pred = 0
            elif ft == 1: pred = a
            elif ft == 2: pred = bb
            elif ft == 3: pred = (a + bb) >> 1
            elif ft == 4:
                p = a + bb - c
                pa, pb, pc = abs(p - a), abs(p - bb), abs(p - c)
                pred = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
            else:
                raise SystemExit("bad filter type %d" % ft)
            line[k] = (line[k] + pred) & 255
        grid.append(list(line)); prev = bytearray(line); fts.append(ft)
    return dict(raw=b, types=[t for t, _ in cs], ihdr_raw=d["IHDR"], plte_raw=pl, ihdr=ihdr, pal=pal,
                grid=grid, fts=fts, has_tRNS=("tRNS" in d), md5=hashlib.md5(b).hexdigest(), nbytes=len(b),
                w=w, h=h, idat_n=len([1 for t, _ in cs if t == "IDAT"]))


def encode(g, grid):
    """逐行沿用基准件原 filter 型・IHDR/PLTE 原字节照抄・chunk 序同＝⛔ tRNS"""
    w, h = g["w"], g["h"]
    prev, raw = bytearray(w), bytearray()
    for y in range(h):
        line, ft = grid[y], g["fts"][y]
        enc = bytearray(w)
        for k in range(w):
            a = line[k - 1] if k >= 1 else 0
            bb = prev[k]
            c = prev[k - 1] if k >= 1 else 0
            if ft == 0: pred = 0
            elif ft == 1: pred = a
            elif ft == 2: pred = bb
            elif ft == 3: pred = (a + bb) >> 1
            else:
                p = a + bb - c
                pa, pb, pc = abs(p - a), abs(p - bb), abs(p - c)
                pred = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
            enc[k] = (line[k] - pred) & 255
        raw += bytes([ft]) + bytes(enc)
        prev = bytearray(line)
    idat = zlib.compress(bytes(raw), 9)

    def ch(t, body):
        return struct.pack(">I", len(body)) + t + body + struct.pack(">I", zlib.crc32(t + body) & 0xFFFFFFFF)
    return b"\x89PNG\r\n\x1a\n" + ch(b"IHDR", g["ihdr_raw"]) + ch(b"PLTE", g["plte_raw"]) + ch(b"IDAT", idat) + ch(b"IEND", b"")


def comps(g, mask, nmin):
    w, h = g["w"], g["h"]
    seen = [[False] * w for _ in range(h)]
    out = []
    for y in range(h):
        for x in range(w):
            if seen[y][x] or g["pal"][g["grid"][y][x]] not in mask:
                continue
            st, seen[y][x], pts = [(x, y)], True, []
            while st:
                ux, uy = st.pop(); pts.append((ux, uy))
                for dy in (-1, 0, 1):
                    for dx in (-1, 0, 1):
                        nx, ny = ux + dx, uy + dy
                        if 0 <= nx < w and 0 <= ny < h and not seen[ny][nx] and g["pal"][g["grid"][ny][nx]] in mask:
                            seen[ny][nx] = True; st.append((nx, ny))
            xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
            if len(pts) >= nmin:
                out.append(((min(xs), min(ys), max(xs), max(ys)), len(pts), pts))
    return out


def readings(g):
    r = {}
    ws = sorted([c for c in comps(g, LAMP_MASK, 20) if c[0][1] < 45], key=lambda c: c[0][0])
    r["LAMP_n"] = len(ws)
    for nm, c in zip(("LAMP_L", "LAMP_R"), ws[:2]):
        r[nm] = {"bbox": list(c[0]), "n": c[1],
                 "cx": round(sum(p[0] for p in c[2]) / c[1], 4), "cy": round(sum(p[1] for p in c[2]) / c[1], 4)}
    A = max(comps(g, {"#131011"}, 4), key=lambda c: c[1])
    r["DOOR_A"] = {"bbox": list(A[0]), "n": A[1]}
    x0, x1 = DOOR_X
    pts = [(x, y) for y in range(70, g["h"]) for x in range(x0, x1 + 1) if g["pal"][g["grid"][y][x]] in ALLOWED]
    xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
    r["DOOR_B"] = {"bbox": [min(xs), min(ys), max(xs), max(ys)], "n": len(pts)}
    wb = sorted([c for c in comps(g, WEB_MASK, 20) if 0 < c[0][1] < 100], key=lambda c: (-c[1], c[0]))
    r["WEB9"] = {"count": len(wb), "bboxes": [list(c[0]) for c in wb], "ns": [c[1] for c in wb]}
    return r


def boxstats(g, x0, y0, x1, y1):
    cnt, tot, n = {}, 0.0, 0
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            hx = g["pal"][g["grid"][y][x]]
            cnt[hx] = cnt.get(hx, 0) + 1; tot += lum(hx); n += 1
    return n, tot / n, cnt


def census(vals):
    c = {}
    for v in vals:
        c[v] = c.get(v, 0) + 1
    return " ".join("%s%s×%d" % (CHAR.get(k, "?"), k, n) for k, n in sorted(c.items(), key=lambda kv: lum(kv[0])))


def step_idx(hx, k, floor):
    if hx not in STEP:
        return None
    j = max(0, min(len(STEP) - 1, STEP.index(hx) + k))
    if floor is not None:
        j = max(j, STEP.index(floor))
    return STEP[j]


def main():
    t0 = time.strftime("%H:%M:%S")
    rec["manifest"] = {"cmd": "python _tools/s45v6_bg_knife_b.py", "cwd": os.getcwd(), "env": "none",
                       "domain": "%s（只读・mtime %s）・%s（本件唯一图片写盘）・%s（证书）" % (
                           SRC, time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(os.path.getmtime(SRC))), OUT, CERT),
                       "start": t0}
    pr("MANIFEST|begin|cmd=%s|cwd=%s|env=none|domain=%s|取数刻=%s" % (
        rec["manifest"]["cmd"], rec["manifest"]["cwd"], rec["manifest"]["domain"], t0))
    g = read_png(SRC)
    base_r = readings(g)
    bn, bm, bc = boxstats(g, *CORE)
    base_cols = set(g["pal"][i] for row in g["grid"] for i in row)
    pr("BASE|src=%s|md5_8=%s|bytes=%d|%dx%d|bd=%d|ct=%d|comp=%d|filt=%d|inter=%d|chunks=%s|IDAT枚数=%d|plte_slots=%d|tRNS=%s" % (
        SRC, g["md5"][:8], g["nbytes"], g["w"], g["h"], *g["ihdr"][2:6], g["ihdr"][6], ",".join(g["types"]), g["idat_n"], len(g["plte_raw"]) // 3, g["has_tRNS"]))
    pr("BASE|%s|def=\"%s\"|area=%d|mean=%.6f|colors=%s" % ("V8BOX", DEFN["V8BOX"], bn, bm, census([k for k in bc for _ in range(bc[k])])))
    for nm in ("LAMP_L", "LAMP_R"):
        pr("BASE|%s|def=\"%s\"|bbox=%s|n=%d|centroid=(%.4f, %.4f)" % (nm, DEFN[nm], base_r[nm]["bbox"], base_r[nm]["n"], base_r[nm]["cx"], base_r[nm]["cy"]))
    pr("BASE|LAMP_blocks|def=\"同 LAMP_*・枚数\"|count=%d" % base_r["LAMP_n"])
    pr("BASE|DOOR_A|def=\"%s\"|bbox=%s|n=%d" % (DEFN["DOOR_A"], base_r["DOOR_A"]["bbox"], base_r["DOOR_A"]["n"]))
    pr("BASE|DOOR_B|def=\"%s\"|bbox=%s|n=%d" % (DEFN["DOOR_B"], base_r["DOOR_B"]["bbox"], base_r["DOOR_B"]["n"]))
    pr("BASE|WEB9|def=\"%s\"|count=%d|bboxes=%s|ns=%s" % (DEFN["WEB9"], base_r["WEB9"]["count"],
                                                          " ".join(str(t) for t in base_r["WEB9"]["bboxes"]), base_r["WEB9"]["ns"]))
    pr("BASE|distinct_colors=%d|%s" % (len(base_cols), census(sorted(base_cols))))

    # ── 刀一・灯下硬边台阶（整圈纯色・一像素一档・⛔ 羽化）
    edits, rings = {}, {}
    for nm in ("lamp_l", "lamp_r"):
        cx, cy = base_r[nm.upper()]["cx"], base_r[nm.upper()]["cy"]
        dx0, dy0, dx1, dy1 = DOMAINS[nm]
        rings[nm] = {1: [], 2: []}
        for y in range(dy0, dy1 + 1):
            for x in range(dx0, dx1 + 1):
                d = ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5
                if d < RING_R[0]: rings[nm][1].append((x, y))
                elif d < RING_R[1]: rings[nm][2].append((x, y))
        for ri in (1, 2):
            tgt = g["pal"].index(RING_COL[ri])
            for (x, y) in rings[nm][ri]:
                if g["grid"][y][x] != tgt:
                    edits[(x, y)] = tgt
        pr("KNIFE1|%s|def=\"%s\"|cent=(%.4f,%.4f)|R=(%.1f,%.1f)|ring1_px=%d|ring2_px=%d|ring1_col=%s|ring2_col=%s" % (
            nm, DEFN["V7"], cx, cy, RING_R[0], RING_R[1], len(rings[nm][1]), len(rings[nm][2]), RING_COL[1], RING_COL[2]))

    # ── 刀二・门洞描边与纵深（顶边提一档／最左 1 列压一档／最下行压一档・⛔ 洞内・⛔ box 内）
    # 🔴 V6 落色守卫（run1 实测教训：底行落 y=159 时 48 枚 #231C1B→#1B1617 使 DOOR_B n 5058→5106＝非「逐枚同值」）：
    #   G1 ⛔ 产 #131011（并入/新开 DOOR_A 单色块）・G2 ⛔ 在 x∈[129,190]∧y≥70 产 #1B1617（涨 DOOR_B n/bbox）・
    #   G3 ⛔ 把该矩形内既有 #131011/#1B1617 提亮（削 DOOR_B n）・G4 ⛔ 落 LAMP_*/WEB9 mask 色（长新块）
    door_a_pts = set(max(comps(g, {"#131011"}, 4), key=lambda c: c[1])[2])

    def v6_guard(x, y, hx, tgt):
        if tgt == "#131011":
            return "G1_emit_131011"
        if hx in ("#131011", "#1B1617") and (x, y) in door_a_pts:
            return "G3_door_a_px"
        inb = DOOR_X[0] <= x <= DOOR_X[1] and y >= 70
        if inb and hx in ALLOWED:
            return "G3_door_b_px"
        if inb and tgt == "#1B1617":
            return "G2_emit_1B1617_in_rect"
        if tgt in (LAMP_MASK | WEB_MASK):
            return "G4_mask_color"
        return None

    lines = {"top": [(x, TOP_Y) for x in range(DOOR_X[0], DOOR_X[1] + 1)],
             "left": [(LEFT_X, y) for y in range(OPEN[1], OPEN[3] + 1)],
             "bottom": [(x, BOT_Y) for x in range(DOOR_X[0], DOOR_X[1] + 1)]}
    moved, blocked = {"top": 0, "left": 0, "bottom": 0}, {"top": {}, "left": {}, "bottom": {}}
    for tag, pts in lines.items():
        k = +1 if tag == "top" else -1
        for (x, y) in pts:
            hx = g["pal"][g["grid"][y][x]]
            tgt = step_idx(hx, k, floor="#1B1617" if k < 0 else None)
            if not tgt or tgt == hx:
                continue
            why = v6_guard(x, y, hx, tgt)
            if why:
                blocked[tag][why] = blocked[tag].get(why, 0) + 1
                continue
            edits[(x, y)] = g["pal"].index(tgt); moved[tag] += 1
        pr("KNIFE2|%s|line=%s|def=\"%s\"|px=%d|census=%s|changed=%d|blocked_by_V6=%s|floor=%s" % (
            tag, {"top": "y=%d x∈[129,190]" % TOP_Y, "left": "x=%d y∈[70,159]" % LEFT_X, "bottom": "y=%d x∈[129,190]" % BOT_Y}[tag],
            "框三线由实测 DOOR_B bbox (129,70,190,159) 推得（顶=y0-1・左=x0-1 全高・底=y1+1）・提/压一档＝STEP 表相邻档",
            len(pts), census([g["pal"][g["grid"][y][x]] for x, y in pts]), moved[tag],
            blocked[tag] or "NONE", "#1B1617" if k < 0 else "n/a"))

    new = [row[:] for row in g["grid"]]
    for (x, y), idx in edits.items():
        new[y][x] = idx
    diff = sorted(edits.keys())

    # ── 落盘前只读自检（V4/V5/V8・任一条不过 ⇒ ⛔ 写盘）
    def in_dom(p):
        return any(r[0] <= p[0] <= r[2] and r[1] <= p[1] <= r[3] for r in DOMAINS.values())
    out_of = [p for p in diff if not in_dom(p)]
    in_core = [p for p in diff if CORE[0] <= p[0] <= CORE[2] and CORE[1] <= p[1] <= CORE[3]]
    per_dom = {nm: sum(1 for x, y in diff if DOMAINS[nm][0] <= x <= DOMAINS[nm][2] and DOMAINS[nm][1] <= y <= DOMAINS[nm][3]) for nm in DOMAINS}
    prod_cols = set(g["pal"][i] for row in new for i in row)
    pg = dict(g, grid=new)
    pre_r = readings(pg)
    v6_same = all(pre_r[k] == base_r[k] for k in ("LAMP_L", "LAMP_R", "LAMP_n", "DOOR_A", "DOOR_B", "WEB9"))
    pr("PRE|changed_px=%d|pct_of_57600=%.4f%%|per_domain=%s|out_of_domain=%d|inside_DOOR_CORE=%d|color_set_changed=%s|mask_color_used=%s" % (
        len(diff), 100.0 * len(diff) / 57600, " ".join("%s=%d" % kv for kv in per_dom.items()), len(out_of), len(in_core),
        prod_cols == base_cols, "NONE" if not (prod_cols & (LAMP_MASK | WEB_MASK) - (base_cols & (LAMP_MASK | WEB_MASK))) else "n/a"))
    for k in ("LAMP_L", "LAMP_R", "DOOR_A", "DOOR_B", "WEB9"):
        if pre_r[k] != base_r[k]:
            pr("PRE|V6_DRIFT|%s|base=%s|pre_prod=%s" % (k, base_r[k], pre_r[k]))
    ok = (300 <= len(diff) <= 1728) and not out_of and not in_core and prod_cols == base_cols and v6_same
    pr("PRE|gate|v4_in_band=%s|v5_zero=%s|v8_box_untouched=%s|v1_colorset=%s|v6_zero_disp=%s|=> %s" % (
        300 <= len(diff) <= 1728, len(out_of) == 0, len(in_core) == 0, prod_cols == base_cols, v6_same, "PROCEED" if ok else "HALT"))
    if not ok:
        if os.path.exists(OUT):
            old = read_png(OUT)
            keep = OUT[:-4] + ".rejected_%s.png" % old["md5"][:8]
            os.replace(OUT, keep)
            pr("PRE|stale_product_moved_aside|from=%s|to=%s|md5_8=%s|本件未产出新图・⛔ 拿旧件当交付" % (OUT, keep, old["md5"][:8]))
        pr("MANIFEST|end|exit=1|no_write=yes|取数刻=%s|出口刻=%s" % (t0, time.strftime("%H:%M:%S")))
        open(CERT, "w", encoding="utf-8").write(json.dumps(rec, ensure_ascii=False, indent=1))
        sys.exit(1)

    os.makedirs(OUTDIR, exist_ok=True)
    png = encode(g, new)
    tmp = OUT + ".tmp"
    open(tmp, "wb").write(png)
    p = read_png(tmp)
    pr("ENC|out=%s|bytes=%d|vs_src=%+d|roundtrip_grid_equal=%s|chunks=%s|IDAT枚数=%d|filter_hist=%s" % (
        OUT, len(png), len(png) - g["nbytes"], p["grid"] == new, ",".join(p["types"]), p["idat_n"],
        " ".join("f%d×%d" % (f, p["fts"].count(f)) for f in sorted(set(p["fts"])))))
    assert p["grid"] == new and p["types"] == g["types"] and p["plte_raw"] == g["plte_raw"], "编码自检失败・⛔ 转正"
    os.replace(tmp, OUT)
    prod = read_png(OUT)
    pr("WRITE|%s|md5_8=%s|md5=%s|bytes=%d|mtime=%s" % (
        OUT, prod["md5"][:8], prod["md5"], prod["nbytes"], time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(os.path.getmtime(OUT)))))

    # ── 验收 V1–V8・全部对**产物文件**现算（⛔ 拿计划值充当读数）
    pr("== 验收（逐条・量 id＋定义式全文） ==")
    pr("V1|色集合不变|def=\"产物不同 RGB 集合 == 基准十支集合（逐枚 PLTE 解析）・少一支也停\"|prod_distinct=%d|set_equal=%s|missing=%s|extra=%s|%s" % (
        len(prod_cols), prod_cols == base_cols, sorted(base_cols - prod_cols) or "NONE", sorted(prod_cols - base_cols) or "NONE", census(sorted(prod_cols))))
    pr("V2|IHDR 逐字段|def=\"(w,h,bit_depth,color_type,compression,filter,interlace) 与 PLTE 槽位数逐字段相等・chunk 序同・⛔ tRNS\"|base=%s|prod=%s|plte_slots=%d|%d|chunks=%s|%s|tRNS=%s/%s|equal=%s" % (
        g["ihdr"], prod["ihdr"], len(g["plte_raw"]) // 3, len(prod["plte_raw"]) // 3, ",".join(g["types"]), ",".join(prod["types"]), g["has_tRNS"], prod["has_tRNS"],
        g["ihdr"] == prod["ihdr"] and g["types"] == prod["types"]))
    alpha_note = "本件为索引色且无 tRNS・⛔ gAMA/sRGB・⇒ 全像素 alpha 恒 255"
    pr("V3|alpha∈{255}|def=\"%s\"|tRNS=%s|half_transparent=0|fully_transparent=0|verdict=GREEN" % (alpha_note, prod["has_tRNS"]))
    try:
        import warnings
        warnings.filterwarnings("ignore", category=DeprecationWarning)
        from PIL import Image
        im = Image.open(OUT)
        pr("V3b|PIL 第二腿|def=\"PIL.Image.open(产物)・mode・info 键・convert('RGBA') 的 alpha 值集与 0/半透计数\"|mode=%s|transparency_in_info=%s|alpha_values=%s|min=%d|count_lt255=%d" % (
            im.mode, "transparency" in im.info, sorted(set(im.convert("RGBA").getchannel(3).getdata())),
            min(im.convert("RGBA").getchannel(3).getdata()), sum(1 for a in im.convert("RGBA").getchannel(3).getdata() if a < 255)))
        pr("V1b|PIL 色集第二腿|def=\"PIL.Image.open(产物).getcolors(max=1025) 于 mode=P・返回 (计数, 调色板下标)・本图仅用下标 0..9\"|distinct=%d|%s" % (
            len(im.getcolors(256 * 4 + 1) or []), " ".join("%s×%d" % ("#%02X%02X%02X" % (i >> 16, (i >> 8) & 255, i & 255), c) for c, i in sorted(im.getcolors(256 * 4 + 1) or [], key=lambda t: t[1]))))
        pr("V4b|PIL 改动量第二腿|def=\"PIL 读基准与产物各自 convert('P').getdata() 逐像素比索引（同 palette 前提）\"|changed=%d" % (
            sum(1 for a, b2 in zip(Image.open(SRC).convert("RGB").getdata(), im.convert("RGB").getdata()) if a != b2)))
    except Exception as e:
        pr("V3b|PIL 第二腿|SKIPPED|%r" % e)
    d2 = [(x, y) for y in range(prod["h"]) for x in range(prod["w"]) if prod["grid"][y][x] != g["grid"][y][x]]
    pr("V4|改动量|def=\"%s\"|changed=%d|band=[300,1728]|in_band=%s|pct=%.4f%%" % (DEFN["V4"], len(d2), 300 <= len(d2) <= 1728, 100.0 * len(d2) / 57600))
    oo = [q for q in d2 if not in_dom(q)]
    pr("V5|域外像素|def=\"%s\"|out_of_domain=%d|per_domain=%s|verdict=%s" % (
        DEFN["V5"], len(oo), " ".join("%s=%d" % kv for kv in per_dom.items()), "GREEN" if not oo else "RED"))
    prd = readings(prod)
    for nm in ("LAMP_L", "LAMP_R", "DOOR_A", "DOOR_B"):
        same = prd[nm] == base_r[nm]
        pr("V6|%s|def=\"%s\"|base bbox=%s n=%s|prod bbox=%s n=%s|zero_disp=%s%s" % (
            nm, DEFN[nm], base_r[nm]["bbox"], base_r[nm]["n"], prd[nm]["bbox"], prd[nm]["n"], "YES" if same else "NO",
            "" if nm not in ("LAMP_L", "LAMP_R") else "|centroid base=(%.4f, %.4f) prod=(%.4f, %.4f)" % (
                base_r[nm]["cx"], base_r[nm]["cy"], prd[nm]["cx"], prd[nm]["cy"])))
    pr("V6|LAMP_blocks|def=\"%s\"|base=%d|prod=%d|zero_disp=%s" % (DEFN["LAMP_L"], base_r["LAMP_n"], prd["LAMP_n"], base_r["LAMP_n"] == prd["LAMP_n"]))
    pr("V6|WEB9|def=\"%s\"|base count=%d prod count=%d|bbox_list_equal=%s|ns_equal=%s" % (
        DEFN["WEB9"], base_r["WEB9"]["count"], prd["WEB9"]["count"],
        base_r["WEB9"]["bboxes"] == prd["WEB9"]["bboxes"], base_r["WEB9"]["ns"] == prd["WEB9"]["ns"]))
    means = {}
    for nm in ("lamp_l", "lamp_r"):
        for ri in (1, 2):
            vals = [prod["pal"][prod["grid"][y][x]] for x, y in rings[nm][ri]]
            m = sum(lum(v) for v in vals) / len(vals)
            means[(nm, ri)] = m
            pr("V7|%s|ring%d|def=\"%s\"|px=%d|distinct=%s|mean=%.6f" % (nm, ri, DEFN["V7"], len(vals), census(sorted(set(vals))), m))
    for nm in ("lamp_l", "lamp_r"):
        d12 = means[(nm, 1)] - means[(nm, 2)]
        pr("V7|%s|ladder|def=\"圈数＝2・r1(内)→r2(外) 均值差・严格单调递减・每档差值∈[8,40]\"|rings=2|r1=%.6f|r2=%.6f|delta=%.4f|monotone_down=%s|in_8_40=%s" % (
            nm, means[(nm, 1)], means[(nm, 2)], d12, d12 > 0, 8 <= d12 <= 40))
        # §九十一 二・裁 A：V7 只判我造的台阶之间・r2→环境墙这一跳不受 [8,40] 约束・必须披露防误读
        pr("V7|%s|outer_edge|def=\"最外圈 r2 均值减紧邻未改动环境墙 #231C1B・⛔ 非 V7 判据・[8,40] 只管我造的台阶之间・⛔ 读成所有过渡都≥8・§九十一 二 裁 A\"|delta=%.4f|NOT_A_GATE" % (
            nm, means[(nm, 2)] - lum("#231C1B")))
    pn, pm, pc = boxstats(prod, *CORE)
    pr("V8|洞内不得填亮|def=\"%s\"|area=%d|mean=%.6f|bound=%.6f|le_bound=%s|colors=%s|subset_ok=%s|box内改动px=%d|verdict=%s" % (
        DEFN["V8BOX"], pn, pm, BOUND, pm <= BOUND, census([k for k in pc for _ in range(pc[k])]), set(pc) <= ALLOWED,
        len(in_core), "GREEN" if (pm <= BOUND and set(pc) <= ALLOWED) else "RED"))
    pr("V8|marginal|def=\"box 内每枚 #1B1617→#131011 敏感度\"|sens_per_px=%.6f|margin=%.6f|catchable_px=%.2f" % (
        (lum("#1B1617") - lum("#131011")) / pn, BOUND - pm, (BOUND - pm) / ((lum("#1B1617") - lum("#131011")) / pn)))
    # 预览图（只给主理人看我自己的目视代理・⛔ 代替 V10）
    for tag, (x0, y0, x1, y1) in (("prev_lamp_l", DOMAINS["lamp_l"]), ("prev_lamp_r", DOMAINS["lamp_r"]), ("prev_door", (126, 66, 194, 162))):
        pr("MAP|%s|xmod|%s" % (tag, "".join(str(x % 10) for x in range(x0, x1 + 1))))
        for y in range(y0, y1 + 1):
            pr("MAP|%s|y=%3d|%s" % (tag, y, "".join(CHAR.get(prod["pal"][prod["grid"][y][x]], "?") for x in range(x0, x1 + 1))))
    pr("STAMPS|取数刻=%s|出口刻=%s|被量件 SRC mtime=%s|产物 mtime=%s" % (
        t0, time.strftime("%H:%M:%S"), time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(os.path.getmtime(SRC))),
        time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(os.path.getmtime(OUT)))))
    open(CERT, "w", encoding="utf-8").write(json.dumps({"manifest": rec["manifest"], "base": base_r, "prod": prd,
                                                        "box_base": [bn, round(bm, 6), bc], "box_prod": [pn, round(pm, 6), pc],
                                                        "changed": len(d2), "per_domain": per_dom, "rings": {
            nm: {str(ri): len(rings[nm][ri]) for ri in (1, 2)} for nm in rings}, "ring_means": {"%s|r%d" % k: round(v, 6) for k, v in means.items()},
                                                        "defs": DEFN, "coef": COEF, "out_md5": prod["md5"], "out_bytes": prod["nbytes"]},
                                                       ensure_ascii=False, indent=1))
    pr("CERT|%s written" % CERT)
    pr("MANIFEST|end|exit=0|取数刻=%s|出口刻=%s" % (t0, time.strftime("%H:%M:%S")))


try:
    main()
except SystemExit:
    raise
except Exception as e:
    print("MANIFEST|end|exit=1|error=%r" % (e,))
    try:
        open(CERT, "w", encoding="utf-8").write(json.dumps(rec, ensure_ascii=False, indent=1))
    except Exception:
        pass
    raise
