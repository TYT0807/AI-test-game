#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR44 切片一 · 开工前三件事之一：按 裁-141 / 裁-146 重新分色的弹匣清单

在硬前置①清单的基础上，给 243 行命中逐行加「侧别」列：
  弹幕侧   → 删（弹匣退役）
  近战侧   → 保留（⛔ 裁-141：一行不许动）
  共用     → 保留但收窄为近战专用（弹幕路径不得再调用）
  灾祸侧   → 随 裁-112 / 裁-148 改绑或删
  遗物侧   → 随 裁-148
  非弹匣   → ⛔ 不动
  ❓需裁定 → 裁定之间互相冲突，编程侧不自行决定

⚠️ 未映射的行一律落 `❓需裁定`，⛔ 不猜。
输出：production/sprint-44/SPR44_编程侧_弹匣清单_按侧别分色.md
只读，不改任何被扫描文件。
"""
import re
from pathlib import Path
from collections import defaultdict

ROOT = Path(__file__).resolve().parents[3]
SCRIPTS = ROOT / "scripts"
OUT = ROOT / "production" / "sprint-44" / "SPR44_编程侧_弹匣清单_按侧别分色.md"

TOKEN = re.compile(
    r"(?<![A-Za-z0-9])mag(?![A-Za-z0-9])"
    r"|(?<![A-Za-z0-9])reload(?![A-Za-z0-9])"
)

# ── 侧别 → 处置 ────────────────────────────────────────────────────────
ACTION = {
    "弹幕侧": "删（弹匣退役）",
    "近战侧": "✅ 保留（⛔ 裁-141：一行不许动）",
    "共用": "✅ 保留但收窄为近战专用（弹幕路径不得再调用）",
    "灾祸侧": "随 裁-112 改绑 / 裁-148 删除",
    "遗物侧": "随 裁-148（mag_bonus 保留但仅近战；显示名留切片四）",
    "非弹匣": "⛔ 不动",
    "❓需裁定": "🔴 裁定互相冲突，等主理人裁",
}

# ── 按「所在函数」定侧别（player.gd / game_main.gd / validate.gd）────────
FUNC_SIDE = {
    # player.gd —— 弹幕侧
    ("player.gd", "_fire"): "弹幕侧",
    ("player.gd", "_phase_boom_check"): "弹幕侧",
    # player.gd —— 近战侧（裁-141 禁动）
    ("player.gd", "_swing"): "近战侧",
    ("player.gd", "_reload_gen_holder"): "近战侧",
    # player.gd —— 共用（收窄为近战专用）
    ("player.gd", "_start_reload"): "共用",
    ("player.gd", "mag"): "共用",
    ("player.gd", "mag_cap"): "共用",
    ("player.gd", "mag_cap_of"): "共用",
    ("player.gd", "mag_cap_for"): "共用",
    ("player.gd", "refresh_mag_cap"): "共用",
    ("player.gd", "give_weapon"): "共用",
    ("player.gd", "_reload_slow"): "共用",
    ("player.gd", "_ready"): "共用",
    ("player.gd", "_physics_process"): "共用",
    ("player.gd", "_tick_timers"): "共用",
    ("player.gd", "_consume_r106_input_buffer"): "共用",
    ("player.gd", "_update_aim_and_fire"): "共用",
    # player.gd —— 灾祸侧（mag_cap_mult，裁-148 删除）
    ("player.gd", "_sigil_coverage_probe"): "灾祸侧",
    ("player.gd", "_shrine_probe"): "灾祸侧",
    ("player.gd", "_codex_boon_probe"): "灾祸侧",
    # player.gd —— 非弹匣
    ("player.gd", "swap_weapon"): "非弹匣",
    # game_main.gd —— 近战侧（裁-141 禁动）
    ("game_main.gd", "_smoke_melee_probe"): "近战侧",
    ("game_main.gd", "_melee_probe_swing"): "近战侧",
    ("game_main.gd", "_ml_equip"): "近战侧",
    ("game_main.gd", "_ml_restore_stats"): "近战侧",
    ("game_main.gd", "_ml_shot"): "近战侧",
    ("game_main.gd", "_ml_place_at"): "近战侧",
    ("game_main.gd", "_ml_stats"): "近战侧",
    ("game_main.gd", "_ml_relic_state"): "近战侧",
    ("game_main.gd", "_melee_tier_probe"): "近战侧",
    ("game_main.gd", "_smoke_sweep_probe"): "近战侧",
    ("game_main.gd", "_meta_apply_test"): "近战侧",
    # game_main.gd —— 灾祸侧
    ("game_main.gd", "_smoke_cal_theme_probe"): "灾祸侧",
    ("game_main.gd", "_smoke_cal_theme_s31_probe"): "灾祸侧",
    ("game_main.gd", "_apply_calamity"): "灾祸侧",
    ("game_main.gd", "_clear_calamity_effects"): "灾祸侧",
    ("game_main.gd", "_theme_damage_tick"): "灾祸侧",
    ("game_main.gd", "_ct_reset_channels"): "灾祸侧",
    ("game_main.gd", "_ct_channel"): "灾祸侧",
    # game_main.gd —— 非弹匣
    ("game_main.gd", "_burn_incense"): "非弹匣",
    ("game_main.gd", "to_main_menu"): "非弹匣",
    ("game_main.gd", "_on_player_died"): "非弹匣",
    ("game_main.gd", "restart"): "非弹匣",
    # validate.gd —— 近战侧静态门（裁-141 禁动）
    ("validate.gd", "_check_weapon_kinds"): "近战侧",
}

# ── 逐行特例（file, line）→ 侧别 ───────────────────────────────────────
LINE_SIDE = {
    # player.gd 顶层声明
    ("player.gd", 9): "共用",          # signal mag_changed
    ("player.gd", 40): "遗物侧",        # var mag_bonus（裁-148 保留但仅近战）
    ("player.gd", 73): "灾祸侧",        # var mag_cap_mult（裁-148 删除）🔴 冲突
    ("player.gd", 105): "共用",         # var _reload_t
    ("player.gd", 107): "共用",         # 注释 _reload_gen
    ("player.gd", 108): "近战侧",       # var _reload_gen（裁-141 禁动）
    # game_main.gd 顶层
    ("game_main.gd", 179): "灾祸侧",    # _calamity_saved_mag_cap_mult
    # assets.gd
    ("assets.gd", 16): "非弹匣",        # SFX 注册键（裁-142 保留）
    ("assets.gd", 27): "非弹匣",        # boss_skill 别名
    ("assets.gd", 31): "非弹匣",        # 注释
    ("assets.gd", 113): "遗物侧",       # relic_mag 贴图键
    ("assets.gd", 367): "非弹匣",       # 输入动作（裁-143 保留）
    # 其它单行文件
    ("bomb.gd", 34): "非弹匣",
    ("pickup.gd", 127): "非弹匣",
    ("slug.gd", 699): "非弹匣",
    ("upgrade_panel.gd", 242): "非弹匣",   # 升级卡重抽（裁-143 保留）
    ("hud.gd", 808): "非弹匣",             # 裁-143：标注改「重抽」
    ("data.gd", 593): "灾祸侧",            # 注释：禁用 mag_cap_mult 载体
    ("data.gd", 689): "遗物侧",            # 深膛图鉴文案
    ("game_state.gd", 6): "共用",          # signal mag_changed
    ("game_state.gd", 937): "非弹匣",      # 注释（跨 reload＝场景重载）
    ("relics.gd", 14): "遗物侧",
    ("relics.gd", 81): "遗物侧",
    ("relics.gd", 82): "遗物侧",
    ("relics.gd", 83): "遗物侧",
    # weapons.gd 顶层
    ("weapons.gd", 13): "近战侧",          # MELEE_FIELDS（裁-141 禁动）
    ("weapons.gd", 219): "近战侧",         # 注释：近战 dmg 未钉
    # game_main.gd 逐行补映射（磁盘可判）
    ("game_main.gd", 1495): "弹幕侧",      # liechi=弹幕；🔴 冲突2 受害行
    ("game_main.gd", 4196): "弹幕侧",      # liechi=弹幕；🔴 冲突2 受害行
    ("game_main.gd", 6567): "遗物侧",      # 注释：mag_bonus
    ("player.gd", 1612): "灾祸侧",         # 注释：mag_cap_mult
    # ⛔ 以下 3 行故意留 ❓需裁定：_smoke_parry_probe 存/恢复的是共用态
    #    （_reload_t / slot_mags），裁定未说盾反探针算哪一侧，不猜。
}


def parse_weapon_kinds():
    """从 weapons.gd 读每把武器的 kind，用于给 DEFS 行定侧别。"""
    text = (SCRIPTS / "weapons.gd").read_text(encoding="utf-8", errors="replace")
    blocks = re.split(r'\n\t"([a-z_0-9]+)":\s*\{', text)
    kinds = {}
    for i in range(1, len(blocks) - 1, 2):
        wid, body = blocks[i], blocks[i + 1]
        m = re.search(r'"kind":\s*"([^"]+)"', body)
        if m:
            kinds[wid] = m.group(1)
    return kinds


KIND_MELEE = {"melee", "spear", "shieldbash"}


def enclosing_funcs(lines):
    """每行 → 所在函数名（None = 顶层）。"""
    out, cur = {}, None
    for i, l in enumerate(lines, 1):
        m = re.match(r"^(?:static\s+)?func\s+([A-Za-z0-9_]+)", l)
        if m:
            cur = m.group(1)
        out[i] = cur
    return out


def main():
    kinds = parse_weapon_kinds()
    # weapons.gd：DEFS 行 → 按该武器 kind 定侧别
    wtext = (SCRIPTS / "weapons.gd").read_text(encoding="utf-8", errors="replace")
    wlines = wtext.splitlines()
    defs_line_kind = {}
    cur_id = None
    for i, l in enumerate(wlines, 1):
        m = re.match(r'\t"([a-z_0-9]+)":\s*\{', l)
        if m:
            cur_id = m.group(1)
        if re.search(r'"(mag|reload)":', l) and cur_id:
            defs_line_kind[i] = kinds.get(cur_id, "?")

    rows = []
    for fp in sorted(SCRIPTS.glob("*.gd")):
        lines = fp.read_text(encoding="utf-8", errors="replace").splitlines()
        fnmap = enclosing_funcs(lines)
        for i, line in enumerate(lines, 1):
            if not TOKEN.search(line):
                continue
            occ = len(TOKEN.findall(line))
            src = line.strip()
            key = (fp.name, i)
            # 定侧别：逐行特例 > weapons DEFS > 函数映射 > ❓
            if key in LINE_SIDE:
                side = LINE_SIDE[key]
            elif fp.name == "weapons.gd" and i in defs_line_kind:
                k = defs_line_kind[i]
                side = "近战侧" if k in KIND_MELEE else ("弹幕侧" if k != "?" else "❓需裁定")
            elif (fp.name, fnmap.get(i)) in FUNC_SIDE:
                side = FUNC_SIDE[(fp.name, fnmap.get(i))]
            else:
                side = "❓需裁定"
            is_comment = src.startswith("#") or (
                not TOKEN.search(line.split("#")[0] if "#" in line else line)
            )
            rows.append((fp.name, i, occ, side, fnmap.get(i) or "<顶层>",
                         "注释" if is_comment else "逻辑", src))

    by_side = defaultdict(lambda: [0, 0])
    for f, ln, occ, side, fn, kind, src in rows:
        by_side[side][0] += 1
        by_side[side][1] += occ

    L = []
    L.append("# SPR44 切片一 · 弹匣清单 · 按侧别分色（裁-141 / 裁-146 / 裁-148）")
    L.append("")
    L.append("出单：编程侧　　日期：2026-12-05　　批次：S44")
    L.append("依据：`SPR44_裁定_裁141至150_切片一阻塞项.md` §十一-1")
    L.append("生成器：`production/sprint-44/tools/spr44_mag_recolor.py`（只读，可重跑）")
    L.append("")
    L.append("## 〇、侧别汇总")
    L.append("")
    L.append("| 侧别 | 行数 | 出现次数 | 处置 |")
    L.append("|---|---|---|---|")
    for s in ["弹幕侧", "近战侧", "共用", "灾祸侧", "遗物侧", "非弹匣", "❓需裁定"]:
        l, o = by_side.get(s, [0, 0])
        L.append(f"| **{s}** | {l} | {o} | {ACTION[s]} |")
    L.append(f"| **合计** | **{len(rows)}** | **{sum(r[2] for r in rows)}** | |")
    L.append("")
    L.append("⚠️ `❓需裁定` 一栏**不许留空**：凡未映射的行一律落这里，⛔ 不猜。")
    L.append("")

    # 冲突节
    L.append("## 一、🔴 裁定之间的四处硬冲突（本清单无法自洽，须先裁）")
    L.append("")
    L.append("### 冲突 1　裁-141 保 `mag_cap_of()` ⟷ 裁-148 删 `mag_cap_mult`")
    L.append("")
    L.append("裁-141：`mag_cap_of()` **保留但收窄为近战专用**。")
    L.append("裁-148：`mag_cap_mult` **删除**。")
    L.append("")
    L.append("但 `player.gd:301-302` 实读：")
    L.append("")
    L.append("```gdscript")
    L.append("func mag_cap_of(id: String) -> int:")
    L.append("\treturn maxi(1, int((int(WeaponsClass.DEFS[id][\"mag\"]) + mag_bonus) * mag_cap_mult))")
    L.append("```")
    L.append("")
    L.append("🔴 `mag_cap_of()` **逐字读 `mag_cap_mult`**。删掉该字段，`mag_cap_of()` 无法编译/运行，")
    L.append("而它正是 裁-141 要保留的函数。**两条裁定不能同时成立。**")
    L.append("")
    L.append("### 冲突 2　裁-141 保 `give_weapon()`/`mag_cap_for()` ⟷ 裁-146② 删 24 把弹幕 DEFS 的 `mag`")
    L.append("")
    L.append("裁-146②：24 把弹幕武器的 DEFS **无** `mag`/`reload` 字段。")
    L.append("")
    L.append("但 `player.gd:337-338` 实读：")
    L.append("")
    L.append("```gdscript")
    L.append("func mag_cap_for(id: String) -> int:")
    L.append("\treturn int(WeaponsClass.DEFS[id][\"mag\"]) + mag_bonus")
    L.append("```")
    L.append("")
    L.append("而 `give_weapon()`（`player.gd:314-334`）对**任何**武器都无条件调它：")
    L.append("`slot_mags[id] = mag_cap_for(id)`（`:321` / `:325` / `:331` 三处）。")
    L.append("`player.gd:316` 的注释自己写着「未知 id 会在 mag_cap_for 直接崩」。")
    L.append("")
    L.append("🔴 24 把弹幕 DEFS 一旦删掉 `mag`，**捡起任何一把弹幕武器都会 KeyError 崩**。")
    L.append("裁-146② 与 裁-141 的「保留 `give_weapon` / `mag_cap_for`」不能同时成立。")
    L.append("")
    L.append("**冲突 2 的已知受害行（不止 `give_weapon`）**：")
    L.append("")
    L.append("| 位置 | 原文 | 后果 |")
    L.append("|---|---|---|")
    L.append("| `player.gd:321/325/331` | `slot_mags[id] = mag_cap_for(id)` | 捡任何弹幕武器即崩 |")
    L.append("| `game_main.gd:1495` | `pl.slot_mags[\"liechi\"] = pl.mag_cap_for(\"liechi\")` | `_smoke_trace_rank_probe` 崩 |")
    L.append("| `game_main.gd:4196` | `player.slot_mags[\"liechi\"] = player.mag_cap_for(\"liechi\")` | `_apply_sigil_contract` 崩 |")
    L.append("")
    L.append("⚠️ 这两处 `liechi`（裂髓杵）是**弹幕**武器，探针却直接给它灌配额——")
    L.append("说明「弹幕侧不再读弹匣」这件事**不只是删 `_fire()` 里的判定**，探针与印记契约也要一起改。")
    L.append("")
    L.append("### 冲突 3　裁-141 ⛔ 不许动 C3 ⟷ 裁-148 删 `mag_cap_mult`")
    L.append("")
    L.append("裁-141：⛔ 不许动近战探针 C1/C2/C2b/C2c/**C3**/S5。")
    L.append("")
    L.append("但 C3（`game_main.gd:7176-7180`）实读：")
    L.append("")
    L.append("```gdscript")
    L.append("pl.mag_cap_mult = 0.5")
    L.append("_ml_assert(pl.mag_cap_of(\"ml_cleaver\") == 2, \"C3 scarce_ammo 下阔刃配额 floor(4×0.5)\",")
    L.append("\tpl.mag_cap_of(\"ml_cleaver\"), 2)")
    L.append("pl.mag_cap_mult = 1.0")
    L.append("```")
    L.append("")
    L.append("🔴 C3 **逐字读写 `mag_cap_mult`**，且断言名就叫「C3 scarce_ammo 下阔刃配额」。")
    L.append("裁-148 删该字段 ⇒ C3 必断 ⇒ 与 裁-141 的「⛔ 不许动 C3」直接冲突。")
    L.append("")
    L.append("### 冲突 4　裁-148 的「会断两处断言」严重少算")
    L.append("")
    L.append("裁-148 写：删 `mag_cap_mult`「会断两处断言，须同步改：`game_main.gd:2626`、`:3052`」。")
    L.append("")
    L.append("实测 `mag_cap_mult` 全仓分布：")
    L.append("")
    L.append("| 文件 | 出现次数 |")
    L.append("|---|---|")
    L.append("| `game_main.gd` | **51** |")
    L.append("| `player.gd` | **13** |")
    L.append("| `data.gd` | **1** |")
    L.append("| **合计** | **65** |")
    L.append("")
    L.append("🔴 不是 2 处，是 **65 处**（其中 `game_main.gd` 43 行）。")
    L.append("另 `_calamity_ammo_mult_applied` 另有 **10** 处、`scarce_ammo` **45** 处（`game_main.gd` 44 + `player.gd` 1），")
    L.append("都不在裁-148 的「两处」里。**改绑灾祸的连带面被大幅低估。**")
    L.append("")

    L.append("## 二、逐行分色明细")
    L.append("")
    cur = None
    for f, ln, occ, side, fn, kind, src in rows:
        if f != cur:
            cur = f
            L.append("")
            L.append(f"### `{f}`")
            L.append("")
            L.append("| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |")
            L.append("|---|---|---|---|---|---|---|")
        esc = src.replace("|", "\\|")
        L.append(f"| {ln} | {occ} | **{side}** | `{fn}` | {kind} | `{esc}` | {ACTION[side]} |")
    L.append("")

    OUT.write_text("\n".join(L) + "\n", encoding="utf-8")
    print(f"[OK] wrote {OUT}")
    print(f"[OK] rows={len(rows)} occurrences={sum(r[2] for r in rows)}")
    for s in ["弹幕侧", "近战侧", "共用", "灾祸侧", "遗物侧", "非弹匣", "❓需裁定"]:
        l, o = by_side.get(s, [0, 0])
        print(f"   {s:8s} lines={l:3d} occ={o:3d}")
    unk = [r for r in rows if r[3] == "❓需裁定"]
    if unk:
        print(f"[WARN] {len(unk)} 行未映射（已落 ❓需裁定，未猜）：")
        for f, ln, occ, side, fn, kind, src in unk:
            print(f"   {f}:{ln}  fn={fn}  {src[:70]}")


if __name__ == "__main__":
    main()
