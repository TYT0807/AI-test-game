# SPR54・简报・T035・碰撞框与世界尺度对齐（Z1 甲）・编程侧 v1（12-20）

- 票＝`SPR54_票面_碰撞框与世界尺度对齐_v1.md`（`64105d66`）＋实施单 `SPR54_实施单_碰撞框与世界尺度对齐_编程侧_v1.md`（`75a798d2`・含 §四 补条）・现读件 `SPR54_现读_碰撞体与受击面_编程侧_v1.md`。
- 电令已直达（六裁 Z1＝甲／Z2 维持 0.5625・玩家 r7 不动／Z3 门改半径和・boss 22.0 不动／Z4 不分段／Z5 新臂归编程侧／Z6 裁-226 作废）⇒ 生效条件满足・已动工。
- 额度⑲＝起窗 **1 趟已用**（`leg_hitcircle.sh`・TAG=h1）・`--check-only` 语法闸 1 趟（另记）・离线复算与负样本 ⛔ 计趟・ACT 腿 **待起**（候裁问一）。
- 🔴 本件＝交件候验・判收权在主窗・⛔ 本窗自宣通过・⛔ 刷冻结表・⛔ commit・⛔ push・⛔ 动 index（只 `git --no-optional-locks`／`status --porcelain` 读面）。

## 一・结论摘要（实测已上盘）

| 项 | 实测 | 尺面出处 |
|---|---|---|
| 新臂 `[SMOKE-HITCIRCLE]` | `done checked=6 declared=6 failed=0 自校验=绿` | h1 log・driver `HC54\|SEG\|新段` |
| 覆盖家数 | 37（＝ATTACH `ids=37`・`data.gd` ENEMIES 现读同尺） | `HC54GATE\|VERDICT\|…覆盖=37` |
| 世界受击半径 | 全族 == 9.0×cfg・不符枚=0 | 同上・`世界r不符枚=0` |
| 比值（直径／视觉高） | 全族单档 `{0.5625}`・不符枚=0（64 代旧值 0.2812 并存即红） | `SUM\|比值档={0.5625}` |
| 门序（隔空） | 枚=0・档 `{0.0000}` | `SUM\|隔空枚=0` |
| 屏上逐像素不变 | 视觉高 == 32.0×cfg・不符枚=0・净缩放 == cfg×系数 | `HC54GATE\|PASS\|视觉高…` ×14 硬门全绿 |
| ENVBASE 主闸 | E1 `a67ff557` 三处全等・`problems=0`・`^[ERR]`=0・`ok=false`=0・`^[WARNING]`=0 | `HC54\|E1\|`／`PROB`／`METRIC` |
| 在册九段 | 8／11／7／5／15／19／19／9／18・checked==declared・failed=0・段枚=9⇒本腿 10（+新段恰 1） | `HC54\|SEG\|` 逐段 |
| ATTACH／DIE | `png=99 ids=37`（==基准）・`SMOKE-DIE 19/19`（==基准） | `HC54\|ATTACH\|` |
| 硬多重集对照 | FP・ATT・SMOKE-CELL・RESIDUE-GRAY・SMOKE-GSHADOW 逐族全等・`VERDICT\|合` | `SPR54HC__cmp_1_h1.txt` |
| ⛔ 触发停报条件 | 未触发——既有在册探针零红（除授权两臂外 ⛔ 自改断言・本窗亦未改） | §九 |

## 二・改点原文清单（现读盘上号・改前→改后）

`scripts/slug.gd`（面 `fe97e07c` → **`5e7e1c69`**／LF1384／CRLF0・numstat +56／−14・12 处）：

| 现号 | 改前 | 改后 |
|---|---|---|
| :107–110 | —（新增） | `_vis_scale := 1.0`・`_hit_shape: CollisionShape2D`・接线分工护城注释 |
| :124 | — | `_hit_shape = shape`（`_ready` 内记下册形状引用） |
| :128 | `_shadow.position = Vector2(0, 12)` | `Vector2(0, 12 * _vis_scale)` |
| :163–170 | 三处各写 `scale = …monster_display_scale(cfg, 格径)` | **唯一入口** `_apply_display_scale(id)`：`_vis_scale = Assets.monster_display_scale(1.0, 格径)`／`scale = ONE*cfg`／`sprite.scale = ONE*_vis_scale`／影子位与缩放随动 |
| :174–180 | —（新增） | `hit_radius_world()`＝现读 `_hit_shape.shape.radius × global_transform.get_scale().x` |
| :186–187 | —（新增） | `contact_gate()`＝`hit_radius_world() + 7.0` |
| :192–193 | —（新增） | `display_world_scale()`＝`scale.x * _vis_scale`（＝改前 `slug.scale.x` 同值・R12 对偶口） |
| :300／:323／:372 | `scale = Vector2.ONE`／`scale = ONE*monster_display_scale(cfg,格径)`×2 | 三处 setup 皆改调 `_apply_display_scale(id)`（原式取值逐字记在行尾注） |
| :393–394 | `ic.position=Vector2(0,-20)`／`ic.scale=Vector2(0.7,0.7)` | 皆 × `_vis_scale`（词缀图标＝self 局部量） |
| :531–532／:587／:589 | bob 位移・影子呼吸缩放（无补偿） | × `_vis_scale`（两处 bob・两处影子） |
| :536 | `dist < 14.0` | `dist < contact_gate()`（＝Z3・等价写法＝半径和） |
| :1255–1265 | 受击压扁 `sprite.scale = Vector2(0.8,1.0)`／`(1.0,0.8)`／还原 `Vector2.ONE` | 三处皆 **乘底** `* _vis_scale`・还原基值＝`ONE * _vis_scale`（⛔ 还原成 ONE＝64 代压扁后放大一倍） |

`scripts/validate.gd`（面 `00bfbcfd` → **`b4ab12b3`**／LF4936／CRLF0・numstat +152／−8）：

| 现号 | 内容 |
|---|---|
| :122–124 | `run()` 在册腿序末端挂 `_hitcircle_leg()`（⛔ 新开关・⛔ 动既有腿序・⛔ 并入九段） |
| :3480／:3485 | 授权随动⑰R12：在册臂名与累加器注＝`同帧==slug 显示尺度（self×sprite）` |
| :3833／:3835 | ⑬⑭ 口径注（残肢节点现读值不变・⛔ 改判据值・并注明敌体 `scale.x` SPR54 后＝cfg⇒拿它当尺会成空闸） |
| :3841–3842 | ⑰ 臂 label／detail 随动（判定值 `r12bad`／`sc_pair` 口径 ⛔ 动） |
| :3910／:3912 | `_res_kill_one` 对偶取数 `float(slg.scale.x)` → `slg.display_world_scale()` |
| :4795–4936 | **新段**（142 行区间・含块前空行・§八） |

🔴 **照旧未动**（授权面之外・逐条现读确认）：`slug.gd` 冲锋停走那条 `14.0` 门（≠受击接触门）・`:860` 附近冲锋胶囊 `+ 7.0` 镜像・`boss.gd:218` `22.0`・`bullet.gd` `3.0`（裁-226 作废）・`player.gd` r7.0（V-IV-4）・`data.gd` cfg 值・`assets.gd`（**零改**）・`resources/`。

## 三・scale 读点清点（实施单 §一.1「其它读 scale 的地方逐处现读核」）

| 读点 | 现读语义 | 拆接线后的变化 | 处置 |
|---|---|---|---|
| `game_main.gd:6758` `_smoke and (… or slug.scale.x > 1.4)` | 只在 `if _smoke:` 里决定**要不要打一条 spawned 日志** | 值由 `cfg×32/格径` 变回 cfg ⇒ 64 代 cfg>1.4 的家新入命中集 | 纯日志面・⛔ 任何在册断言吃它（validate 内 grep `spawned` 零命中）・实测 spawned 4→20・披露于 §七・候裁问二 |
| `game_main.gd:6761` `scale=%.2f` | 同上一条日志的打印值 | 同上（含义由「显示净缩放」变「逻辑缩放」） | 同上 |
| `game_main.gd:6900` 残肢 `scale` | 残肢节点自有单处出处（`cfg×系数`现读） | ⛔ 吃敌体 `scale`・不受影响 | 不动・⑬⑭⑮⑰ 臂实测全绿为证 |
| `game_main.gd:1302` `_v12_pose`・`_v12_screen_rect` | 打印／量算 `spr.scale`・净缩放未变 | 屏上矩形逐像素同 | 不动・`^[ERR]`=0・ok=false=0 为证 |
| `slug.gd` 内部（影子／bob／词缀图标／压扁） | self 局部量随 self 缩放走 | 全部补 `_vis_scale` 乘底 | 已改（§二）・逐像素不变式由 GSHADOW 19 臂＋视觉高闸坐实 |
| 受击圆形状半径 | 历轮**零在册机检**（现读件 §四） | 新段立闸 | Z5 已交 |

## 四・新臂在册计数申报（Z5・主窗要的那个名）

**`_HC_DECLARED := 6`**（validate.gd:4806）・⛔ 与 `_RES_DECLARED`(18)／`_ACT_DECLARED`(31)／`_CELL_DECLARED`(8) 混用・⛔ 并入在册九段（本腿 done 段枚=10＝基准 9＋恰 1）。六臂＝①世界受击半径==9.0×cfg ②比值全族 0.5625 ③门序隔空==0 ④接线分工（self==cfg ∧ sprite==系数 ∧ 净缩放==乘积）⑤构造零足迹（`Game.rng`／`Game.fx_rng` 首尾态与 enemies 组数不变）⑥真测面（覆盖家数>0 ∧ 无 UNEXECUTED）。
独立性＝探针自有 `Node2D`（名 `_HitCircleProbe`・`process_mode=DISABLED`・`visible=false`・离场坐标 100000）・⛔ 挂 `entities`・建→读→`free()` 逐家同栈零 await・取数一律现读节点（⛔ 拿 helper 反推 helper＝自证空转）。

## 五・离线复算件（⛔ 起引擎・⛔ 写文件・只报）

`_tools/s54_hitcircle/hc_gate.py`（面 **`885deff6`**／LF190）＝在**日志面**独立复算一遍，专防三类假绿：尺空心（FAM 零命中⇒ABORT）、聚合口径漏（计数 != 覆盖・done 枚 != 1⇒ABORT）、逐像素不变式无出处（期望值全部**盘上现读**：`_HC_EXPECT_RATIO`／`_HC_HIT_R_LOCAL`／`_HC_HERO_R`／`_HC_OLD_CONTACT`／`_HC_DECLARED` 从 validate.gd・`32.0 /` 从 assets.gd・读不到即 ABORT）。14 硬门对 h1 log＝`VERDICT|绿・硬门枚=14・红枚=0・覆盖=37`（`SPR54HC__cmp_gate_h1_r3.txt`）。
负样本两测（⛔ 起引擎・对同一份盘上 log 做）：(a) 基准 log（无新段）⇒ `ABORT|done 行枚=0` rc=6（`SPR54HC__neg_a.txt`）；(b) h1 log 只改 1 行（faerie 比值→0.2812・隔空→3.4000・判→红・而段内 `SUM`／`done` 仍自称绿）⇒ 离线尺抓到 3 RED rc=1（`SPR54HC__neg_b.txt`／改件存 `selftest/SPR54HC__h1_negprobe.log`・与原 log 逐字差=2 行已核）＝证明本件不是恒绿。

## 六・Z3 门序幅度照记（补条②・不设上限）

门幅＝**[12.40, 28.60]**（37 家）・系数档 `{1.000×30 家, 0.500×7 家}`・64 代那 7 家＝beholder 18.52／faerie 14.20／hui_jin 16.90／knight 19.15／minotaur 20.05／ogre 20.50／slime 15.55。
改前 `14.0` 一口径对照＝**收窄的家只有 1 家**：`mini`（cfg0.6）新门 12.40・余量 −1.600（＝旧门在隔空 1.6 处就能打人）；其余 36 家门变宽（最宽 boss cfg2.4＝28.60・旧口径多算 14.600）。这是「形状相触即伤」的本意・⛔ 另加 cap／分档・boss.gd 22.0 不动。

## 七・跨趟 diff 归因（⛔ 未解释项留白）

整行 diff 面：`[SMOKE` 族 基准 782 枚／现腿 914 枚・**两边逐字同（含重数）=370 枚**・纯文本差=基准侧 412／现腿侧 544・其中新段行 40・spawned 行 24（`HC54|REPORT`・`SPR54HC__daudit_h1_r2.txt`）。行身份（段名+首个非数值键值）739 种中两边同身份仅 9 种・仅现腿 404／仅基准 326＝**轨迹采样换人**（`[SMOKE-CAM] player=(x, y)` 这类逐帧坐标行每帧必不同）。
9 种同身份行的差字段全部落在「数值抖动面」：留痕枚・`state=` rng 态・`fx`・`ticks`・`frames`・`enemies`・`kills`・`skill`・`scale`。根因链＝Z3 门宽一改 ⇒ **命中时刻变** ⇒ 其后 rng 抽取序列整条偏移 ⇒ 站位／死亡顺序／到腿计数跟着串（实测 spawned 4→20、DOOR 采样 23→41 行＝现腿走得更深、RESIDUE `排除:mini` 6→8、AUDIO `gap` 20—284→20—335）＝⛔ 拿「都绿了」盖过・也 ⛔ 直接当红。
四条 `DA54|文本差` 逐条收口（⛔ 剩未归因项）：
1. `[SMOKE-DOOR] room=(0,` `locked=true⇄false`＝**本件配对假象**・非行为变化：身份键被空格切在 `room=(0,` 处（同房间四个 dir 挤成一种身份）・首样硬配把不同 dir／时刻的行当成一家。逐字行集实核＝两份 log 同一 `room/dir` 都同时存在 `locked=true` 与 `false`（如 `(0,1) dir=(1,0)`）⇒ 门是**随进程解锁**的、读到时刻不同而已；且现腿 41 行 vs 基准 23 行＝走得远、房间面更广（多出 `(0,2)`／`(1,2)`／`(0,-2)`／`(-1,-2)`）。
2. `[SMOKE] spawned` `scale×1`＝§三 首行那条日志门＋打印值的口径变化・本意・已披露。
3. `[SMOKE-RESIDUE] done`／`RNG-AGG` 的 `fx`／`state`＝rng 态对（`A→B` 形式・非本件数值正则射程）・随根因链抖动・cmp_2 逐条在案。
4. `[SMOKE-S43-AUDIO] done gap=20—284⇄20—335`＝音频间隔上界随帧数走・时刻面。

## 八・腿件卫生（G1–G8）与产物面

G1 ⛔ `:` 作分隔・G2 每闸带「覆盖>0」自证（尺空心⇒ABORT）・G3 子 rc 取 `${PIPESTATUS[0]}`（driver `HC54|GATE|rc=6` 即此条在起作用）・G4 ⛔ `$(( ))` 内命令替换・G5 driver 末行打 `HC54|VERDICT`・G6 ⛔ 图形当计数（枚数皆字面）・G7 逐字段正则逐行取值・G8 期望值全部盘上现读（本简报数字均可指到盘上文件行）。
另：TAG 制＋ABORT-if-exists（⛔ 覆写旧 log）・跑前 `tasklist` godot 匹配枚=0（⛔ 叠跑）・`guard_instance` rc=0（面 `45bc3f25`／件 `51cb89e3`）・沙箱 `APPDATA`／`LOCALAPPDATA` 指到本 dir、`--quit-after 9000`／WALL 1080s・rc=0・`--check-only` 报 `Identifier not found: Dev／Assets`＝该模式不注册 autoload・属预期・不作缺陷。

| 产物 | 面（md5-8）／尺度 |
|---|---|
| `logs/SPR54HC__h1.log` | `849599e0`／116,791B／LF929 |
| `logs/SPR54HC__h1.driver.txt` | 12,933B・`VERDICT|红・硬红枚=1`（唯一来源＝§九） |
| `logs/SPR54HC__cmp_1_h1.txt`／`_cmp_2_h1.txt` | 4,017B（硬多重集・合）／126,913B（只报清单） |
| `logs/SPR54HC__cmp_gate_h1.txt`→`_r2`→`_r3` | 尺件三版对同一 log（r1＝有缺陷那版・⛔ 覆写・保留作 §九 证据；r3＝修正版・绿） |
| `logs/SPR54HC__daudit_h1_r2.txt`／`_neg_a.txt`／`_neg_b.txt` | 2,539B／267B／1,323B |
| `leg_hitcircle.sh`／`hc_gate.py`／`diff_audit.py` | `—`／LF218・LF190・LF112・CRLF 皆 0 |
| 基准对照 log | `_tools/s53_walk/logs/SPR53WK__w1.log`（`3ef2ffb6`／LF797・⛔ 动） |

## 九・红项归因（1 枚・已消・⛔ 本窗自行放行）

h1 driver `VERDICT|红・硬红枚=1` 的唯一来源＝`HC54|GATE|hc_gate rc=6`＝**我写的离线尺件笔误**・⛔ 判据・⛔ 引擎侧：`num()` 对已带尾等号的字段名（`格径=`）又拼一次 `=`⇒恒读不出⇒ABORT。同轮另修两处尺件缺陷：COUNT 行位置参数错位（曾印出 `世界r≠9.0×cfg 枚=32` 这类假读数）改命名字典；`自校验=(\S+)` 吃进过长串改 `([^・]+)`。三处皆 ⛔ 动任何判定值・修后对**同一份** log 复算得 r3 绿（⛔ 为凑绿重跑引擎・⛔ 多烧额度）。尺件面演变：`ee1df720`→`885deff6`（driver 钉的是跑时面・已在 driver 行内留痕）。

## 十・盘面与别窗面照记

`git status --porcelain scripts/` 枚=**2**・名单恰 `scripts/slug.gd|scripts/validate.gd`・`resources/` 枚=0・audio 枚=0。冻结表 `production/sprint-21/SPR21-FROZEN.md5`（`c0b0aa1d`／39 行）只读复算＝起程 OK=37／FAILED=2・名单恰 `scripts/slug.gd|scripts/validate.gd`＝**引擎跑完后 POST-FZ 复算同值**（⛔ 刷表＝主窗十八取・本窗未碰）。

## 十一・候裁项（问一～问五・本窗一律不自裁）

1. **ACT 腿要不要起**：Z3 改的是受击接触门・`SMOKE_ACT_TRIG=1` 那条腿（墙 900s・`_ACT_DECLARED := 31`）与本票相关度最高・但起它要烧返工额度 1 次・请主窗点单。
2. **spawned 日志门口径**：`game_main.gd:6758` 的 `slug.scale.x > 1.4` 在拆接线后语义变成「逻辑缩 > 1.4」・实测命中集 4→20 家。改它＝动 `game_main.gd`（⛔ 本票授权面）・故 ⛔ 自改・候裁（另开票或授权）。
3. **另两条 14.0／+7.0 镜像**：冲锋停走门与 `:860` 胶囊 `+ 7.0` 本票明令照旧・是否另票随动到半径和口径・候裁。
4. **64 代比值 0.2812 的历史票面**：本次归一后全盘单档 0.5625・旧档值只在负样件里作「并存即红」靶子・⛔ 回改旧文・请主窗定归档口径。
5. **刷冻结表＋commit＋push 时机**：等主窗独验判收后由主窗执行・本窗 ⛔ 代刷。

## 十二・未做（划界）

⛔ 动 `player.gd`／`boss.gd`／`bullet.gd`／`data.gd`／`assets.gd`／`resources/`・⛔ 新尺度表・⛔ 分段・⛔ 门宽 cap・⛔ 重编码／改像素・⛔ 合票・⛔ 动已判收腿件（含 `_tools/s53_walk/`・`leg_line_cmp.py` 只读引用）・⛔ 刷表／commit／push・ACT 腿与 `--import` 腿未起。
