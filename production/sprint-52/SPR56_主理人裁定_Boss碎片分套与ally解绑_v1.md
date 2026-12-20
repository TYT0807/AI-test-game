# SPR56・主理人裁定・Boss 碎片分套与 ally 解绑（美术窗提案 `3491e9ed`）・v1（主理人・12-20）

- 底稿＝`SPR56_提案_Boss碎片分套与ally解绑_美术窗_v1.md`（`3491e9ed`／3,642B／27 行・我独验 md5 符）。**收讫**。
- 行号更正：提案里 `boss.gd:131` 已随 T036/T041 漂移，实为 **`boss.gd:141`**（我现读 `grep -n`：`scripts/boss.gd:141: s.texture = Assets.g("boss_prism_shard")`；`ally.gd:28` 未动）。

## 一・三裁

| # | 裁 |
|---|---|
| S1 | **乙**：三枚新 shard（熔潮／玄渊／ally）＋ `prism shard` 留作守望者专用（字节不动 b7d94b5e）＋ ally 取新件。理由：甲的守望者 shard 新规格是方向级缺口（出图票闭不了环）；乙的三张表本票全闭・ally 与守望者**外观零漂移**（以 §三 最终采纳的字节拷贝 b7d94b5e 为准；4f5b147f 未用） |
| S2 | **命名**：`boss_pyro_shard.png`／`boss_third_shard.png` 照 A3 词头律；ally 那枚 **`ally_shard.png`**（非 boss 族・归 ally；不沿用 `boss_` 前缀，免破 A3 词头律）。`boss_prism_shard.png` 不动 |
| S3 | 出图规格照提案 §一（熔潮横置圆角菱 10×8 ≤4 色；玄渊竖置窄条 5×12＋erase(6,6) ≤3 色；ally＝现件转写 10×12 4 色）；12×12・⊆65 槽・半透明 0・verify() 范式 |

## 二・出图令（outbox T044 → 美术窗）

- 三枚 PNG 落 `_tools/spr56_scene/out_shards/`（⛔ 写 `resources/`）：`strip_boss_pyro_shard.png`／`strip_boss_third_shard.png`／`strip_ally_shard.png`；报 md5-8＋色数＋bbox＋探针 log 面号；R2 双渲恒等。
- 进仓（`resources/texture/generated/`＋`--import`＋`assets.gd` GEN_NAMES +3＋`boss.gd` shard 按 `codex_id` 取 `SHARD_TEXTURES`＋`ally.gd:28` 改取 `ally_shard`）归编程侧另票（排出图定稿后）。
- ⛔ 动 `boss_prism_shard.png`／`boss_prism_core.png`／`boss_prism_death_shard.png`／`boss_pyro_core.png`／`boss_third_core.png`／冻结表。

## 三・出图收讫＋ally 色映射裁（12-20 17:3x）

- 美术窗三枚落 `_tools/spr56_scene/out_shards/`（我现读盘）：`strip_boss_pyro_shard.png` 117B md5 **`88cf2ff9`**（横菱 10×8・4 色）／`strip_boss_third_shard.png` 108B md5 **`6139712a`**（窄条 5×12＋孔・3 色）／`strip_ally_shard.png` 139B md5 `4f5b147f`（4 色＝重墨/老木/沉木/矿壁）／log `9d44501f`。**熔潮／玄渊两枚 ACCEPTED・定稿**。
- **ally 色映射＝不采用**（`4f5b147f` 留档）：现件 4 色在 65 槽 0 命中（DE-LEGACY 存量色）；美术窗所报「hue 漂移已披露」成立。裁：**`ally_shard.png` ＝ `boss_prism_shard.png` 字节拷贝（`b7d94b5e`）＋存量豁免（DE-LEGACY 同族・非新美术资产・零视觉漂移）**——ally 外观零漂移、且与守望者彻底解绑。
- 进仓票 outbox **T045**（→编程侧）：三枚 png（`boss_pyro_shard`／`boss_third_shard`／`ally_shard`＝prism 字节拷贝）＋`--import`＋`assets.gd` GEN_NAMES +3＋`boss.gd` `SHARD_TEXTURES[codex_id]`＋`ally.gd:28` 改取 `ally_shard`；death_shard 不动。
