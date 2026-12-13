#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR44 切片一 · 裁-144 蓝耗表落盘核对 + 满蓝可发射次数

从 scripts/weapons.gd 实读 DEFS，与 裁-144 的蓝耗表逐把核对：
  1. id 是否存在、kind 分类（弹幕 vs 近战）是否与裁定一致
  2. 裁定表里写的 dmg / count / interval 是否等于磁盘现值（抓转录错）
  3. 算 floor(100 / 蓝耗) = 满蓝可发射次数

输出：production/sprint-44/SPR44_编程侧_蓝耗表落盘核对.md
只读，不改 weapons.gd。
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
WEAPONS = ROOT / "scripts" / "weapons.gd"
OUT = ROOT / "production" / "sprint-44" / "SPR44_编程侧_蓝耗表落盘核对.md"

# ── 裁-144 蓝耗表（逐字抄自主理人裁定文件 §四）──────────────────────────
# id -> 蓝耗/发
RULING = {
    "zhushan": 2, "liechi": 5, "guanglei": 9, "fushe": 6,
    "mw_swarm": 3, "mw_arc": 4, "mw_cluster": 8, "bw_prism_latch": 14,
    "bw_seam_light": 5, "bw_core_hammer": 10, "bw_sixfold_ring": 6,
    "bw_quiet_gauge": 3, "bw_tide_gauge": 3, "bw_clinkant_fang": 8,
    "bw_slack_half": 4, "bw_cinder_rake": 4, "bw_red_dial": 4,
    "bw_abyss_ledger": 12, "bw_half_beat": 6, "bw_black_silt": 3,
    "bw_third_key": 4, "th_kunai": 7, "wd_whisper": 4, "wd_cinnifuse": 9,
}
# 裁-144：近战一律 0
MELEE_IDS = ["ml_cleaver", "ml_needler", "sp_thorn", "sh_bulwark", "ml_frostbite"]

KIND_MELEE = {"melee", "spear", "shieldbash"}
KIND_PROJ = {"projectile", "throw", "wand"}


def parse_defs(text):
    """粗解析 weapons.gd 的 DEFS：按顶层 `\t"id": {` 切块。

    ⚠️ 字符串字段（kind/name）捕获后必须剥掉引号，否则 `"melee"`（带引号）
    永远不会等于集合里的 `melee`，分类会全落空。
    """
    STR_KEYS = {"kind", "name"}
    defs = {}
    blocks = re.split(r'\n\t"([a-z_0-9]+)":\s*\{', text)
    # blocks = [pre, id1, body1, id2, body2, ...]
    for i in range(1, len(blocks) - 1, 2):
        wid, body = blocks[i], blocks[i + 1]
        d = {}
        for key in ("kind", "name", "dmg", "count", "interval", "mag", "reload",
                    "speed", "reach", "arc_deg", "pierce", "life", "spread", "explosive"):
            m = re.search(r'"%s":\s*([^,\n]+)' % key, body)
            if m:
                v = m.group(1).strip().rstrip(",").strip()
                if key in STR_KEYS:
                    v = v.strip('"')
                d[key] = v
        defs[wid] = d
    return defs


def num(s, default=None):
    if s is None:
        return default
    try:
        return float(s)
    except ValueError:
        return default


def main():
    text = WEAPONS.read_text(encoding="utf-8", errors="replace")
    defs = parse_defs(text)

    L = []
    L.append("# SPR44 切片一 · 裁-144 蓝耗表落盘核对 + 满蓝可发射次数")
    L.append("")
    L.append("出单：编程侧　　日期：2026-12-05　　批次：S44")
    L.append("依据：`SPR44_裁定_裁141至150_切片一阻塞项.md` §四 裁-144")
    L.append("数据源：`scripts/weapons.gd`（**实读磁盘**，非自报）")
    L.append("生成器：`production/sprint-44/tools/spr44_ling_cost_check.py`")
    L.append("")
    L.append("## 〇、总量核对")
    L.append("")
    n_total = len(defs)
    melee = [w for w, d in defs.items() if d.get("kind") in KIND_MELEE]
    proj = [w for w, d in defs.items() if d.get("kind") in KIND_PROJ]
    other = [w for w, d in defs.items() if d.get("kind") not in KIND_MELEE | KIND_PROJ]
    L.append(f"- 磁盘武器总数：**{n_total}** 把（裁定 §〇 实测 29 ✅）")
    L.append(f"- 近战（melee/spear/shieldbash）：**{len(melee)}** 把 → {'、'.join('`%s`' % w for w in melee)}")
    L.append(f"- 弹幕（projectile/throw/wand）：**{len(proj)}** 把")
    if other:
        L.append(f"- 🔴 **kind 未归类**：{len(other)} 把 → {'、'.join('`%s`' % w for w in other)}")
    L.append("")
    # kind 细分
    from collections import Counter
    kc = Counter(d.get("kind", "?") for d in defs.values())
    L.append("| kind | 把数 |")
    L.append("|---|---|")
    for k, v in sorted(kc.items(), key=lambda x: -x[1]):
        L.append(f"| `{k}` | {v} |")
    L.append("")
    L.append("## 一、🔴 裁定表与磁盘的差异")
    L.append("")
    diffs = []
    # 1) 裁定表里的 id 是否都在磁盘
    for wid in RULING:
        if wid not in defs:
            diffs.append(f"裁定表 id `{wid}` **磁盘不存在**")
    # 2) 磁盘弹幕武器是否都在裁定表
    for wid in proj:
        if wid not in RULING:
            diffs.append(f"磁盘弹幕武器 `{wid}`（kind=`{defs[wid].get('kind')}`）**裁定表没有蓝耗**")
    # 3) 近战是否都在 MELEE_IDS
    for wid in melee:
        if wid not in MELEE_IDS:
            diffs.append(f"磁盘近战武器 `{wid}` **不在裁-144 近战清单**")
    for wid in MELEE_IDS:
        if wid not in defs:
            diffs.append(f"裁-144 近战 id `{wid}` **磁盘不存在**")
    # 4) 裁定表里有没有把近战写进弹幕表
    for wid in RULING:
        if wid in defs and defs[wid].get("kind") in KIND_MELEE:
            diffs.append(f"裁定表把近战 `{wid}`（kind=`{defs[wid].get('kind')}`）列进了弹幕蓝耗表")
    if diffs:
        for d in diffs:
            L.append(f"- 🔴 {d}")
    else:
        L.append("- ✅ id 集合完全对齐：裁定 24 把弹幕 id 全部存在于磁盘且 kind 属弹幕；磁盘 24 把弹幕全部有蓝耗；5 把近战对齐。")
    L.append("")

    L.append("## 二、逐把核对（磁盘实值 vs 裁定表）")
    L.append("")
    L.append("| id | 名称(磁盘) | kind | dmg 磁盘/裁定 | count 磁盘/裁定 | interval 磁盘/裁定 | 蓝耗/发 | 满蓝可发射次数 |")
    L.append("|---|---|---|---|---|---|---|---|")
    # 裁-144 表里附带的 dmg/count/interval（用于抓转录错）
    RULING_STAT = {
        "zhushan": (1.0, 1, 0.30), "liechi": (0.7, 5, 0.72), "guanglei": (3.5, 1, 0.90),
        "fushe": (1.6, 1, 0.85), "mw_swarm": (0.8, 1, 0.16), "mw_arc": (0.6, 1, 0.45),
        "mw_cluster": (1.6, 1, 0.85), "bw_prism_latch": (5.0, 1, 1.10),
        "bw_seam_light": (1.0, 1, 1.00), "bw_core_hammer": (1.5, 1, 2.40),
        "bw_sixfold_ring": (0.35, 6, 0.62), "bw_quiet_gauge": (0.50, 1, 0.80),
        "bw_tide_gauge": (0.55, 1, 0.35), "bw_clinkant_fang": (2.0, 1, 1.40),
        "bw_slack_half": (0.90, 1, 1.10), "bw_cinder_rake": (0.70, 1, 0.85),
        "bw_red_dial": (0.85, 1, 1.00), "bw_abyss_ledger": (4.5, 1, 1.30),
        "bw_half_beat": (0.90, 3, 0.90), "bw_black_silt": (0.60, 1, 0.90),
        "bw_third_key": (0.65, 1, 1.00), "th_kunai": (2.20, 1, 0.90),
        "wd_whisper": (0.45, 2, 0.90), "wd_cinnifuse": (2.60, 1, 0.78),
    }
    stat_mismatch = []
    rows = []
    for wid, cost in RULING.items():
        d = defs.get(wid, {})
        dmg = num(d.get("dmg"))
        cnt = num(d.get("count"), 1.0)
        itv = num(d.get("interval"))
        rdmg, rcnt, ritv = RULING_STAT[wid]
        def cell(disk, rul):
            if disk is None:
                return f"— / {rul}"
            ok = abs(disk - rul) < 1e-6
            return f"{disk:g} / {rul:g}" + ("" if ok else " 🔴")
        if dmg is None or abs(dmg - rdmg) > 1e-6:
            stat_mismatch.append(f"`{wid}` dmg 磁盘={dmg} 裁定={rdmg}")
        if cnt is None or abs(cnt - rcnt) > 1e-6:
            stat_mismatch.append(f"`{wid}` count 磁盘={cnt} 裁定={rcnt}")
        if itv is None or abs(itv - ritv) > 1e-6:
            stat_mismatch.append(f"`{wid}` interval 磁盘={itv} 裁定={ritv}")
        shots = 100 // cost
        rows.append((wid, d.get("name", "?"), d.get("kind", "?"),
                     cell(dmg, rdmg), cell(cnt, rcnt), cell(itv, ritv), cost, shots))
    for r in rows:
        L.append("| `%s` | %s | `%s` | %s | %s | %s | **%d** | **%d** |" % r)
    L.append("")
    L.append("## 三、近战 5 把（裁-144：一律蓝耗 0）")
    L.append("")
    L.append("| id | 名称 | kind | mag | reload | 蓝耗 | 满蓝可发射次数 |")
    L.append("|---|---|---|---|---|---|---|")
    for wid in MELEE_IDS:
        d = defs.get(wid, {})
        L.append("| `%s` | %s | `%s` | %s | %s | **0** | **∞（不耗蓝）** |" % (
            wid, d.get("name", "?"), d.get("kind", "?"),
            d.get("mag", "?"), d.get("reload", "?")))
    L.append("")
    L.append("## 四、满蓝可发射次数（floor(100 ÷ 蓝耗)，供主理人校准）")
    L.append("")
    L.append("| 蓝耗/发 | 满蓝可发射次数 | 武器 |")
    L.append("|---|---|---|")
    from collections import defaultdict
    bycost = defaultdict(list)
    for wid, cost in RULING.items():
        bycost[cost].append(wid)
    for cost in sorted(bycost):
        L.append("| **%d** | **%d** | %s |" % (
            cost, 100 // cost, "、".join("`%s`" % w for w in bycost[cost])))
    L.append("")
    L.append("⚠️ 上表是**纯算术**（`floor(100 ÷ 蓝耗)`），⛔ 不含任何实跑。")
    L.append("   「满蓝可发射次数」在实机里还受 `interval` / `count` / 换弹等影响，本单不改这些。")
    L.append("")
    L.append("## 五、🔴 裁定表 dmg/count/interval 与磁盘不符项")
    L.append("")
    if stat_mismatch:
        for m in stat_mismatch:
            L.append(f"- 🔴 {m}")
    else:
        L.append("- ✅ 24 把的 dmg / count / interval 与磁盘**逐字一致**，无转录错。")
    L.append("")
    L.append("## 六、⚠️ 名称口径提示")
    L.append("")
    L.append("裁-144 表用的是**切片四的新名**（朱砂符／直尺／散火符／闷铃／连珠符／朱砂针／双响铳），")
    L.append("磁盘现名仍是旧名（朱砂笔／光雷尺／集束榴弹／静默计量表／涨潮表／红盘指针／半 slack 铳）。")
    L.append("**本单不做武器改名**（切片四），故上表「名称(磁盘)」列一律填磁盘现名，id 为准。")
    L.append("")

    OUT.write_text("\n".join(L) + "\n", encoding="utf-8")
    print(f"[OK] wrote {OUT}")
    print(f"[OK] total={n_total} melee={len(melee)} proj={len(proj)} other={len(other)}")
    print(f"[{'WARN' if diffs else 'OK'}] id-diffs={len(diffs)}")
    print(f"[{'WARN' if stat_mismatch else 'OK'}] stat-mismatch={len(stat_mismatch)}")
    for x in diffs:
        print("   DIFF:", x)
    for x in stat_mismatch:
        print("   STAT:", x)


if __name__ == "__main__":
    main()
