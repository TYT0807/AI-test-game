#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""只读探针：复现主理人 §九十一 三 目视发现的「光斑两端是平头」的账。

⛔ import 那把刀 —— `s45v6_bg_knife_b.py`:403 在模块层直接 `main()`，import 就会重跑一遍写盘。
   本件改为「截断到 main() 之前再 exec」，复用同一份尺源码（常量・read_png・readings 逐字同源），
   并把刀身 md5 打进 manifest・⛔ 拿副本当尺。

算三件事（全程只读）：
  1) 未被许可域裁切的完整 r2 环带像素枚数（几何全集）与其 x 跨度
  2) 被 DOMAINS 矩形切掉的枚数：按「只切 x（左右平头）」／「只切 y」／「合计」分账
  3) 切剩的环带里底色属于 LAMP_*/WEB9 mask 色的枚数（＝放开域宽后会长新块、需要守卫的那批）
"""
import os
import time

HERE = os.path.dirname(os.path.abspath(__file__))
KNIFE = os.path.join(HERE, "s45v6_bg_knife_b.py")
SRC = os.path.join(os.path.dirname(HERE), "resources", "texture", "generated", "cellar_bg.png")
OUT = os.path.join(HERE, "s45v6_r2clip_probe_run2.log")
t0 = time.strftime("%H:%M:%S")
lines = []


def pr(s):
    lines.append(s)
    print(s)


def load_knife():
    raw = open(KNIFE, "rb").read()
    txt = raw.decode("utf-8")
    mark = "\ntry:\n    main()"
    assert mark in txt, "刀身结构变了・⛔ 认这份源码还是那把尺"
    ns = {"__name__": "knife_under_probe", "__file__": KNIFE}
    exec(compile(txt[:txt.index(mark)], KNIFE, "exec"), ns)
    return ns, raw


def main():
    K, raw = load_knife()
    import hashlib
    g = K["read_png"](SRC)
    base = K["readings"](g)
    census = K["census"]
    pr("PROBE|manifest|cmd=python _tools/s45v6_r2clip_probe.py|cwd=D:/Create/Game/test-1|被扫域=%s(%s)・只读|尺源码=%s(%s/%d B)|取数刻=%s" % (
        "resources/texture/generated/cellar_bg.png", g["md5"][:8], "_tools/s45v6_bg_knife_b.py",
        hashlib.md5(raw).hexdigest()[:8], len(raw), t0))
    pr("PROBE|consts|DOMAINS=%s|RING_R=%s|LAMP_MASK=%s|WEB_MASK=%s" % (
        K["DOMAINS"], K["RING_R"], sorted(K["LAMP_MASK"]), sorted(K["WEB_MASK"])))
    pal, grid = g["pal"], g["grid"]
    hx = lambda x, y: pal[grid[y][x]]  # noqa: E731
    # WEB9 现行口径的实体成员（色∈WEB_MASK 的 8-conn 块・n≥20・0<bbox.y_top<100）
    web9_pts = set()
    web9_blocks = []
    for bb, n, pts in K["comps"](g, K["WEB_MASK"], 20):
        if 0 < bb[1] < 100:
            web9_pts.update(pts)
            web9_blocks.append((list(bb), n))
    pr("PROBE|web9|def=\"色∈{#39322F,#332A28} 8-conn・n>=20・0<bbox.y_top<100\"|blocks=%d|px=%d|bboxes=%s" % (
        len(web9_blocks), len(web9_pts), web9_blocks))
    for nm in ("lamp_l", "lamp_r"):
        b = base[nm.upper()]
        cx, cy = b["cx"], b["cy"]
        dx0, dy0, dx1, dy1 = K["DOMAINS"][nm]
        r0, r1 = K["RING_R"]
        full = [(x, y) for y in range(g["h"]) for x in range(g["w"])
                if r0 <= ((x + 0.5 - cx) ** 2 + (y + 0.5 - cy) ** 2) ** 0.5 < r1]
        keep = [p for p in full if dx0 <= p[0] <= dx1 and dy0 <= p[1] <= dy1]
        kset = set(keep)
        cut = [p for p in full if p not in kset]
        cut_xl = [p for p in full if dy0 <= p[1] <= dy1 and p[0] < dx0]
        cut_xr = [p for p in full if dy0 <= p[1] <= dy1 and p[0] > dx1]
        cut_y = [p for p in full if dx0 <= p[0] <= dx1 and not (dy0 <= p[1] <= dy1)]
        MASK = K["LAMP_MASK"] | K["WEB_MASK"]
        mask_clip = [p for p in keep if hx(p[0], p[1]) in MASK]
        mask_full = [p for p in full if hx(p[0], p[1]) in MASK]
        pr("R2|%s|cent=(%.4f,%.4f)|geom_x=[%.1f,%.1f]|geom_y=[%.1f,%.1f]|domain=[%d,%d]x[%d,%d]" % (
            nm, cx, cy, cx - r1, cx + r1, cy - r1, cy + r1, dx0, dx1, dy0, dy1))
        pr("R2|%s|full_annulus_px=%d|clipped_px=%d|cut_total=%d" % (nm, len(full), len(keep), len(cut)))
        pr("R2|%s|cut_head_flat|left_px=%d|right_px=%d|sum=%d|＝主理人称『域外被切 19/17』的口径（限定 y∈域内）・bbox=%s/%s" % (
            nm, len(cut_xl), len(cut_xr), len(cut_xl) + len(cut_xr),
            ([min(p[0] for p in cut_xl), min(p[1] for p in cut_xl), max(p[0] for p in cut_xl), max(p[1] for p in cut_xl)] if cut_xl else None),
            ([min(p[0] for p in cut_xr), min(p[1] for p in cut_xr), max(p[0] for p in cut_xr), max(p[1] for p in cut_xr)] if cut_xr else None)))
        pr("R2|%s|cut_by_y_only=%d|cut_total_minus_flat=%d（＝平头之外・被域上下边切掉的）" % (nm, len(cut_y), len(cut) - len(cut_xl) - len(cut_xr)))
        pr("R2|%s|mask_colors|in_clipped=%d[%s]|in_full=%d[%s]" % (
            nm, len(mask_clip), census(sorted(set(hx(x, y) for x, y in mask_clip))) if mask_clip else "NONE",
            len(mask_full), census(sorted(set(hx(x, y) for x, y in mask_full))) if mask_full else "NONE"))
        wc = [p for p in mask_clip if p in web9_pts]
        wf = [p for p in mask_full if p in web9_pts]
        pr("R2|%s|mask_px_in_a_WEB9_block(>=20 连通体・削它会动 V6|WEB9)|in_clipped=%d|in_full_if_widened=%d" % (nm, len(wc), len(wf)))
        pr("R2|%s|clipped_census=%s" % (nm, census([hx(x, y) for x, y in keep])))
    pr("PROBE|end|exit=0|只读未写盘・⛔ 产出任何图・⛔ 改 resources/|出口刻=%s" % time.strftime("%H:%M:%S"))
    open(OUT, "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
