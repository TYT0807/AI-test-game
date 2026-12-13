# -*- coding: utf-8 -*-
"""S46 前置盘点 K2／K3・代码侧尺寸绑定普查 ＋ 冻结爆炸半径・只读・零依赖。

用法：python _tools/s45v6_scale128/s45v6_scale128_bind.py <趟号>
判定三态由本文件 §RULES 的规则表机械推导（⛔ 手写每行结论），规则表原文打进日志头，
主理人重跑必得同一张表。
"""
import hashlib
import os
import re
import sys
import time

ROOT = r"D:\Create\Game\test-1"
FROZEN = r"production\sprint-21\SPR21-FROZEN.md5"
SCAN_DIRS = [r"scripts", r"scene"]
CLIP = 168

RUN = (sys.argv[1] if len(sys.argv) > 1 else "").strip()
assert RUN and RUN.isdigit(), "必须给十进制趟号：bind.py <N>"
LOG = r"_tools\s45v6_scale128\s45v6_scale128_bind_run%s.log" % RUN

# ---- 被搜的词（主理人给的 10 条 ＋ 我补的 16 家族：现网网格实测是 16 不是 64）----
PATS = [
    ("P01", r"Vector2\(\s*64"),
    ("P02", r"Vector2i\(\s*64"),
    ("P03", r"region_size"),
    ("P04", r"\*\s*64\b"),
    ("P05", r"/\s*64\b"),
    ("P06", r"\bCELL"),
    ("P07", r"\bTILE\b"),
    ("P08", r"\bframe\b"),
    ("P09", r"scale\s*="),
    ("P10", r"[Zz]oom"),
    ("P11", r"Vector2\(\s*16"),
    ("P12", r"Vector2i\(\s*16"),
    ("P13", r"\*\s*16\b"),
    ("P14", r"/\s*16\b"),
    ("P15", r"%\s*16\b"),
    ("P16", r"\b(8|16|32|64|128|256|512)\b"),
    ("P17", r"tile_size"),
    ("P18", r"Vector2\(\s*-\s*8"),
]
SPATIAL = {"P01", "P02", "P03", "P04", "P05", "P11", "P12", "P13", "P14", "P15", "P17", "P18"}
KEYWORDS = {"P06", "P07", "P08", "P09", "P10"}
CONSTDEF = re.compile(r"^\s*(const|var)\s+\w*(TILE|CELL|ZOOM|SIZE|REGION|SCALE|GRID)\w*\s*[:=]", re.I)
NUMTOK = re.compile(r"\b(8|16|32|64|128|256|512)\b")

_lines = []


def pr(s):
    _lines.append(s)


def ident(p):
    raw = open(p, "rb").read()
    return hashlib.md5(raw).hexdigest()[:8], len(raw), raw.count(b"\n"), raw.count(b"\r")


def files():
    out = []
    for d in SCAN_DIRS:
        base = os.path.join(ROOT, d)
        for r, _ds, fs in os.walk(base):
            for fn in fs:
                if fn.lower().endswith((".gd", ".tscn")):
                    out.append(os.path.join(r, fn))
    return sorted(out)


def verdict(ln, pats):
    s = ln.strip()
    if s.startswith("#"):
        return "待定", "注释行・是否随迁改写文字未有点单（⛔ 记「不改」会把腐烂的读数留在生产文件里）"
    if s.startswith("##"):
        return "待定", "文档注释・同上"
    has_spatial = bool(set(pats) & SPATIAL)
    has_num = bool(NUMTOK.search(s))
    if CONSTDEF.match(s):
        return "必改", "R2 网格／尺度常量定义"
    if has_spatial and has_num:
        return "必改", "R1 空间算术含尺度字面量"
    if has_spatial:
        return "必改", "R1 空间字段名（region_size／tile_size）"
    if set(pats) & KEYWORDS and has_num:
        return "待定", "R4 关键词＋数字・但该数字是否＝像素尺度未证（需读赋值链）"
    if set(pats) & KEYWORDS:
        return "不改", "R5 仅关键词命中・无尺度字面量・值由常量推导"
    return "不改", "R6 只命中 P16 泛数字档・无空间语义"


def main():
    t0 = time.time()
    assert not os.path.exists(os.path.join(ROOT, LOG)), "日志已在盘・⛔ 覆盖在册件: %s" % LOG
    os.chdir(ROOT)
    fm, fb, flf, fcr = ident(FROZEN)
    pr("== S46 K2 代码侧尺寸绑定 ＋ K3 冻结爆炸半径（只读）==")
    pr("MANIFEST|cmd=%s" % " ".join(sys.argv))
    pr("MANIFEST|cwd_at_start=%s" % os.getcwd())
    pr("MANIFEST|python=%s" % sys.version.split()[0])
    pr("MANIFEST|被量域=scripts/**.gd ＋ scene/**.tscn（⛔ 含 _tools／_backup／addons／production）")
    pr("MANIFEST|取数刻=%s" % time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(t0)))
    pr("RULES|R1 空间算术含尺度字面量⇒必改・R2 尺度常量定义⇒必改・R3 注释⇒待定・R4 关键词＋数字⇒待定(缺赋值链证)・R5 仅关键词⇒不改・R6 泛数字⇒不改")
    pr("RULES|词表 P01..P18 原文见下表・P11..P15/P18 是编程侧补的 16 家族（理由见 K0）")

    fl = files()
    pr("")
    pr("K0|现网网格基线（⛔ 按单里「64 格制」预填）・逐字原文：")
    for p in fl:
        rel = os.path.relpath(p, ROOT).replace("\\", "/")
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            if re.match(r"^\s*const\s+(TILE|ZOOM|HERO_ATLAS_CELL|HERO_CELL)\b", ln):
                pr("K0|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))

    hitfiles = set()
    pr("")
    pr("K2|cols=file|line|判定|依据|命中词|语句原文")
    n_by = {"必改": 0, "不改": 0, "待定": 0}
    n_rows = 0
    for p in fl:
        rel = os.path.relpath(p, ROOT).replace("\\", "/")
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            pats = [pid for pid, rx in PATS if re.search(rx, ln)]
            if not pats:
                continue
            v, why = verdict(ln, pats)
            n_rows += 1
            n_by[v] += 1
            hitfiles.add(rel)
            pr("K2|%s|%d|%s|%s|%s|%s" % (rel, i, v, why, ",".join(pats), ln.strip()[:CLIP]))
    pr("")
    pr("K2SUM|rows=%d|必改=%d|待定=%d|不改=%d|命中文件数=%d" % (
        n_rows, n_by["必改"], n_by["待定"], n_by["不改"], len(hitfiles)))
    pr("K2SUM|词表原文|" + "・".join("%s=%s" % (a, b) for a, b in PATS))

    pr("")
    pr("K3|冻结表现读（⛔ 用单里的 34、⛔ 用 39，一律现读）")
    raw = open(FROZEN, "rb").read().decode("utf-8", "replace")
    lines = [x for x in raw.split("\n")]
    nonempty = [x for x in lines if x.strip()]
    gd = [x for x in nonempty if x.strip().lower().endswith(".gd")]
    paths = [x.split("*", 1)[1].strip() for x in gd if "*" in x]
    pr("K3|file=%s|%s|%d B|LF %d|CR %d|%s" % (FROZEN.replace("\\", "/"), fm, fb, flf, fcr,
                                              time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(FROZEN)))))
    pr("K3|物理行数(含末行无换行)=%d|非空行=%d|.gd 结尾行=%d|唯一路径=%d" % (
        len(lines), len(nonempty), len(gd), len(set(paths))))
    pr("K3|首枚=%s|末枚=%s" % (nonempty[0][:70], nonempty[-1][:70]))
    inter = sorted(hitfiles & set(x.replace("\\", "/") for x in paths))
    pr("K3|K2命中∩冻结=%d 枚" % len(inter))
    for x in inter:
        pr("K3|FROZEN_HIT|%s" % x)
    pr("K3|K2命中但不在冻结表=%d 枚" % len(hitfiles - set(x.replace("\\", "/") for x in paths)))
    for x in sorted(hitfiles - set(p.replace("\\", "/") for p in paths)):
        pr("K3|NOT_FROZEN|%s" % x)

    pr("")
    pr("K3E1|SMOKE_META_FINGERPRINT 构成本文（逐字・±22 行）・判「含不含尺寸／图集项」")
    gm = os.path.join(ROOT, "scripts", "game_main.gd")
    gl = open(gm, "rb").read().decode("utf-8", "replace").splitlines()
    for i, ln in enumerate(gl, 1):
        if "SMOKE_META_FINGERPRINT" in ln:
            pr("K3E1|锚|%s:%d|%s" % ("scripts/game_main.gd", i, ln.strip()[:CLIP]))
            for j in range(max(0, i - 1 - 22), min(len(gl), i + 22)):
                pr("K3E1|   %d|%s" % (j + 1, gl[j][:CLIP]))

    pr("")
    pr("K3DECL|探针 declared 计数原文（判「是否含图集条目数」）")
    for p in fl:
        rel = os.path.relpath(p, ROOT).replace("\\", "/")
        for i, ln in enumerate(open(p, "rb").read().decode("utf-8", "replace").splitlines(), 1):
            if "declared" in ln.lower():
                pr("K3DECL|%s:%d|%s" % (rel, i, ln.strip()[:CLIP]))

    pr("")
    pr("EXIT|0")
    pr("MANIFEST|出口刻=%s・耗时=%.2fs" % (time.strftime("%Y-%m-%d %H:%M:%S", time.localtime()), time.time() - t0))
    with open(LOG, "wb") as f:
        f.write(("\n".join(_lines) + "\n").encode("utf-8"))
    sys.stdout.write("WROTE %s・%d 行・%d B\n" % (LOG, len(_lines) + 1,
                                                 os.path.getsize(os.path.join(ROOT, LOG))))


if __name__ == "__main__":
    main()
