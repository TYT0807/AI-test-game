# SPR54・实施单・碰撞框与世界尺度对齐（编程侧）・v1（主理人・12-19）

- 底稿＝蒸馏窗票面 `production/sprint-52/SPR54_票面_碰撞框与世界尺度对齐_v1.md`（`64105d66`／10,901B／44 LF）＋我六裁（§二）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・范围（Z1 甲 为主）

改点＝`scripts/slug.gd`（现面 `fe97e07c`）＋`scripts/validate.gd`（现面 `00bfbcfd`）：

1. **拆分 scale（Z1 甲）**：
   - `self.scale = Vector2.ONE * _cfg["scale"]`（逻辑缩 cfg ⇒ 碰撞圆 r9.0 世界 r = **9.0×cfg**，与 32 代同值）；
   - `sprite.scale` 承担显示补偿 `32/cell`（32 代 1.0・64 代 0.5）——净显示缩放 = cfg×32/cell（逐像素与改前同）；
   - 现读两处 `scale = ...monster_display_scale(...)`（`:282`／`:331`）与既有的 `sprite.scale` 写入点（`:1213–1223` 受击压扁等）要一并现读处理（乘底 scale / 还原基值）；其它读 `scale` 的地方（影子/受击/探针）逐处现读核，在交付件列清单。
2. **接触门（Z3）**：`slug.gd:495` `dist < 14.0` → **`dist < (9.0 * cfg + 7.0)`**（半径和・等价写法亦可）；`boss.gd:218` `22.0` **不动**；`slug.gd:860` `+ 7.0` 照旧。
3. **两臂口径随动（授权改断言）**：validate ⑯R11（系数∈{1.0,0.5}）／⑰R12（同帧==slug.scale.x）——改读新结构（如 sprite.scale.x／self.scale.x==cfg）；交件列改点原文。
4. **新机检臂（Z5）**：受击圆三闸（逐家 世界 r==9.0×cfg・直径/视觉高==0.5625・门序 sign 归零）；在册计数另立名（`_…_DECLARED` 你定，报我）。

⛔ 动 `player.gd`（r7.0 ⛔ 动・V-IV-4）／`boss.gd` 22.0／`bullet.gd`（裁-226 作废・照旧 3.0）／`data.gd` cfg 值／`assets.gd`／`resources/`。

## 二・六裁（Z1–Z6）

| # | 裁 |
|---|---|
| Z1 | **甲**：降显挪 sprite・逻辑缩 cfg 留 self ⇒ 世界 r＝9.0×cfg |
| Z2 | 维持 32 代比值（0.5625）全族归一；⛔ 新尺度表；玩家 r7.0 不动 |
| Z3 | slug 接触门改半径和；boss 22.0 不动 |
| Z4 | 不另分段 |
| Z5 | 受击圆新机检臂归编程侧立 |
| Z6 | 裁-226 作废・现盘 bullet 3.0 为准 |

## 三・期望

- 新臂 done checked==declared failed=0；比值闸全族 0.5625；门序闸 隔空=0。
- 标准 ENVBASE 回归：E1 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 checked==declared・ATTACH png=99・DIE 19/19。
- 其它腿（ACT／BREAK-USE／CAL-BREAK 等）照旧绿；**屏上尺寸逐像素不变**（净 sprite 缩放同改前）。
- 若既有探针因 scale 接线改动而对不上 ⇒ **停报我**（除授权的两臂外 ⛔ 自改断言）。
- 交件→我独验→判收→我刷冻结表（十八取）＋commit＋push。
