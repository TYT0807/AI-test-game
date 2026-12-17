# SPR48・进仓票（编程侧）・波二**补录**＝zombie 四件＋D1 负例行升格（12-14 深夜・⛔ 在波二齐套门控交件并核之前不生效）

- 性质：波二齐套票（面 `e7fb25b7`）§五 挂账的**唯一一项**落地票。zombie M5 条带我已独立复算收讫＝**通过**（我窗刀 `_tools/spr48_scene/s48_zomb5_recount.py`／`.json`・10/10 件簿指纹全中・R2 隔离重跑我自做 3/3 逐字节全等・板目视通过）。本票＝四件落仓＋那一行探针期望升格・**零新美术・零新代码语义**。
- 🔴 硬前置（逐条现读，不符即停报我）：
  1. 波二齐套门控自报已交・且我独立核验通过（`SPR48_主理人核验_波二进仓.md`＝面 **b386ae76**・8 606 B・LF 56）・⛔ 与本票合并跑同一趟门控。
  1b. 🔴 **核验 §四 两条改完并复跑腿 D 全绿**（`_DIE_IDS` 内 `"shadow"`→`"echo"`・D2 的 `fam` 改按 tex 解析）・即名单现为 `[…, "vampire", "echo", "zombie"]`。**状态＝我 21:0x 已在你的面 `6241dcac`／96 338 B 上自跑独立腿 D 坐实全绿**（`[ERR]=0`・`[SMOKE-DIE] done checked=13 declared=13 failed=0`・`echo` 行 `strip／4／fps12／循环false／采到帧序[0,1,2,3]`・`[SMOKE-GSHADOW] done checked=13 declared=13 failed=0`・13 行全 `家族基帧=32x32` 无 null・E1 九行聚合恒 `f07c738e`＠无尾尺・我票原记 `f9934a28`＝错读数・见 §三 E1 行更正）・⇒ 本条**已闭**・你只需交你自己那一趟的原文（⛔ 拿我这趟当你的自报）。⛔ 在本票生效前把 `["shadow"]` 态再落任何盘（那条红会连坐 D1／D2 两腿）。
  2. 源件 md5＝下表四枚（现读于 `_tools/spr48_art/s48_r5_wave2/`）：`out_w2zomb/zombie_prop_b.png` **75e08ab5／191**・`out_w2zomb5/zombie_walk.png` **5d00b497／322**・`out_w2zomb5/zombie_idle.png` **5dc4b3cd／195**・`out_w2zomb5/zombie_die.png` **b5f49bad／246**。
  3. 盘上现读在册三件仍是旧代：`monsters/zombie.png` **6f23bdf6／275**（mtime 12-13 16:40）・`monsters/zombie_walk.png` **fa2bb08a／678**・`monsters/zombie_idle.png` **ac2dfd60／405**（此两件 mtime 12-14 00:28）・`monsters/zombie_die.png` **不存在**。三枚皆**前波资产**（非本批产物）・此三条＝本票前提，不符＝有人已动过，停。
  4. `scripts/validate.gd` 现读仍是 **13 id／`_DIE_FALLBACK_IDS := ["zombie"]`／`_DIE_DECLARED := 13`／`_GS_DECLARED := 13`**。⚠ 时刻更正：本条已在**裁定①②落地后的新面 `6241dcac`／96 338 B**（21:04）上重新现读坐实（前读面是 20:49 的旧面）・`_DIE_IDS` 现文＝`[…, "vampire", "echo", "zombie"]`・行号 1752–1758 附近・⛔ 拿行号当锚，以句子为准。
- ⛔ 本票范围外：波三九家任何件・`slug.gd`／`assets.gd` 任何改动・`data.gd` 数值与贴图分支・git 写・冻结表刷新（收官由我刷）・任何断言语义自改。

## §一・文件落仓（4 枚→`resources/texture/monsters/`・原位原名）

| 目标名 | 源（md5-8／字节・IHDR） | 动作 |
|---|---|---|
| zombie.png | `out_w2zomb/zombie_prop_b.png` `75e08ab5`／191・32×32 bd8 ct6 | 覆盖 `6f23bdf6`／275 |
| zombie_walk.png | `out_w2zomb5/zombie_walk.png` `5d00b497`／322・128×32（4 格） | 覆盖旧代 `fa2bb08a`／678 |
| zombie_idle.png | `out_w2zomb5/zombie_idle.png` `5dc4b3cd`／195・32×32 | 覆盖旧代 `ac2dfd60`／405 |
| zombie_die.png | `out_w2zomb5/zombie_die.png` `b5f49bad`／246・128×32（4 格） | **新增** |

- 🔴 **四件必须同批**：只换基帧不换条带＝新脸配旧走带＝半张皮（这正是齐套票 §五 把 zombie 整体挂账的原因）・⛔ 分两趟落。
- 新 `.import` **1 枚**（`zombie_die.png.import`・Godot 自产・⛔ 手写）・其余三枚是覆盖后重导（内容变・`.import` 变）。落仓后照旧跑 `--headless --path . --import`。
- 格式腿（我窗 IHDR 逐枚现读）：四枚一律 **bd8 ct6 RGBA・comp0 filt0 inter0**；基帧与 idle＝32×32・walk 与 die＝128×32 ✓。

## §二・唯一一处代码改动＝D1 负例行升格（`scripts/validate.gd`）

1. `_DIE_FALLBACK_IDS` 由 `["zombie"]` 改为 **`[]`**（空表）・`_DIE_IDS` **不动**（仍 13 id）・`_DIE_DECLARED`／`_GS_DECLARED` **不动**（仍 13／13）。
2. 🔴 上面那两行负例注释（「波二 §三・负例：zombie 本批无 die 条带…」）必须**一并改写**为升格后的事实句，例：「zombie 条带已随波二补录票入架・本行走正例面・⛔ 再留负例语义」・⛔ 留旧注释误导后人。
3. 升格后 zombie 行落到 `return src == "strip" and n == 4 and vis and is_equal_approx(fps, 12.0) and not lp` 这条既有正例判定上・⛔ 为它新开判定分支・⛔ 加新断言行・⛔ 改 `_DIE_BEAT1/2` 与 `_DIE_DEADLINE`。
4. ⛔ 把任何资源路径字面量写进判定式（在册教训）・⛔ 动 D2 那套（`_GS_*` 与 `[SMOKE-GSHADOW]` 本票零改动）。
5. 若你判断「空表会让负例腿整条不跑」⇒ **停下报我**，⛔ 自行改判定结构。我的口径：`_DIE_FALLBACK_IDS.has(mid)` 恒假即是期望态・负例面随波三另议（knight／ogre 等未入架家仍在 `_DIE_IDS` 之外，本票不扩名单）。

## §三・门控与预期（自报必须带实测数）

- 全套照在册口径：validate `problems=0`・每探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0・E1 指纹（`SMOKE_META_FINGERPRINT=1`）逐字不漂移・churn **钉 `SMOKE_SEED`** 只比断言行（`[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳不比）・`SMOKE_SAVE` 类长跑趟照旧 `--quit-after 3200`。
- 🔴 **基线＝波二齐套落仓后的盘**，⛔ 拿本批开工前的旧日志当对照・churn 前后两趟都要在 zombie 落仓的同一侧或同一批两侧对齐。
- 逐腿预期（**本段全部基准＝我 21:0x 在裁定①②落地面 `6241dcac` 上自跑腿 D 的原文**，日志 `_tools/spr48_scene/w2_verify/logs/verify_D2rerun.log`・与齐套票 §三 有两处**我自己的预测错**已在下方更正）：
  - **落仓前基线（我实测原文・照此对齐"前"那一趟）**：`P1 names=21 loaded=21 miss=(无)`・`P2 strips=13 … zombie:128x32=4格 cell=32 fps=8.0`・`P3 idles=13 base_ok=13 bad=(无)`・`P4 png=58 base=21 walk=13 idle=13 die=11 orphans=0 不在名单的基帧=(无)`・`P5|id=zombie|tex=zombie|walk=4|idle=true|die_is_idle=true`・`P5|id=fu_dai|tex=zombie|…die_is_idle=true`・`P5 ids=37 多帧=29`・`P6 white_fallback_hits=0`。
  - **P2**：**恒＝13 行・不新增行**。🔴 更正（我票错・第二处）：我原写「`zombie_die` 新增一行 `128x32=4格`」＝**错**——`validate.gd` 的 P2 腿只枚举 `*_walk.png`（`for s in walk_pngs`・后缀裁切三分类在 `:1544`–`1552`），die 条带**不进 P2**。本票落仓后 P2 唯一可见变化＝`zombie:` 那行的**字节换了但形制仍 `128x32=4格`**・⛔ 据此报红・⛔ 为 die 去改 P2。
  - **P3**：`idles` **仍＝13**（`zombie_idle` 本就在册，本票只换字节）・`bad=(无)`。⚠ 更正（我票错・第一处）：齐套票 §三 我写「idle 张数由波一档增至 **12**」＝**我漏算了盘上早已存在的 `knight_idle`／`zombie_idle` 两件前波资产**；实测面是 **13**。P3 只打印张数不硬断言张数，所以那处不会造成假红・本票按 **13** 记。
  - 🔴 **P4**（die 条带的真正落点）：`png` **58→59**（只有 `zombie_die.png` 是新增・另三枚是覆盖不改张数）・`die` **11→12**・`base` 恒 21・`walk` 恒 13・`idle` 恒 13・`orphans` 恒 **0**・`不在名单的基帧` 恒 `(无)`。
  - 🔴 **P5**（自动继承的机器证据・我票新增）：`id=zombie` 与 `id=fu_dai` 两行的 `die_is_idle` 须由 **true→false**・两行 `walk=4`／`idle=true` 恒・`ids=37`／`多帧=29` 恒。这两行翻转＝「新 die 条带经 `tex` 到达两个消费者」的唯一机器证据・⛔ 只落一枚（那＝半张皮的可观测形态）。
  - **E1**：本票 ⛔ 改任何逻辑・🔴 **12-14 深夜更正（我票此处原写 `f9934a28`＝错读数・作废）**：腿 B 九行档真值＝**`f07c738e`＠无尾尺／`81dd50bb`＠尾换行尺**・腿 A／N 一行档＝**`c2969180`＠无尾尺／`0fc7391c`＠尾换行尺**。我刀 `_tools/spr48_scene/s48_e1_myknives.py` 在三份 log（裁定前 `post__B_w2rule`・落仓后 `post2__B_wzomb2`・我自己那趟 `verify_D2rerun`）上算得**同值**⇒ 「零漂移」结论不变、只是字面数错。⛔ 再引 `f9934a28` 当判据・凡引 E1 值必带尺。
  - **P4a**：`zombie_die` 须「有同名基帧＋名在册」（zombie 本在 `MONSTER_NAMES`）・⛔ 为它加名。
  - **P4b**：**必须仍＝`(无)`**・`ground_shadow.png` 仍不在 `monsters/` 内。
  - **D1**：**13 行全 `die源=strip`**・zombie 行升格后基准＝`strip／帧数4／末帧可见Y／fps12／循环false`・采样两拍 t≈0.10 与 t≈0.30 都要采到帧・`[SMOKE-DIE] done checked=13 declared=13 failed=0`・🔴 `echo` 行（替 shadow）必须＝`strip`（它经 `tex:"shadow"` 吃波二影件条带）・`[SMOKE-GSHADOW] done checked=13 declared=13 failed=0` 且 `echo` 行 `家族基帧` 列须现 **32x32**（＝按 tex 解析后的新 shadow.png・⛔ 再出现 `null`）。
  - **D2**：`[SMOKE-GSHADOW] done checked=13 declared=13 failed=0`・逐行仍 `影子件==家族基帧=false／影件=20x8／独色=1／α众数=90`（本票不改 D2・但 §一前置 1b 那条「fam 按 tex 解析」会让 `echo` 行的 `家族基帧` 列从 `null` 变 `32x32`＝预期内・⛔ 拿它当回归）。
  - 自动继承（⛔ 加映射）：`fu_dai`（`tex: "zombie"`）经 `slug.gd:136 _frames_for` 按 tex 取件 ⇒ 新基帧＋新三条带自动生效・⛔ 为签名件另开贴图分支。
- 目视两瞬（图交我判）：①zombie 本体 walk 四帧一趟・②**符袋 `fu_dai` 在局内**一趟（它是 zombie 贴图的第二个消费者，换脸后必须确认没串形）・⛔ 菜单层，先 `menu.start_game()`。

## §四・交件面（回我什么）

1. 四枚落仓后**盘上现读**逐枚 md5／字节＋IHDR（对照 §一）・`zombie_die.png.import` 清单・旧三件的 `.import` 是否随之更新；
2. 改动文件清单与新 md5（预期**仅** `scripts/validate.gd` 一枚）・`_DIE_FALLBACK_IDS` 改前／改后逐字行＋那两行注释改后原文；
3. 全门控汇总行＋`[SMOKE-DIE]` 13 行原文＋`[SMOKE-GSHADOW]` done 行＋P2／P3／P4a／P4b 四行原文；
4. 发现任何机检不适配 ⇒ **停下报我裁定**，⛔ 自改断言或改本票。

## §五・本票明确不含（挂账）

- **波三九家**（knight／ogre／minotaur／beholder／slime／faerie／demon／dragon／skeleton_king）：门票我拆成 knight 单张（作者裁批丙・**残尸型试点**・die 末帧／首框面积目标 ≥0.40）＋其余八家一批（含 beholder 延长锁、faerie／slime 对 fs `die_f1`／`die_f2` mask ＋波二六定稿的 M1 复测锁）。
- **波二残尸化补录**（若 knight 试点成功才成立）・⛔ 本票内预支。
- 冻结表刷新＝收官由我手工刷・⛔ 你刷 `production/sprint-21/SPR21-FROZEN.md5`。

<!-- 票=主理人亲撰・四枚源件指纹＝我窗 12-14 深夜逐枚现读（IHDR＋md5＋字节）・在架旧三件＝同趟现读（12-14 00:28 前波资产）・D1 名单与负例表＝validate.gd 现读句子坐实・P3 张数预测错已在本票 §三 自行更正 -->
