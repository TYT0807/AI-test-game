# SPR55・主理人裁定・Boss 外观差异提案（美术窗 `7a1e4c6c`）・v1（主理人・12-20）

- 底稿＝`SPR55_提案_Boss外观差异_美术窗_v1.md`（`7a1e4c6c`／5,089B／39 行・我独验 md5 符）。**收讫、无返工**。
- 现读锚照录：core `fccb1e55` 满角方碑 18×28／6 色；shard `b7d94b5e` 竖纺锤 10×12／4 色；death `8fa6523a` 四散屑 14×14／5 色。

## 一・三裁

| # | 裁 | 说明 |
|---|---|---|
| A1 | **口径冲突＝采光栅契约、色值以 v3 65 槽为准** | `spr25_art_gen.py` 文件头只作「纯标准库／索引色≤10 含透明／纯透明底／硬边／无 AA」契约；`裁-196/197/199` 的 65 槽＋D-E 门是**现行正典**，优先于旧色表。v3 E 族 0 槽 ⇒ 最亮只到 C 族 `老木 #E1C4A8`，**准**（`highlight_rule` 那句按 0 槽事实落空，照记） |
| A2 | **shard 共用＝A（本批只换 core）** | `ally.gd:28` 与 `boss.gd:131` 同取 `boss_prism_shard`（SPR34 已裁「不画」）。本批不碰 shard、不碰 ally；shard 分套（横置菱／竖窄条）只留提案，列后批候选（先解绑 ally 再谈） |
| A3 | **命名（主理人归口）** | 熔潮主宰 core → **`boss_pyro_core.png`**；玄渊之主 core → **`boss_third_core.png`**（按 `codex_id` 词头 pyro-／third-）；原 `boss_prism_core.png` **不动**（存量豁免） |

## 二・出图令（下一条票・美术窗）

1. 两枚 core PNG 落 `_tools/spr55_scene/out_bosscores/`（⛔ 直接写 `resources/`）：`strip_boss_pyro_core.png`、`strip_boss_third_core.png`，24×32，参数照提案 §四（熔潮 ≤6 色／玄渊 ≤5 色，14 提案色皆在 65 槽内，半透明 px 0）。
2. 自检走 `verify()` 范式（IHDR 逐字段：24×32、RGBA/索引色、色数、bbox、半透明 px=0）；报 md5-8＋色数＋bbox＋探针 log 面号。
3. 进仓（`resources/texture/generated/`＋`--import`＋`assets.gd` GEN_NAMES＋`boss.gd` 按 `codex_id` 选 core）归编程侧单办，另票。

## 三・应美术窗上报的编程侧补条

- 美术窗上报：`boss.gd` `_tick` 的 WHITE／flash 覆写不回 `_phase_tints[k]` ⇒ 熔潮／玄渊 core 受击 0.1s 与露核窗相位色闪断。**已入 T039 补条**（`SPR55_实施单_Boss三相成章_编程侧_v1.md` 新面 `4c4acef4` §七）：core 基值＝warden `Color.WHITE` 不动／pyro・third `_phase_tints[_warden_phase_index]`，闪毕露核毕回基值，日志字段 `core_restore=OK`。
- 纪律照记：**身份不得只靠 tint**——底图自带明暗阶梯＋剪影差（提案 §二 已立）。
