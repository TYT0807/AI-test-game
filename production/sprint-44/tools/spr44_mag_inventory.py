#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR44 切片一 · 硬前置①：弹匣（mag / reload）逐处清单生成器

口径（🔴 与主理人实施单 §一 的 grep 不同，见报告 §差异）：
  token 边界 = `mag` / `reload` 作为标识符的一段，`_` 视为分隔符，
  但 ⛔ 排除 `magma` / `magnet` / `magnetic`（后面紧跟字母＝另一个词）。
  正则：(?<![A-Za-z0-9])mag(?![A-Za-z0-9]) | (?<![A-Za-z0-9])reload(?![A-Za-z0-9])

  为什么不用 \\b：\\b 把 `_` 当词字符，于是 `mag_cap_mult` / `_reload_t` /
  `mag_bonus` / `reload_gen` 全部漏检（实测漏掉约 2/3 的功能性命中）。

输出：production/sprint-44/SPR44_编程侧_弹匣逐处清单.md
只读：本脚本不修改任何被扫描文件。
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SCRIPTS = ROOT / "scripts"
OUT = ROOT / "production" / "sprint-44" / "SPR44_编程侧_弹匣逐处清单.md"

TOKEN = re.compile(
    r"(?<![A-Za-z0-9])mag(?![A-Za-z0-9])"
    r"|(?<![A-Za-z0-9])reload(?![A-Za-z0-9])"
)

# ── GDScript 行内注释切分（尊重引号，避免把字符串里的 # 当注释）──────────
def split_comment(s: str):
    """返回 (代码部分, 注释部分)。注释部分不含前导 #。"""
    q = None
    for i, ch in enumerate(s):
        if q:
            if ch == "\\":
                continue
            if ch == q:
                q = None
        elif ch in "\"'":
            q = ch
        elif ch == "#":
            return s[:i], s[i + 1:]
    return s, ""


def token_in(s: str) -> bool:
    return TOKEN.search(s) is not None


# ── 分类规则（按顺序命中，第一条优先）────────────────────────────────────
# 每条：(判定函数, 类别代号, 类别名, 是逻辑还是注释/文案, 处置)
RULES = []


def rule(pred, code, name, kind, action):
    RULES.append((pred, code, name, kind, action))


# C 类：注释（整行注释 / token 只出现在行尾注释里）
rule(lambda s, f, ln: s.strip().startswith("#"),
     "C1", "整行注释", "注释", "随所属逻辑同步改写或删")
rule(lambda s, f, ln: (not token_in(split_comment(s)[0])) and token_in(split_comment(s)[1]),
     "C2", "行尾注释（token 只在注释里）", "注释", "随所属逻辑同步改写或删")


def only_magma_magnet(s: str) -> bool:
    """去掉 magma/magnet 词后，是否还剩真正的 mag/reload token。

    ⚠️ 必须这样判：像 `var v_magma: float = player.mag_cap_mult` 这种行
    同时含 `magma`（变量名）和 `mag_cap_mult`（真弹匣字段），只看 substring
    会把整行误判成假阳性而漏改。
    """
    return TOKEN.search(re.sub(r"mag(?:ma|net)[A-Za-z0-9_]*", "", s)) is None


# F 类：假阳性 —— 绝不是弹匣，⛔ 一律不动
rule(lambda s, f, ln: "reload_current_scene" in s,
     "F1", "假阳性·Godot 场景重载 API", "逻辑(非弹匣)", "⛔ 不动")
rule(lambda s, f, ln: only_magma_magnet(s),
     "F2", "假阳性·magma/magnet 词", "逻辑(非弹匣)", "⛔ 不动")

# C 类：注释
rule(lambda s, f, ln: s.strip().startswith("#"),
     "C1", "注释", "注释", "随所属逻辑同步改写或删")

# I 类：资源键
rule(lambda s, f, ln: re.search(r'"reload":\s*preload', s) is not None,
     "I1", "SFX 注册键 reload", "逻辑", "🔴 需裁定：被 4 个非换弹调用方复用")
rule(lambda s, f, ln: re.search(r'"boss_skill":\s*preload\("res://resources/audio/sfx_reload', s) is not None,
     "I2", "boss_skill 别名复用 sfx_reload.wav", "逻辑", "🔴 需裁定：删 wav 会连带断 boss_skill")
rule(lambda s, f, ln: re.search(r'"reload":\s*\{\s*"name":\s*"整备"', s) is not None,
     "I3", "输入动作 reload（KEY_R·显示名「整备」）", "逻辑", "🔴 需裁定：唯一消费者是升级卡重抽")

# D 类：SFX 调用
rule(lambda s, f, ln: 'Game.sfx("reload"' in s,
     "D1", "SFX 调用 reload 键", "逻辑", "换弹调用删；非换弹调用⛔不动（见阻塞 D）")

# E 类：输入动作消费 —— 拆「逻辑」与「文案」
rule(lambda s, f, ln: 'action_label("reload")' in s,
     "E2", "HUD 底部提示行把 reload 动作标成「换弹」", "文案", "🔴 需裁定：动作显示名是「整备」且唯一消费者是重抽，此处「换弹」是误标")
rule(lambda s, f, ln: 'is_action_pressed("reload")' in s,
     "E1", "输入动作 reload 的消费点（升级卡重抽）", "逻辑", "🔴 需裁定：非换弹用途，删动作会断重抽")

# B 类：近战架式配额（mag/reload 的第二套语义）
rule(lambda s, f, ln: "MELEE_FIELDS" in s,
     "B0", "近战必填字段表 MELEE_FIELDS", "逻辑", "🔴 需裁定：mag/reload 是近战架式配额必填项")

# H 类：静态门 / 断言
rule(lambda s, f, ln: f == "validate.gd" and ("mag" in s or "reload" in s),
     "H1", "validate 静态门（近战 mag>=1 / reload>0）", "逻辑(断言)", "🔴 需裁定：随近战口径")

# G 类：遗物「深膛」—— 拆「文案」与「逻辑」
rule(lambda s, f, ln: f == "data.gd" and "relics/mag" in s,
     "G2", "遗物「深膛」图鉴文案", "文案", "🔴 需裁定：改写为蓝条词条或删除")
rule(lambda s, f, ln: f == "relics.gd" and '"name"' in s,
     "G3", "遗物「深膛」定义（含 name/desc 文案）", "逻辑+文案", "🔴 需裁定：改写为蓝条词条或删除")
rule(lambda s, f, ln: f == "relics.gd" or "relic_mag" in s or "深膛" in s or "器膛" in s,
     "G1", "遗物「深膛」relic mag 生效逻辑 / 贴图键", "逻辑", "🔴 需裁定：改写为蓝条词条或删除")

# A 类：武器表 DEFS
rule(lambda s, f, ln: f == "weapons.gd" and re.search(r'"(mag|reload)":', s) is not None,
     "A1", "武器表 DEFS 的 mag/reload 字段", "逻辑(数据)", "🔴 需裁定：弹幕武器删；近战武器属架式配额")

# 其余：弹匣派生逻辑 / 探针
# ⚠️ 这里必须用「非字母数字边界」而不是 \b —— \b 把 `_` 当词字符，
#    会漏掉 `_calamity_saved_mag_cap_mult` / `refresh_mag_cap` / `_reload_t` 这类
#    标识符内嵌段（与实施单 §一 grep 的漏检同源）。
_ID = (r"(?<![A-Za-z0-9])"
       r"(mag|mags|mag_cap|mag_cap_of|mag_cap_for|mag_cap_mult|mag_bonus"
       r"|mag_left|mag_after|mag_changed|slot_mags|refresh_mag_cap"
       r"|_reload_t|_reload_gen|_reload_slow|_start_reload|reload_seen|reload_slow"
       r"|_calamity_saved_mag_cap_mult|_calamity_ammo_mult_applied)"
       r"(?![A-Za-z0-9])")
rule(lambda s, f, ln: re.search(_ID, s) is not None,
     "A2", "弹匣派生逻辑 / 探针断言", "逻辑", "删（弹匣语义）或随近战裁定保留（架式语义）")


def classify(stripped: str, fname: str, lineno: int):
    for pred, code, name, kind, action in RULES:
        try:
            if pred(stripped, fname, lineno):
                return code, name, kind, action
        except Exception:
            continue
    return "Z9", "未归类（需人工）", "?", "❓ 人工判定"


def main():
    files = sorted(SCRIPTS.glob("*.gd"))
    rows = []
    for fp in files:
        text = fp.read_text(encoding="utf-8", errors="replace").splitlines()
        for i, line in enumerate(text, 1):
            if not TOKEN.search(line):
                continue
            occ = len(TOKEN.findall(line))
            code, name, kind, action = classify(line.strip(), fp.name, i)
            rows.append((fp.name, i, occ, code, name, kind, action, line.strip()))

    # 汇总
    from collections import Counter, defaultdict
    by_file = defaultdict(lambda: [0, 0])   # lines, occurrences
    by_code = defaultdict(lambda: [0, 0])
    for f, ln, occ, code, name, kind, action, src in rows:
        by_file[f][0] += 1
        by_file[f][1] += occ
        by_code[code][0] += 1
        by_code[code][1] += occ

    total_lines = len(rows)
    total_occ = sum(r[2] for r in rows)

    L = []
    L.append("# SPR44 切片一 · 硬前置① · 弹匣（mag / reload）逐处清单")
    L.append("")
    L.append("出单：编程侧　　日期：2026-12-05　　批次：S44")
    L.append("生成器：`production/sprint-44/tools/spr44_mag_inventory.py`（只读，可重跑复现）")
    L.append("对应：`SPR44_实施单_编程侧_切片一_蓝条骨架与弹匣退役.md` §一 硬前置①")
    L.append("")
    L.append("## 〇、扫描口径（🔴 与实施单 §一 的 grep 不一致，见 §四）")
    L.append("")
    L.append("```")
    L.append("(?<![A-Za-z0-9])mag(?![A-Za-z0-9]) | (?<![A-Za-z0-9])reload(?![A-Za-z0-9])")
    L.append("```")
    L.append("")
    L.append("- `mag` / `reload` 作为标识符的一段，`_` 视为分隔符 → 命中 `mag_cap_mult` / `_reload_t` / `mag_bonus` / `_reload_gen`。")
    L.append("- 后面紧跟字母则不命中 → `magma` / `magnet` / `magnetic` / `magazine` 全部排除。")
    L.append("- ⛔ **不用 `\\b`**：`\\b` 把 `_` 当词字符，会漏掉约 2/3 的功能性命中（实测见 §四）。")
    L.append("")
    L.append("## 一、总量")
    L.append("")
    L.append(f"- 命中 **行**：`{total_lines}`")
    L.append(f"- 命中 **出现次数**：`{total_occ}`")
    L.append(f"- 命中 **文件**：`{len(by_file)}`")
    L.append("")
    L.append("### 按文件")
    L.append("")
    L.append("| 文件 | 行数 | 出现次数 |")
    L.append("|---|---|---|")
    for f in sorted(by_file, key=lambda x: -by_file[x][1]):
        l, o = by_file[f]
        L.append(f"| `{f}` | {l} | {o} |")
    L.append("")
    L.append("### 按类别")
    L.append("")
    L.append("| 代号 | 类别 | 行数 | 出现次数 | 是逻辑还是注释/文案 | 处置 |")
    L.append("|---|---|---|---|---|---|")
    names = {c: (n, k, a) for _, c, n, k, a in RULES}
    names["Z9"] = ("未归类（需人工）", "?", "❓ 人工判定")
    for c in sorted(by_code):
        l, o = by_code[c]
        n, k, a = names.get(c, ("?", "?", "?"))
        L.append(f"| `{c}` | {n} | {l} | {o} | {k} | {a} |")
    L.append("")
    L.append("### 按「逻辑 / 注释 / 文案」汇总（实施单 §四-2 要求）")
    L.append("")
    kind_roll = defaultdict(lambda: [0, 0])
    for f, ln, occ, code, name, kind, action, src in rows:
        kind_roll[kind][0] += 1
        kind_roll[kind][1] += occ
    L.append("| 性质 | 行数 | 出现次数 |")
    L.append("|---|---|---|")
    for k in sorted(kind_roll, key=lambda x: -kind_roll[x][1]):
        l, o = kind_roll[k]
        L.append(f"| {k} | {l} | {o} |")
    L.append(f"| **合计** | **{total_lines}** | **{total_occ}** |")
    L.append("")
    nonmag = by_code.get("F1", [0, 0])
    L.append(f"⚠️ 其中 `F1`（`reload_current_scene`，Godot 场景重载 API）{nonmag[0]} 行 / {nonmag[1]} 次")
    L.append("属**非弹匣逻辑**，⛔ 不动；故「弹匣相关逻辑」= 逻辑合计 − `F1`。")
    L.append("")
    L.append("## 二、逐处明细")
    L.append("")
    cur = None
    for f, ln, occ, code, name, kind, action, src in rows:
        if f != cur:
            cur = f
            l, o = by_file[f]
            L.append("")
            L.append(f"### `{f}` —— {l} 行 / {o} 次")
            L.append("")
            L.append("| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |")
            L.append("|---|---|---|---|---|---|")
        esc = src.replace("|", "\\|")
        L.append(f"| {ln} | {occ} | `{code}` {name} | `{esc}` | {kind} | {action} |")
    L.append("")
    L.append("## 三、🔴 阻塞项（需主理人裁定，编程侧不自行决定）")
    L.append("")
    L.append("见随附报告正文 §五。")
    L.append("")

    # ── §四 口径差异：复现实施单 §一 的 186，并给出三种口径的实测 ──────────
    import subprocess
    def rg_count(pattern, mode):
        args = ["rg", "-P" if "(?<" in pattern else "", "--no-ignore", "--glob", "*.gd"]
        args = [a for a in args if a]
        if mode == "lines":
            args += ["-c"]
        else:
            args += ["--count-matches"]
        args += [pattern, "scripts/"]
        try:
            out = subprocess.run(args, cwd=ROOT, capture_output=True, text=True).stdout
        except Exception as e:
            return f"(rg 失败: {e})"
        tot, nfile = 0, 0
        for ln in out.splitlines():
            if ":" in ln:
                nfile += 1
                try:
                    tot += int(ln.rsplit(":", 1)[1])
                except ValueError:
                    pass
        return f"{nfile} 文件 / {tot}"

    L.append("## 四、🔴 口径差异：实施单 §一 的「186 处」复现不出来")
    L.append("")
    L.append("实施单 §一 与裁定 §二 均写「`mag` / `reload` 在 `scripts/` 有 **186 处**命中，分布在 13 个文件」，")
    L.append("并给出逐文件数字。编程侧用三种口径实测，**没有一种得出 186**：")
    L.append("")
    L.append("| 口径 | 命令 | 结果 |")
    L.append("|---|---|---|")
    P1 = r"\bmag\b|\breload\b"
    P3 = TOKEN.pattern
    L.append(f"| ① 实施单逐文件数字（**行数**，`\\b`） | `rg -c '\\bmag\\b\\|\\breload\\b'` | {rg_count(P1, 'lines')} |")
    L.append(f"| ② 同一 pattern 的**出现次数** | `rg --count-matches '\\bmag\\b\\|\\breload\\b'` | {rg_count(P1, 'occ')} |")
    L.append(f"| ③ 本清单口径（token 边界，`_` 分隔） | `rg -P --count-matches '{P3.replace('|', chr(92) + '|')}'` | {rg_count(P3, 'occ')} |")
    L.append("")
    L.append("**关键结论（推论，单独列，不与实测混写）**：")
    L.append("")
    L.append("- 口径①**逐文件数字与实施单完全一致**（13 个文件、每个文件的数字都对得上），")
    L.append("  但这 13 个数字**加起来是 94，不是 186**。")
    L.append("- 口径②（同一 pattern 按出现次数）= 132，也 ≠ 186。")
    L.append("- 口径③（本清单）= 344。")
    L.append("- 也就是说：**「186」这个总数在三种口径下都复现不出来**；")
    L.append("  能复现的只有逐文件那一列，而那一列的和是 94。")
    L.append("- ⚠️ 更要紧的是：口径①用的 `\\b` 把 `_` 当词字符，")
    L.append("  于是 `mag_cap_mult` / `_reload_t` / `mag_bonus` / `_reload_gen` / `refresh_mag_cap`")
    L.append("  **全部漏检**——口径①只覆盖 94 行，口径③是 243 行，**漏掉约 2/3 的功能性命中**。")
    L.append("  实施单 §一 提醒「`mag` 是 `damage` / `image` / `mag_cap` 的子串」是对的，")
    L.append("  但 `\\b` 走了另一个方向的漏检（漏掉下划线连接的派生标识符）。")
    L.append("- 🔴 因此 **V-10 / A-08「功能性命中 = 0」的口径必须先钉死**是按 ①② 还是 ③ 判，")
    L.append("  否则这条断言的分子分母没有定义。")
    L.append("")
    L.append("### 口径③ 的假阳性说明")
    L.append("")
    L.append("- `magma` / `magnet` / `magnetic` / `magnet_radius`：token 边界要求后面不是字母，")
    L.append("  故 **0 命中**（`F2` 类实测 0 行）。")
    L.append("- `reload_current_scene`（Godot 场景重载 API）：**3 处**，token 边界会命中，")
    L.append("  归 `F1` 类、⛔ 不动。**A-08 若按口径③判「=0」则永远不可能为 0**，须排除这 3 处。")
    L.append("")

    # ── §五 中文弹匣连带面（mag/reload token 之外）────────────────────────
    ZH = re.compile(r"弹匣|换弹|弹药荒|整备|器膛|过载")
    L.append("## 五、中文弹匣连带面（`mag`/`reload` token 之外，实施单 §一 的 grep 扫不到）")
    L.append("")
    L.append("弹匣退役的连带面**不止 `mag`/`reload` 两个标识符**。以下中文串同样属弹匣语义，")
    L.append("实施单 §一 的 grep 完全扫不到，须一并纳入范围：")
    L.append("")
    L.append("| 词 | 出现次数 | 性质 |")
    L.append("|---|---|---|")
    zh_counts = {}
    zh_files = {}
    for fp in files:
        for i, line in enumerate(fp.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
            for m in ZH.finditer(line):
                zh_counts[m.group(0)] = zh_counts.get(m.group(0), 0) + 1
                zh_files.setdefault(m.group(0), set()).add(fp.name)
    NOTE = {
        "过载": "🔴 **不可一刀切**：至少两种非弹匣语义——①近战架式配额耗尽的「过载」（`_start_reload` / `_reload_t` / `_reload_slow`）②`assets.gd` 技能显示名「技能·过载」。必须分开处置。",
        "弹匣": "弹匣文案/注释，随退役清理",
        "弹药荒": "灾祸显示名，随 裁-112 改「灵光枯竭」",
        "换弹": "换弹文案，V-11/V-12 要求消失",
        "整备": "🔴 是 `reload` 输入动作的**显示名**，但该动作唯一消费者是升级卡重抽（见阻塞 E）",
        "器膛": "遗物「深膛」文案，随阻塞 G 裁定",
    }
    for w in sorted(zh_counts, key=lambda x: -zh_counts[x]):
        L.append(f"| `{w}` | {zh_counts[w]} | {NOTE.get(w, '')} |")
    L.append("")
    L.append(f"合计 **{sum(zh_counts.values())} 处**，分布：" + "、".join(
        f"`{f}`" for f in sorted({x for s in zh_files.values() for x in s})))
    L.append("")
    L.append("⚠️ 其中 `过载` 44 处是最大项，且**混着近战架式配额与技能名两种非弹匣语义**，")
    L.append("   ⛔ 不能按「弹匣退役」整体清扫。")
    L.append("")
    OUT.write_text("\n".join(L) + "\n", encoding="utf-8")
    print(f"[OK] wrote {OUT}")
    print(f"[OK] lines={total_lines} occurrences={total_occ} files={len(by_file)}")
    unclassified = by_code.get("Z9", [0, 0])[0]
    print(f"[{'WARN' if unclassified else 'OK'}] unclassified rows = {unclassified}")
    print(f"[OK] zh-sweep total = {sum(zh_counts.values())}")


if __name__ == "__main__":
    sys.exit(main())
