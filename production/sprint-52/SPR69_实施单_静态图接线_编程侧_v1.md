# SPR69・实施单・票3 静态图接线（圣所卡面 3＋Boss 立绘 3）・编程侧 v1（主理人・12-22）

- 依据＝作者 12-22 判断栏：静态图「圣所卡面接线进游戏」「Boss 立绘接线」都选。
- 现读基：HEAD 106bc50（已推）／冻结表 三十二取 **82f5bf97**（39/39）／`menu.gd 4bb91ac4`・`boss.gd d3051e83`・`validate.gd 2fe45872`・`game_main.gd 4bf7e4cb`・`hud.gd 970c2896`・`shrine_panel.gd`（现读自报）。
- 素材源（仅编辑锚，都在 `_tools/`）：
  - 圣所卡面：`_tools/spr67_art/out_shrine_cards/shrine_card_{obj,pow,life}_v1.png`（7a940376 1024×1536／e902f080 1024×1536／d979d826 1086×1448）
  - Boss 立绘：`_tools/spr64_art/out_boss_portraits/boss_portrait_{prism,pyro,third}_v1.png`（3283f9e1 1024×1536／9980a199 1086×1448／6ce057cc 1086×1448）

## 一・进资源（缩放＋裁切，⛔ 原尺寸进仓）

| 落盘 | 源 | 目标尺寸 |
|---|---|---|
| `resources/texture/bg/shrine_card_obj.png` | spr67 obj | 512×768（2:3） |
| `resources/texture/bg/shrine_card_pow.png` | spr67 pow | 512×768 |
| `resources/texture/bg/shrine_card_life.png` | spr67 life（先居中裁到 2:3 再缩） | 512×768 |
| `resources/texture/bg/boss_portrait_prism.png` | spr64 prism | 320×480（2:3） |
| `resources/texture/bg/boss_portrait_pyro.png` | spr64 pyro（裁 2:3） | 320×480 |
| `resources/texture/bg/boss_portrait_third.png` | spr64 third（裁 2:3） | 320×480 |

- 照 S68 先例：落盘后跑 `--import`（.import 边车同面入库）；自报逐件字节/md5。
- 资产登记闸／ATTACH 枚等随动照 S68 先例自报（旧腿不回改）。

## 二・圣所卡面接线（`scripts/shrine_panel.gd` `_make_card`／`open`）

- 每张卡加一张底图 TextureRect（在文本之下、牌面之上，`KEEP_ASPECT_COVERED`、`mouse_filter=IGNORE`、modulate alpha ≤0.35，须保证 14px 正文与 20px 卡名可读——若与牌面深底冲突致底座变暗，可降 alpha 或叠加半透底罩，取「字清楚」为准）。
- **映射（主窗裁）**＝按 offer id 取三族：
  - `obj`（物）：`blood_relic`／`ore_upgrade`／`relic_suffix`／`greed_pact`／`shard_pact`
  - `pow`（力）：`power_surge`／`wind_dance`
  - `life`（命）：`heal`／`ward_boon`／`purify`
  （表外未知 id 回退＝无图/obj，⛔ 崩。）
- 缺件守卫：`load()` 拿不到图 ⇒ 该卡不建 TextureRect＋不报 ERROR（可在 SMOKE 下打一行告警），牌面照旧可玩。
- ⛔ 改 `SHRINE_OFFERS` 文案/数值、⛔ 改价效、⛔ 新开关、⛔ 新存档字段。

## 三・Boss 立绘接线（`scripts/hud.gd`＋`boss.gd`/`game_main.gd` 现读落点自选）

- Boss 房开战时 HUD 显示该 Boss 立绘一张（`prism_warden`→prism／熔潮主宰→pyro／玄渊之主→third——取 `Data.BOSS_PHASE_GRAMMARS` 或 `CODEX_BOSS_NAMES` 现键自读、⛔ 手抄假键）；非 Boss 房/开战前/击破后隐藏；位置挂在 `_boss_box` 旁（右侧中上）或自选但须不遮 Boss 血条、不遮玩家。
- 立绘 modulate 照 title_main 先例（alpha ≤0.5），`mouse_filter=IGNORE`；缺件守卫同 §二。
- 三只 Boss 的 id→图 映射须静态可证（三枚各 1 命中、无第四支）。
- ⛔ 动相位机/弹幕/伤害/`boss_phase_changed` 语义；⛔ 新 rng／新存档字段／新 SMOKE 段（⛔ 新开关）。

## 四・验收（自证＋门控＋离屏目视）

1. ENVBASE 全套门控（SMOKE_SEED=12345）＋四门＋done 11 段全绿＋E1 a67ff557 不漂＋`lg_engine_chk` 红=0（照 S69 票2 门控形制）。
2. **离屏无感复拍**（照裁定 6df4458a §二形制，另起 TAG）：① 圣所面板三卡一张（用既有 SMOKE_S32_SHRINE 形制或等价的 set_offers 驱动）；② Boss 房（任一只即可或三只）一张显示立绘；落 `_tools/spr69/out_shots/`——主窗 Read 自看判收。
3. 简报落 `production/sprint-52/SPR69_简报_票3静态图接线_编程侧_v1.md`；面号同一次 md5sum 取。
4. ⛔ 刷冻结表／commit／push（判收后主窗做）。
