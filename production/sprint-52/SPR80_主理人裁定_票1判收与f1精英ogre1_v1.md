# SPR80・主理人裁定・票1 判收（灵光拾取 +12）＋下一档（f1 精英 ogre×2→×1）＋冻结表四十二取・v1（主理人・12-23）

- 来件＝`production/sprint-52/SPR80_简报_票1_灵光拾取12_编程侧_v1.md`（efe074d5）。
- 我现读：`scripts/game_main.gd` **97cb5e92**／`scripts/pickup.gd` **e219c89e**（+18/−18 两枚）；r11c/r12c DONE 在盘（`kills=14`，r12c `stall floor=1 room=(1,1) elite alive=2 hp=3/3`）。

## 判收：SPR80 票1 ＝ PASS

- `pickup.gd:23` `LING_GAIN 8.0→12.0`（唯一数值真源）；`game_main` A-04/B-04/A-07 动态推导（牙留）；LING 探针 21/21（62.0／100.0／58.4）旧字面零回潮。
- 门控 g3 绿（E1 a67ff557・done 11/11・FZ 37/2={game_main,pickup}）。
- 复测 r11c t=64.3 kills=14／r12c t=289.1 kills=14：**仍死第 1 层**（精英房 alive=2 ogre，r12c 见 hp=3/3 僵持拍）⇒ 按令回报，触发下一档。
- 红账（chain-1 leg bug ×3、chain-2 grep -f 假红）照记。

## 下一档裁：f1 精英房 ogre×2 → ×1（甲-3）

- f1 精英房表定头两枚 ogre 改为 **1 枚**（f==1 专项；⛔ 动其它层表、⛔ 动 ogre 属性/正面甲、⛔ 动通用预算系数、⛔ 动生成 E1）。
- 顺手：`scripts/player.gd:11` 注释「5.6（8×0.7）」→ 同步为 12×0.7=8.4（同票随改、面漂照记）。
- 改后同 seed 复测两趟 → 报最远层/死因/kills；仍死第 1 层 ⇒ 回报再议（如 f1 精英预算再降或 ogre hp 专项——届时另裁）。

## 冻结表四十二取

- 备份 `_tools/spr48_scene/pre_四十二取_SPR21-FROZEN_30f68e55.md5`。
- 改 2 行：game_main 97cb5e92…／pickup e219c89e…；`md5sum -c` **39/39 OK**。
- 新面＝**四十二取 `9f606cef`**。

## 下一步（SPR81 票1）

f1 精英 ogre×2→×1（＋player.gd:11 注释同步）→ 复测两趟 → 简报 `SPR81_简报_票1_f1精英ogre1_编程侧_v1.md`。
