# -*- coding: utf-8 -*-
"""S46 前置盘点 K4／K5／K6・瓦片与碰撞字段原文 ＋ 可视区算式 ＋ 三线冲突面・只读・零依赖。

用法：python _tools/s45v6_scale128/s45v6_scale128_tile.py <趟号>
K6 交集需同趟号的 bind 日志在场；不在则该段标 UNEXECUTED（⛔ 拿记忆当交集结果）。
"""
import hashlib
import math
import os
import re
import struct
import sys
import time

ROOT = r"D:\Create\Game\test-1"
CLIP = 200
GM = os.path.join(ROOT, "scripts", "game_main.gd")
AS = os.path.join(ROOT, "scripts", "assets.gd")
PG = os.path.join(ROOT, "project.godot")
SCN = os.path.join(ROOT, "scene", "game.tscn")
BIND = r"_tools\s45v6_scale128\s45v6_scale128_bind_run%s.log"

RUN = (sys.argv[1] if len(sys.argv) > 1 else "").strip()
assert RUN and RUN.isdigit(), "必须给十进制趟号：tile.py <N>"
LOG = r"_tools\s45v6_scale128\s45v6_scale128_tile_run%s.log" % RUN

_lines = []


def pr(s):
    _lines.append(s)


def rd(p):
    return open(p, "rb").read().decode("utf-8", "replace").splitlines()


def ident(p):
    raw = open(p, "rb").read()
    return hashlib.md5(raw).hexdigest()[:8], len(raw), raw.count(b"\n"), raw.count(b"\r")


def png_dim(rel):
    p = os.path.join(ROOT, rel)
    b = open(p, "rb").read(33)
    w, h = struct.unpack(">II", b[16:24])
    return w, h


def dump(path, rel, lo, hi, tag):
    lines = rd(path)
    for j in range(max(0, lo - 1), min(len(lines), hi)):
        pr("%s|   %s:%d|%s" % (tag, rel, j + 1, lines[j][:CLIP]))


def main():
    t0 = time.time()
    assert not os.path.exists(os.path.join(ROOT, LOG)), "日志已在盘・⛔ 覆盖在册件: %s" % LOG
    os.chdir(ROOT)
    pr("== S46 K4 可视区 ＋ K5 瓦片/碰撞 ＋ K6 三线冲突面（只读）==")
    pr("MANIFEST|cmd=%s" % " ".join(sys.argv))
    pr("MANIFEST|cwd_at_start=%s" % os.getcwd())
    pr("MANIFEST|被量域=scripts/game_main.gd・scripts/assets.gd・scene/game.tscn・project.godot・resources/texture 瓦片图")
    pr("MANIFEST|取数刻=%s" % time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(t0)))

    # ---------- K4 ----------
    pr("")
    pr("K4|project.godot 相关字段原文")
    for i, ln in enumerate(rd(PG), 1):
        if re.search(r"window/size|window/stretch|viewport_width|viewport_height", ln):
            pr("K4|   project.godot:%d|%s" % (i, ln.strip()))
    pr("K4|camera zoom 设定处原文（哪个文件哪条语句设的）")
    zconst = None
    for path, rel in ((GM, "scripts/game_main.gd"), (AS, "scripts/assets.gd")):
        for i, ln in enumerate(rd(path), 1):
            m = re.match(r"^\s*const\s+ZOOM\s*:=\s*([0-9.]+)", ln)
            if m:
                zconst = float(m.group(1))
                pr("K4|   %s:%d|%s" % (rel, i, ln.strip()))
            if re.search(r"\.zoom\s*=|zoom\s*=\s*Vector2", ln):
                pr("K4|   %s:%d|%s" % (rel, i, ln.strip()))
    tile = None
    for i, ln in enumerate(rd(GM), 1):
        m = re.match(r"^\s*const\s+TILE\s*:=\s*([0-9]+)", ln)
        if m:
            tile = int(m.group(1))
            pr("K4|   scripts/game_main.gd:%d|%s" % (i, ln.strip()))
    w, h = 1280, 720
    for i, ln in enumerate(rd(PG), 1):
        m = re.match(r"window/size/viewport_width\s*=\s*(\d+)", ln.strip())
        if m:
            w = int(m.group(1))
        m = re.match(r"window/size/viewport_height\s*=\s*(\d+)", ln.strip())
        if m:
            h = int(m.group(1))
    if zconst is not None and tile is not None:
        ww, wh = w / zconst, h / zconst
        pr("K4|算式|可见世界宽=viewport_w/zoom=%d/%.1f=%.2f px・高=%d/%.1f=%.2f px" % (w, zconst, ww, h, zconst, wh))
        for g in (tile, 64, 128):
            pr("K4|算式|格=%d ⇒ 宽向 %.2f 格（floor %d）・高向 %.2f 格（floor %d）・整屏约 %.2f 格" % (
                g, ww / g, math.floor(ww / g), wh / g, math.floor(wh / g), (ww / g) * (wh / g)))
        pr("K4|算式|注：floor 为「完整格」上限・实际渲染含半格边缘")

    # ---------- K5 ----------
    pr("")
    pr("K5|盘上是否存在 .tres／.tscn 形态的 TileSet 资源？（现扫全仓非 .godot）")
    tres = []
    for r, _d, fs in os.walk(ROOT):
        if ".godot" in r or "_backup" in r:
            continue
        for fn in fs:
            if fn.lower().endswith((".tres", ".tscn")):
                tres.append(os.path.join(r, fn))
    tile_keys = []
    for p in tres:
        try:
            txt = open(p, "rb").read().decode("utf-8", "replace")
        except OSError:
            continue
        for i, ln in enumerate(txt.splitlines(), 1):
            if re.search(r"texture_region_size|tile_size|TileSet|collision_layer|collision_mask|navigation|custom_data", ln, re.I):
                tile_keys.append((os.path.relpath(p, ROOT).replace("\\", "/"), i, ln.strip()[:CLIP]))
    pr("K5|扫到 .tres/.tscn 件数（⛔ .godot／⛔ _backup）=%d" % len(tres))
    pr("K5|其中含瓦片/碰撞/导航字段=%d 条" % len(tile_keys))
    for rel, i, ln in tile_keys[:40]:
        pr("K5|字段|%s:%d|%s" % (rel, i, ln))
    if len(tile_keys) > 40:
        pr("K5|…另 %d 条未列" % (len(tile_keys) - 40))

    pr("")
    pr("K5|TileSet 在代码里构建・构造段逐字原文（game_main.gd）")
    anchors = [i for i, ln in enumerate(rd(GM), 1) if "TileSet.new()" in ln or "texture_region_size" in ln or "add_collision_polygon" in ln]
    pr("K5|锚点行=%s" % anchors)
    if anchors:
        lo = max(1, min(anchors) - 6)
        hi = max(anchors) + 26
        dump(GM, "scripts/game_main.gd", lo, hi, "K5")
    pr("K5|全仓 TILE 参与的空间算术原文（每处带文件行号）・判定列同 bind 的规则表")
    for path, rel in ((GM, "scripts/game_main.gd"), (AS, "scripts/assets.gd")):
        for i, ln in enumerate(rd(path), 1):
            if re.search(r"\bTILE\b", ln) and re.search(r"\*|/|%|Vector2|Rect2|position|global|offset|Polygon|region|size", ln):
                pr("K5|TILE算式|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))
    pr("K5|碰撞多边形字面量原文（⛔ 由 TILE 推导 ⇒ 尺寸变了它不动）")
    for path, rel in ((GM, "scripts/game_main.gd"), (AS, "scripts/assets.gd")):
        for i, ln in enumerate(rd(path), 1):
            if re.search(r"set_collision_polygon_points|add_collision_polygon|PackedVector2Array|RectangleShape2D|Vector2\(\s*-\s*8", ln):
                pr("K5|碰撞|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))
    pr("K5|图源解析：src.texture = Assets.T_TILES → 定义原文 → 实测尺寸")
    for i, ln in enumerate(rd(AS), 1):
        if "T_TILES" in ln:
            pr("K5|T_TILES|%s:%d|%s" % ("scripts/assets.gd", i, ln.strip()[:CLIP]))
    for i, ln in enumerate(rd(AS), 1):
        m = re.search(r'(res://[^"\']*\.png)', ln)
        if m and "TILES" in ln.upper():
            rel = m.group(1).replace("res://", "").replace("/", os.sep)
            if os.path.exists(os.path.join(ROOT, rel)):
                dw, dh = png_dim(rel.replace(os.sep, "/"))
                md, bs, lf, cr = ident(os.path.join(ROOT, rel))
                pr("K5|图源|%s|%dx%d|%s|%d B|cols@16=%d rows@16=%d cols@128=%s rows@128=%s" % (
                    m.group(1), dw, dh, md, bs, dw // 16, dh // 16, dw / 128.0, dh / 128.0))
    pr("K5|寻路／网格化是否用像素尺度（现扫关键词）")
    for path, rel in ((GM, "scripts/game_main.gd"), (AS, "scripts/assets.gd")):
        for i, ln in enumerate(rd(path), 1):
            if re.search(r"nav|A\*|astar|pathfind|grid", ln, re.I) and re.search(r"16|64|128|TILE|CELL|/\s*\d|/\*", ln):
                pr("K5|寻路|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))

    # ---------- K6 ----------
    pr("")
    pr("K6|die 接位批候选面（按 §九十五 与点单正档已裁事实列，⛔ 已开工）")
    die_set = ["resources/texture/hero128_atlas.png", "scripts/assets.gd",
               "_tools/zhuliren_scratch/build_hero128.py", "production/sprint-21/SPR21-FROZEN.md5"]
    for x in die_set:
        p = os.path.join(ROOT, x.replace("/", os.sep))
        if os.path.exists(p):
            md, bs, lf, cr = ident(p)
            pr("K6|die件|%s|%s|%d B|LF %d|CR %d" % (x, md, bs, lf, cr))
        else:
            pr("K6|die件|%s|MISSING" % x)
    bl = os.path.join(ROOT, BIND % RUN)
    if not os.path.exists(bl):
        pr("K6|交集=UNEXECUTED・同趟 bind 日志不在盘（%s）・⛔ 拿记忆当交集" % BIND % RUN)
    else:
        must = set()
        for ln in open(bl, "rb").read().decode("utf-8", "replace").splitlines():
            if ln.startswith("K2|") and "|必改|" in ln:
                must.add(ln.split("|")[1])
        pr("K6|bind 必改文件集=%d 枚" % len(must))
        for x in sorted(must):
            pr("K6|必改件|%s" % x)
        inter = sorted(must & set(die_set))
        pr("K6|die 接位 ∩ 128 迁移（必改集）=%d 枚" % len(inter))
        for x in inter:
            pr("K6|CONFLICT|%s" % x)
        pr("K6|注：⛔ 自行排先后・交集非空即报主理人裁（§九十五 三）")

    pr("")
    pr("K6|同屏两种精度分布（现网实测）・逐件原文锚点见 census")
    for rel, side in (("resources/texture/hero128_atlas.png", "128 格(图集 512x768)"),
                      ("resources/texture/瓦片.png", "TILE=16 网格"),
                      ("resources/texture/monsters", "敌人群・见 census 逐枚")):
        p = os.path.join(ROOT, rel.replace("/", os.sep))
        if os.path.isfile(p):
            dw, dh = png_dim(rel)
            pr("K6|精度|%s|%dx%d|%s" % (rel, dw, dh, side))
        else:
            pr("K6|精度|%s|（目录或非单件）|%s" % (rel, side))
    pr("K6|显示侧缩放原文（sprite scale／region 换算）・判「128 画到 16 格要不要缩」")
    for path, rel in ((GM, "scripts/game_main.gd"), (AS, "scripts/assets.gd"),
                      (os.path.join(ROOT, "scripts", "player.gd"), "scripts/player.gd")):
        for i, ln in enumerate(rd(path), 1):
            if re.search(r"\.scale\s*=\s*Vector2|scale\s*=\s*Vector2\(", ln):
                pr("K6|缩放|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))

    pr("")
    pr("EXIT|0")
    pr("MANIFEST|出口刻=%s・耗时=%.2fs" % (time.strftime("%Y-%m-%d %H:%M:%S", time.localtime()), time.time() - t0))
    with open(LOG, "wb") as f:
        f.write(("\n".join(_lines) + "\n").encode("utf-8"))
    sys.stdout.write("WROTE %s・%d 行・%d B\n" % (LOG, len(_lines) + 1,
                                                 os.path.getsize(os.path.join(ROOT, LOG))))


if __name__ == "__main__":
    main()
