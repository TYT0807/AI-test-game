#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR44 切片一 · 裁-144 蓝耗表落进 weapons.gd DEFS

在每把武器的 `"kind": "..."` 行之后插入 `"ling_cost": N,`。
幂等：已存在 `ling_cost` 的块跳过。
只增字段，⛔ 不删 mag / reload（那是裁-166 第 2 步，由另一个脚本做）。
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
TARGET = ROOT / "scripts" / "weapons.gd"

# 裁-144 蓝耗表（逐字抄自主理人裁定 §四）
COST = {
    "zhushan": 2, "liechi": 5, "guanglei": 9, "fushe": 6,
    "mw_swarm": 3, "mw_arc": 4, "mw_cluster": 8, "bw_prism_latch": 14,
    "bw_seam_light": 5, "bw_core_hammer": 10, "bw_sixfold_ring": 6,
    "bw_quiet_gauge": 3, "bw_tide_gauge": 3, "bw_clinkant_fang": 8,
    "bw_slack_half": 4, "bw_cinder_rake": 4, "bw_red_dial": 4,
    "bw_abyss_ledger": 12, "bw_half_beat": 6, "bw_black_silt": 3,
    "bw_third_key": 4, "th_kunai": 7, "wd_whisper": 4, "wd_cinnifuse": 9,
    # 近战一律 0（裁-144）
    "ml_cleaver": 0, "ml_needler": 0, "sp_thorn": 0,
    "sh_bulwark": 0, "ml_frostbite": 0,
}


def main():
    text = TARGET.read_text(encoding="utf-8")
    lines = text.splitlines(keepends=True)

    # 找出每个武器块的 `"kind":` 行号
    out = []
    cur_id = None
    inserted, skipped, missing = [], [], []
    seen_ids = set()
    for i, line in enumerate(lines):
        m = re.match(r'\t"([a-z_0-9]+)":\s*\{', line)
        if m:
            cur_id = m.group(1)
            seen_ids.add(cur_id)
        out.append(line)
        # 在 `"kind": "xxx",` 行之后插入
        if cur_id and re.match(r'\t\t"kind":\s*"[^"]+",\s*$', line.rstrip("\n") + "\n"):
            if cur_id not in COST:
                missing.append(cur_id)
                continue
            # 该块是否已有 ling_cost？看后面几行
            lookahead = "".join(lines[i + 1:i + 12])
            if '"ling_cost"' in lookahead:
                skipped.append(cur_id)
                continue
            out.append('\t\t"ling_cost": %d,\n' % COST[cur_id])
            inserted.append(cur_id)

    for wid in COST:
        if wid not in seen_ids:
            missing.append(wid + "(DEFS 中未找到)")

    TARGET.write_text("".join(out), encoding="utf-8")
    print(f"[OK] inserted={len(inserted)} skipped={len(skipped)} missing={len(missing)}")
    if inserted:
        print("   inserted:", ", ".join(inserted))
    if skipped:
        print("   skipped (already present):", ", ".join(skipped))
    if missing:
        print("   🔴 MISSING:", ", ".join(missing))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
