# SPR53・实施单・beholder_walk 量化件替换进仓（编程侧）・v1（主理人・12-19）

- 依据：S53 票1 W1（只办 beholder_walk 一枚量化）＋蒸馏窗量化件 `9e275c7c`＋美术窗目视「可接受」`1967588a`。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。
- 序：排 S53 minotaur 臂之后或并行自定（改点面不相交：本票只动 resources/）。

## 一・替换一枚（512×64 RGBA・替换非新增）

| 目标 | 现面 | 新面 |
|---|---|---|
| `resources/texture/monsters/beholder_walk.png` | `7615d182`（47,198B・9035 色） | **`9e275c7c`**（16,317B・10 色） |

- 源＝`_tools/spr49_art/ai_relift/out_s53p1_beholder_walk/_strip_beholder_walk_q8.png`（逐字节复制）。
- 改前先备旧一枚（㊓）。`--import` 刷新该枚边车；png 99 不变・remains 3 不动。
- ⛔ 动 `beholder_hurt.png`（9622f219）／其它 beholder 件／其它家任何件・⛔ 重编码。

## 二・期望

- 新 `beholder_walk.png` 512×64；md5 == `9e275c7c`；`--import` rc=0。
- 标准 ENVBASE 回归 1 腿：E1 指纹 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 checked==declared・ATTACH png=99・DIE 19/19。
- 若探针因 beholder_walk 换代而对不上 ⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我 commit＋push（冻结表不动：`a736c9b6` 39/39）。
