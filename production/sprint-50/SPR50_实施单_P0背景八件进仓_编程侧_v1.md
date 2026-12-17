# SPR50・实施单・P0 背景八件进仓（素材面）（编程侧）・v1（主理人・12-18 §H484）

- 依据＝§H464–§H475 判收的 S50 静态大画幅 P0 八件（1536×1024・全 PASS）；终面表见 §H483。**本票只落素材进仓**（⛔ 接线：显示层/主题切换属设计面，另票）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・⛔ 未获电令不得动工。
- 额度⑲：起窗 **1**／返工 **2**。

## 一・八件（逐字节复制・源 `_tools/spr45_relay/outbox/`）

| 层 | 源 | md5-8 | 目标 |
|---|---|---|---|
| silent | RAW_gen_TRIAL68.png | `9d7b9dad` | `resources/texture/bg/floor_silent.png` |
| ice | RAW_gen_TRIAL69.png | `9d721b4e` | `resources/texture/bg/floor_ice.png` |
| swamp | RAW_gen_TRIAL70.png | `c0a5be79` | `resources/texture/bg/floor_swamp.png` |
| vines | RAW_gen_TRIAL74.png | `841a1abd` | `resources/texture/bg/floor_vines.png` |
| toxic | RAW_gen_TRIAL80.png | `800767cf` | `resources/texture/bg/floor_toxic.png` |
| magma | RAW_gen_TRIAL81.png | `a11e7055` | `resources/texture/bg/floor_magma.png` |
| vein | RAW_gen_TRIAL82.png | `bf678200` | `resources/texture/bg/floor_vein.png` |
| pressure | RAW_gen_TRIAL83.png | `d068e5d8` | `resources/texture/bg/floor_pressure.png` |

- 新目录 `resources/texture/bg/`（8 png ＋ `--import` 8 边车）；png 84→**92**（85? 现基=84 于 monsters ＋ resource 其他不计——以「`resources/texture/bg/*.png` 8 枚」为准）。
- ⛔ 动 `resources/texture/monsters/` 任何件・⛔ 动 scripts（接线另票）・⛔ 动 P1 三件/参考件（另票留档）・⛔ 重编码。

## 二・期望

- `--import` 腿 rc=0、`.import` 8 枚在盘、逐枚 源 md5 == 目标 md5。
- 全套件（同 env 族）无新增红：`[ERR]`=0・problems=0・E1 指纹 `f8f948ff` 不漂；**如 ATTACH/png 计数类探针因新增 8 png 而红 ⇒ 停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我刷冻结表（预期 validate 不动）＋push。
