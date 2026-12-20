# SPR58・实施单・headless 物理拍预算（甲）＋收口收据（乙）・编程侧 v1（主理人・12-20）

- 依据：`SPR58_票面_headless帧预算_编程侧_v1.md`（`7ca057ee`）＋主窗三裁（§一）。
- 🔴 生效条件（⑭ 成对）：本单随电（T051）直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。基线：HEAD `15aaf59`・冻结表二十二取 `771381b7`。

## 一・三裁（票面 §三）

| # | 裁 |
|---|---|
| ① | **乙 先立**（收口收据・只报不判）＋**甲 立项**（本单本体・改分母＝物理拍）＋**丙 ⛔ 入主尺**（阈值硬门与差⑧正典冲突，只许新立专腿用） |
| ② | **准**：收口印 `physics_frames`＋`playing` 假值拍数，并入本单 |
| ③ | 裁-236 #6 照在册「另立单」，本单不追；甲落地后若照旧漂，另票 |

## 二・改点（`scripts/game_main.gd`・`b8768dc0`）

1. **甲・物理拍预算**：新开关（如 `SMOKE_TICK_BUDGET`；名字你定报我）：`_smoke` 且该值 >0 ⇒ `_physics_process` 内计起拍后 `>= N` 即 `get_tree().quit()`；⛔ 不设／空 ⇒ 行为逐字照旧（既有腿零影响）。`--quit-after` 留作宽裕外层保险（其值须 > 预算对应的 idle 帧上界）。
2. **乙・收口收据**：每跑收口印一行（标 `[SMOKE-BUDGET]`）：`idle_frame=…`／`physics_frame=…`／`ratio=…`／`game_time=…`／`playing_false_ticks=…`；一律**情报・⛔ 判据**（⛔ 入任何在册硬门）。
3. **耦合**：`SMOKE_RESIDUE_RULER=9000` 与 `--quit-after` 同一个数走两处的耦合须一并说明＋处置（方案你的，交件写明）；⛔ 让留痕探针预算与跑长脱钩。

## 三・禁项

⛔ 动 `player.gd`／`boss.gd`／`slug.gd`／`data.gd`／`validate.gd` 断言；⛔ 新 rng 源；⛔ 把 `[SMOKE-BUDGET]` 或 R 值写成硬门；⛔ 改在册腿件；⛔ commit／push／刷冻结表（我判收后二十三取）。

## 四・期望与交件

- **不设新开关**：标准 ENVBASE 1 腿＝E1 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・done 11 段全绿。
- **设新开关**：两趟专腿（同 ENVBASE・同 seed）终 `Game.time` 相等（差 0）；`[SMOKE-BUDGET]` 行落盘且两趟 `physics_frame` 相等；`Game.time` 两趟差 0。
- 若既有探针对不上 ⇒ **停报我**（⛔ 自改断言）。
- 交件带实测数（两专腿 log 面号・`[SMOKE-BUDGET]` 行原文・ENVBASE 各项・`git diff --stat`）。
