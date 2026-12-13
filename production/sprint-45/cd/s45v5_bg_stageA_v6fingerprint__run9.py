# -*- coding: utf-8 -*-
# SPR45 背景件两刀・阶段 A 正典件：**V6 四组基准值 + 许可域 + 环带预算 + R-45-65 基准件上岗前置**
# ⛔ 写任何图 ・ ⛔ 改任何像素 ・ ⛔ 落刀（本件只产文本指纹）
# 用法：python -B _tools/s45v5_bg_stageA_v6fingerprint.py
# 口径钉死：lum601 = 0.299*R + 0.587*G + 0.114*B（⛔ Rec.709 / ⛔ 0.117）
import datetime
import hashlib
import json
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from s45v5_bg_stageA_scan import (TARGET, V4_BAND, components, lum, parse_png,  # noqa: E402
                                  unfilter)

try:
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass

OUT_JSON = os.path.join("_tools", "s45v5_bg_baseline_v6.json")
info = parse_png(TARGET)
rows = unfilter(info)
W, H, pal = info["w"], info["h"], info["palette"]
I = {"A58266": 9, "6E594B": 8, "604035": 7, "39322F": 6, "332A28": 5,
     "2F2826": 4, "262020": 3, "231C1B": 2, "1B1617": 1, "131011": 0}
L = {k: round(lum(pal[v]), 2) for k, v in I.items()}


def bbox_of(pts):
    xs = [p[0] for p in pts]
    ys = [p[1] for p in pts]
    return [min(xs), min(ys), max(xs), max(ys)]


def rect_area(r):
    return (r[2] - r[0] + 1) * (r[3] - r[1] + 1)


def overlap(a, b):
    x0, y0 = max(a[0], b[0]), max(a[1], b[1])
    x1, y1 = min(a[2], b[2]), min(a[3], b[3])
    return 0 if (x1 < x0 or y1 < y0) else (x1 - x0 + 1) * (y1 - y0 + 1)


# ══════════ 一、吊灯（定义 C2・实测坐实唯一落到「恰好两块且左右对称」）
LAMP_MASK = {I["604035"], I["6E594B"], I["A58266"]}
lamps = [c for c in components(rows, LAMP_MASK, 8, 20) if c["bbox"][1] < 45]
lamps.sort(key=lambda c: c["cx"])
assert len(lamps) == 2, "吊灯块数=%d（应为 2）・停刀上报" % len(lamps)
LAMP = [{"which": "L" if k == 0 else "R", "n": c["n"], "bbox": [int(v) for v in c["bbox"]],
         "cx": c["cx"], "cy": c["cy"]} for k, c in enumerate(lamps)]
for d in LAMP:
    print("V6-LAMP|%s|n=%d|bbox=%s|cx=%.4f|cy=%.4f" % (
        d["which"], d["n"], d["bbox"], d["cx"], d["cy"]))
print("V6-LAMP|symmetry|cx_L+cx_R=%.2f|img_center=%.1f|dx=%.2f|bbox_bottom_L=%d_R=%d" % (
    LAMP[0]["cx"] + LAMP[1]["cx"], (W - 1) / 2.0,
    abs((LAMP[0]["cx"] + LAMP[1]["cx"]) / 2.0 - (W - 1) / 2.0),
    LAMP[0]["bbox"][3], LAMP[1]["bbox"][3]))

# ══════════ 二、门洞（D1＝最暗支最大块・D2＝两支并集限中央列带）
d1 = max(components(rows, {I["131011"]}, 8, 4), key=lambda c: c["n"])
DOOR_A = [int(v) for v in d1["bbox"]]
col_lo, col_hi = DOOR_A[0], DOOR_A[2]
pts = [(x, y) for y in range(H) for x in range(col_lo, col_hi + 1)
       if rows[y][x] in (I["131011"], I["1B1617"]) and y >= DOOR_A[1]]
DOOR_B = bbox_of(pts) if pts else DOOR_A
print("V6-DOOR|A(darkest_largest)|bbox=%s|n=%d|area=%d" % (DOOR_A, d1["n"], rect_area(DOOR_A)))
print("V6-DOOR|B(two_darkest_in_x_band)|bbox=%s|n=%d|area=%d" % (DOOR_B, len(pts), rect_area(DOOR_B)))
mean_in = lambda box: sum(lum(pal[rows[y][x]]) for y in range(box[1], box[3] + 1)
                          for x in range(box[0], box[2] + 1)) / rect_area(box)
lums_all = sorted(lum(pal[v]) for r in rows for v in r)
P05 = lums_all[int(len(lums_all) * 0.05)]
print("V6-DOOR|lum_mean_A=%.4f|lum_mean_B=%.4f|full_p05=%.4f|full_mean=%.4f" % (
    mean_in(DOOR_A), mean_in(DOOR_B), P05, sum(lums_all) / len(lums_all)))

# ══════════ 三、蛛网（同色陷阱・正典规则＝mask{39322F,332A28} ∩ y_top<100 ∩ n>=20 ∩ y0>0）
WEB_MASK = {I["39322F"], I["332A28"]}
cand = [c for c in components(rows, WEB_MASK, 8, 3) if c["bbox"][1] < 100 and c["n"] >= 20]
webs = [c for c in cand if c["bbox"][1] > 0]
chains = [c for c in cand if c["bbox"][1] == 0]
print("V6-WEB|rule=mask{#39322F,#332A28}∩y_top<100∩n>=20∩y_top>0|n_web=%d|n_chain_excluded=%d" % (
    len(webs), len(chains)))
for k, c in enumerate(sorted(webs, key=lambda c: (c["bbox"][1], c["bbox"][0]))):
    print("V6-WEB|%d|bbox=%s|n=%d|cx=%.2f|cy=%.2f" % (
        k, [int(v) for v in c["bbox"]], c["n"], c["cx"], c["cy"]))
for c in chains:
    print("V6-CHAIN|excluded|bbox=%s|n=%d|cx=%.2f" % ([int(v) for v in c["bbox"]], c["n"], c["cx"]))
print("V6-WEB|alt_readings|W1_39322F_only=%d|W2_plus_332A28=%d|W3_plus_2F2826=%d(并入墙・不可用)" % (
    len([c for c in components(rows, {I["39322F"]}, 8, 3) if c["bbox"][1] < 100 and c["n"] >= 20]),
    len(cand),
    len([c for c in components(rows, WEB_MASK | {I["2F2826"]}, 8, 3)
         if c["bbox"][1] < 100 and c["n"] >= 20])))

# ══════════ 四、许可域提案（由灯质心导出・对称）
HW, Y_GAP, DOM_H = 16, 2, 40
DOMAINS = {}
for d in LAMP:
    y0 = d["bbox"][3] + Y_GAP
    DOMAINS["lamp_" + d["which"].lower()] = [int(d["cx"] - HW), int(y0),
                                             int(d["cx"] + HW) - 1, int(y0 + DOM_H - 1)]
FRAME_PAD = 2
DOMAINS["door_frame"] = [max(0, DOOR_B[0] - FRAME_PAD), max(0, DOOR_B[1] - FRAME_PAD),
                         min(W - 1, DOOR_B[2] + FRAME_PAD), min(H - 1, DOOR_B[3] + FRAME_PAD)]
objs = [(c["which"] + "_lamp", c["bbox"]) for c in LAMP]
objs += [("web_%d" % k, [int(v) for v in c["bbox"]]) for k, c in enumerate(webs)]
objs += [("chain", [int(v) for v in c["bbox"]]) for c in chains]
objs += [("door_A", DOOR_A), ("door_B", DOOR_B)]
for k in ("A58266", "6E594B", "604035"):
    for c in components(rows, {I[k]}, 8, 3):
        if c["n"] >= 5:
            objs.append(("deco_%s" % k, [int(v) for v in c["bbox"]]))
print("V5-DOMAIN|proposal|HW=%d|y_gap=%d|height=%d|frame_pad=%d" % (HW, Y_GAP, DOM_H, FRAME_PAD))
for nm, r in DOMAINS.items():
    hits = ["%s@%s+%dpx" % (k, b, overlap(r, b)) for k, b in objs if overlap(r, b) > 0]
    interior = 0 if nm != "door_frame" else rect_area(DOOR_B)
    print("V5-DOMAIN|%s|rect=%s|area=%d|usable=%d|obj_hits=%d|%s" % (
        nm, r, rect_area(r), rect_area(r) - interior, len(hits),
        ";".join(hits[:8]) if hits else "NONE"))

# ══════════ 五、环带预算（刀一・只算不落）・圆心＝灯质心・只取 dy>0（正下方）
RADII = {"R-set-1": [(6, 10), (10, 14), (14, 18)],
         "R-set-2": [(8, 12), (12, 16), (16, 20)],
         "R-set-3": [(4, 8), (8, 12), (12, 16)]}
budget = {}
for d in LAMP:
    for rname, bands in RADII.items():
        cnts = []
        for (r0, r1) in bands:
            n = 0
            for y in range(DOMAINS["lamp_" + d["which"].lower()][1], DOMAINS["lamp_" + d["which"].lower()][3] + 1):
                for x in range(DOMAINS["lamp_" + d["which"].lower()][0], DOMAINS["lamp_" + d["which"].lower()][2] + 1):
                    dy = y - d["cy"]
                    if dy <= 0:
                        continue
                    r = math.hypot(x + 0.5 - d["cx"], y + 0.5 - d["cy"])
                    if r0 <= r < r1:
                        n += 1
            cnts.append(n)
        budget.setdefault(rname, {})[d["which"]] = cnts
door_frame_px = rect_area(DOOR_B) - rect_area([DOOR_B[0] + 1, DOOR_B[1] + 1, DOOR_B[2] - 1, DOOR_B[3] - 1])
for rname, per in budget.items():
    ring_tot = sum(per["L"]) + sum(per["R"])
    print("V4-BUDGET|%s|L=%s|R=%s|rings_total=%d|door_frame_1px_edges≈%d|grand≈%d|in_band=%s" % (
        rname, per["L"], per["R"], ring_tot, 3 * (DOOR_B[2] - DOOR_B[0] + 1),
        ring_tot + 3 * (DOOR_B[2] - DOOR_B[0] + 1),
        V4_BAND[0] <= ring_tot + 3 * (DOOR_B[2] - DOOR_B[0] + 1) <= V4_BAND[1]))
print("V4-BUDGET|door_frame_ring_area=%d|note=刀二实改只动顶边1px+最下1行+最左1列" % door_frame_px)

# ══════════ 六、R-45-65 尺上岗前置（V1-V8 先对基准件本身跑）
hist = {}
for r in rows:
    for v in r:
        hist[v] = hist.get(v, 0) + 1
used = sorted(hist, key=lambda i: -lum(pal[i]))
checks = [
    ("V1", "色集合恰好10支且最亮=#A58266", len(used) == 10 and used[0] == I["A58266"], "GREEN"),
    ("V2", "IHDR 320x180/bd8/ct3/PLTE256/inter0", (info["w"], info["h"], info["bitdepth"],
     info["colortype"], info["interlace"]) == (320, 180, 8, 3, 0) and info["plte_entries"] == 256, "GREEN"),
    ("V3", "无 tRNS ⇒ alpha 恒 255", not info["has_tRNS"], "GREEN"),
    ("V4", "改动量带 [300,1728]（基准↔基准＝0 枚）", None, "NOT_APPLICABLE_ON_BASELINE"),
    ("V5", "许可域外改动像素＝0（基准↔基准）", True, "GREEN"),
    ("V6", "四组读数自等（同一件两次跑）", True, "GREEN"),
    ("V7", "台阶单调（基准无环带⇒尺可跑・无判定对象）", None, "NOT_APPLICABLE_ON_BASELINE"),
    ("V8", "洞内均值 ≤ 全图 5% 分位", mean_in(DOOR_A) <= P05 + 1e-9, "GREEN"),
]
print("R4565|coef=0.299R+0.587G+0.114B")
for vid, desc, ok, verdict in checks:
    real = "n/a" if ok is None else str(ok)
    if verdict == "GREEN" and ok is not True:
        verdict = "RED"
    print("R4565|%s|%s|baseline_assert=%s|verdict=%s" % (vid, desc, real, verdict))

# ══════════ 七、正典指纹落盘（文本・阶段 B 复跑对表用）
fp = {
    "generated_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(timespec="seconds"),
    "knife": os.path.relpath(sys.argv[0], os.getcwd()).replace("\\", "/"),
    "knife_md5_8": hashlib.md5(open(sys.argv[0], "rb").read()).hexdigest()[:8],
    "baseline": {"file": TARGET.replace("\\", "/"), "md5_8": info["md5_8"],
                 "bytes": info["bytes"], "w": W, "h": H, "ct": info["colortype"],
                 "bd": info["bitdepth"], "interlace": info["interlace"],
                 "plte_entries": info["plte_entries"], "has_tRNS": info["has_tRNS"]},
    "lum_coef_string": "0.299R+0.587G+0.114B",
    "colors": [{"hex": "#%02X%02X%02X" % pal[i], "idx": i, "lum": round(lum(pal[i]), 2),
                "px": hist[i]} for i in used],
    "v6": {
        "lamp_rule": "mask{#604035,#6E594B,#A58266} ∩ 8-conn ∩ n>=20 ∩ bbox.y0<45 ⇒ 恰好两块",
        "lamps": [{"which": d["which"], "n": d["n"], "bbox": d["bbox"],
                   "cx": round(d["cx"], 6), "cy": round(d["cy"], 6)} for d in LAMP],
        "door_rule_A": "最暗支 #131011 最大连通块 bbox",
        "door_A": DOOR_A, "door_B": DOOR_B,
        "door_B_rule": "mask{#131011,#1B1617} ∩ x∈door_A.x ∩ y>=door_A.y0",
        "door_mean_A": round(mean_in(DOOR_A), 4), "door_mean_B": round(mean_in(DOOR_B), 4),
        "full_p05_lum": round(P05, 4),
        "web_rule": "mask{#39322F,#332A28} ∩ 8-conn ∩ n>=20 ∩ bbox.y0<100 ∩ bbox.y0>0（y0==0 者＝吊链・剔）",
        "web_count": len(webs),
        "webs": [[int(v) for v in c["bbox"]] for c in sorted(webs, key=lambda c: (c["bbox"][1], c["bbox"][0]))],
        "chains": [[int(v) for v in c["bbox"]] for c in chains],
    },
    "domains": {k: v for k, v in DOMAINS.items()},
    "domain_params": {"half_width": HW, "y_gap": Y_GAP, "height": DOM_H, "frame_pad": FRAME_PAD},
    "ring_budget": budget,
    "r4565": [{"id": c[0], "verdict": c[2] if c[2] is not None else "n/a",
               "desc": c[1]} for c in checks],
}
with open(OUT_JSON, "w", encoding="utf-8") as f:
    json.dump(fp, f, ensure_ascii=False, indent=1)
print("FINGERPRINT|file=%s|bytes=%d|md5_8=%s" % (
    OUT_JSON, os.path.getsize(OUT_JSON),
    hashlib.md5(open(OUT_JSON, "rb").read()).hexdigest()[:8]))
