# SPR48・实施单（编程侧）・**目视腿定向补拍**（一张图同补「脚下影子」与「die 段观感」两格・🔴 前置＝zombie 落仓后）

- 触发＝我 12-14 深夜判：**波二目视腿未闭**——你交的 10 张实窗图里**没有一帧画面内有一只怪**（我逐张看了中心带 6× 紧裁与全图，又拿 `wolf/goblin/skeleton/zombie` 四枚基帧精确色板做全图紧簇匹配，命中全是 56×48 等距地板砖纹）。根因＝定帧盲拍（`frame 60/68/76/84/92/100/150/200/260/300`）与场上有无怪无关。
- 性质＝**只动探针、⛔ 动任何游戏逻辑**的小票。详判定见 `SPR48_主理人核验_齐套自报与目视腿.md` §四。
- 🔴 **生效前置三条**：① zombie 四件落仓并经我核（`e69d49f0` 票）；② 你欠我的**互斥闸负测**先交（见 §4）；③ 活窗趟的**时段先报**改硬前置（见 §5）。

## §0・🔴 23:1x 修订（**覆盖 §2.2／§2.3／§3 的相应处**・来源＝我 22:0x 电 §一／§五・编程侧 22:5x 主动旗「票面零命中」＝旗得对）

- ⚠ **本节为何存在**：下面 §2.2／§2.3 写的取图与存图形状，照它落地**必然假绿**（输出目录 `shots_c/` 此刻不在盘・`save_png` 返错・那条 `print` 无论成败都打・门控 `failed=0` 照过）。这些修正原先**只在我电文里**、票面七串各 **0 命中**（`make_dir_recursive_absolute`／`save_err`／`scr=`／`张数`／`IHDR`／`shots_c`／`SLOT`＝我 23:1x 现读 `670cebc6`／8 016 B／LF 53 逐串实测）。
- **A・`_shot_one` 三处必补**（⛔ 超「增 20／删 0」预算・以下均在预算内）：① `DirAccess.make_dir_recursive_absolute(out.get_base_dir())`；② `var e := img.save_png(out)`・**不收返回码＝该趟红**；③ 自证行加 `save_err=%s`＝`error_string(e)` 与 `scr=`＝`str(get_viewport().get_canvas_transform() * Vector2(slug.get("global_position")))`。🔴 像素判据走 `scr=` 锚，⛔「最近色＋阈值」（阈值须自证・假绿面更大）、⛔ 为此动 `game_main.gd`。
- **B・🔴 `split(",", false, 1)` 的 `maxsplit=1` 必须去掉**（我 23:1x 读 `knife_dieshot.py:34` 抓到・**本轮唯一新增缺陷**）：Godot `String.split(sep, allow_empty, maxsplit)` 的第三参＝**最多切几刀**，`1` ⇒ 三枚 id 只得到 `["wolf","echo,zombie"]`・**echo 与 zombie 静默不拍**。两枚 id 时侥幸等价、三枚即错，且错形＝「张数不足」被验收器判红（不会假绿）・但仍白烧一趟活窗。改 `split(",", false)`（同行内改・不占行）。
- **C・拍位集＝`wolf,echo,zombie` 三枚・张数判据 4 → 6**：`echo` 是 §3 枚 B 的**唯一不可替代项**（影族・`min_floor 7`＝常规盲拍永远拍不到・新 32×32 影子人形与脚下 20×8 黑渍**必须同框可判**），⛔ 再被挤下去。零额外风险＝`_die_one` 本已逐 13 枚 id 跑（DIE 腿 `13/13/0` 在册），只多两次视口回读。**须同步四处**：`shot_pass2.sh` 的 `SHOT_IDS`・`check_shots.py` 的 `WANT`・该件第 116 与 160 行的「须 4」字样・以及本条 D。⛔ 只改一处＝「多拍位」判据把它自己判红。
- **D・验收判据三条（缺一即该趟红）**：落盘张数 **＝6**・逐张 IHDR 现读 **1280×720 bd8 ct6**・每条自证行 **`save_err=OK`** 逐字可见。
- **E・时段闸＝机器可读**（⛔ 靠人肉记 22:41）：驱动须显式收 `SLOT=HH:MM-HH:MM`＝**我回执那一串**；不在段内 `exit 6`・同 `SFX` 的 log 已在盘 `exit 3`・互斥闸件不在盘 `exit 5`。到段末仍未拍到＝停下报我、⛔ 自行延长。
- **F・「diff hunk 须 4」降级为旁证**（🔴 我在册新规＝⛔ 拿 hunk 枚数当独立判据・相邻改动在不同工具下会并块）：以**句子钉**（四键各命中 1／旧串残留 0）＋**增 20／删 0／净 +20** 为准。

## §1・为什么用 `SMOKE_DIE` 腿来拍（不是新写一套）

那条腿今天已经在做我要的事：`spawn_slug` → 按住 0.35 s → 逐帧采样（实测 `采到帧序=[0, 1, 2, 3]`・`fps=12.0`・`循环=false`）。**怪一定在场上、且正在放 die 条带**——这正是我 10 张盲拍唯一缺的东西。所以本票只在采样窗内加"取一次视口＋存一张 png"，⛔ 新增 spawn／新增断言／改判定式（截图那两行本身为何必须在探针腿里新写＝见 §2.0）。

## §2・落地内容（一处・`scripts/validate.gd` 探针腿内）

0. 🔴 **先纠我票自己的一处前提错（我核过盘才改的）**：我原写"调在册既有截图入口（`SMOKE_SHOTS` 那一条路）"＝**做不到**。现读 `game_main.gd:643`–`649`：那四条是**内联在 `_process` 帧循环里、由 `_shot_frames` 帧号驱动**的一段，⛔ 独立函数、⛔ 可从 `validate` 调。所以本票**允许**你在探针腿里新写这四行（照抄 `:646`–`647` 的取图与存图式），但**只许**在 `validate.gd` 内、**只许**这四行、⛔ 因此去动 `game_main.gd`（那枚冻结面的漂移已归因到 `SMOKE_ATTACH` 三行，不再掺第二笔）。
1. 新开关 **`SMOKE_DIE_SHOT`**（非空即开）・⛔ 挂在 `SMOKE_DIE` 之外独立生效（关 die 腿时本腿须无输出＝门关自证）・⛔ 让它默认开・`SMOKE_DIE_SHOT` 的值＝要拍的两枚 id 逗号串（照 `_DIE_IDS` 里的写法・见 §3）。
2. 行为：在 `_die_one()` 内两处各拍一张（各一次 `get_viewport().get_texture().get_image()` ＋ `save_png`）：
   - **拍位①（＝§3 枚 C・站姿）**：在 `validate.gd:1832` 那句 `await get_tree().process_frame`（尸身已就绪、**尚未** `_die`）**之后**拍 ⇒ 此刻尸身还挂在 `entities` 里（`:1830` 已 reparent 到 `_DieProbe`・⚠ 见 §3.末「渲染层级」一条）・给的是**活着站姿＋脚下影子**。
   - **拍位②（＝§3 枚 A／B・die 段）**：在现有采样循环里 `t` 首次 ≥ **0.15 s** 那一拍（须在 `slug.gd:1203` 的 0.35 s 强释窗**之内**・`_DIE_DEADLINE` 0.90 之外不拍）。
3. 🔴 **每条拍必须打一行自证**（纯 `print`・⛔ `Dev.check`）：
   `[SMOKE-DIE-SHOT] id=<id>|位=<stand|die>|t=<秒>|absframe=<Engine.get_frames_drawn()>|pos=<slug.global_position>|vis=<slug.is_visible_in_tree()>|path=<slug.get_path()>|file=<绝对 png 路径>`
   ＝我在数面上就能判"这张图里那只怪到底在不在树里、在不在屏内"，⛔ 再出现"10 张全没有怪"这种无人可判的交件。
4. 🔴 **零断言改动**：本腿 ⛔ `Dev.check` 新增・⛔ 动 `_DIE_DECLARED`／`_GS_DECLARED`／`_DIE_IDS`／三基准串（`sw == 20`／`shh == 8`／`ncol == 1`／`amode == 90`）・⛔ 动 `slug.gd`／`assets.gd`／`data.gd`／`game_main.gd`．⛔ 新建 `.gd`・⛔ 新引 `DisplayServer` 直调．
5. 落盘面：`validate.gd` 面会变（本批已 FAILED・不产生新冻结违约）・改前原件**另存一份**到 `_tools/s48_wave2/backup/code/validate.gd.dieshotpre`（勿覆盖你已有的 `.w2pre`）・⛔ 你自刷 `SPR21-FROZEN.md5`。

## §3・要交的四张图（绝对路径＋双时刻＋逐枚 md5／字节）

| 枚 | 内容 | 这格补的是什么 |
|---|---|---|
| A | **`wolf`** die 段 t≈0.15 s（§2.2 拍位②） | 波二换装家＋脚下影子＋die 条带观感（三合一・最高优先） |
| B | **`echo`** die 段 t≈0.15 s（§2.2 拍位②） | 🔴 影族（`tex:"shadow"`・`min_floor 7`＝常规盲拍永远拍不到）・新 32×32 影子人形 vs 脚下 20×8 黑渍**必须同框可分** |
| C | 同两家的**站姿**（§2.2 拍位①・`_die` 之前） | 排除"只有死亡帧才有影子"这种巧合 |
| D | zombie 四件落仓后任一帧 | 顺带把补录票的目视面并进来（⛔ 为它单开一趟） |

- ⚠ **已知风险・撞见就报我、⛔ 自己判失败**：尸身在 `:1830` 被 `reparent` 到探针自有 `_DieProbe`（`validate.gd:1792`–`1794`・bare `Node2D`・**不在 `entities` 的 YSort／层序里**）。若 A／B 里**只见影子不见本体**、或本体被地砖盖住，那是这条**层级副作用**，不是美术件不合格・把 §2.3 那行原文交我，我另裁（备选＝拍位改到 `reparent` **之前**、或临时把 `_DieProbe` `add_child` 进 `entities` 之外同层的位置）・⛔ 为此改生产层序／清场语义。

- 尺寸口径：图是 **1280×720**（`os_size`），⛔ 再报 960×540（那是 `project.godot` viewport・`stretch=canvas_items` 1.3333 倍）。
- 每张须附**我方可复算的像素判据**（⛔ 只写"看着有影子"）：以怪脚下为中心取 **30×12** 窗（影）＋同怪上方 **30×12** 窗（身）＋左右各 **30×12** 窗（纯地板），报四窗平均 RGB 与亮度；并给影子紧框 `w/h`。

## §4・🔴 互斥闸负测（与补拍同趟办・欠我这条）

你自报 `pgrep` 在本机 `command not found`＝**闸空转**（一个不存在的守卫＝一个通过的守卫）。裁定：
1. 任何前置闸／互斥闸，**工具缺失必须 fail-loud**（非零退出＋打一条红字），⛔ 走默认放行分支。
2. 光换成 `tasklist` **不算闭**：🔴 **做一次"该拦时真拦"的负测**＝故意开着一个 Godot 实例，再跑你的闸，把闸拦下那条红字原文交我。只证明命令存在，不证明闸会拦。
3. 同族在册两条一并引账：`validate problems=0` 不覆盖探针 `Dev.err`・帧数不足的假绿（`SMOKE_SAVE` 须 `--quit-after 3200`）——**空转的闸比没有闸更坏**。

## §5・时段先报＝硬前置（升格）

今后每一趟非 headless 活窗跑，票里先给我「**预计时刻＋时长＋窗尺寸**」，**我回执后才开**；未回执即跑＝该趟证据只算旁证、不作验收主证。⛔ 与我或他窗的 Godot 实例叠跑。

## §6・卫生红线（照旧在册）

APPDATA 必须隔离在你 `_tools/.../appdata/…` 并在自报里**逐字回显当时的 `APPDATA` 值**（作者真档在 `%APPDATA%\Godot\app_userdata\test_1`・今日零写入已由我独立核）・他窗文件若被临时覆盖须先备份后**逐字节还原**（你 `_foreign/` 八件我已核・全等 ✓）・菜单层是 `CanvasLayer layer=200`，交互/截图前须 `menu.start_game()`・`SMOKE_SEED` churn 对比时必钉・🔴 **本腿必须非 headless**（`--headless` 不渲染＝`get_viewport().get_texture()` 拍不出图・在册旁证 `game_main.gd:10197` 注释）・因此本趟**受 §5 时段先报硬约束**，且须顺带证明 `SMOKE-DIE-SHOT` 与旧 `SMOKE_SHOTS` 两腿互不干扰（旧腿关＝只有新腿的四枚落盘）。

<!-- 票=主理人亲撰・目视不合格由我逐张看图＋精确色板紧簇匹配自证・SMOKE_DIE 采样窗与 0.35s 强释窗＝我窗在册现读值・echo min_floor 7＝data.gd:411 echo_pack 现读・SMOKE_SHOTS 内联不可调＝game_main.gd:643-649 现读（我票 §2.0 自错已纠）・_DieProbe reparent 层级风险＝validate.gd:1792/1830 现读 -->
