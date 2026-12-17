# SPR48・进仓票（编程侧）・波二齐套＝5 基帧＋15 条带＋影件解耦（12-14 深夜・裁批 §H281 后生效）

- 性质：**波二美术验收后的唯一进仓口径**。六家定稿已裁批（总表 §5）・五家 M5 条带已收讫（shadow／flameskull 双带＝本批末件）・**zombie 整体候补录票**（§五）。本票＝文件落仓＋影件解耦＋门控自证。
- 🔴 硬前置（动手前逐字节现读，不符即停报我）：源件 md5＝下表；`production/sprint-48/SPR48_设计实稿_波次总表_小怪重做.md` 面 **312d3168** 之上的双带裁批行与 D1 复算行已落盘・台账 §H281／§H282／§H283 已落盘；`resources/texture/monsters/shadow.png` 现读仍 **025672bf**／**20×8**・`scripts/slug.gd:118` 现读仍是 `_shadow.texture = Assets.monster("shadow")`（此二条＝§〇 前提，不符＝在册已变，停）。
- ⛔ 本票范围外：zombie 任何件・波三九家・`slug.gd` 除 §〇 那一行外的任何改动・`data.gd` 数值与贴图分支・git 写・冻结表刷新（收官由我刷）・任何断言语义自改。

## §〇・🔴 前置发现＝shadow 基帧被全体敌人当「脚下影子」・必须先解耦再入架（我窗现读证据）

- 证据（现读）：`scripts/slug.gd:118` 取 `Assets.monster("shadow")` 作 `_shadow.texture`・`_shadow.position=(0,12)`・`z_index=-1`・随 `_bob` 缩放（:403 与 :459 两处）；而盘上 `monsters/shadow.png`＝**20 宽 × 8 高・单色 (0,0,0,90)・112 px**——它压根不是 32×32 家族格，是一件**专职影子素材**被顺手当家族基帧挂着。
- 冲突：波二 shadow 定稿＝32×32・不透明横渍（72 px (16,10,12)α255 ＋ 骨淡缕 11 px ＋ 青冷痕 2 px・α∈{0,255}）⇒ 直接覆盖＝**每一只敌人脚下变成一摊彩色渍、缕尖插进脚部**。这不是美术走偏，是「一张图两处正典」的耦合，⛔ 靠改美术解决。
- 裁定＝**影件解耦**（照 `assets.gd` 既有散件 preload 惯用法・零新美术）：
  1. 🔴 **先落件**：把在册 `monsters/shadow.png` **逐字节复制**为 `resources/texture/ground_shadow.png`（md5 必须仍＝`025672bf`・20×8・⛔ 重画・⛔ 改 α・⛔ 缩放・⛔ 转格式）；随后 `--headless --path . --import` 让 Godot 自产 `.import`。
  2. **再改码**（最小两处）：`assets.gd` 顶部 const 区加 `const T_GROUND_SHADOW := preload("res://resources/texture/ground_shadow.png")`（与 `T_JIE_SHOU_OVERLAY`／`T_SLUG` 同法同区）；`slug.gd:118` 改 `_shadow.texture = Assets.T_GROUND_SHADOW`。🔴 顺序不可反（preload 路径缺件＝编译期挂整局）。
  3. 🔴 ⛔ 把 `ground_shadow.png` 放进 `monsters/` 目录（在册 `validate.gd` P4b 会把「不在 MONSTER_NAMES 的基帧 png」判成隐形件＝**假红**）・⛔ 为它加 `MONSTER_NAMES` 条目（那会污染 P2／P4／D1 全链）。
  4. **解耦自证＝新断言 D2**（只读可观测属性）：任一 slug 实例打印 `[SMOKE-GSHADOW] id / 影子件是否==家族基帧对象 / 影子件宽×高 / 非透明独色数 / α 众数`，基准＝`false / 20x8 / 1 / 90`；🔴 判定式内 ⛔ 出现 `res://resources/texture/ground_shadow.png` 字面量（生产判定串复制进 oracle＝在册教训）・路径只作打印信息。
- 附带记账（我账，非你账）：我在 §H280 与前记把旧 shadow 写成「8×20」＝**宽高倒置**，实测 20 宽 × 8 高；不影响任何判定（该件本批只作复制源），已在我台账更正。

## §一・文件落仓（21 枚→`resources/texture/monsters/`・原位原名）

| 目标名 | 源（md5-8／字节） | 动作 |
|---|---|---|
| wolf.png | `out_w2/wolf_prop_b.png` `ff0b8bb8`／259 | 覆盖 `fcdc7d31` |
| mush.png | `out_w2mush/mush_prop_b.png` `905648f2`／238 | 覆盖 `d37c22a2` |
| flameskull.png | `out_w2fs/flameskull_prop_c.png` `e13b080d`／240 | 覆盖 `c0dd992c` |
| vampire.png | `out_w2vamp/vampire_prop_c.png` `643116d3`／175 | 覆盖 `19756e0d` |
| shadow.png | `out_w2shadow/shadow_prop_b.png` `b6cb9dcb`／171 | 覆盖 `025672bf`（🔴 须在 §〇 步骤 1 之后） |
| wolf_walk／wolf_idle／wolf_die | `out_w2m5/` `a53c8a52`／411・`5e0d902e`／263・`a639b4d3`／457 | **全新增**（盘上原无） |
| mush_walk／mush_idle／mush_die | `out_w2mush5/` `c26f450f`／421・`f965c81a`／237・`922e3e3d`／483 | **全新增** |
| flameskull_walk／_idle／_die | `out_w2fs5/` `b90f08b3`／394・`13168020`／231・`820ba815`／355 | **全新增** |
| vampire_walk／_idle／_die | `out_w2vamp5/vamp_*` `c108068c`／277・`643116d3`／175・`56fc794f`／366 | **全新增**・🔴 **落仓改名** `vamp_*`→`vampire_*`（内容逐字节不变・md5 不变）・⛔ 保留 `vamp_` 旧名（不在 MONSTER_NAMES＝P4a 孤儿假红） |
| shadow_walk／shadow_idle | `out_w2shadow5/` `c1fc73fb`／293・`e73d5d6c`／177 | 覆盖 `ada2d5cd`／`e4b44b8d`（旧影子专用遗留条带） |
| shadow_die | `out_w2shadow5/shadow_die.png` `ad569af4`／283 | **新增** |
| `resources/texture/ground_shadow.png` | 逐字节复制自在册 `shadow.png` `025672bf`／119 | **新增**（§〇 步骤 1） |

- 源目录：`_tools/spr48_art/s48_r5_wave2/`。
- 计数：**新增 14**（13 条带＋`ground_shadow.png`）・**覆盖 7**（五基帧＋`shadow_walk`／`shadow_idle`）・新 `.import` **14 枚**（Godot 自产・⛔ 手写）。
- 格式腿（我窗 IHDR 逐枚现读）：21 枚一律 **bd8 ct6 RGBA・comp0 filt0 inter0**；基帧与 idle＝32×32・walk 与 die＝128×32（4 格）✓・⛔ 以波一 goblin ct3 孤例为要求。

## §二・约定（设计层・本票零新增代码语义）

1. die 段**逐字复用**波一在册 B′ 约定：12 fps 单次播放・⛔ 循环・末帧＝最后可见帧・4 格÷12＝0.333 s ＜ 在册 0.35 s 回收窗 ⇒ ⛔ 加长该窗・⛔ 改 `enemies` 组行为・⛔ 动那两个 0.35 字面量。8 fps 只属 walk 口径・⛔ 外溢。
   ⚠ 随 D1 复算（台账 §H283）我方 M5 die 闸已改写＝**(a) 格数 ≥3・(b) 段时长 ≤0.35 s・(c) 末帧非空且残留件可指认**；旧「die／idle 帧比 ≥1.0」登记为**口径退化项**（idle 恒 1 格⇒比值恒＝格数）・探针 ⛔ 再断言该比值、也 ⛔ 拿参考侧 `cov_r` 阈值（≥0.6×峰）套我方 op 计数（分母不同）。
2. 回退链不变：**有 die 条带→die 条带；无→idle 帧；无→基帧**；⛔ 动 `assets.gd` 现有拼接语义。
3. ⚠ **idle 不保证与基帧逐字节同**：wolf／mush／flameskull／shadow 四家 idle＝基帧「tip 升一格」（各 2 变像素）・唯 **vampire idle 与 prop_c 逐字节同**（`643116d3`）⇒ ⛔ 任何断言写 `idle == base`（在册 P3 只查名与在盘・已核不受影响）。
4. 零新 rng・零新状态：条带只吃表现层，⛔ 影响掉落／逻辑死亡时刻／E1 指纹路径。
5. 自动继承（⛔ 加映射）：`echo`／`jing_tong`（`tex: "shadow"`）与 `fu_dai`（`tex: "zombie"`）经 `slug.gd:136 _frames_for` 按 **tex** 取件 ⇒ 新条带自动生效；⛔ 为签名件另开贴图分支。

## §三・门控与两瞬复查（自报必须带实测数）

- 全套照在册口径：validate `problems=0`・每探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0・E1 指纹（`SMOKE_META_FINGERPRINT=1`）逐字不漂移・churn **钉 `SMOKE_SEED`** 只比断言行（`[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳不比）・`SMOKE_SAVE` 类长跑趟照旧 `--quit-after 3200`。
- 进仓前后各一趟 P2／P3／P4／P5：P2＝新增五 walk 行各须 `128x32=4格`；P3＝idle 张数由波一档增至 **12**（＋wolf／mush／flameskull／vampire／shadow_idle）且 `bad=(无)`；P4a＝`shadow_die`／`vampire_die` 等须「有同名基帧＋名在册」；🔴 P4b **必须仍＝`(无)`**——若 `ground_shadow.png` 触发 P4b＝§〇 步骤 3 被违反，停并报我。
- **D1 扩面**（沿用波一那套行格式・⛔ 新写探针语义）：波二五家各杀一只，基准＝die 源 `strip`・4 帧・末帧可见 Y（采样两拍 t≈0.10 与 t≈0.30）・`flameskull` 行必须 strip；🔴 **负例行**：`zombie` 行 die 源必须仍是 **idle**（本批未入 zombie 条带）・若变 `strip`＝说明有人塞了未裁文件。
- **D2**＝§〇 步骤 4 影件解耦自证行。
- 目视两瞬（图交我判）：进仓后任一怪脚下影子特写一趟（⛔ 菜单层，先 `menu.start_game()`）・shadow 怪本体 walk 四帧一趟。

## §四・交件面（回我什么）

1. 21 枚落仓后**盘上现读**逐枚 md5／字节（对照 §一表）＋14 枚 `.import` 清单；2. 改动文件清单与各自新 md5（预期仅 `assets.gd`／`slug.gd` 的 §〇 最小两处＋探针件）；3. 全门控汇总行＋`[SMOKE-DIE]`（波一 6 行仍在・波二 5 行新增・含 zombie 负例）＋`[SMOKE-GSHADOW]` 原文；4. 发现任何机检不适配 ⇒ **停下报我裁定**，⛔ 自改断言或改本票。

## §五・本票明确不含（挂账）

- **zombie 整体**（基帧＋条带）：其 M5 条带未交・由我另派；到件后发**波二补录票**（一张表＋D1 行升格）。⛔ 提前覆盖 `zombie.png`＝新脸配旧走带＝半张皮。
- 波三九家（knight／ogre／minotaur／beholder／slime／faerie／demon／dragon／skeleton_king）＋🔴 我裁新账：faerie／slime 开工时其定稿面与在架替换面须对 **fs `die_f1`／`die_f2` mask ＋波二六定稿**复测 M1・≥0.60 返工（§H281 新裁②）。
- 冻结表刷新＝收官由我手工刷・⛔ 你刷 `production/sprint-21/SPR21-FROZEN.md5`。

<!-- 票=主理人亲撰・源件指纹＝我窗 12-14 深夜逐枚现读（21 枚 IHDR＋md5）・双带独立复算与 R2 双跑见台账 §H281・影件耦合＝slug.gd:118 与 monsters/shadow.png 现读坐实 -->
