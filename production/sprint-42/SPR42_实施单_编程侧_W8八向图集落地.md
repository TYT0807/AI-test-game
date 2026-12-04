# SPR42 · 实施单（编程侧）· W8 八向图集落地

> ## 🔴🔴 2026-12-02 22:2x 状态变更：**主角造型被作者打回（完全重做）**
> 作者原话：「完全重做，直接打碎重做……我还以为是个机器人呢」。四条约束（作者多选全中）：
> **无脸（帽下空）／头大身方无腰／四肢存在感太弱／配色太冷、材质像金属**。
> ⇒ 本单 **T1 的像素与 T2 八向接线全部冻结**，⛔ 继续排产；`W8-B09/B10/B11` 反光件与
> 借命档位件（`W8M-*`）随造型一并挂起。**⛔ 现在动手删任何东西**——等我的重启稿裁定。
>
> 已核实事实（编程侧⛔ 重查）：
> - **T1 已入生产且已接线**：`assets.gd:16 T_W8 := preload(.../W8.png)`、`player.gd:230` 与 `:496` 调 `Assets.w8_frames()`
>   ⇒ 现在进游戏看到的主角就是被打回这张。**回滚＝这两行改回 `Assets.w_frames(...)`**（本单 §1.2b 早设的一键回滚）。
>   是否立刻回滚**等作者裁**（我已呈请），⛔ 你先自行动手。
> - 生产页字节：`resources/texture/W8.png` sha256 `32b7c7522017d3b7…` 4055 B（＝T1 件，反光候选 `ce12871b…` 未入）。
> - 渲染设置干净：`project.godot:51 default_texture_filter=0`(Nearest)、两页 `.import` 同 `compress/mode=0` 无 mipmap ⇒ 不是「糊」造成的观感差。
> - **缺口**：`_tools/shots_*` 最新只到 11-05，**T1 落地后无一张游戏内实拍**。
>   ⇒ 若作者裁「先实拍再判」，你的第一件事就是给我一张 **32 px 真实屏占比 ＋ ×4 两版** 的截图（含 `menu.start_game()` 前置）。

出具：主理人 · 2026-12-02
前置事实：W8 逐帧参数表 **20/20 已收**（`_tools/spr42_gemini_inbox/JOURNAL.md` 行269-332 与 `journal_jsonl/W8-B05-B08_cards.jsonl`），
本地拼装自检 `w8_assemble.py` 五项全过，产物 `_tools/spr42_gemini_inbox/OUT_W8_atlas.png`（128×640 RGBA，4055B）。
**本单只谈落地，⛔ 重开设计。**

---

## 0. 硬前置（🔴 不满足就别动手）

- 🔴 **⛔ 覆盖 `shardbearer.png` / `_middle` / `_old`**。三张是 G-OLD 基线，`s511_art_baseline.json` 的 `alpha_strict_exceptions` 里有它们的名字；一动就撞美术基线门。
- 🔴 **冻结表已过期，本单第 2 版改按「批初现算值」当基准**（编程侧 2026-12-02 实测，我独立复核接受）：
  `md5sum -c SPR21-FROZEN.md5` = **20 OK / 15 FAILED**，其中
  `assets.gd` 表值 `fd0d2f7b9900` → 现算 **`a47794b7a85f`**、`player.gd` 表值 `cf24c53f110a` → 现算 **`b23a177a9226`**，
  另 13 件同漂。⇒ 我原写「本单任何一条落地**都会**挪 md5」在这两件上**不成立——它们早就是挪过的值**，
  该句作废。新口径：**判漂移只比批初现算值**（上列两串即批初钉），⛔ 拿 sprint-21 表值当本批判据。
  刷表仍归我、仍在**收官时**一次做，⛔ 你中途自行刷。
  附带账更正（**编程侧报的数我复算了，三处对不上，以下以我现测为准**）：
  | 口径 | 编程侧报 | 主理人现测 |
  |---|---|---|
  | `git M(scripts/)` | 25 | **15**（把 10 个 `??` 并进了 M） |
  | `?? untracked` | 未单列 | **10** = 5 个 `.gd` + 5 个 `.uid` |
  | 集合关系 | `FAILED ⊂ M` | **⛔ 不成立**：`FAILED ∩ M = 14`，`FAILED ∖ M = {attack_tell.gd}`（表内件却是 untracked），`M ∖ FAILED = {bullet.gd}`（改动过但 md5 恰与表值同） |
  | 5 个新 `.gd` | answer_director / **bullet** / faceless / merchant_ledger / trace_rank | answer_director / **attack_tell** / faceless / merchant_ledger / trace_rank（bullet 在表内且 OK） |
  ⇒ 此后「改动面（git）」「冻结漂移面（表）」「未跟踪面（新件）」**三张脸分开报数**，⛔ 互推、⛔ 用一条推另一条。
- 🔴 新页文件名与几何**已钉死**：`resources/texture/W8.png`，**128×640 = 4 列 × 20 行 @32px**，RGBA8、逐行 filter=0、alpha 只允许 0/255。
  字节基准（sha256）：`OUT_W8_atlas.png` = `32b7c7522017d3b73c0fa66c172ff1a976550bd1e9004a62d8fa28c8c0dc6ffe`（4055B）。
  若你重跑生成件（`python _tools/spr42_gemini_inbox/w8_assemble.py`，纯标准库无随机），产物必须与该 sha256 **逐字节相同**；不同即停手报我。
  引件清单以 `w8_assemble.py` 的 `SRC` 为准（walk 五行引 **`GEN_W8-B01-R1_rowNN.json`** 补正件、row2 引 `GEN_W8-B04_row02_R1merged.json`；
  引原件会复跑出 REROLL —— 那是**假红**，2026-12-02 已踩过一次，实测补正件与原件 ops 逐字相同、图集字节不变）。
- ⚠ **`32b7c752…` 此后只作「T1 版」基准，⛔ 当终局**：作者同日裁「背面加弱反光」⇒ 反光已出候选件，
  实际改动面是 **八行 / 22 格**（`up`/`upright` 各 idle·walk·attack 全帧 ＋ **die 仅首帧**，`GEN_W8-B09/B10/B11_rowNN.json`；
  六行不够是因为 **A5 同体闸**逼 die f0 必须与 idle f0 逐格相同——详见 `SPR42_设计实稿_W8背视弱反光.md` §7.2）。
  新图集候选 `OUT_W8_atlas.png` 4075 B，sha256 `ce12871b7c2e3f5b0d10be739985cac694284defcedf081c2a939fb6eecafd23`，
  与现生产差 **66 px**（`GREY`→`RUST_DIM` 44 ／ `GREY`→`RUST` 22），`INK`/`BONE`/`CYAN` 一格未动；五项自检全过。
  **🔴 但先别换字节**：作者在 `W8_reflect_compare.png` 上点头之前，`resources/texture/W8.png` 保持 `32b7c752…` 不动；
  你只需知道它**不是终局**，据此安排门控复跑节奏。所以：**⛔ 现在刷冻结表、⛔ 现在收官、
  ⛔ 把 `resources/texture/W8.png` 写进任何「美术已定稿」的台账行**；
  T1 的门控与核验照做照报（⛔ 浪费——反光只改像素、⛔ 动接线、⛔ 动任何 `.gd` ⇒ **34 个冻结串一条都不变**），
  新图集到手后 **A1–A5 整套重跑**（A4 die 末帧、A5 同体闸重点看）。

---

## 1. T1 图集落地（必做，⛔ 改手感）

1. 把 `OUT_W8_atlas.png` 复制进 `resources/texture/W8.png`，跑一次 `--headless --path . --import` 生成 `.import`。
2. `assets.gd` **只增不改**（🔴 编程侧实测 `assets.gd:221 w_rect(col,row)` 已存在且**函数体与本单所需逐字同构**——cell 同为 32，
   两页只差外框尺寸：`shardbearer.png` 160×288、W8 128×640。主理人裁定如下）：
   - ✅ **复用 `w_rect`**，⛔ 新增 `w8_rect`（新增＝同一算法两份实现，日后必有一处先腐烂）；
     ⛔ 为了加「页边界检查」去改 `w_rect` 本体——它服务现网 160×288 页，动它就是把 G-OLD 拖进本批。
   - 边界改在**新函数内**兜：`w8_frames()` 里对每个取格断言 `col < 4 && row < 20`，越界即 `push_error` 并返回空数组。
   - 增 `const T_W8 := preload("res://resources/texture/W8.png")`；
   - 增 `w8_frames(stage := "youth") -> SpriteFrames`，**动画名沿用现网 6 个**（见下条裁定），取格走 `w_rect(col, W8_ROW_xxx)`；
   - 🔴 **但 `stage != "youth"` 时必须 `return w_frames(stage)` 回落旧页**——本批只做了 youth 一页 W8，
     `assets.gd:230-239` 的借命三阶段是**换贴图**（`T_SHARDBEARER` / `_MIDDLE` / `_OLD`），照我原字面实现会让
     `player.gd:493 _sync_life_borrow_sprite()` 三档取到同一页 ⇒ **「越借越苍老」的外观信号静默消失**。
     这条是我上一版漏的（⚠ 我实测三页：youth↔middle 差 2984 px、youth↔old 差 4668 px、不透明像素 6529/6173/6502 各不同
     ⇒ 三阶段⛔ 同剪影，⛔ 用「同页 + 调色」等价替代；主色确有老化趋势 `C6C5BC→D2D2C8→EBEBE1`，但**不足以**当全部判据）。
     因为 T1 两套页的名集**相同**（都是那 6 个名），`player.gd:503 has_animation(keep_animation)` 恒成立 ⇒ 回落是安全的；
     T2 接八向名后这件事不再成立，另见 `SPR42_实施单_编程侧_T2八向接线.md` §0。
   - 增行常量 `W8_ROW_*`（或一张 `const W8_ROWS := {}` 表），⛔ 复用 `SHARDBEARER_ROW_*` 的数值（两套页行号语义不同，混用必错）；
   - ⛔ 触碰 `w_frames()`、`SHARDBEARER_ROW_*`、`_row_rects()`、`w_rect()` 本体。

2b. **动画名形状（此处主理人改自己的原表）**：⛔ 新造 `idle_down…die_up` 20 个名。
   理由：T2 未接前新名**无调用方＝死代码**，且会让「图集已落地」与「玩家看到新页」两件事混在一起不可验。
   T1 一律**沿用现网名**，只把取格换到 W8 页：

   | 动画名（现网既有） | T1 取格（W8 页） | 帧 | fps | loop |
   |---|---|---|---|---|
   | `idle` | row0 col0-1 | 2 | 3.0 | true |
   | `walk_down` | row1 col0-3 | 4 | 12.0 | true |
   | `walk_up` | row17 col0-3 | 4 | 12.0 | true |
   | `walk_side` | row9 col0-3（配 `flip_h`） | 4 | 12.0 | true |
   | `attack` | row2 col0-3 | 4 | 12.0 | false |
   | `die` | row3 col0-3 | 4 | 6.0 | false |

   fps/loop 照 `assets.gd:244-249` 现值（编程侧已逐字坐实：idle 3.0/true、walk_* 12.0/true、attack 12.0/**false**、die 6.0/**false**）。
   调用点切换**只两处、各一行**：`player.gd:230` 与 `player.gd:496` 的 `Assets.w_frames(...)` → `Assets.w8_frames(...)`；
   留一键回滚＝改回 `w_frames` 即回 G-OLD。⛔ 删或改 `w_frames()` 本体。
   ⇒ T1 完成后**未接线的斜向页 = row4-7 与 row12-15，共 8 行 / 28 格**（⚠ 我此前两处写「10 行」是错的，已按现物重算更正）。
   T2 落地时才新增 8 向名（`idle_downright` 等），届时是**加名**⛔ 换名。
   ⇒ 补注（甲案已裁）：T2 单里那 20 名**同批就会接线**，不再是死代码；但**T1 步骤仍按这 6 名验收**，
   中间态必须独立可验——先证明「页换对了」，再证明「向数扩开了」，⛔ 两件事一次做完让红绿说不清是谁的错。

3. 行映射（`row_id = facing_base + pose_offset`，`base` down0 / downright4 / right8 / upright12 / up16；`offset` idle0 / walk1 / attack2 / die3）：
   ⛔ 这张表是 **T2 的完整形状**，T1 ⛔ 照它建名（见 2b）。

   | 动画名 | 取格 | 帧数 | fps | loop |
   |---|---|---|---|---|
   | `idle_down` | row0 col0-1 | 2 | 3.0 | true |
   | `idle_downright` | row4 col0-1 | 2 | 3.0 | true |
   | `idle_right` | row8 col0-1 | 2 | 3.0 | true |
   | `idle_upright` | row12 col0-1 | 2 | 3.0 | true |
   | `idle_up` | row16 col0-1 | 2 | 3.0 | true |
   | `walk_down` / `walk_downright` / `walk_right` / `walk_upright` / `walk_up` | row1/5/9/13/17 col0-3 | 4 | 12.0 | true |
   | `attack_down` … `attack_up` | row2/6/10/14/18 col0-3 | 4 | 12.0 | **false** |
   | `die_down` … `die_up` | row3/7/11/15/19 col0-3 | 4 | 6.0 | **false** |

   fps 与 loop 照 `assets.gd:244-249` 现值抄（idle 3.0 / walk 12.0 / attack 12.0 / die 6.0），⛔ 自新。
4. **镜像口径**（写进注释，别让人以后靠猜）：`left = right⊕flip_h`、`downleft = downright⊕flip_h`、`upleft = upright⊕flip_h`；
   `down`/`up` ⛔ 参与镜像。铜牌无数字无字母、侧视单眼，是镜像合法的前提。

**T1 验收（可观测判据）**
- A1 `W8.png` IHDR 逐字 = `128 x 640, bitdepth 8, colortype 6, interlace 0`；回读像素与 `OUT_W8_atlas.png` 全等。
- A2 全图出现的 RGBA 组合 ≤10 且 alpha ⊆ {0,255}。
- A3 idle 五行第 2、3 列**全透明**（非零格数 = 0）。
- A4 五个 `die_*` 的 col3 逐格相同（24 不透明像素 / 3 色 / bbox x10-20 y26-29）。
- A5 每个 `attack_*` 与 `idle_*` 的 col0 逐格相同（同体闸）。

---

## 2. T2 朝向接线 —— ✅ **作者已裁甲案（接满 8 向）**，本节作废

2026-12-02 作者裁定：**甲案 · 接满 8 向**。下面这段甲/乙并列的旧文字**只作史料保留，⛔ 照它施工**。
正解见同目录 **`SPR42_实施单_编程侧_T2八向接线.md`**，且顺序钉死：**T1 先落地并全门控绿 → 才准开 T2**。

（史料）今天 `player.gd:610 _dir_to_facing()` 只回三值 `"down"/"up"/"side"`，`:648-652` 据此选动画、`flip_h` 兜左
⇒ 裁定前游戏实际只有 4 向朝向；不接 T2，W8 的斜向 **8 行（row4-7、row12-15，共 28 格）**就是入库不被引用的死页。
甲案接满后这 28 格全部上屏。

- **甲案（接满 8 向）**：`_dir_to_facing` 扩为 8 值（按 `|x|`/`|y|` 双阈值 + 对角带），`_update_anim` 选 `walk_<dir>`，
  镜像三个方向在 `flip_h` 上落实。代价：改 `player.gd`（冻结件）＋ **停步朝准星的语义跟着变**（`:624` 停步时用 `_aim`），
  属手感变更，会牵动 R106 输入缓冲与 swing 窗口的既有断言。
- **乙案（＝本单 T1 的形状）**：`_dir_to_facing` 三值⛔ 不动，用现网 6 个动画名换页读取 W8 的 **down/right(+flip_h)/up 三套 = 12 行 / 42 格**，
  斜向 8 行留白不接；八向作为独立议题另批裁。
- **主理人倾向乙案**（先把页落地、把手感议题隔离），但这是方向级，**交作者裁**，⛔ 编程侧自决。
  ⚠ 措辞更正：我此前在台账与聊天里把乙案写成「先接 5 向正交」不准确——三值 facing 实际只用到 **3 个 facing 的 12 行**，
  第 4、5 个 facing（downright/upright）正是留给 T2 的那 8 行。

---

## 3. 门控（照旧全套，⛔ 挑一条跑）

```
SMOKE=1 SMOKE_SEED=12345 <godot> --headless --path . res://scene/game.tscn --quit-after 3200
```
- validate `problems=0`；每个探针 `done checked=N declared=N`；`[ERR]`=0；`ok=false`=0。
- **E1 指纹：结构性不挪——我把这条从「可能漂移」升级为「不该漂移」**。
  `game_main.gd:1583-1598 _smoke_fingerprint()` 的指纹面只读 `dungeon.rooms` 的**坐标键**与 `kind`，
  输出形如 `[SMOKE-META] fingerprint floor=%d rooms=… kinds=…` ⇒ **零美术依赖**，换图集不可能挪它。
  另一条会读贴图的 `[SMOKE-V12]`（`:1272-1274` 调 `_v12_pose`）其靶是 `_ml_place("boss")` 的**首领 sprite**，⛔ 玩家页 ⇒ 同样不受本单影响。
  所以：T1 落地后仍跑一次指纹对照，但**若 E1 真漂移，那是别处出了 bug ⇒ 立刻停手报我**，⛔ 当新基线接受。
- churn 只比断言行，且 **`SMOKE_SEED` 必钉**（不钉会出上百行假差异）；
  `[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳行**不比对**。
- 截图/交互验收前先 `menu.start_game()`（菜单是 `CanvasLayer layer=200`，盖在圣所面板上）。
- 汇总计数⛔ 用 `awk -F:` 配绝对路径（盘符冒号切错字段恒得 0）。

## 4. 禁止事项

- ⛔ 改 `scripts/*.gd` 里与本单无关的任何行；⛔ 改断言口径（发现问题如实报我，由我裁改口径/改断言/改实现）。
- ⛔ 动 `D:\大纲` 任何文件；⛔ 把小说具体情节/台词/章名写进游戏（人物与世界设定可取，须再设计，且引用要给路径）。
- ⛔ `git commit` / `git push` / 刷 `SPR21-FROZEN.md5`（收官由我刷）。
- ⛔ 用扩散模型出这批精灵（过程帧与图集只走参数表＋程序化渲染，帧间抖动进不了 32px 网格）。
- ⛔ 把 `make_honest_selfcheck.py` 或任何「替模型补 `_selfcheck`」的路径接进收表流程（禁令延续）。

## 5. 交付回报格式

实测数，⛔ 计划数：A1-A5 每条给「判据 / 实跑得数 / 结论」；E1 指纹给逐字前后串；
validate 与探针给原始行；改动文件列表 + 每个文件的 `git diff --stat`；一句话写明「T2 未动，等裁」。

---

## 6. 接单前已销账的前置（编程侧 2026-12-02 交来，主理人逐条处置）

| # | 交来的事实 | 主理人处置 |
|---|---|---|
| ① | `md5sum -c` = 20 OK / 15 FAILED，`assets.gd`/`player.gd` 早已漂 | ✅ **接受并据此改 §0**；我原句「落地**都会**挪 md5」在这两件上作废。刷表仍等收官，⛔ 现在刷。 |
| ② | `w_rect` 已存在且与所需同构 | ✅ **裁「复用」**，⛔ 新增 `w8_rect`；页边界改在 `w8_frames()` 内部断言兜（`col<4 && row<20`），⛔ 为加界检去动 `w_rect` 本体。详见 §1.2。 |
| ②b | 同一份报数里的 git 口径 | 🔴 **三处算术错，已按我现测覆写**（M=15⊄FAILED、新件含 attack_tell 而⛔ bullet）。见 §0 表。 |
| ③ | 盘外 scratch 重跑装配：`rc=0`、五项全绿、产物 sha256 与基准 **BYTE-EQUAL=True**，且未触碰我的原件 | ✅ **销账**：§0 第 3 条「重跑须逐字节相同」由你替我验过了。 |
| ③b | 你自写的纯标准库解码器独立复算 14 项全绿（A1 IHDR / filter 分布 `{0:640}` / A2 色 10 / A3 idle col2-3 非零=0 / A4 die 24 像素 3 色 bbox(10-20,26-29) / A5 attack vs idle 差 0 / 非空格 70/80） | ✅ **接受为交叉验证**；注意这是**第二条实现路径**，与我的 `w8_assemble.py` 互不共享代码 ⇒ 结论可信度高。⚠ 你未跑我的 `verify()`，两项都过才算 A 级。 |
| ③c | A1 后半「回读像素 == `OUT_W8_atlas.png`」标 **UNEXECUTED**（`resources/texture/W8.png` 尚不存在） | ✅ **如实挂账**，⛔ 不许写成已过。落地后必跑。 |
| ④ | 内容锚逐条坐实（fps/loop 现值、禁触三符号行号、调用点行号、`assets.gd` 528 行 / 19914B） | ✅ 全中，无需改单。 |
| ⑤ | 现网动画名只有 6 个且 side 合并左右、attack/die 不分成 | ✅ **据此改 §1.2b**：T1 沿用 6 名换页，⛔ 新造 20 个死名；并把我「斜向 10 行」的错数更正为 **8 行 / 28 格**。 |

**开工裁定（明确到不需要再问）**
- ✅ **T1 即刻可开工**：甲案乙案**都包含 T1**（它只是把取格换页），⛔ 被「T2 待裁」阻塞。我此前那句「T1 是否开工只受作者裁 T2 约束」作废。
- ⛔ **T2 一行都不许动**：`_dir_to_facing` / `_update_anim` / 停步朝准星语义，等作者裁甲/乙后另出单。
- ⛔ **不要碰收官动作**：刷冻结表、更新 `README.md` 由我在收官时做，你只交实测数。
- 你侧 s514 T7d 停手令（D-8/D-7/D-9 落完、呈请 P-1…P-4 等裁）与本单**互不解锁**：⛔ 拿 s514 的等待状态当 T1 不开工的理由，也⛔ 反过来替它解裁。
