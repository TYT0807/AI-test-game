# SPR101・简报・票1 场外黑块修（`_pcam` 限位）・编程侧 v1（12-30）

- 令源＝`SPR101_主理人令_票1_场外黑块修_pcam限位_编程侧_v1.md`（一件・给 `_pcam` 设同值四界・⛔ 动 zoom／follow 参数）。依据＝作者 12-30 原话：「我对于现在的背景很不满意，游戏里面的场景是不合理不融洽的，**游戏场景外是黑块**，但是注意不要一起同质了，不然会闪眼睛」。
- 基＝起工 HEAD `2e0e232`（本简报落盘时 HEAD `eb2272a`＝主窗侧 3420ac9／1182fea／eb2272a 三枚票面 commit 之后）・起工前面：`game_main a27a5135`／`player ce06a42c`。
- 交件面：**`game_main.gd 37e3d49b`（+18／−0・纯增）**・`player.gd ce06a42c`／`prop.gd 3d7852fe`／`project.godot eed0440a` **未动**。tracked 账＝`git diff HEAD --numstat` 只有 `18  0  scripts/game_main.gd`（`_tools/` 在 `.gitignore:6`・腿件与证据不入 tracked 账）。
- 额度⑲＝起窗 **1／上限 1**（真窗一趟・实测 wall=18s／上限 60s）・返工额度 2 → **用 1**（§五・尺面因果分类改造后 leg A 重跑）。⛔ commit／push／刷冻（已守）・⛔ 改玩法／数值／rng／seed（已守・diff 纯增无字面量改动）。
- 🔴 **两腿俱跑完（S101A 绿・S101B 层四绿／层五红）・层五像素机检在 12 张图里抓到 1 张 7 行漏**：那 7 行经坐实＝**震屏 `camera.offset` 叠在钉好的界之外**（Godot 4 Camera2D 先夹位置、后加 offset）・**不是**件① 的夹子失效。⇒ 件① 达成、残留是**第二条独立根因**・且它不在令面 做 栏里。成因＝§七・三处置候选＝§八・⛔ 我自宣通过（判收权在主窗）。

## §一 件① 落地（形）

- 落点＝`_build_camera()`（函数头 `game_main.gd:7051`）尾部・`git diff HEAD` 形状＝**单枚 hunk `@@ -7064,7 +7064,25 @@`**（两处插入落在同一上下文窗内・增 18／删 0・blob `a9a05e7`→`a6056c9`）：
  - 11 行成因注释（盘上 `:7067`–`:7077`）＋四界本体（`:7078`–`:7081`）：
    `_pcam.limit_left = 0`／`limit_top = 0`／`limit_right = ARENA_W * TILE`／`limit_bottom = ARENA_H * TILE`（**与上面那四行 `camera.limit_*` 同源同值・⛔ 手抄 704/448**）。
  - 既有 `add_child(_pcam)`（`:7082`）之后三行＝`_smoke` 门内的新收据族（`:7083`–`:7085`）：`[SMOKE-CAM-LIMIT] l=%d t=%d r=%d b=%d`・印 `int(_pcam.limit_*)` 四枚**读回值**（⛔ 印我写进去的字面量＝读回才证 setter 真落地）。
- 在册 `[SMOKE-CAM]` 形制逐字未动（令面 ⛔ 动在册形制）・新族挂在它**下一次**（`_smoke` 块内・`add_child(_pcam)` 之后）。
- 腿内硬钉（S101A 起程闸・逐枚现读）：`_pcam.limit_*` 四枚各 **1**・`[SMOKE-CAM-LIMIT]` 族 **1**・`_pcam.zoom`／`follow_target`／`follow_mode`（⛔ 动 zoom／follow）**各仍 1**・`camera.limit_*` 四枚**仍在**（本票不删旧四行）・在册 `[SMOKE-CAM]` **仍 1**・`git diff --numstat` 增>0 且**删=0**。

## §二 根因链（addon 源码坐实・逐条本窗重验过行号）

令面给的根因（pcam 自身 `limit_*` 留默认 ⇒ 没夹）成立・但**只设 `camera.limit_*` 为什么不够**这条链要写全——它是本票唯一的技术赌注：

1. 镜头实际由 `_pcam` 接管：host 每帧取 `_active_pcam_2d.get_transform_output()` 写 **`camera_2d.global_transform`**（`addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd:343` 缓存・`:886` 写）。
2. pcam 的界只在 `_limit_inactive_pcam` 为真时才夹（`phantom_camera_2d.gd:1040-1041`）・该标志由 `_check_limit_is_not_default()`（`:1107-1112`）置・默认值是 **±10,000,000**（`@export` 段 `:445-461`）⇒ 不设＝等于没夹。
3. 反向覆写：pcam 的界经 `update_limit_all_sides()`（`:1225`・尾段 `:1285-1288` 发 `limit_2d_changed`）→ host `_update_limit_2d()`（`phantom_camera_host.gd:1247-1249`）→ **`camera_2d.set_limit(side, limit)`** ⇒ 手设的 `camera.limit_*`（`game_main.gd:7054-7057`）会被 pcam 的默认 ±10,000,000 **冲掉**。这就是"四行明明写了却不生效"的机制。
4. setter 走 `update_limit_all_sides()`（`:1806-1845`）；`_is_active` 那步在 `add_child` 之前 return ⇒ 只更新 `_limit_sides`・⛔ 依赖 host 在场。
5. 退化坑自查：视口 960×540 ÷ zoom 3.0＝可见框 320×180 **小于** arena 704×448 ⇒ 夹位区间 `x∈[160,544] y∈[90,358]` 非空・不会撞上「可见框比界还宽时 `clampf(v, lo>hi)` 钉死」那条旧坑。

## §三 改前基线（零引擎成本・全用在册旧 log／旧图复算）

⛔ 为"证根因"再花一趟真窗・也 ⛔ 拿"改后没越界"当没病：改前面用**盘上旧证据**量。

- 夹位尺（`_mk_s101_clamp.py`・`pre` 模式・六份改前 log：`s100f_pre_dump/p1/p2/p3/p4`＋`s100e_t2`）：**samples=57・cam_eq_player=57/57・follow_leak=48・max=137・pinned=0・at_bound=0**・判定行＝`S101CL-PRE|VERDICT|green-pre`（＝根因坐实・镜头恒等玩家＝根本没夹）。逐轴最大越界 **L137／R0／T71／B45** world px 出自首跑归档件 `s101a_clamp_pre.txt.prev-20261230-153614`（旧版面号尺的 `SUM` 行・最终尺不再打逐轴数）。
- 像素尺同尺（`_mk_s101_px.py check`・改前真窗 12 张在册对照图）：**raw_clear=1,127,763・void_lines=473**。
- 剖面尺（新件 `_mk_s101_sliver.py`・只测不判）对改前那张 `s100d_dash_n1_off0_seq1.png`：**四边全漏**・left 720/720 行里 495 行宽度**顶到带上限 48 设备px**（＝越界≥12 world px・真实宽度远超本带）・right 116 行・top 1280/1280 行（523 行顶格）・bottom 376 行＝作者说的"黑块"在像素面上的形状。

## §四 headless 验收腿 S101A（绿・起窗 0）

- 件＝`_tools/spr101/run_s101a.sh 520a6733`・驱动账=`logs/s101a_driver.txt c16688c4`・跑毕 12-30 15:38。
- 三趟全 headless：p1＝ENVBASE＋DUMP（TBUD 1500／ruler 9000）・p2／p3＝ENVREAL＋DUMP（TBUD 2100）。
- p1：**E1=`a67ff557` 未漂**・`problems=0`・三族（`^[ERR]`／`ok=false`／`^[WARNING]`）**=0**・done 段 **11**・收据 **枚=1**（＝`_build_camera` 只跑一次）且值＝`l=0 t=0 r=704 b=448` 与现读 arena 互校 `vs_src=match`。
- 层二夹位（`post` 模式・p1+p2+p3）：**samples=28・follow_leak=0・offset_beyond=0・pinned=19・at_bound=20・cam_eq_player=9/28**（改前 57/57 恒等 → 改后 9/28＝镜头开始和玩家脱钩＝夹子在受力）・`S101CL-POST|VERDICT|green`。
- 收口：`S101A|VERDICT|绿・硬红枚=0`。

## §五 那把尺为什么中途换过（返工额度 1・照记）

- leg A 首跑（`logs/s101a_driver.txt.prev-20261230-153614`・分析件 `d0dc9a17`）在层二**红**：`out_of_box=1・max_over_top=1`。首版尺把"越界枚"当一锅・判红即"夹子没生效"＝**假红**（夹子明明在钉着・那 1px 是别的东西推的）。
- 处置＝⛔ 调阈值糊过去・改为**按成因分两类**（`ad2fc5d9`）：`follow_leak`＝镜头朝玩家那一侧越界（玩家本身也在框外）＝夹子没夹住＝**须恰 0**；`offset_beyond`＝玩家在框内而镜头越界＝`camera.offset` 震屏叠在钉好的界上・只报不判・但**幅度超现读震屏上界即红**（超了就不是抖出来的）。震屏上界＝`_trauma * _trauma * 12.0` 那行**现读**（`game_main.gd:736`）・⛔ 手抄 12。
- 重跑＝绿（§四）。leg B 起程又用**最终尺**把层一／层二整批重跑一遍（`logs/s101b_clamp_pref.txt`／`s101b_clamp_postf.txt`）・两层判定逐字复现＝⛔ 拿"换了尺所以绿"当通过。

## §六 真窗一趟 S101B（层四绿・层五红）

- 件＝`_tools/spr101/run_s101b.sh 76f5974a`・驱动账=`logs/s101b_driver.txt face8bba`・12-30 15:41:20→15:41:38・**wall=18s／上限 60s**・**起窗 1／额度⑲ 1**。
- 花钱前硬闸（全绿才进引擎）：起程六枚面钉・S101A 层一 `green-pre`／层二 `green`／p1 E1／p1 收据值・红行锚的**阳性对照**（在同轮归档件 `s101a_driver.txt.prev-*` 上须抓到 ≥1 枚・实测 2＝这把锚咬过肉）・⛔ 置顶（工程侧 `always_on_top=true` 枚 0）・尺寸基准现读＝`1280x720`（`game_state.gd settings.resolution`・⛔ 拿 project.godot 逻辑视口当实拍）。
- 跑面：`rc=0`・`problems=0`・三族 0・topmost=True 枚 **0**・几何 `rect=419,210,1287,727`・跑后场上 godot **0** 枚。
- 收据在**真窗 log** 里同样 **枚=1**・值 `l=0 t=0 r=704 b=448`。
- 层四夹位（`win` 模式）：**samples=4・follow_leak=0・offset_beyond=0・pinned=4・at_bound=4**・`saved` 枚 **12**＝盘上 png **12**・12/12 张抓帧都能按自校准 dt 上限（5.6 game 秒＝0.6×采样间隔中位 9.4）对到一枚 `at_bound=yes` 的采样・`max_dt=2.6`・`S101CL-WIN|VERDICT|green-win`。样本实例：`player=(92,143) camera=(160,143)`（钉左界）・`player=(23,19) camera=(160,90)`（**左上角同时钉两界**）。
- 层五像素（clear 色现读＝`76,76,76`・源＝改前真窗图边缘众数・`edge_share=1.000`；尺身自证＝种进去的 120px 假条抓到 48 行・干净噪声图 0 行）：**11/12 张 `void_lines=0`**（其中 10 张连 `raw_clear` 也是 0）・唯一红＝`s100d_dash_n2_off2_seq4.png`・`raw_clear=5712・void_lines=7(left=7)`・整批 `SUM raw=6387・void_lines=7`・`S101PX|VERDICT|red`・`S101B|🔴|层五`。
- 同 seq 的 `off=0`／`off=1` 两张＝四边 0 行（逐张面在驱动账 `S101B|IMG|逐张面` 行・12 枚俱在）。

## §七 🔴 层五那 7 行的成因（本简报最要紧一手・四道坐实）

剖面件 `_mk_s101_sliver.py 3865b855`（新立・只测不判・⛔ 动在册像素尺面）・输出 `logs/s101b_sliver_post.txt f6ef440d`／`logs/s101b_sliver_pre.txt e450b1f9`。

1. **形状＝纯平移**：那张图 left 带 **720/720 行宽度恒 7 设备px**（`HIST 7:720`）・一个宽度吃掉全部行。素材接缝／房间颜色会逐行跳・恒等宽度只可能是整个视口朝左多推了一截。换算＝`px_per_world` 现读 4.000（窗口 1280 ÷ 可见 world 宽 320）⇒ **1.75 world px**。
2. **幅度闭合在震屏包络内**：现读震屏上界 12.0 world px＝48 设备px（恰＝令面那条带宽）・1.75 ≤ 12.0・且 `_trauma` 在 `game_main.gd:7826` `clampf(_trauma + amount, 0.0, 1.0)` 封顶（`game_state.gd:970` 那枚 `settings.shake` 倍率最高 ×2 也翻不出这层 clamp）⇒ 上界是**闭合的数**・不是估计。
3. **写点排除法**：全仓 `camera.offset` 唯一写点＝`game_main.gd:737`（每帧无条件写・`_trauma=0` 时 `randf_range(0,0)=0` 自动归零＝瞬态・不是永久偏置）・`camera.position` 只在 `:5269`（换房落位）／`:7058`（建相机）写・且都会被下一拍 host 的 `global_transform` 覆写；host 写的值本身已被 §一 设进去的 pcam 四界夹住 ⇒ **夹位之后还能进视口的量只剩 offset**。
4. **引擎侧直接见证（实测・⛔ 停在推断）**：leg A 首跑归档件 `s101a_clamp_post.txt.prev-20261230-153614` 那枚红・用最终尺复算（`logs/s101b_clamp_witness.txt 6270f5da`）＝`t=47.3 player=(336,90) camera=(336,89)・kind=offset_beyond・mag=1・on_bound=yes`——玩家正钉在上界（y=90）、镜头打印值 89＝**越 1px**。`[SMOKE-CAM]` 印的是 `get_screen_center_position()`（含 offset）⇒ 这是"offset 在 limit 夹位之后叠加"的**实测样本**・不是文档转述。

⇒ **结论**：件①（`_pcam` 四界）把作者说的"黑块"打掉了——四边顶格漏（473 行／113 万枚）→ 单边 7 设备px（6,387 枚）・`follow_leak` 改前 48 → 改后 0・headless 28 枚与真窗 4 枚采样全钉。残留那一条细丝是**第二条根因**＝震屏 offset 不受 limit 约束・**不在令面 做 栏**（「给 `_pcam` 设同值四界・⛔ 动 zoom／follow 参数」）内・也⛔ 该由我在本票里顺手改。

## §八 三处置候选（给形・⛔ 劝改・请主窗落裁）

| 号 | 做法 | 代价（可测） | 与本票／它票的关系 |
|---|---|---|---|
| A | 本票按件① 判收・另开一票把 offset 夹进余量 | 无内容代价 | 与**票5 C2**（震屏 7 枚裸浮点→命名常数）同一段代码・宜并票做・⛔ 本票先动 |
| B | `_pcam` 四界**内缩**震屏上界（`limit_left = 12` 等） | arena 外缘 12 world px＝3/4 tile **永久不可见**・且贴边时玩家离屏幕边更远（手感变化） | 一行仍在 `_build_camera`・但违令面「**同值**四界」字面 |
| C | `:737` 处按「钉位与界的余量」夹 `camera.offset` | 贴边那一刻该轴抖动被吃掉＝**震屏手感变弱**（作者 12-30 另有一句「⛔ 一起同质・会闪眼睛」＝补色那条路已否） | 属表现层・⛔ 改数值（12.0 不动）・但越令面 做 栏 |

逐条验收形（若主窗选 A／C）：同一把像素尺（`_mk_s101_px.py f4031605`・band 48・clear 现读）在**新拍的**贴边／角落帧上 `void_lines=0`・且 `follow_leak=0` 不回潮・E1 `a67ff557` 不漂・三族 0・done 11。

## §九 令面偏差（照记・⛔ 闷声改判据）

1. **「帧最外圈 48px 带内像素 == clear 色 枚=0」**：字面枚数当闸会把**没越界的带**也判红——房间地面／墙与 clear 同值 `(76,76,76)`。可复算的实证＝改前对照件 `s101b_px_precheck.txt` 里 `s100d_dash_n1_off0_seq1.png` 的 `bottom=0.263`（下边带 61,440 枚里约 **16,159 枚**是 clear 色）・而同一行的 `lines` 明细是 `bottom=0`＝**没有一行铺满全宽**＝那 1.6 万枚是地面色、不是视域越界。⇒ 改判 **`void_lines`**（带内整行／整列几乎全 clear＝视域真越界的几何签名）・**原始枚数只报**（本简报已报：改后 6,387／改前 1,127,763）。尺身两头自证：种进去的 120px 假条抓得到（48 行）・干净噪声图不误伤（0 行）。
   - 🔴 自纠一枚：`run_s101b.sh` 头部注释里那句「下边带就有 **8208** 枚」是更早一轮的读数・**本轮账上查无此数**（⛔ 把查无此数的数写进交付）。本简报改用上面这条可在盘上复算的读数；腿件面已自钉在驱动账（`76f5974a`）・⛔ 事后改注释以免"面对不上账"・故此条只在此登记。
2. **「拍贴边／角落房（如 boss 房最左／最上缘）」**：本趟实拍落在 boss 房（第 4 层・BOSS・`room=(2,1)`）**最左缘**（`camera x=160`＝`limit_left+160`）・**最上缘的像素证缺**：日志里 `t=24.4 camera=(160,90)` 是左上角双钉・但那一拍没触发抓帧钩子（真窗 `[SMOKE-CAM]` 每 450 idle 帧才一枚・一趟只 4 枚・抓帧由 hurt／dash 动画边沿驱动）。⇒ 夹子钉上缘＝**日志证**・非**画面证**・是否补一趟请主窗定（要另批额度⑲）。
3. **尺面两版面**：leg A 起程钉分析件 `d0dc9a17`・最终 `ad2fc5d9`（§五）・两版面差只在 `win` 路径・`pre`／`post` 判定不受影响・leg B 起程已用最终尺整批重跑复现。
4. **新增只读件**：`_mk_s101_sliver.py 3865b855`（剖面・⛔ 打 VERDICT）・`_mk_s101_clamp.py` 的 `offset_beyond` 分类（§五）・三份新输出件俱新文件名（⛔ 覆写旧证据・旧件俱在 `.prev-20261230-153614` 与 `s100d.prev-20261227-215553`）。

## §十 纪律账

- ⛔ 置顶：工程侧 `always_on_top=true` 枚 0・真窗两次窗口读回 `topmost=True` 枚 0（`s101b_w1/w2_real.txt`）。
- 单实例 guard：起窗前 `tasklist` 全表 292 行内 godot 匹配 **0**（`guard_instance.sh 51cb89e3`）・跑后场上 **0** 枚（跑完即退）。
- 沙箱 APPDATA＝`_tools/spr101/appdata/s101b`（`_smoke_codex.cfg` before=absent／after=absent・该枚本就不在盘・⛔ 读成"整个沙箱首跑"）。
- ⛔ 往仓库外落盘：图门 `_tools/spr101/shots/s101b`（仓库内）・在册外落点 `D:/Create/Game/_tools/dungeon_shot*.png` 枚**未增**・工程根未散图。
- ⛔ commit／push／刷冻：HEAD 仍 `eb2272a`・tracked diff 只 `scripts/game_main.gd 18/0`・冻结表五十九取在主窗。
- ⛔ 改玩法／数值／rng／seed：diff 纯增（删=0）・无一处字面量改动・`camera.offset` 那行未碰⇒ rng 消费数不变・E1 `a67ff557` 不漂即证。
- ⛔ 拿单趟 headless 结局当基准：本票只读 E1／problems／三族／done／收据／夹位采样・未取任何结局类读数。

## §十一 交件与待裁

- 交：**`game_main.gd` 新面 `37e3d49b`**（a27a5135 → 37e3d49b・+18／−0）＋本简报。
- 待主窗判收三件：① 件① 是否按"夹子生效・黑块根因打掉"判收（层四绿・§四／§六）；② §九-1 的判据偏差（`void_lines` 代"枚=0"）是否照准；③ §七 残留细丝走 §八 A／B／C 哪条（选 A 则本票层五那枚红随续票收）。
- 额度余：起窗 **0／1**（真窗那一趟已用尽）・返工 **1／2** 已用（§五）。**⛔ 我自宣通过・判收权在主窗。**

## §附 证据台账（面・供复算）

- 腿件＝`run_s101a.sh 520a6733`・`run_s101b.sh 76f5974a`；尺件＝`_mk_s101_clamp.py ad2fc5d9`・`_mk_s101_px.py f4031605`・`_mk_s101_sliver.py 3865b855`。
- 账＝`logs/s101a_driver.txt c16688c4`・`logs/s101b_driver.txt face8bba`；夹位＝`s101a_clamp_pre.txt`／`s101a_clamp_post.txt`／`s101b_clamp.txt`／`s101b_clamp_pref.txt`／`s101b_clamp_postf.txt`／`s101b_clamp_witness.txt 6270f5da`；像素＝`s101b_px.txt`／`s101b_px_precheck.txt`／`s101b_sliver_post.txt f6ef440d`／`s101b_sliver_pre.txt e450b1f9`。
- 图＝`shots/s101b/`（12 张・逐张面在 `s101b_driver.txt` 的 `S101B|IMG|逐张面` 行）；改前对照＝`_tools/spr100/shots/s100d.prev-20261227-215553/`（只读）・改前 log＝`_tools/spr100/logs/s100f_*.log`／`s100e_t2.log`。
