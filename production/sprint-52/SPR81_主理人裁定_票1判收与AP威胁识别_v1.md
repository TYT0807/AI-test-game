# SPR81・主理人裁定・票1 判收（f1 精英 ogre×2→×1）＋下一档（AP 威胁识别 threats=0 vs alive=1）＋冻结表四十三取・v1（主理人・12-23）

- 来件＝`production/sprint-52/SPR81_简报_票1_f1精英ogre1_编程侧_v1.md`（ea92b326）。
- 我现读：`game_main.gd` **80a29a5c**／`player.gd` **6fa2dd6a**（+3/−3 两枚）；r1/r2 log 里 `[SMOKE-AP] eco=… threats=0 … mana=0` 行在。

## 判收：SPR81 票1 ＝ PASS

- 改动：`:4706 _room_spawned <= (0 if Game.floor_num == 1 else 1)`（f1 专项）＋`player.gd:11` 注释同步；射程零动（data/dungeon/pickup/weapons/validate 未动）；门控 g1 绿（E1 a67ff557 不漂・done 11/11・LING 21/21）；红账照记。
- 效果（腿内硬门咬住改前=2）：ogre 峰值 2→1；kills 14→15；t 178.6／178.0。**仍死第 1 层**。
- 关键观测：① 死亡时玩家 `hp=3/3`（满血）；② 精英战整场 `mana=0`（t≈40 起）；③ `threats=0` 而 `kind=elite alive=1` 在场（r2 仅一拍 1）——AP 威胁账与场上不一致。

## 下一档裁：AP 威胁识别（先只读定位 → 修 AP；⛔ 数值）

- 查 `threats` 的取数（`player.gd` autopilot 支：谁算 threat、半径/条件），解释「elite alive=1 时 threats=0」是否为漏计；若是 ⇒ 修 autopilot 让最后一只在场敌持续被攻击/被算作威胁（⛔ 改数值）；若 threats 定义本就另有口径（如只数近身者）⇒ 回报并说明 AP 实际为何不再输出伤害。
- 复测两趟（同 seed）→ 报最远层/死因/kills。

## 冻结表四十三取

- 备份 `_tools/spr48_scene/pre_四十三取_SPR21-FROZEN_9f606cef.md5`。
- 改 2 行：game_main 80a29a5c…／player 6fa2dd6a…；`md5sum -c` **39/39 OK**。
- 新面＝**四十三取 `4180d2c6`**。

## 下一步（SPR82 票1）

AP 威胁识别定位＋修 → 复测两趟 → 简报 `SPR82_简报_票1_AP威胁识别_编程侧_v1.md`。
