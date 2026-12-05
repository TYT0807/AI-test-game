#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""spr43_palette_gate.py —— 调色板交集闸（裁-41 / 裁-52 / 裁-53 → 本版按裁-63…裁-67 重写）

判据只有一条：既能红、又不崩。红牌＝判定汇总＋逐件指纹＋非零退出，⛔ 拿 traceback 当裁定。

【路径口径】参数先按**当前工作目录**原样解析，落不到再按**仓根**拼；两处都落不到 ⇒ 记「读不到」。
【退出码】0 全绿 ／ 1 有红件 ／ 3 闸自身锚点失效（本轮未对任何件作出有效判定，⛔ 计入红件）
         ／ 4 只有读不到件 ／ 5 只有不判收件 ／ 6 有判收不成立件（裁-93 ②）／ 2 本件自身崩（打印原因，⛔ traceback）
【裁-85】夹具件按**显式文件名前缀**单列：`PROBE_`／`CTRL_`／`ZHULIREN_PROBE_`／`STAIRSAMPLE_`；⛔ 凭「像不像夹具」判断。
         裁-90 ① 另点名补入五个完整文件名（`BOB_BAD_shift2`／`BOB_control_walk`／`NEGATIVE_control_box_stack`／
         `POSITIVE_control_stair_humanoid`／`SELFTEST_min_stable_outline_walk`）；夹具红件不单独触发退出码 1（裁-90 ② 已确认）。
         夹具件仍逐件过闸、判红照样进明细并单列计数，只是⛔ 计入红件／绿件分母、⛔ 单独触发退出码 1（要它参与 rc 请另裁）。
         混炉时优先级：3 > 1 > 6 > 4 > 5。
【裁-93】判收前提腿（正本：`SPR43_主理人裁定_裁93至96_尺版本字段与预览绑定.md`，裁定选项 a）：
         每件判收件必须带 `meta.caliber.ruler_md5`，且值＝**本次现跑的尺 md5**；缺字段／非字符串／对不上 ⇒ 该件
         归类「判收不成立」，单列计数、⛔ 进绿件分母、⛔ 进红件分母、触发退出码 6。
         ⛔ 不开豁免名单、⛔ 不因「分母好看」放软、⛔ 不因件多而只抽样。
         取值口径：本仓裁定与判卡一律用 **8 位短式** md5（如 `9bfed4ba`），故接受「完整 32 位相等」或「≥8 位十六进制前缀相等」；
         短于 8 位、非十六进制、或前缀不符 ⇒ 一律不成立（此长度口径为主理人未裁项，见回报 §16.4）。
         色名／图元越界的**事实**不随归类改写而消失：`pre_caliber` 保留落腿前的归类，判定汇总里印「其中本应红 M 件」并逐件列名。
【裁-64】「尺子过」只能由**现跑尺子取 verdict** 得出；静态名单只印「尺子许可集含该名」。
【裁-63】许可集按**目标渲染器**判：声明位＝表内 `meta.renderer`；缺字段一律按生产渲染器（最严）；
         ⛔ 从 sheet 名／文件名／目录推断；声明为非生产渲染器 ⇒ 「不判收」，⛔ 判绿。
【裁-66】尺子侧一律结构锚（正则定位 `SLOTS = [` 到匹配的 `]`）；渲染器侧保留行号锚＋G2 现读校验。
【裁-67】色键显式白名单 `COLOR_KEYS = ("c",)`；非色键上出现形如色名的值 ⇒ 红（防 schema 漂移恒绿）。

用法：python production/sprint-43/tools/spr43_palette_gate.py <frame_table.json> [...]
      python production/sprint-43/tools/spr43_palette_gate.py --scan <dir> [...]
"""
import hashlib
import io
import json
import os
import re
import subprocess
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

RENDERER = os.path.join("_tools", "spr25_art_gen.py")
RULER = os.path.join("_tools", "spr42_gemini_inbox", "audit_frame_table.py")
PROD_RENDERER = "_tools/spr25_art_gen.py"

# 唯一真相：生产渲染器模块级 4 元组赋值（name, 文件, 磁盘行号）——裁-53 钉的显式名单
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
# 生产渲染器可用图元（def 行号锚；`taper`／`slope` 不在此列）
RENDERER_PRIMS = [("put", RENDERER, 49), ("erase", RENDERER, 54), ("box", RENDERER, 60),
                  ("hline", RENDERER, 65), ("vline", RENDERER, 69)]
# 尺子侧锚点全为结构锚（裁-66），⛔ 写死行号
RULER_SLOTS_ANCHOR = re.compile(r"^[ \t]*SLOTS[ \t]*=[ \t]*\[")
RULER_CONTRACT_ANCHOR = re.compile(r"^[ \t]*RENDERER_CONTRACT_SLOTS[ \t]*=[ \t]*\[")

COLOR_KEYS = ("c",)
NON_COLOR_UPPER = ("PNG_SIG",)   # 反射会误当色名的模块级常量（spr25_art_gen.py:28）

G_FAILS = []   # 闸自身锚点/契约失效（G 类）
RULER_SLOTS_CACHE = []   # 由 gate_startup 的结构锚现读填入，⛔ 写死
RULER_MD5_CACHE = []     # 由 gate_startup 现读填入＝本次判收所用尺 md5（裁-93 ②），⛔ 写死


def gfail(tag, msg):
    G_FAILS.append(tag)
    print("闸失效[%s] %s" % (tag, msg))


def read_lines(rel):
    full = rel if os.path.isabs(rel) else os.path.join(ROOT, rel)
    if not os.path.isfile(full):
        raise IOError("缺件 " + rel)
    with io.open(full, encoding="utf-8") as fh:
        return fh.read().split("\n")


def fp(rel):
    raw = open(os.path.join(ROOT, rel), "rb").read()
    return len(raw), hashlib.md5(raw).hexdigest()


def struct_list(lines, anchor):
    """从 anchor 命中的 `[` 起，读到配平的 `]`，返回 (起行, 止行, 引号内大写名列表, 原文)。"""
    start = None
    for i, l in enumerate(lines, 1):
        if anchor.match(l):
            start = i
            break
    if start is None:
        return None
    depth = 0
    buf = []
    for j in range(start, len(lines) + 1):
        for ch in lines[j - 1]:
            if ch == "[":
                depth += 1
            if depth:
                buf.append(ch)
            if ch == "]":
                depth -= 1
                if depth == 0:
                    span = "".join(buf)
                    return start, j, re.findall(r'"([A-Za-z0-9_]+)"', span), span
    return None


def gate_startup():
    pal = [n for n, _, _ in RENDERER_PALETTE]
    if len(pal) != len(set(pal)):
        gfail("G0", "本件名单自身有重复名")
    prims = [n for n, _, _ in RENDERER_PRIMS]
    if len(prims) != len(set(prims)):
        gfail("G0", "图元名单自身有重复名")

    try:
        n_ren, h_ren = fp(RENDERER)
        n_rul, h_rul = fp(RULER)
    except Exception as exc:
        gfail("G1", "契约文件读不到：%s" % exc)
        return
    print("生产渲染器 %s  %d B  md5 %s" % (RENDERER.replace(os.sep, "/"), n_ren, h_ren))
    print("判收尺子   %s  %d B  md5 %s" % (RULER.replace(os.sep, "/"), n_rul, h_rul))
    RULER_MD5_CACHE.append(h_rul)   # 裁-93 ②：本轮所有件的判收前提都对齐这一个 md5

    rl = read_lines(RENDERER)
    for name, _, lineno in RENDERER_PALETTE:
        ln = rl[lineno - 1] if 0 < lineno <= len(rl) else ""
        if not re.match(r"^%s\s*=\s*\(" % re.escape(name), ln):
            gfail("G2", "在册名 %s 的出处 %s:%d 现读不是它的赋值行（现读 %r）" % (name, RENDERER.replace(os.sep, "/"), lineno, ln[:48]))
    for name, _, lineno in RENDERER_PRIMS:
        ln = rl[lineno - 1] if 0 < lineno <= len(rl) else ""
        if not re.match(r"^\s*def\s+%s\s*\(" % re.escape(name), ln):
            gfail("G2", "图元 %s 的出处 %s:%d 现读不是它的 def 行（现读 %r）" % (name, RENDERER.replace(os.sep, "/"), lineno, ln[:48]))

    ul = read_lines(RULER)
    slots = struct_list(ul, RULER_SLOTS_ANCHOR)
    if slots is None:
        gfail("G6", "尺子侧结构锚失效：%s 里定位不到 `SLOTS = [`" % RULER.replace(os.sep, "/"))
        return
    s_lo, s_hi, ruler_names, _ = slots
    RULER_SLOTS_CACHE.extend(ruler_names)
    print("尺子 SLOTS（结构锚现读）%s:%d-%d ⇒ %d 名 %s" % (RULER.replace(os.sep, "/"), s_lo, s_hi, len(ruler_names), ruler_names))
    if "SLOTS" in "".join(ruler_names):
        gfail("G6", "尺子 SLOTS 锚读到了自身名字，锚点吃歪")
    contract = struct_list(ul, RULER_CONTRACT_ANCHOR)
    if contract is None:
        gfail("G6", "尺子侧 RENDERER_CONTRACT_SLOTS 锚失效（工坊未落该名单）")
    else:
        c_lo, c_hi, contract_names, _ = contract
        print("尺子 RENDERER_CONTRACT_SLOTS（结构锚现读）%s:%d-%d ⇒ %d 名 %s"
              % (RULER.replace(os.sep, "/"), c_lo, c_hi, len(contract_names), contract_names))
        if sorted(contract_names) != sorted(pal):
            gfail("G1", "两域各自声明的生产渲染器契约不平：本件多 %s ／ 尺子多 %s ⇒ 有一侧名单已烂"
                  % (sorted(set(pal) - set(contract_names)), sorted(set(contract_names) - set(pal))))

    extras = sorted(set(ruler_names) - set(pal))
    missing = sorted(set(pal) - set(ruler_names))
    print("双向 diff（静态，仅记账）  尺子 SLOTS 比生产契约多 = %s ｜生产契约比 SLOTS 多 = %s" % (extras, missing))
    if missing:
        gfail("G1", "生产在册名 %s 不在尺子许可集里 ⇒ 用这些色的表恒被尺子拒，闸与尺子打架" % missing)
    print("说明：上面的差集⛔ 用来断言「尺子会放行」——裁-64 要求现跑尺子取 verdict（本件在红件上现跑）。")

    mod_dir = os.path.join(ROOT, "_tools")
    if mod_dir not in sys.path:
        sys.path.insert(0, mod_dir)
    try:
        import spr25_art_gen as ART
    except Exception as exc:
        gfail("G3", "生产渲染器导入失败 %s: %s" % (type(exc).__name__, exc))
        return
    for name in pal:
        v = getattr(ART, name, None)
        if not (isinstance(v, tuple) and len(v) == 4 and all(isinstance(i, int) and 0 <= i <= 255 for i in v)):
            gfail("G3", "在册名 %s 现读值不是 4 字节色元组（%r）⇒ 在册≠实存" % (name, v))
    undeclared = sorted(n for n in dir(ART)
                        if n[:1].isupper() and n not in pal and n not in NON_COLOR_UPPER
                        and isinstance(getattr(ART, n), tuple) and len(getattr(ART, n)) == 4)
    if undeclared:
        gfail("G3", "渲染器里出现未登记的 4 元组名 %s ⇒ 契约增色未走本件名单（⛔ 靠反射自动放行）" % undeclared)
    print("反射口径对照：dir() 首字母大写 = %d 名（含 PNG_SIG/Sheet），全大写 = %d 名（含 PNG_SIG）"
          % (len([n for n in dir(ART) if n[:1].isupper()]),
             len([n for n in dir(ART) if n == n.upper() and n[:1].isalpha()])))

    print("生产在册名在渲染器体内的引用（剔定义行 :31-41）")
    unused = []
    for name in pal:
        hits = [i for i, l in enumerate(rl, 1)
                if re.search(r"\b%s\b" % re.escape(name), l) and not (31 <= i <= 41)]
        if not hits:
            unused.append(name)
        print("  %-9s 引用 %2d 处  %s" % (name, len(hits), hits[:10]))
    print("在册未用（显式记账，⛔ 默默缩集）= %s" % unused)


def resolve(arg):
    for cand in (arg, os.path.join(ROOT, arg)):
        if os.path.isfile(cand):
            return os.path.abspath(cand)
    return None


def run_ruler(abs_path):
    """现跑尺子取 verdict（裁-64）。返回 (verdict, rc, 是否取到)。"""
    if not os.path.isfile(os.path.join(ROOT, RULER)):
        return "未取到（尺子文件读不到）", None, False
    ruler_abs = os.path.join(ROOT, RULER)
    try:
        p = subprocess.run([sys.executable, os.path.basename(RULER), "--json", abs_path],
                           cwd=os.path.dirname(ruler_abs),
                           capture_output=True, text=True, timeout=180,
                           encoding="utf-8", errors="replace")
    except Exception as exc:
        return "未取到（%s）" % type(exc).__name__, None, False
    for line in reversed(p.stdout.splitlines()):
        s = line.strip()
        if s.startswith("{") and '"verdict"' in s:
            try:
                return json.loads(s).get("verdict", "未取到（无 verdict 字段）"), p.returncode, True
            except Exception:
                return "未取到（判卡不可解析）", p.returncode, False
    return "未取到（尺子无判卡输出）", p.returncode, False


def relname(abs_path):
    try:
        return os.path.relpath(abs_path, ROOT).replace(os.sep, "/")
    except ValueError:
        return abs_path.replace(os.sep, "/")


def ruler_md5_recorded(meta):
    """裁-93 ②：只认 `meta.caliber.ruler_md5` 这一个键。`meta.caliber` 这层壳早已存在，
    装的是 `boil_cap_idle`／`frame_cap` 一类标定旋钮——⛔ 拿「有 caliber 对象」当通过。"""
    cal = meta.get("caliber")
    return (cal.get("ruler_md5") if isinstance(cal, dict) else None), \
        (RULER_MD5_CACHE[0] if RULER_MD5_CACHE else "")


def caliber_ok(rec, live):
    if not isinstance(rec, str) or not isinstance(live, str) or not live:
        return False
    v = rec.strip().lower()
    if not re.fullmatch(r"[0-9a-f]+", v):
        return False
    if len(v) == 32:
        return v == live
    return len(v) >= 8 and live.startswith(v)


def judge(rel, abs_path):
    raw = open(abs_path, "rb").read()
    size, digest = len(raw), hashlib.md5(raw).hexdigest()
    short = relname(abs_path)
    try:
        t = json.loads(raw.decode("utf-8"))
        assert isinstance(t, dict)
    except Exception as exc:
        return {"file": short, "size": size, "md5": digest, "class": "读不到",
                "names": [], "reasons": ["解析失败 %s: %s" % (type(exc).__name__, exc)]}
    pal = set(n for n, _, _ in RENDERER_PALETTE)
    prims = set(n for n, _, _ in RENDERER_PRIMS)
    meta = t.get("meta") if isinstance(t.get("meta"), dict) else {}
    decl = meta.get("renderer")
    frames = t.get("frames") or []
    ops_all = []
    empty_frames = []
    for f in frames:
        ops = list(f.get("ops") or []) + list(f.get("patch_ops") or [])
        if not ops:
            empty_frames.append(f.get("frame", "?"))
        ops_all += [o for o in ops if isinstance(o, dict)]
    names = {}
    bad_prim, stray_keys, no_color_key = [], [], []
    for op in ops_all:
        o = op.get("o")
        if o not in prims:
            bad_prim.append(str(o))
        for key in COLOR_KEYS:
            if key in op:
                v = op[key]
                if isinstance(v, str):
                    names[v] = names.get(v, 0) + 1
        if o != "erase" and not any(k in op for k in COLOR_KEYS):
            no_color_key.append(str(o))
        for key, v in op.items():
            if key in prims or key in COLOR_KEYS:
                continue
            if isinstance(v, str) and re.match(r"^[A-Z][A-Z0-9_]*$", v):
                stray_keys.append("%s=%s" % (key, v))
    reasons = []
    if decl is None or decl in (PROD_RENDERER, "spr25_art_gen", RENDERER.replace(os.sep, "/")):
        if not ops_all:
            reasons.append("无可判面：帧 %s 既无 ops 也无 patch_ops ⇒ 色名闸空跑，⛔ 记绿" % empty_frames)
            cls = "红件"
        else:
            over = sorted(n for n in names if n not in pal)
            live = None
            if over or bad_prim:
                vr, rc, got = run_ruler(abs_path)
                live = (vr, rc, got)
            if over:
                if got and vr == "ACCEPTED":
                    tag = "尺子现跑 rc=%s verdict=ACCEPTED ⇒ **尺子过、渲染器炸**" % rc
                else:
                    tag = "尺子现跑 rc=%s verdict=%s（洞在尺子侧已闭，本件⛔ 断言「尺子过」）" % (rc, vr)
                static_in_slots = sorted(n for n in over if n in RULER_SLOTS_CACHE)
                reasons.append("越界色名 %s（生产渲染器无此名，getattr 即 AttributeError）｜%s" % (over, tag))
                if static_in_slots:
                    reasons.append("尺子许可集含该名（静态名单，仅记账）= %s" % static_in_slots)
            if bad_prim:
                reasons.append("非法图元 %s（生产渲染器 Sheet 无此方法）｜尺子现跑 verdict=%s"
                               % (sorted(set(bad_prim)), live[0]))
            if stray_keys:
                reasons.append("非色键上出现形如色名的值 %s ⇒ schema 漂移，色名抽取可能静默漏检（裁-67）"
                               % sorted(set(stray_keys)))
            if no_color_key:
                reasons.append("绘制图元缺色键 %s ⇒ 取色时 KeyError" % sorted(set(no_color_key)))
            cls = "红件" if reasons else "绿件"
    else:
        cls = "不判收"
        reasons.append("声明目标渲染器 = %r（非生产渲染器）⇒ 不判收：⛔ 判绿、⛔ 进判收与 resources/" % decl)
    base_cls = cls
    if cls in ("红件", "绿件"):
        rec, live = ruler_md5_recorded(meta)
        if not caliber_ok(rec, live):
            reasons.insert(0, "判收不成立：`meta.caliber.ruler_md5` %s ／ 本次现跑尺 md5 %s（裁-93 ②）"
                           % ("缺失" if rec is None else "记录值 %r 对不上" % (rec,), live))
            cls = "判收不成立"
    return {"file": short, "size": size, "md5": digest, "class": cls, "pre_caliber": base_cls,
            "names": sorted(names), "counts": names, "sheet": t.get("sheet"), "reasons": reasons}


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


# 裁-85：夹具件按**显式文件名前缀**单列计数，不进红件／绿件分母。
# ⛔ 这里不允许任何「是不是我认识的夹具」式判断——只认这四个前缀，别的一律当生产候选。
# ③ 排除只影响统计口径：夹具件仍逐件过闸、仍照判红，单列 ≠ 放行。
FIXTURE_PREFIXES = ("PROBE_", "CTRL_", "ZHULIREN_PROBE_", "STAIRSAMPLE_")
# 裁-90 ①：上面四个前缀漏了这五件（工坊历轮造的对照样本），按**完整文件名**点名补入——仍⛔ 凭「像不像夹具」判断。
# 新增夹具须先登记再用，并写清谁造的、测哪条腿（裁-90 ①）。
FIXTURE_NAMES = ("BOB_BAD_shift2.json", "BOB_control_walk.json", "NEGATIVE_control_box_stack.json",
                 "POSITIVE_control_stair_humanoid.json", "SELFTEST_min_stable_outline_walk.json")


def is_fixture(short_name):
    base = short_name.rsplit("/", 1)[-1]
    return base.startswith(FIXTURE_PREFIXES) or base in FIXTURE_NAMES


def main():
    args = sys.argv[1:]
    print("== spr43_palette_gate 启动（显式名单＋出处；尺子侧结构锚；⛔ 反射取许可集）==")
    gate_startup()
    if G_FAILS:
        print("\n== 判定汇总 ==")
        print("闸自身失效项 = %d（%s）" % (len(G_FAILS), sorted(set(G_FAILS))))
        print("结论：**闸失效 —— 本轮未对任何件作出有效判定**（不计红件、不计绿件，退出码 3）")
        return 3

    scan_mode = "--scan" in args
    if scan_mode:
        args.remove("--scan")
    if not args:
        print("用法错误：给 frame_table.json 路径，或 --scan <dir>")
        return 4

    targets = [a for a in args]
    if scan_mode:
        cands = collect(args)
        targets = [p for p in cands if is_frame_table(p)]
        print("\n回扫候选 %d 件（*.json）⇒ 帧表形状命中 %d 件" % (len(cands), len(targets)))

    results = []
    for a in targets:
        abs_path = resolve(a)
        if abs_path is None:
            results.append({"file": a, "size": -1, "md5": "-", "class": "读不到",
                            "names": [], "reasons": ["读不到：cwd 与仓根两处都落不到（参数口径见本件 docstring）"]})
            continue
        try:
            results.append(judge(relname(abs_path), abs_path))
        except (OSError, UnicodeDecodeError, json.JSONDecodeError) as exc:
            results.append({"file": relname(abs_path),
                            "size": -1, "md5": "-", "class": "读不到", "names": [],
                            "reasons": ["读不到 %s: %s" % (type(exc).__name__, exc)]})

    print("\n== 逐件 ==")
    for r in results:
        print("%-4s %s%s%s  %s B  md5 %s"
              % (r["class"], r["file"], "〔夹具〕" if is_fixture(r["file"]) else "",
                 "〔本应红〕" if (r["class"] == "判收不成立" and r.get("pre_caliber") == "红件") else "",
                 r["size"], r["md5"]))
        if r.get("sheet"):
            print("     sheet=%s" % r["sheet"])
        print("     用色 %s" % r["names"])
        for x in r["reasons"]:
            print("     · %s" % x)

    prod = [r for r in results if not is_fixture(r["file"])]
    fix = [r for r in results if is_fixture(r["file"])]
    n_red = sum(1 for r in prod if r["class"] == "红件")
    n_green = sum(1 for r in prod if r["class"] == "绿件")
    n_hold = sum(1 for r in prod if r["class"] == "不判收")
    n_miss = sum(1 for r in prod if r["class"] == "读不到")
    # 裁-93 ②：判收不成立件退出红／绿分母，但越界事实按落腿前的归类（pre_caliber）继续记账。
    n_nocal = sum(1 for r in prod if r["class"] == "判收不成立")
    n_nocal_was_red = sum(1 for r in prod if r["class"] == "判收不成立" and r.get("pre_caliber") == "红件")

    def fact_cls(r):
        return r.get("pre_caliber") if r["class"] == "判收不成立" else r["class"]

    fx_cls = {}
    for r in fix:
        fx_cls[r["class"]] = fx_cls.get(r["class"], 0) + 1
    fx_nocal_was_red = sum(1 for r in fix if r["class"] == "判收不成立" and r.get("pre_caliber") == "红件")

    if scan_mode or n_red or n_hold or n_nocal:
        over_agg = {}
        for r in prod:
            pal = set(n for n, _, _ in RENDERER_PALETTE)
            for nm in r["names"]:
                if nm not in pal:
                    over_agg.setdefault(nm, {"红件": [], "不判收": []})
                    key = "不判收" if r["class"] == "不判收" else ("红件" if fact_cls(r) == "红件" else None)
                    if key:
                        over_agg[nm][key].append(r["file"])
        if over_agg:
            print("\n== 越界色名汇总（⛔ 生产在册表里没有的名；按落腿前归类记账，裁-93 ③ 事实不静默消失）==")
            for nm in sorted(over_agg):
                c = over_agg[nm]
                print("  %-9s 红件 %d ／ 不判收 %d" % (nm, len(c["红件"]), len(c["不判收"])))
                for f in (c["红件"] + c["不判收"])[:6]:
                    print("      %s" % f)
                if len(c["红件"]) + len(c["不判收"]) > 6:
                    print("      …另 %d 件" % (len(c["红件"]) + len(c["不判收"]) - 6))
            print("  标签口径：板归属由现读量出——生产板 %s:%d-%d；另一板见 _tools/spr42_remake/fold_gen.py:22-24（fold 线已退役，⛔ 进判收）"
                  % (RENDERER.replace(os.sep, "/"), 31, 41))

    try:
        _, h_end = fp(RULER)
    except Exception:
        h_end = "?"
    if RULER_MD5_CACHE and h_end != RULER_MD5_CACHE[0]:
        print("\n⚠ 本轮跑动期间尺子被换过：开局 %s → 收口 %s（裁-91 ③ 禁止静默换版；本轮判收前提一律按开局尺 %s 计）"
              % (RULER_MD5_CACHE[0][:8], h_end[:8], RULER_MD5_CACHE[0][:8]))

    print("\n== 判定汇总 ==")
    print("扫描件 %d（生产候选 %d ＋ 夹具件 %d）" % (len(results), len(prod), len(fix)))
    print("生产候选：红件 %d ｜绿件 %d ｜判收不成立 %d ｜不判收 %d ｜读不到 %d"
          % (n_red, n_green, n_nocal, n_hold, n_miss))
    print("夹具件  ：%s  （裁-85：单列，⛔ 不进上面分母；仍逐件过闸、仍照判红）"
          % (" ｜".join("%s %d" % (k, fx_cls[k])
                        for k in ("红件", "绿件", "判收不成立", "不判收", "读不到") if k in fx_cls) or "0 件"))
    if n_nocal or fx_cls.get("判收不成立"):
        print("  判收不成立（裁-93 ②：缺 `meta.caliber.ruler_md5` 或值 ≠ 本次现跑尺 md5）：生产候选 %d ＋ 夹具 %d 件"
              % (n_nocal, fx_cls.get("判收不成立", 0)))
        if n_nocal_was_red or fx_nocal_was_red:
            print("  其中**本应红**：生产候选 %d ＋ 夹具 %d ——色名/图元越界仍是事实，只是判收前提缺失，⛔ 当已修（裁-93 ③）"
                  % (n_nocal_was_red, fx_nocal_was_red))
            for r in results:
                if r["class"] == "判收不成立" and r.get("pre_caliber") == "红件":
                    print("    本应红%s %s" % ("〔夹具〕" if is_fixture(r["file"]) else "", r["file"]))
    if fx_cls.get("红件"):
        print("  夹具红件 %d 件（前缀或裁-90 ① 点名命中，逐件见上方明细）：%s"
              % (fx_cls["红件"], "、".join(r["file"].rsplit("/", 1)[-1]
                                          for r in fix if r["class"] == "红件")[:300]))
    if n_hold or fx_cls.get("不判收"):
        print("不判收件必须逐件列名计数，⛔ 静默消失（裁-63.4）")
        for r in results:
            if r["class"] == "不判收":
                print("  不判收%s %s 用色计数 %s"
                      % ("〔夹具〕" if is_fixture(r["file"]) else "", r["file"], r.get("counts")))
    if n_red:
        has_live = any("尺子过、渲染器炸" in x for r in prod for x in r["reasons"])
        print("结论：**红 —— 生产渲染器吃不下这些色名/图元**%s"
              % ("（其中含尺子现跑 ACCEPTED ⇒ 尺子过、渲染器炸）" if has_live else "（尺子现跑已同步拒收）"))
        return 1
    if n_nocal:
        print("结论：**判收不成立 —— %d 件生产候选未带与本次现跑尺对得上的 `meta.caliber.ruler_md5`"
              "（绿件 %d 为已带合格尺声明者，才进裁-92 验收式）**（退出码 6；裁-93 ② 不开豁免）" % (n_nocal, n_green))
        return 6
    if n_miss:
        print("结论：**读不到 —— 有 %d 件未能定位/解析，未参与判定**（⛔ 当作色板事故、⛔ 计入红件）" % n_miss)
        return 4
    if n_hold and not n_green:
        print("结论：**不判收 —— 本轮没有一件进入生产判收**")
        return 5
    print("结论：绿")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except SystemExit:
        raise
    except Exception as exc:
        print("闸自身崩 %s: %s" % (type(exc).__name__, exc))
        print("结论：**闸失效 —— 本轮未对任何件作出有效判定**（退出码 2）")
        sys.exit(2)
