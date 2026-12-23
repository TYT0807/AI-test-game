# SPR83・主理人裁定・票1 判收（AP 逃生阀）＋数值档（ogre dmg 4→2）＋冻结表四十四取・v1（主理人・12-23）

- 来件＝`production/sprint-52/SPR83_简报_票1_AP逃生阀_编程侧_v1.md`（f5e19f1c）。
- 我现读：`scripts/player.gd` **4a1cd5e8**（`git diff` 4/4・4 hunk：2943／2949／2964／2966）；HEAD cdef19f。

## 判收：SPR83 票1 ＝ PASS

- 逃生阀三门同判据（`>= 2`→`>= 1`，调用侧 2 处＋被调侧 1 处＋注释）——偏离「一行」的字面但按数据依据（改前四趟死亡支＝flank 60%+）**照准**。
- 实效：edge_dash 合计 2→13；`threats=1` 指纹 13（改前 0）；首拍 20.3→9.6s。
- 复测：r5 t=303.6 kills=15／r6 t=68.9 kills=15，**仍停第 1 层**（死现场皆边带内）⇒ 阀非瓶颈，按令面转数值档。
- 自修欠账（DEEPEST 闸 `>=1`、删假红 `dash ≤ band`、FZL 现算、注释措辞）照记；ogre_hold 去重另票照记。

## 数值档（射程点名）：ogre `dmg` 4 → 2

- `data.gd:69` ogre `dmg 4→2`（唯一改动；⛔ 动 hp/armor/speed、⛔ 动他敌、⛔ 动 BASE_MAX_HP）。
- 理由：死因首位＝「摸一下就死」（ogre dmg 4 vs 玩家 hp 3）；改 2 后一击剩 1 hp＝允许一次失误。
- 改后同 seed 复测两趟；仍停 f1 ⇒ 回报再议（DPM 档：起手 dmg/间隔；或蓝回复）。⛔ 本轮多改。

## 冻结表四十四取

- 备份 `_tools/spr48_scene/pre_四十四取_SPR21-FROZEN_4180d2c6.md5`。
- 改 1 行：player 4a1cd5e8…；`md5sum -c` **39/39 OK**。
- 新面＝**四十四取 `1050bdec`**。

## 下一步（SPR84 票1）

ogre dmg 4→2 → 复测两趟 → 简报 `SPR84_简报_票1_ogre_dmg2_编程侧_v1.md`。
