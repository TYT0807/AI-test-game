#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SPR44 切片一 · 裁-166 第 2 步：删 24 把弹幕 DEFS 的 `mag` / `reload`

🔴 顺序硬前置（裁-166）：必须**先**完成第 1 步（player.gd 七个函数收窄为近战专用）
再跑本脚本。顺序反了＝捡弹幕武器 KeyError。

只删 kind ∈ {projectile, throw, wand} 的块；melee / spear / shieldbash 一字不动。
幂等：已无 mag/reload 的块跳过。
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
TARGET = ROOT / "scripts" / "weapons.gd"

KIND_MELEE = {"melee", "spear", "shieldbash"}

# 匹配 `"mag": 8,` 或 `"reload": 0.9,`（含前导空白），以及无尾逗号的变体
PAT = re.compile(r'\s*"(?:mag|reload)":\s*[-0-9.]+,?')


def main():
    lines = TARGET.read_text(encoding="utf-8").splitlines(keepends=True)
    out = []
    cur_id = None
    cur_kind = None
    changed = {}
    for line in lines:
        m = re.match(r'\t"([a-z_0-9]+)":\s*\{', line)
        if m:
            cur_id = m.group(1)
            cur_kind = None
        mk = re.match(r'\t\t"kind":\s*"([^"]+)"', line)
        if mk:
            cur_kind = mk.group(1)

        # 只在弹幕块内、且确实含 mag/reload 时才动
        if (cur_id and cur_kind and cur_kind not in KIND_MELEE
                and re.search(r'"(?:mag|reload)":', line)):
            # 🔴 只删 `"mag": N,` / `"reload": M,` 这两个键值对（含它们自己的尾逗号），
            #    ⛔ 绝不动该行**末尾**的逗号——GDScript 字典项之间必须靠逗号分隔，换行不算分隔符。
            new = PAT.sub("", line)
            if new != line:
                changed.setdefault(cur_id, []).append((line.strip(), new.strip()))
            out.append(new)
        else:
            out.append(line)

    TARGET.write_text("".join(out), encoding="utf-8")
    print(f"[OK] 改动武器数 = {len(changed)}")
    for wid, pairs in changed.items():
        for old, new in pairs:
            print(f"   {wid}:\n     - {old}\n     + {new}")
    if len(changed) != 24:
        print(f"🔴 期望 24 把弹幕武器，实际改动 {len(changed)} 把——请核对")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
