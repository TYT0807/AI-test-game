# SPR100・简报・票3 真窗重拍 hurt／dash 画面证（事件驱动抓帧）・v1（编程侧・12-27）

- 令源＝`SPR100_主理人令_票3_真窗重拍hurt_dash事件驱动_编程侧_v1.md`（12 行・只读引用）＋票2 判收 §六-6（`SPR100_主理人核验_票2判收_受击冲刺抢占与冻结五十六取_v1.md`）。
- **一句话**：**画面证到手了**——真窗一趟（`21:53:42`→`21:54:00`・wall **18s**・起窗 **1 枚**）落 **12 张 1280×720 实拍**（6 张 `fam=hurt` ＋ 6 张 `fam=dash`・4 条被采纳的沿**全 `swing=true`**・md5 **12/12 互异**・`IHDR==申报==期望` 三角闭合），其中 **8 张的 `saved anim=` 仍是 `hurt_*`／`dash_*`**（另 4 张因冲刷晚 +2/+3/+18 拍・动画已切到 `attack_*`＝事件驱动的固有代价・见 §三丙）；交件面＝**`player.gd=ce06a42c`／`game_main.gd=1c6a8da3`・纯增 109 行・删 0 行**（`git diff --numstat HEAD` 现读）；零影响回归＝S100E **两趟俱绿・硬红枚=0**（E1 `a67ff557` 不漂・开关未置时 `[SMOKE-ANIM-SHOT]` 全族 **0 行**・休眠正证 `ANIM-PLAY=34／edge=0`・像素闸阴性对照**强形** `edge=76／saved=0／px rc=1`＝钩子真开了火却一张没落・闸确实报红）・**12 张图与交件面同面**（两趟真窗 `起程钉` 皆 `game_main=1c6a8da3`・现读）；**两趟真窗的 driver 原判俱是红**（§四・⛔ 藏红）：一趟是审计件假红（已自纠＋引擎外复算转绿）、一趟是真缺 dash（该局 t=14.9 就死）。⛔ 自宣通过・判收在主窗。
- 额度⑲＝起窗上限 2：**已耗 2/2**（launch#1 21:53＝12 图・launch#2 21:57＝6 图 hurt-only）。本简报那份绿件（`S100D|VERDICT|绿・硬红枚=0`）出自 **21:59:59 的审计趟＝起窗 0・不进引擎**（只重算 log＋图），⛔ 读成"又拍了一次窗"；返工额度 **0/2 未动**（没有第三次窗可拍）。

## 一・实现（事件驱动抓帧・两文件・俱纯增）

| 落点 | 行（现读面） | 内容 | 令面对应 |
|---|---|---|---|
| 沿戳门 | `player.gd:105` | `_anim_shot_gate := OS.get_environment("SMOKE") != "" and OS.get_environment("SMOKE_SHOT_ON_ANIM") != ""`＝**双门**・⛔ 非 SMOKE 生效 | 「⛔ 非 SMOKE 生效」 |
| 沿戳同拍钉 | `player.gd:868-871` | 紧跟 `[SMOKE-ANIM-PLAY]` 的 `print`（:866）**之后**、同一拍内，把该行字段**原样**钉进 `_anim_shot_edge = {fam, n, anim, t, swing, phys}`（`phys = Engine.get_physics_frames()`）；⛔ 冲刷时回读 `sprite.animation`／`_swing_open()`＝拿判据迁就采样 | 「`[SMOKE-ANIM-PLAY]` 打出 fam∈{…} 的那一拍」 |
| 钩子调用点 | `game_main.gd:750` | 在 `if _smoke:` 块内・∈[`_physics_process`:715, `_process`:755] ⇒ **drive=physics**（⛔ 挂 idle＝沿会被 idle 墙吃掉）・`_as_fams` 空即返＝对在册腿零影响 | 「加一枚 SMOKE 门控抓帧开关」 |
| 沿变＋排程 | `game_main.gd:12049-12085` | `_anim_shot_tick()`：首拍现读 `SMOKE_SHOT_ON_ANIM`（:12051）与 `SMOKE_SHOT_ON_ANIM_MAX`（:12058・缺省 2）・**沿变＝`phys` 换了一拍**・打 `edge seq=… take=… taken=/… queue=`（:12075）・采纳则按 `[0,1,2]` 三档入队并按 due 排序 | 「（或其后 1–2 拍）」 |
| 冲刷（拆出来的一腿） | `game_main.gd:12085`＋`:12089-12108` | 🔴 `_anim_shot_flush()` 挂在 `_anim_shot_tick()` **函数顶层**（:12085・恰 1 tab），⛔ 跟在"沿无效／沿未变／族封顶"三个早退之后——v1 就挂错了・**排好的队一条都没冲**（§四丙）；每拍**最多弹一条**・且须 `Engine.get_physics_frames() > due`＝**画完之后再读**（下界・非恒等）・打 `grab … due= phys= … cur= curframe= swing_now= png=` | 「用既有 save_png 机制落一张定格」 |
| 落盘 | `game_main.gd:12113-12123` | `_anim_shot_png()`：`await RenderingServer.frame_post_draw`（:12114・承在册同族 `_parry_shot_png`＝`game_main.gd:12026`）→ `get_viewport().get_texture().get_image()` → `save_png` → 报 `saved … err= size=WxH anim= frame= hp= -> path`；player/sprite 失效则报 `drop`（:12116） | 「同款 save_png 机制・落仓库内 `.gdignore` 目录」 |
| 卫生 | 图门＝`_tools/spr100/shots/s100d` | 仓库内・`_tools/.gdignore` 在册（闸：图目录在仓库内＝yes・工程根散图＝0・在册仓库外落点新增图＝0） | 「落仓库内 `.gdignore` 目录」 |

## 二・闸（层一静态形证・枚枚现读・非自宣）

| 闸 | got | want |
|---|---|---|
| `git diff --numstat HEAD`（`game_main`／`player`） | 100/0・9/0 | **纯增 109・删 0**（⛔ 改玩法／数值／rng 的形证） |
| gmain env 读点（BASE／MAX×2／DIR） | 4 | 4 |
| player 沿戳门枚／赋值枚／沿戳在 ANIM-PLAY 打印之后 | 1／1／yes | 1／1／yes |
| 抓帧钩子挂物理拍 | physics | physics |
| 冲刷函数存在／冲刷调用挂函数顶层（恰 1 tab） | 1／1 | 1／1 |
| 分辨率默认值现读（＝实拍尺寸基准） | `1280x720` | `1280x720` |
| ⛔ 置顶（工程侧） | 0 | 0 |

## 三・帧清单（12 张・令面验收正身）

- 目录＝`_tools/spr100/shots/s100d.prev-20261227-215553`（⛔ 覆写旧证据＝整搬归档）・log＝`_tools/spr100/logs/s100d_real.log.prev-20261227-215551`（面 `e7309087`）。
- 全部 `err=0`・`size=1280x720`・`png=on`・`drop=0`。`late = phys − due`（下界 +1・审计件登记直方图）。

| 文件 | fam | n | off | seq | 沿 t／anim／swing | late | saved anim | fr | hp | md5 | bytes | colors | luma |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `…_dash_n1_off0_seq1.png` | dash | 1 | 0 | 1 | 8.47／`dash_right`／**true** | +1 | `dash_right` | 1 | 3 | `de84f6ac` | 192907 | 792 | 115.8 |
| `…_dash_n1_off1_seq1.png` | dash | 1 | 1 | 1 | 8.47／`dash_right`／**true** | +1 | `dash_right` | 2 | 3 | `b62ce1b9` | 196914 | 836 | 114.5 |
| `…_dash_n1_off2_seq1.png` | dash | 1 | 2 | 1 | 8.47／`dash_right`／**true** | +2 | `dash_right` | 0 | 3 | `aeb8badd` | **91356** | 574 | **46.2** |
| `…_dash_n2_off0_seq2.png` | dash | 2 | 0 | 2 | 8.50／`dash_right`／**true** | +2 | ⚠ `attack_right` | 0 | 3 | `0c08e84f` | 192259 | 853 | 113.4 |
| `…_dash_n2_off1_seq2.png` | dash | 2 | 1 | 2 | 8.50／`dash_right`／**true** | **+18** | `dash_right` | 1 | 3 | `1268a93c` | 169775 | 707 | 110.3 |
| `…_dash_n2_off2_seq2.png` | dash | 2 | 2 | 2 | 8.50／`dash_right`／**true** | **+18** | ⚠ `attack_right` | 0 | 3 | `118576fa` | 168726 | 723 | 109.9 |
| `…_hurt_n1_off0_seq3.png` | hurt | 1 | 0 | 3 | 23.87／`hurt_up`／**true** | +1 | `hurt_up` | 0 | 2 | `9782503c` | 184361 | 1025 | 111.0 |
| `…_hurt_n1_off1_seq3.png` | hurt | 1 | 1 | 3 | 23.87／`hurt_up`／**true** | +1 | `hurt_up` | 0 | 2 | `522b151b` | 181223 | 1026 | 110.3 |
| `…_hurt_n1_off2_seq3.png` | hurt | 1 | 2 | 3 | 23.87／`hurt_up`／**true** | +2 | `hurt_up` | 0 | 2 | `4b51d41d` | 186757 | 1034 | 109.0 |
| `…_hurt_n2_off0_seq4.png` | hurt | 2 | 0 | 4 | 23.90／`hurt_up`／**true** | +2 | ⚠ `attack_up` | 0 | 2 | `bef83d2d` | 189494 | 1023 | 109.6 |
| `…_hurt_n2_off1_seq4.png` | hurt | 2 | 1 | 4 | 23.90／`hurt_up`／**true** | +3 | `hurt_up` | 0 | 2 | `445e5ecd` | 184246 | 1020 | 108.5 |
| `…_hurt_n2_off2_seq4.png` | hurt | 2 | 2 | 4 | 23.90／`hurt_up`／**true** | +3 | ⚠ `attack_up` | 0 | 2 | `88682f01` | 175011 | 998 | 108.7 |

- **甲（令面验收）**：≥1 帧 hurt（`anim=hurt_*` 且沿 `swing=true`）＝**4 帧**（`9782503c`／`522b151b`／`4b51d41d`／`445e5ecd`）・≥1 帧 dash＝**4 帧**（`de84f6ac`／`b62ce1b9`／`aeb8badd`／`1268a93c`）。4 条被采纳的沿（`take=1`）全部 `swing=true`。
- **乙（数字面）**：`ANIM-PLAY=32 edge=32 grab=12 saved=12 drop=0`・`taken=4 expect_grab=12 actual_grab=12`・`same_beat_groups=0`（⛔ 三档拍同一帧＝S98B 在册病例）・`early_read=0`・`late-hist=[+1:4,+2:4,+3:2,+18:2]`・`fam=hurt offs=[0,1,2]`／`fam=dash offs=[0,1,2]`・`hurt_edge_swing_true=10 dash_edge_swing_true=22`。
- **丙（⛔ 藏起来的语义差）**：`saved anim=` 是**读图那一拍**的 `sprite.animation`，不是沿上的 anim。4 张（⚠ 行）沿是 hurt/dash 而落图时已切到 `attack_*`＝冲刷晚 +2/+3 拍的必然结果；`+18` 那两拍是**升级卡面板弹出把 `_physics_process` 的早退路走满**（弹卡那拍正落在 dash 沿上・见 §五丁）＝冲刷停摆 16 拍后补上。⛔ 拿这 4 张当"hurt/dash 姿势帧"・主窗目视请以**甲行的 8 张**为准。
- **丁（hurt 帧 `frame` 恒 0）**：hurt 槽本局只到 frame 0（`curframe=0`）＝受击姿势是短动画／单帧定格・非采样没拍到；dash 槽拍到 frame 1、2（`de84f6ac`／`b62ce1b9`）＝冲刺确实在逐帧走。

## 四・两趟真窗实况与红账（⛔ 把红说成绿）

| 趟 | 时刻 | env 尾 | wall | edge/grab/saved | join rc | px rc | driver 原判 | 定性 |
|---|---|---|---|---|---|---|---|---|
| launch#1（`real`） | 21:53:42→21:54:00 | `… SMOKE_SHOT_ON_ANIM_DIR=shots/s100d` | **18s** | 32／12／**12** | 0 | **12** | 🔴 红・硬红枚=1 | **审计件假红**：期望尺寸取了 `project.godot` 的 `viewport_width=960x540`（＝`canvas_items` 的**逻辑**分辨率），真窗回的是 OS 窗口 1280×720。图本身全对（§三）。修闸（§六甲）后于 21:59:59 **引擎外复算＝`join rc=0`・`px rc=0`・`VERDICT|绿・硬红枚=0`**。 |
| launch#2（`real`） | 21:57:19→21:57:37 | 同上 | **18s** | 8／6／**6** | 0 | **1** | 🔴 红・硬红枚=1 | **真实结局**：该局 t≈14.9 就死（`playing_false_ticks=1654`）・只出 hurt 无 dash＝px 报 `no dash picture` 是对的。补拍被 `S100D_WMAX=1` 压住・**额度已满＝登记不硬凑**（⛔ 烧第三扇窗）。图存 `shots/s100d.prev-20261227-215927`。 |
| 审计趟（`audit`） | 21:59:59 | ⛔ 不进引擎 | — | 复算 launch#1 | 0 | 0 | 🟢 绿・硬红枚=0 | 本简报的画面证绿件・起窗 **0**（`S100D|REG|审计件自纠趟＝⛔ 不进引擎・起窗 0・⛔ 把本趟读成「又拍了一次窗」`）。 |

- 丙（**产品 bug・已修・这条最值**）：launch#1 之前一趟 `grab=2 / expect=12`——`_anim_shot_flush()` 当时挂在 `_anim_shot_tick()` 三个早退（沿空／沿未变／族封顶）**之后**，队排好了却一条都不冲。修法＝把冲刷拆成独立函数、挂在函数顶层（`game_main.gd:12085`）。修后 `taken=4 expect_grab=12 actual_grab=12`・并新增两枚硬闸（`冲刷调用挂函数顶层（恰 1 tab）=1`・`same_beat_groups=0`）防回潮。
- 丁（H1 数字面两趟）：`hurt=24 swing=true=24`（末 `game_time=25.300`）／`hurt=12・dash=4`（末 `game_time=33.900`）——只证"沿认得出、排程对"・⛔ 当通过率（`S100D|ODDS|…⛔ 拿本数当通过率`）。

## 五・headless 同 env 双跑不重复（在册＋本轮实测）・⛔ 拿钩子开没开当结局对照

主窗点名的疑点：S100E 的 **T2（钩子关）t=21.0／pft=1470** 而 **T3（钩子开）t=70.0／pft=0**・同 env 同 seed・像钩子改了结局。现读全量对照（`pft = playing_false_ticks`・文件名＝**归档后的现名**・⛔ 拿被覆盖的活名当指针）：

| log（现读名） | 趟 | 钩子 | hurt／dash 枚 | 末 game_time | pft |
|---|---|---|---|---|---|
| `s100e_t2.log.prev-20261227-220412` | 21:47 | 关 | 31／0 | 21.000 | 1470 |
| `s100e_t2.log.prev-20261227-214726` | 21:43 | 关 | **20／21** | **51.367** | **559** |
| `s100e_t2.log.prev-20261227-220955` | 22:04 | 关 | **21／13** | 23.067 | — |
| `s100e_t2.log` | 22:09 | 关 | **23／30** | 70.000 | 0 |
| `s100e_t3.log.prev-20261227-220412` | 21:47 | 开 | 0／30 | 70.000 | 0 |
| `s100e_t3.log.prev-20261227-214726` | 21:43 | 开 | **23／0** | **21.567** | **1453** |
| `s100e_t3.log.prev-20261227-220955` | 22:04 | 开 | 16／60（`edge=76`） | 70.000 | 0 |
| `s100e_t3.log` | 22:09 | 开 | **0／0**（`edge=0`） | 70.000 | 0 |
| `s100b_r6real.log`（票2 正锚） | 12-25 | 关 | 20／18 | 41.833 | 245 |
| `s100b_r6real.log.prev-20261227-211202` | 12-27 | 关 | 20／13 | 20.567 | 883 |
| `s100d_real.log.prev-20261227-215551`（launch#1） | 21:53 | 开＋真窗 | 10／22 | 26.567 | 1303 |
| `s100d_real.log.prev-20261227-215924`（launch#2） | 21:57 | 开＋真窗 | 8／0 | 14.867 | 1654 |

- **结论＝疑点不成立**：钩子**关着**的同一 env 同一 seed **四趟**自己就漂成 `31/0・t=21.0・pft=1470`／`20/21・t=51.4・pft=559`／`21/13・t=23.1`／`23/30・t=70.0・pft=0`——**结局、hurt/dash 构成、pft 全在摆**；钩子**开着**的四趟同样从 `0/30` 摆到 `23/0`、`16/60`、`0/0`。**T2↔T3 的差异整个落在同一条方差带里**・既不能证扰动、也不能证不扰动（票2 §四 已把"headless 同码同 env 双跑本身就不重复"记成在册结论・本轮再添 8 个样本）。
- 因此"钩子零影响"的锚**不是**这组对照・而是：① ENVBASE E1 `a67ff557` 不漂（那组 env 是确定性的）・② 开关未置时 `[SMOKE-ANIM-SHOT]` 全族 **0 行**・③ 层一纯增形证（删 0 行）・④ 沿戳只在 `_anim_shot_gate` 为真时赋值・⛔ 写游戏状态（`player.gd:106` 注释即锚）。
- 乙（**在册 §六-3／§六-4 的实证**）：`pft>0` 遍地＝ENVREAL 趟大多在 tick 预算内**先打完结局**（`playing=false` 之后 tick 照走）・⛔ 拿单趟 headless 结局当基准・⛔ 拿 hurt/dash 枚数当通过率。本腿的闸因此全挂在**关系与机制**上（沿↔事件同源同拍・下界・同拍不重・休眠），不挂在结局上。
- 丙（**headless＋DIR 的挂起态**）：T3 里 `edge=76` 却 `saved=0`・盘上 0 张＝`await RenderingServer.frame_post_draw` 在无头下**不返回**・协程永久挂起。⛔ 拿 headless＋DIR 当"能拍"的证据（阴性对照报红正是这条）・真窗趟 `saved=12` 才是窗口模式下 await 正常回来的实证。这条登记为已知形态・⛔ 在生产路径引入 DIR。
- 丁（`+18` 那一档）：seq2 的 off1/off2 晚 18 拍＝弹升级卡面板那拍把 `_physics_process` 顶部早退路走满、冲刷停摆・复算 `late-hist` 与审计件所报**逐档一致**（`[(1,4),(2,4),(3,2),(18,2)]`）＝不是丢档・是延后。
- 戊（**主窗点单后的腿身自纠**）：`run_s100e.sh` 的 T2 休眠正证原来把闸写成 `fam=hurt 枚>=1`——上表说明 hurt/dash 构成是运气・那条闸迟早红在运气上（与 S100D 的 H1 零 hurt halt 同形）。现改判 **`[SMOKE-ANIM-PLAY] fam=` 任意族 >=1 且 `edge=0`**（休眠这条与结局无关）・另加 `S100E|REG|T2 结局类读数（⛔ 不参与判定）` 把 hurt/dash 枚与 `playing_false_ticks` 显式登记・`trip()` 的 READ 行本就带 `[SMOKE-BUDGET]` 尾（含 pft）＝每趟都报・只报不判。**⛔ 这是放宽判据吗**：不是——被摘掉的是一条**与结论无关**的运气项（"有没有 hurt"），保留的是结论项（"有事件・钩子静默"）・且登记行让红绿之外的信息不丢。改后已用现面重跑（§七两趟俱绿）。
- 己（**本腿自己身上的成本通道・登记不修**）：`game_main.gd:12090` 的 `OS.get_environment("SMOKE_SHOT_ON_ANIM_DIR")` 排在 `_as_hot.is_empty()` 早退**之前**＝开关开着时每物理拍一次 env 查表（真窗 60 拍/s）。它 ⛔ 写任何游戏状态・但它是**计时通道**（改每拍耗时 → 改 idle／物理交错 → 改依赖计时的自动驾驶决策）。上面 T3 那趟 `ANIM-PLAY=0` 的异象我 ⛔ 归因到它（§五甲已证同 env 双跑本就漂）・只敢说"这是一条没清零的通道"。修法＝空队先返＋DIR 首拍缓存（一行级）。**本票 ⛔ 动它**：12 张画面证与交件面 `game_main=1c6a8da3` **同面**（两趟真窗的 `起程钉` 皆 `got=1c6a8da3`・现读）是票3 最硬的那块价值・改面就得重拍・而额度⑲ 已 2/2 用满・⛔ 交一份"图是旧面拍的、代码是新面"的件。列 **票4 候选**（连同 §九 的 idle 墙四条）。

## 六・审计件两处自纠（v1 → v2・⛔ 静默放宽・理由与证据同印在件上）

- **甲・尺寸基准**（`_mk_s100d_px.py`・`383a6bbf` → `dd5d8178`）：期望尺寸原取 `project.godot` 的 `window/size/viewport_width|height`（960×540）——那是 `stretch/mode="canvas_items"` 的**逻辑**分辨率；生效值在 `game_state.gd:100` 的 `DEFAULT_SETTINGS."resolution"="1280x720"`・由 `_apply_window_settings()`（`game_state.gd:1385-1403`・`headless` 直接跳过）设 OS 窗口。现改为**从代码现读**＋把出处当第 5 参传进 `px` 打印（⛔ 拿图自己当基准＝空心锚）・并加 **`IHDR == 申报 size == 期望`** 三角闭合（`saved size=` 是引擎自报・单看它＝print 即事实・G2 在册形）。这一改把 launch#1 的 12 枚假红清成了 0・**没有删任何检查**。
- **乙・`phys == due+1` 恒等 → 下界**：v1 判恒等・于是一条合法的 +2（顿帧／非 playing 那拍走不到钩子・冲刷自然延后）被判成 `early read`＝**假红**（假红比假绿更贵：它会让腿去改采样口径）。现判**下界**（`phys < due+1` 才红）＋把 `phys-due` **直方图登记**出来（§五丁即靠它定位 +18），同时把**同拍重复**升为硬闸（`same_beat_groups` 须 0・两条 grab 落同一 phys＝三档其实同一帧＝S98B 在册病例形）。
- 丙（**本腿件自纠・同一类假红**）：`run_s100e.sh` 的"T3 盘上图未混进真窗证据目录"原拿 `s100d_shot_count.txt` 的**历次申报枚**（12）当基准——真窗证据每轮整搬成 `.prev-<stamp>`（⛔ 覆写旧证据）・活目录归零・旧锚会把干净的 T3 判成混入。现取 **T3 起跑前现读的活枚**（`SDL0`）为基准・旧申报只登记不参与判定。
- 丁（闸的**阴性对照**）：像素闸不是空心绿——headless＋DIR 一趟它确实报红（`S100E|CHK|T3 像素闸在 headless 下确实报红・got=yes`・`RED|no saved rows in real trip`）。

## 七・附证腿 S100E（零影响回归・三趟全 headless・起窗 0・🟢 绿）

**两趟俱绿・俱钉交件面**（`起程钉` 两趟皆 `player=ce06a42c／game_main=1c6a8da3／project.godot=eed0440a／v2=c91e3ea4／guard=51cb89e3`・跑后未漂）：

| 趟 | env | 关键读数 | 判定 |
|---|---|---|---|
| T1 ENVBASE | `SMOKE=1 …SMOKE_META_FINGERPRINT=1 …SMOKE_DIE=1 RULER=9000 TBUD=1500` | `E1=a67ff557・须=a67ff557`・`problems=0`・三族 `0/0/0`・**`[SMOKE-ANIM-SHOT]` 全族=0**・盘上 0 | 🟢 钩子对 ENVBASE 零影响（开关未置＝⛔ 打一行） |
| T2 ENVREAL（⛔ 抓帧开关） | `SMOKE=1 SMOKE_SEED=12345 SMOKE_JUMP_FLOOR=4 SMOKE_TICK_BUDGET=2100 SMOKE_CAMPAIGN_REAL=1 SMOKE_STANCE=1` | 22:04 趟 `ANIM-PLAY=34（hurt=21・dash=13）`／22:09 趟 `ANIM-PLAY=53（hurt=23・dash=30）`・两趟 `edge=0`・`saved=0`・`problems=0`・三族 0 | 🟢 **休眠正证**＝同 env 有事件、无钩子输出＝门真的在门后面 |
| T3 ENVREAL＋开关＋DIR（无头） | 同上＋`SMOKE_SHOT_ON_ANIM=hurt,dash SMOKE_SHOT_ON_ANIM_MAX=2 SMOKE_SHOT_ON_ANIM_DIR=shots/s100e` | **强形（22:04・件面 `e67b3e6f`）**：`edge=76`・`saved=0`・盘上 0・px `rc=1`<br>弱形（22:09・件面 `f7809689`）：`ANIM-PLAY=0・edge=0`・px `rc=1` | 🟢 **阴性对照**＝红即绿。**以强形为准**：钩子真开了火（76 条沿）・一张都没落・闸报了红——这才排掉"闸只是没东西可判"。弱形那趟本局一个事件都没产（§五的方差）・其红只证"空输入也报红"・⛔ 拿它替代强形 |
| 收尾 | — | 跑后 `player=ce06a42c`／`game_main=1c6a8da3` 未漂・两趟 `VERDICT|绿・硬红枚=0` | 🟢 |

- 注甲：⛔ 拿 **21:47** 那次绿件给交件面背书——它跑在 `game_main=ab121ad7`（§四丙那次冲刷早退 bug 修复**之前**）・已用现面重跑覆盖（旧 log 整搬 `.prev-20261227-214726`）。
- 注乙：22:09 趟是 §五戊那条闸身自纠（T2 不再吃 hurt 枚）后的重跑・件面 `f7809689`；22:04 趟件面 `e67b3e6f`。两趟的**引擎侧结论一致**（E1 不漂・休眠・阴性对照红）・差别只在 T3 那趟恰好没事件。
- 注丙：`trip()` 的 READ 行自带 `[SMOKE-BUDGET]` 尾（含 `playing_false_ticks`）・即 §五 那张对照表的来源・每趟都报、只报不判。

## 八・目视件（主窗 Read 用）

- `_tools/spr100/out/s100d_grid.png`＝12 格缩略（1680×756・面 `45fc5762`）。
- `_tools/spr100/out/s100d_grid_zoom.png`＝2 列放大（1280×2256・面 `12277cd4`・本轮新出）。
- 本腿自视记录（⛔ 代替主窗判收）：hurt 帧见主角位上**红框受击闪**＋左上血条 `生命 2/3`（`522b151b`）；dash 帧见底部**「冲刺闪避」**提示与左侧**残影拖尾**（`1268a93c`）；两帧 HUD 齐全（`巨岩虫之王` 血条・`第 4 层·精英`・击杀数・过载冷却）。⚠ `aeb8badd`（dash n1 off2・91KB・luma 46.2）画面上叠着**升级卡三选一面板**（悬铃调音／炽燃轨／护盾发生器）＝弹卡正落在该沿上・⛔ 当纯 dash 姿势帧。

## 九・令面偏差（现读）・请主窗知情

- 令面 env 括注写「`campaign_real`＋**`SMOKE_DEATH=1`** 那组」，但同句要求「用同 env **能产出 `fam=hurt` 行**的趟」——现读：票2 正锚趟 `s100b_r6real` 的 env（`run_s100b.sh:35`）**没带** `SMOKE_DEATH`；`SMOKE_DEATH=1` 属 ENVBASE 那组・`max_hp=1` 直接走 `_die` 不产 hurt。本腿取后半句＝**r6real 原 env**（＋`SMOKE_STANCE=1`・TBUD 1500→**2100** 以覆盖 hurt 首枚 t≈18–31）。
- 实证＝**H2 登记趟**（两趟俱 `SMOKE_DEATH=1`）：`ANIM-PLAY=0 edge=0`・末 `game_time=2.833`・`pft=2015`＝那一支**产不出画面证**（面 `e43e6350`／`4264dac2`・driver 标 `S100D|REG|h2 登记趟・⛔ 判红＝本趟只为钉 env 括注那一支的去向`）。
- TBUD 与 idle 尺：真窗 ratio=**1.000**（`idle 2069／phys 2100`・`18s`）・headless ratio≈**2.28–2.39**・故 headless 趟的 idle 尺须 ≥4810・本腿取 **9000**（⛔ 沿用真窗收据的 2600＝在 t≈35 截断・hurt 还没首枚＝H1 零 hurt 的旧根因）。

## 十・交件面与卫生

| 件 | 面 | 备注 |
|---|---|---|
| `scripts/player.gd` | `ce06a42c` | e8c9fb01 → ce06a42c・**+9/−0** |
| `scripts/game_main.gd` | `1c6a8da3` | 387ec15d → …→ 1c6a8da3・**+100/−0**（中间面 `02aebf2e`／`ab121ad7` 见 §四丙・⛔ 拿中间面的绿背书） |
| `project.godot` | `eed0440a` | **未动**（⛔ 动窗口设置） |
| `_tools/spr100/run_s100d.sh` | `a5ae86b9` | 真窗腿（层一形证→层二 headless→层三真窗→审计件→目视件） |
| `_tools/spr100/run_s100e.sh` | `f7809689` | 附证腿（§六丙活基准＋§五戊闸身两度自纠后・22:09 绿件；22:04 强形 T3 那趟件面 `e67b3e6f`・更早 `e5e14f65` 跑在旧面・⛔ 背书） |
| `_tools/spr100/_mk_s100d_px.py` | `dd5d8178` | 审计件（join／px／grid・§六甲乙自纠后） |

- ⛔ `commit`／`push`／刷冻——**一律未动**（冻结表五十六取 `dcafaf6b` 保持主理人所刷）。`git status --porcelain` 现读＝**3 行**：`M scripts/game_main.gd`・`M scripts/player.gd`・`?? production/sprint-52/SPR100_简报_票3_…_v1.md`（本简报）；`_tools/` 整目录在 `.gitignore:6` 在册＝腿件与证据不入 tracked（⛔ 为交件偷偷改忽略规则）。
- 落盘全在仓库内 `_tools/spr100/{logs,shots,out}`（`_tools/.gdignore` 在册）・工程根散图 0・在册仓库外落点新增图 0・沙箱 APPDATA・每趟先过单实例 guard・⛔ 置顶・跑完即退・⛔ 覆写旧证据（今日 21:xx 起 `.prev-<stamp>` 归档 **logs 77 件／shots 2 目录**）。
- 判定锚一律 ASCII（G6）・⛔ 自宣通过。

## 十一・待主窗

1. **判收**：画面证（§三 12 张・甲行 8 张为姿势正身）＋零影响回归（§七绿件）＋两趟真窗红账（§四）是否够抵票1 令面② 欠的"真窗画面证"。
2. **§六-2／§六-4 的正典登记**（STANCE 探针短窗记账一句・结局类指标不可比一句・票1 §五丙「控制器吃 idle 帧」那句更正）在主理人侧・本腿 ⛔ 动正典。
3. **票4 候选**（本轮**未动**）：① idle 墙四条（§六-3 令面明写不在票3 做）；② §五己 那条每拍 env 查表（空队先返＋DIR 首拍缓存）・⛔ 本票动它＝换面后 12 张画面证与交件面脱钩；③ §五丙 的 headless＋DIR 协程永久挂起（若日后要让无头也能出图・需换成不 await 的取像路径或加超时）。
4. 若要**补齐"一趟同帧两族齐"**：额度⑲ 已 2/2 用满・需主窗**另授权一扇窗**（本腿 ⛔ 自行加额）。
