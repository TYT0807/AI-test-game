# SPR51・实施单・C1 破坏产物代价（HAZARD 产物带伤＋[SMOKE-BREAK-USE]）（编程侧）・v1（主理人・12-19）

- 底稿＝蒸馏窗票面 `production/sprint-51/SPR51_票面_C1破坏产物代价_v1.md`（`7b348b84`／16,436B／112 LF）＋我七裁（§二）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・范围

- 唯一改点＝`scripts/game_main.gd`（现面 `8d528c5a`）：
  - 运行期名单 `_break_haz`（仅 `_arena_fire`（:5299 区）里 `to==HAZARD_COORD` 的产物格 append；`_build_arena`（:5497 区）重建即清；⛔ 新存档字段）。
  - 新 `_tick_break_hazard(delta)`＋独立累加器 `_break_t`；挂点＝紧随 `_tick_floor_theme(delta)` 调用（:604 区）之后、`if not _game_over:` 闸内（照票面）。
  - 伤害＝1 血／跳・周期 0.5s（30 拍）・首跳宽限 8 拍；**smoke 旁路**照抄在册形状（`player.hp = maxi(hp-1,1) + hp_changed.emit + print`・否则 smoke 无敌吞掉＝恒不响）。
  - 新探针族 `[SMOKE-BREAK-USE]`（SC1–SC7 照票面 §五）；`_BREAK_USE_DECLARED := 7`；开关名 **`SMOKE_BREAK_USE`**（⛔ 复用 `SMOKE_ARENA`）。
- ⛔ 动 `scripts/slug.gd`／`validate.gd`／`assets.gd`／`data.gd`／`resources/`／metrics／jsonl／冻结表／git。

## 二・七裁（对票面 §八・全照票面荐案）

| # | 裁 |
|---|---|
| A 射程 | **甲**：只对破坏产物带伤（运行期名单 `_break_haz`）；⛔ 凡 HAZARD 带伤（装饰格免疫・SC6 守） |
| B 周期 | **0.5 s＝30 拍** |
| C 首跳宽限 | **8 拍** |
| D 灾祸乘数 | **不吃** |
| E 与主题岩浆叠伤 | **同拍互斥**（SC7 带 [4,7]） |
| F 探针要求 | 只跑本轮能触发的件；缺件如实报「未受核」（照 S51 案甲 d1 口径） |
| G 名单落点 | **运行期名单** |

- SC3/SC7 建议带：站桩 3.0s＝180 拍 → 6 跳 → 带 **[4,7]** 照准。
- 口径订正已落设计稿 append（`41c4b48d`）照记。

## 三・期望

- 新腿（`SMOKE_BREAK_USE=1`）：`[SMOKE-BREAK-USE] done checked=7 declared=7 failed=0`；SC1–SC7 原样行；SC1 今日基线性必红→修后绿（非空心）。
- 标准 ENVBASE 回归 1 腿：E1 指纹 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 checked==declared・ATTACH png=99・`[SMOKE-DIE]` 19/19・ACT 行枚=0。
- 既有 `[SMOKE-BREAK]` 四拍行字段**一字不增不减**。
- 若出现预期外红 ⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数（改前／改后面 md5／字节／LF＋腿 raw log md5）→ 我独验 → 判收 → 我刷冻结表＋commit＋push。

## 四・禁项

- 照票面 §七 全列（⛔ 新建伤害体系・⛔ 改其它数值／碰撞定义・⛔ 新存档字段・⛔ 新 rng・⛔ 动既有 [SMOKE-BREAK] 字段・⛔ 复用 SMOKE_ARENA）。
