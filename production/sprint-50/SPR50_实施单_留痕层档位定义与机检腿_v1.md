# SPR50・实施单・留痕层档位定义＋机检腿（编程侧）・v1（主理人・12-18 22:15）

- 底稿＝蒸馏窗票面 `production/sprint-50/SPR50_票面_留痕层落仓灰版共享_v1.md`（`45910f00`／22,925B／106 LF）＋我五项裁（§二）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**（令＝下一封电）。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・范围（只动一件）

- **唯一改点＝`scripts/validate.gd`（现面 `8f91886b`／185,556B／LF 3,338）**：新增只读自证腿 `_res_tier()`＋开关 **`SMOKE_RESIDUE_TIER`**（默认关＝**一行不打** ⇒ 现有日志面逐字不变）；`_RES_DECLARED` 17→**18**（同行注释臂名册同步加）。
- ⛔ 动 `scripts/game_main.gd`（现面 `bd14b0ca`／562,338B／LF 11,258・＝CRLF→LF 归一后现面，commit `0c90fdd`）／`scripts/assets.gd`（`ccd34a3a`）／`scripts/slug.gd`（`0957977b`）／`resources/`／metrics／jsonl。
- 现读基准：`resources/texture/monsters/` png 87 枚（`_die.png` 18／`_remains.png` 3＝knight・minotaur・ogre）・`_DIE_IDS` 19 id 折算 **18 家**。
- 验收条款＝底稿 §五 **T1–T10 逐条照落**（每条＝日志字段名＋期望值＋边界态）；§六 禁止事项照落。

## 二・五项裁（对底稿 §七・依此定案）

1. **「≤24/层」＝走甲**：该「天然上界」推导的「每房至多 1 具」不成立 ⇒ **原表述作废（入我账）**；判据改**双量只报不封顶**（在册节点数＝当房枚数；记录数＝本层累计死亡数）；⛔ 任何封顶/淘汰实现；裁①（全部留存）不动。
2. **去色系数不动**：`assets.gd:321` `0.299／0.582／0.114 × 0.72` 照旧＝正典（改则灰版面与历史面号谱系全变、收益为零）；⛔ 改系数・⛔ 为此补注释（assets.gd 冻结面不动）。
3. **T3 新臂入册**：`_RES_DECLARED` 17→18 照准；**R2 原判据一字不动（仍为闸）**；双档同现时：T3 为族级定位红、R2 为同根聚合红（同一次运行按同一红记一笔，归属 T3）。
4. **档 R 像素来源＝走甲**：档 R 一律以 `<家>_remains.png` 件为准；**不要求 remains 与 die 末格等值**（knight 同源 4096/4096 只报；minotaur／ogre 0/4096 系独立残肢件）；旧口径「remains＝die 末格同形件」废（入我账）。
5. **分母口径照准**：T1 家集分母＝由 `_DIE_IDS` 现读折算的 18 家（tex 键归一）＝「在架怪种数」正定义；⛔ 新写第三份名册。

## 三・期望（提交实测数）

- 静态腿：`SMOKE_RESIDUE_TIER` 关 ⇒ 日志面与现基逐字不变；开 ⇒ `[SMOKE-RESIDUE-TIER] done checked=N declared=N failed=0`（N＝其自读值）＋T1–T10 各自原样行。
- 标准 ENVBASE 回归 1 腿：E1 指纹 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 checked==declared。
- 新面号报我（validate.gd 新 md5）→ 我独验 → 判收 → **我刷冻结表（十一取）**＋commit＋push。
- churn 对照：`SMOKE_SEED` 必钉；⛔ 比你自报数冒充我核。

## 四・收口

- 交件带 session 全串＋实测数（改前／改后两面：validate.gd md5／字节／LF；回归腿 raw log md5）。⛔ 动冻结表／git／data.gd。
