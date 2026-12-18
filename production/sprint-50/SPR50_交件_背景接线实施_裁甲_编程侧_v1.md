# SPR50・交件・背景接线实施（代码面・裁甲）・v1（编程侧）

- 令＝§H500「裁＝走甲」＋§H498 裁件（`fe05ae69`）・停报（`b9b33c8d`）已收。
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`・额度＝**起窗 1/1 ＋ 返工 2/2＝用满**（返工 1/2＝`sig` 领航腿・2/2＝`cal` 复合探针腿）。
- 腿件＝`_tools/spr50_bgwire/SPR50BG__wire_leg.sh`（面 `dba7ed49`・LF・`bash -n` 过）・driver＝`_tools/spr50_bgwire/logs/SPR50BG__wire.driver.txt`・日志＝`_tools/spr50_bgwire/logs/SPR50BG__gate.log`。
- 唯一变面＝`scripts/game_main.gd`：`2de5c8fe`（冻结表所记）→ **`3578bc3a`**・10942 → 10985 行（＋43）・CRLF 保持（CR=LF=10985・裸 LF=0）。
- ⛔ 动 `assets.gd`／`data.gd`／`validate.gd`／`slug.gd`／`menu.gd`・⛔ 动 `resources/` 任何件・⛔ 重编码・⛔ 刷冻结表・⛔ git 写（收工面见 §五）。

## 一・落点表（盘上实测行号・改后）

| 裁条 | 落点 | 改后行 | 现读原文（截） |
|---|---|---|---|
| 甲① 地板 α=0.55 | `_build_arena()` 内・原 `:5266` 同行替换 | `game_main.gd:5267` | `_floor_layer.modulate = Color(tint.r, tint.g, tint.b, 0.55)`（色值 `tint.r/g/b` 原样搬运・⛔ 动色值） |
| 甲② 墙层不透明 | 同一处下一行・**未动赋值**（只补了注释） | `game_main.gd:5268` | `_wall_layer.modulate = tint`（无 `Color(`・无 alpha） |
| 甲③ 1–3 层默认底 | 追加块内 rule 回落 | `game_main.gd:10958` | `rule = "silent"`（`th` 空时） |
| 甲④／D-10 换图钩 | `_apply_floor_theme()`・在 `th.is_empty()` 早退**之前** | `game_main.gd:4258` | `_bg_apply(th)`（早退在 `:4259`＝钩若挪到其后，1–3 层拿不到 silent 底） |
| D-1 世界空间 | 追加块・Main 直接子节点 | `game_main.gd:10961` | `_bg_layer.z_index = -11`（地板 −10／墙 −9 之下）・⛔ 进 `_room_nodes`・⛔ 挂 `_floor_layer` |
| D-2 整层 cover | 追加块 | `game_main.gd:10978` | `maxf(704/w, 448/h)`・居中・允许裁边 |
| D-5 懒载＋LRU | 追加块 | `game_main.gd:10971` | `while _bg_lru.size() >= 2`（上限 2 枚≈12 MiB・⛔ 八枚全载≈48 MiB） |
| ⑤ 换图对账 | 追加块 | `game_main.gd:10982` | `print("[SMOKE-BG] floor=… rule=… img=… scale=… draw=… lru=…")`（键于 `rule` 字符串・⛔ 按下标取图） |

- ⛔ 新常量（追加区 `:10944` 之后 `^const ` 枚=0）・⛔ 新计时体系・⛔ `_process` 轮询补帧（全仓 `^func _process(` 枚=1＝与基线同）。
- 载入手法＝`load("res://resources/texture/bg/floor_" + rule + ".png")`＝沿用 `menu.gd:42` 的 cellar_bg 先例 ⇒ **不进 `assets.gd` 注册表**，免走冻结面手续。

## 二・写序自证（α 在活路径上不会被顶回）

`_floor_layer.modulate` 全仓只有两处写：

- `:4282`＝`_apply_floor_theme()` 内的**主题 tint**（α=1.0・`data.gd:326-341` 八档 tint 皆不透明）；
- `:5267`＝本票 α 行。

`_apply_floor_theme()` 调用枚=32，宿主按现读分＝**活路径只有 `start_run`（`:1959`/`:1970`）与 `next_floor`（`:5049`）**，两者都是「主题先、`_enter_room`→`_build_arena` 后」（`start_run` 内 `:1991`、`next_floor` 内 `:5061`、`_enter_room` 内 `:4756` 调 `_build_arena`）⇒ 活路径最后写者恒为 `:5267`。其余 29 处宿主＝`_smoke_cal_theme_probe`／`_smoke_cal_theme_s31_probe`（validate 探针臂）・`_smoke_controller_jump`（SMOKE 臂）——它们会在已建好的竞技场上把地板写回不透明，⛔ 不影响任何断言（全仓无探针读 `_floor_layer`／`_wall_layer`／`.modulate`），但⚠ 是本票留存的**次序耦合**：若日后有活路径在中途重跑 `_apply_floor_theme()`（例如新加「换灾祸即重刷主题」），地板会重新遮死，须走 §H500 甲①同法或另票裁。

`_tick_floor_theme(delta)`（`:4350`）只算 DoT 计时，不碰 modulate ✓。

## 三・楼层→底图映射（现读＋§H500 甲③）

| 层 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| rule | silent | silent | silent | vein | toxic | pressure | silent | magma | ice | swamp | vines | vein |

- `data.gd:325-342` 八档 rule ＝ 盘上 `resources/texture/bg/floor_*.png` 八枚・集合闭合（差集=∅）⇒ 键于 rule 的 `load()` 不会拿到 `null`。
- ⚠ 观感披露（须目视定夺）：**1–3 层与 7 层（静默层）共用同一张 `floor_silent.png`**＝裁③的字面结果；若您希望 1–3 层另有一张素底，那是素材票（⛔ 本票不重生成）。
- 12 层回卷 vein（照 §H498 D-4 原样）・深渊重复照 D-9 接受。

## 四・可见性算术（非目视・目视判据归您）

- 改前：整层竞技场每个内格都被全不透明瓦填满 ⇒ z<−10 的背景只剩门口豁口 ≈**0.97%**，且单帧可见窗 320×180（`ZOOM=3.0`）多数不含豁口＝**看不见**。
- 改后：地板层 α=0.55 ⇒ 每格背景贡献 =1−0.55=**45%**；背景 draw 尺寸 704×469（1536×1024×0.4583）≥ 竞技场 704×448 且 ≥ 可见窗 ⇒ **画面内 100% 面积有背景衬底**（豁口处为背景本体）。
- 精灵对比度：地板 RGB 不变，只降不透明度；墙层不透明当边框 ⇒ 轮廓锚点保住。**「可读」这条只能您眼睛判**（⛔ 我拿截图当判据）。

## 五・实测（主腿＝起窗 1/1・同 env 族・唯一变量＝`game_main.gd`）

腿＝`SPR50BG__wire_leg.sh`（`dba7ed49`）・driver＝`_tools/spr50_bgwire/logs/SPR50BG__wire.driver.txt`・日志＝`SPR50BG__gate.log`（**`bcb46b3f`**・957 行）・基线＝`SPR50P0__gate.log`（`a6386806`・1131 行・码面 `2de5c8fe`）。

### ㊀・预检（全绿）

| 项 | 实测 |
|---|---|
| 码面锚定 | validate=`b42bd213`・slug=`0957977b`・assets=`78130bb6`・data=`ac37e52d`・menu=`e2cf2958`・冻结表=`1c7e5fcd`・project.godot=`eed0440a`＝全符不动 |
| 本腿变量 | `game_main.gd`=`3578bc3a`/560591B/LF10985/CR10985・**裸 LF=0**（⛔ 重编码） |
| git 只读 | HEAD=`f570aa7`・tracked 改动枚=1＝`scripts/game_main.gd`・scripts 下改动枚=1 |
| 裁甲落点 | ㊁ 段 `自证不合项=0`（α 行 1 枚且在 `_build_arena` 内・墙行无 alpha・挂钩在早退前・silent 回落 1 枚・z=−11・cover 式・路径字面・LRU 上限・追加区 `^const`=0・`^func _process(`=1 与基线同） |
| 写序 | `_floor_layer.modulate` 写点=2（`:4282` 主题 tint・`:5267` α）・`_apply_floor_theme()` 32 处宿主已列（§二） |
| 素材 | 八枚 md5-8 与 §H484 交件全符・1536×1024・边车＋ctex 在盘＝8/8・monsters png=84/合计=168 未动 |
| 互斥／沙箱 | `guard_instance` rc=0（tasklist 309 行内 godot=0）・`APPDATA/LOCALAPPDATA`＝`_tools/s49_hurt/appdata/SPR50BGw`・真档零写入 |

### ㊁・闸面（绝对判据）

- `rc=0`・**`problems=0`**・`^[ERR]行首=0`・`含[ERR]=0`・**`SCRIPT ERROR=0`**・**`Parse Error=0`**・`UNEXECUTED=0`・`红=非零枚=0`・`载入失败(push_warning SPR50-BG)=0`・`^ERROR行=0`（基线=1＝退出噪声带内・本腿更少）・**E1(㊝)=`a67ff557`＝与基线同（不漂）**・耗时 72s（基线 66s）。

### ㊂・done 面（13 项・vs 基线）

- **11 项枚数与值逐条同**：CELL／ATTACH done／ATTACH P8／HURT／DIE／GSHADOW／RESIDUE-GREY2／S43-BELL／HERO-ATLAS／START-BUFFER／`validate problems=`。
- 2 项值漂＝**时序计数**，非结构：`RESIDUE 留痕 62→60`（§H484 driver 自记「三腿曾见 59/60/61」＝同族既有漂移带）・`S43-AUDIO walk_sec 1.25→2.70／expect_plays 3→8／walk_ticks 75→162`（该臂按真实时长采样・其自校验 `checked=9 declared=9 failed=0 missing_hits=0` 不变）。
- 日志行数 957 vs 1131（−174）已归因＝**本趟运行长度更短**，⛔ 非接线所致：`level up ->` 4 vs 10・`自动选卡` 4 vs 10・`[S47-XICON-FALLBACK]` 警告块 8 vs 24（每升级≈2 枚 × 每枚≈9 行 ≈ 144 行＝差额主体）。同族各腿该警告的实测带＝**4/7/8/11/22/24/27**、LF 带＝**887~1143** ⇒ 957 落在带内。

### ㊃・运行期 rule 对账（主腿只有 1/8・已补返工腿）

主腿 `[SMOKE-BG]` 枚=3・distinct rule=1：

```
[SMOKE-BG] floor=1 rule=silent img=1536x1024 scale=0.4583 draw=704x469 arena=704x448 lru=silent
[SMOKE-BG] floor=1 rule=silent …（start_run 内两次 _apply_floor_theme：:1959 与 :1970）
[SMOKE-BG] floor=2 rule=silent …
```

- 成因＝本 env 族不含 `SMOKE_CAL_THEME`（`_smoke_cal_theme_probe` 的 28 处调用不会跑），活路径 `start_run`/`next_floor` 只走到 2 层 ⇒ **1–3 层→silent 这条（裁甲③）已运行期实证**，其余七档主腿只做到静态闭合（rule 集==盘上集・差集 ∅）。
- 为把 ⑤ 做实，已跑**返工 1/2＝换图对账专账腿**（`SPR50BG__sig_leg.sh`・同 env 族＋`SMOKE_SIGNATURE=1`・日志 `SPR50BG__sig.log`）：该领航臂从 4 层逐层跳到 11 层签名房，每跳都过 `_apply_floor_theme` ⇒ 八档 rule 全出现。⚠ 口径披露＝本腿多开一条臂，⛔ 拿它的 done 面与主腿／基线逐条比（不同口径）；「无新增红」仍以主腿为准。回数见 §五-㊄。
- 该腿拿到 8/8 rule 但换来 **10 条 `[ERR]` 前提红**（全部可归因到领航臂接管，逐条见 §五-㊄），故再花返工 2/2 走**更轻的 `SMOKE_CAL_THEME` 复合探针腿**——同 env 族、不接管控制器、直接设层，最终 **8/8 且十项绝对闸全零**＝⑤ 的运行期实证以 **cal 腿**为准。

### ㊄・返工腿回数（八档 rule 运行期对账・额度 2/2 已用满）

**返工 1/2＝`SPR50BG__sig_leg.sh`**（面 `570cf661`・前缀 `SW|`・日志 `SPR50BG__sig.log`＝**`ed8f92c9`・830 行・rc=0**）。唯一口径差＝多开 `SMOKE_SIGNATURE=1`（领航臂从 4 层逐层跳 11 层签名房，每跳过 `_apply_floor_theme`）。

| 项 | 实测 |
|---|---|
| 八档 rule 对账 | `[SMOKE-BG]` 行=10・**distinct rule=8/8（缺档=[]）・不合=0** ✓・层→rule 实测＝`1:silent,4:vein,5:toxic,6:pressure,7:silent,8:magma,9:ice,10:swamp,11:vines`＝与 §三 表逐格符 |
| 每行参数 | img=`1536x1024`・scale=`0.4583`・draw=`704x469`（≥arena 704x448＝cover 成立）・lru 枚≤2・rule↔盘上文件 8/8 在盘 |
| 领航臂自校验 | `[SMOKE-SIGNATURE]` 枚=10・`DONE count=8`・臂内 failed=0 ✓ |
| 绝对闸 | **problems=0** ✓・SCRIPT ERROR=0 ✓・Parse Error=0 ✓・载入失败=0 ✓・红=非零枚=0 ✓・rc=0 ✓ |
| ⚠ 本腿新增红 | **`^[ERR]=10`**＝全为**领航臂顶掉前提**，⛔ 与接线无关，逐条归因见下 |
| 卫生 | bg 面漂=0・scripts/resources/真档 新于起程=0・收工码面与起工面漂=0・冻结表 `1c7e5fcd`・project.godot `eed0440a`・godot 进程=0・tracked 改动仍只 `scripts/game_main.gd` |

10 条 `[ERR]` 归因（一条不多一条不少）：

- **`start_buffer` ×5**（A02/A03/A04/C02/C03・measured=0 或 1、expect=2/4/5）＝该臂把 `start_run` 交给领航控制器接管，盾计数的入口条件不成立；
- **`s43audio` ×1**（`walk_ticks=0（需 >=15）`）＝领航期间 `_process` 取样窗内没有玩家行走拍，臂自己声明「取样窗口不对，整条音频探针不算数」；
- **`residue` ×4**（R6 `next_floor 600 拍内没换层（floor 11）`、⑥R6、R8③ 换层后记录数=57、⑩R8③）＝领航臂已经把层推到 11 并停在签名房，R6/R8 的「换层清空」前提不再发生。
- 三者都是**多开一条自动换层臂的必然结果**，且都写在「⛔ 记 PASS」的自检里＝主腿（同 env 族・唯一变量＝`game_main.gd`）那 0 条才是「无新增红」的判据（㊁ 段）。

**返工 2/2＝`SPR50BG__cal_leg.sh`**（面 `3e204479`・前缀 `WC|`・日志 `SPR50BG__cal.log`＝**`c69281ae`・1270 行・rc=0**）。唯一口径差＝多开 `SMOKE_CAL_THEME=1`（:401 门・主题×灾祸复合探针・直接设层 1..13、出口统一还原＝不接管领航）。

| 项 | 实测 |
|---|---|
| 绝对闸 | **problems=0**・**`^[ERR]`行首=0**・**含[ERR]枚=0**・**SCRIPT ERROR=0**・**Parse Error=0**・**UNEXECUTED=0**・**^ERROR行=0**・载入失败(`SPR50-BG. rule=`)=0・`红=非零枚=0`・rc=0 ⇒ **十项全零＝本腿既是 8/8 对账又无一条红** |
| 八档 rule 对账 | `[SMOKE-BG]` 行=**51**・**distinct rule=8/8**・缺档=[]・**不合=0**・对账段 rc=0・层→rule 实测＝`1:silent,2:silent,3:silent,4:vein,5:toxic,6:pressure,7:silent,8:magma,9:ice,10:swamp,11:vines`＝与 §三 表逐格符（含 7 层回 silent） |
| 逐行参数一致性 | 51 行全为 img=`1536x1024`・scale=`0.4583`・draw=`704x469`・覆盖=True（≥704×448）・lru 枚∈{1,2}（≤2）・盘=True（8/8）；「同 rule 参数不一致」条=0 |
| 探针臂自校验 | `entry` 枚=1・断言枚=105・`done checked=105 declared=105`（整臂跑满）・S31 `done checked=11 declared=11`・臂内 `ok=false` 枚=0 |
| E1 指纹 | 用线腿 `fp9` 同式复算＝**`a67ff557`＝与主腿／基线同值（不漂）**（复算途中先错成一版 `5e7a0faf`＝我在外层 shell 里重抄 `fp9` 时把 `'\r'` 转义吃掉・改为直接 source 腿件 `:39` 那行原文即三本同值＝非日志差异） |
| 卫生 | bg 面漂=0・scripts/resources/真档 新于起程=0・收工码面与起工面漂枚=0（零写码）・冻结表 `1c7e5fcd`・project.godot `eed0440a`・HEAD `f570aa7`・tracked 改动仍只 `scripts/game_main.gd`・staged=0・godot 进程=0 |
| done 面（只作参考） | 12 项里 9 项与主腿值同，3 项时序漂＝`RESIDUE`／`S43-AUDIO`／`START-BUFFER`（同 ㊂ 那两条＋缓冲计数・均为计数型）・**无一项结构漂**；本腿 ⛔ 拿此当判据，只证「多开复合探针没顶红标准臂」 |

⚠ 一处必须解释的**覆盖缺口（不是 bug）**：本腿 `层→rule 实测` 到 **11 层为止，12／13 层没有 `[SMOKE-BG]` 行**。成因＝探针里 12 层两处落点（`game_main.gd:2742`、`:3015`）只设 `Game.floor_num` 再走 `_apply_calamity()` 做快照断言，⛔ 不调 `_apply_floor_theme()`；13 层由 `_ct_floor_advance(13)`（`:2335`）到达，该 helper 头部注释自陈「禁用真实 `next_floor()`：会触发转场/进房/地图生成・调用方负责随后 `_calamity = ""` + `_apply_floor_theme()`」，而调用方（`:3021→:3027`）确实没补那次重绘 ⇒ 挂钩不会被触发。所以 **12 层回卷 vein 只有静态实证**（映射式 `RULES[(12-4)%8]=vein`＋rule 集==盘上集），⛔ 我没有把它伪报成运行期实证；若您要 12/13 的运行期行，那是另票（改探针＝动 `game_main` 探针区・⛔ 本票不扩面）。

- **面次台账（可复算）**：腿件＝`_tools/spr50_bgwire/{SPR50BG__wire_leg.sh:dba7ed49, SPR50BG__sig_leg.sh:570cf661, SPR50BG__cal_leg.sh:3e204479}`（均 LF・`bash -n` 过）・driver＝`logs/SPR50BG__{wire,sig,cal}.driver.txt`・日志＝`logs/SPR50BG__{gate:bcb46b3f, sig:ed8f92c9, cal:c69281ae}.log`・基线＝`_tools/spr50_p0bg/logs/SPR50P0__gate.log:a6386806`・沙箱＝`_tools/s49_hurt/appdata/{SPR50BGw, SPR50BGsig, SPR50BGcal}`・`guard_instance` 三腿各自 rc=0（起腿前 tasklist 内 godot=0・⛔ 叠跑）・bg/码面 pre-post 快照＝`logs/SPR50BG__cal_{bgpre,bgpost,pin0,pin1}.txt`。
**两腿合取结论**＝sig 腿与 cal 腿各独立拿到 8/8・不合=0，且 cal 腿十项绝对闸全零 ⇒ §H500 ⑤「换图按 rule 对账」已做实；「无新增红」仍以主腿（㊁・同 env 族・唯一变量＝`game_main.gd`）为准。额度＝起窗 1/1＋返工 2/2＝**用满**。


## 六・您的目视验收清单（§H500 ⑤）

1. 起程 1 层进任意房：地面应透出 `floor_silent.png` 整片底图（不是清屏色），墙为不透明边框。
2. 走到 4 层：底图换 vein（脉纹）；5 层 toxic；6 层 pressure；7 层回到 silent；12 层再回 vein。
3. 门豁口处应直接看见背景本体（无瓦）。
4. 抖动：`default_texture_filter=0`（Nearest）＋`snap_2d_transforms_to_pixel=true`＋scale≈0.4583 非整数 ⇒ 滚动时背景有 1px 级抖闪＝§H498 D-2 已披露并**接受**，不是新缺陷。
5. 精灵可读性：敌我轮廓与地板底图对比是否够；不够 ⇒ 只动 α（`k` 值单点・现 0.55），⛔ 动色值。

## 七・待您处置

- 刷冻结表（预期只 `game_main.gd` 一行：`2de5c8fe` → `3578bc3a`）・⛔ 我刷・⛔ 我 push。
- 行号漂移换算表：本票在 `game_main.gd:4258` 插 1 行 ⇒ **所有 `game_main.gd` 的 `:N`（N ≥ 4258）指针 +1**。历史件（现读报告 `8f203896`・停报 `b9b33c8d`）内该类指针共 46＋26 处（去重后逐条＝`:4258→4259`、`:4263→4264`、`:4270→4271`、`:4279→4280`、`:4286→4287`、`:4287→4288`、`:4349→4350`、`:4545→4546`、`:4550→4551`、`:4556→4557`、`:4593→4594`、`:4601→4602`、`:4709→4710`、`:4733→4734`、`:4755→4756`、`:4757→4758`、`:4964→4965`、`:5035→5036`、`:5043→5044`、`:5048→5049`、`:5060→5061`、`:5218→5219`、`:5227→5228`、`:5231→5232`、`:5236→5237`、`:5257→5258`、`:5259→5260`、`:5260→5261`、`:5262→5263`、`:5265→5266`、`:5266→5267`、`:5277→5278`、`:5291→5292`、`:5293→5294`、`:5297→5298`、`:5385→5386`、`:5400→5401`、`:5423→5424`、`:5432→5433`、`:5449→5450`、`:5458→5459`、`:5467→5468`、`:5478→5479`、`:5707→5708`、`:6317→6318`）；`assets`／`data`／`validate`／`menu`／`player`／`boss`／`hud` 面指针不动。按 append-only 规矩我⛔ 回改已发布件，此表随本件入库。
- 另票未混入：三动作首件 8 格（combo T90／attack T94／skill T95）与 Boss 参考三件进仓/接线。
