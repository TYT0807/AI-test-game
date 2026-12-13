# -*- coding: utf-8 -*-
"""S46 前置盘点 K5′・逐族「源格 ↔ 屏上」换算口普查・只读・零依赖。

用法：python _tools/s45v6_scale128/s45v6_scale128_display.py <趟号>
主问＝_hero_scale() 是不是全项目唯一的换算口。本刀只列语句原文与分族归属，
倍数算式在 D9 段按现读常量代入（⛔ 估）。
"""
import hashlib
import os
import re
import struct
import sys
import time

ROOT = r"D:\Create\Game\test-1"
CLIP = 180

RUN = (sys.argv[1] if len(sys.argv) > 1 else "").strip()
assert RUN.isdigit(), "必须给十进制趟号：display.py <N>"
LOG = r"_tools\s45v6_scale128\s45v6_scale128_display_run%s.log" % RUN

FAMILY_RX = [
    ("hero", r"hero|_facing|player"),
    ("monster/enemy", r"monster|enemy|boss|slug_spawn|foe"),
    ("projectile", r"shot|bullet|slug|projectile|fushe|railgun|launcher|gun|arrow"),
    ("tile/world", r"TILES|瓦片|tile|floor|wall|dungeon|room"),
    ("vfx", r"vfx|fx|explos|爆炸|特效|trail|spark|glow"),
    ("ui/hud", r"icon|ui|hud|label|panel|tooltip|overlay|cursor|portrait|浮游炮|道具"),
    ("prop", r"chest|door|pedestal|merchant|掉落|drop|pickup|祭坛"),
]

_lines = []


def pr(s):
    _lines.append(s)


def gd_files():
    out = []
    base = os.path.join(ROOT, "scripts")
    for fn in sorted(os.listdir(base)):
        if fn.lower().endswith(".gd"):
            out.append(os.path.join(base, fn))
    return out


def png_dim(rel):
    b = open(os.path.join(ROOT, rel.replace("/", os.sep)), "rb").read(33)
    return struct.unpack(">II", b[16:24])


def main():
    t0 = time.time()
    assert not os.path.exists(os.path.join(ROOT, LOG)), "日志已在盘・⛔ 覆盖在册件: %s" % LOG
    os.chdir(ROOT)
    pr("== S46 K5′ 逐族显示尺寸换算口（只读）==")
    pr("MANIFEST|cmd=%s" % " ".join(sys.argv))
    pr("MANIFEST|cwd_at_start=%s" % os.getcwd())
    pr("MANIFEST|被量域=scripts/*.gd 全 39 枚（逐件报 CR/LF 形制）・resources/texture 图源实测")
    pr("MANIFEST|取数刻=%s" % time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(t0)))

    pr("")
    pr("D0|逐件行形制（🔴 CRLF 件与 LF 件混存・编辑必须逐件保持）")
    for p in gd_files():
        raw = open(p, "rb").read()
        pr("D0|%s|%s|%d B|LF %d|CR %d|%s" % (
            hashlib.md5(raw).hexdigest()[:8], os.path.basename(p), len(raw),
            raw.count(b"\n"), raw.count(b"\r"),
            "CRLF" if raw.count(b"\r") and raw.count(b"\r") == raw.count(b"\n") else
            ("LF" if raw.count(b"\r") == 0 else "MIXED🔴")))

    pr("")
    pr("D1|所有 .scale= 赋值（换算口的全集）・分族归属")
    for p in gd_files():
        rel = "scripts/" + os.path.basename(p)
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            if re.search(r"\.scale\s*=", ln):
                fams = ",".join(f for f, rx in FAMILY_RX if re.search(rx, ln, re.I)) or "未归类"
                pr("D1|%s:%d|%s|%s" % (rel, i, fams, ln.strip()[:CLIP]))

    pr("")
    pr("D2|贴图与 region 指定处（源格尺寸从哪来）")
    for p in gd_files():
        rel = "scripts/" + os.path.basename(p)
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            if re.search(r"\.texture\s*=|AtlasTexture|\.region\s*=|get_region\(|load\(\"res://[^\"]*\.png", ln):
                fams = ",".join(f for f, rx in FAMILY_RX if re.search(rx, ln, re.I)) or "未归类"
                pr("D2|%s:%d|%s|%s" % (rel, i, fams, ln.strip()[:CLIP]))

    pr("")
    pr("D3|_hero_scale 本体＋全部调用点原文")
    pl = os.path.join(ROOT, "scripts", "player.gd")
    lines = open(pl, "rb").read().decode("utf-8", "replace").splitlines()
    for i, ln in enumerate(lines, 1):
        if "_hero_scale" in ln or (705 <= i <= 716):
            pr("D3|scripts/player.gd:%d|%s" % (i, ln.strip()[:CLIP]))
    for p in gd_files():
        rel = "scripts/" + os.path.basename(p)
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            if "_hero_scale" in ln and rel != "scripts/player.gd":
                pr("D3|跨件调用 %s:%d|%s" % (rel, i, ln.strip()[:CLIP]))

    pr("")
    pr("D4|图源逐枚实测（被 D2 引到的 png）・源 px・是否方图")
    seen = set()
    for p in gd_files():
        txt = open(p, "rb").read().decode("utf-8", "replace")
        for m in re.finditer(r'res://([^"\']+\.png)', txt):
            rel = m.group(1)
            if rel in seen:
                continue
            fp = os.path.join(ROOT, rel.replace("/", os.sep))
            if not os.path.isfile(fp):
                seen.add(rel)
                pr("D4|%s|MISSING" % rel)
                continue
            w, h = png_dim(rel)
            seen.add(rel)
            pr("D4|%s|%dx%d|%s" % (rel, w, h, "方" if w == h else "非方"))

    pr("")
    pr("D5|UI 是否绕开相机（CanvasLayer／Control 树证据）")
    for p in gd_files():
        rel = "scripts/" + os.path.basename(p)
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            if re.search(r"CanvasLayer|custom_minimum_size|add_theme_font_size|\.size\s*=\s*Vector2", ln):
                pr("D5|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))
    scn = os.path.join(ROOT, "scene", "game.tscn")
    for i, ln in enumerate(open(scn, "rb").read().decode("utf-8", "replace").splitlines(), 1):
        if re.search(r"CanvasLayer|Camera2D|Zoom|zoom|TileMap|node_name", ln):
            pr("D5|scene/game.tscn:%d|%s" % (i, ln.strip()[:CLIP]))

    pr("")
    pr("D6|ZOOM 与 TILE 的行数口径双计（⛔ 单一口径冒充）")
    gm = os.path.join(ROOT, "scripts", "game_main.gd")
    txt = open(gm, "rb").read().decode("utf-8", "replace")
    gl = txt.splitlines()
    tl = sum(1 for ln in gl if re.search(r"\bTILE\b", ln))
    to = len(re.findall(r"\bTILE\b", txt))
    tc = sum(1 for ln in gl if re.search(r"\bTILE\b", ln) and not ln.strip().startswith("#"))
    pr("D6|game_main.gd TILE|命中行=%d|出现次=%d|非注释行=%d" % (tl, to, tc))
    tot = 0
    for p in gd_files():
        rel = "scripts/" + os.path.basename(p)
        t = open(p, "rb").read().decode("utf-8", "replace")
        n = len(re.findall(r"\bZOOM\b", t))
        if n:
            pr("D6|ZOOM|%s|出现次=%d|命中行=%d" % (rel, n, sum(1 for ln in t.splitlines() if re.search(r"\bZOOM\b", ln))))
            tot += n
    pr("D6|ZOOM 全仓出现次合计=%d" % tot)
    for name in ("HERO_ATLAS_CELL", "S_CELL", "HERO_CELL"):
        c = 0
        files = []
        for p in gd_files():
            t = open(p, "rb").read().decode("utf-8", "replace")
            n = len(re.findall(r"\b%s\b" % name, t))
            if n:
                c += n
                files.append("%s:%d" % (os.path.basename(p), n))
        pr("D6|%s|出现次=%d|%s" % (name, c, "・".join(files)))

    pr("")
    pr("D9|屏幕像素算式（按现读常量代入）・屏 px = 源 px × sprite.scale × ZOOM（UI 除外）")
    z = None
    for ln in gl:
        m = re.match(r"\s*const\s+ZOOM\s*:=\s*([0-9.]+)", ln)
        if m:
            z = float(m.group(1))
    hs = None
    for i, ln in enumerate(lines, 1):
        m = re.match(r"\s*return\s+([0-9.]+)\s*$", ln)
        if m and 709 <= i <= 714:
            hs = float(m.group(1))
    if z and hs:
        pr("D9|hero: 128 × %.2f × %.1f = %.1f 屏 px（世界占 %.2f 格 @TILE=16）" % (
            hs, z, 128 * hs * z, 128 * hs / 16.0))
        pr("D9|敌人群（源 32・无 scale）: 32 × 1.00 × %.1f = %.1f 屏 px" % (z, 32 * z))
        pr("D9|瓦片（源 16・无 scale）: 16 × 1.00 × %.1f = %.1f 屏 px" % (z, 16 * z))
        pr("D9|UI（Control・不吃相机 zoom）: 尺寸即 layout px × stretch 系数 1.00（1280×720 固定视口）= 屏 px 1:1")

    pr("")
    pr("EXIT|0")
    pr("MANIFEST|出口刻=%s・耗时=%.2fs" % (time.strftime("%Y-%m-%d %H:%M:%S", time.localtime()), time.time() - t0))
    with open(LOG, "wb") as f:
        f.write(("\n".join(_lines) + "\n").encode("utf-8"))
    sys.stdout.write("WROTE %s・%d 行・%d B\n" % (LOG, len(_lines) + 1,
                                                 os.path.getsize(os.path.join(ROOT, LOG))))


if __name__ == "__main__":
    main()
