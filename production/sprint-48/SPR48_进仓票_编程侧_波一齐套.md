# SPR48・进仓票（编程侧）・波一齐套＝6 基帧＋18 条带＋die 段接线（12-14・裁批 §H252 后生效）

- 性质：**波一验收后的唯一进仓口径**。美术件已裁批定稿（r3 六枚＝总表 §5・r4 十八条带＝裁批电 12-14 午后）；本票＝文件落仓＋`_die` 约定接线＋门控自证。
- 🔴 硬前置（动手前逐字节现读，不符即停报我）：源件 md5 必须＝下表；`production/sprint-48/SPR48_设计实稿_波次总表_小怪重做.md` 面 **94397884** 之上追加的 §5 裁批行与台账 §H252 已落盘。
- ⛔ 本票范围外：其它 15 家任何件・波二・`slug.gd` 图集通道・git 写・冻结表刷新（收官由我刷）・任何断言语义自改。

## §一・文件落仓（24 枚→`resources/texture/monsters/`・原位原名）

| 目标名 | 源（md5-8／字节） | 动作 |
|---|---|---|
| goblin.png | goblin_s3_a `c92d955d`／455 | 覆盖 `7416c4aa` |
| wraith.png | wraith_s3_a `decfe971`／465 | 覆盖 `b814d89e` |
| orc.png | orc_s3_a `90a25083`／577 | 覆盖 `5824031e` |
| imp.png | imp_s3_b `128ddf72`／350 | 覆盖 `fe15496a` |
| skeleton.png | skeleton_s3_a `1cbd5385`／473 | 覆盖 `0c4f5602` |
| plant.png | plant_s3_a `b1f4cbef`／541 | 覆盖 `09a1a9e9` |
| goblin_walk.png | r4 `de6c899b`／690 | 覆盖 `5f3b1e2f` |
| wraith_walk.png | r4 `ccbd0f08`／704 | 覆盖 `5737d4b6` |
| orc_walk.png | r4 `2421fe70`／845 | **新增**（盘上原无・仍在约定路径＝⛔ 触注册表） |
| imp_walk.png | r4 `5844d16c`／521 | 覆盖 `5215ab00` |
| skeleton_walk.png | r4 `11e2fee8`／687 | 覆盖 `967d13b8` |
| plant_walk.png | r4 `369d6127`／805 | 覆盖 `d53884ab` |
| 六家 `_idle.png` | goblin `43debb45`/456・wraith `9dc8e33b`/471・orc `7d5f672b`/570・imp `d14723c8`/351・skeleton `6631a8c7`/477・plant `d2768b8b`/540 | 覆盖五家＋**新增** orc |
| 六家 `_die.png` | goblin `783a9b71`/809・wraith `07e4d939`/721・orc `9956a0fa`/842・imp `ce770d96`/561・skeleton `b88e94f3`/735・plant `541e011c`/869 | **全新增**（128×32・bd8・ct6） |

- 源目录：基帧＝`_tools/spr48_art/s48_r3_wave1six/out_s3/`・条带＝`_tools/spr48_art/s48_r4_strips/out_r4/`。
- 格式腿（美术窗盘上现读反证行・我采信）：在架 `goblin_walk/idle`＝bd8 **ct3 孤例**，其余＝ct6；本批一律 **bd8 ct6 RGBA**，goblin 旧 ct3 随覆盖消失。⛔ 以旧档要求 ct3。

## §二・die 段约定升格（设计层・正文在此，代码＝转写）**〔12-14 午后裁改 B′・旧「8fps＋骸堆常显」作废〕**

1. 新约定：`monsters/<名>_die.png`＝死亡段・横条・32 px 格・**12 fps 单次播放・⛔ 循环・末帧＝最后可见帧**（4 格÷12＝**0.333 s ＜ 在册 0.35 s 回收窗**——我窗现读 slug.gd `_die()`：通用支在 queue_free **前**尸身仍计 `"enemies"` 组成员（文件内组表现读：仅 jie_shou 支有 remove_from_group），清门判据 `get_nodes_in_group("enemies").is_empty()` 受其影响 ⇒ **⛔ 加长 0.35 窗・⛔ 改组行为・⛔ 动那两个 0.35 字面量**＝本票范围外；「回收窗由 die 长度派生」之甲案就此否决）。8fps 只属 walk 条带口径，die 用 12 是**表现代层专属常数**，⛔ 外溢。
2. 回退链改：**有 die 条带→die 条带；无→idle 帧；无→基帧**（assets.gd 现行为「die 取 idle 帧」在 die 缺位时**逐字保留**；⛔ 动 `:177-181` 拼接语义）。
3. **零新 rng・零新状态**：die 只吃表现层，⛔ 影响掉落／逻辑死亡时刻／E1 指纹路径；六家在架与六道复用位（jie_shou/tun_sheng→wraith・xiang_hui→skeleton・dou_zhai→imp・man_lei→plant）自动继承，⛔ 为其加任何映射。
4. **骸堆常显＝撤回**（我裁・0.333 s 末帧已是最长可得；尸身 0.35 s 回收＝现状行为逐字保留）・⛔ 淡出（＝新状态）・若作者日后要「尸骸留地」，那是**另票特性**（须连 enemies 组账一起裁），不在本批。

## §三・门控与两瞬复查（自报必须带实测数）

- 全套照在册口径：validate `problems=0`・每探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0・E1 指纹（`SMOKE_META_FINGERPRINT=1`）逐字不漂移・churn **钉 `SMOKE_SEED`** 只比断言行（`[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳不比）。
- 附接入票 P2/P3/P4 两瞬（进仓前后各一趟）：P2＝六家 walk 4 格整除✓・P3＝六 idle 同名基帧在册・P4＝**孤儿反查必须认 `<名>_die.png` 为约定件**——修法是让探针按**可观测输出**（文件名模式匹配约定）断言，🔴⛔ 把生产判定字符串复制进 oracle（在册教训：门槛串多处＝假绿）。
- 新断言 **D1**（die 接线自证・12-14 午后随 §二 B′ 改语义）：运行期六家各杀一只，打印 `[SMOKE-DIE] id / die 源（strip|idle|base）/ 帧数 / 末帧可见?`——「末帧可见」＝同一具尸在回收窗内**至少一次**采到 `sprite.frame==3`（12 fps 下 f3 窗＝t∈[0.250,0.350)・⛔ 旧「定格==末帧」措辞作废：定格段仅 ~0.017 s 且节点随后即灭，不可在盘上断言）。基准现算＝六家 strip・4 帧・Y；dou_zhai 行必须 die 源＝strip。采样点建议 t≈0.10（期望 f1）与 t≈0.30（期望 f3）两拍，逐家原样输出。
- `SMOKE_SAVE` 类长跑趟照旧 `--quit-after 3200`（防「帧数不足的假绿」在册案）。

## §四・交件面（回我什么）

1. 24 枚落仓后**盘上现读**逐枚 md5／字节（对照 §一表）；2. 改动文件清单＋各自新 md5（预期仅 assets.gd／slug.gd 中实际接 die 段所需最小改动处＋探针件）；3. 全门控汇总行＋`[SMOKE-DIE]` 12 行原文；4. 发现任何机检不适配⇒**停下报我裁定**，⛔ 自改断言或改本票。

<!-- 票=主理人亲撰・源件指纹=out_s3/out_r4 同趟现读（与交件表逐枚比对全中）・24 枚已由主理人窗独立复算与 R2 双跑（见台账 §H252） -->
