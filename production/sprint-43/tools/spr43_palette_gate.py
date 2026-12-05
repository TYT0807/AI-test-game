#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""spr43_palette_gate.py —— 调色板交集闸（裁-41 / 裁-52 / 裁-53）

判据只有一条：既能红、又不崩。红牌＝判定汇总＋逐件指纹＋非零退出，⛔ 拿 traceback 当裁定。

右侧集合（渲染契约在册色名）取自本文件的显式名单 RENDERER_PALETTE，出处
`_tools/spr25_art_gen.py:31-41`。⛔ 从工具反射里长出来（`dir()`／`hasattr`／正则扫大写）：
实测 `dir()` 首字母大写过滤＝13 名（含 `:28` PNG_SIG 与 `:44` class Sheet），
全大写过滤＝12 名（含 PNG_SIG），两者都把文件头魔数当色。反射在本件只用于
「发现未登记的增/缩」（G3），⛔ 充当许可集本身。

用法：python spr43_palette_gate.py <frame_table.json> [...]
      python spr43_palette_gate.py --scan <dir> [...]
退出码：0 全绿／1 红牌／2 本件自身崩（打印原因，⛔ traceback）
"""
import hashlib
import io
import json
import os
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

RENDERER = os.path.join("_tools", "spr25_art_gen.py")
RULER = os.path.join("_tools", "spr42_gemini_inbox", "audit_frame_table.py")

# 唯一真相：渲染器模块级 4 元组赋值（name, 文件, 磁盘行号）
RENDERER_PALETTE = [
    ("CLR", RENDERER, 31),
    ("INK", RENDERER, 32),
    ("GREY", RENDERER, 33),
    ("BROWN", RENDERER, 34),
    ("STONE", RENDERER, 35),
    ("BONE", RENDERER, 36),
    ("RUST", RENDERER, 37),
    ("RUST_DIM", RENDERER, 38),
    ("LIT", RENDERER, 39),
    ("CYAN", RENDERER, 40),
    ("COPPER", RENDERER, 41),
]

# 尺子侧许可集（带出处，供双向 diff；⛔ 当渲染器可用集）
RULER_SLOTS_DECL = ["CLR", "INK", "GREY", "BROWN", "STONE", "BONE", "RUST",
                    "RUST_DIM", "LIT", "CYAN", "COPPER", "RED", "RED_DIM"]
RULER_SLOTS_SPAN = (30, 33)
RULER_W8R_PALETTE_SPAN = (167, 167)

# 仅 W8R 重做线可用：谁用谁声明（声明通道＝表里 sheet == "W8R.png"，尺子 :523 同判）
W8R_ONLY = ["RED", "RED_DIM"]
W8R_DECLARE_SHEET = "W8R.png"

# 盘上现存的两套色板（都带出处行号，现读校验）：越界名的标签只能从这里量，⛔ 硬编
BOARDS = [
    ("miner", RENDERER, 31, 41),
    ("fold", os.path.join("_tools", "spr42_remake", "fold_gen.py"), 22, 24),
]
# 已声明的消费端（板 → 文件:行）：用来区分「已在渲染路径」与「仅在设内」
CONSUMERS = {
    "miner": [(os.path.join("_tools", "spr42_gemini_inbox", "w8_assemble.py"), 46, 47),
              (os.path.join("_tools", "spr42_gemini_inbox", "gate_row08.py"), 19, 20)],
    "fold": [(os.path.join("_tools", "spr42_measure", "board.py"), 34, 34),
             (os.path.join("_tools", "spr42_remake", "hero_atlas_v3.py"), 190, 190)],
}

PRIMS = ("box", "hline", "vline", "put", "erase")

RED_LINES = []


def red(tag, msg):
    RED_LINES.append((tag, msg))
    print("RED  [%s] %s" % (tag, msg))


def read_lines(rel):
    full = os.path.join(ROOT, rel)
    if not os.path.isfile(full):
        raise IOError("缺件 " + rel)
    with io.open(full, encoding="utf-8") as fh:
        return fh.read().split("\n")


def fp(rel):
    raw = open(os.path.join(ROOT, rel), "rb").read()
    return len(raw), hashlib.md5(raw).hexdigest()


def gate_startup():
    pal = [n for n, _, _ in RENDERER_PALETTE]
    if len(pal) != len(set(pal)):
        red("G0", "本件名单自身有重复名")

    n_ren, h_ren = fp(RENDERER)
    n_rul, h_rul = fp(RULER)
    print("渲染器 %s  %d B  md5 %s" % (RENDERER, n_ren, h_ren))
    print("尺子   %s  %d B  md5 %s" % (RULER, n_rul, h_rul))

    rl = read_lines(RENDERER)
    for name, _, lineno in RENDERER_PALETTE:
        ln = rl[lineno - 1] if 0 < lineno <= len(rl) else ""
        if not re.match(r"^%s\s*=\s*\(" % re.escape(name), ln):
            red("G2", "在册名 %s 的出处 %s:%d 现读不是它的赋值行：\n     现读 = %r" % (name, RENDERER, lineno, ln[:60]))

    ul = read_lines(RULER)
    span = "\n".join(ul[RULER_SLOTS_SPAN[0] - 1:RULER_SLOTS_SPAN[1]])
    missing = [x for x in RULER_SLOTS_DECL if '"%s"' % x not in span]
    if missing:
        red("G2", "尺子侧出处 %s:%d-%d 现读缺名 %s（名单已漂，须重锚）" % (RULER, RULER_SLOTS_SPAN[0], RULER_SLOTS_SPAN[1], missing))
    extra_in_ruler = re.findall(r'"([A-Z][A-Z0-9_]*)"', span)
    drift = sorted(set(extra_in_ruler) - set(RULER_SLOTS_DECL))
    if drift:
        red("G2", "尺子侧现读多出未登记名 %s（尺子被改过，本件名单未跟上）" % drift)

    ruler_extras = sorted(set(RULER_SLOTS_DECL) - set(pal))
    pal_extras = sorted(set(pal) - set(RULER_SLOTS_DECL))
    print("双向 diff  尺子侧多（渲染器无名）= %s" % ruler_extras)
    print("           渲染器侧多（尺子不认）  = %s" % pal_extras)
    if pal_extras:
        red("G1", "渲染器在册名⛔ 在尺子许可集里：%s ⇒ 这些色的表恒被尺子拒，闸与尺子打架" % pal_extras)
    unaccounted = sorted(set(ruler_extras) - set(W8R_ONLY))
    if unaccounted:
        red("G1", "尺子许可集多出无名越界者 %s（既非渲染器在册、又未列入 W8R 专用表）⇒ 尺子过、渲染器炸" % unaccounted)

    mod_path = os.path.join(ROOT, "_tools")
    if mod_path not in sys.path:
        sys.path.insert(0, mod_path)
    try:
        import spr25_art_gen as ART
    except Exception as exc:
        red("G3", "渲染器导入失败 %s: %s" % (type(exc).__name__, exc))
        return
    for name in pal:
        v = getattr(ART, name, None)
        ok = isinstance(v, tuple) and len(v) == 4 and all(isinstance(i, int) and 0 <= i <= 255 for i in v)
        if not ok:
            red("G3", "在册名 %s 现读值不是 4 字节色元组（%r）⇒ 在册≠实存" % (name, v))
    undeclared = sorted(n for n in dir(ART)
                        if n[:1].isupper() and n not in pal and n not in ("PNG_SIG",)
                        and isinstance(getattr(ART, n), tuple) and len(getattr(ART, n)) == 4)
    if undeclared:
        red("G3", "渲染器里出现未登记的 4 元组名 %s ⇒ 契约增色未走本件名单（⛔ 靠反射自动放行）" % undeclared)

    body = "\n".join("%d\t%s" % (i + 1, l) for i, l in enumerate(rl))
    print("\n渲染器体内消费（剔定义行 :31-41）")
    unused = []
    for name in pal:
        hits = [i for i, l in enumerate(rl, 1)
                if re.search(r"\b%s\b" % re.escape(name), l) and not (31 <= i <= 41)]
        if not hits:
            unused.append(name)
        print("  %-9s 引用 %2d 处  %s" % (name, len(hits), hits[:10]))
    print("在册未用（显式记账，⛔ 默默缩集）= %s" % unused)


def scan_table(rel):
    full = rel if os.path.isabs(rel) else os.path.join(ROOT, rel)
    raw = open(full, "rb").read()
    size, digest = len(raw), hashlib.md5(raw).hexdigest()
    try:
        t = json.loads(raw.decode("utf-8"))
    except Exception as exc:
        return {"file": rel, "size": size, "md5": digest, "verdict": "RED",
                "reasons": ["JSON 解析失败 %s: %s" % (type(exc).__name__, exc)],
                "used": [], "over": [], "declared_ok": []}
    pal = set(n for n, _, _ in RENDERER_PALETTE)
    sheet = t.get("sheet") or ""
    declares_w8r = sheet.endswith(W8R_DECLARE_SHEET)
    used, bad_prim, empty_frames = [], [], []
    for f in t.get("frames") or []:
        ops = list(f.get("ops") or [])
        ops += list(f.get("patch_ops") or [])
        if not ops:
            empty_frames.append(f.get("frame", "?"))
        for op in ops:
            o = op.get("o")
            if o not in PRIMS:
                bad_prim.append("%s@frame%s" % (o, f.get("frame", "?")))
            c = op.get("c")
            if isinstance(c, str) and c not in [x[0] for x in used]:
                used.append((c, sheet))
    names = sorted(n for n, _ in used)
    over_raw = [n for n in names if n not in pal]
    declared_ok = [n for n in over_raw if declares_w8r and n in W8R_ONLY]
    over = [n for n in over_raw if n not in declared_ok]
    reasons = []
    if over:
        in_ruler = [n for n in over if n in RULER_SLOTS_DECL]
        msg = "越界色名 %s（⛔ 渲染器无此名，getattr 即 AttributeError）" % over
        if in_ruler:
            msg += " ｜尺子许可集却含 %s ⇒ **尺子过、渲染器炸**" % in_ruler
        else:
            msg += " ｜尺子许可集亦不含（自创色名）"
        reasons.append(msg)
    if declared_ok:
        reasons.append("声明式放行 %s（sheet=%s 走 W8R 重做线，未并入基础色板）" % (declared_ok, sheet))
    if bad_prim:
        reasons.append("非法图元 %s" % sorted(set(bad_prim)))
    if empty_frames and not used:
        reasons.append("无可判面：帧 %s 既无 ops 也无 patch_ops ⇒ 色名闸空跑，⛔ 记绿" % empty_frames)
        verdict = "RED"
    else:
        verdict = "RED" if (over or bad_prim) else "GREEN"
    return {"file": rel, "size": size, "md5": digest, "sheet": sheet, "used": names,
            "over": over, "declared_ok": declared_ok, "verdict": verdict, "reasons": reasons}


def collect(dirs):
    out = []
    for d in dirs:
        base = d if os.path.isabs(d) else os.path.join(ROOT, d)
        for dp, _dn, fn in os.walk(base):
            for f in sorted(fn):
                if f.endswith(".json"):
                    out.append(os.path.join(dp, f))
    return out


def is_frame_table(path):
    try:
        with io.open(path, encoding="utf-8") as fh:
            t = json.load(fh)
    except Exception:
        return False
    if not isinstance(t, dict):
        return False
    fr = t.get("frames")
    return isinstance(fr, list) and any(
        isinstance(x, dict) and (isinstance(x.get("ops"), list) or isinstance(x.get("patch_ops"), list))
        for x in fr)


def board_names():
    out = {}
    for tag, rel, lo, hi in BOARDS:
        try:
            lines = read_lines(rel)
        except Exception as exc:
            red("G4", "板 %s 出处 %s:%d-%d 读不到：%s" % (tag, rel, lo, hi, exc))
            continue
        block = lines[lo - 1:hi]
        if tag == "miner":
            names = [m.group(1) for l in block
                     for m in [re.match(r"^([A-Z][A-Z0-9_]*)\s*=\s*\(", l)] if m]
        else:
            names = re.findall(r'"([A-Z][A-Z0-9_]*)"\s*:', "\n".join(block))
        if not names:
            red("G4", "板 %s 出处 %s:%d-%d 现读不含任何色名（行号已漂）" % (tag, rel, lo, hi))
        out[tag] = names
        print("板 %-6s %s:%d-%d  ⇒ %d 名 %s" % (tag, rel, lo, hi, len(names), names))
    for tag, refs in CONSUMERS.items():
        for rel, lo, hi in refs:
            try:
                lines = read_lines(rel)
                body = "\n".join(lines[lo - 1:hi])
            except Exception as exc:
                red("G4", "消费端 %s 读不到：%s" % (rel, exc))
                continue
            if not body.strip():
                red("G4", "消费端 %s:%d-%d 现读为空行（行号已漂）" % (rel, lo, hi))
    return out


def main():
    args = sys.argv[1:]
    print("== spr43_palette_gate 启动（显式名单＋出处行号，⛔ 反射取许可集）==")
    gate_startup()
    print("\n盘上现存色板（现读校验出处行号）")
    boards = board_names()

    scan_mode = "--scan" in args
    if scan_mode:
        args.remove("--scan")
    if not args:
        red("USAGE", "缺参数：给 frame_table.json 路径，或 --scan <dir>")
    targets = args
    if scan_mode:
        cands = collect(args)
        targets = [p for p in cands if is_frame_table(p)]
        print("\n回扫候选 %d 件（*.json）⇒ 帧表形状命中 %d 件" % (len(cands), len(targets)))

    results = []
    for p in targets:
        rel = os.path.relpath(p, ROOT).replace(os.sep, "/")
        try:
            results.append(scan_table(p))
        except Exception as exc:
            results.append({"file": rel, "size": -1, "md5": "-", "verdict": "RED",
                            "used": [], "over": [], "declared_ok": [],
                            "reasons": ["读取失败 %s: %s" % (type(exc).__name__, exc)]})
    print("\n== 逐件 ==")
    for r in results:
        print("%-5s %s  %d B  md5 %s" % (r["verdict"], r["file"], r["size"], r["md5"]))
        print("       用色 %s" % r["used"])
        if r.get("declared_ok"):
            print("       声明式放行 %s" % r["declared_ok"])
        for x in r["reasons"]:
            print("       · %s" % x)

    if scan_mode and results:
        agg = {}
        for r in results:
            for n in r["over"]:
                agg.setdefault(n, []).append(r["file"])
        print("\n== 越界色名汇总（全库回扫口径）==")
        if not agg:
            print("  越界名 = 0 件")
        pal_set = set(n for n, _, _ in RENDERER_PALETTE)
        for n in sorted(agg):
            home = [t for t, ns in boards.items() if n in ns]
            if not home:
                label = "两板皆无 ⇒ 自创色名"
            else:
                used_by = []
                for t in home:
                    for rel, lo, hi in CONSUMERS.get(t, []):
                        used_by.append("%s:%d-%d" % (rel.replace(os.sep, "/"), lo, hi))
                state = "已在渲染路径（消费端见下）" if used_by else "仅在设内（无已声明消费端）"
                label = "在册于 %s 板 / %s" % (home, state)
            print("  %-9s %2d 件  %s" % (n, len(agg[n]), label))
            print("      基准板（miner）含该名 = %s ｜尺子 SLOTS 含 = %s"
                  % (n in pal_set, n in RULER_SLOTS_DECL))
            for t in home:
                for rel, lo, hi in CONSUMERS.get(t, []):
                    print("      %s 板消费端 %s:%d-%d" % (t, rel.replace(os.sep, "/"), lo, hi))
            for f in agg[n][:8]:
                print("      %s" % f)
            if len(agg[n]) > 8:
                print("      …另 %d 件" % (len(agg[n]) - 8))

    n_red = sum(1 for r in results if r["verdict"] == "RED")
    startup_red = sum(1 for t, _ in RED_LINES if t.startswith("G"))
    print("\n== 判定汇总 ==")
    print("启动闸（G0/G1/G2/G3）红项 = %d ｜扫描件 = %d ｜红件 = %d ｜绿件 = %d"
          % (startup_red, len(results), n_red, len(results) - n_red))
    print("结论：%s" % ("**红 —— 尺子过、渲染器炸**" if (n_red or startup_red) else "绿"))
    if n_red or startup_red:
        return 1
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except SystemExit:
        raise
    except Exception as exc:
        print("GATE-CRASH %s: %s" % (type(exc).__name__, exc))
        print("结论：红（本件自身未能完成判定，⛔ 当绿）")
        sys.exit(2)
