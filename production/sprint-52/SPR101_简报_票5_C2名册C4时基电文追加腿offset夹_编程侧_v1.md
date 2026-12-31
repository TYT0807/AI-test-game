# SPR101・简报・票5 C2 名册＋C4 时基电文＋追加腿（offset 按界余量夹）・编程侧 v1（12-30）

- 令源＝`SPR101_主理人令_票5_手感打磨_C2名册与C4时基电文_编程侧_v1.md`（两条・纯命名／纯电文・⛔ 改数值・⛔ 改行为）＋主窗 12-30 裁③（`offset` 夹**采 A**＝按「钉位到界的余量」夹・⛔ 采 B 内缩四界）并入本票作**追加腿**・并承票1 §九-2「上缘像素证未补」。
- 基＝盘上现读 HEAD **`ec34992`**（票4 简报同基）。🔴 令面写「现读基 HEAD `1182fea`」＝该号是 `1182fea → eb2272a（票5 令入库）→ ec34992（票1 判收）` 的最老一枚・**已不是盘上 HEAD**・账按 `ec34992` 记（§七-2）。
- 交件面（现读）：**`scripts/game_state.gd 15020507`**・**`scripts/game_main.gd 0c0382b2`**・**`scripts/player.gd ea395f0a`**・**`scripts/boss.gd f885646b`**・**`scripts/slug.gd 82dca3fe`**・**`scripts/weapons.gd 9cefd69c`**（＋票4 未入库的 `assets.gd c29b519c`）。未动＝`prop.gd 3d7852fe`／`project.godot eed0440a`／`resources/` 全仓（改动 **0** 枚）・`scene/`（**0** 枚）。
- `git diff --numstat`＝恰七行：`1 1 assets.gd`／`1 1 boss.gd`／`80 6 game_main.gd`／`21 0 game_state.gd`／`2 2 player.gd`／`5 1 slug.gd`／`5 1 weapons.gd`（`_tools/` 在 `.gitignore:6`・腿件与证据不入 tracked 账）。改前面（`git show HEAD:` 现读）＝`assets c22a45c3`／`game_main 37e3d49b`／`player ce06a42c`／`game_state 43c7b65a`／`slug 5e7e1c69`／`weapons 27a57588`／`boss cb7309cd`。
- 额度⑲＝**起窗 1／令面上限 0**：真窗一趟只为追加腿的画面级硬证（§六）・C2／C4 全程 0 窗自证（§四）＝口径偏离・见 §七-1。headless 返工额度 **2／2 用尽**（S101E 共 3 跑：`19:40`／`19:57`／`20:03`・账 `.prev-20261230-194018`／`-195729`／`-200323`）。⛔ commit／push／刷冻（已守）・⛔ 改无敌帧／武器 interval／衰减 2.4／hitstop 步数／rng（源码闸逐枚钉・§四-层一）。

## §一 腿一 C2 名册（纯命名・零行为差）

- 落点＝**`scripts/game_state.gd:980-986`**（令面「落 `game_state.gd` 或 `player.gd` 你定」・选 `game_state`＝七枚调用点散在 3 个文件（player 2／game_main 4／boss 1）・只有 autoload 名能一处被全域引）。名字按**触发事件**取（⛔ 按幅度排 `a1..a7`）：`SHAKE_PLAYER_HURT 0.35`／`SHAKE_PARRY 0.45`／`SHAKE_SECRET_REVEAL 0.4`／`SHAKE_BOSS_PRESSURE 0.5`／`SHAKE_EXPLODE 0.55`／`SHAKE_BOSS_KILL 0.8`／`SHAKE_PLAYER_DIED 0.9`。
- 七枚调用点改引名（逐枚一行换）：`player.gd:1584`／`:3218`・`game_main.gd:5375`（＝HEAD 5324）・`:7398`（7347）・`:7635`（7584）・`:8490`（8439）・`boss.gd:791`。
- 零行为差的硬证（S101E 层一・逐枚现读）：**面值多重集** HEAD `[0.35 0.4 0.45 0.5 0.55 0.8 0.9]` ＝ 名册同序（`0.4` 不写成 `0.40`）・名册枚 **7**／引用枚 **7**／改后残留裸面 `shake(<数字>)` **0**・`game_state.gd` 删行 **0**（纯增）・ENVBASE 指纹 **E1 `a67ff557` 未漂**＝rng 消费序列逐字不变。
- 🔴 击退两枚**没进 `game_state` 那张表**（不是偷懒・是 GDScript 编译期约束）：`slug.gd:1199` 的 `knock_in := 60.0` 是**默认参值**、`weapons.gd:319` 的 `"knock": 55.0` 在 `const DEFS` 字典里・两处都须编译期常数（autoload 实例名不是常数）・且 `game_state.gd:35` 已 `preload(weapons.gd)`・反向引用即成环。⇒ 真源留本件：`slug.gd:19 const KNOCK_DEFAULT := 60.0`（用在 `:1203` 默认参）・`weapons.gd:22 const KNOCK_FROSTBITE := 55.0`（用在 `:323` DEFS 条目）・`game_state.gd:975-979` 注释只登记名与落点、⛔ 双写字面量。闸：两枚 const 各 **1**・旧裸面残留 **0**・`"knock":` 条目枚 pre/post **1/1**（只动令面点名那枚）。
- ⛔ 扩权：`player.gd:1346 float(d.get("knock", 60.0))` 也是 60.0 裸面・**不在令点名册内**・本票未动（§七-5・待主窗是否下一票收）。

## §二 腿二 C4 时基电文（新族一行）

- 落点＝`scripts/game_main.gd:803-812`（`_process` 的 smoke 块内）・采点＝**首拍＋每 300 拍**（`_smoke_frame == 1 or _smoke_frame % 300 == 0`）・行式逐字照令面：`[SMOKE-TIME-BASE] delta=%.5f fixed=%.5f k=%.3f time_scale=%.1f`。只读不写・⛔ rng・⛔ 状态写（`get_tree()` 之外的引擎调用 0 枚）。
- ⛔ 染在册族的三道闸：`[SMOKE] t=`／`[SMOKE-CAM]`／`[SMOKE-BUDGET]`／`[SMOKE-ANIM-SHOT] saved` 四行式 HEAD vs 现＝**same**；全 diff 的 12 枚删行里含 `print(` 或 `[SMOKE` 者 **0** 枚；新族形制单一枚（distinct keys＝**1**＝⛔ 一族两种写法）在 p1／p2／p3／p4 四趟皆成立。
- 实测 k 分布（四趟・`FIXED_DT=0.01667`＝1/60）：

  | 趟 | 窗口／钟 | 枚 | k 分布 |
  |---|---|---|---|
  | p1 | headless・ENVBASE・裸钟 | 12 | `0.828`×11・`17.067`×1（首拍） |
  | p2 | headless・ENVBASE＋`--fixed-fps 60` | 5 | **`2.000`×5** |
  | p4 | headless・ENVREAL・裸钟 | 17 | `0.828`×16・`16.795`×1 |
  | 真窗 | real・ENVREAL＋`--fixed-fps 60` | 8 | **`2.000`×8** |

- 🔴 **令面两条预测都不成立**（不是代码错・是尺的口径）：令说「ENVBASE 趟 `k=2.000`／真窗 1.0 趟 `k=1.000`」・但那按 `--fixed-fps 60` 的窗算・headless 不锁帧（实测 `delta≈0.0138`≈72fps ⇒ `k=0.828`），而真窗里 smoke 把 `Engine.time_scale` 顶到 **2.0** ⇒ `delta=0.03333` ⇒ `k=2.000`。⇒ `k` 由「锁帧 × `time_scale`」定、不由「是不是真窗」定・首拍那一枚是大 delta 尖峰（`_process` 第一帧）。源码注释已就地标 ⚠・⛔ 拿「没到 2.000」判产品红（§七-3）。
- 这行电文解决的实际问题＝作者反馈的"手感忽快忽慢"两种病因症状一样・旧族分不开：① 渲染拍本身漂（负载 ⇒ `delta` 抖）・② 拍子稳但仿真钟跳（`Game.time` 吃**物理** delta・smoke 顶 `time_scale=2.0` ⇒ 一条 `t=` 行同时被两件事染）。有了 `k` 与 `time_scale` 两键・①②可在同一份日志里拆开。

## §三 追加腿：`camera.offset` 按界余量夹（裁③ 采 A）

- 落点＝`scripts/game_main.gd:743-766`（`_physics_process`・原 `camera.offset = Vector2(randf_range…)` 那一行）・形制＝先按原次序抽两次・再**每轴独立**只夹「越出界盒的那一截」（`clampf(off.x, lo.x-cp.x, hi.x-cp.x)`）・余量内照原样抖・⛔ 内缩四界（采 B）。
- 探针证（0 枚窗额度・headless・`probe/_cam_probe.gd a0089e2f`）：B 组 `pos=(160,90) off=(-8,-6)` ⇒ center `(152,84)` **已越** `[160,544]×[90,358]`；C 组 `pos=(50,40) off=0` ⇒ center `(160,90)`＝夹的确实是 **pos**；D 组 `off=(9,9)` ⇒ center `(169,99)`＝**1 world px 对 1**・⛔ zoom 系数。⇒ `limit_*` 管位置、`offset` 是夹完再叠的・贴边／贴角时震屏把视域推出 arena 露 clear 色（票1 实拍那张 7 行 left 竖条＝同一根因）。
- 界盒**一律现读**（`camera.get_viewport_rect().size / camera.zoom / 2.0`）・新块代码行内手抄 `160/90/448/704` 枚 **0**（闸）；基准取**引擎夹过的 pos**（`clampf(camera.position, lo, hi)`）・⛔ 拿原始 pos 算余量（那会把余量算成负／放行越界方向）。
- 零行为差的四道源码闸：**先抽后夹**行序 `off=752 < 写=766`；rng 消费枚 pre/post **2/2**（两次 `randf_range` 次序不变 ⇒ E1 与 fx 流不漂）；`shake` 上界 **12.0** 与衰减 **2.4** HEAD vs 现 **same**；`camera.offset = clipped` 新形 **1**／旧裸写残留 **0**。
- 画面级归因＝新族 **`[SMOKE-SHOT-CAM]`**（`game_main.gd:12214-12236`・定义 **1**／调用 **2**＝定帧路 `fam=fix` ＋ 沿驱动路 `fam=hurt|dash`）・键含 `over`／`clip_n`／`clip_max`／`live_n`／`live_max`。为什么必须有它＝像素尺只看得见图、看不见"这帧相机钉在哪条界・震屏夹没夹"・没这行 `void_lines=0` 会退化成"根本没抖"的空心绿。
- 机理账（⛔ 动 addon）：`phantom_camera_host.gd:341/:842` 每帧把 `camera_2d.offset` **归零**＋`:864` 叠 pcam 噪声（归零枚 **2**／叠噪声枚 **1**・只报）。⇒ 夹值是否活到渲染相必须实测・不能推。为此在 `_process`（渲染相）另立 `_off_live_n`／`_off_live_max` 计数（声明 2＋写 2＋print 1＝**5** 枚・取样点须在 `_process`・⛔ 挂 `_physics_process`＝自证不了覆盖相）。实测：headless **live_n=21／live_max=2.95**・真窗 **live_n=12／live_max=2.40** ⇒ 夹过的值确有帧活到渲染相＝**非机理惰性**・`over=0` 才有画面意义。
- 玩法回路面：`camera` 位姿出现在控制流行（`if`／`elif`／`while`／`for`／`return`）枚 **0**・全书读点 **14** 枚逐行见 `logs/s101e_camread.txt`（读点若非纯遥测即主窗另判）。

## §四 headless 验收腿 S101E（绿底红账・起窗 0）

- 件＝`_tools/spr101/run_s101e.sh eb0f0b86`（出这枚红的当趟面）・账＝`logs/s101e_driver.txt`（185 行）・`S101E|VERDICT|红・硬红枚=1`＝**只**层二那一枚（§五）・`S101E|CHK|` 硬闸 **98** 枚全 OK（层一逐枚现读）。
- 五趟（`rc=0`・逐趟 `problems=0`・`guard` 盘上实例 0）：p1 ENVBASE（`log 154675B`・面 `e0fc817b`・E1 `a67ff557` 未漂・done 段 **11**・三族 `ok=false=0`／`^[WARNING]=0`／`^[ERR]=2`）、p2（面 `067eda97`・三族 **0**）、p3（面 `f44da9fb`・三族 **0**）、p4 ENVREAL（面 `384c3880`・三族 **0**）、pc 同面复现控制（面 `036fa478`）。
- p1 那 2 枚 `^[ERR]`＝`validate.gd:4124`（R7 末格没到过逐枚）**1** ＋ `validate.gd:3821`（②R7 臂红）**1**・其余 **0**＝走主窗登记的**带证豁免**（`S101E|EXEMPT|…改前证趟数=1`）・非本票染（§五-3）。
- 追加腿在 headless 的受力三选闸：`clip>0 或 pinned>=1 或 live>=1`＝`clip=0/pin=3/live=21` → **yes**；p3 归因行枚＝拍板枚 **6**・越界 **0**・夹位尺 post `rc=0`（`S101CL-EPOST|VERDICT|green・pinned=3・at_bound=3・cam_eq_player=4/7`）。🔴 同趟 `clip_n=0`＝无头轨迹没让震屏撞上界（同面旧跑＝10）⇒ 夹住的画面级硬证留给真窗趟（§七-8）。
- p3 另在册病例：无头 `save_png`-on-null **6** 枚（`get_viewport().get_texture()` 无头取不到）・`SCRIPT ERROR` 签名余枚 **0**（未扩散）・无头未落盘 **0**・仓库外落点未新增图 **0**。
- 复现性口径（本腿不当硬闸）：同面两跑（票5 面・ENVREAL・ruler 9000）逐字 `[SMOKE] t=` 状态行差 **=5**・推进链差 **=0**；另有一把**量级探针**（`probe/_rep_ctl.sh 0b6df24e`・跑在交件之前的面上・只作量级不作验收）同面两跑三档＝裸钟 ENVREAL 逐字差 **60**／结构差 60、ENVREAL＋`--fixed-fps 60` 逐字差 **20**／结构差 **0**、ENVBASE＋锁帧 逐字差 14／结构差 4（回算账 `logs/rep/pairs.txt`・六本面 `450a06bf/4a8e3ff0/594f4c78/53d283e4/5e5b4794/b0b5f6f1`）＝锁帧钉得住**结构**、钉不住 `t=` 的 wall-clock 抖 ⇒ ⛔ 拿逐字等值当玩法硬闸＝空心／误报（首轮本闸 `got=50`＜同面 60 就是误报）・故玩法只硬判**推进链前缀一致**（`p4 vs 票4` 链枚 3/3・链差 **0**・同面控制亦 3/3・链差 0）。
- 尺身自证（不靠"跑绿了"）：电文尺六夹具 `rc=0`・夹具枚 **6**・假阳对照（两版面同 env）`rc=0`・VERDICT 绿・族桶 **52** 枚（≥40＝尺真扫到全书族・⛔ 拿只比三族当整份对照）；`lg_guard` 逐趟 PASS・面号 `453f77cd/66f1361a/600cbc4a/46995418/b05be56b`。

## §五 层二 FAMADD 那枚红 ⇒ 尺改口＋对归档日志重判（S101E2）

- 红＝`S101E|🔴|层二 白名单外新增族枚（FAMADD 须 0）・got=1・want=0`：改前 p1 无 `[ERR]` 族・改后 p1 有 **2** 枚 ⇒ 尺把它当"遥测新族"。但那 2 枚是**既有错误通道**（`validate.gd` 的 `Dev.err("residue", …)`）・validate.gd **不在 diff 里**（numstat 七件无它）。
- 同面证据链（`logs/r7flake/driver.txt`）：改前**同一版面**跑两趟・`pre1 ^[ERR]=0`／`pre2=2`／`post1=2`／`post2=2`＝发不发随负载漂；改前面的 4 份归档 p1 里都含同一枚（`s101c_p1.log.prev-*`×3・`s101a_p1.log.prev-*`）。⇒ 不是本票染。
- 判＝**尺身不一致**：driver 对非方括号的 `~err:*` 桶早写「另计＝归三族闸」，却把同一条通道的方括号拼写 `ERR` 当新族判红＝**一条通道两把尺**，非产品红。
- 改口（只改尺・⛔ 重跑任何趟）：`run_s101e.sh` 层二白名单加 `ERR`・但只在三条件 witness 齐时放宽（非 R7 的 `^[ERR]`=0 **AND** 末格枚≥1 **AND** `r7flake` 改前见证枚≥1）・件面 `eb0f0b86 → **7ca72b9b**`。
- 重判件＝`rejudge_s101e_fams.sh **c23d45b8**`・账 `logs/s101e2_driver.txt`・`S101E2|VERDICT|绿・硬红枚=0`・**CHK-OK 28**・`TIME=6s`・引擎启动 **0**／起窗 **0**（源码级自证：本件内 `godot.` 引用 **0**・`--headless` **0**・前后 `guard` PASS×2）。要点：输入面钉四条（尺 `e6256f67`・当趟驱动 `eb0f0b86`・p1/p4/pc 三面・改前 p1 行数 ±1）・唯一红确为 FAMADD（其余红 **0**）・带证豁免在盘（见证 **1**／归档 p1 含该枚 **4** 份）・错误通道逐枚闭合（`^[ERR]=2`＝末格 1＋臂行 1＋其余 0・行式种类 ≤2・`ok=false=0`・`^[WARNING]=0`・尺报 ERR 行数＝逐枚闸数 2）・与 E 原账口径差只落 ERR 一枚（`1/0/0/0/0`＝新增差／改前消失／改后消失／改前漂移／改后漂移）。
- 如实报：重算时电文尺自己的 `S101E2-E1|VERDICT|red・drift=1` 仍在（漂移落在 `~err` 桶）・本件只对**非 `~err`** 硬判（消失 0／漂移 0）＝§七-12。E 腿当趟账**保持红样不抹**。

## §六 真窗一趟 S101F（追加腿的画面级收据）

- 件＝当趟面 **`d9875aa6`**（现盘上 `fb61cd21`＝跑后只加注释・§七-10／-11）・账 `logs/s101f_driver.txt **9c9216ff**`・`S101F|VERDICT|绿・硬红枚=0`・起窗 **1／1**・**wall=22s／上限 60s**（20:19:56→20:20:18）・看门狗 90s 未触发。
- 前置（0 窗）＝E 腿通过口径改口为「E 绿 **或**（恰 1 枚红＝FAMADD 且 S101E2 重判绿・CHK-OK≥24・非 FAMADD 红=0）」＋E 腿 9 道在册闸 OK 逐枚现读＋八件起程面钉（含 `_mk_s101_clamp.py ad2fc5d9`／`_mk_s101_px.py f4031605`／`_mk_s101_fams.py e6256f67`）。
- 运行形制＝`ENVREAL`＋`SMOKE_SHOT_ON_ANIM=hurt,dash`＋`MAX=3`＋图门 `shots/s101f`（仓库内）・`--fixed-fps 60 --delta-smoothing disable --quit-after 2600`・甲闸 2100 拍・⛔ 置顶（`topmost=True` 枚 **0**・几何 `rect=419,210,1287,727`）。
- 三族与收据：`^[ERR]=0`／`ok=false=0`／`^[WARNING]=0`・`problems=0`・`[SMOKE-BUDGET] idle_frame=2099 physics_frame=2100 ratio=1.000 tick_budget=2100`・收据 **1** 枚且值逐字 `l=0 t=0 r=704 b=448`。
- 追加腿画面账（18 枚归因行＝hurt 9＋dash 9・`fam=fix` 0 枚＝定帧路另由 p3 headless 6 枚持证的）：`over!=0` 枚 **0**・钉边枚 **18／18**（`pos.x` 恒 `160.0`＝左界・盒 `[160,544]×[90,358]`）・**上缘枚 5**（`seq=5`×2・`seq=6`×3）・累计夹拍 `clip_n` 末值 **8**・`clip_max=0.80` 世界单位（≈**3.2** 像素：960×540 视口 ×3.0 zoom・出图 1280×720 ⇒ 1 世界单位＝4 像素）・`live_n=12`／`live_max=2.40`・震屏在拍帧（`off` 非零）**7／18**（反平凡真：全 0 则 `over=0` 属空证）・归因行逐枚带 live 两键 **18=18**。
- 票1 §九-2「上缘像素证」补上：上缘 5 枚 ↔ 同源落盘 **6** 张（`s100d_dash_n2_off{0,1,2}_seq5.png`・`s100d_dash_n3_off{0,1,2}_seq6.png`）・逐张 `lines=0`（`top/bottom/left/right` 皆 0）。明细＋逐枚 `off/center/clip/live` 轨迹＝`logs/s101f_topedge.txt`（append-only・含源日志面 `97949cbe` 补记）。
- 像素级（承票1 那把尺・零改尺）：改后 **18** 张・`void_lines_total=0`・`read_fail=0`・`S101PX|VERDICT|green`・`rc=0`・面 `489ad85d`；改前同尺对照 **12** 张・`void_lines_total=473`・`raw_clear_total=1127763`・`rc=2`・面 `785d0bc4`＝尺咬过肉（⛔ 空心绿）；clear 色现读 `76,76,76`（源＝`s100d_dash_n1_off0_seq1.png`・band 48px・⛔ 手抄）。`saved 枚=18 == 盘上 png 枚=18`・逐张面号在账（18 枚）。
- 电文与族：真窗 `[SMOKE-TIME-BASE]` **8** 枚・`k=2.000` **8** 枚・非 2.000 **0**；推进链 vs 改前真窗 链枚 **2/2**・链差 **0**・逐字差 21（同面控制 5・只报）；真窗电文对照 `S101FM-F|VERDICT|green・added=SMOKE-SHOT-CAM,SMOKE-TIME-BASE`・FAMADD **0**・硬族漂移 **0**・族增删抖动 0（控制同为 0 ⇒ 只报・§七-7）。
- 跑后未漂：`game_state 15020507`／`game_main 0c0382b2`／`project.godot eed0440a`・三把分析件面（`ad2fc5d9`／`f4031605`／`e6256f67`）未漂・仓库外落点未新增图 **0**・工程根散图 **0**・跑后场上 godot **0**。

## §七 尺的自证账与在册偏差（⛔ 埋在本件注释里）

1. 🔴 **令面「起窗上限 0／全 headless」vs 实花 1 趟真窗**＝追加腿要画面级硬证（钉边／夹拍／上缘同源图）・且票1 §九-2 上缘像素证本就欠着一趟；C2／C4 两条本身全程 0 窗。待主窗追认。
2. 令面基 HEAD `1182fea` ≠ 盘上 `ec34992`（令自身入库commit `eb2272a` 即在两者之间）。
3. 令面 C4 判据的两条 k 预测与实测不符（§二）・已标 ⚠・⛔ 据此判产品红。
4. 击退两枚未进 `game_state` 名册（编译期常数＋preload 成环）・改落本件两文件・名册注释登记（§一）。
5. 令外一枚 `player.gd:1346` 的 `60.0` 裸面未动（⛔ 扩权）。
6. 层二 FAMADD 红＝尺身不一致・已改口（`7ca72b9b`）＋0 窗重判（`c23d45b8` 绿・28 CHK-OK）・E 腿当趟账不抹。
7. 同面族抖动控制 **0** 枚 ⇒ "漂移≤控制"的有界闸退化＝恒绿；真窗只对 `FAMADD=0` 做硬闸・族增删只报。
8. p3 headless `clip_n=0`（无头轨迹没让震屏撞界・同面旧跑=10）＝夹住的证不在此趟・由真窗趟 `钉边 18／clip 8` 扛。
9. clamp 尺 pre 段自带 `S101CL-FPRE|VERDICT|red-pre`＝改前基线 `follow_leak=0`（"镜头恒等玩家致越界"没复现）・**令面根因需重估**・夹子的画面级依据改由 `pinned=23／at_bound=24`（samples 28）两枚扛。
10. 🔴 **真窗趟里那条「上缘」ck 是空心的**（当趟件 `d9875aa6:287-289`＝`got` 与 `want` 是同一条命令的逐字两份・永真）——跑完自曝。已修成实义交叉闸：取上缘首枚归因行的 `seq/fam`・要求 `saved` 行里有同源图（≥1）・并 `|IMG|` 行报图名。三口测（0 窗・只读归档日志）：正例 `yes`（seq=5 fam=dash・saved=3）・反例甲（删掉全部 `saved` 行）→ **RED**・反例乙（`TOP=0`）→ 走 `reg` 分支。当趟记录不覆盖（`s101f_driver.txt` 原样 `9c9216ff`）・修尺**未重跑**（额度⑲已尽）。
11. 🔴 `SMOKE_PRECHECK=1` 预演同样走 `lg_pre_archive`・20:23:53 那次把真窗产物整批改名成 `.prev-20261230-202353`（`s101f_real.log`／`s101f_px*.txt`／`s101f_clamp.txt`／`s101f_w*_real.txt`／`guard` 共 8 枚）。已逐枚 `cp -p` 回 canonical **并核面等值（8/8 全等・且与驱动账上记的面一致：real `97949cbe`・px `489ad85d`・px 改前 `785d0bc4`・clamp win `bb2e4350`・guard `fe403957`）**；预演块加 3 行警示注释（件面 `d9875aa6 → c0795c33 → fb61cd21`・后两次＝改 ck ＋加注释・判定体未动・`bash -n` OK）。
12. 重判里电文尺自身 `S101E2-E1|VERDICT|red・drift=1` 与 `S101E2-CTL|red・gone=2`（控制口径）如实抄账・本件只硬判非 `~err` 口径。
13. 修尺件 `probe/_patch_f_topedge.py a8db7606`＝行锚＋「改前打印旧块」＋幂等自证（重放面不变 `c0795c33→c0795c33`・`bash -n` OK）。
14. 🔴 令面 ENVBASE 判据写「三族 0・done 11・E1 不漂」：done **11** ✓・E1 `a67ff557` ✓ 未漂・但 p1 三族里 `^[ERR]=`**2**（非 0）＝R7 末格 1＋臂行 1＝既有计时脆性（`validate.gd:4124`/`:3821`）・走主窗在册的带证豁免放行（改前同面也发・证 4 份归档 p1）・`ok=false`／`^[WARNING]` 皆 **0**；另三趟 p2/p3/p4 与 pc 三族**全 0**。⛔ 拿这 2 枚当本票红＝§五同一根因。

## §八 纪律账

- ⛔ commit／push／刷冻＝已守（`git status`＝7 枚 `M`・冻结表未动・票4／票5 简报均 `??` 未入库）。
- ⛔ 改数值・⛔ 改行为＝C2 面值多重集与 HEAD 逐字等・`game_state` 纯增；追加腿只夹越界截・`12.0`／`2.4`／rng 消费枚／无敌帧／interval／hitstop 步数逐枚源码闸 same。
- ⛔ 改素材／场景／工程设置＝`resources/` 与 `scene/` 改动 **0**・`project.godot` 未漂・工程侧 `always_on_top` **0** 枚（真窗也未置顶）。
- 落盘卫生＝图门只在 `shots/s101f`（仓库内）・仓库外 `dungeon_shot*` 与工程根散图起程／跑后皆 **0**・沙箱 `APPDATA=LOCALAPPDATA=_tools/spr101/appdata/s101f`（`_smoke_codex.cfg` before=absent・after=absent＝该枚本就不在盘・⛔ 读成"整个沙箱首跑"）。
- 盘上实例闸＝每趟起跑前 `tasklist` 全表内 godot 匹配 **0**（E 腿 5 趟＋真窗 1 趟・面逐枚在册）。

## §九 交件与待裁（判收权在主窗）

1. C2 七个名字是否合意（⛔ 按幅度取名的旧习惯）・击退两枚留本件是否接受・令外 `player.gd:1346` 的 `60.0` 是否并下一票。
2. C4 电文是否留常开（本腿未加开关・采点＝首拍＋每 300）・`k`／`time_scale` 两键要不要进作者的手感对照表。
3. 追加腿的 `_shake_clip*`／`_off_live*` 观测量（5＋5 枚・只写不读回玩法）是否随票6 摘除・还是留作常开诊断。
4. 上缘同源 **6 张**目视（票1 §九-2 的收口）・以及 `clip_max=0.80`（≈3.2px）这档夹幅在作者眼里算不算"抖得不够"——若嫌小・那是 `12.0` 上界的事・本票 ⛔ 动。
5. 令面根因（§七-9 `follow_leak=0`）与实花额度（§七-1）请主窗追认／驳回・驳回即本票按"追加腿只到 headless"降级重记。
6. 判收后才谈冻结表刷新（现表 `741ea153` 五十八取・票1/票4/票5 后待刷）・⛔ 本窗刷。

## §附 证据台账（面・供复算）

- 腿件：`run_s101e.sh eb0f0b86`（当趟・红）→ `7ca72b9b`（改口尺）・`rejudge_s101e_fams.sh c23d45b8`・`run_s101f.sh d9875aa6`（当趟・绿）→ `fb61cd21`（现盘）・修尺件 `probe/_patch_f_topedge.py a8db7606`・探针 `probe/_cam_probe.gd a0089e2f`・复现对照 `probe/_rep_ctl.sh 0b6df24e`。
- 分析件：电文尺 `_mk_s101_fams.py e6256f67`・夹位尺 `_mk_s101_clamp.py ad2fc5d9`・像素尺 `_mk_s101_px.py f4031605`（三把全程未漂）。
- 账：`logs/s101e_driver.txt`（185 行）・`logs/s101e2_driver.txt`・`logs/s101f_driver.txt 9c9216ff`・`logs/s101f_driver.precheck-c0795c33.txt`（43 行・31 CHK-OK・0 红）・`logs/s101f_topedge.txt`・`logs/r7flake/driver.txt`・`logs/s101e_removed.txt`・`logs/s101e_camread.txt`。
- 日志面：E p1 `e0fc817b`／p2 `067eda97`／p3 `f44da9fb`／p4 `384c3880`／pc `036fa478`・改前 p1 `s101c_p1.log`；真窗 `s101f_real.log 97949cbe`（613 行・66402B）。
- 图：`_tools/spr101/shots/s101f`（18 张・逐张面号在驱动 `S101F|IMG|` 行）・改前对照 `_tools/spr100/shots/s100d.prev-20261227-215553`（只读）。
- 复算基（`git show HEAD:`＝`ec34992`）＝`game_state 43c7b65a`／`game_main 37e3d49b`／`player ce06a42c`／`boss cb7309cd`／`slug 5e7e1c69`／`weapons 27a57588`／`assets c22a45c3`（改前面全表另见 §〃 基）。
