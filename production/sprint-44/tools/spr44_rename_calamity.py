#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR44 切片一 · game_main.gd 灾祸改绑的机械换名（裁-112 / 裁-163）

把指向已删字段 `player.mag_cap_mult` / `pl.mag_cap_mult` 的引用换成 game_main 的
新灵光回复系数 `ling_mult`，并把 `_calamity_ammo_mult_applied` 换成
`_calamity_ling_mult_applied`、`scarce_ammo` 换成 `scarce_ling`。

⚠️ 本脚本只做**换名**让代码能编译；断言里钉死弹匣语义的死数（0.5 / 0.3 / -30% /
「弹药荒（弹匣…）」/ 岩浆≠冰 差额）**不在此脚本处理**——那些测的规则已被裁-112 取消，
按裁-164「删断言必须有据」另行逐条处置。
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
TARGET = ROOT / "scripts" / "game_main.gd"

SUBS = [
    # 字段换名
    (r"\b_calamity_ammo_mult_applied\b", "_calamity_ling_mult_applied"),
    (r"\bscarce_ammo\b", "scarce_ling"),
    # player 侧已删字段 → game_main 的灵光系数
    (r"\bplayer\.mag_cap_mult\b", "ling_mult"),
    (r"\bpl\.mag_cap_mult\b", "ling_mult"),
]


def main():
    text = TARGET.read_text(encoding="utf-8")
    orig = text
    counts = {}
    for pat, rep in SUBS:
        text, n = re.subn(pat, rep, text)
        counts[pat] = n
    TARGET.write_text(text, encoding="utf-8")
    print("[OK] 换名完成：")
    for pat, n in counts.items():
        print(f"   {pat:42s} → {n} 处")
    print(f"[OK] 文件长度 {len(orig)} → {len(text)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
