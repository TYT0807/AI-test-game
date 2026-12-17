# SPR49・实施单・批2 knight hurt 进仓（编程侧）・v1（主理人・12-17 §H442）

- 依据＝§H429 判收的 knight hurt 交付（`_tools/spr49_art/knight_hurt/out_h1/_strip_hurt.png`・512×64・8 格・**md5-8 `0007d22e`**/2,263 B・9 色・α{0,255}；同字节别名 `knight_hurt.png`）；§H424 批3 已把 knight 入 `_DIE_IDS`（19 家）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**（本电即起工令＝下一封电里点票面现读）。
- 额度⑲分写：起窗 **1**／返工 **2**（批2 另计）。

## 一・素材进仓（1 枚・逐字节复制・⛔ re-encode）

| 家 | 落盘名 | md5-8 | 尺寸 | 格 |
|---|---|---|---|---|
| knight | `knight_hurt.png` | `0007d22e` | 512×64 | 8 |

- 源 `_tools/spr49_art/knight_hurt/out_h1/_strip_hurt.png` → `resources/texture/monsters/knight_hurt.png`；`--import` 腿落边车。
- **png 83→84・边车 83→84**・remains 3 不动・hurt 家数 5→**6**。⛔ 重生成／重拷其它件。

## 二・代码面＝零预期（门自动纳）

- `assets.monster_frames` 的 `_monster_attach(name,"hurt")` 与 `SMOKE-HURT` 臂分母均现读盘上 → knight 自纳（格数现读・8 格无碍：帧数==8、fps==8×3=24、非循环、格径==walk 格径 512×64）。**若你现读发现某处写死 5／41／计数=旧值 ⇒ 停并报我（⛔ 自改常数）**。

## 三・期望（双腿・同 env 族＋SMOKE_HURT=1 probe・SMOKE_SEED=12345・9000 尺）

- `[SMOKE-HURT] done checked=45 declared=45 failed=0`（6×5＋15×1）・分母枚 **6**・无件家枚 **15**・在册枚 21。
- ATTACH `png=84`（P4 png=84・hurt 类=6・orphans=0）・`ids=37` 不变。
- 不变面逐字同批1 收口（SPR49P2）：R2 18/18・DIE/GSHADOW 19/19・GREY2 9/9・SCALE 6・REMAIN 面・两腿 `[ERR]=0`・`problems=0`、E1 指纹两侧 `f8f948ff` 恒等。
- churn 对照＝**SPR49P2 双腿**；白名单＝png 83→84 计数行・SMOKE-HURT 计数/分母行・knight hurt 逐家行（新入册：CELL band／REMAIN 无关／SMOKE-HURT 5 断言）・既有抖动族（AUDIO tick／RESIDUE state）。
- 硬序：①1 枚 png → ②`--import` → ③双腿全套件；改前 pre 备份照㊓。

## 四・收口

- 交件带 session 全串＋实测数 → 我独验 → 判收 ⇒ 我刷冻结表（预期只漂 validate=0、素材面增）＋README＋push。⛔ 你动冻结表／git／data.gd。
