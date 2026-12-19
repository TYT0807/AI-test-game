# SPR51・交付・C1 破坏产物代价（T022・HAZARD 产物带伤＋`[SMOKE-BREAK-USE]`）（编程侧）v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（sessionRef `{authorityEndpointId: 89e11bdc-b4f8-4a54-b1a5-95e38f9dd054, sessionId: b3c66b12-5d11-5b60-ad3e-12e36661b632}`）・日期＝12-19
状态＝🟡 **待判收**（⛔ 本窗自宣通过・判收权在主窗）
额度⑲ 实花＝**起窗 1 趟**（引擎实跑 **10 趟**：编译相 bootchk 5 ＋ 新腿 3 ＋ 回归腿 2・全串行 ⛔ 叠）・**返工 2／2 已用尽**（§六）
依据＝主窗 12-19 电「起工令（T022）C1 破坏产物代价」＋「裁（T022 三候裁）：全照荐案・准按荐落地」两电＋实施单 `production/sprint-51/SPR51_实施单_C1破坏产物代价_编程侧_v1.md`（`bb37c2a0`／2,959 B／LF41）§一 §二 §三 §四＋票面 `SPR51_票面_C1破坏产物代价_v1.md`（`7b348b84`／16,436 B／LF112 §五 SC1–SC7）
交件面＝**单件** `scripts/game_main.gd`・改前 **`8d528c5a`**／562,701 B／LF11261（㊓ 前态快照 `_tools/s51_breakuse/pre/game_main_PRE.txt` 现面仍 `8d528c5a`）→ 改后**终面 `e4e90ee8`**／594,895 B／LF11909（**+648 行**）・**两腿皆跑在这一终面上**（§三）
禁项遵守＝⛔ commit／push／动 index（HEAD 仍 `af85725`・porcelain 全仓 **1** 枚＝`M scripts/game_main.gd`）・⛔ 刷冻结表（`60f17bbb` 前后同・见 §七 ⚑①）・⛔ 动 `resources/`（porcelain **0** 枚）・⛔ 动 `data.gd`／`slug.gd`／`player.gd`／`assets.gd`／`validate.gd`／`metrics`／`jsonl`（改点恰 1 件）・⛔ 裸跑（`guard_instance.sh` rc=0 ×10）・⛔ 叠跑（10 趟全串行）・⛔ 覆写旧 log（TAG 制・ABORT-if-exists）・⛔ 自改判据凑绿（两次返工皆**加严**或**只推迟自己**・§六）・⛔ 重编码／改像素・⛔ 铺枪・⛔ 合票・⛔ 自宣通过

---

## 一・改点落地（六处生产改点 E1–E6 ＋ 探针族・全在 `scripts/game_main.gd` 单件内）

| # | 落点（终面符号锚・⛔ 按行号硬查＝会漂） | 内容 | 对应裁 |
|---|---|---|---|
| E1 | `_break_haz` / `_break_t` / `_break_t0` / `_break_theme_frame` 四个运行期字段（紧邻 `_arena_ev` 族） | `Array[Vector2i]` 运行期名单＋累计器＋首跳戳＋主题结算戳 | 裁 G（名单落点＝运行期）・裁 B（周期）・裁 C（首跳宽限） |
| E2 | `_arena_fire()` 的落格循环内 | `if to == HAZARD_COORD: _break_haz.append(c)`・与 `_arena_ev["cells"]` 同寿命 | 裁 A **甲**（只破坏产物带伤） |
| E3 | `_build_arena()` 函数首 | `_arena_ev = {}`／`_break_haz.clear()`／`_break_t = 0.0`／`_break_t0 = -1` | 裁 G（换房重建即归零） |
| E4 | `_tick_floor_theme()` 的 **toxic／magma 两臂内**（⛔ 打在 `_theme_damage_tick()` 体内） | `_break_theme_frame = Engine.get_physics_frames()`（结算前打戳） | 主窗裁②（形制照荐）・裁 E |
| E5 | `_tick_break_hazard(delta)` ＋ `_player_on_break_hazard()` 两个新函数 | 0.5 仿真秒周期＋8 拍首跳宽限＋裁 E 30 拍互斥＋smoke 旁路照抄在册形状（`player.hp = maxi(player.hp-1,1)`＋`hp_changed.emit`＋print・门在 `SMOKE_BREAK_USE`）；非 smoke 走 `player.take_damage(1, ...)` | 裁 B／C／D／E |
| E6 | `_physics_process` 内挂载 | `_tick_break_hazard(delta)` 在 `if not _game_over:` 门内紧跟 `_tick_floor_theme(delta)`；`_arena_event_tick()`／`_tick_break_use_probe(delta)` 在门外 | — |

- **不吃灾祸乘数**（裁 D）＝破坏跳固定 `1`・全程不经灾祸乘数通道。
- **smoke 旁路的必要性**（在册教训）＝`game_main.gd:361` 处 `player._immortal = OS.get_environment("SMOKE_DEATH") == ""` ⇒ 默认无敌会吞掉 `take_damage` ⇒ 不绕过＝**恒不响的铃**（票面 §七.5 禁项）。旁路形状**逐字照抄**在册 `_theme_damage_tick()` 体内那一枚・⛔ 新数值通道。
- **`_BREAK_USE_DECLARED := 7`**・开关 **`SMOKE_BREAK_USE`**（⛔ 复用 `SMOKE_ARENA`・照起工令）；探针族 15 态状态机・`[SMOKE-BREAK-USE]` 前缀。
- **`arena_event(` 全仓只 2 处调用方・皆在探针族内**（`_bu_stage`／`_bu_s12`）⇒ 回归腿永不调它 ⇒ `_break_haz` 恒空 ⇒ `_tick_break_hazard` 每拍首行即返（静态旁证・§三 已动态证成）。

## 二・新腿实测（SC1–SC7・TAG=a3・终面 `e4e90ee8`）

raw log `_tools/s51_breakuse/logs/SPR51BU__legA_a3.log` ＝ **`f3cbc1fe`**／61,298 B／LF1060・rc=0・driver `SPR51BU__legA_a3.driver.txt` `56ce160e`／6,713 B／LF63・**红项 FAIL=0**。

**收口行**＝`[SMOKE-BREAK-USE] done checked=7 declared=7 failed=0`（行枚恰 1）・断言行 7 枚・`ok=true` **7**・`ok=false` **0**（实施单 §三 期望①）。

| SC | 期望 | 实测（a3 逐字） | ok |
|---|---|---|---|
| SC1 | 四条 floor 件・逐件 降安全格数==发生拍格数 且 >0 | `pyrothalassian\|1 Δ9==格数9`・`pyrothalassian\|2 Δ18==格数18`・`third_boss\|2 Δ132==格数132`・`prism_warden\|2 Δ48==格数48`・名单累积 9→27→159→159 | ✅ |
| SC2 | 两条 wall 件・Δ可走格数==残留拍可走变化・方向为正 | `prism_warden\|1 Δ3==真墙3`・`third_boss\|1 Δ3==真墙3`・**可触件=2・未受核件=0** | ✅ |
| SC3 | 站产物格 3.0 仿真秒・掉血∈[4,7] | 站 `(42,25)`・窗=**3.033 仿真秒=91 拍**・**掉血=6**・名单=159・抬血=20 | ✅ |
| SC4 | 站同层相邻非产物格・掉血须 0（空心闸） | 站 `(41,25)`・掉血=**0**・拍=91・名单=159・该格在名单=false | ✅ |
| SC5 | 残留后名单仍在⇒续站继续掉血・换房重建⇒归零 | 5a `残留后已空=true`・续站 60 拍掉血=**4**・名单=159；5b 重建房 `coord=(2,1)`・名单 **159→0**・回站原产物格 `(42,25)` 掉血=**0** | ✅ |
| SC6 | 站装饰 HAZARD 格（名单外）掉血须 0＝裁 A 甲案 | 装饰格 `(30,4)`・掉血=**0**・拍=91・名单=159（**须>0⇒非空跑**已核） | ✅ |
| SC7 | magma×产物・掉血∈[4,7]（裁 E 互斥带）＋窗内主题确有结算 | 跳 floor=8・主题=`magma`・站 `(26,14)`・窗=3.033 仿真秒=91 拍・**掉血=6**・名单=9・**窗内主题结算=true（戳 1207 ＞ 窗首拍 1123）**・🔴 非正典组面 | ✅ |

- **restore 收口**（主窗裁③ 甲案）＝`抬值=20・还原 hp=3/max_hp=3/shield=0・autopilot=true・物理拍进程已还=true・**restore已核=true**`（行枚恰 1・照 `:3888-3890` 那组在册形制）。SC 行内明写抬值与 restore 已核 ⇒ 三候裁③ 照落。
- **裁 E 互斥的腿侧对账**（⛔ 只看探针自报・照 `_tools/spr51_break/SPR51B__live_leg.sh` 在册教训「收口判定＝腿侧解析红枚为准」）＝以 SC7 入口行 227／明细行 247 切窗：窗**之前** `break-haz tick`＝**14**（>0 ⇒ SC3 量到真伤・非空跑）・窗**之内** `break-haz tick`＝**0**（裁 E 全吞 ⇒ 互斥成立）・窗**之内** `magma tick`＝**6**（>0 ⇒ 主题真结算 ⇒ 「互斥」结论非空）。
- **SC1 四件的几何不相交性**（跑前推演・跑后证实）＝焦点 `(22,14)`・ARENA 44×28 ⇒ 四件分别落 带（9）／双（18）／缘（132）／环（48）・焦点处两两不相交 ⇒ Δ 可逐件独立点数。`prism_warden|2` 改后=VOID 非 HAZARD ⇒ 不入名单（名单停在 159）・但其 Δ安全格数 仍==48。
- **裁 C 首跳宽限在本腿不生效**（如实・⛔ 当已触发报）＝`名单起拍=606・窗首拍=683・首跳距名单起=77 拍` ≫ 宽限 8 拍 ⇒ 该闸在 smoke 与 ts=1.0 两条钟下**都不触发**＝防御性闸。

## 三・回归腿实测（标准 ENVBASE・TAG=r2・同一终面）

raw log `SPR51BU__regB_r2.log` ＝ **`beb1a42a`**／108,036 B／LF905・rc=0・driver `SPR51BU__regB_r2.driver.txt` `66caa17d`／6,000 B／LF47・**红项 FAIL=0**。

| 实施单 §三 期望② | 实测 | 判 |
|---|---|---|
| E1 指纹 `a67ff557` 不漂 | `E1=a67ff557`・**漂=0**・seed 钉住 2 枚 | ✅ |
| `problems=0` | `problems 行枚=1`・逐字 `[SMOKE] validate problems=0` | ✅ |
| `^[ERR]=0` | `^[ERR]=0`・含 `[ERR]` 枚=0 | ✅ |
| `ok=false=0` | `ok=false` 枚=0・`判=红` 0・`红=非零` 0・`红条非零` 0 | ✅ |
| 九段 checked==declared | 九段自证 **rc=0**・` done ` 行枚=**9**（⛔ +ACT） | ✅ |
| `[SMOKE-DIE]` 19/19 | `[SMOKE-DIE] done checked=19 declared=19 failed=0 ids=19` | ✅ |
| ATTACH `png=99` | P4 行含 `png=99` 枚=1・`remains=3` 命中 1 | ✅ |
| ACT 行枚=0 | `SMOKE-ACT-TRIG` 枚=**0**（⛔ 给该开关） | ✅ |
| 编译族皆 0 | SCRIPT ERROR／Parse／Compile／Identifier not found／UNEXECUTED 皆 **0** | ✅ |
| 既有 `[SMOKE-BREAK]` 四拍行字段一字不增不减 | 见 §四（静态逐字节证） | ✅ |

- **零污染四枚（T022 专属・比母本 `gate_ogre.sh` 更严・只加不减）**＝`[SMOKE-BREAK-USE]` **0**・`[SMOKE-BREAK] 拍=` **0**・`[SMOKE] break-haz tick` **0**・`[SMOKE] magma tick` **0**。基准面已现读坐实（`_tools/s51_ogre/logs/SPR51OG__fullr1.log` `9b841b40`／LF1067・跑在**改前** `8d528c5a` 上）这四枚皆 0 ⇒ 本腿任一非 0 即「我的改点污染了旧腿」⇒ 停报。**实测皆 0** ⇒ 票面 §五:66「一字两用会污染旧腿判据」的反证成立。
- **多重集对照**（⛔ 整件逐行＝在册假红 73.4%／72.9%・照 S51-2 §一 补正）＝`leg_line_cmp.py`（`eec404dd`・⛔ 本窗动它・只运行）对 `SPR51OG__fullr1.log` vs 本腿・`--e1 a67ff557` ⇒ **rc=0**（覆盖族=2・硬门不等=**0**・`LLC|VERDICT|合`）・对照件 `SPR51BU__cmpB_r2.txt` `0795bc26`／1,531 B／LF12。
- **真档零污染**＝`C:/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1` 新于起程文件 **0** 枚（沙箱 APPDATA 有效）・沙箱条目 2。
- `^ERROR=1` 枚・逐条归因＝`:904 ERROR: 1 resources still in use at exit (run with --verbose for details).`＝**在册既有项**（T024 交付 §三 已记同形・⛔ 本票所能解释范围外即停报・此处无新项）。`^WARNING=10` 枚＝族抖（`[S47-XICON-FALLBACK]` 等）・在册已记现象 ⇒ ⛔ 本腿不据 WARNING 下任何断言。
- **两腿同一终面**（⛔ 两腿跑不同面）＝a3 与 r2 的 `PRE|game_main.gd 现面` 皆 `e4e90ee8`／594,895／LF11909。

## 四・四拍留痕「一字不增不减」（静态逐字节证）

`_tools/s51_breakuse/break_fourbeat_check.py`（只读・⛔ 写件 ⛔ 起引擎・行前缀 `BF|`）从 ㊓ 前态与终面各抽出四条 `print("[SMOKE-BREAK]` 完整语句（按括号配平取到语句末）・逐条比 md5-8＋逐字节：

| 拍 | ㊓ 前态 | 终面 | 判定 |
|---|---|---|---|
| 第1拍「拍=落空」 | `:5268` md5 `13d6f2e7` 121 B | `:5326` md5 `13d6f2e7` 121 B | ✅ 逐字节等 |
| 第2拍「拍=预告」 | `:5290` md5 `a4b7c938` 430 B | `:5348` md5 `a4b7c938` 430 B | ✅ 逐字节等 |
| 第3拍「拍=发生」 | `:5307` md5 `4ed118e3` 284 B | `:5367` md5 `4ed118e3` 284 B | ✅ 逐字节等 |
| 第4拍「拍=残留」 | `:5330` md5 `af264b1a` 323 B | `:5390` md5 `af264b1a` 323 B | ✅ 逐字节等 |

⇒ `BF|verdict|四拍语句逐字节不等枚=0（须0）・PRE 面=8d528c5a・CUR 面=e4e90ee8 ⇒ ✅ 一字不变`・rc=0。
动态旁证＝新腿 `[SMOKE-BREAK] 拍=` 行枚 **21**（>0 ⇒ 件确在跑・⛔ 空心）。

## 五・编译相发现：`--check-only --script` 对本项目是**空心尺**

- **发现**＝它不解析 `project.godot` 的 `[autoload]`（`Assets`／`Game`／`Data`／`Dev`／`Validate`）⇒ 任何用到 autoload 的脚本都报 `Identifier not found: <autoload>`。**其 parse 相仍有情报价值**（语法错抓得住）。
- **三枚未动的生产件同形报错**（对照已落盘・⛔ 当我的改点造成的）＝`logs/SPR51BU__chk_ctrl_game_r1.log`・`logs/SPR51BU__chk_ctrl_noload_r1.log`・另有 `SPR51BU__ctrl_boss2_r1.log`／`SPR51BU__ctrl_door_r1.log`／`SPR51BU__ctrl_secret_wall_r1.log`。
- **替代法**＝最便宜的验法＝真起引擎 2 帧（`chk_boot.sh`・`--quit-after 2`・⛔ 跑局・⛔ SMOKE）。终面 bootchk **TAG=r5**・rc=0・log `SPR51BU__bootchk_r5.log` `0ae8a72d`／571 B／LF8・`SCRIPTERROR=0・ParseError=0・CompileError=0・FailedToLoad=0・IdentifierNotFound=0・^[ERR]=0`・真档 0 枚。r1–r4 同形皆绿（r3／r4 在中间面・r5 在终面）。

## 六・返工 2／2（额度已用尽）・两次皆**未动任何判据**

**返工 1・新腿 a1 撞死（rc=1・FAIL=21）⇒ 两处修**
- **修①＝`_bu_enter()` 换态即归零 `_bu_qi`**。根因＝`_bu_qi` 是**每态私有**的 staging 索引・⛔ 跨态沿用：SC1 走完 `_bu_qi=4` ⇒ 进态 2 后 `_bu_stage(_BU_WALL_IDS)` 首行 `_bu_qi >= ids.size()`（4>=2）恒真 ⇒ 恒返 0 ⇒ **态 2 永停**⇒ 无 SC2–SC7・无 restore・无 done 行（a1 log `:89` 之后全族静默）。修法＝换态归零；⛔ 改 `_bu_stage` 的返回契约・⛔ 改任何断言。
- **修②＝探针整体推迟到物理拍 ≥600 才动手**。根因＝SC0 会 `_bu_freeze()`（`autopilot=false`＋`player.set_physics_process(false)`）⇒ `_tick_footsteps()` 不再跑 ⇒ 在册 **S43-AUDIO** 门（要 `walk_ticks>=15`・取样拍 `>=500`）前提不成立 ⇒ 印 `[ERR] s43audio` ＝ **a1 的 `^[ERR]=1`**。实测基准腿（`SPR51OG__fullr1.log :608`）frame=500 时 `walk_ticks=51 moving_ticks=393` ⇒ 速率约 0.1／拍 ⇒ 「冻结推迟到 SC3」（拍 60 前只有约 6 枚）**不够**。
  - 三条被**否**的替代（如实记・⛔ 事后美化）：① 豁免我自己的 `^[ERR]=0` 门——该期望实施单只给**回归腿**・但见红后拆自己的门＝凑绿 ⇒ 否；② 只钉住位置不禁玩家物理进程——game_main 的 `_physics_process` 先于子节点 player 跑 ⇒ `_tick_break_hazard` 会读到**移动后**的位置而非我钉的位置 ⇒ 否；③ 抬 `walk_ticks`／改 S43-AUDIO 的门／改 `player.gd` ⇒ 拆别人的门 ⇒ 否。
  - 落法＝**只推迟自己**（拍 1–600 玩家照常由 autopilot 走动 ⇒ S43-AUDIO 在拍 500 取样时读到的是它自己的真读数）；600＝500＋100 拍裕度；SC0 入口行加**自证字段** `冻结前 walk_ticks=%d moving_ticks=%d`（a3 实测 **242／543** ⇒ 门必过）。**实测 a3 `[ERR] s43audio` 0 枚・S43-AUDIO `done checked=9 declared=9 failed=0`。**
  - ⚠ 这是一条**披露过的跨探针依赖**（我的探针依赖别人的门不被我拆）⇒ 记为设计事实・候主窗裁是否要把它写成在册约束。
- **返工 1 的结果**＝a2（TAG=a2・log `bd414782`／48,344 B／LF807・rc=0・FAIL=0・done 7/7/0・七枚 SC 皆 ok=true）——**但 a2 跑在中间面 `6b7a30c0`**，不是终面。

**返工 2・终面重钉（a3／r2）**
- 触发＝交件前做了**三处纯注释／打印串**修正（§八・§七 ⚑④）⇒ 面从 `6b7a30c0` 变 `e4e90ee8`。
- ⛔ 让「交付面 ≠ 受测面」交件（主窗独验会跑在另一面上）⇒ 两腿**换 TAG 重起**（a3／r2）跑在终面 ⇒ 皆 rc=0・FAIL=0・**判据与 a2／r1 逐项同**（done 7/7/0・七枚 SC 全 ok=true・裁E 14／0／6・四拍 21・restore 已核・E1 `a67ff557` 漂 0・九段 rc=0・零污染四枚 0・多重集 rc=0）。
- ⛔ 回改旧 log（a1／a2／r1 原样在盘）・旧 driver 内那句「须＝交件面 `50ec96d1`／592886／11891」是**中间面**字样 ⇒ 两腿脚本内该字面已就地改正为终面 `e4e90ee8`／594895／11909（**工具侧・⛔ 动 `game_main.gd` 面**・故不需第三次跑腿）。
- ⚠ 两腿脚本 `引擎趟数` 行原写死「起窗 1 趟・返工 0」**系错**（实花 10 趟引擎・返工 2／2）⇒ 已就地改正为如实账；旧 log 内那行 ⛔ 回改・权威计数＝本 §六 与本行。

## 七・候裁项（如实・⛔ 自裁・⛔ 自宣通过）

- **⚑① 冻结表 FAILED=1（实施单 §二「预计不动」**已被授权改点本身证伪**）**。`production/sprint-21/SPR21-FROZEN.md5` 表面**前后同 `60f17bbb`**（⛔ 我刷表・⛔ 我改表载值）・但表 `:18` 载 `8d528c5a… *scripts/game_main.gd` ⇒ 本票授权改点必使其 FAILED：**OK 39→38・FAILED 0→1・FAILED 清单恰 `scripts/game_main.gd`**。母本 `gate_ogre.sh` 要求 FAILED=0 ⇒ 两腿皆**加强**断言为「表面仍 `60f17bbb` ∧ FAILED **恰为** `scripts/game_main.gd`」（⛔ 凑绿方向＝只加不减）。**候主窗裁**：刷表载值至终面 `e4e90ee8`，或另立处置。
- **⚑② SC7 是「非正典组面」（主窗裁① 已准・此处复述事实）**。主题代数＝`Data.theme_for_floor(n)`（`data.gd:751-756`）：`if n < 4: return {}`・`key = 4 + ((n-4) % 8)`・key 8＝岩浆灼烧／magma・key 11＝藤蔓阻挡／vines；**所有 boss 层谓词都蕴含 `(n-4)%8==7` ⇒ 每个 boss 层恒 vines**；magma ⇒ n∈{8,16,24,32}・**永不是 boss 层** ⇒ 「magma×破坏产物」在**真局跑不到**。SC7 走 `_smoke_controller_jump(8,"boss")`＋直调 `arena_event(...)` 取得该组合 ⇒ log 与断言行内**明写 `🔴 非正典组面`**（⛔ 当正典事实报）。「裁 E 互斥分支真局跑不到」记为**设计事实**。
- **⚑③ 裁 E「同拍互斥」读作「同周期内」**（主窗裁② 已认）＝30 拍窗口内主题结算过 ⇒ 破坏跳跳过。物理拍戳打在 `_tick_floor_theme()` 的 toxic／magma 两臂内（⛔ 打在 `_theme_damage_tick()` 体内）；⛔ 新计时体系／⛔ 新存档字段（SC7 的非空跑闸只用在册现成戳 `_break_theme_frame` vs `_bu_win_f0`）。
- **⚑④ 站桩窗「3.0s＝180 拍」的口径偏差（票面 §二 建议带 vs smoke 实况）**。票面那句假设 ts=1.0；但 `game_main.gd:209` 处 `Engine.time_scale = 2.0 if _smoke else 1.0` ⇒ smoke 下仿真秒／拍 ≈0.033278 ⇒ 0.5 仿真秒周期 ≈ **15–16 物理拍**（非 30）。落法＝站桩窗按**累计 `delta` 的 3.0 仿真秒**量（镜像 magma 臂形制・⛔ 切 `Game.FIXED_DT`・主窗已明禁）⇒ 实测 **91 拍／3.033 仿真秒**・掉血 **6**・落进 [4,7]；**跳数在两条钟下相同**（周期同为 0.5 仿真秒）⇒ 期望带不变。
- **⚑⑤ SC2 的「pierce 落门口豁口⇒未受核」推演被实测证伪**。我跑前推演 `prism_warden|1`（pierce）三格 `(21,27),(22,27),(23,27)` 恰落南门豁口区 ⇒ 应报未受核。**实测两件皆可触**（Δ3==真墙3・可触件=2・未受核件=0）⇒ 该分支在本房**没走到**（豁口为何没切到那三格・本窗**未坐实** ⇒ ⛔ 当已解释报）。未受核分支仍在册（⛔ 删＝拿掉裁 F 的出口）・已在终面注释内记此实测更正。
- **⚑⑥ 新腿 ENV 分账（⛔ 一概而论・逐枚写明理由）**＝须 `SMOKE_ARENA=1`（否则 `_arena_probe_on()` 不成立 ⇒ `_arena_ev["before"]` 恒空 ⇒ SC2 两条 wall 件全未受核 ⇒ 必红；且四拍留痕不印 ⇒ 「字段一字不增不减」在新腿无可读对象）・须 `SMOKE_MAGMA_PROBE=1`（否则 `_theme_damage_tick()` 走 `take_damage` 被 `:361` 无敌吞 ⇒ SC7 量到 0＝假红）・**SC1 不依赖 `SMOKE_ARENA`**・⛔ `SMOKE_ACT_TRIG`。
- **⚑⑦ 新腿故意不给 `SMOKE_META_FINGERPRINT` ⇒ 不主张 E1**。理由＝`_build_arena()` 的装饰撒点 consumes `Game.rng`・新腿跳 floor 8 重建 ⇒ E1 必漂・主张它无意义。**E1 不变性（`a67ff557`）只由回归腿主张**＝实施单 §三 的分账。实测新腿 `[SMOKE-META] fingerprint` 行枚=**0**（如实报「未主张」）・回归腿 `a67ff557`・漂=**0**。
- **⚑⑧ `_tools/` 在 `res://` 下的边车副作用（T024 裁③ 同类）在本票未复现**。`_tools/s51_breakuse/` 全目录清单已现读・**无 `.import` 边车**・`find _tools -name '*.import' -newermt '2026-12-19 14:30'` **0 枚**；㊓ 前态快照 `_tools/s51_breakuse/pre/game_main_PRE.txt` 是 `.txt`（非导入资源型）。

## 八・在册未修项（⛔ 本窗无额度再动面・如实报＋给正确锚）

终面探针块内仍有 **3 处 ㊓ 面行号指针已漂**（皆注释／打印串・**零行为影响**・两腿绿跑即证）：

| 指针 | 出现处（终面） | 现指什么 | 正确锚（终面） |
|---|---|---|---|
| `:5264` | `:4430`（E5 注释）・`:5802`（探针注释） | `clamp_to_arena` 的 `return Vector2(` | `var focus := Vector2i(floori(...))` 现 **`:5322`**（㊓ 面确为 `:5264` ⇒ 漂 +58） |
| `:5534-5541` | `:4430`（E5 注释・「两层皆 origin 无偏移」） | `_arena_cell_name()` 的 match 臂 | `_floor_layer`／`_wall_layer` 创建块现 **`:6182-6189`**（㊓ 面确为 `:5534-5541` ⇒ 漂 +648） |
| `:5872` | `:6051`（注释）・**`:6057`（打印串 ⇒ 会进 log）** | `入口 已进 Boss 房` 那行 print | SC5b 的清空点＝`_build_arena()` 的 `_arena_ev = {}`＋`_break_haz.clear()` 现 **`:6144-6145`**（经重建房调用） |

- 探针块头 `:5564-5566` 的「行号纪律」披露块已就地改正为终面口径（`改前 LF=11261・改后 LF=11909（+648 行）・含 SC7 非空跑闸 6 行＋SC2 裁F 实测更正 3 行`・漂移区间 `+612〜+648`）。
- **为何不在码内改**＝任何编辑都会改面 md5 ⇒ 交付面 ≠ 受测面（§六 返工 2 正是为消这个才重跑）；而返工额度 **2／2 已用尽** ⇒ ⛔ 第三次动面。**候主窗裁**：(a) 照收＋把上表当在册更正记录；或 (b) 另立一票改这 3 处（纯注释／打印串 ⇒ 行为不变・但需再跑两腿重钉面）。
- 其余指针经核**正确**：`:5394`（`_arena_ev = {}`・SC5a 注释）・`:5387-5388`（`opened` 计数＝生产侧 `可走变化=` 同源）・`:209`／`:578-580`／`:602`／`:3886-3890`／`:751`／`:512`／`:608`（披露块已声明的在册锚）。

## 九・新发现：smoke 腿**运行间方差**（⛔ 我的改点造成・解释在册假红率）

a2 与 a3（同一判据・仅注释差）raw log 逐行对照 ⇒ **1,049 行不等**・但差异**全部落在探针启动（拍 600）之前的自由行动段**：

- 探针族 `[SMOKE-BREAK-USE]` 内只有 **2 行**变：① `入口` 行的玩家位置 `floori=(29,4)`→`(16,8)` 与 `walk_ticks=190`→`242`（两跑皆 `等=true`・双算法互证仍过）；② `SC6 明细` 的装饰格 `(25,4)`→`(30,4)`（取样用 `Game.rng`・其状态受前段战斗消耗）。
- **七条 SC 断言的 measured 值逐项同**（SC1 的 9／18／132／48・名单 159・SC3／SC7 掉血 6・裁E 14／0／6・四拍 21）⇒ 判据对这一方差**稳健**。
- 回归腿 r1 vs r2 同形：`[SMOKE-META] fingerprint` 族与 `[SMOKE-ATTACH]` 族**逐字节全等**（不等枚 0・ATT 逐行位置不等 0）；只有 2 段 ` done ` 行变（`S43-AUDIO` 的 `walk_sec/frame/walk_ticks` 遥测・`RESIDUE` 的 rng state 哈希）・两跑皆 `checked==declared failed=0`。
- **⇒ 这条方差正是「整件逐行对照假红 73.4%／72.9%」的机制解释**（在册 S51-2 §一 那句的成因）：`SMOKE_SEED=12345` 钉住的是 `Game.rng` 序列・**不是** autopilot 战斗与相机/寻路的实时分支 ⇒ 自由行动段本就不可逐字节复现。**多重集尺（只比 FP／ATT 两族）是对的仪器**・⛔ 退回逐行。
- ⚠ 分账如实：这是**在册既有现象**（改前基准腿同形・T024 已撞过）・**非本票引入**；本票只是把它第一次量清（a2 vs a3 同判据对照）。

## 十・上一手（T024 交付）的一处更正

T024 交付 `SPR51_交付_ogre_skill替换进仓_编程侧_v1.md` §八 写过「T022 等主窗点单再动」——**该句与实况不符**：主窗的 T022 起工令与三候裁两电**已在盘**・本窗是照令施工的（本件即其交付）。⛔ 回改旧文（铁律③ append-only）⇒ 以本件为准。

## 十一・额度台账（额度⑲：起窗 1 趟／返工 2 次）

| 趟 | TAG | 形制 | 面 | 结果 |
|---|---|---|---|---|
| 1–4 | bootchk r1–r4 | 静态 `--check-only`×2＋真起引擎 2 帧×4 | 中间面 | 皆 rc=0（r3／r4 在 `6b7a30c0`） |
| 5 | bootchk r5 | 真起引擎 2 帧 | **终面 `e4e90ee8`** | rc=0・编译族皆 0 |
| 6 | legA **a1** | 新腿 9000 帧 | `50ec96d1` | **rc=1・FAIL=21**（态2 永停＋`[ERR] s43audio`）⇒ 返工 1 |
| 7 | legA **a2** | 新腿 9000 帧 | `6b7a30c0` | rc=0・FAIL=0（修①②后首绿） |
| 8 | legB **r1** | 回归腿 9000 帧 | `6b7a30c0` | rc=0・FAIL=0 |
| 9 | legA **a3** | 新腿 9000 帧 | **终面 `e4e90ee8`** | rc=0・FAIL=0 ⇒ 返工 2（重钉面） |
| 10 | legB **r2** | 回归腿 9000 帧 | **终面 `e4e90ee8`** | rc=0・FAIL=0 |

- 另有**非引擎趟**的只读核验（⛔ 计入引擎趟数・如实披露）：`break_fourbeat_check.py`（四拍逐字节・终面重跑 4/4 ✅）・`leg_line_cmp.py`（多重集・r2）・`md5sum -c` 冻结表・`git status --porcelain`・`guard_instance.sh`（随每趟・rc=0×10）。
- **返工 2／2 已用尽** ⇒ 后续若再需动面（含 §八 那 3 处指针）⇒ **须另立一票**或主窗明示追加额度。

## 十二・交件清单（供主窗独验）

| 件 | 面 | 说明 |
|---|---|---|
| `scripts/game_main.gd` | **`e4e90ee8`**／594,895 B／LF11909 | **唯一改点**・porcelain 全仓恰 1 枚 |
| `_tools/s51_breakuse/pre/game_main_PRE.txt` | `8d528c5a`／562,701 B／LF11261 | ㊓ 前态快照（对账基准・⛔ 覆写） |
| `_tools/s51_breakuse/leg_breakuse.sh` | 行前缀 `BUL\|` | 新腿（十节闸・含裁 E 腿侧对账） |
| `_tools/s51_breakuse/leg_regr.sh` | 行前缀 `BUR\|` | 回归腿（母本 `gate_ogre.sh` 形制＋零污染四枚＋多重集对照） |
| `_tools/s51_breakuse/chk_boot.sh` | 行前缀 `BUB\|` | 编译相替代（空心尺的解法・2 帧引导） |
| `_tools/s51_breakuse/break_fourbeat_check.py` | 行前缀 `BF\|` | 四拍逐字节静态证（只读） |
| `logs/SPR51BU__legA_a3.log`／`.driver.txt` | `f3cbc1fe`／61,298 B／LF1060・`56ce160e`／6,713 B／LF63 | **交件腿 raw log** |
| `logs/SPR51BU__regB_r2.log`／`.driver.txt`／`cmpB_r2.txt` | `beb1a42a`／108,036 B／LF905・`66caa17d`／6,000 B／LF47・`0795bc26`／1,531 B／LF12 | **交件腿 raw log＋对照件** |
| `logs/SPR51BU__bootchk_r5.log`／`.driver.txt` | `0ae8a72d`／571 B／LF8 | 终面编译相 |
| `logs/SPR51BU__legA_a1.*`／`legA_a2.*`／`regB_r1.*`／`bootchk_r1–r4.*`／`chk_ctrl_*`／`ctrl_*` | 原样在盘 | 返工与对照证据・⛔ 回改 |

⇒ **候主窗独验 → 判收 → 主窗刷冻结表＋commit＋push**（起工令原文「⛔ 刷冻结表／commit／push（我十四取）」）。本窗 ⛔ 自宣通过。

**收口面复核（写成本件之后・⛔ 回改上表）**：`git status --porcelain` 全仓 ＝ **2** 枚＝`M scripts/game_main.gd` ＋ `?? production/sprint-51/SPR51_交付_C1破坏产物代价_编程侧_v1.md`（本件自身・未跟踪）；`scripts/` 仍 **1**・`resources/` 仍 **0**；HEAD 仍 **`af85725`**；冻结表表面仍 **`60f17bbb`**・OK=**38**・FAILED=**1**。⇒ 页首「全仓 1 枚」是**两腿跑毕那一刻**的读数（腿内文断言的就是它・`a3`／`r2` 两份 driver 皆记 1）；本件落盘后自然变 2 枚 ⇒ 如实记・⛔ 当漂报。本件面＝**`1866b31f`**／26,668 B／LF177（**加此段后会变** ⇒ 权威面以主窗现读为准・此处只记落盘时读数）。