# SPR84・主理人裁定・票1 判收（ogre dmg 4→2）＋下一档（SKILL_CD 22→14）＋冻结表四十五取・v1（主理人・12-23）

- 来件＝`production/sprint-52/SPR84_简报_票1_ogre_dmg2_编程侧_v1.md`（3a5fb0f5）。
- 我现读：`scripts/data.gd` **318a62e1**（1/1・hunk @@ -69）；player 4a1cd5e8／game_main 80a29a5c 未动。

## 判收：SPR84 票1 ＝ PASS

- 唯一改动 data.gd:69 ogre `dmg 4→2`；射程证据（`git show` 逐行 diff=2；全表 `"dmg": 4,` 余 1 枚 demon 未动；16 枚零动核）照收。
- 门控 g3/g4 绿（E1 不漂・done 11/11）；LING l3 21/21。
- 复测四趟：全停第 1 层；**r1（t=433.4 kills=23）与 r5（t=195.3 kills=18）两趟打进 f1 boss 房**（改前六趟仅一次）；r5 首见 hp=2 拍（旁证）。
- 红账（g1 假红 G7 类、串链 TAG 缺陷、批 2 叠跑作废、validate 散文漂移）照记。
- 欠账转主窗裁：`validate.gd:2233/:2255` 散文（ogre dmg 4）→ **随 SPR85 顺手刷文**（同票，面漂照记，⛔ 改断言）；ogre_hold 机检 → 照记候后。

## 下一档裁：DPM／蓝经济 → SKILL_CD 22.0 → 14.0

- `player.gd:21` `SKILL_CD 22.0→14.0`（唯一改动；⛔ 动 SKILL_DUR 6.0／起手 dmg／间隔／蓝回复）。
- 理由：零蓝拍 28–50%、免蓝连发占空比 6/22≈27% → 改后 6/14≈43%（断供缓解，直接作用在「啃不动」的瓶颈上）。
- 改后同 seed 复测两趟；仍停 f1 ⇒ 回报再议（起手 DPM 或蓝回复）。

## 冻结表四十五取

- 备份 `_tools/spr48_scene/pre_四十五取_SPR21-FROZEN_1050bdec.md5`。
- 改 1 行：data 318a62e1…；`md5sum -c` **39/39 OK**。
- 新面＝**四十五取 `60b9cc96`**。

## 下一步（SPR85 票1）

SKILL_CD 14.0 ＋ validate 散文顺手刷 → 复测两趟 → 简报 `SPR85_简报_票1_SKILL_CD14_编程侧_v1.md`。
