# SPR105・主理人令・票2（14 条 `skill`/`combo` 落盘＋场景地砖/场外/道具像素融洽施工・编程侧）v1（主理人・01-01）

- 前置条件（硬）：**S105 票1 已由主理人独立判收 PASS**（判收件 `production/sprint-52/SPR105_主理人核验_票1判收_P0真局体验与子弹可读性修复_v1.md`）。你起工第一件事：核对当前工作树保留票1 的全部修复改动（⛔ `git checkout`/`git restore`/`git reset` 回退票1 任何成果，⛔ `git clean`），并确认基线全等：HEAD＝`7b6597c5204f3d3bc67a242ec6f1b25ae3d64692`；票1 终态 5 面 md5-8 为 `bullet.gd 1521ae0e`、`game_main.gd 44e732d0`、`game_state.gd 76640c7b`、`hud.gd 3afaf86b`、`slug.gd d18767a5`（另 `pickup.gd` 当前 `31c358d7`、`validate.gd` `156edd76`）。若不一致或票1 改动缺失，立即停手回报，不自行处理。
- **票2 的 `.gd` 边界补充**：本票允许改 `game_main.gd`、§三.C 的 `pickup.gd`、§三.D 可选的 `slug.gd`（仅限 `_boss_volley` 那 1 行 `_set_act("skill")`，且 E1 漂则剥离）；其余票1 文件 **`bullet.gd`（`1521ae0e`）、`game_state.gd`（`76640c7b`）、`hud.gd`（`3afaf86b`）⛔ 一字再动**，起工与交付时主窗都会核对这三个 md5-8 不变。
- 背景一句：票1 修坏了体验 P0，本票在**保住票1 全部修复与 E1=`a67ff557`** 的前提下做两件事：① 把美术票1 已判收 14/14 的 7 家 `skill`/`combo` 动作条带正式落盘（补动作槽缺口，纯 png 新增）；② 落盘主理人已本地做好并亲自目视判收的 4 张场景像素候选＋地面/门洞/场外/掉落物低数值风险表现层调整，根治作者与主窗自试玩都看到的「相框斜三角方砖满地飘＋半透山水透缝＋纯红油桶抢焦点＋黑白菱形贴纸满屏＋门洞漏底」。
- 纪律（硬）：
  - 你改动范围仅限：本令点名的 `.gd`（`game_main.gd`；`pickup.gd` 按 §三.D；`validate.gd` **非必要不动**——仅在现有 SMOKE 断言因新视觉表现合理失败时允许最小适配，且须逐行 diff＋理由报主窗，禁删检查/放宽真红）、本令指定的 `resources/` 下 14 枚新增动作 png 与 4 枚覆盖美术 png（及 14 个新 `.import`），以及你自己的验收暂存目录 `_tools/spr105_dev_t2/` 和交付简报 `production/sprint-52/SPR105_简报_票2_skillCombo落盘与场景融洽_编程侧_v1.md`。
  - **⛔ 改 `project.godot`、⛔ 改 `assets.gd` 的 `TILE_FLOORS` / `TILE_FLOOR_WEIGHTS`（total=11 是 E1 钉值）/ `MONSTER_ACTION_FPS`、⛔ 改痕阶表/刷怪池/伤害数值/碰撞半径/速度数值，⛔ 新增非 knight `_remains`，⛔ 覆盖 7 家已有 `idle/walk/attack/hurt/die`/基帧/旧 `_remains` 任何 png**。
  - **⛔ commit、⛔ push、⛔ 刷 `production/sprint-21/SPR21-FROZEN.md5`**（冻结表与 commit 全由主窗收官执行）。
  - 引擎纪律：任何 Godot（含 headless）前必须过 `bash _tools/s48_wave2/guard_instance.sh S105T2`（闸 md5 须 `51cb89e3`）；脚本必须用 `. _tools/_template/leg_common_v2.sh` 的 `lg_sandbox` 隔离 `APPDATA`，并保存 `REAL_APPDATA` 在沙箱前后核真实用户存档目录哈希不变；真窗必须 `topmost=False`（跑 `win_topmost.ps1` 双验）；跑完确保 `godot.windows.opt.tools.64` 进程数 0；不碰 `_tools/spr105_play/` 主窗证据目录。

## 一 14 条 `skill`/`combo` 动作条带落盘（纯新增 14 枚 png）

1. 源目录：`_tools/spr105_art/cand/`（14 枚）。**只复制下列 14 个文件**到 `resources/texture/monsters/`，不得多拷任何文件：

| 目标文件名（`resources/texture/monsters/` 下） | md5-8（落盘后必须逐一全等） |
|---|---|
| `skeleton_king_skill.png` | `8a03a4bd` |
| `skeleton_king_combo.png` | `0a603560` |
| `demon_skill.png` | `3a5f4fde` |
| `demon_combo.png` | `26b3cd74` |
| `dragon_skill.png` | `4dd713c7` |
| `dragon_combo.png` | `932db866` |
| `knight_skill.png` | `4cd84c4f` |
| `knight_combo.png` | `4f32fc56` |
| `zombie_skill.png` | `291305d0` |
| `zombie_combo.png` | `6be6684e` |
| `vampire_skill.png` | `c4accc27` |
| `vampire_combo.png` | `a6c7d8c4` |
| `shadow_skill.png` | `fd271dfa` |
| `shadow_combo.png` | `58234cc9` |

（判收依据：`production/sprint-52/SPR105_主理人核验_美术票1判收_skill与combo动作槽候选_v1.md`，主窗已核 14/14 末格与未裁基帧逐像素等、调色板外颜色 0。）
2. 正常 Godot 导入生成边车：最终 `resources/texture/monsters/` 的 png 数须 **121 → 135**；**新增恰 14 个 `.import` 且内容正常入盘**；**所有旧 `.import` 的 tracked `git diff` 必须为 0**（若导入器顺手改了旧边车，逐字节 `git checkout -- <具体旧.import路径>` 还原并复跑导入幂等确认）；`_remains` 新增 0。
3. `Assets.monster_frames` 槽位断言（headless 探针，报数进简报）：
   - 7 家（`skeleton_king, demon, dragon, knight, zombie, vampire, shadow`）`monster_frames` 均含 `idle/walk/attack/hurt/die/skill/combo` **七槽**；`skill` 与 `combo` 各 **4 帧**、`loop=false`、fps 等于 `Assets.MONSTER_ACTION_FPS["skill"]` / `["combo"]`；原有 5 档帧数/fps/loop 未变。

## 二 场景美术像素候选落盘（4 张已判收 png 覆盖，同尺寸保 `.import` 0 diff）

主理人已在本地纯 Python 做好并亲自目视对比判收通过（新旧对照图见 `_tools/spr105_plan/scene_cands/mock_compare.png` 与 `corner_compare_4x.png`，纯表现像素、无 rng/格坐标/碰撞改动）。把下列 4 个文件复制覆盖到对应 `resources/` 路径：

| 源文件（`_tools/spr105_plan/scene_cands/`） | 目标路径（`resources/texture/` 下） | md5-8 | 说明 |
|---|---|---|---|
| `瓦片.png` | `瓦片.png`（即 `res://resources/texture/瓦片.png`） | `9a09ed01` | 64×64 同尺寸，只改 7 个格 `(0,0),(1,1),(1,2),(0,1),(0,2),(2,1),(2,2)` 像素：去掉底部压边线/相框斜切框/大斜三角/黄虚线框，所有地面格**外圈 2px 统一 `(138,129,117)`**（跨格恒同故平铺无缝）、内圈极轻微斑驳；`WALL_COORD=(3,2)` 及其它格像素 0 改动。 |
| `prop_barrel.png` | `generated/prop_barrel.png` | `f1b4ff62` | 32×32 同尺寸，5 色中仅正红/暗红/亮黄箍映射为风化陶土 `(122,84,70)`／暗褐 `(84,56,48)`／暗米箍 `(164,140,96)`，金属灰与深描边不动。 |
| `prop_barrel_hit.png` | `generated/prop_barrel_hit.png` | `bf6e0452` | 32×32 同尺寸，受击闪色同族降饱和。 |
| `door_closed.png` | `generated/door_closed.png` | `a8c71774` | 32×28 同尺寸，仅门上正红钮 `(200,60,50)`/`(255,120,100)` 降为朱陶 `(134,74,62)`/`(166,98,82)`，门体与 `door_open.png` 不动。 |

（注：表内 4 个源文件全部直接位于 `_tools/spr105_plan/scene_cands/` 根下、**不在**其 `generated/` 子目录——主窗已逐一复算这 4 枚 md5-8 与表全等；只有目标路径的后 3 枚带 `generated/` 前缀。）

- 落盘后逐一复算这 4 个文件 md5-8 与表全等，并验证 **tracked `.import` diff = 0**（只重生成 `.godot/imported/` 缓存；若 `.import` 文本被改须还原并验证画面确实用新像素，可用探针读 `瓦片` 格中心像素断言不再是 `(172,159,149)`）。

## 三 地面/门洞/场外/掉落物代码侧表现调整（严格零 rng／零碰撞／零玩法数值改动）

### A. `_floor_layer`／`_wall_layer` 色与 alpha 双处统一、以及 `FLOOR_TINTS` 微收敛（`game_main.gd`）
- 主窗已查明关键病灶（比单纯 alpha 更隐蔽）：`_floor_layer.modulate`／`_wall_layer.modulate` 全仓**各只有两处赋值**（主窗已 grep 全 `scripts/` 核实无任何 SMOKE 断言钉 `modulate` 原值），且两处互相打架：
  1. `_build_arena`（当前 `:6909-6911`）：floor 用 `FLOOR_TINTS` 且 alpha **0.55**，wall 用 `FLOOR_TINTS.darkened(0.3)`；
  2. `_apply_floor_theme`（当前 `:4573-4577`）：主题层（4 层起 `th` 非空）把 floor 覆写成 `th.tint`（alpha 1.0），更把 wall 覆写成 **`tint.lerp(Color.WHITE, 0.35)`（提亮墙！）**——这就是主题层墙地明度差消失、且 `_apply_floor_theme` 有 30+ 处重入调用导致地面 alpha 在 0.55/1.0 之间跳变的根源。
- 修法（抽三个极小纯函数，两处赋值都改调同一组，彻底杜绝先后顺序与重入跳变）：
  - `_room_tint_now() -> Color`：取 `Data.theme_for_floor(Game.floor_num)`，若非空 `th` 且 `th.has("tint")` 则返回 `th["tint"]`（保留主题层既有色相语义、不碰 `th` 表数据），否则返回 `FLOOR_TINTS[(Game.floor_num - 1) % FLOOR_TINTS.size()]`。**注意**：`_build_arena` 原先用 `FLOOR_TINTS` 在 4+ 层也会被随后的 `_apply_floor_theme` 覆成 `th["tint"]`（你可先在 `_enter_room` 里 grep 确认两者调用顺序写进简报，统一走 `_room_tint_now()` 后无论谁先谁后结果完全一致）。
  - `_floor_modulate_now() -> Color`：`var t := _room_tint_now()` → `return Color(t.r, t.g, t.b, 1.0)`（**alpha 恒 1.0**）。
  - `_wall_modulate_now() -> Color`：`_room_tint_now().darkened(0.38)`（**alpha 恒 1.0，禁写 `t*0.62`**）。
  - 在 `_build_arena` 把 `:6910-6911` 两行替换为 `_floor_layer.modulate = _floor_modulate_now()` 与 `_wall_layer.modulate = _wall_modulate_now()`，并在原注释后追加一行 S105 新裁注记（说明覆盖 SPR50 §H500 k=0.55：作者明确要求场景与背景融洽，地砖格坐标与 `Game.rng` 抽数不变）。
  - 在 `_apply_floor_theme` 把 `:4574-4577` 两个 `if is_instance_valid(...)` 块内的赋值同样换成 `_floor_modulate_now()` 与 `_wall_modulate_now()`（**必须去掉 `tint.lerp(Color.WHITE, 0.35)`**），消除主题层提亮墙与重入跳变。注意 `th.is_empty()` 分支在 `:4553` 早退、1–3 层不进末尾覆写块——为了让 1–3 层与 4+ 层都走统一口径，应把这两个 `modulate` 刷新放在 `if th.is_empty(): ... return` **之前**（紧跟 `:4552` `_bg_apply(th)` 之后即可），这样 1–3 层重入 `_apply_floor_theme` 也不会把 `_build_arena` 的 tint 冲掉。改完删掉末尾原来的两个 `if is_instance_valid(...modulate...)` 块和不再被引用的 `:4573 var tint: Color = th.get("tint", Color.WHITE)`（避免 unused 局部变量警告），并确认 `_apply_floor_theme` 内不再残留任何旧 modulate 赋值。
- `FLOOR_TINTS`（当前 `:68` 起）：主窗已全仓 grep 确认仅 `:68` 定义与 `:6909` 引用（无 `validate.gd`/SMOKE 断言钉原值），请再把 2、3 层蓝/红强偏色收敛为中性微暖冷差：`Color(0.98, 0.99, 1.0)` 与 `Color(1.0, 0.97, 0.94)`（1 层 `(1,1,1)` 不动，其余层先不动并在简报报全表值）。
- 墙地亮度差硬判据：主窗 4× 模拟实测 `darkened(0.38)` 配新地砖墙地平均亮度差 `dL≈40.1`（BEFORE 同模拟 `dL=25.2` 与历史 S101 实测 25.8 吻合）。你要在真窗实截图对 **1 层非主题层与 4 层主题层分别**复测 **墙地平均亮度差 ≥30**（平均亮度用亮度公式 `L=0.2126R+0.7152G+0.0722B` 取 0–255 尺度的均值差）并报实测值（若不足 30 可在 `0.38–0.45` 区间微调 `darkened` 系数并截图证明，禁止 <0.38）。

### B. 门洞豁口门槛垫与场外暗山水收边（独立旁路节点・不进 TileMap／不碰 `_room_nodes`／不碰 `_bg_layer.texture_filter`）
- **严禁给 `_floor_layer` 在门洞 `skip` 格或外圈补格**（会改 `_floor_layer.get_cell_atlas_coords` 的安全格/SC 断言统计），也**严禁改 `_build_arena` 里 `roll`/`_pick_floor()` 的 `Game.rng` 抽数次数与分支阈值**。
- 主窗已核实相机与图层事实（写在这里防踩层级坑）：
  - `camera` 与 `_pcam` 的四界都是 `0/0/704/448`（`:7114-7140`），逻辑视口 `960×540 ÷ ZOOM 3.0 = 320×180` 世界 px（半宽 160×90），正常跟随时视域被夹在场内、越不出去；所以**作者平时看到的「场景外黑块/不融洽」主要就是半透地砖漏出的底图暗部、门洞豁口无砖直接漏 `_bg_layer` 或黑底、以及小地图深底色块**（小地图本票不动）。场外裙边与 cover 外扩属于越界保险，不能替代场内地砖与门洞修复，也不要指望它在常规视角里成为主画面。
  - z 序现值：`_bg_ghost` 在 `-12`、`_bg_layer` 在 `-11`、`_floor_layer` 在 `-10`、`_wall_layer` 在 `-9`、`_residue_layer` 在 `-8`、实体在 `0` 附近。**半透明压暗遮罩若放在 `-12`（`_bg_layer` 下面）根本压不暗 `_bg_layer`**，必须在 `-11` 之上。
- 建两个跨房复用的固定 `Node2D` 容器（只设一次 `z_index`，**都不进 `_room_nodes`**、不进 `entities`、不进 `_floor_layer`，避免换房回收与改变 Main 的直接子节点数）：
  1. **门洞门槛容器 `_arena_trim_layer`（`z_index = -9`）**：在 `_build_arena` 里只清空该容器的子节点（`queue_free`）后按 `gaps` 重填 Sprite2D，容器本身跨房复用不销毁。
     - **门洞门槛地垫**：为每个 `gaps[d]` 对应的 3 个豁口格生成 3 枚 `Sprite2D`，texture 取 `Assets.at(Assets.T_TILES, Rect2(0,0,16,16))`（新 `(0,0)` 无缝砖），`centered = false`（或显式按中心换算，二选一写清且位置精确对齐 16×16 格左顶点），`modulate` 取 `_floor_modulate_now()`。豁口格位置与 `_build_arena` 的 `skip` 条件逐字对齐（顶边 `y=0`、`x∈[mid_w-1, mid_w+1]`；底边 `y=ARENA_H-1` 同 x；左边 `x=0`、`y∈[mid_h-1, mid_h+1]`；右边 `x=ARENA_W-1` 同 y），Sprite2D 世界位置放在对应格左上角 `(cell_x*TILE, cell_y*TILE)`（若 `centered=true` 则加 `(8,8)`）。
     - `z_index=-9` 与墙层同级但**豁口格内本来就没有墙格**（`if skip: continue`），互不重叠；高于 `_floor_layer(-10)`、低于实体，实机截图验证门洞不再漏山水或黑底，而是铺着与地面一致的门槛石（门 `door.gd` Sprite 本身位置不动）。
  2. **场外压暗收边**：
     - 保持 `_bg_layer` 节点本体 `texture_filter = LINEAR_WITH_MIPMAPS` 与 `BG_STEADY_A`/`BG_FADE_SEC` 常数不动（V15/mip 探针不破），把 `_bg_crossfade`（当前 `:12879-12880`）里唯一的 cover 缩放计算目标框由 `ARENA_W*TILE × ARENA_H*TILE`（704×448）**放大为 `const BG_COVER_MARGIN := 192.0` 外扩后的 `(ARENA_W*TILE + 2*BG_COVER_MARGIN) × (ARENA_H*TILE + 2*BG_COVER_MARGIN)`（896×640）**，缩放后仍居中于 `_arena_center()`（`_bg_ghost` 直接复用 `_bg_layer.scale`，所以只改 `_bg_crossfade` 这一处 `s` 计算两处即同步；`:12953` 的 `[SMOKE-BG]` 打印行格式一字不动，只让它自然打出新 scale）。已 grep 全 `scripts/` 无任何断言钉 `[SMOKE-BG]` 的 `scale`/`draw` 数值（只有 `:887` `[SMOKE-BG-MIPS]` 的 filter/mips 探针，不受影响）。
     - 为了让越界可见时「场外暗、场内明、墙框过渡」拉开明度阶梯而不与场内同质：另建**独立固定容器 `z_index = -10`**（在 `_bg_layer -11` **之上**；且因透明空洞严格不遮 `0..704×0..448`，与 `_floor_layer` 同级也不会盖住场内任何像素）铺一张静态生成的 `ImageTexture`（程序生成一次缓存复用、跨房不重建）：尺寸对应 `896×640` 世界 px（居中于 `_arena_center()`），其中 **`Rect2(0,0,704,448)`（含墙场地）严格 alpha=0 全透明**，越界部分从边外 0px 起在 0–48 世界 px 内平滑过渡到固定半透明深色（如 `Color(0.14, 0.13, 0.12, 0.86)` 与下层山水混合，静态 RGBA、无 tween、无每帧变色），使越界露出的山水呈压暗的远山层次而非纯黑块。
     - 若探针要验场外读数：可在探针脚本里临时把相机/ `_pcam` 的 `limit_*` 放宽到 `-192/-192/896/640` 并摆到左上角拍 1 张验证场外 L 与纯黑占比（验完即弃，**生产代码里的 `camera.limit_*` 与 `_pcam.limit_*` 四行一个都不许改**）。场外验收目标：场外界平均 L 目标 55–100、纯黑像素（RGB 全 <8）占比 <5%、静图连拍 10 帧平均亮度波动 <0.5（不闪）；场内地面仍 L≈128 暖灰石地，内外明度差明显。
     - ⛔ 禁给场外遮罩做呼吸/闪烁 tween，⛔ 禁动 `BG_FADE_SEC` 0.4s 交叉淡入逻辑（换房淡入保留且不闪）。

### C. 掉落物图标降噪（`pickup.gd`，不改碰撞半径/磁吸半径/寿命/拾取逻辑）
- 先 grep `validate.gd` 与 `game_main.gd` SMOKE 是否断言 `Pickup` `_sprite` 的 `scale`/`modulate` 原值；若有具体断言钉死则保留原值并把断言位置与原文报主窗（不得为过检改色而删断言）。
- 主窗已 grep `validate.gd` 未见对 `Pickup` `_sprite` scale/modulate 的断言；`pickup.gd` 当前 md5-8 为 `31c358d7`，其 `"ling"` 分支（`:88-89`）设 `_sprite.modulate = Color(0.35, 0.75, 1.0)` 与 `scale = Vector2(0.75, 0.75)`，默认 `_:` 分支只设 `_sprite.texture = Assets.icon(TEX_KEY.get(kind, "diamond"))`、scale 保持默认 `(1,1)`。仅改这两处纯表现属性：
  - `"ling"` 分支：`modulate` 蓝保持 `Color(0.35, 0.75, 1.0)` 不动，`scale` 由 `Vector2(0.75, 0.75)` 微收至 `Vector2(0.7, 0.7)`。
  - `match kind:` 整块结束之后、`var shape := CollisionShape2D.new()` 之前，加：
    ```gdscript
    	if kind == "diamond":
    		_sprite.modulate = Color(0.95, 0.82, 0.55)
    		_sprite.scale = Vector2(0.7, 0.7)
    ```
    （暖铜金把黑白菱形变成金铜小钱，不再是大白黑贴纸；只匹配 `kind == "diamond"`，`heal`/`bomb`/`book`/`ling` 等其余 kind 一律不进）。
  - `CollisionShape2D` 的 `circle.radius = 8.0`、`LING_MAGNET_RADIUS = 48.0`、`LING_GAIN`、`_life`、`position`、掉落数量与 `Game.rng` 调用**一个都不许动**。

### D. 动作触发补强（可选小步，E1 一票否决）
- 14 条落盘后 `skill`/`combo` 槽已能被原生 `_set_act` 命中（远程爆发/leap/dash windup 传 `"skill"`，第 2/4/6 次接触传 `"combo"`）。先测这个原生产面。
- 另查 `slug.gd` 的 `_boss_volley`（约每 3.2s 远程齐射）当前不调 `_set_act`：若你想让远程 Boss 齐射也亮 `skill` 前摇，可在 `_boss_volley` 发射末尾加一次 `_set_act("skill")`（**只动动画状态，⛔ 不碰任何 `Game.rng`/`fx_rng` 调用，⛔ 不改冷却/伤害/弹幕数量**，`slug.gd` 为冻结 `.gd` 但允许改、由主窗统一刷冻结表）。**铁律：加完后 ENVBASE E1 若不等于 `a67ff557`，立即撤掉 `_boss_volley` 这行（14 条 png 落盘与其余场景件本身若 E1 仍保 `a67ff557` 即可保留，若场景件也漂 E1 同样定位到具体件剥离）**。

## 四 必跑验收与简报交付

1. **ENVBASE 全绿**（照票1 验收腿同底座，落 `_tools/spr105_dev_t2/`）：
   - **⛔ 改票1 证据原件**：`_tools/spr105_dev/` 与 `_tools/spr105_judge_t1/` 下的脚本/日志/截图是票1 判收原档，一律只读不覆盖；票2 的 runner/静态尺/探针/截图全部复制新建到 **`_tools/spr105_dev_t2/`**。
   - **层一钉与范围闸须按票2 改写**（票1 `run_s105_t1_e.sh` 里的「在改 5 文件 md5 钉」「tracked 改动恰 5 件」「`resources/` 改动 0」是票1 专属闸，票2 照搬必红）：在 `_tools/spr105_dev_t2/` 新 runner 里改为票2 范围闸——tracked 改动只允许 `game_main.gd`（若改 `slug.gd` 或 `pickup.gd` 也列入白名单，由你起工定死是否加 `_boss_volley` 后明确列出）、14 枚新增动作 png 与其 14 个新 `.import`、4 枚覆盖场景 png（`validate.gd` 若因合理断言适配过须单列并附逐行 diff）；`bullet.gd`/`game_state.gd`/`hud.gd` 用 md5 钉死不变；`scene/`、`project.godot` 0 diff；旧 `.import` diff=0。静态尺复制到 `_tools/spr105_dev_t2/` 后同步更新 `PINS`（保留票1 `slug` 出生/受击/`_die` 3 处 `ai=="boss"` 与 `emit(0.0, max_hp)` 闸不丢）。
   - E1 两路同值 **`a67ff557`**（硬闸，一票否决，判据本体一字不动）；
   - Validate/SMOKE `problems=0`、`done 11`、三族红 = 0；V13/V14/V15、Boss 血条修复（票1 成果无回退）、BGM/空 Tween 修复（票1 成果无回退）全部保持绿。
2. **非 SMOKE 真窗实拍与探针（`--resolution 1280x720`、真菜单开局或可控非 SMOKE 驱动、沙箱 APPDATA、`topmost=False`、实例闸串行、跑后 godot=0、真存档哈希前后不变）**：
   - **第 1 层普通房全景**：至少 2 张不同时刻/位置（含一张有 `zombie`/`goblin` 怪与桶画面），另在**门洞豁口处走到门口拍 1 张**（证明门槛石补齐、不漏底图或黑块）；
   - **第 2 层与第 3 层普通房各 1 张**（证明 2 层泛蓝/3 层泛红收敛、地面同样不透山无相框）；
   - **第 4 层主题层（往生脉）1 张**（证明主题层与非主题层 floor alpha 恒 1.0、wall 统一压暗不再被提亮，多次重入 `_apply_floor_theme` 前后 `modulate` 值不变）；
   - **探针侧放宽相机 limit 的场外验证图 1 张**（只在探针脚本内临时把 `camera` 与 `_pcam` 的 `limit_*` 放宽到 `-192/-192/896/640` 并移到左上角取景拍 1 张；生产 `game_main.gd` 里 `limit_*` 赋值行须 `git diff` 为空）；
   - **4× 局部放大对照**：在简报外另存 `_tools/spr105_dev_t2/shots/zoom_floor_tiles.png`（把真截图一块 4×4 地砖区域再放大 3× 拼出，标「无格缝、无浅相框」），并在脚本里输出 **1 层与 4 层各自实测墙地平均亮度差 ΔL（均须 ≥30）** 与放宽 limit 图里的**场外界平均 L 与纯黑像素占比**（目标 L 55–100、纯黑占比 <5%）及静图连拍 10 帧亮度波动（<0.5）；
   - **动作槽真播实证**：非 SMOKE 摆场/自然战斗让 7 家中的代表（至少 `skeleton_king` Boss 与 `knight`/`demon`/`dragon` 中 3 家）触发 `_set_act`：输出探针计数（触发 `skill` 成功 `_act_on` 次数、`combo` 成功次数、切到 `skill`/`combo` 动画名的拍数），证明不再像票1 自试玩那样「Boss 6 次请求 0 次启动、全程只播 walk」；每张代表怪在 `skill` 或 `combo` 播放中段截 1 张真窗图（文件名标清怪与槽名）。
   - 非 SMOKE 真窗日志 `SCRIPT ERROR=0`、生产路径 `^ERROR=0`（票1 已清零的空 Tween 不许回潮）、BGM 正常 `playing`。
3. **简报**：写 `production/sprint-52/SPR105_简报_票2_skillCombo落盘与场景融洽_编程侧_v1.md`，含：
   - §〇 结论表（14 新 png md5 全对、4 覆盖 png md5 全对、png 数 121→135、新 `.import` 恰 14、旧 `.import` diff=0、E1 双路 `a67ff557`、problems=0/done11/三族0、`_boss_volley` 是否加/是否因 E1 剥离）；
   - §一 改动 `.gd` 逐文件逐行 diff 摘要与 `git diff --stat`（明确区分票1 已有改动与本票新增改动：本票起工时先对 5 个票1 文件 `git diff > _tools/spr105_dev_t2/prediff_t1.patch` 留底，结束时再 `git diff` 对比，只把本票增量列给主窗）；
   - §二 场景与动作槽探针读数（墙地 ΔL 实测、4× 像素中心断言、七槽 fps/帧数/loop 表、动作槽触发与播放拍数表、场外 L/纯黑占比、连拍静态方差）；
   - §三 全部真窗截图路径＋md5-8＋你自己逐张 Read 后的一句话目视结论（你自己也必须先 Read 图确认无相框/无透山/门洞不露底/桶已降饱和）；
   - §四 纪律账（实例闸通过记录、`topmost` 0/0、真存档哈希前后全等、godot 残留 0、0 枪/0 ImageGen/0 中转站、未 commit/push/未刷冻结表、除点名文件外 tracked diff 清单）。
