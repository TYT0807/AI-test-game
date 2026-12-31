# SPR102・简报・票1 场景融洽 round2 实施（Q1–Q4）・编程侧（重建）v1（12-31）

- 令源＝`SPR102_主理人令_票1_场景融洽round2实施_编程侧_v1.md`（四案同票落）＋依据＝`SPR102_票面_场景融洽度round2_美术窗_v1.md`（票面 §二 Q1–Q4 判据/风险条款・§三 区间）＋`SPR102_主理人核验_票面判收_场景融洽round2_v1.md`（四案全采）。
- 基＝起程 HEAD `1946de9`（工作区干净）。⚠ 中途外部窗口提交 `1946de9→6a2a982`（10:56:43・只新增 `production/sprint-52/SPR102_票面_怪物形象审查_美术窗_v1.md` 一枚 md・⛔ 非本窗所为・未碰本票任何文件）；本窗收口时 HEAD=`6a2a982`。同期 `production/sprint-52/` 另有外部窗口并行写件（`SPR102_票面_怪物形象审查_美术窗_v1.md` 工作区改、`SPR102_主理人令_票2_怪物高饱和调色Q3_编程侧_v1.md`／`SPR102_主理人核验_票面判收_怪物形象审查_v1.md` 新增）＝非本票产物、本窗未碰；本窗 tracked 射程账只算 `scripts/ resources/ scene/ project.godot`＝恰 **9 件**。
- **交件面（收口现读）**：

  | 件 | 改前（HEAD） | 改后 | 说明 |
  |---|---|---|---|
  | `scripts/game_main.gd` | `0c0382b2` | **`0f4596f2`** | Q3・`FLOOR_TINTS[3]` 1/1 行 |
  | `resources/texture/瓦片.png` | `fabc85c1` | **`037d8230`** | Q4 墙格 (3,2) 砖纹 v3；**Q1 已按票面风险条款回滚**（§四） |
  | `resources/texture/bg/floor_ice.png` | `9d721b4e` | `9d721b4e` | Q2 Δ0°＝bit 原样（未重写） |
  | `resources/texture/bg/floor_magma.png` | `a11e7055` | **`b2cfd062`** | Q2 −21.5°（表 −22±1 内） |
  | `resources/texture/bg/floor_pressure.png` | `d068e5d8` | **`6139b724`** | Q2 +14° |
  | `resources/texture/bg/floor_silent.png` | `9d7b9dad` | **`51ca510b`** | Q2 −10° |
  | `resources/texture/bg/floor_swamp.png` | `c0a5be79` | **`9826b32f`** | Q2 +4° |
  | `resources/texture/bg/floor_toxic.png` | `800767cf` | **`54c8032f`** | Q2 +11° |
  | `resources/texture/bg/floor_vein.png` | `bf678200` | **`87e07656`** | Q2 +12.6°（表 +12±1 内） |
  | `resources/texture/bg/floor_vines.png` | `841a1abd` | **`5f47da01`** | Q2 +1.6°（表 +2±1 内） |

  - 未动（现读）：`assets.gd c29b519c`／`game_state.gd 15020507`／`player.gd ea395f0a`／`boss.gd f885646b`／`slug.gd 82dca3fe`／`weapons.gd 9cefd69c`／`prop.gd 3d7852fe`／`project.godot eed0440a`／`scene/` 0 改动／**9 枚 `.import` 边车全==HEAD**（`git status --porcelain | grep -c '\.import$'`＝**0**）／`git status --porcelain -- scripts/ resources/ scene/ project.godot`＝**9 件**。
  - `.godot/imported` 缓存（未入 tracked）＝9 枚 `source_md5` 已随 `--import` 重导＝各 png 新全串 md5（瓦片 `037d8230…`・7 bg 新面・ice 原面）。
  - Q1-full 中间面（真窗实拍时渲染的那枚瓦片）＝`af05cf7e`，留档 `_tools/spr102/stage/resources/texture/瓦片.png`（⛔ 交件）。
- **额度⑲自报**：真窗 **1／上限 1 趟**（21s≤60s・10:54:08→10:54:29）；headless 起引擎共 **5 次**＝`--import`×2（13s＋7s）＋ENVBASE E1×3（10:50 28s 红：豁免证路径笔误／10:51 28s 绿／11:10 28s 回滚面复验绿）；另 E1 首跑 10:49 被层一源码闸拦下**未起引擎**。⚠ 以「首跑之外 headless 重跑」计＝3 次（修尺 1＋修尺 1＋回滚复验 1）＞返工额度 2 一枚——如实报，请主窗裁（回滚复验是票面风险条款触发的必要复验）。⛔ commit／push／刷冻（已守；HEAD 6a2a982 系外部提交）。

## §一 Q3 `FLOOR_TINTS[3]` 去绿→中性（常数・已落）

- 落点＝`scripts/game_main.gd:72`：`Color(0.85, 1.14, 0.88),` → **`Color(1.04, 1.04, 1.06),`**（`git diff` 恰 1 删 1 增；旧面全 scripts 残留 0；新面 1 枚）。
- 禁碰面逐条与 HEAD 逐字同源（S102E 层一 `same_as_head` 全 same）：其余 4 档 tint（`Color(1, 1, 1),`／`Color(0.82, 0.9, 1.14),`／`Color(1.16, 0.85, 0.82),`／`Color(1.12, 1.05, 0.8),`）・`_floor_layer.modulate = Color(tint.r, tint.g, tint.b, 0.55)`・`_wall_layer.modulate = tint.darkened(0.3)`・`const BG_STEADY_A := 0.78`・`_bg_layer.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS`・tint 取档行；`FLOOR_TINTS` 块条目 5・第 4 条＝新面。
- 照记：`FLOOR_TINTS[3]` 同被第 9 层（ice）吃（沿票面 §二 Q3 风险照记・盘上无第 9 层实拍・未做单层版）。

## §二 Q2 floor bg 8 枚色相轮转（已落・S/V 逐位不变）

- 改法：`_tools/spr102/_mk_s102_assets.py` 浮点 HSV 逐像素只改 H → 8-bit 量化。HSV→RGB 后每像素 **max/min 通道仍是原整值**（只有中位通道带小数尾数）⇒ max/min 按原整值落回＝**S=max/255、V 由 max/min 定＝逐位不变**（全 9 枚 `satΔmax=0.0000 valΔmax=0.0000`・`max/min 通道逐位相同=True`・灰像素改动 0）；中位通道用确定性均匀阈值抖动取整（`rng=default_rng(102+Σord(name))`・floor/ceil 局部比例＝小数尾数。naive 四舍五入实测会把 vein~vines 压到 11.1°<12、magma std −2.03%>2%＝量化偏差）。
- 应用角＝表值 ±1° 内（令面「（±1°）」与票面 ③「逐枚 Δhue 与上表 ±1°」）：**vein +12.6／vines +1.6／magma −21.5**（补 8-bit 量化 + 1/4 抽样噪声；使「两两 ≥12°」在 1/4 抽样与全图两口径同时有余量）。其余 5 枚应用角＝表值。
- 实测（`logs/s102e_static.txt 0c17372c`・美术窗口径＝1/4 抽样 satpx 圆均值 sat>0.02；并报全图）：

  | 枚 | 表值/应用 | hue 旧→新（1/4） | Δhue（偏差表） | luma%Δ | std%Δ | 全图 Δhue／luma%Δ／std%Δ |
  |---|---|---|---|---|---|---|
  | ice | 0／0 | 210.34→210.34 | +0.00（0） | 0.00% | 0.00% | +0.00／0.00%／0.00%（文件 bit 原样） |
  | magma | −22／−21.5 | 31.26→9.76 | −21.50（+0.50） | −2.67% | −1.89% | −21.50／−2.69%／−1.94% |
  | pressure | +14／+14 | 74.48→88.40 | +13.92（−0.08） | +0.64% | +1.78% | +13.91／+0.64%／+1.81% |
  | silent | −10／−10 | 33.13→23.13 | −9.99（+0.01） | −1.22% | −0.59% | −10.00／−1.23%／−0.61% |
  | swamp | +4／+4 | 58.50→62.46 | +3.97（−0.03） | +0.10% | +0.26% | +3.96／+0.11%／+0.27% |
  | toxic | +11／+11 | 64.51→75.46 | +10.94（−0.06） | +0.27% | +0.85% | +10.93／+0.28%／+0.86% |
  | vein | +12／+12.6 | 37.31→49.89 | +12.58（+0.58） | +0.71% | +0.50% | +12.59／+0.73%／+0.50% |
  | vines | +2／+1.6 | 35.12→36.70 | +1.59（−0.41） | +0.17% | +0.09% | +1.60／+0.18%／+0.09% |

  - 判据①两两色相：**1/4 抽样（票面同口径）28 对最小 12.57°（swamp~vein）**，<12° 枚 0（next pressure~toxic 12.95・swamp~toxic 12.99・vein~vines 13.19・magma~silent 13.37）；**全图 28 对最小 12.73°（swamp~vein 与 vein~vines）**，<12° 枚 0。现况改前最小 1.9°。
  - 判据②：每枚 luma 均 |Δ|≤3%（最大 2.67%/2.69%）・std |Δ|≤2%（最大 1.78%/1.81% pressure、1.89%/1.94% magma）✓。
  - 判据③：逐枚 Δhue 偏差 ≤0.58°（≤1°）✓；尺寸 1536×1024・RGB・文件名不变 ✓。
  - 判据④：实拍地 luma/std 见 §六／§七（平涂区地 luma 146.90–147.09 ✓；std 见 §四 Q1 回滚）。

## §三 Q4 墙格 (3,2) → 横砌错缝砖纹 v3（已落）

- 改法：只改 `瓦片.png` 子格 (3,2)（16×16）＝照 `_tools/spr102_scene/measure_out.txt` §8d「砖纹v3」网格：横缝 C 行 0/8、错缝竖缝 A（y1–7 x0；y9–15 x8/x15）、砖底 A 行 7 x1–7、砖底阴影 B 行 15 x9–15、砖面 D（其余）。**只用盘内 4 色 {C(131,119,99)／A(71,65,57)／B(103,97,94)／D(172,159,149)}・⛔ 新色**；alpha 全 255。
- 配色计数：C=32／A=27／B=7／D=190（Σ256）；格 luma 均 144.7 std 31.7 域 [65.9,161.7]（与票面 §8d 预测 144.7／31.7 逐位同）。
- 判据①：墙(3,2) 与 (0,1) **luma corr 0.065**／与 (0,2) **−0.044**（改前 0.582／0.471；须 ≤0.30）✓；逐像素同值 45.3%／35.5%（改前 75.8%／66.4%）。
- 判据②：最终瓦片相对 HEAD 仅 (3,2) 变（100 px）・其余 **14 格 bit diff 0** ✓（`S102ST|CELLDIFF changed_cells=[((3, 2), 100)]`）。
- 判据③：盘不透明色仍 **19**・集合与原件全等（`same_set=True`）✓。
- 判据④⑤实拍：墙 luma 105.29–105.82（∈[100,125]）・墙 std 23.23–23.46（∈[15,25]）・Δhue 两口径 ≥10°・ACF 见 §七 ✓（与票面模拟 105.6／23.1 贴合）。

## §四 Q1 素格三分化：先落 → 真窗触票面风险条款 → 半档不可行 → **回滚 Q1 并报**

- **先按票面落**（10:47 面・`out/s102_static.txt ed3ebf8b`・`out/s102_build.txt 4b5c83d6`）：(1,1) 底色 (105,100,89)×186px→(88,82,74)；(1,2) 底色 ×213px→(117,114,106)；素格三对 mean|ΔRGB|（§8c 口径）**14.21／11.63／25.84**（≥8 ✓，与票面预测 14.2／11.6／25.8 逐位同）；盘 19 色同集；仅 (1,1)/(1,2)/(3,2) 变。瓦片面 `af05cf7e`＝**真窗实拍时渲染的面**（§七读数即此面）。
- **真窗实拍触发条款**：真窗唯一趟（S102F）的 hurt 帧纸底平涂区（见 §七口径）地全族 std＝**12.05–12.99（中位 12.66）＞12**（tol=8 同美术窗口径）；美术窗自身模型 §8c 亦为「12.1 贴线」＝方向一致。→ 令面「若 Q1 致 >12 ⇒ 按票面风险收半档 (1,1)→(99,94,83) 或回滚 Q1 并报」成立。
- **归因（同帧同混合反事实・`logs/s102f_q1_attrib.txt 81b6c225`・零引擎 `attribute_s102_q1.py b09a8c5b`）**：

  | 方案 | 地全族 std（实拍同像素混合・hurt 9 帧 flat rows<384） | 素格三对 mean\|ΔRGB\|（§8c） | 判 |
  |---|---|---|---|
  | actual＝Q1 full（88／117） | 12.05–12.99・**中位 12.66** | 14.21／11.63／25.84 | std >12 ✗（触条款） |
  | half-step (1,1)→(99,94,83)（(1,2) 回原 105） | 11.40–12.39・**中位 12.02** | 6.46／0.30／6.16 | **破 Q1 判据①（<8）**・std 仍>12 |
  | half-step (1,1)→(99,94,83)（(1,2) 仍 117） | （同上半档口径） | 6.46／11.63／18.09 | **仍破判据①（6.46<8）** |
  | **rollback（(1,1)/(1,2) 回 (105,100,89)）** | 10.90–11.93・**中位 11.56**（全 9 帧 ≤12） | 2.10／0.30／1.80（原样・Q1 未落） | ✓（Q1 判据不再适用） |

  - 半档按字面 (1,1)→(99,94,83) 与同页 Q1 判据①「素格三对 ≥8」互斥（因 (99,94,83) 与 (0,0) 底色 (105,100,89) 仅差 ~6／通道，且与 (1,2) 原底色也只差 ~6），且实拍反事实中位 12.02 仍>12（5/9 帧>12）＝治不干净。
  - 盘内 19 色穷举（`(1,1),(1,2)` 各取盘色·筛「三对 ≥8」）：筛后 std 模型最低的几组（11.53–11.87）需用冷灰 (88,86,82) 或面板/危险色 (117,114,106)／(131,119,99) 当素格底色（改语义・非票面条文）；且 11.83 贴线；本窗 ⛔ 自作新方案。
  - ⇒ 取令面明文第二支：**回滚 Q1**（(1,1)/(1,2) 底色回 (105,100,89)，bit 同原件）并照记报主窗。回滚后交件瓦片 `037d8230`＝**只含 Q4**（§三）。
- 回滚后模型（Q3+Q2+Q4・Q1 原样）：`原样 [⑤(1.04,1.04,1.06)/vein+12]`＝地 luma **148.6**／std **11.1**／sat **0.085**（美术窗 §8c；我复算 X 用实测新纸底 (201.38,200.01,191.98) 得 luma 148.7／std 11.06）＝地 luma ∈[140,160]・std ≤12 均达（余 0.9–1.0）。
- 回滚后静态（`logs/s102e_static.txt 0c17372c`）：`Q1MODE rollback`・`changed_cells=[((3,2),100)]`・其余 14 格 bit diff 0・盘 19 色同集・Q1PAIR 留档原样 2.10／0.30／1.80。

## §五 headless 腿（全部起窗 0）

1. **import 腿 S102IM**（`_tools/spr102/run_s102_import.sh dff29ad7`・`logs/s102_import_driver.txt 6c9ec0c6`・`VERDICT 绿`）：`--headless --import` rc=0・7s・log `04bbd5a9`（ERROR 0／FAILED 0・reimport 8 枚＝7 bg＋瓦片，ice 源未变不重导）；9 枚 ctex `.md5` 的 `source_md5`==各 png 新面全串 md5（9/9）・`source_md5` 重导在 11:09:32 后。🔴 副作用如实报：本引擎版 `--import` 给重导素材的 `.import` 边车补 3 个新默认键（`compress/high_quality_mode=0`／`mipmaps/preserve_alpha_test_coverage=false`／`mipmaps/alpha_test_threshold=0.5`）＝改写边车 8 枚；腿内置收口＝留证 `out/sidecar_rewritten/` → `git checkout HEAD --` 还原 9 枚 → 边车==HEAD（diff 0）；`dest_files/uid/path` 未变⇒还原不影响 ctex 加载（后续 E1 与真窗均以此状态实跑）。首次 import（10:48:15・13s・原账 `logs/s102_import_driver.txt.prev-20261231-110930 83a97bda`）因边车改写判红 3 枚＝腿自身口径未纳还原步，已修；两趟均 rc=0·ERROR 0·重导 8/8。
2. **ENVBASE E1 腿 S102E**（`run_s102e.sh 3d6bff77`・`logs/s102e_driver.txt f5a82093`・`VERDICT 绿・硬红枚=0`・11:10 回滚面）：
   - 层一源码/范围闸：Q3 只此一档＋4 档/禁碰行同源＋tracked 9＋射程外 0＋边车 0＋always_on_top 0；起程/跑后面钉全 OK。
   - 层二静态判据：`check_s102_static.py 1a04dfa6` → `S102ST|VERDICT|green`；Q1 rollback 分支 3 闸 OK；Q4 两枚 corr≤0.30 OK；Q2 逐枚 8/8 OK・两两 <12° 两口径均 0 OK。
   - 层三 ENVBASE p1：`env SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=9000 SMOKE_TICK_BUDGET=1500 SMOKE_DUMP=1`・`--headless --quit-after 9000 -- --validate`；rc=0・**problems=0**・**^[ERR]=0／ok=false=0／^[WARNING]=0**（R7 未触发）・**E1 `a67ff557`**（`lg_fp9` 两路同值）・**done 段 11**・log 154002B（`ee6c2be3`）・引擎 ERROR 行 1（exit still-in-use 在册形）・跑后 godot 0。
   - 历史账照抄不抹：S102E 首跑 10:49 被层一源码闸拦（绝对路径面钉前缀笔误・未起引擎・`driver.prev-20261231-105002`）；10:50 跑引擎但 R7 豁免证路径写成 `spr102/logs/r7flake`（实盘在 `spr101/logs/r7flake`）判红 1 枚（`driver.prev-20261231-105049 3e7ab9c5`・p1 `d88bbea0`）；10:51 绿（归档 `driver.prev-20261231-111004 72f5f4fe`・p1 `9f7036d5`）；11:10 回滚面绿（现账）。

## §六 真窗唯一趟 S102F（起窗 1/1・21s≤60s）

- 件＝`run_s102f.sh a736752b`・账 `logs/s102f_driver.txt 7b055705`（**原账红 2 枚・保持不抹**）・日志 `logs/s102f_real.log 058ade03`（61,020B）。
- 跑面（全绿）：`env [ENVREAL SMOKE_SHOT_ON_ANIM=hurt,dash SMOKE_SHOT_ON_ANIM_MAX=3 SMOKE_SHOT_ON_ANIM_DIR=_tools/spr102/shots/s102]`＋`--fixed-fps 60 --delta-smoothing disable --quit-after 2600 scene/game.tscn`；rc=0・wall **21s**・跑后 godot 0・`topmost=True` 枚 **0**（样式行 2・rect=419,210,1287,727）・problems=0・**^[ERR]=0／ok=false=0／^[WARNING]=0**・`[SMOKE-CAM-LIMIT]` 1 枚・**saved 18 == 盘上 png 18**（hurt seq1–3×3＋dash seq4–6×3；逐张面见 `S102F|IMG|` 行）・跑后 tracked 仍 9 件。
- 🔴 原账两枚红＝**复测尺自身解包 bug**（`mask_acf` 早退 `return None,None,None` vs 正常 2 元；第 10 帧崩）＝跑面之后纯离线分析崩，⛔ 产品红。已修尺（`measure_s102_window.py 441a1284`）并另起**零引擎离线重判 S102FR**（下）。
- **离线重判 S102FR**（`run_s102f_rejudge.sh 782b790d`・`logs/s102f_rejudge.txt 8410cb6e`・`VERDICT 绿`・本件零引擎引用 0・起窗 0）：对同一批 18 张实拍（首/末面 `f1351778`／`d2bdeb29` 钉）重算三件：
  - **全帧口径**（`logs/s102f_measure_full.txt 5884c766`・rc=2 照实红）＋ Q1-full 掩膜版 `out/s102_measure_probe.txt 923a6cfc`（18 帧中 17 三族齐；dash_n3_off2 为暗帧 luma 均 47.3 无地板掩膜）。
  - **纸底平涂区口径**（`logs/s102f_measure_flat.txt b640f14e`・hurt 9 帧・rows<384・rc=2＝std>12 红）。
  - **Q1 归因**（`logs/s102f_q1_attrib.txt 81b6c225`）。
- **口径偏差如实报（构图落点与 s101f 不同）**：旧 s101f 18 帧镜头在房间上部（可见 floor 全压在 vein 平涂纸底上）；本趟真窗实拍由画面几何现读：hurt 帧左墙列 x≈0..63（世界 0..16）＋平涂纸底边界 screen y≈384↔vein 纹理第 512 行（world y=224）⇒ **camera=(160,218)**（与日志 `[SMOKE-CAM]` 行 233 的 y=218 一致）；dash 帧左墙列 x≈0..63＋下墙行 y≈656..719（世界 432..448）⇒ **camera=(160,358)**。⇒ 全帧地板下 40% 压在 vein 山水画（纹理行 512–1024・约 35% 面积）上，地全族被测色被山水画拉暗/拉散——**与 Q1/Q3 无关**（旧面放同样构图也会破）：全帧地全族 luma 133.31–143.20・std 13.95–14.97（中位 14.63）・mask-ACF lag64 19.16–61.28（中位 26.42，山水画的大尺度横结构）；dash 9 帧尤甚（相机 (160,358) 几乎全屏山水）。
- **可比口径＝纸底平涂区（hurt 9 帧 screen rows 0..383；vein 纹理行 0–511 实测 100% 平涂纸底・与 s101f 条件同）**：

  | 项 | 区间／判据 | 本趟实测（Q1-full 面・9 帧） | 判 |
  |---|---|---|---|
  | 墙(mask) luma | 100–125 | **105.29–105.82（中位 105.57）** | ✓（模型 105.6） |
  | 墙 std | 15–25 | **23.23–23.46（中位 23.29）** | ✓（模型 23.1） |
  | 地(全族) luma | 140–160 | **146.90–147.09（中位 147.01）**；地基色 147.04–147.05 | ✓ |
  | 墙−地 Δluma | ≥25 | 基 **41.23–41.76（41.48）**／全族 **41.20–41.80（41.37）** | ✓ |
  | Δhue 两口径 | ≥10° | med **20.11／20.11**；meanRGB 基 **17.37–17.74（17.67）**／全族 14.85–15.13 | ✓ |
  | 地 std（全族） | ≤12 | **12.05–12.99（中位 12.66）** | **✗＞12 ⇒ 触票面风险条款（§四 已回滚 Q1）** |
  | 地 sat | ≤0.10 | 基 **0.08**／全族 **0.08** | ✓（模型 0.085） |
  | 全地板族 mask-ACF lag64 | 中位 ≤14 | **0.92–4.18（中位 1.73）**；窗口峰 31.54–34.81@32（只报） | ✓（Q1/Q3 未致 ACF 反弹） |
  | floor bg 两两色相 | ≥12° | 静态 **12.57°（1/4）／12.73°（全图）** | ✓ |

  - 墙 hue：hue_med 21.43／hue_mr 25.17–25.49（模型 21.3／24.6）；地基 hue_med 41.54／hue_mr 42.27（Q1-full Q1 改色的地基三族版见 `out/s102_measure_probe.txt`：145.06–146.59／sat 0.08）。
  - 全帧口径数值（照实红・`out/s102_measure_probe.txt 923a6cfc`）：墙 luma 105.29–105.82（同）・地基色 luma 145.06–146.59・地全族 luma 133.31–143.20（中位 142.31）・std 13.95–14.97（14.63）・Δluma 基 39.35–41.30（40.63）／全族 27.59–37.91・Δhue med 20.11／基 mr 16.80–17.11・全族 med 18.57–20.11／mr 11.10–14.41・sat 基 0.08／全 0.09–0.10・mACF lag64 19.16–61.28（26.42）。
  - 尺面自证：同一 `measure_s102_window.py` 在旧 s101f 18 张＋旧瓦片×旧 tint 上复算（`out/s102_pre_selfcheck.txt cbbde984`）：墙 luma [99.29,101.83] 中位 100.05／std [22.23,24.22]／地基 145.63／地全族 146.17–146.56 中位 146.39・std 9.15–10.15 中位 9.32・ACF 中位 13.36／Δhue med 10.13／Δhue mr 7.55–8.49／Δluma 43.81–46.35＝与美术窗 §一 读数逐项贴合（差 ≤0.5 luma／≤0.3°）⇒ 尺可信；旧面在纸底区 3 项旧红（墙 luma 贴下沿・Δhue mr<10・地 sat 0.15）与本票改动方向一致。

## §七 纪律账

- ⛔ commit／push／刷冻：本窗零 git 写操作（仅 `git show/diff/status` 与 `git checkout HEAD -- <9 边车>` 还原边车）；`production/sprint-21/SPR21-FROZEN.md5` 未碰（归主窗）。
- ⛔ 置顶：工程侧 `always_on_top=true` 枚 0；真窗两采样 `topmost=True` 枚 0（样式行 2）。
- ⛔ 叠跑：`guard_instance.sh 51cb89e3` 逐趟 rc=0 PASS（import／E1／真窗），跑后 godot 0。
- 沙箱 APPDATA：import `appdata/s102import`／E1 `appdata/s102e`／真窗 `appdata/s102f`（`lg_sandbox` 只清 `_smoke_codex.cfg`）。
- 跑完即退：真窗 `timeout 90s` rc=0 自行退出・wall 21s・跑后进程 0。
- ⛔ 落仓库外：图门 `_tools/spr102/shots/s102`（_tools 有 `.gdignore`）；仓库外 `D:/Create/Game/_tools/dungeon_shot*.png` 0→0；工程根散图 0→0。
- ⛔ 改旧腿：`_tools/spr101/` 只读引用（r7flake 见证）；未改 `leg_common_v2.sh`／guard／`win_topmost.ps1`／`spr101/` 任何件。新腿/尺全在 `_tools/spr102/` 新政目录。
- 动面射程：tracked 仅 9 件（8 png＋game_main.gd）；`scene/`、`project.godot` 0；`.import` 0；`resources/` 其余 0。外部窗口在 `production/sprint-52/` 的并行票面/令 md 写入非本窗所为（§头注）。
- 越界自查：`git status --porcelain -- scripts/ resources/ scene/ project.godot`＝9 行；`git diff --numstat -- scripts/game_main.gd`＝`1 1`；`always_on_top=true`＝0。

## §八 交件与待主窗裁

1. **交件面**：`game_main.gd 0c0382b2→0f4596f2`（Q3）・`瓦片.png fabc85c1→037d8230`（Q4；Q1 回滚）・7 枚 bg 面（§头表；ice 未动）＋本简报。**Q2／Q3／Q4 已落并静态/实拍双证**；**Q1 未落（按令面风险条款回滚并报）**。
2. **Q1 回滚后无二次真窗**（额度 1/1 已用于 Q1-full 面的实拍）：回滚面地 std ≤12 的证据＝①同帧同混合反事实 10.90–11.93（中位 11.56，9/9 帧 ≤12）；②美术窗模型 11.1（我复算 11.06）；③旧 s101f 同尺基线 9.3（旧 tint）。回滚面静态＋ENVBASE E1 已复验绿（11:10 面）。请主窗裁：接受反事实为据，或另批一趟真窗复拍回滚面。
3. **返工计账**：headless 重跑 3 次＞返工额度 2（1 次修豁免证路径笔误、1 次修复测尺解包崩后离线重判属另件、1 次 Q1 回滚面必要复验）——如实报，请主窗裁。
4. 原账红照留：`logs/s102f_driver.txt 7b055705` 红 2 枚（复测尺崩溃）不抹；`logs/s102f_rejudge.txt 8410cb6e` 为同批实拍的零引擎重判；`out/s102_static.txt ed3ebf8b`（Q1-full 静态绿）留档对照回滚面 `0c17372c`。
5. 照记：Q3 影响第 9 层（ice）共用档；Q2 三枚应用角在 ±1° 内取补偿值（vein +12.6／vines +1.6／magma −21.5）；`--import` 改写边车已还原 HEAD（留证 `out/sidecar_rewritten/`）。
6. **⛔ 本窗自宣通过・判收权在主窗。**

## §九 证据台账（面・供复算）

- 产品件：`scripts/game_main.gd 0f4596f2`・`resources/texture/瓦片.png 037d8230`・`floor_ice 9d721b4e`／`magma b2cfd062`／`pressure 6139b724`／`silent 51ca510b`／`swamp 9826b32f`／`toxic 54c8032f`／`vein 87e07656`／`vines 5f47da01`；Q1-full 中间瓦片（实拍面）`af05cf7e`＝`_tools/spr102/stage/resources/texture/瓦片.png`。
- 腿/尺件（全在 `_tools/spr102/`）：`_mk_s102_assets.py e19018fe`・`check_s102_static.py 1a04dfa6`・`measure_s102_window.py 441a1284`・`attribute_s102_q1.py b09a8c5b`・`run_s102_import.sh dff29ad7`・`run_s102e.sh 3d6bff77`・`run_s102f.sh a736752b`・`run_s102f_rejudge.sh 782b790d`。
- 账/日志：`logs/s102_import_driver.txt 6c9ec0c6`（绿）・`logs/s102_import.log 04bbd5a9`・`logs/s102e_driver.txt f5a82093`（绿・回滚面）・`logs/s102e_p1.log ee6c2be3`・`logs/s102e_static.txt 0c17372c`・`logs/s102f_driver.txt 7b055705`（红原账）・`logs/s102f_real.log 058ade03`・`logs/s102f_rejudge.txt 8410cb6e`（绿）・`logs/s102f_measure_full.txt 5884c766`（全帧红）・`logs/s102f_measure_flat.txt b640f14e`（纸底区红：仅地 std）・`logs/s102f_q1_attrib.txt 81b6c225`。
- 归档/对照：`logs/s102_import_driver.txt.prev-20261231-110930 83a97bda`（首趟 import 红）・`logs/s102e_driver.txt.prev-20261231-105002`（源码闸拦）・`…prev-20261231-105049 3e7ab9c5`（豁免证路径红・p1 `d88bbea0`）・`…prev-20261231-111004 72f5f4fe`（10:51 绿・p1 `9f7036d5`）・`out/s102_static.txt ed3ebf8b`（Q1-full 静态绿）・`out/s102_measure_probe.txt 923a6cfc`（Q1-full 全帧 18 张）・`out/s102_pre_selfcheck.txt cbbde984`（旧 s101f 同尺自证）・`out/s102_build.txt 4b5c83d6`／`out/s102_build_rollback.txt 085d766f`・`out/sidecar_rewritten/`（引擎改写边车留证 8 枚）。
- 图：`_tools/spr102/shots/s102/`（18 张・1280×720 RGBA・逐张面见 `logs/s102f_driver.txt S102F|IMG|` 行）；旧对照 `_tools/spr101/shots/s101f.prev-20261230-202357/`（只读）。
