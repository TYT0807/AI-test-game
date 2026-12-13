# SPR47 编程侧普查 · `ZOOM` 依赖点全量 ＋ 双列倍率表（S47-A 交付④ ＋ 交付① v3・路线丁）

> 出件：编程侧 ・ 扫描时刻 2026-12-10 12:53:08 ・ 刀号 r273（`r270`＝普查 v1・`r270b`＝普查 v2・`r270c`＝v2 勘误 run1/run2）
> 正典＝`SPR47_设计实稿_世界尺度换代与真点同轴_v1.md` **§十**（现扫 `af21a8dd`/21337B/LF211）・本文 ⛔ 覆盖 §三/§八/§九 的推荐档・只做「算账」与「列点」・⛔ 实现。
> **v1/v2 表的「×4」列作废**：丁档主角 `scale 0.25→0.5`（×2）・敌人/NPC/拾取 `1.0→0.5`（×0.5）・`TILE`/`ARENA` 数值不变・`ZOOM` 从常量变运行时整数阶梯。

## 〇、被扫件身份（现扫）

| 件 | md5_8/B/LF/CR |
|---|---|
| `scripts/game_main.gd` | 7a536120/544790B/LF10756/CR10756 |
| `scripts/player.gd` | 163a94d5/169999B/LF3314/CR0 |
| `scripts/slug.gd` | 5d16310a/47659B/LF1218/CR0 |
| `scripts/boss.gd` | 0bab1e33/32927B/LF937/CR0 |
| `scripts/pickup.gd` | a6ec1598/7081B/LF218/CR0 |
| `scripts/ally.gd` | 86c9466a/2292B/LF72/CR0 |
| `scripts/data.gd` | ac37e52d/48586B/LF835/CR0 |
| `scripts/assets.gd` | 0056ac94/27985B/LF670/CR0 |
| `scripts/merchant.gd` | 92242d06/943B/LF32/CR0 |
| `project.godot` | eed0440a/1280B/LF52/CR0 |
| `scene/game.tscn` | e6fcf64d/200B/LF6/CR0 |

## 一、§10.2 档位独立复算（我算的 vs 你写的）

| 窗口 | T | ZOOM | 主角物理高 | 占屏 f | 视野（格） | 地砖物理边长 | 对账 |
|---|---|---|---|---|---|---|---|
| 1280x720 | 1 | 2 | 128 px | 17.8% | 40.0 | 32 px | 🔴 (1, '2', 128, '17.8', '40.0', 32) vs (1, '2', 128, '17.8', '40', 32) |
| 1920x1080 | 2 | 4 | 256 px | 23.7% | 30.0 | 64 px | 🔴 (2, '4', 256, '23.7', '30.0', 64) vs (2, '4', 256, '23.7', '30', 64) |
| 2560x1440 | 3 | 6 | 384 px | 26.7% | 26.7 | 96 px | ✅ 逐字段全等 |
| 3840x2160 | 4 | 8 | 512 px | 23.7% | 30.0 | 128 px | 🔴 (4, '8', 512, '23.7', '30.0', 128) vs (4, '8', 512, '23.7', '30', 128) |

⇒ §10.2 四档 **有档不复现（见上🔴）**（口径＝T/ZOOM/主角物理高/占屏/视野格/地砖六字段逐字比）・推导式全部来自 §10.2 首行（`T=max(1,round(0.24×h/128))`、`ZOOM=T/scale`、`scale=0.5`）。

### 1.1 丁档的实质（与甲/乙的差别在哪）

- `k_phys ≡ 1` ⇒ **视口缩放这一层被拿掉**，清晰度完全由 `ZOOM`（整数）决定 ⇒ 「整链」从**窗口比例巧合**变成**代码保证**。
- 主角世界高 32 → **64 世界px（4 格）**・敌人 `self.scale` ×0.5 后世界高减半・`TILE` 仍 16 世界px。
- ⚠ 视野随窗口 40/30/26.7/30 格（1440p 反而比 1080p 小）——这是阶梯 `round()` 的锯齿・不是 bug・但**关卡难度与视野相关**（弹幕密度、刷怪距离）⇒ 需人判是否给「视野一致」上信箱。

## 二、`ZOOM` 依赖点全量普查（逐条）

| # | 文件:行 | 类别 | 丁档要不要动 | 依据 | 原句 |
|---|---|---|---|---|---|
| 1 | `scripts/game_main.gd:67` | ZOOM 常量本体 | **必改** | 丁档要它从常量变运行时整数阶梯（§10.4-1）・⛔ 保留常量形态 | `const ZOOM := 3.0` |
| 2 | `scripts/game_main.gd:579` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.offset = Vector2(Game.fx_rng.randf_range(-s, s), Game.fx_rng.randf_range(-s, s))` |
| 3 | `scripts/game_main.gd:618` | 屏幕中心 | **只登记** | 探针用・单位世界px | `player.global_position.round(), camera.get_screen_center_position().round()])` |
| 4 | `scripts/game_main.gd:643` | 屏幕取图（物理px） | **不必改** | 取的是落盘物理像素・自动随窗口 | `var img := get_viewport().get_texture().get_image()` |
| 5 | `scripts/game_main.gd:1258` | canvas 变换换算 | **需人判** | 运行时自动跟随新 ZOOM・但 V-12 的像素级断言基线全部要重算（属主理人裁口径） | `var xform := get_viewport().get_canvas_transform() * spr.global_transform` |
| 6 | `scripts/game_main.gd:1471` | 视口/窗口尺寸读取 | **必改口径** | 丁档 `viewport ＝ 窗口`・`k_phys ≡ 1`・刀 B 裁-3 定的 `k_phys=root.x/visible.x` 公式在丁档恒＝1（要显式改写文档口径） | `var v12_vp := get_viewport().get_visible_rect().size` |
| 7 | `scripts/game_main.gd:1487` | 文本/注释里的 ZOOM | **只登记** | 注释与调试打印・语义要随档位表改述・归主理人文档面 | `_smoke_frame, int(Game.rng.seed), v12_vp, ZOOM, str(hud.visible), _v12_pose(v12_t),` |
| 8 | `scripts/game_main.gd:1488` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.global_position, camera.offset, _trauma, str(pl.autopilot), str(pl.control_locked), _spawn_cd])` |
| 9 | `scripts/game_main.gd:4916` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.position = player.position` |
| 10 | `scripts/game_main.gd:5423` | camera.zoom 赋值 | **必改** | 每次 ZOOM 变档都要重赋・且 ⛔ 只在 _ready 赋一次（resize 后要重算） | `camera.zoom = Vector2(ZOOM, ZOOM)` |
| 11 | `scripts/game_main.gd:5424` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.limit_left = 0` |
| 12 | `scripts/game_main.gd:5425` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.limit_top = 0` |
| 13 | `scripts/game_main.gd:5426` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.limit_right = ARENA_W * TILE` |
| 14 | `scripts/game_main.gd:5427` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.limit_bottom = ARENA_H * TILE` |
| 15 | `scripts/game_main.gd:5428` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.position = player.position` |
| 16 | `scripts/game_main.gd:5431` | 相机位置/抖动/边界 | **需人判** | 世界px 语义不变・但 `camera.offset` 抖幅的物理量＝s×ZOOM 会变档跳（§10.4-5 要重置相机相位） | `camera.make_current()` |
| 17 | `scripts/game_main.gd:5436` | _pcam.zoom 赋值 | **必改** | ⚠ 与 camera.zoom 成对：`:5436` 注释自证「pcam 会接管 Camera2D 的 zoom」・⛔ 只改一处＝被 pcam 覆盖 | `_pcam.zoom = Vector2(ZOOM, ZOOM)  # pcam 会接管 Camera2D 的 zoom` |
| 18 | `scripts/game_main.gd:10162` | 屏幕取图（物理px） | **不必改** | 取的是落盘物理像素・自动随窗口 | `var img: Image = get_viewport().get_texture().get_image()` |
| 19 | `scripts/game_state.gd:230` | 全局鼠标（世界px） | **不必改** | 引擎已按 camera.zoom 折算・⛔ 手动再除 ZOOM（代码现扫无手动除） | `_r106_store_input(action_name, pl._aim, pl.get_global_mouse_position(), false)` |
| 20 | `scripts/player.gd:1047` | 全局鼠标（世界px） | **不必改** | 引擎已按 camera.zoom 折算・⛔ 手动再除 ZOOM（代码现扫无手动除） | `_aim = (get_global_mouse_position() - global_position).normalized()` |
| 21 | `scripts/player.gd:1492` | 全局鼠标（世界px） | **不必改** | 引擎已按 camera.zoom 折算・⛔ 手动再除 ZOOM（代码现扫无手动除） | `target = _r106_replay_bomb_target if replay_bomb else get_global_mouse_position()` |
| 22 | `scripts/upgrade_panel.gd:208` | 屏幕取图（物理px） | **不必改** | 取的是落盘物理像素・自动随窗口 | `var img := get_viewport().get_texture().get_image()` |

addons 侧（⛔ 动・只读登记）：

| # | 文件:行 | 原句 |
|---|---|---|
| 1 | `addons/phantom_camera/scripts/panel/viewfinder/viewfinder.gd:158` | `_camera_2d.zoom = pcam_host.camera_2d.zoom` |
| 2 | `addons/phantom_camera/scripts/panel/viewfinder/viewfinder.gd:415` | `_camera_2d.zoom = pcam_host.camera_2d.zoom` |
| 3 | `addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd:661` | `_camera_zoom = camera_2d.zoom` |
| 4 | `addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd:887` | `camera_2d.zoom = _active_pcam_2d.zoom` |
| 5 | `addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd:969` | `camera_2d.zoom = _tween_interpolate_value(` |
| 6 | `addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd:971` | `_active_pcam_2d.zoom,` |

## 三、双列倍率表（主角 ×2 ／ 敌人 ×0.5 ・逐条）

| # | 文件:行 | 侧 | 倍率 | 现值 | 新值 | 原行 |
|---|---|---|---|---|---|---|
| 1 | `scripts/ally.gd:7` | 敌人侧 | ×0.5 | `30.0` | `15` | `const LIFE := 30.0` |
| 2 | `scripts/ally.gd:8` | 敌人侧 | ×0.5 | `2.0` | `1` | `const CONTACT_DMG := 2.0` |
| 3 | `scripts/ally.gd:10` | 敌人侧 | ×0.5 | `85.0` | `85/2` | `var speed := 85.0` |
| 4 | `scripts/ally.gd:12` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _hit_cd := 0.0` |
| 5 | `scripts/ally.gd:13` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _bob := 0.0` |
| 6 | `scripts/ally.gd:23` | 主角侧 | ×2 | `7.0` | `14` | `circle.radius = 7.0` |
| 7 | `scripts/answer_director.gd:7` | UI 侧 | ×1（独立尺度批） | `5` | `5` | `const ECHO_BEATS := 5` |
| 8 | `scripts/answer_director.gd:8` | UI 侧 | ×1（独立尺度批） | `12` | `12` | `const ECHO_BEAT_FRAMES := 12` |
| 9 | `scripts/answer_director.gd:9` | UI 侧 | ×1（独立尺度批） | `36` | `36` | `const GATE_FRAMES := 36` |
| 10 | `scripts/answer_director.gd:10` | UI 侧 | ×1（独立尺度批） | `6` | `6` | `const ACTIVE_FRAMES := 6` |
| 11 | `scripts/answer_director.gd:11` | UI 侧 | ×1（独立尺度批） | `18` | `18` | `const PUNISH_FRAMES := 18` |
| 12 | `scripts/answer_director.gd:12` | UI 侧 | ×1（独立尺度批） | `150` | `150` | `const WATCHDOG_FRAMES := 150` |
| 13 | `scripts/answer_director.gd:15` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var page_index := 0` |
| 14 | `scripts/answer_director.gd:16` | UI 侧 | ×1（独立尺度批） | `3` | `3` | `var rules := 3` |
| 15 | `scripts/answer_director.gd:17` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var beat := 0` |
| 16 | `scripts/answer_director.gd:18` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var echo_clock := 0` |
| 17 | `scripts/answer_director.gd:19` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var windup := 0` |
| 18 | `scripts/answer_director.gd:20` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var active := 0` |
| 19 | `scripts/answer_director.gd:21` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var recovery := 0` |
| 20 | `scripts/answer_director.gd:25` | UI 侧 | ×1（独立尺度批） | `90.0` | `90` | `var gate_range := 90.0` |
| 21 | `scripts/answer_director.gd:26` | UI 侧 | ×1（独立尺度批） | `120.0` | `120` | `var gate_arc := 120.0` |
| 22 | `scripts/answer_director.gd:27` | UI 侧 | ×1（独立尺度批） | `2.0` | `2` | `var gate_width := 2.0` |
| 23 | `scripts/answer_director.gd:28` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var gate_watchdog_frames := 0` |
| 24 | `scripts/answer_director.gd:34` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var choice := 0` |
| 25 | `scripts/answer_director.gd:43` | UI 侧 | ×1（独立尺度批） | `0 8` | `0 / 8` | `page_area.position = Vector2(0, 8)` |
| 26 | `scripts/answer_director.gd:48` | 主角侧 | ×2 | `26.0` | `52` | `circle.radius = 26.0` |
| 27 | `scripts/answer_director.gd:320` | UI 侧 | ×1（独立尺度批） | `-18 -24 36` | `-18 / -24 / 36` | `var rect := Rect2(Vector2(-18, -24), Vector2(36, 48))` |
| 28 | `scripts/answer_director.gd:324` | UI 侧 | ×1（独立尺度批） | `-10 -14 8` | `-10 / -14 / 8` | `draw_line(Vector2(-10, -14 + i * 8), Vector2(10, -14 + i * 8), Color(0.45, 0.36, 0.52), 1.0)` |
| 29 | `scripts/answer_director.gd:325` | 主角侧 | ×2 | `0 18 3.0` | `0 / 36 / 6` | `draw_circle(Vector2(0, 18), 3.0, Color(0.55, 0.32, 0.68))` |
| 30 | `scripts/answer_director.gd:335` | UI 侧 | ×1（独立尺度批） | `18.0 10.0` | `18 / 10` | `var radius := 18.0 + float(i) * 10.0` |
| 31 | `scripts/answer_director.gd:336` | UI 侧 | ×1（独立尺度批） | `0.18 0.12` | `9/50 / 3/25` | `var alpha := 0.18 + float(i) * 0.12` |
| 32 | `scripts/answer_director.gd:345` | UI 侧 | ×1（独立尺度批） | `10 0 10` | `10 / 0 / 10` | `draw_line(player_pos - Vector2(10, 0), player_pos + Vector2(10, 0), Color(0.95, 0.86, 0.62, 0.7), 2.0)` |
| 33 | `scripts/answer_director.gd:351` | UI 侧 | ×1（独立尺度批） | `-72.0 0 72.0` | `-72 / 0 / 72` | `var x := -72.0 if i == 0 else 72.0` |
| 34 | `scripts/answer_director.gd:352` | UI 侧 | ×1（独立尺度批） | `30 -34 60` | `30 / -34 / 60` | `var rect := Rect2(Vector2(x - 30, -34), Vector2(60, 68))` |
| 35 | `scripts/answer_director.gd:356` | UI 侧 | ×1（独立尺度批） | `-2 0 18` | `-2 / 0 / 18` | `_text(Vector2(x, -2), "收下" if i == 0 else "合上", 18, edge)` |
| 36 | `scripts/answer_director.gd:357` | UI 侧 | ×1（独立尺度批） | `0 58 14` | `0 / 58 / 14` | `_text(Vector2(0, 58), "← → 选择 · Enter 确认 · Esc 合上", 14, Color(0.78, 0.72, 0.86))` |
| 37 | `scripts/answer_director.gd:362` | UI 侧 | ×1（独立尺度批） | `-24.0 24.0` | `-24 / 24` | `var x := -24.0 + float(i) * 24.0` |
| 38 | `scripts/answer_director.gd:364` | UI 侧 | ×1（独立尺度批） | `8 -52 8` | `8 / -52 / 8` | `draw_line(Vector2(x - 8, -52), Vector2(x + 8, -52), color, 3.0)` |
| 39 | `scripts/assets.gd:49` | 图集侧 | ×1（⛔ 代码换算） | `32` | `32` | `const S_CELL := 32` |
| 40 | `scripts/assets.gd:50` | 图集侧 | ×1（⛔ 代码换算） | `0` | `0` | `const S_ROW_RUSHER := 0` |
| 41 | `scripts/assets.gd:51` | 图集侧 | ×1（⛔ 代码换算） | `1` | `1` | `const S_ROW_BRUTE := 1` |
| 42 | `scripts/assets.gd:52` | 图集侧 | ×1（⛔ 代码换算） | `2` | `2` | `const S_ROW_SPIT := 2` |
| 43 | `scripts/assets.gd:53` | 图集侧 | ×1（⛔ 代码换算） | `3` | `3` | `const S_ROW_ELITE := 3` |
| 44 | `scripts/assets.gd:54` | 图集侧 | ×1（⛔ 代码换算） | `4` | `4` | `const S_ROW_BOMBER := 4` |
| 45 | `scripts/assets.gd:55` | 图集侧 | ×1（⛔ 代码换算） | `5` | `5` | `const S_ROW_GIB := 5` |
| 46 | `scripts/assets.gd:59` | 图集侧 | ×1（⛔ 代码换算） | `0 0 16` | `0 / 0 / 16` | `"clock": Rect2(0, 0, 16, 16),` |
| 47 | `scripts/assets.gd:60` | 图集侧 | ×1（⛔ 代码换算） | `0 16 16` | `0 / 16 / 16` | `"face": Rect2(0, 16, 16, 16),` |
| 48 | `scripts/assets.gd:61` | 图集侧 | ×1（⛔ 代码换算） | `16 16 16` | `16 / 16 / 16` | `"dot": Rect2(16, 16, 16, 16),` |
| 49 | `scripts/assets.gd:62` | 图集侧 | ×1（⛔ 代码换算） | `0 32 16` | `0 / 32 / 16` | `"boots": Rect2(0, 32, 16, 16),` |
| 50 | `scripts/assets.gd:63` | 图集侧 | ×1（⛔ 代码换算） | `16 32 16` | `16 / 32 / 16` | `"ears": Rect2(16, 32, 16, 16),` |
| 51 | `scripts/assets.gd:64` | 图集侧 | ×1（⛔ 代码换算） | `32 32 16` | `32 / 32 / 16` | `"diamond": Rect2(32, 32, 16, 16),` |
| 52 | `scripts/assets.gd:65` | 图集侧 | ×1（⛔ 代码换算） | `0 48 16` | `0 / 48 / 16` | `"bunny": Rect2(0, 48, 16, 16),` |
| 53 | `scripts/assets.gd:66` | 图集侧 | ×1（⛔ 代码换算） | `16 48 16` | `16 / 48 / 16` | `"cards": Rect2(16, 48, 16, 16),` |
| 54 | `scripts/assets.gd:67` | 图集侧 | ×1（⛔ 代码换算） | `32 48 16` | `32 / 48 / 16` | `"chest": Rect2(32, 48, 16, 16),` |
| 55 | `scripts/assets.gd:68` | 图集侧 | ×1（⛔ 代码换算） | `0 64 16` | `0 / 64 / 16` | `"bomb": Rect2(0, 64, 16, 16),` |
| 56 | `scripts/assets.gd:69` | 图集侧 | ×1（⛔ 代码换算） | `16 64 16` | `16 / 64 / 16` | `"book": Rect2(16, 64, 16, 16),` |
| 57 | `scripts/assets.gd:70` | 图集侧 | ×1（⛔ 代码换算） | `32 64 16` | `32 / 64 / 16` | `"gold": Rect2(32, 64, 16, 16),` |
| 58 | `scripts/assets.gd:72` | 图集侧 | ×1（⛔ 代码换算） | `16 1 48` | `16 / 1 / 48` | `const HP_BAR_RECT := Rect2(16, 1, 48, 14)` |
| 59 | `scripts/assets.gd:75` | 图集侧 | ×1（⛔ 代码换算） | `48` | `48` | `const BOOM_FRAME := 48` |
| 60 | `scripts/assets.gd:78` | 图集侧 | ×1（⛔ 代码换算） | `0 80 32` | `0 / 80 / 32` | `const DYN_CRATE := [Rect2(0, 80, 32, 16), Rect2(32, 80, 32, 16)]` |
| 61 | `scripts/assets.gd:79` | 图集侧 | ×1（⛔ 代码换算） | `0 0 32` | `0 / 0 / 32` | `const DYN_ALARM := [Rect2(0, 0, 32, 16), Rect2(32, 0, 32, 16)]` |
| 62 | `scripts/assets.gd:80` | 图集侧 | ×1（⛔ 代码换算） | `0 64 32` | `0 / 64 / 32` | `const DYN_SCREEN := [Rect2(0, 64, 32, 16), Rect2(32, 64, 32, 16)]` |
| 63 | `scripts/assets.gd:83` | 图集侧 | ×1（⛔ 代码换算） | `0 0 1` | `0 / 0 / 1` | `const TILE_FLOORS := [Vector2i(0, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(0, 1), Vector2i(0, 2)]` |
| 64 | `scripts/assets.gd:85` | 图集侧 | ×1（⛔ 代码换算） | `2 1` | `2 / 1` | `const TILE_HAZARD := Vector2i(2, 1)` |
| 65 | `scripts/assets.gd:86` | 图集侧 | ×1（⛔ 代码换算） | `2 2` | `2 / 2` | `const TILE_CABLE := Vector2i(2, 2)` |
| 66 | `scripts/assets.gd:87` | 图集侧 | ×1（⛔ 代码换算） | `2 3` | `2 / 3` | `const TILE_TRIM := Vector2i(2, 3)` |
| 67 | `scripts/assets.gd:88` | 敌人侧 | ×0.5 | `3 2` | `3/2 / 1` | `const TILE_WALL := Vector2i(3, 2)` |
| 68 | `scripts/assets.gd:89` | 图集侧 | ×1（⛔ 代码换算） | `3 0` | `3 / 0` | `const TILE_VOID := Vector2i(3, 0)` |
| 69 | `scripts/assets.gd:92` | 图集侧 | ×1（⛔ 代码换算） | `2 1 12` | `2 / 1 / 12` | `const TURRET_FRAME_A := Rect2(2, 1, 12, 30)` |
| 70 | `scripts/assets.gd:93` | 图集侧 | ×1（⛔ 代码换算） | `50 1 12` | `50 / 1 / 12` | `const TURRET_FRAME_A2 := Rect2(50, 1, 12, 30)` |
| 71 | `scripts/assets.gd:94` | 图集侧 | ×1（⛔ 代码换算） | `34 2 12` | `34 / 2 / 12` | `const TURRET_SHOT_RECT := Rect2(34, 2, 12, 18)` |
| 72 | `scripts/assets.gd:217` | 图集侧 | ×1（⛔ 代码换算） | `` | `` | `return Rect2(col * S_CELL, row * S_CELL, S_CELL, S_CELL)` |
| 73 | `scripts/assets.gd:223` | 图集侧 | ×1（⛔ 代码换算） | `32` | `32` | `const HERO_CELL := 32` |
| 74 | `scripts/assets.gd:229` | 图集侧 | ×1（⛔ 代码换算） | `4` | `4` | `const HERO_COLS := 4` |
| 75 | `scripts/assets.gd:230` | 图集侧 | ×1（⛔ 代码换算） | `20` | `20` | `const HERO_ROWS := 20` |
| 76 | `scripts/assets.gd:258` | 图集侧 | ×1（⛔ 代码换算） | `128` | `128` | `const HERO_ATLAS_CELL := 128` |
| 77 | `scripts/assets.gd:302` | 图集侧 | ×1（⛔ 代码换算） | `` | `` | `a.region = Rect2(c * HERO_ATLAS_CELL, row * HERO_ATLAS_CELL, HERO_ATLAS_CELL, HERO_ATLAS_CELL)` |
| 78 | `scripts/assets.gd:309` | 图集侧 | ×1（⛔ 代码换算） | `0 1` | `0 / 1` | `"down": return Vector2i(0, 1)` |
| 79 | `scripts/assets.gd:310` | 图集侧 | ×1（⛔ 代码换算） | `1 1` | `1 / 1` | `"downright": return Vector2i(1, 1)` |
| 80 | `scripts/assets.gd:311` | 图集侧 | ×1（⛔ 代码换算） | `1 0` | `1 / 0` | `"right": return Vector2i(1, 0)` |
| 81 | `scripts/assets.gd:312` | 图集侧 | ×1（⛔ 代码换算） | `1 -1` | `1 / -1` | `"upright": return Vector2i(1, -1)` |
| 82 | `scripts/assets.gd:313` | 图集侧 | ×1（⛔ 代码换算） | `0 -1` | `0 / -1` | `"up": return Vector2i(0, -1)` |
| 83 | `scripts/assets.gd:314` | 图集侧 | ×1（⛔ 代码换算） | `0 1` | `0 / 1` | `return Vector2i(0, 1)` |
| 84 | `scripts/assets.gd:321` | 图集侧 | ×1（⛔ 代码换算） | `0 0` | `0 / 0` | `0: return Vector2i(0, col)` |
| 85 | `scripts/assets.gd:322` | 图集侧 | ×1（⛔ 代码换算） | `1 0 -1` | `1 / 0 / -1` | `1: return Vector2i(0, -1 if col == 0 else col - 1)` |
| 86 | `scripts/assets.gd:323` | 图集侧 | ×1（⛔ 代码换算） | `2 -2 0` | `2 / -2 / 0` | `2: return Vector2i(-2 + col, 0)` |
| 87 | `scripts/assets.gd:324` | 图集侧 | ×1（⛔ 代码换算） | `3 0 1` | `3 / 0 / 1` | `3: return Vector2i(0, 1 + col * 2)` |
| 88 | `scripts/assets.gd:329` | 图集侧 | ×1（⛔ 代码换算） | `` | `` | `img.fill_rect(Rect2i(ox, oy, HERO_CELL, HERO_CELL), HERO_FILL)` |
| 89 | `scripts/assets.gd:330` | 图集侧 | ×1（⛔ 代码换算） | `1` | `1` | `img.fill_rect(Rect2i(ox, oy, HERO_CELL, 1), HERO_EDGE)` |
| 90 | `scripts/assets.gd:331` | 图集侧 | ×1（⛔ 代码换算） | `1 1` | `1 / 1` | `img.fill_rect(Rect2i(ox, oy + HERO_CELL - 1, HERO_CELL, 1), HERO_EDGE)` |
| 91 | `scripts/assets.gd:332` | 图集侧 | ×1（⛔ 代码换算） | `1` | `1` | `img.fill_rect(Rect2i(ox, oy, 1, HERO_CELL), HERO_EDGE)` |
| 92 | `scripts/assets.gd:333` | 图集侧 | ×1（⛔ 代码换算） | `1 1` | `1 / 1` | `img.fill_rect(Rect2i(ox + HERO_CELL - 1, oy, 1, HERO_CELL), HERO_EDGE)` |
| 93 | `scripts/assets.gd:354` | 图集侧 | ×1（⛔ 代码换算） | `2` | `2` | `var cols: int = 2 if HERO_FAMS[mi] == "idle" else HERO_COLS` |
| 94 | `scripts/assets.gd:377` | 图集侧 | ×1（⛔ 代码换算） | `2` | `2` | `var cols: int = 2 if fam == "idle" else HERO_COLS` |
| 95 | `scripts/assets.gd:383` | 图集侧 | ×1（⛔ 代码换算） | `` | `` | `rects.append(Rect2(col * HERO_CELL, row * HERO_CELL, HERO_CELL, HERO_CELL))` |
| 96 | `scripts/assets.gd:384` | 图集侧 | ×1（⛔ 代码换算） | `3.0` | `3` | `var fps := 3.0` |
| 97 | `scripts/assets.gd:421` | 图集侧 | ×1（⛔ 代码换算） | `0 32 32` | `0 / 32 / 32` | `Rect2(0, row * 32, 32, 32), Rect2(32, row * 32, 32, 32), Rect2(64, row * 32, 32, 32)], 9.0, true)` |
| 98 | `scripts/assets.gd:423` | 图集侧 | ×1（⛔ 代码换算） | `0 5 32` | `0 / 5 / 32` | `Rect2(0, 5 * 32, 32, 32), Rect2(32, 5 * 32, 32, 32), Rect2(64, 5 * 32, 32, 32)], 10.0, false)` |
| 99 | `scripts/assets.gd:445` | 图集侧 | ×1（⛔ 代码换算） | `0 0 0` | `0 / 0 / 0` | `_add_anim(f, T_BOOM, "spark", [Rect2(0, 0, BOOM_FRAME, BOOM_FRAME), Rect2(BOOM_FRAME, 0, BOOM_FRAME, BOO` |
| 100 | `scripts/assets.gd:447` | 图集侧 | ×1（⛔ 代码换算） | `2 0` | `2 / 0` | `Rect2(BOOM_FRAME * 2, 0, BOOM_FRAME, BOOM_FRAME),` |
| 101 | `scripts/assets.gd:448` | 图集侧 | ×1（⛔ 代码换算） | `3 0` | `3 / 0` | `Rect2(BOOM_FRAME * 3, 0, BOOM_FRAME, BOOM_FRAME),` |
| 102 | `scripts/assets.gd:449` | 图集侧 | ×1（⛔ 代码换算） | `4 0` | `4 / 0` | `Rect2(BOOM_FRAME * 4, 0, BOOM_FRAME, BOOM_FRAME),` |
| 103 | `scripts/attack_tell.gd:4` | 世界侧 | ×1（数值不变） | `2.0` | `2` | `const LINE_WIDTH := 2.0` |
| 104 | `scripts/attack_tell.gd:5` | 世界侧 | ×1（数值不变） | `0.18` | `9/50` | `const FILL_ALPHA := 0.18` |
| 105 | `scripts/attack_tell.gd:6` | 世界侧 | ×1（数值不变） | `35` | `35` | `const DRAW_Z := 35` |
| 106 | `scripts/attack_tell.gd:17` | 世界侧 | ×1（数值不变） | `0` | `0` | `var windup_frames := 0` |
| 107 | `scripts/attack_tell.gd:18` | 世界侧 | ×1（数值不变） | `0` | `0` | `var advanced_frames := 0` |
| 108 | `scripts/attack_tell.gd:19` | 世界侧 | ×1（数值不变） | `0` | `0` | `var active_frames := 0` |
| 109 | `scripts/attack_tell.gd:20` | 世界侧 | ×1（数值不变） | `0` | `0` | `var recovery_frames := 0` |
| 110 | `scripts/attack_tell.gd:24` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _range := 0.0` |
| 111 | `scripts/attack_tell.gd:25` | 世界侧 | ×1（数值不变） | `2.0` | `2` | `var _width := 2.0` |
| 112 | `scripts/attack_tell.gd:26` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _arc := 0.0` |
| 113 | `scripts/attack_tell.gd:27` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _radius := 0.0` |
| 114 | `scripts/attack_tell.gd:30` | 世界侧 | ×1（数值不变） | `90.0` | `90` | `var _gap_deg := 90.0` |
| 115 | `scripts/attack_tell.gd:31` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _rotation_speed_frames := 0` |
| 116 | `scripts/attack_tell.gd:32` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _active_elapsed := 0` |
| 117 | `scripts/attack_tell.gd:221` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var distance := 0.0` |
| 118 | `scripts/attack_tell.gd:278` | 世界侧 | ×1（数值不变） | `0 -7 7` | `0 / -7 / 7` | `var diamond := PackedVector2Array([_origin + Vector2(0, -7), _origin + Vector2(7, 0), _origin + Vector2(` |
| 119 | `scripts/attack_tell.gd:306` | 世界侧 | ×1（数值不变） | `` | `` | `draw_line(_origin - Vector2(cross, cross), _origin + Vector2(cross, cross), edge, LINE_WIDTH, false)` |
| 120 | `scripts/attack_tell.gd:307` | 世界侧 | ×1（数值不变） | `` | `` | `draw_line(_origin + Vector2(-cross, cross), _origin + Vector2(cross, -cross), edge, LINE_WIDTH, false)` |
| 121 | `scripts/attack_tell.gd:315` | 世界侧 | ×1（数值不变） | `0 0` | `0 / 0` | `draw_line(_origin - Vector2(cross, 0), _origin + Vector2(cross, 0), edge, LINE_WIDTH, false)` |
| 122 | `scripts/attack_tell.gd:316` | 世界侧 | ×1（数值不变） | `0 0` | `0 / 0` | `draw_line(_origin - Vector2(0, cross), _origin + Vector2(0, cross), edge, LINE_WIDTH, false)` |
| 123 | `scripts/attack_tell.gd:317` | 世界侧 | ×1（数值不变） | `0 12.0` | `0 / 12` | `var shadow := _origin + Vector2(0, -_radius - 12.0)` |
| 124 | `scripts/attack_tell.gd:319` | 世界侧 | ×1（数值不变） | `0 0.32 0` | `0 / 8/25 / 0` | `_dashed_line(shadow + Vector2(0, _radius * 0.32), _origin - Vector2(0, _radius), edge, 4.0, 5.0)` |
| 125 | `scripts/bomb.gd:5` | 世界侧 | ×1（数值不变） | `46.0` | `46` | `var radius := 46.0` |
| 126 | `scripts/bomb.gd:6` | 世界侧 | ×1（数值不变） | `6.0` | `6` | `var dmg := 6.0` |
| 127 | `scripts/bomb.gd:9` | 世界侧 | ×1（数值不变） | `0.5` | `1/2` | `var _fuse := 0.5` |
| 128 | `scripts/boss.gd:10` | 敌人侧 | ×0.5 | `3.0` | `3/2` | `const BOSS_SKILL_INTERVAL := 3.0` |
| 129 | `scripts/boss.gd:11` | 敌人侧 | ×0.5 | `1.6` | `4/5` | `const INTRO_DUR := 1.6` |
| 130 | `scripts/boss.gd:12` | 敌人侧 | ×0.5 | `64.0` | `32` | `const SHIELD_RADIUS := 64.0` |
| 131 | `scripts/boss.gd:13` | 敌人侧 | ×0.5 | `1.2` | `3/5` | `const DYING_DUR := 1.2` |
| 132 | `scripts/boss.gd:14` | 敌人侧 | ×0.5 | `60` | `30` | `const CORE_EXPOSURE_FRAMES := 60` |
| 133 | `scripts/boss.gd:15` | 敌人侧 | ×0.5 | `3` | `3/2` | `const BREAK_THRESHOLD := 3` |
| 134 | `scripts/boss.gd:18` | 敌人侧 | ×0.5 | `3.0` | `3/2` | `var skill_interval := 3.0` |
| 135 | `scripts/boss.gd:24` | 敌人侧 | ×0.5 | `320.0` | `160` | `var max_hp := 320.0` |
| 136 | `scripts/boss.gd:25` | 敌人侧 | ×0.5 | `320.0` | `160` | `var hp := 320.0` |
| 137 | `scripts/boss.gd:26` | 敌人侧 | ×0.5 | `2` | `1` | `var dmg := 2` |
| 138 | `scripts/boss.gd:27` | 敌人侧 | ×0.5 | `40` | `20` | `var xp_value := 40` |
| 139 | `scripts/boss.gd:28` | 敌人侧 | ×0.5 | `2000` | `1000` | `var score_value := 2000` |
| 140 | `scripts/boss.gd:34` | 敌人侧 | ×0.5 | `42.0` | `21` | `var speed := 42.0` |
| 141 | `scripts/boss.gd:36` | 敌人侧 | ×0.5 | `1` | `1/2` | `var _floor_num := 1` |
| 142 | `scripts/boss.gd:42` | 敌人侧 | ×0.5 | `0.0` | `0` | `var boss_cd_accum := 0.0` |
| 143 | `scripts/boss.gd:43` | 敌人侧 | ×0.5 | `0.0` | `0` | `var phase_t := 0.0` |
| 144 | `scripts/boss.gd:44` | 敌人侧 | ×0.5 | `0.0` | `0` | `var phase_dot_accum := 0.0` |
| 145 | `scripts/boss.gd:45` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _strafe_t := 0.0` |
| 146 | `scripts/boss.gd:47` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _dying_t := 0.0` |
| 147 | `scripts/boss.gd:48` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _intro_shards_angle := 0.0` |
| 148 | `scripts/boss.gd:49` | 敌人侧 | ×0.5 | `0` | `0` | `var _core_exposure_frames_left := 0` |
| 149 | `scripts/boss.gd:50` | 敌人侧 | ×0.5 | `0` | `0` | `var _effective_break_count := 0` |
| 150 | `scripts/boss.gd:51` | 敌人侧 | ×0.5 | `-1` | `-1/2` | `var pending_phase := -1` |
| 151 | `scripts/boss.gd:53` | 敌人侧 | ×0.5 | `0` | `0` | `var shift_frames_left := 0` |
| 152 | `scripts/boss.gd:57` | 敌人侧 | ×0.5 | `0` | `0` | `var sequence_index := 0` |
| 153 | `scripts/boss.gd:59` | 敌人侧 | ×0.5 | `0` | `0` | `var declaration_preview_frames := 0` |
| 154 | `scripts/boss.gd:61` | 敌人侧 | ×0.5 | `0` | `0` | `var _warden_phase_index := 0` |
| 155 | `scripts/boss.gd:62` | 敌人侧 | ×0.5 | `0` | `0` | `var _warden_action_frames_left := 0` |
| 156 | `scripts/boss.gd:63` | 敌人侧 | ×0.5 | `0` | `0` | `var _warden_action_total_frames := 0` |
| 157 | `scripts/boss.gd:64` | 敌人侧 | ×0.5 | `0` | `0` | `var _warden_sequence_cooldown := 0` |
| 158 | `scripts/boss.gd:70` | 敌人侧 | ×0.5 | `0` | `0` | `var _warden_last_attack_hits := 0` |
| 159 | `scripts/boss.gd:72` | 敌人侧 | ×0.5 | `0` | `0` | `var _warden_combo_index := 0` |
| 160 | `scripts/boss.gd:82` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _hit_cd := 0.0` |
| 161 | `scripts/boss.gd:83` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _hit_flash := 0.0` |
| 162 | `scripts/boss.gd:87` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var _slow_mult := 1.0` |
| 163 | `scripts/boss.gd:88` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _slow_t := 0.0` |
| 164 | `scripts/boss.gd:121` | 主角侧 | ×2 | `16.0` | `32` | `circle.radius = 16.0` |
| 165 | `scripts/boss.gd:133` | 敌人侧 | ×0.5 | `3.0 34.0` | `3/2 / 17` | `s.position = Vector2.from_angle(TAU * float(k) / 3.0) * 34.0` |
| 166 | `scripts/boss.gd:137` | 敌人侧 | ×0.5 | `2 2` | `1 / 1` | `scale = Vector2(2, 2)` |
| 167 | `scripts/boss.gd:153` | 敌人侧 | ×0.5 | `3.0 34.0` | `3/2 / 17` | `s.position = Vector2.from_angle(_intro_shards_angle + TAU * float(k) / 3.0) * 34.0` |
| 168 | `scripts/boss.gd:568` | 敌人侧 | ×0.5 | `-1` | `-1/2` | `var target := -1` |
| 169 | `scripts/boss.gd:647` | 敌人侧 | ×0.5 | `0 1 2` | `0 / 1/2 / 1` | `var idx := 0 if st == St.ACTIVE else (1 if st == St.PHASE_2 else 2)` |
| 170 | `scripts/boss.gd:721` | 敌人侧 | ×0.5 | `0` | `0` | `var total := 0` |
| 171 | `scripts/boss.gd:739` | 敌人侧 | ×0.5 | `0.0` | `0` | `var delay := 0.0` |
| 172 | `scripts/boss.gd:771` | 敌人侧 | ×0.5 | `8.0 90.0` | `4 / 45` | `c.position = clamp_pos(global_position + Vector2.from_angle(TAU * i / 8.0) * 90.0)` |
| 173 | `scripts/boss.gd:791` | 敌人侧 | ×0.5 | `-70 0 70` | `-35 / 0 / 35` | `for off in [Vector2.ZERO, Vector2(-70, 0), Vector2(70, 0)]:` |
| 174 | `scripts/boss2.gd:7` | 世界侧 | ×1（数值不变） | `4` | `4` | `var _theme_offset := 4` |
| 175 | `scripts/boss3.gd:9` | 世界侧 | ×1（数值不变） | `2` | `2` | `var _theme_offset := 2` |
| 176 | `scripts/boss3.gd:29` | 世界侧 | ×1（数值不变） | `4 4 8` | `4 / 4 / 8` | `var key := 4 + posmod(floor_num - 4 + _theme_offset + k, 8)` |
| 177 | `scripts/bullet.gd:10` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var dmg := 1.0` |
| 178 | `scripts/bullet.gd:12` | 世界侧 | ×1（数值不变） | `0` | `0` | `var pierce := 0` |
| 179 | `scripts/bullet.gd:13` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var explosive := 0.0` |
| 180 | `scripts/bullet.gd:14` | 世界侧 | ×1（数值不变） | `0` | `0` | `var bounce := 0` |
| 181 | `scripts/bullet.gd:15` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var frost := 0.0` |
| 182 | `scripts/bullet.gd:19` | 世界侧 | ×1（数值不变） | `0` | `0` | `var arc := 0               # 电弧发射器 mw_arc：命中后连锁跳数` |
| 183 | `scripts/bullet.gd:20` | 世界侧 | ×1（数值不变） | `0` | `0` | `var cluster := 0           # 集束榴弹 mw_cluster：爆炸时分裂的小弹数` |
| 184 | `scripts/bullet.gd:22` | 世界侧 | ×1（数值不变） | `1.4` | `7/5` | `var _life := 1.4` |
| 185 | `scripts/bullet.gd:70` | 主角侧 | ×2 | `3.0` | `6` | `circle.radius = 3.0` |
| 186 | `scripts/bullet.gd:76` | 世界侧 | ×1（数值不变） | `0.9` | `9/10` | `s.scale = Vector2.ONE * 0.9` |
| 187 | `scripts/bullet.gd:161` | 世界侧 | ×1（数值不变） | `260.0` | `260` | `var best_d := 260.0` |
| 188 | `scripts/bullet.gd:185` | 世界侧 | ×1（数值不变） | `130.0` | `130` | `var best_d := 130.0` |
| 189 | `scripts/bullet.gd:210` | 世界侧 | ×1（数值不变） | `150.0` | `150` | `var best_d := 150.0` |
| 190 | `scripts/crate.gd:5` | 世界侧 | ×1（数值不变） | `3` | `3` | `var hp := 3` |
| 191 | `scripts/crate.gd:18` | 世界侧 | ×1（数值不变） | `26 12` | `26 / 12` | `rect.size = Vector2(26, 12)` |
| 192 | `scripts/data.gd:121` | 世界侧 | ×1（数值不变） | `0.78` | `39/50` | `const RING_INNER_RATIO := 0.78` |
| 193 | `scripts/data.gd:579` | 世界侧 | ×1（数值不变） | `1.25` | `5/4` | `const WEAPON_SURPASS_RATIO := 1.25` |
| 194 | `scripts/data.gd:717` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 195 | `scripts/data.gd:727` | 世界侧 | ×1（数值不变） | `10` | `10` | `const ABYSS_MAX_TIER := 10` |
| 196 | `scripts/data.gd:754` | 世界侧 | ×1（数值不变） | `4 4` | `4 / 4` | `var key: int = 4 + ((n - 4) % FLOOR_THEMES.size())` |
| 197 | `scripts/data.gd:791` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 198 | `scripts/data.gd:827` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 199 | `scripts/dev_log.gd:5` | UI 侧 | ×1（独立尺度批） | `80` | `80` | `const MAX_ENTRIES := 80` |
| 200 | `scripts/dev_log.gd:8` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var errors := 0` |
| 201 | `scripts/dev_log.gd:9` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var warnings := 0` |
| 202 | `scripts/dev_overlay.gd:9` | UI 侧 | ×1（独立尺度批） | `0.0` | `0` | `var _acc := 0.0` |
| 203 | `scripts/dev_overlay.gd:17` | UI 侧 | ×1（独立尺度批） | `10 118` | `10 / 118` | `_panel.position = Vector2(10, 118)` |
| 204 | `scripts/dev_overlay.gd:18` | UI 侧 | ×1（独立尺度批） | `430 250` | `430 / 250` | `_panel.custom_minimum_size = Vector2(430, 250)` |
| 205 | `scripts/door.gd:20` | 世界侧 | ×1（数值不变） | `40 34` | `40 / 34` | `rect.size = Vector2(40, 34)` |
| 206 | `scripts/door.gd:33` | 世界侧 | ×1（数值不变） | `44 36` | `44 / 36` | `br.size = Vector2(44, 36)` |
| 207 | `scripts/dungeon.gd:5` | 世界侧 | ×1（数值不变） | `0 -1 0` | `0 / -1 / 0` | `const DIRS := [Vector2i(0, -1), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(1, 0)]  # 上 下 左 右` |
| 208 | `scripts/dungeon.gd:6` | 世界侧 | ×1（数值不变） | `999 999` | `999 / 999` | `const NO_CELL := Vector2i(999, 999)  # 找不到候选格子时的哨兵` |
| 209 | `scripts/dungeon.gd:8` | 世界侧 | ×1（数值不变） | `1` | `1` | `var floor_num := 1` |
| 210 | `scripts/dungeon.gd:35` | 世界侧 | ×1（数值不变） | `0` | `0` | `var guard := 0` |
| 211 | `scripts/dungeon.gd:56` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var best := -1` |
| 212 | `scripts/dungeon.gd:73` | 世界侧 | ×1（数值不变） | `0` | `0` | `var tries := 0` |
| 213 | `scripts/dungeon.gd:203` | 世界侧 | ×1（数值不变） | `0` | `0` | `var cnt := 0` |
| 214 | `scripts/dungeon.gd:228` | 世界侧 | ×1（数值不变） | `0` | `0` | `var cnt := 0` |
| 215 | `scripts/dungeon.gd:252` | 世界侧 | ×1（数值不变） | `0 0` | `0 / 0` | `if d.has_room(c + Vector2i(dx, 0)) and d.has_room(c + Vector2i(0, dy)) \` |
| 216 | `scripts/dungeon.gd:253` | 世界侧 | ×1（数值不变） | `` | `` | `and d.has_room(c + Vector2i(dx, dy)):` |
| 217 | `scripts/explosion.gd:22` | 主角侧 | ×2 | `` | `` | `sprite.scale = Vector2.ONE * scale_f` |
| 218 | `scripts/faceless.gd:7` | 世界侧 | ×1（数值不变） | `40.0` | `40` | `var hp := 40.0` |
| 219 | `scripts/faceless.gd:8` | 世界侧 | ×1（数值不变） | `40.0` | `40` | `var max_hp := 40.0` |
| 220 | `scripts/faceless.gd:9` | 世界侧 | ×1（数值不变） | `3` | `3` | `var arms := 3` |
| 221 | `scripts/faceless.gd:11` | 世界侧 | ×1（数值不变） | `60` | `60` | `var frames := 60` |
| 222 | `scripts/faceless.gd:12` | 世界侧 | ×1（数值不变） | `0` | `0` | `var windup := 0` |
| 223 | `scripts/faceless.gd:13` | 世界侧 | ×1（数值不变） | `0` | `0` | `var active := 0` |
| 224 | `scripts/faceless.gd:14` | 世界侧 | ×1（数值不变） | `0` | `0` | `var recovery := 0` |
| 225 | `scripts/faceless.gd:29` | 主角侧 | ×2 | `18.0` | `36` | `circle.radius = 18.0` |
| 226 | `scripts/faceless.gd:153` | 主角侧 | ×2 | `0 -12 17.0` | `0 / -24 / 34` | `draw_circle(Vector2(0, -12), 17.0, shell)` |
| 227 | `scripts/faceless.gd:154` | 主角侧 | ×2 | `0 -15 11.0` | `0 / -30 / 22` | `draw_circle(Vector2(0, -15), 11.0, Color(0.08, 0.09, 0.13))` |
| 228 | `scripts/faceless.gd:155` | 世界侧 | ×1（数值不变） | `-5 -20 1` | `-5 / -20 / 1` | `draw_line(Vector2(-5, -20), Vector2(1, -11), Color(0.55, 0.58, 0.7), 1.5)` |
| 229 | `scripts/faceless.gd:156` | 世界侧 | ×1（数值不变） | `1 -11 7` | `1 / -11 / 7` | `draw_line(Vector2(1, -11), Vector2(7, -5), Color(0.55, 0.58, 0.7), 1.5)` |
| 230 | `scripts/faceless.gd:160` | 世界侧 | ×1（数值不变） | `0 -12 14.0` | `0 / -12 / 14` | `draw_line(Vector2(0, -12) + direction * 14.0, Vector2(0, -12) + direction * 30.0, Color(0.85, 0.82, 0.95` |
| 231 | `scripts/faceless.gd:162` | 世界侧 | ×1（数值不变） | `1.0 54.0` | `1 / 54` | `var progress := 1.0 - float(frames) / 54.0` |
| 232 | `scripts/faceless.gd:163` | 世界侧 | ×1（数值不变） | `0 -12 24.0` | `0 / -12 / 24` | `draw_arc(Vector2(0, -12), 24.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 24, Color(1.0, 0.55, 0.25), 2.0)` |
| 233 | `scripts/game_main.gd:59` | 世界侧 | ×1（数值不变） | `44` | `44` | `const ARENA_W := 44` |
| 234 | `scripts/game_main.gd:60` | 世界侧 | ×1（数值不变） | `28` | `28` | `const ARENA_H := 28` |
| 235 | `scripts/game_main.gd:61` | 世界侧 | ×1（数值不变） | `16` | `16` | `const TILE := 16` |
| 236 | `scripts/game_main.gd:62` | 世界侧 | ×1（数值不变） | `12` | `12` | `const CAMPAIGN_FLOORS := 12` |
| 237 | `scripts/game_main.gd:63` | 敌人侧 | ×0.5 | `3 2` | `3/2 / 1` | `const WALL_COORD := Vector2i(3, 2)` |
| 238 | `scripts/game_main.gd:64` | 世界侧 | ×1（数值不变） | `3 0` | `3 / 0` | `const VOID_COORD := Vector2i(3, 0)` |
| 239 | `scripts/game_main.gd:65` | 世界侧 | ×1（数值不变） | `2 1` | `2 / 1` | `const HAZARD_COORD := Vector2i(2, 1)` |
| 240 | `scripts/game_main.gd:66` | 世界侧 | ×1（数值不变） | `2 2` | `2 / 2` | `const CABLE_COORD := Vector2i(2, 2)` |
| 241 | `scripts/game_main.gd:67` | 世界侧 | ×1（数值不变） | `3.0` | `3` | `const ZOOM := 3.0` |
| 242 | `scripts/game_main.gd:81` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_tell_checked := 0` |
| 243 | `scripts/game_main.gd:82` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_tell_failed := 0` |
| 244 | `scripts/game_main.gd:83` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_guard_checked := 0` |
| 245 | `scripts/game_main.gd:84` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_guard_failed := 0` |
| 246 | `scripts/game_main.gd:85` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_boss_checked := 0` |
| 247 | `scripts/game_main.gd:86` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_boss_failed := 0` |
| 248 | `scripts/game_main.gd:88` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _tr_checked := 0` |
| 249 | `scripts/game_main.gd:89` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _tr_failed := 0` |
| 250 | `scripts/game_main.gd:90` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _tb_checked := 0` |
| 251 | `scripts/game_main.gd:91` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _tb_failed := 0` |
| 252 | `scripts/game_main.gd:92` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ic_checked := 0` |
| 253 | `scripts/game_main.gd:93` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ic_failed := 0` |
| 254 | `scripts/game_main.gd:107` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var _bgm_track := -1` |
| 255 | `scripts/game_main.gd:108` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _bgm_cur := 0` |
| 256 | `scripts/game_main.gd:110` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _trauma := 0.0` |
| 257 | `scripts/game_main.gd:114` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _telegraphs := 0` |
| 258 | `scripts/game_main.gd:116` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _smoke_frame := 0` |
| 259 | `scripts/game_main.gd:120` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _smoke_stall_t: float = 0.0` |
| 260 | `scripts/game_main.gd:129` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _room_budget := 0` |
| 261 | `scripts/game_main.gd:132` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var enemy_hp_mult := 1.0` |
| 262 | `scripts/game_main.gd:133` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var enemy_speed_mult := 1.0` |
| 263 | `scripts/game_main.gd:134` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var abyss_hp_mult := 1.0` |
| 264 | `scripts/game_main.gd:135` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var abyss_speed_mult := 1.0` |
| 265 | `scripts/game_main.gd:136` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var abyss_dmg_mult := 1.0` |
| 266 | `scripts/game_main.gd:137` | 世界侧 | ×1（数值不变） | `0` | `0` | `var abyss_tier := 0` |
| 267 | `scripts/game_main.gd:141` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _smoke_controller_floor := 0` |
| 268 | `scripts/game_main.gd:142` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _smoke_controller_frames := 0` |
| 269 | `scripts/game_main.gd:143` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _smoke_controller_gates := 0` |
| 270 | `scripts/game_main.gd:144` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _smoke_controller_parries := 0` |
| 271 | `scripts/game_main.gd:145` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _smoke_controller_wait := 0` |
| 272 | `scripts/game_main.gd:146` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var _smoke_controller_last_floor := -1` |
| 273 | `scripts/game_main.gd:147` | 世界侧 | ×1（数值不变） | `999 999` | `999 / 999` | `var _smoke_controller_last_room := Vector2i(999, 999)` |
| 274 | `scripts/game_main.gd:150` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var diamond_mult := 1.0` |
| 275 | `scripts/game_main.gd:151` | 世界侧 | ×1（数值不变） | `0` | `0` | `var resonance := 0` |
| 276 | `scripts/game_main.gd:152` | 世界侧 | ×1（数值不变） | `5` | `5` | `var _resonance_step := 5` |
| 277 | `scripts/game_main.gd:155` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _theme_t := 0.0` |
| 278 | `scripts/game_main.gd:162` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _room_spawned := 0` |
| 279 | `scripts/game_main.gd:163` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _spawn_cd := 0.0` |
| 280 | `scripts/game_main.gd:170` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _shot_idx := 0` |
| 281 | `scripts/game_main.gd:171` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _stall_last_kills := 0` |
| 282 | `scripts/game_main.gd:172` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _stall_t := 0.0` |
| 283 | `scripts/game_main.gd:173` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var _scholar_floor_done := -1  # 博学印记：本层已发过首次清场奖励` |
| 284 | `scripts/game_main.gd:176` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var _calamity_floor := -1` |
| 285 | `scripts/game_main.gd:177` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _calamity_frail_cut := 0` |
| 286 | `scripts/game_main.gd:178` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var _calamity_saved_diamond_mult := 1.0` |
| 287 | `scripts/game_main.gd:180` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var _calamity_saved_ling_mult := 1.0` |
| 288 | `scripts/game_main.gd:183` | 世界侧 | ×1（数值不变） | `0.2` | `1/5` | `var _calamity_frail_ratio := 0.2   # S27：本层实际虚弱比例（文案按实值显示，见 _calamity_name / _frail_ratio）` |
| 289 | `scripts/game_main.gd:184` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var _calamity_speed_mult_applied := 1.0   # S31：frenzy 施加时实际倍率（文案只读快照，不读 live）` |
| 290 | `scripts/game_main.gd:187` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var _calamity_ling_mult_applied := 1.0` |
| 291 | `scripts/game_main.gd:191` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var ling_mult := 1.0` |
| 292 | `scripts/game_main.gd:193` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var _mod_enemy_speed_mult := 1.0   # S27 批三：modifier 贡献的敌速倍率（与主题贡献分离）` |
| 293 | `scripts/game_main.gd:194` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var _mod_diamond_mult := 1.0       # S27 批三：modifier 贡献的残响倍率（同上——live 值 = _mod_* + 主题 maxf）` |
| 294 | `scripts/game_main.gd:213` | 世界侧 | ×1（数值不变） | `0.5` | `1/2` | `player.position = Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 295 | `scripts/game_main.gd:260` | 世界侧 | ×1（数值不变） | `0` | `0` | `var bl_checked := 0` |
| 296 | `scripts/game_main.gd:261` | 世界侧 | ×1（数值不变） | `0` | `0` | `var bl_failed := 0` |
| 297 | `scripts/game_main.gd:262` | 世界侧 | ×1（数值不变） | `7` | `7` | `var bl_declared := 7` |
| 298 | `scripts/game_main.gd:271` | 世界侧 | ×1（数值不变） | `0` | `0` | `var bl_old_hits := 0` |
| 299 | `scripts/game_main.gd:502` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ad_checked := 0` |
| 300 | `scripts/game_main.gd:503` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ad_failed := 0` |
| 301 | `scripts/game_main.gd:504` | 世界侧 | ×1（数值不变） | `8` | `8` | `var ad_declared := 8` |
| 302 | `scripts/game_main.gd:518` | 世界侧 | ×1（数值不变） | `1.0 0.0 0.0` | `1 / 0 / 0` | `var ad_hz_ceiling := 1.0 / ad_cycle if ad_cycle > 0.0 else 0.0` |
| 303 | `scripts/game_main.gd:579` | 世界侧 | ×1（数值不变） | `` | `` | `camera.offset = Vector2(Game.fx_rng.randf_range(-s, s), Game.fx_rng.randf_range(-s, s))` |
| 304 | `scripts/game_main.gd:829` | 世界侧 | ×1（数值不变） | `999 999` | `999 / 999` | `if coord == Vector2i(999, 999):` |
| 305 | `scripts/game_main.gd:841` | 世界侧 | ×1（数值不变） | `999 999` | `999 / 999` | `return Vector2i(999, 999)` |
| 306 | `scripts/game_main.gd:1048` | 世界侧 | ×1（数值不变） | `-80 20` | `-80 / 20` | `path = PackedVector2Array([fake_attacker.global_position + Vector2(-80, 20), \` |
| 307 | `scripts/game_main.gd:1049` | 世界侧 | ×1（数值不变） | `0 -20 90` | `0 / -20 / 90` | `fake_attacker.global_position + Vector2(0, -20), fake_attacker.global_position + Vector2(90, 10)])` |
| 308 | `scripts/game_main.gd:1090` | 世界侧 | ×1（数值不变） | `42` | `42` | `var declared := 42` |
| 309 | `scripts/game_main.gd:1145` | 世界侧 | ×1（数值不变） | `16` | `16` | `var declared := 16` |
| 310 | `scripts/game_main.gd:1171` | 世界侧 | ×1（数值不变） | `5` | `5` | `var declared := 5` |
| 311 | `scripts/game_main.gd:1224` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 312 | `scripts/game_main.gd:1248` | 世界侧 | ×1（数值不变） | `-1 -1 0` | `-1 / -1 / 0` | `return Rect2(-1, -1, 0, 0)` |
| 313 | `scripts/game_main.gd:1251` | 世界侧 | ×1（数值不变） | `-1 -1 0` | `-1 / -1 / 0` | `return Rect2(-1, -1, 0, 0)` |
| 314 | `scripts/game_main.gd:1254` | 世界侧 | ×1（数值不变） | `-1 -1 0` | `-1 / -1 / 0` | `return Rect2(-1, -1, 0, 0)` |
| 315 | `scripts/game_main.gd:1255` | 世界侧 | ×1（数值不变） | `` | `` | `var sz := Vector2(tex.get_size())` |
| 316 | `scripts/game_main.gd:1261` | 世界侧 | ×1（数值不变） | `` | `` | `return Rect2(c0, c1 - c0)` |
| 317 | `scripts/game_main.gd:1299` | 世界侧 | ×1（数值不变） | `0` | `0` | `var voids := 0` |
| 318 | `scripts/game_main.gd:1304` | 世界侧 | ×1（数值不变） | `0` | `0` | `var armed := 0` |
| 319 | `scripts/game_main.gd:1322` | 敌人侧 | ×0.5 | `0` | `0` | `var boss_ai := 0` |
| 320 | `scripts/game_main.gd:1341` | 世界侧 | ×1（数值不变） | `0` | `0` | `var scanned := 0` |
| 321 | `scripts/game_main.gd:1467` | 世界侧 | ×1（数值不变） | `0` | `0` | `var v12_extra := 0` |
| 322 | `scripts/game_main.gd:1501` | 世界侧 | ×1（数值不变） | `6 6` | `6 / 6` | `var v12_pad := Vector2(6, 6)` |
| 323 | `scripts/game_main.gd:1502` | 世界侧 | ×1（数值不变） | `2.0` | `2` | `var v12_crop := Rect2(v12_rect_a.position - v12_pad, v12_rect_a.size + v12_pad * 2.0)` |
| 324 | `scripts/game_main.gd:1504` | 世界侧 | ×1（数值不变） | `-1 -1 0` | `-1 / -1 / 0` | `var v12_lab_rect := Rect2(-1, -1, 0, 0)` |
| 325 | `scripts/game_main.gd:1564` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var v12_lmod := 1.0 if v12_lab == null else float(v12_lab.modulate.a)` |
| 326 | `scripts/game_main.gd:1565` | 世界侧 | ×1（数值不变） | `-1 -1 0` | `-1 / -1 / 0` | `var v12_lrect := Rect2(-1, -1, 0, 0) if v12_lab == null else v12_lab.get_global_rect()` |
| 327 | `scripts/game_main.gd:1624` | 世界侧 | ×1（数值不变） | `64` | `64` | `var declared := 64 + v12_extra` |
| 328 | `scripts/game_main.gd:1709` | 世界侧 | ×1（数值不变） | `0` | `0` | `var stray := 0` |
| 329 | `scripts/game_main.gd:1728` | 世界侧 | ×1（数值不变） | `23` | `23` | `var declared := 23` |
| 330 | `scripts/game_main.gd:1775` | 世界侧 | ×1（数值不变） | `70.0 0.0` | `70 / 0` | `f.global_position = pl.global_position + Vector2(70.0, 0.0)` |
| 331 | `scripts/game_main.gd:1806` | 世界侧 | ×1（数值不变） | `20.0 0.0` | `20 / 0` | `f2.global_position = pl.global_position + Vector2(20.0, 0.0)` |
| 332 | `scripts/game_main.gd:1824` | 世界侧 | ×1（数值不变） | `26` | `26` | `var declared := 26` |
| 333 | `scripts/game_main.gd:1901` | 世界侧 | ×1（数值不变） | `7 0 2` | `7 / 0 / 2` | `var room_count := 7 + frng.randi_range(0, 2)` |
| 334 | `scripts/game_main.gd:2029` | 世界侧 | ×1（数值不变） | `100000` | `100000` | `var hp_probe := 100000` |
| 335 | `scripts/game_main.gd:2030` | 世界侧 | ×1（数值不变） | `10` | `10` | `var test_dmg := 10` |
| 336 | `scripts/game_main.gd:2117` | 世界侧 | ×1（数值不变） | `1.0 0.7` | `1 / 7/10` | `var ore_cut := 1.0 - 0.7 / base` |
| 337 | `scripts/game_main.gd:2210` | 世界侧 | ×1（数值不变） | `105` | `105` | `const _CT_DECLARED := 105` |
| 338 | `scripts/game_main.gd:2238` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ct_checked := 0` |
| 339 | `scripts/game_main.gd:2243` | 世界侧 | ×1（数值不变） | `11` | `11` | `const _S31_DECLARED := 11   # 🔴 SPR44 裁-186 删 A2t（12 → 11，删除理由见 `grep -n "裁-186 删除 A2t"`）：它测的 toxic tick` |
| 340 | `scripts/game_main.gd:2244` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _s31_checked := 0` |
| 341 | `scripts/game_main.gd:2528` | 世界侧 | ×1（数值不变） | `0` | `0` | `var scan_i := 0` |
| 342 | `scripts/game_main.gd:2809` | 世界侧 | ×1（数值不变） | `1.3 6 1.0` | `13/10 / 6 / 1` | `var we8: float = 1.3 if int(f) == 6 else 1.0` |
| 343 | `scripts/game_main.gd:2810` | 世界侧 | ×1（数值不变） | `1.5 6 1.0` | `3/2 / 6 / 1` | `var wd8: float = 1.5 if int(f) == 6 else 1.0` |
| 344 | `scripts/game_main.gd:2816` | 世界侧 | ×1（数值不变） | `1.25 1.0 1.0` | `5/4 / 1 / 1` | `var og_table := {"rage": Vector2(1.25, 1.0), "barren": Vector2(1.0, 0.7),` |
| 345 | `scripts/game_main.gd:2817` | 世界侧 | ×1（数值不变） | `1.0 1.5 1.0` | `1 / 3/2 / 1` | `"swarm": Vector2(1.0, 1.5), "none": Vector2(1.0, 1.0),` |
| 346 | `scripts/game_main.gd:2818` | 世界侧 | ×1（数值不变） | `1.0 1.0 1.0` | `1 / 1 / 1` | `"overload": Vector2(1.0, 1.0), "glass": Vector2(1.0, 1.0)}` |
| 347 | `scripts/game_main.gd:2819` | 世界侧 | ×1（数值不变） | `1.0 1.0` | `1 / 1` | `var want_pair: Vector2 = og_table.get(modifier, Vector2(1.0, 1.0))` |
| 348 | `scripts/game_main.gd:2870` | 世界侧 | ×1（数值不变） | `220 0` | `220 / 0` | `var pos13: Vector2 = Game.main.clamp_to_arena(player.global_position + Vector2(220, 0))` |
| 349 | `scripts/game_main.gd:2875` | 世界侧 | ×1（数值不变） | `100 0` | `100 / 0` | `bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))` |
| 350 | `scripts/game_main.gd:2883` | 世界侧 | ×1（数值不变） | `5000 0` | `5000 / 0` | `player.trail.append(player.global_position + Vector2(5000, 0))` |
| 351 | `scripts/game_main.gd:2912` | 世界侧 | ×1（数值不变） | `100 0` | `100 / 0` | `bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))` |
| 352 | `scripts/game_main.gd:2918` | 世界侧 | ×1（数值不变） | `5000 0` | `5000 / 0` | `player.trail.append(player.global_position + Vector2(5000, 0))` |
| 353 | `scripts/game_main.gd:3205` | 世界侧 | ×1（数值不变） | `19` | `19` | `const _S32_DECLARED := 19` |
| 354 | `scripts/game_main.gd:3206` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _s32_checked := 0` |
| 355 | `scripts/game_main.gd:3207` | 世界侧 | ×1（数值不变） | `3 4 3` | `3 / 4 / 3` | `const _S32_EIGHT := [Vector2i(3, 4), Vector2i(3, 5), Vector2i(4, 4), Vector2i(0, 1),` |
| 356 | `scripts/game_main.gd:3208` | 世界侧 | ×1（数值不变） | `-2 7 7` | `-2 / 7 / 7` | `Vector2i(-2, 7), Vector2i(7, -3), Vector2i(1, 1), Vector2i(20, 20)]` |
| 357 | `scripts/game_main.gd:3210` | 世界侧 | ×1（数值不变） | `12345` | `12345` | `const _S32_FROZEN_SEED := 12345` |
| 358 | `scripts/game_main.gd:3235` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 359 | `scripts/game_main.gd:3240` | 世界侧 | ×1（数值不变） | `0` | `0` | `var dup := 0` |
| 360 | `scripts/game_main.gd:3243` | 世界侧 | ×1（数值不变） | `` | `` | `var offers := _shrine_offers_for(Vector2i(x, y))` |
| 361 | `scripts/game_main.gd:3394` | 世界侧 | ×1（数值不变） | `0` | `0` | `var m4_nonpref := 0` |
| 362 | `scripts/game_main.gd:3425` | 世界侧 | ×1（数值不变） | `0` | `0` | `var m8_bad := 0` |
| 363 | `scripts/game_main.gd:3426` | 世界侧 | ×1（数值不变） | `0` | `0` | `var m8_purify := 0` |
| 364 | `scripts/game_main.gd:3429` | 世界侧 | ×1（数值不变） | `` | `` | `var c8 := Vector2i(x, y)` |
| 365 | `scripts/game_main.gd:3447` | 世界侧 | ×1（数值不变） | `0` | `0` | `var d1_bad := 0` |
| 366 | `scripts/game_main.gd:3478` | 世界侧 | ×1（数值不变） | `` | `` | `_shrine_offers_for(Vector2i(x, y))` |
| 367 | `scripts/game_main.gd:3496` | 世界侧 | ×1（数值不变） | `0 0` | `0 / 0` | `var d3_f1 := _shrine_offers_for(Vector2i(0, 0)).size()` |
| 368 | `scripts/game_main.gd:3498` | 世界侧 | ×1（数值不变） | `0 0` | `0 / 0` | `var d3_f2 := _shrine_offers_for(Vector2i(0, 0)).size()` |
| 369 | `scripts/game_main.gd:3511` | 世界侧 | ×1（数值不变） | `0` | `0` | `var d4_ok := 0` |
| 370 | `scripts/game_main.gd:3524` | 世界侧 | ×1（数值不变） | `0` | `0` | `var p1_bad := 0` |
| 371 | `scripts/game_main.gd:3525` | 世界侧 | ×1（数值不变） | `0` | `0` | `var p1_n := 0` |
| 372 | `scripts/game_main.gd:3533` | 世界侧 | ×1（数值不变） | `` | `` | `var o5 := _shrine_offers_for(Vector2i(x, y))` |
| 373 | `scripts/game_main.gd:3558` | 世界侧 | ×1（数值不变） | `9` | `9` | `const _SCL_DECLARED := 9` |
| 374 | `scripts/game_main.gd:3559` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _scl_checked := 0` |
| 375 | `scripts/game_main.gd:3648` | 世界侧 | ×1（数值不变） | `` | `` | `var ids2 := _scl_ids3(Vector2i(x2, y2))` |
| 376 | `scripts/game_main.gd:3660` | 世界侧 | ×1（数值不变） | `0` | `0` | `var d2x := 0` |
| 377 | `scripts/game_main.gd:3691` | 世界侧 | ×1（数值不变） | `` | `` | `var ids4a := _scl_ids3(Vector2i(x4a, y4a))` |
| 378 | `scripts/game_main.gd:3693` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc4_diff := 0` |
| 379 | `scripts/game_main.gd:3695` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc4_mix := 0   # 诊断用：旧判据（对空灾祸比）的差异数，含门禁混淆，不参与判绿` |
| 380 | `scripts/game_main.gd:3698` | 世界侧 | ×1（数值不变） | `0` | `0` | `var d4x := 0` |
| 381 | `scripts/game_main.gd:3701` | 世界侧 | ×1（数值不变） | `` | `` | `var co4 := Vector2i(x4b, y4b)` |
| 382 | `scripts/game_main.gd:3717` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc5_case := 0` |
| 383 | `scripts/game_main.gd:3718` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc5_viol := 0` |
| 384 | `scripts/game_main.gd:3721` | 世界侧 | ×1（数值不变） | `` | `` | `var o5 := _shrine_offers_for(Vector2i(x5, y5))` |
| 385 | `scripts/game_main.gd:3735` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc6_hits := 0` |
| 386 | `scripts/game_main.gd:3741` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc6_cf_dup := 0` |
| 387 | `scripts/game_main.gd:3755` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc6_rd_dup := 0` |
| 388 | `scripts/game_main.gd:3759` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc6_inter := 0` |
| 389 | `scripts/game_main.gd:3798` | 世界侧 | ×1（数值不变） | `` | `` | `_shrine_offers_for(Vector2i(x8, y8))` |
| 390 | `scripts/game_main.gd:3806` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc9_p9 := 0` |
| 391 | `scripts/game_main.gd:3809` | 世界侧 | ×1（数值不变） | `` | `` | `if _scl_ids3(Vector2i(x9a, y9a)).has("purify"):` |
| 392 | `scripts/game_main.gd:3813` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc9_p7 := 0` |
| 393 | `scripts/game_main.gd:3816` | 世界侧 | ×1（数值不变） | `` | `` | `if _scl_ids3(Vector2i(x9b, y9b)).has("purify"):` |
| 394 | `scripts/game_main.gd:3819` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc9_n := 0` |
| 395 | `scripts/game_main.gd:3820` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sc9_p0 := 0` |
| 396 | `scripts/game_main.gd:3823` | 世界侧 | ×1（数值不变） | `` | `` | `var o9 := _shrine_offers_for(Vector2i(x9c, y9c))` |
| 397 | `scripts/game_main.gd:3862` | 世界侧 | ×1（数值不变） | `1.25 1.0` | `5/4 / 1` | `return Vector2(1.25, 1.0)` |
| 398 | `scripts/game_main.gd:3864` | 世界侧 | ×1（数值不变） | `1.0 0.7` | `1 / 7/10` | `return Vector2(1.0, 0.7)` |
| 399 | `scripts/game_main.gd:3866` | 世界侧 | ×1（数值不变） | `1.0 1.5` | `1 / 3/2` | `return Vector2(1.0, 1.5)` |
| 400 | `scripts/game_main.gd:3868` | 世界侧 | ×1（数值不变） | `1.0 1.0` | `1 / 1` | `return Vector2(1.0, 1.0)` |
| 401 | `scripts/game_main.gd:4008` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 402 | `scripts/game_main.gd:4103` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_a := 0` |
| 403 | `scripts/game_main.gd:4104` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_a_bits := 0` |
| 404 | `scripts/game_main.gd:4105` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_b := 0` |
| 405 | `scripts/game_main.gd:4106` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_none := 0` |
| 406 | `scripts/game_main.gd:4287` | 世界侧 | ×1（数值不变） | `-40 -30` | `-40 / -30` | `_ally.position = clamp_to_arena(player.global_position + Vector2(-40, -30))` |
| 407 | `scripts/game_main.gd:4349` | 世界侧 | ×1（数值不变） | `1 0 -70` | `1 / 0 / -70` | `player.take_damage(1, player.global_position + Vector2(0, -70))` |
| 408 | `scripts/game_main.gd:4368` | 世界侧 | ×1（数值不变） | `9.0 6.0` | `9 / 6` | `var burst_dmg := 9.0 if player.has_resocore else 6.0` |
| 409 | `scripts/game_main.gd:4408` | 敌人侧 | ×0.5 | `0 -72 0.9` | `0 / -36 / 9/20` | `_telegraph_slug(signature_id, _arena_center() + Vector2(0, -72), 0.9)` |
| 410 | `scripts/game_main.gd:4410` | 世界侧 | ×1（数值不变） | `1 1 2` | `1 / 1 / 2` | `var batch := 1 + (1 if Game.floor_num >= 2 else 0)` |
| 411 | `scripts/game_main.gd:4417` | 世界侧 | ×1（数值不变） | `210.0 300.0` | `210 / 300` | `var radius := 210.0 if bool(m.get("front", true)) else 300.0` |
| 412 | `scripts/game_main.gd:4431` | 世界侧 | ×1（数值不变） | `70 0` | `70 / 0` | `var bpos := clamp_to_arena(pos + Vector2(70, 0))` |
| 413 | `scripts/game_main.gd:4452` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 414 | `scripts/game_main.gd:4498` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 415 | `scripts/game_main.gd:4536` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ne := 0` |
| 416 | `scripts/game_main.gd:4580` | 世界侧 | ×1（数值不变） | `24 24` | `24 / 24` | `return Vector2(24, 24)` |
| 417 | `scripts/game_main.gd:4602` | 敌人侧 | ×0.5 | `-40 40 -40` | `-20 / 20 / -20` | `drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40` |
| 418 | `scripts/game_main.gd:4618` | 敌人侧 | ×0.5 | `0 30` | `0 / 15` | `drop_pickup(_arena_center() + Vector2(0, 30), "stairs")` |
| 419 | `scripts/game_main.gd:4619` | 敌人侧 | ×0.5 | `-34 -10 1` | `-17 / -5 / 1/2` | `drop_pickup(_arena_center() + Vector2(-34, -10), "weapon", 1, _boss_weapon_drop())` |
| 420 | `scripts/game_main.gd:4620` | 敌人侧 | ×0.5 | `34 -10 1` | `17 / -5 / 1/2` | `drop_pickup(_arena_center() + Vector2(34, -10), "relic", 1, Relics.roll(1)[0]["id"])` |
| 421 | `scripts/game_main.gd:4629` | 敌人侧 | ×0.5 | `-40 40 -40` | `-20 / 20 / -20` | `drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40` |
| 422 | `scripts/game_main.gd:4638` | 敌人侧 | ×0.5 | `0 26` | `0 / 13` | `drop_pickup(_arena_center() + Vector2(0, 26), "chest_big")` |
| 423 | `scripts/game_main.gd:4686` | 世界侧 | ×1（数值不变） | `0.5` | `1/2` | `return Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 424 | `scripts/game_main.gd:4741` | 世界侧 | ×1（数值不变） | `0 -24` | `0 / -24` | `answer.position = _arena_center() + Vector2(0, -24)` |
| 425 | `scripts/game_main.gd:4779` | 敌人侧 | ×0.5 | `0 120` | `0 / 60` | `boss3.position = _arena_center() - Vector2(0, 120)` |
| 426 | `scripts/game_main.gd:4788` | 敌人侧 | ×0.5 | `0 120` | `0 / 60` | `boss2.position = _arena_center() - Vector2(0, 120)` |
| 427 | `scripts/game_main.gd:4797` | 世界侧 | ×1（数值不变） | `0 120` | `0 / 120` | `faceless.position = _arena_center() - Vector2(0, 120)` |
| 428 | `scripts/game_main.gd:4807` | 世界侧 | ×1（数值不变） | `0 120` | `0 / 120` | `warden.position = _arena_center() - Vector2(0, 120)` |
| 429 | `scripts/game_main.gd:4814` | 敌人侧 | ×0.5 | `0 120 1.2` | `0 / 60 / 3/5` | `_telegraph_slug(Data.boss_for_floor(Game.floor_num), _arena_center() - Vector2(0, 120), 1.2)` |
| 430 | `scripts/game_main.gd:4843` | 世界侧 | ×1（数值不变） | `0 -58` | `0 / -58` | `m.position = _arena_center() + Vector2(0, -58)` |
| 431 | `scripts/game_main.gd:4855` | 敌人侧 | ×0.5 | `-26 6 1` | `-13 / 3 / 1/2` | `drop_pickup(_arena_center() + Vector2(-26, 6), "relic", 1, Relics.roll(1)[0]["id"])` |
| 432 | `scripts/game_main.gd:4856` | 敌人侧 | ×0.5 | `26 6 8` | `13 / 3 / 4` | `drop_pickup(_arena_center() + Vector2(26, 6), "diamond", 8)` |
| 433 | `scripts/game_main.gd:4867` | 敌人侧 | ×0.5 | `-34 -12 1` | `-17 / -6 / 1/2` | `drop_pickup(_arena_center() + Vector2(-34, -12), "relic", 1, rid0)` |
| 434 | `scripts/game_main.gd:4868` | 敌人侧 | ×0.5 | `34 -12 1` | `17 / -6 / 1/2` | `drop_pickup(_arena_center() + Vector2(34, -12), "relic", 1, rid1)` |
| 435 | `scripts/game_main.gd:4869` | 敌人侧 | ×0.5 | `0 30 12` | `0 / 15 / 6` | `drop_pickup(_arena_center() + Vector2(0, 30), "diamond", 12)` |
| 436 | `scripts/game_main.gd:4888` | 敌人侧 | ×0.5 | `-30 0 1` | `-15 / 0 / 1/2` | `drop_pickup(_arena_center() + Vector2(-30, 0), "relic", 1, Relics.roll(1)[0]["id"])` |
| 437 | `scripts/game_main.gd:4889` | 敌人侧 | ×0.5 | `30 0 8` | `15 / 0 / 4` | `drop_pickup(_arena_center() + Vector2(30, 0), "diamond", 8)` |
| 438 | `scripts/game_main.gd:4897` | 敌人侧 | ×0.5 | `0 30` | `0 / 15` | `drop_pickup(_arena_center() + Vector2(0, 30), "stairs")` |
| 439 | `scripts/game_main.gd:4909` | 世界侧 | ×1（数值不变） | `0.36` | `9/25` | `player.position = clamp_to_arena(_arena_center() - Vector2(arrive_dir) * Vector2(ARENA_W, ARENA_H) * TIL` |
| 440 | `scripts/game_main.gd:4933` | 世界侧 | ×1（数值不变） | `15 5` | `15 / 5` | `var price_base := 15 + Game.floor_num * 5` |
| 441 | `scripts/game_main.gd:4943` | 世界侧 | ×1（数值不变） | `10` | `10` | `s.position = _arena_center() + Vector2(xs[i], 10)` |
| 442 | `scripts/game_main.gd:5017` | 敌人侧 | ×0.5 | `0 40` | `0 / 20` | `drop_pickup(_arena_center() + Vector2(0, 40), "heal")` |
| 443 | `scripts/game_main.gd:5039` | 世界侧 | ×1（数值不变） | `0 30` | `0 / 30` | `stairs.position = _arena_center() + Vector2(0, 30)` |
| 444 | `scripts/game_main.gd:5113` | 世界侧 | ×1（数值不变） | `0 99 99` | `0 / 99 / 99` | `if found[0] == Vector2i(99, 99):` |
| 445 | `scripts/game_main.gd:5118` | 世界侧 | ×1（数值不变） | `99 99` | `99 / 99` | `if goal != Vector2i(99, 99):` |
| 446 | `scripts/game_main.gd:5152` | 世界侧 | ×1（数值不变） | `99 99` | `99 / 99` | `var prev := {dungeon.current: Vector2i(99, 99)}` |
| 447 | `scripts/game_main.gd:5163` | 世界侧 | ×1（数值不变） | `99 99` | `99 / 99` | `return [Vector2i(99, 99), prev]` |
| 448 | `scripts/game_main.gd:5168` | 世界侧 | ×1（数值不变） | `` | `` | `return Vector2(` |
| 449 | `scripts/game_main.gd:5191` | 世界侧 | ×1（数值不变） | `` | `` | `ts.tile_size = Vector2i(TILE, TILE)` |
| 450 | `scripts/game_main.gd:5197` | 世界侧 | ×1（数值不变） | `` | `` | `src.texture_region_size = Vector2i(TILE, TILE)` |
| 451 | `scripts/game_main.gd:5209` | 世界侧 | ×1（数值不变） | `-8 -8 8` | `-8 / -8 / 8` | `Vector2(-8, -8), Vector2(8, -8), Vector2(8, 8), Vector2(-8, 8)]))` |
| 452 | `scripts/game_main.gd:5233` | 世界侧 | ×1（数值不变） | `` | `` | `var cell := Vector2i(x, y)` |
| 453 | `scripts/game_main.gd:5237` | 世界侧 | ×1（数值不变） | `0 -1 0` | `0 / -1 / 0` | `if gaps.has(Vector2i(0, -1)) and y == 0 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 454 | `scripts/game_main.gd:5239` | 世界侧 | ×1（数值不变） | `0 1 1` | `0 / 1 / 1` | `if gaps.has(Vector2i(0, 1)) and y == ARENA_H - 1 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 455 | `scripts/game_main.gd:5241` | 世界侧 | ×1（数值不变） | `-1 0 0` | `-1 / 0 / 0` | `if gaps.has(Vector2i(-1, 0)) and x == 0 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 456 | `scripts/game_main.gd:5243` | 世界侧 | ×1（数值不变） | `1 0 1` | `1 / 0 / 1` | `if gaps.has(Vector2i(1, 0)) and x == ARENA_W - 1 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 457 | `scripts/game_main.gd:5259` | 世界侧 | ×1（数值不变） | `0 -1 8` | `0 / -1 / 8` | `[Vector2i(0, -1), Vector2(mid_w * TILE + 8, 12)],` |
| 458 | `scripts/game_main.gd:5260` | 世界侧 | ×1（数值不变） | `0 1 8` | `0 / 1 / 8` | `[Vector2i(0, 1), Vector2(mid_w * TILE + 8, ARENA_H * TILE - 12)],` |
| 459 | `scripts/game_main.gd:5261` | 世界侧 | ×1（数值不变） | `-1 0 12` | `-1 / 0 / 12` | `[Vector2i(-1, 0), Vector2(12, mid_h * TILE + 8)],` |
| 460 | `scripts/game_main.gd:5262` | 世界侧 | ×1（数值不变） | `1 0 12` | `1 / 0 / 12` | `[Vector2i(1, 0), Vector2(ARENA_W * TILE - 12, mid_h * TILE + 8)],` |
| 461 | `scripts/game_main.gd:5278` | 敌人侧 | ×0.5 | `1` | `1/2` | `wall.position = dd[1]` |
| 462 | `scripts/game_main.gd:5285` | 世界侧 | ×1（数值不变） | `1` | `1` | `door.position = dd[1]` |
| 463 | `scripts/game_main.gd:5315` | 世界侧 | ×1（数值不变） | `-170 -80 170` | `-170 / -80 / 170` | `Vector2(-170, -80), Vector2(170, 80), Vector2(-120, 96), Vector2(120, -96),` |
| 464 | `scripts/game_main.gd:5316` | 世界侧 | ×1（数值不变） | `-150 -120 150` | `-150 / -120 / 150` | `Vector2(-150, -120), Vector2(150, 120), Vector2(-210, 0), Vector2(210, 0),` |
| 465 | `scripts/game_main.gd:5317` | 世界侧 | ×1（数值不变） | `-80 -176 80` | `-80 / -176 / 80` | `Vector2(-80, -176), Vector2(80, 176), Vector2(-240, -80), Vector2(240, -80),` |
| 466 | `scripts/game_main.gd:5320` | 世界侧 | ×1（数值不变） | `0` | `0` | `var idx := 0` |
| 467 | `scripts/game_main.gd:5336` | 世界侧 | ×1（数值不变） | `0 100` | `0 / 100` | `_spawn_prop("spike", center + (spots[idx] as Vector2) + Vector2(0, i * 100))` |
| 468 | `scripts/game_main.gd:5355` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 469 | `scripts/game_main.gd:5368` | 世界侧 | ×1（数值不变） | `1 1 3` | `1 / 1 / 3` | `Vector2i(1, 1), Vector2i(ARENA_W - 3, 1),` |
| 470 | `scripts/game_main.gd:5369` | 世界侧 | ×1（数值不变） | `1 3 3` | `1 / 3 / 3` | `Vector2i(1, ARENA_H - 3), Vector2i(ARENA_W - 3, ARENA_H - 3),` |
| 471 | `scripts/game_main.gd:5376` | 世界侧 | ×1（数值不变） | `16 16` | `16 / 16` | `a.position = Vector2(c * TILE) + Vector2(16, 16)` |
| 472 | `scripts/game_main.gd:5385` | 世界侧 | ×1（数值不变） | `16 16` | `16 / 16` | `s.position = Vector2(i * TILE + 16, TILE + 16)` |
| 473 | `scripts/game_main.gd:5394` | 世界侧 | ×1（数值不变） | `3 4 3` | `3 / 4 / 3` | `var cell := Vector2i(Game.rng.randi_range(3, ARENA_W - 4), Game.rng.randi_range(3, ARENA_H - 4))` |
| 474 | `scripts/game_main.gd:5395` | 世界侧 | ×1（数值不变） | `8 8` | `8 / 8` | `var pos := Vector2(cell * TILE) + Vector2(8, 8)` |
| 475 | `scripts/game_main.gd:5398` | 世界侧 | ×1（数值不变） | `5 5 8` | `5 / 5 / 8` | `return Vector2(5, 5) * TILE + Vector2(8, 8)` |
| 476 | `scripts/game_main.gd:5423` | 世界侧 | ×1（数值不变） | `` | `` | `camera.zoom = Vector2(ZOOM, ZOOM)` |
| 477 | `scripts/game_main.gd:5436` | 世界侧 | ×1（数值不变） | `` | `` | `_pcam.zoom = Vector2(ZOOM, ZOOM)  # pcam 会接管 Camera2D 的 zoom` |
| 478 | `scripts/game_main.gd:5447` | 世界侧 | ×1（数值不变） | `0 0` | `0 / 0` | `mark.texture = Assets.at(Assets.T_BOOM, Rect2(0, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 479 | `scripts/game_main.gd:5448` | 世界侧 | ×1（数值不变） | `0.35 0.35` | `7/20 / 7/20` | `mark.scale = Vector2(0.35, 0.35)` |
| 480 | `scripts/game_main.gd:5455` | 世界侧 | ×1（数值不变） | `0.5 0.5 0.09` | `1/2 / 1/2 / 9/100` | `tw.tween_property(mark, "scale", Vector2(0.5, 0.5), 0.09)` |
| 481 | `scripts/game_main.gd:5456` | 世界侧 | ×1（数值不变） | `0.35 0.35 0.09` | `7/20 / 7/20 / 9/100` | `tw.tween_property(mark, "scale", Vector2(0.35, 0.35), 0.09)` |
| 482 | `scripts/game_main.gd:5472` | 敌人侧 | ×0.5 | `1.4` | `7/10` | `if _smoke and (String(Data.enemy(variant).get("ai", "")) == "boss" or affix != "" or slug.scale.x > 1.4)` |
| 483 | `scripts/game_main.gd:5485` | 世界侧 | ×1（数值不变） | `-8 8 -8` | `-8 / 8 / -8` | `pk.position = clamp_to_arena(pos + Vector2(Game.rng.randf_range(-8, 8), Game.rng.randf_range(-8, 8)))` |
| 484 | `scripts/game_main.gd:5492` | 世界侧 | ×1（数值不变） | `12` | `12` | `const LING_FIELD_CAP := 12` |
| 485 | `scripts/game_main.gd:5507` | 世界侧 | ×1（数值不变） | `-8 8 -8` | `-8 / 8 / -8` | `pk.position = clamp_to_arena(pos + Vector2(Game.fx_rng.randf_range(-8, 8), Game.fx_rng.randf_range(-8, 8` |
| 486 | `scripts/game_main.gd:5526` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 487 | `scripts/game_main.gd:5563` | 世界侧 | ×1（数值不变） | `0.06` | `3/50` | `var suffix_chance := 0.06` |
| 488 | `scripts/game_main.gd:5568` | 敌人侧 | ×0.5 | `0 14 1` | `0 / 7 / 1/2` | `drop_pickup(slug.global_position + Vector2(0, 14), "suffix", 1,` |
| 489 | `scripts/game_main.gd:5601` | 世界侧 | ×1（数值不变） | `240.0` | `240` | `const INCENSE_SIGHT_RADIUS := 240.0` |
| 490 | `scripts/game_main.gd:5602` | 世界侧 | ×1（数值不变） | `56.0` | `56` | `const INCENSE_SCATTER_RADIUS := 56.0` |
| 491 | `scripts/game_main.gd:5603` | 世界侧 | ×1（数值不变） | `0.7` | `7/10` | `const INCENSE_SCATTER_SLOW := 0.7` |
| 492 | `scripts/game_main.gd:5604` | 世界侧 | ×1（数值不变） | `60` | `60` | `const INCENSE_SCATTER_BEATS := 60` |
| 493 | `scripts/game_main.gd:5605` | 世界侧 | ×1（数值不变） | `24` | `24` | `const TABOO_STUN_BEATS := 24` |
| 494 | `scripts/game_main.gd:5608` | 世界侧 | ×1（数值不变） | `0` | `0` | `var trace_events := 0` |
| 495 | `scripts/game_main.gd:5611` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var _taboo_memory_floor := -1` |
| 496 | `scripts/game_main.gd:5723` | 世界侧 | ×1（数值不变） | `0` | `0` | `var slowed := 0` |
| 497 | `scripts/game_main.gd:5766` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ended := 0` |
| 498 | `scripts/game_main.gd:5803` | 世界侧 | ×1（数值不变） | `0` | `0` | `var stunned := 0` |
| 499 | `scripts/game_main.gd:5818` | 世界侧 | ×1（数值不变） | `20.0` | `20` | `ex.scale = Vector2.ONE * (radius / 20.0)` |
| 500 | `scripts/game_main.gd:5933` | 世界侧 | ×1（数值不变） | `` | `` | `var tangent := Vector2(-direction.y, direction.x)` |
| 501 | `scripts/game_main.gd:5938` | 世界侧 | ×1（数值不变） | `12.0 4.0` | `12 / 4` | `var length := 12.0 + float(i) * 4.0` |
| 502 | `scripts/game_main.gd:5967` | 世界侧 | ×1（数值不变） | `` | `` | `var tangent := Vector2(-radial.y, radial.x)` |
| 503 | `scripts/game_main.gd:5982` | 敌人侧 | ×0.5 | `-96 36` | `-48 / 18` | `cloud.position = _arena_center() + Vector2(-96, 36)` |
| 504 | `scripts/game_main.gd:5983` | 敌人侧 | ×0.5 | `52.0` | `26` | `cloud.radius = 52.0` |
| 505 | `scripts/game_main.gd:6003` | 世界侧 | ×1（数值不变） | `0.0 -48.0` | `0 / -48` | `ghost.position = _arena_center() + Vector2(0.0, -48.0)` |
| 506 | `scripts/game_main.gd:6050` | 世界侧 | ×1（数值不变） | `-14 -18` | `-14 / -18` | `l.position = pos + Vector2(-14, -18)` |
| 507 | `scripts/game_main.gd:6070` | 世界侧 | ×1（数值不变） | `0.2 1.0` | `1/5 / 1` | `var dur := 0.2 if instant else 1.0` |
| 508 | `scripts/game_main.gd:6419` | 世界侧 | ×1（数值不变） | `999` | `999` | `var cur := 999` |
| 509 | `scripts/game_main.gd:6433` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var best_n := -1` |
| 510 | `scripts/game_main.gd:6461` | 世界侧 | ×1（数值不变） | `0 1` | `0 / 1` | `var H := 0 if o.is_empty() else 1` |
| 511 | `scripts/game_main.gd:6462` | 世界侧 | ×1（数值不变） | `1 1 0` | `1 / 1 / 0` | `var D := 1 if (H == 1 and bool(o.get("done", false))) else 0` |
| 512 | `scripts/game_main.gd:6601` | 世界侧 | ×1（数值不变） | `0.5 12` | `1/2 / 12` | `var pos := Vector2(ARENA_W * TILE * 0.5, 12)` |
| 513 | `scripts/game_main.gd:6603` | 世界侧 | ×1（数值不变） | `0 1 0.5` | `0 / 1 / 1/2` | `Vector2i(0, 1): pos = Vector2(ARENA_W * TILE * 0.5, ARENA_H * TILE - 12)` |
| 514 | `scripts/game_main.gd:6604` | 世界侧 | ×1（数值不变） | `-1 0 12` | `-1 / 0 / 12` | `Vector2i(-1, 0): pos = Vector2(12, ARENA_H * TILE * 0.5)` |
| 515 | `scripts/game_main.gd:6605` | 世界侧 | ×1（数值不变） | `1 0 12` | `1 / 0 / 12` | `Vector2i(1, 0): pos = Vector2(ARENA_W * TILE - 12, ARENA_H * TILE * 0.5)` |
| 516 | `scripts/game_main.gd:6776` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_before := 0` |
| 517 | `scripts/game_main.gd:6833` | 世界侧 | ×1（数值不变） | `92` | `92` | `const _ML_DECLARED := 92   # SPR44 裁-164：原 94，删 C3 两条（规则已被裁-112 取消）` |
| 518 | `scripts/game_main.gd:6834` | 世界侧 | ×1（数值不变） | `20261118` | `20261118` | `const _ML_STATE0 := 20261118` |
| 519 | `scripts/game_main.gd:6843` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ml_checked := 0` |
| 520 | `scripts/game_main.gd:6987` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 521 | `scripts/game_main.gd:7131` | 世界侧 | ×1（数值不变） | `0` | `0` | `var hit_sp := 0` |
| 522 | `scripts/game_main.gd:7132` | 世界侧 | ×1（数值不变） | `0` | `0` | `var hit_cl := 0` |
| 523 | `scripts/game_main.gd:7184` | 世界侧 | ×1（数值不变） | `40.0 0.0` | `40 / 0` | `crate.position = pl.global_position + Vector2(40.0, 0.0)` |
| 524 | `scripts/game_main.gd:7195` | 敌人侧 | ×0.5 | `40.0 0.0` | `20 / 0` | `swall.position = pl.global_position + Vector2(40.0, 0.0)` |
| 525 | `scripts/game_main.gd:7262` | 世界侧 | ×1（数值不变） | `21.0 0.0` | `21 / 0` | `var eB := _ml_place_at("goblin", eA.global_position + Vector2(21.0, 0.0), "right")` |
| 526 | `scripts/game_main.gd:7274` | 世界侧 | ×1（数值不变） | `21.0 0.0` | `21 / 0` | `var eD := _ml_place_at("goblin", eC.global_position + Vector2(21.0, 0.0), "right")` |
| 527 | `scripts/game_main.gd:7347` | 世界侧 | ×1（数值不变） | `0` | `0` | `var waited := 0` |
| 528 | `scripts/game_main.gd:7367` | 世界侧 | ×1（数值不变） | `0` | `0` | `var waited0 := 0` |
| 529 | `scripts/game_main.gd:7383` | 世界侧 | ×1（数值不变） | `0` | `0` | `var waited5 := 0` |
| 530 | `scripts/game_main.gd:7402` | 世界侧 | ×1（数值不变） | `0` | `0` | `var waited2 := 0` |
| 531 | `scripts/game_main.gd:7420` | 世界侧 | ×1（数值不变） | `0` | `0` | `var waited3 := 0` |
| 532 | `scripts/game_main.gd:7465` | 世界侧 | ×1（数值不变） | `20261118` | `20261118` | `const _SW_STATE0 := 20261118` |
| 533 | `scripts/game_main.gd:7466` | 世界侧 | ×1（数值不变） | `56` | `56` | `const _SW_DECLARED := 56` |
| 534 | `scripts/game_main.gd:7480` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _sw_checked := 0` |
| 535 | `scripts/game_main.gd:7637` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ref_state := 0` |
| 536 | `scripts/game_main.gd:7786` | 世界侧 | ×1（数值不变） | `0` | `0` | `var w0 := 0` |
| 537 | `scripts/game_main.gd:7802` | 世界侧 | ×1（数值不变） | `0` | `0` | `var w1 := 0` |
| 538 | `scripts/game_main.gd:7838` | 世界侧 | ×1（数值不变） | `20261119` | `20261119` | `const _PD_STATE0 := 20261119` |
| 539 | `scripts/game_main.gd:7839` | 世界侧 | ×1（数值不变） | `83` | `83` | `const _PD_DECLARED := 83` |
| 540 | `scripts/game_main.gd:7841` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _pd_checked := 0` |
| 541 | `scripts/game_main.gd:8038` | 世界侧 | ×1（数值不变） | `0` | `0` | `var alive := 0` |
| 542 | `scripts/game_main.gd:8174` | 世界侧 | ×1（数值不变） | `60.0 0.0` | `60 / 0` | `e1.global_position = pl.global_position + Vector2(60.0, 0.0)	# 拉开：一拍 knock 撞不上东墙` |
| 543 | `scripts/game_main.gd:8297` | 世界侧 | ×1（数值不变） | `40.0 0.0 250.0` | `40 / 0 / 250` | `spawn_player_bullet(pl.global_position + Vector2(40.0, 0.0), Vector2.RIGHT, 250.0, 2.0, 0,` |
| 544 | `scripts/game_main.gd:8321` | 世界侧 | ×1（数值不变） | `0` | `0` | `var k8_alive := 0` |
| 545 | `scripts/game_main.gd:8322` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var k8_max_d := 0.0` |
| 546 | `scripts/game_main.gd:8330` | 世界侧 | ×1（数值不变） | `0` | `0` | `var k8_gone := 0` |
| 547 | `scripts/game_main.gd:8472` | 世界侧 | ×1（数值不变） | `43` | `43` | `const _OG_DECLARED := 43` |
| 548 | `scripts/game_main.gd:8474` | 世界侧 | ×1（数值不变） | `12345` | `12345` | `const _OG_PLAIN_SEED := 12345      # 实测该 seed 不走 barren（口径 §0.4 实验 D：默认档开局 3）` |
| 549 | `scripts/game_main.gd:8475` | 世界侧 | ×1（数值不变） | `777` | `777` | `const _OG_E2E_SEED := 777          # 实测该 seed 掷出 modifier=barren（口径 §0.4 实验 E：13）` |
| 550 | `scripts/game_main.gd:8477` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _og_checked := 0` |
| 551 | `scripts/game_main.gd:8478` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _og_sig_cnt := 0               # diamonds_changed 触发次数` |
| 552 | `scripts/game_main.gd:8479` | 世界侧 | ×1（数值不变） | `-999999` | `-999999` | `var _og_sig_last := -999999        # 末次实参` |
| 553 | `scripts/game_main.gd:8480` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _og_wire_fail := 0             # 探针是否接上授予函数（字符串 call 无静态检查，必须运行期自证）` |
| 554 | `scripts/game_main.gd:8482` | 世界侧 | ×1（数值不变） | `-1 -1` | `-1 / -1` | `var _og_body := Vector2i(-1, -1)      # start_run 函数体 [首行, 末行]（1-based）；E04/E05 只在此范围定位` |
| 555 | `scripts/game_main.gd:8619` | 世界侧 | ×1（数值不变） | `0` | `0` | `var bad := 0` |
| 556 | `scripts/game_main.gd:8898` | 世界侧 | ×1（数值不变） | `-1 -1` | `-1 / -1` | `_og_body = Vector2i(-1, -1)` |
| 557 | `scripts/game_main.gd:8914` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var s := -1` |
| 558 | `scripts/game_main.gd:8920` | 世界侧 | ×1（数值不变） | `-1 -1` | `-1 / -1` | `return Vector2i(-1, -1)` |
| 559 | `scripts/game_main.gd:8927` | 世界侧 | ×1（数值不变） | `2 1` | `2 / 1` | `return Vector2i(s + 2, last + 1)          # 首行取 func 头下一行（跳过函数签名本身）` |
| 560 | `scripts/game_main.gd:8991` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var s := -1` |
| 561 | `scripts/game_main.gd:8999` | 世界侧 | ×1（数值不变） | `0` | `0` | `var hits := 0` |
| 562 | `scripts/game_main.gd:9063` | 世界侧 | ×1（数值不变） | `28` | `28` | `const _PC_DECLARED := 28` |
| 563 | `scripts/game_main.gd:9064` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _pc_checked := 0` |
| 564 | `scripts/game_main.gd:9242` | 世界侧 | ×1（数值不变） | `0` | `0` | `var alt_bad := 0` |
| 565 | `scripts/game_main.gd:9309` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var f01_cnt := -1` |
| 566 | `scripts/game_main.gd:9310` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var f01b_cnt := -1` |
| 567 | `scripts/game_main.gd:9376` | 世界侧 | ×1（数值不变） | `15` | `15` | `const _SB_DECLARED := 15` |
| 568 | `scripts/game_main.gd:9377` | 世界侧 | ×1（数值不变） | `3` | `3` | `const _SB_TIER := 3                 # ABYSS_TIERS 合法档内任取（断言只看是否 >0）` |
| 569 | `scripts/game_main.gd:9378` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _sb_checked := 0` |
| 570 | `scripts/game_main.gd:9545` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var h_lo := -1` |
| 571 | `scripts/game_main.gd:9546` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var h_hi := -1` |
| 572 | `scripts/game_main.gd:9547` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var h_blk := -1` |
| 573 | `scripts/game_main.gd:9552` | 世界侧 | ×1（数值不变） | `-1` | `-1` | `var hs := -1` |
| 574 | `scripts/game_main.gd:9614` | 世界侧 | ×1（数值不变） | `21` | `21` | `const _LING_DECLARED := 21` |
| 575 | `scripts/game_main.gd:9615` | 世界侧 | ×1（数值不变） | `1800` | `1800` | `const _LING_IDLE_FRAMES := 1800   # A-02 静置窗口：1800 物理帧 = 30 秒 @60Hz（project.godot 未覆写 → 默认 60）` |
| 576 | `scripts/game_main.gd:9616` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ling_checked := 0` |
| 577 | `scripts/game_main.gd:9658` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _lg_waited := 0` |
| 578 | `scripts/game_main.gd:9729` | 世界侧 | ×1（数值不变） | `0` | `0` | `var idle_settle := 0` |
| 579 | `scripts/game_main.gd:9911` | 世界侧 | ×1（数值不变） | `999.0 0.0` | `999 / 0` | `var p13b: Vector2 = pk13.global_position if alive13 else p13a + Vector2(999.0, 0.0)` |
| 580 | `scripts/game_main.gd:9922` | 世界侧 | ×1（数值不变） | `30.0 30.0` | `30 / 30` | `var far := Vector2(30.0, 30.0)   # 远离主角：⛔ 让吸附在本条期间吃掉计数` |
| 581 | `scripts/game_main.gd:9929` | 世界侧 | ×1（数值不变） | `99999.0 99999.0` | `99999 / 99999` | `drop_ling(Vector2(99999.0, 99999.0))` |
| 582 | `scripts/game_main.gd:9981` | 世界侧 | ×1（数值不变） | `0` | `0` | `var b03_settle := 0   # 在途回蓝落地次数（实测 d5：入窗 1 颗 → 第 0 帧 mana=8.0 且场上 0 颗）` |
| 583 | `scripts/game_main.gd:10199` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 584 | `scripts/game_main.gd:10218` | 世界侧 | ×1（数值不变） | `21` | `21` | `const F8_DECLARED := 21` |
| 585 | `scripts/game_main.gd:10219` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_checked := 0` |
| 586 | `scripts/game_main.gd:10220` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_failed := 0` |
| 587 | `scripts/game_main.gd:10231` | 世界侧 | ×1（数值不变） | `2 4` | `2 / 4` | `var f8_w := 2 if f8_m == "idle" else 4` |
| 588 | `scripts/game_main.gd:10264` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_filled := 0` |
| 589 | `scripts/game_main.gd:10265` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_empty := 0` |
| 590 | `scripts/game_main.gd:10287` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_bad_a := 0` |
| 591 | `scripts/game_main.gd:10310` | 世界侧 | ×1（数值不变） | `0 128 32` | `0 / 128 / 32` | `var f8_ca := f8_page.get_region(Rect2i(0, f8_i * 128, 32, 32))` |
| 592 | `scripts/game_main.gd:10311` | 世界侧 | ×1（数值不变） | `0 128 32` | `0 / 128 / 32` | `var f8_cb := f8_page.get_region(Rect2i(0, f8_j * 128, 32, 32))` |
| 593 | `scripts/game_main.gd:10324` | 世界侧 | ×1（数值不变） | `0 128 32` | `0 / 128 / 32` | `var f8_cell := f8_page.get_region(Rect2i(0, f8_i2 * 128 + f8_m2 * 32, 32, 32))` |
| 594 | `scripts/game_main.gd:10327` | 世界侧 | ×1（数值不变） | `99 99` | `99 / 99` | `var f8_min := Vector2i(99, 99)` |
| 595 | `scripts/game_main.gd:10333` | 世界侧 | ×1（数值不变） | `` | `` | `f8_pts.append(Vector2i(f8_xx, f8_yy))` |
| 596 | `scripts/game_main.gd:10351` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_pairs := 0` |
| 597 | `scripts/game_main.gd:10357` | 世界侧 | ×1（数值不变） | `2 4` | `2 / 4` | `var f8_nc := 2 if f8_fm == "idle" else 4` |
| 598 | `scripts/game_main.gd:10363` | 世界侧 | ×1（数值不变） | `32 32` | `32 / 32` | `var f8_reg := f8_page.get_region(Rect2i(f8_rx, f8_ry, 32, 32))` |
| 599 | `scripts/game_main.gd:10369` | 世界侧 | ×1（数值不变） | `2 31` | `2 / 31` | `var f8_src := 2 * f8_rx + 31 - (f8_rx + f8_xa)` |
| 600 | `scripts/game_main.gd:10375` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_frames_b := 0` |
| 601 | `scripts/game_main.gd:10386` | 世界侧 | ×1（数值不变） | `128 128` | `128 / 128` | `if f8_at == null or f8_at.region.size != Vector2(128, 128) \` |
| 602 | `scripts/game_main.gd:10392` | 世界侧 | ×1（数值不变） | `128 128` | `128 / 128` | `var f8_cr := Vector2i(int(f8_at.region.position.x) / 128, int(f8_at.region.position.y) / 128)` |
| 603 | `scripts/game_main.gd:10396` | 世界侧 | ×1（数值不变） | `128 128 128` | `128 / 128 / 128` | `f8_cells[f8_cr] = f8_apage.get_region(Rect2i(f8_cr.x * 128, f8_cr.y * 128, 128, 128)) \` |
| 604 | `scripts/game_main.gd:10430` | 世界侧 | ×1（数值不变） | `45.0 45.0` | `45 / 45` | `var f8_v := Vector2(cos(deg_to_rad(45.0 * f8_a)), sin(deg_to_rad(45.0 * f8_a)))` |
| 605 | `scripts/game_main.gd:10446` | 世界侧 | ×1（数值不变） | `22.5 45.0 22.5` | `45/2 / 45 / 45/2` | `var f8_bv := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_b)), sin(deg_to_rad(22.5 + 45.0 * f8_b)))` |
| 606 | `scripts/game_main.gd:10460` | 世界侧 | ×1（数值不变） | `22.5 45.0 22.5` | `45/2 / 45 / 45/2` | `var f8_bv2 := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_bd)), sin(deg_to_rad(22.5 + 45.0 * f8_bd)))` |
| 607 | `scripts/game_main.gd:10472` | 世界侧 | ×1（数值不变） | `45.0 7.0 45.0` | `45 / 7 / 45` | `var f8_v2 := Vector2(cos(deg_to_rad(45.0 * f8_c2 + 7.0)), sin(deg_to_rad(45.0 * f8_c2 + 7.0)))` |
| 608 | `scripts/game_main.gd:10488` | 世界侧 | ×1（数值不变） | `45.0 45.0` | `45 / 45` | `var f8_dv := Vector2(cos(deg_to_rad(45.0 * f8_d)), sin(deg_to_rad(45.0 * f8_d)))` |
| 609 | `scripts/game_main.gd:10505` | 主角侧 | ×2 | `135.0 135.0` | `270 / 270` | `player._aim = Vector2(cos(deg_to_rad(135.0)), sin(deg_to_rad(135.0)))` |
| 610 | `scripts/game_main.gd:10508` | 主角侧 | ×2 | `225.0 225.0` | `450 / 450` | `player._aim = Vector2(cos(deg_to_rad(225.0)), sin(deg_to_rad(225.0)))` |
| 611 | `scripts/game_main.gd:10538` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_changes := 0` |
| 612 | `scripts/game_main.gd:10545` | 世界侧 | ×1（数值不变） | `22.5 22.5` | `45/2 / 45/2` | `var f8_base := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))` |
| 613 | `scripts/game_main.gd:10560` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_changes_b := 0` |
| 614 | `scripts/game_main.gd:10561` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_flip_changes := 0` |
| 615 | `scripts/game_main.gd:10562` | 世界侧 | ×1（数值不变） | `0` | `0` | `var f8_walk_hits := 0` |
| 616 | `scripts/game_main.gd:10569` | 世界侧 | ×1（数值不变） | `22.5 22.5` | `45/2 / 45/2` | `var f8_base_b := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))` |
| 617 | `scripts/game_main.gd:10602` | 世界侧 | ×1（数值不变） | `0 100` | `0 / 100` | `player.velocity = Vector2(0, 100)` |
| 618 | `scripts/game_main.gd:10630` | 世界侧 | ×1（数值不变） | `5` | `5` | `const _HA_DECLARED := 5` |
| 619 | `scripts/game_main.gd:10638` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ha_checked := 0` |
| 620 | `scripts/game_main.gd:10639` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _ha_failed := 0` |
| 621 | `scripts/game_main.gd:10666` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_frame := 0` |
| 622 | `scripts/game_main.gd:10667` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_128 := 0` |
| 623 | `scripts/game_main.gd:10676` | 世界侧 | ×1（数值不变） | `128 128` | `128 / 128` | `if at2 != null and at2.region.size == Vector2(128, 128):` |
| 624 | `scripts/game_main.gd:10689` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_real := 0` |
| 625 | `scripts/game_main.gd:10690` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_static := 0` |
| 626 | `scripts/game_state.gd:20` | 世界侧 | ×1（数值不变） | `3.0` | `3` | `const COMBO_WINDOW := 3.0` |
| 627 | `scripts/game_state.gd:22` | 世界侧 | ×1（数值不变） | `1.0 60.0` | `1 / 60` | `const FIXED_DT := 1.0 / 60.0` |
| 628 | `scripts/game_state.gd:24` | 世界侧 | ×1（数值不变） | `8` | `8` | `const R106_BUFFER_TTL := 8` |
| 629 | `scripts/game_state.gd:47` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var time := 0.0` |
| 630 | `scripts/game_state.gd:48` | 世界侧 | ×1（数值不变） | `0` | `0` | `var kills := 0` |
| 631 | `scripts/game_state.gd:49` | 世界侧 | ×1（数值不变） | `0` | `0` | `var score := 0` |
| 632 | `scripts/game_state.gd:50` | 世界侧 | ×1（数值不变） | `0` | `0` | `var wave := 0` |
| 633 | `scripts/game_state.gd:51` | 世界侧 | ×1（数值不变） | `1` | `1` | `var level := 1` |
| 634 | `scripts/game_state.gd:52` | 世界侧 | ×1（数值不变） | `0` | `0` | `var xp := 0` |
| 635 | `scripts/game_state.gd:53` | 世界侧 | ×1（数值不变） | `5` | `5` | `var xp_need := 5` |
| 636 | `scripts/game_state.gd:54` | 世界侧 | ×1（数值不变） | `0` | `0` | `var combo := 0` |
| 637 | `scripts/game_state.gd:55` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var combo_t := 0.0` |
| 638 | `scripts/game_state.gd:57` | 世界侧 | ×1（数值不变） | `4` | `4` | `const HITSTOP_STEPS := 4` |
| 639 | `scripts/game_state.gd:58` | 世界侧 | ×1（数值不变） | `6` | `6` | `const HITSTOP_STEPS_HEAVY := 6` |
| 640 | `scripts/game_state.gd:59` | 敌人侧 | ×0.5 | `3` | `3/2` | `const HITSTOP_STEPS_BOSS := 3` |
| 641 | `scripts/game_state.gd:60` | 敌人侧 | ×0.5 | `5` | `5/2` | `const HITSTOP_STEPS_BOSS_HEAVY := 5` |
| 642 | `scripts/game_state.gd:61` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var hitstop_t := 0.0` |
| 643 | `scripts/game_state.gd:69` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_buffer_beat := 0` |
| 644 | `scripts/game_state.gd:77` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_buffer_probe_checked := 0` |
| 645 | `scripts/game_state.gd:78` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _r106_buffer_probe_failed := 0` |
| 646 | `scripts/game_state.gd:89` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var enemy_speed_mult := 1.0` |
| 647 | `scripts/game_state.gd:91` | 世界侧 | ×1（数值不变） | `0` | `0` | `var diamonds := 0  # 可消费的残响（同时也是经验来源）` |
| 648 | `scripts/game_state.gd:92` | 世界侧 | ×1（数值不变） | `1` | `1` | `var floor_num := 1` |
| 649 | `scripts/game_state.gd:94` | 世界侧 | ×1（数值不变） | `1` | `1` | `var max_floor := 1` |
| 650 | `scripts/game_state.gd:97` | 世界侧 | ×1（数值不变） | `0` | `0` | `var run_seed := 0` |
| 651 | `scripts/game_state.gd:99` | 世界侧 | ×1（数值不变） | `0` | `0` | `var run_diamonds_earned := 0` |
| 652 | `scripts/game_state.gd:101` | 世界侧 | ×1（数值不变） | `0` | `0` | `var meta_spent := 0` |
| 653 | `scripts/game_state.gd:103` | 敌人侧 | ×0.5 | `0` | `0` | `var _reso_pickups := 0` |
| 654 | `scripts/game_state.gd:117` | 世界侧 | ×1（数值不变） | `0` | `0` | `var sfx_missing_hits := 0` |
| 655 | `scripts/game_state.gd:349` | 世界侧 | ×1（数值不变） | `10 10 1` | `10 / 10 / 1` | `inject_r106_input("bomb", Vector2.RIGHT, Vector2(10, 10), false, 1)` |
| 656 | `scripts/game_state.gd:350` | 世界侧 | ×1（数值不变） | `20 20 1` | `20 / 20 / 1` | `inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)` |
| 657 | `scripts/game_state.gd:353` | 世界侧 | ×1（数值不变） | `20 20 1` | `20 / 20 / 1` | `inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)` |
| 658 | `scripts/game_state.gd:382` | 世界侧 | ×1（数值不变） | `12` | `12` | `var declared := 12` |
| 659 | `scripts/game_state.gd:511` | 世界侧 | ×1（数值不变） | `2.0` | `2` | `const META_RATE := 2.0` |
| 660 | `scripts/game_state.gd:711` | 世界侧 | ×1（数值不变） | `0` | `0` | `var daily_seed := 0` |
| 661 | `scripts/game_state.gd:767` | 世界侧 | ×1（数值不变） | `2166136261` | `2166136261` | `var h := 2166136261` |
| 662 | `scripts/game_state.gd:862` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var calamity_speed_mult := 1.0   # frenzy：敌人移速 ×1.25` |
| 663 | `scripts/game_state.gd:1078` | 世界侧 | ×1（数值不变） | `0` | `0` | `var unknown := 0` |
| 664 | `scripts/game_state.gd:1345` | 世界侧 | ×1（数值不变） | `` | `` | `var size := Vector2i(w, h)` |
| 665 | `scripts/hud.gd:9` | UI 侧 | ×1（独立尺度批） | `12.0` | `12` | `const LEFT_COL_X := 12.0` |
| 666 | `scripts/hud.gd:10` | UI 侧 | ×1（独立尺度批） | `12.0` | `12` | `const LEFT_COL_GAP := 12.0` |
| 667 | `scripts/hud.gd:61` | UI 侧 | ×1（独立尺度批） | `-1` | `-1` | `var _p_trace_sig := -1` |
| 668 | `scripts/hud.gd:75` | UI 侧 | ×1（独立尺度批） | `0.0` | `0` | `var _trace_lift := 0.0          # 乙阶「散成烟」上飘量（旧实现直接 tween position:y，与顺排互斥）` |
| 669 | `scripts/hud.gd:81` | UI 侧 | ×1（独立尺度批） | `1.0` | `1` | `var _font_scale := 1.0` |
| 670 | `scripts/hud.gd:100` | UI 侧 | ×1（独立尺度批） | `12 12` | `12 / 12` | `panel.position = Vector2(12, 12)` |
| 671 | `scripts/hud.gd:109` | UI 侧 | ×1（独立尺度批） | `44 44` | `44 / 44` | `face.custom_minimum_size = Vector2(44, 44)` |
| 672 | `scripts/hud.gd:118` | UI 侧 | ×1（独立尺度批） | `170 14` | `170 / 14` | `_hp_bar.custom_minimum_size = Vector2(170, 14)` |
| 673 | `scripts/hud.gd:123` | UI 侧 | ×1（独立尺度批） | `170 6` | `170 / 6` | `_xp_bar.custom_minimum_size = Vector2(170, 6)` |
| 674 | `scripts/hud.gd:131` | UI 侧 | ×1（独立尺度批） | `170 8` | `170 / 8` | `_mana_bar.custom_minimum_size = Vector2(170, 8)` |
| 675 | `scripts/hud.gd:194` | 敌人侧 | ×0.5 | `0 10` | `0 / 5` | `_boss_bar.custom_minimum_size = Vector2(0, 10)` |
| 676 | `scripts/hud.gd:258` | UI 侧 | ×1（独立尺度批） | `420 0` | `420 / 0` | `_unlock_label.custom_minimum_size = Vector2(420, 0)` |
| 677 | `scripts/hud.gd:274` | UI 侧 | ×1（独立尺度批） | `160 36` | `160 / 36` | `to_menu.custom_minimum_size = Vector2(160, 36)` |
| 678 | `scripts/hud.gd:341` | UI 侧 | ×1（独立尺度批） | `130 96` | `130 / 96` | `_minimap.custom_minimum_size = Vector2(130, 96)` |
| 679 | `scripts/hud.gd:364` | UI 侧 | ×1（独立尺度批） | `110 8` | `110 / 8` | `_skill_bar.custom_minimum_size = Vector2(110, 8)` |
| 680 | `scripts/hud.gd:383` | UI 侧 | ×1（独立尺度批） | `46 26` | `46 / 26` | `p.custom_minimum_size = Vector2(46, 26)` |
| 681 | `scripts/hud.gd:438` | UI 侧 | ×1（独立尺度批） | `20 20` | `20 / 20` | `icon.custom_minimum_size = Vector2(20, 20)` |
| 682 | `scripts/hud.gd:483` | UI 侧 | ×1（独立尺度批） | `` | `` | `c.position = Vector2(LEFT_COL_X, y + lift)` |
| 683 | `scripts/hud.gd:546` | UI 侧 | ×1（独立尺度批） | `16 16` | `16 / 16` | `_modifier_icon.custom_minimum_size = Vector2(16, 16)` |
| 684 | `scripts/hud.gd:562` | UI 侧 | ×1（独立尺度批） | `16 16` | `16 / 16` | `ri.custom_minimum_size = Vector2(16, 16)` |
| 685 | `scripts/hud.gd:740` | UI 侧 | ×1（独立尺度批） | `99 99` | `99 / 99` | `var min_c := Vector2i(99, 99)` |
| 686 | `scripts/hud.gd:741` | UI 侧 | ×1（独立尺度批） | `-99 -99` | `-99 / -99` | `var max_c := Vector2i(-99, -99)` |
| 687 | `scripts/hud.gd:747` | UI 侧 | ×1（独立尺度批） | `1 1` | `1 / 1` | `var span := Vector2(max_c.x - min_c.x + 1, max_c.y - min_c.y + 1)` |
| 688 | `scripts/hud.gd:748` | UI 侧 | ×1（独立尺度批） | `65 14 2.0` | `65 / 14 / 2` | `var origin := Vector2(65 - span.x * 14 / 2.0, 48 - span.y * 12 / 2.0)` |
| 689 | `scripts/hud.gd:764` | UI 侧 | ×1（独立尺度批） | `14 12` | `14 / 12` | `var pos := origin + Vector2(coord.x - min_c.x, coord.y - min_c.y) * Vector2(14, 12)` |
| 690 | `scripts/hud.gd:766` | UI 侧 | ×1（独立尺度批） | `11 9` | `11 / 9` | `r.size = Vector2(11, 9)` |
| 691 | `scripts/hud.gd:779` | UI 侧 | ×1（独立尺度批） | `3 -2` | `3 / -2` | `l.position = pos + Vector2(3, -2)` |
| 692 | `scripts/hud.gd:850` | UI 侧 | ×1（独立尺度批） | `16 16` | `16 / 16` | `t.custom_minimum_size = Vector2(16, 16)` |
| 693 | `scripts/hud.gd:921` | UI 侧 | ×1（独立尺度批） | `1.25 1.25` | `5/4 / 5/4` | `_combo.scale = Vector2(1.25, 1.25)` |
| 694 | `scripts/hud.gd:941` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var pay := 0` |
| 695 | `scripts/menu.gd:18` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var _unlock_icons_ok := 0   # §5.4：解锁页图标解析成功数（断言白框）` |
| 696 | `scripts/menu.gd:23` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var _capture_start_frame := 0 # 忽略发起点击自身的释放残波` |
| 697 | `scripts/menu.gd:122` | UI 侧 | ×1（独立尺度批） | `320 2` | `320 / 2` | `rule.custom_minimum_size = Vector2(320, 2)` |
| 698 | `scripts/menu.gd:144` | UI 侧 | ×1（独立尺度批） | `268 0` | `268 / 0` | `right.custom_minimum_size = Vector2(268, 0)` |
| 699 | `scripts/menu.gd:161` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var _abyss_t: int = 0` |
| 700 | `scripts/menu.gd:207` | UI 侧 | ×1（独立尺度批） | `188 28` | `188 / 28` | `edit.custom_minimum_size = Vector2(188, 28)` |
| 701 | `scripts/menu.gd:212` | UI 侧 | ×1（独立尺度批） | `52 28` | `52 / 28` | `copy_btn.custom_minimum_size = Vector2(52, 28)` |
| 702 | `scripts/menu.gd:217` | UI 侧 | ×1（独立尺度批） | `52 28` | `52 / 28` | `load_btn.custom_minimum_size = Vector2(52, 28)` |
| 703 | `scripts/menu.gd:247` | UI 侧 | ×1（独立尺度批） | `0 0` | `0 / 0` | `band.position = Vector2(0, 0)` |
| 704 | `scripts/menu.gd:248` | UI 侧 | ×1（独立尺度批） | `430 720` | `430 / 720` | `band.size = Vector2(430, 720)` |
| 705 | `scripts/menu.gd:254` | UI 侧 | ×1（独立尺度批） | `90` | `90` | `ln.position = Vector2(90, y)` |
| 706 | `scripts/menu.gd:255` | UI 侧 | ×1（独立尺度批） | `1100 1` | `1100 / 1` | `ln.size = Vector2(1100, 1)` |
| 707 | `scripts/menu.gd:260` | UI 侧 | ×1（独立尺度批） | `700 205` | `700 / 205` | `sep.position = Vector2(700, 205)` |
| 708 | `scripts/menu.gd:261` | UI 侧 | ×1（独立尺度批） | `1 310` | `1 / 310` | `sep.size = Vector2(1, 310)` |
| 709 | `scripts/menu.gd:266` | UI 侧 | ×1（独立尺度批） | `26.0 3.5` | `26 / 7/2` | `var sz := 26.0 - i * 3.5` |
| 710 | `scripts/menu.gd:268` | UI 侧 | ×1（独立尺度批） | `` | `` | `r.size = Vector2(sz, sz)` |
| 711 | `scripts/menu.gd:269` | UI 侧 | ×1（独立尺度批） | `2.0 2.0` | `2 / 2` | `r.pivot_offset = Vector2(sz / 2.0, sz / 2.0)` |
| 712 | `scripts/menu.gd:271` | UI 侧 | ×1（独立尺度批） | `112 34 150` | `112 / 34 / 150` | `r.position = Vector2(112 + i * 34, 150 + i * 12)` |
| 713 | `scripts/menu.gd:276` | UI 侧 | ×1（独立尺度批） | `22.0 3.0` | `22 / 3` | `var sz2 := 22.0 - i * 3.0` |
| 714 | `scripts/menu.gd:278` | UI 侧 | ×1（独立尺度批） | `` | `` | `r2.size = Vector2(sz2, sz2)` |
| 715 | `scripts/menu.gd:279` | UI 侧 | ×1（独立尺度批） | `2.0 2.0` | `2 / 2` | `r2.pivot_offset = Vector2(sz2 / 2.0, sz2 / 2.0)` |
| 716 | `scripts/menu.gd:281` | UI 侧 | ×1（独立尺度批） | `1090 30 570` | `1090 / 30 / 570` | `r2.position = Vector2(1090 - i * 30, 570 - i * 10)` |
| 717 | `scripts/menu.gd:290` | UI 侧 | ×1（独立尺度批） | `268 50` | `268 / 50` | `b.custom_minimum_size = Vector2(268, 50)` |
| 718 | `scripts/menu.gd:360` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var est := 0` |
| 719 | `scripts/menu.gd:516` | UI 侧 | ×1（独立尺度批） | `560 6` | `560 / 6` | `bar.custom_minimum_size = Vector2(560, 6)` |
| 720 | `scripts/menu.gd:530` | UI 侧 | ×1（独立尺度批） | `560 0` | `560 / 0` | `body.custom_minimum_size = Vector2(560, 0)` |
| 721 | `scripts/menu.gd:549` | UI 侧 | ×1（独立尺度批） | `560 0` | `560 / 0` | `fl_l.custom_minimum_size = Vector2(560, 0)` |
| 722 | `scripts/menu.gd:576` | UI 侧 | ×1（独立尺度批） | `430 208` | `430 / 208` | `scroll.custom_minimum_size = Vector2(430, 208)` |
| 723 | `scripts/menu.gd:592` | UI 侧 | ×1（独立尺度批） | `110 0` | `110 / 0` | `l.custom_minimum_size = Vector2(110, 0)` |
| 724 | `scripts/menu.gd:597` | UI 侧 | ×1（独立尺度批） | `230 26` | `230 / 26` | `b.custom_minimum_size = Vector2(230, 26)` |
| 725 | `scripts/menu.gd:605` | UI 侧 | ×1（独立尺度批） | `150 30` | `150 / 30` | `reset.custom_minimum_size = Vector2(150, 30)` |
| 726 | `scripts/menu.gd:745` | UI 侧 | ×1（独立尺度批） | `560 280` | `560 / 280` | `scroll.custom_minimum_size = Vector2(560, 280)` |
| 727 | `scripts/menu.gd:764` | UI 侧 | ×1（独立尺度批） | `24 24` | `24 / 24` | `ic.custom_minimum_size = Vector2(24, 24)` |
| 728 | `scripts/menu.gd:785` | UI 侧 | ×1（独立尺度批） | `170 32` | `170 / 32` | `b.custom_minimum_size = Vector2(170, 32)` |
| 729 | `scripts/menu.gd:818` | UI 侧 | ×1（独立尺度批） | `560 330` | `560 / 330` | `scroll.custom_minimum_size = Vector2(560, 330)` |
| 730 | `scripts/menu.gd:870` | UI 侧 | ×1（独立尺度批） | `32 32` | `32 / 32` | `icon_rect.custom_minimum_size = Vector2(32, 32)` |
| 731 | `scripts/menu.gd:877` | UI 侧 | ×1（独立尺度批） | `110 0` | `110 / 0` | `name_l.custom_minimum_size = Vector2(110, 0)` |
| 732 | `scripts/menu.gd:883` | UI 侧 | ×1（独立尺度批） | `240 0` | `240 / 0` | `desc.custom_minimum_size = Vector2(240, 0)` |
| 733 | `scripts/menu.gd:896` | UI 侧 | ×1（独立尺度批） | `104 0` | `104 / 0` | `state.custom_minimum_size = Vector2(104, 0)` |
| 734 | `scripts/menu.gd:915` | UI 侧 | ×1（独立尺度批） | `86 32` | `86 / 32` | `btn.custom_minimum_size = Vector2(86, 32)` |
| 735 | `scripts/menu.gd:1005` | UI 侧 | ×1（独立尺度批） | `240 44` | `240 / 44` | `b.custom_minimum_size = Vector2(240, 44)` |
| 736 | `scripts/menu.gd:1033` | UI 侧 | ×1（独立尺度批） | `120 0` | `120 / 0` | `l.custom_minimum_size = Vector2(120, 0)` |
| 737 | `scripts/menu.gd:1041` | UI 侧 | ×1（独立尺度批） | `220 26` | `220 / 26` | `s.custom_minimum_size = Vector2(220, 26)` |
| 738 | `scripts/menu.gd:1045` | UI 侧 | ×1（独立尺度批） | `60 0` | `60 / 0` | `val.custom_minimum_size = Vector2(60, 0)` |
| 739 | `scripts/menu.gd:1060` | UI 侧 | ×1（独立尺度批） | `120 0` | `120 / 0` | `l.custom_minimum_size = Vector2(120, 0)` |
| 740 | `scripts/menu.gd:1069` | UI 侧 | ×1（独立尺度批） | `220 30` | `220 / 30` | `o.custom_minimum_size = Vector2(220, 30)` |
| 741 | `scripts/menu.gd:1080` | UI 侧 | ×1（独立尺度批） | `120 0` | `120 / 0` | `l.custom_minimum_size = Vector2(120, 0)` |
| 742 | `scripts/merchant.gd:4` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _t := 0.0` |
| 743 | `scripts/merchant.gd:5` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _base_y := 0.0` |
| 744 | `scripts/merchant.gd:12` | 敌人侧 | ×0.5 | `0 -4` | `0 / -2` | `body.position = Vector2(0, -4)` |
| 745 | `scripts/merchant.gd:24` | 敌人侧 | ×0.5 | `-18 -34` | `-9 / -17` | `label.position = Vector2(-18, -34)` |
| 746 | `scripts/merchant_ledger.gd:6` | 世界侧 | ×1（数值不变） | `1` | `1` | `const SCHEMA := 1` |
| 747 | `scripts/merchant_ledger.gd:7` | 世界侧 | ×1（数值不变） | `24` | `24` | `const LIMIT := 24` |
| 748 | `scripts/meta.gd:15` | 世界侧 | ×1（数值不变） | `1` | `1` | `const VERSION := 1` |
| 749 | `scripts/meta.gd:93` | 世界侧 | ×1（数值不变） | `3` | `3` | `const BOOST_RUNS := 3` |
| 750 | `scripts/pickup.gd:21` | 敌人侧 | ×0.5 | `48.0` | `24` | `const LING_MAGNET_RADIUS := 48.0` |
| 751 | `scripts/pickup.gd:23` | 敌人侧 | ×0.5 | `8.0` | `4` | `const LING_GAIN := 8.0` |
| 752 | `scripts/pickup.gd:26` | 敌人侧 | ×0.5 | `1` | `1/2` | `var value := 1` |
| 753 | `scripts/pickup.gd:30` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _t := 0.0` |
| 754 | `scripts/pickup.gd:32` | 敌人侧 | ×0.5 | `20.0` | `10` | `var _life := 20.0` |
| 755 | `scripts/pickup.gd:52` | 主角侧 | ×2 | `1.4 1.4` | `14/5 / 14/5` | `_sprite.scale = Vector2(1.4, 1.4)` |
| 756 | `scripts/pickup.gd:59` | 主角侧 | ×2 | `1.3 1.3` | `13/5 / 13/5` | `_sprite.scale = Vector2(1.3, 1.3)` |
| 757 | `scripts/pickup.gd:70` | 主角侧 | ×2 | `1.1 1.1` | `11/5 / 11/5` | `_sprite.scale = Vector2(1.1, 1.1)` |
| 758 | `scripts/pickup.gd:79` | 敌人侧 | ×0.5 | `4 0` | `2 / 0` | `_sprite.texture = Assets.at(Assets.T_BOOM, Rect2(Assets.BOOM_FRAME * 4, 0, Assets.BOOM_FRAME, Assets.BOO` |
| 759 | `scripts/pickup.gd:80` | 主角侧 | ×2 | `0.6 0.6` | `6/5 / 6/5` | `_sprite.scale = Vector2(0.6, 0.6)` |
| 760 | `scripts/pickup.gd:89` | 主角侧 | ×2 | `0.75 0.75` | `3/2 / 3/2` | `_sprite.scale = Vector2(0.75, 0.75)` |
| 761 | `scripts/pickup.gd:96` | 主角侧 | ×2 | `8.0` | `16` | `circle.radius = 8.0` |
| 762 | `scripts/pickup.gd:152` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var mult := 1.0` |
| 763 | `scripts/pickup.gd:199` | 敌人侧 | ×0.5 | `0 -14 1` | `0 / -7 / 1/2` | `Game.main.drop_pickup(global_position + Vector2(0, -14), "weapon", 1, _random_weapon())` |
| 764 | `scripts/pickup.gd:201` | 敌人侧 | ×0.5 | `0 -14 1` | `0 / -7 / 1/2` | `Game.main.drop_pickup(global_position + Vector2(0, -14), "relic", 1, _random_relic())` |
| 765 | `scripts/pickup.gd:202` | 敌人侧 | ×0.5 | `-10 6 2` | `-5 / 3 / 1` | `Game.main.drop_pickup(global_position + Vector2(-10, 6), "diamond", 2)` |
| 766 | `scripts/pickup.gd:203` | 敌人侧 | ×0.5 | `10 6 2` | `5 / 3 / 1` | `Game.main.drop_pickup(global_position + Vector2(10, 6), "diamond", 2)` |
| 767 | `scripts/player.gd:19` | 主角侧 | ×2 | `95.0` | `190` | `const BASE_SPEED := 95.0` |
| 768 | `scripts/player.gd:20` | 主角侧 | ×2 | `14.0` | `28` | `const ACCEL := 14.0` |
| 769 | `scripts/player.gd:21` | 主角侧 | ×2 | `22.0` | `44` | `const SKILL_CD := 22.0` |
| 770 | `scripts/player.gd:22` | 主角侧 | ×2 | `6.0` | `12` | `const SKILL_DUR := 6.0` |
| 771 | `scripts/player.gd:24` | 主角侧 | ×2 | `3` | `6` | `const BASE_MAX_HP := 3` |
| 772 | `scripts/player.gd:26` | 主角侧 | ×2 | `3` | `6` | `var hp := 3` |
| 773 | `scripts/player.gd:27` | 主角侧 | ×2 | `2` | `4` | `var bombs := 2` |
| 774 | `scripts/player.gd:28` | 主角侧 | ×2 | `3` | `6` | `var bomb_cap := 3` |
| 775 | `scripts/player.gd:29` | 主角侧 | ×2 | `0` | `0` | `var bomb_level := 0` |
| 776 | `scripts/player.gd:30` | 主角侧 | ×2 | `0` | `0` | `var incense := 0` |
| 777 | `scripts/player.gd:31` | 主角侧 | ×2 | `3` | `6` | `var incense_cap := 3` |
| 778 | `scripts/player.gd:35` | 主角侧 | ×2 | `100.0` | `200` | `var mana_max := 100.0` |
| 779 | `scripts/player.gd:36` | 主角侧 | ×2 | `100.0` | `200` | `var mana := 100.0` |
| 780 | `scripts/player.gd:37` | 主角侧 | ×2 | `0` | `0` | `var insight := 0` |
| 781 | `scripts/player.gd:42` | 主角侧 | ×2 | `0` | `0` | `var slot := 0` |
| 782 | `scripts/player.gd:50` | 主角侧 | ×2 | `0` | `0` | `var extra_count := 0        # 散射弹升级` |
| 783 | `scripts/player.gd:51` | 主角侧 | ×2 | `1.0` | `2` | `var fire_rate_mult := 1.0   # 射速升级` |
| 784 | `scripts/player.gd:52` | 主角侧 | ×2 | `1.0` | `2` | `var bullet_speed_mult := 1.0` |
| 785 | `scripts/player.gd:53` | 主角侧 | ×2 | `0` | `0` | `var mag_bonus := 0          # 遗物「深膛」：近战架式配额 +4（裁-148：保留但仅近战）` |
| 786 | `scripts/player.gd:56` | 主角侧 | ×2 | `0.0` | `0` | `var skill_cd := 0.0` |
| 787 | `scripts/player.gd:57` | 主角侧 | ×2 | `1.0` | `2` | `var skill_cd_mult := 1.0` |
| 788 | `scripts/player.gd:58` | 主角侧 | ×2 | `0.0` | `0` | `var skill_t := 0.0` |
| 789 | `scripts/player.gd:62` | 主角侧 | ×2 | `0.0` | `0` | `var lifesteal_chance := 0.0` |
| 790 | `scripts/player.gd:64` | 主角侧 | ×2 | `0` | `0` | `var bounce_count := 0` |
| 791 | `scripts/player.gd:65` | 主角侧 | ×2 | `0.0` | `0` | `var frost_chance := 0.0` |
| 792 | `scripts/player.gd:66` | 主角侧 | ×2 | `1.0` | `2` | `var bullet_scale := 1.0` |
| 793 | `scripts/player.gd:67` | 主角侧 | ×2 | `1.0` | `2` | `var bullet_dmg_mult := 1.0` |
| 794 | `scripts/player.gd:68` | 主角侧 | ×2 | `0.0` | `0` | `var invuln_bonus := 0.0` |
| 795 | `scripts/player.gd:69` | 主角侧 | ×2 | `1.0` | `2` | `var speed_base := 1.0` |
| 796 | `scripts/player.gd:70` | 主角侧 | ×2 | `1.0` | `2` | `var terrain_speed_mult := 1.0   # 楼层主题地形：移速系数（毒沼 0.7，其余 1.0，由 game_main 设置）` |
| 797 | `scripts/player.gd:71` | 主角侧 | ×2 | `1.0` | `2` | `var terrain_accel_mult := 1.0   # 楼层主题地形：加减速系数（冰面 0.3 = 打滑）` |
| 798 | `scripts/player.gd:72` | 主角侧 | ×2 | `0.0` | `0` | `var crit_chance := 0.0` |
| 799 | `scripts/player.gd:73` | 主角侧 | ×2 | `1.0` | `2` | `var _boss_slow_mult := 1.0   # Boss 冰面脉冲等来源的减速（E6 固定步计时）` |
| 800 | `scripts/player.gd:74` | 主角侧 | ×2 | `0.0` | `0` | `var _boss_slow_t := 0.0` |
| 801 | `scripts/player.gd:75` | 主角侧 | ×2 | `0.0` | `0` | `var relic_suppress_t := 0.0  # Boss 静默脉冲：压制主动遗物输入` |
| 802 | `scripts/player.gd:76` | 主角侧 | ×2 | `0.0` | `0` | `var chain_chance := 0.0     # 连锁闪电` |
| 803 | `scripts/player.gd:77` | 主角侧 | ×2 | `0.0` | `0` | `var poison_chance := 0.0    # 淬毒弹头` |
| 804 | `scripts/player.gd:78` | 主角侧 | ×2 | `0` | `0` | `var shield_charges := 0     # 护盾层数（挡一次伤害）` |
| 805 | `scripts/player.gd:85` | 主角侧 | ×2 | `1.0` | `2` | `var dash_boost_mult := 1.0     # 疾行：冲刺距离/无敌帧倍率` |
| 806 | `scripts/player.gd:89` | 主角侧 | ×2 | `1.0` | `2` | `var rate_buff_mult := 1.0      # 回响击败增益：攻速临时倍率（_tick_buffs 每帧复位）` |
| 807 | `scripts/player.gd:92` | 主角侧 | ×2 | `0.0` | `0` | `var _trail_t := 0.0` |
| 808 | `scripts/player.gd:93` | 主角侧 | ×2 | `0.0` | `0` | `var relic_shield_t := 0.0` |
| 809 | `scripts/player.gd:94` | 主角侧 | ×2 | `0.0` | `0` | `var _dash_t := 0.0` |
| 810 | `scripts/player.gd:101` | 主角侧 | ×2 | `0` | `0` | `var pierce_bonus := 0       # 贯穿弹头 mx_pierce：额外穿透层数` |
| 811 | `scripts/player.gd:110` | 主角侧 | ×2 | `0.0` | `0` | `var luck := 0.0             # 幸运：影响掉落` |
| 812 | `scripts/player.gd:111` | 主角侧 | ×2 | `60.0` | `120` | `var magnet_radius := 60.0` |
| 813 | `scripts/player.gd:112` | 主角侧 | ×2 | `1.0` | `2` | `var damage_mult := 1.0` |
| 814 | `scripts/player.gd:113` | 主角侧 | ×2 | `1.0` | `2` | `var speed_mult := 1.0` |
| 815 | `scripts/player.gd:120` | 主角侧 | ×2 | `0.0` | `0` | `var _reload_t := 0.0` |
| 816 | `scripts/player.gd:123` | 主角侧 | ×2 | `0` | `0` | `var _reload_gen := 0` |
| 817 | `scripts/player.gd:124` | 主角侧 | ×2 | `0.0` | `0` | `var _swap_t := 0.0` |
| 818 | `scripts/player.gd:125` | 主角侧 | ×2 | `0.0` | `0` | `var _fire_cd := 0.0` |
| 819 | `scripts/player.gd:126` | 主角侧 | ×2 | `0.0` | `0` | `var _heavy_hold_t := 0.0	# R99a §H-2：长按 melee_heavy 的累计秒数——按下期间累加、松手当帧结算后立即归零（⛔ 另起第二把秒表）。` |
| 820 | `scripts/player.gd:128` | 主角侧 | ×2 | `0.0` | `0` | `var _step_t := 0.0` |
| 821 | `scripts/player.gd:129` | 主角侧 | ×2 | `-1` | `-2` | `var _step_frame := -1` |
| 822 | `scripts/player.gd:130` | 主角侧 | ×2 | `0` | `0` | `var _step_plays := 0` |
| 823 | `scripts/player.gd:131` | 主角侧 | ×2 | `0` | `0` | `var _step_suppressed := 0` |
| 824 | `scripts/player.gd:132` | 主角侧 | ×2 | `0` | `0` | `var _step_moving_ticks := 0` |
| 825 | `scripts/player.gd:133` | 主角侧 | ×2 | `0` | `0` | `var _step_walk_ticks := 0	# 时钟真推进的拍数（移动且动画是 walk*）——步频的两个分母之一，与 moving 同条并印` |
| 826 | `scripts/player.gd:134` | 主角侧 | ×2 | `0.0` | `0` | `var _step_cycle := 0.0	# 最近一次量到的行走周期（秒），只供探针印数，⛔ 当判定分母的替身` |
| 827 | `scripts/player.gd:135` | 主角侧 | ×2 | `0` | `0` | `var _step_gap_min := 0` |
| 828 | `scripts/player.gd:136` | 主角侧 | ×2 | `0` | `0` | `var _step_gap_max := 0` |
| 829 | `scripts/player.gd:151` | 主角侧 | ×2 | `0` | `0` | `var life_borrow_frames_left: int = 0` |
| 830 | `scripts/player.gd:153` | 主角侧 | ×2 | `0` | `0` | `var life_borrow_shorten_count: int = 0` |
| 831 | `scripts/player.gd:177` | 主角侧 | ×2 | `12` | `24` | `const PARRY_FRAMES := 12` |
| 832 | `scripts/player.gd:178` | 主角侧 | ×2 | `6` | `12` | `const PARRY_HIT_CD := 6` |
| 833 | `scripts/player.gd:179` | 主角侧 | ×2 | `12` | `24` | `const BREAK_CONTROL_FRAMES := 12` |
| 834 | `scripts/player.gd:181` | 主角侧 | ×2 | `0` | `0` | `var _break_control_frames_left := 0` |
| 835 | `scripts/player.gd:182` | 主角侧 | ×2 | `0` | `0` | `var _parry_frames_left := 0` |
| 836 | `scripts/player.gd:183` | 主角侧 | ×2 | `0` | `0` | `var _parry_hit_cd := 0` |
| 837 | `scripts/player.gd:186` | 主角侧 | ×2 | `0.5` | `1` | `const BLOCK_MULT := 0.5` |
| 838 | `scripts/player.gd:187` | 主角侧 | ×2 | `0.0` | `0` | `var _invuln_t := 0.0` |
| 839 | `scripts/player.gd:195` | 主角侧 | ×2 | `0.41421356237309503` | `41421356237309503/50000000000000000` | `const _TAN225 := 0.41421356237309503` |
| 840 | `scripts/player.gd:196` | 主角侧 | ×2 | `0.1227845609029046` | `613922804514523/2500000000000000` | `const _TAN7 := 0.1227845609029046` |
| 841 | `scripts/player.gd:198` | 主角侧 | ×2 | `0.0` | `0` | `var _turn_t := 0.0` |
| 842 | `scripts/player.gd:201` | 主角侧 | ×2 | `0.0` | `0` | `var _wander_t := 0.0` |
| 843 | `scripts/player.gd:202` | 主角侧 | ×2 | `0.0` | `0` | `var _dbg_t := 0.0` |
| 844 | `scripts/player.gd:206` | 主角侧 | ×2 | `0.0` | `0` | `var _stance_t := 0.0` |
| 845 | `scripts/player.gd:207` | 主角侧 | ×2 | `0.0` | `0` | `var _sweep_flow_t := 0.0` |
| 846 | `scripts/player.gd:212` | 主角侧 | ×2 | `0` | `0` | `var _sp_shots := 0` |
| 847 | `scripts/player.gd:214` | 主角侧 | ×2 | `0.0` | `0` | `var _sp_hold_t := 0.0` |
| 848 | `scripts/player.gd:215` | 主角侧 | ×2 | `0` | `0` | `var _sp_window := 0` |
| 849 | `scripts/player.gd:216` | 主角侧 | ×2 | `0` | `0` | `var _sp_moving_window := 0` |
| 850 | `scripts/player.gd:217` | 主角侧 | ×2 | `0` | `0` | `var _sp_leaks := 0` |
| 851 | `scripts/player.gd:219` | 主角侧 | ×2 | `0` | `0` | `var _sp_leaks_dead := 0` |
| 852 | `scripts/player.gd:220` | 主角侧 | ×2 | `0.0` | `0` | `var _sp_len := 0.0` |
| 853 | `scripts/player.gd:221` | 主角侧 | ×2 | `0.0` | `0` | `var _sp_delta_sum := 0.0` |
| 854 | `scripts/player.gd:222` | 主角侧 | ×2 | `0` | `0` | `var _sp_samples := 0` |
| 855 | `scripts/player.gd:223` | 主角侧 | ×2 | `-1` | `-2` | `var _sp_frame_max := -1` |
| 856 | `scripts/player.gd:224` | 主角侧 | ×2 | `1 30` | `2 / 60` | `var _sp_gap_min := 1 << 30` |
| 857 | `scripts/player.gd:225` | 主角侧 | ×2 | `0` | `0` | `var _sp_gap_max := 0` |
| 858 | `scripts/player.gd:226` | 主角侧 | ×2 | `0` | `0` | `var _sp_gap_last := 0` |
| 859 | `scripts/player.gd:227` | 主角侧 | ×2 | `0` | `0` | `var _sp_truncated := 0` |
| 860 | `scripts/player.gd:228` | 主角侧 | ×2 | `-1` | `-2` | `var _sp_pf_last := -1` |
| 861 | `scripts/player.gd:229` | 主角侧 | ×2 | `-1` | `-2` | `var _sp_last_frame := -1` |
| 862 | `scripts/player.gd:230` | 主角侧 | ×2 | `0` | `0` | `var _sp_played_out := 0` |
| 863 | `scripts/player.gd:231` | 主角侧 | ×2 | `0` | `0` | `var _sp_released := 0` |
| 864 | `scripts/player.gd:234` | 主角侧 | ×2 | `0` | `0` | `var _sp_blocks_idle := 0` |
| 865 | `scripts/player.gd:235` | 主角侧 | ×2 | `0` | `0` | `var _sp_blocks_walk := 0` |
| 866 | `scripts/player.gd:236` | 主角侧 | ×2 | `7` | `14` | `const _STANCE_DECLARED := 7` |
| 867 | `scripts/player.gd:239` | 主角侧 | ×2 | `0.0` | `0` | `var _nav_t := 0.0                  # 自动驾驶：距上次采样的时间` |
| 868 | `scripts/player.gd:240` | 主角侧 | ×2 | `0.0` | `0` | `var _avoid_t := 0.0                # 自动驾驶：绕障剩余时间` |
| 869 | `scripts/player.gd:241` | 主角侧 | ×2 | `1.0` | `2` | `var _avoid_sign := 1.0             # 自动驾驶：绕障方向（左右交替）` |
| 870 | `scripts/player.gd:242` | 主角侧 | ×2 | `0.0` | `0` | `var _door_wait := 0.0              # 自动驾驶：贴门却进不去计时` |
| 871 | `scripts/player.gd:255` | 主角侧 | ×2 | `7.0` | `14` | `circle.radius = 7.0` |
| 872 | `scripts/player.gd:257` | 主角侧 | ×2 | `0 4` | `0 / 8` | `shape.position = Vector2(0, 4)` |
| 873 | `scripts/player.gd:265` | 主角侧 | ×2 | `-64 -118` | `-128 / -236` | `sprite.offset = Vector2(-64, -118)` |
| 874 | `scripts/player.gd:267` | 主角侧 | ×2 | `` | `` | `sprite.scale = Vector2(_hero_scale(), _hero_scale())` |
| 875 | `scripts/player.gd:630` | 主角侧 | ×2 | `16.0` | `32` | `var lim := Vector2(Game.main.ARENA_W, Game.main.ARENA_H) * 16.0` |
| 876 | `scripts/player.gd:737` | 主角侧 | ×2 | `45.0 22.5 1` | `90 / 45 / 2` | `var deg := 45.0 * a + 22.5 if d == 1 else 45.0 * a - 22.5` |
| 877 | `scripts/player.gd:738` | 主角侧 | ×2 | `` | `` | `var bv := Vector2(cos(deg_to_rad(deg)), sin(deg_to_rad(deg)))` |
| 878 | `scripts/player.gd:900` | 主角侧 | ×2 | `0` | `0` | `var nf := 0` |
| 879 | `scripts/player.gd:901` | 主角侧 | ×2 | `0.0` | `0` | `var fpsv := 0.0` |
| 880 | `scripts/player.gd:968` | 主角侧 | ×2 | `0.0` | `0` | `var waited := 0.0` |
| 881 | `scripts/player.gd:973` | 主角侧 | ×2 | `0.0 0` | `0 / 0` | `var mean_delta := 0.0 if _sp_samples == 0 else _sp_delta_sum / _sp_samples` |
| 882 | `scripts/player.gd:974` | 主角侧 | ×2 | `0.0 0.0` | `0 / 0` | `var budget := 0.0 if mean_delta <= 0.0 else _sp_len / mean_delta` |
| 883 | `scripts/player.gd:975` | 主角侧 | ×2 | `0` | `0` | `var checked := 0` |
| 884 | `scripts/player.gd:1126` | 主角侧 | ×2 | `10.0 0 -6` | `20 / 0 / -12` | `var muzzle := global_position + _aim * 10.0 + Vector2(0, -6)` |
| 885 | `scripts/player.gd:1131` | 主角侧 | ×2 | `240.0` | `480` | `var echo_range := 240.0` |
| 886 | `scripts/player.gd:1222` | 主角侧 | ×2 | `0` | `0` | `var hits := 0` |
| 887 | `scripts/player.gd:1253` | 主角侧 | ×2 | `0` | `0` | `var swept := 0` |
| 888 | `scripts/player.gd:1389` | 主角侧 | ×2 | `0` | `0` | `var k_in_raise := 0` |
| 889 | `scripts/player.gd:1566` | 主角侧 | ×2 | `8` | `16` | `var n := 8` |
| 890 | `scripts/player.gd:1570` | 主角侧 | ×2 | `1.0 2.0 1.0` | `2 / 4 / 2` | `var dmg := 1.0 * damage_mult * bullet_dmg_mult * (2.0 if crit else 1.0)` |
| 891 | `scripts/player.gd:1581` | 主角侧 | ×2 | `80.0` | `160` | `cloud.position = Game.main.clamp_to_arena(global_position + _aim * 80.0)` |
| 892 | `scripts/player.gd:1621` | 主角侧 | ×2 | `0` | `0` | `var destroyed := 0` |
| 893 | `scripts/player.gd:1641` | 主角侧 | ×2 | `1.1 1.1` | `11/5 / 11/5` | `s.scale = Vector2(1.1, 1.1)` |
| 894 | `scripts/player.gd:1642` | 主角侧 | ×2 | `3.0 64.0` | `6 / 128` | `s.position = Vector2.from_angle(TAU * float(i) / 3.0) * 64.0` |
| 895 | `scripts/player.gd:1664` | 主角侧 | ×2 | `0.0` | `0` | `var waited := 0.0` |
| 896 | `scripts/player.gd:1731` | 主角侧 | ×2 | `0` | `0` | `var slowed := 0` |
| 897 | `scripts/player.gd:1932` | 主角侧 | ×2 | `3 4` | `6 / 8` | `var coord := Vector2i(3, 4)` |
| 898 | `scripts/player.gd:1939` | 主角侧 | ×2 | `1 0` | `2 / 0` | `var ids_c := _shrine_ids(gm._shrine_offers_for(coord + Vector2i(1, 0)))` |
| 899 | `scripts/player.gd:2054` | 主角侧 | ×2 | `0` | `0` | `var f_hits := 0` |
| 900 | `scripts/player.gd:2165` | 主角侧 | ×2 | `0` | `0` | `var cnt5 := 0` |
| 901 | `scripts/player.gd:2453` | 主角侧 | ×2 | `0` | `0` | `var ne_truth := 0` |
| 902 | `scripts/player.gd:2830` | 主角侧 | ×2 | `` | `` | `var best_d := 1e9` |
| 903 | `scripts/player.gd:3101` | 主角侧 | ×2 | `320.0 1.0 11` | `640 / 2 / 22` | `var base_w: float = 320.0 * (1.0 + (11 - 4) * 0.12)` |
| 904 | `scripts/player.gd:3102` | 主角侧 | ×2 | `360.0 1.0 11` | `720 / 2 / 22` | `var base_b: float = 360.0 * (1.0 + (11 - 4) * 0.12)` |
| 905 | `scripts/prop.gd:6` | 世界侧 | ×1（数值不变） | `1` | `1` | `var max_hp := 1` |
| 906 | `scripts/prop.gd:7` | 世界侧 | ×1（数值不变） | `1` | `1` | `var hp := 1` |
| 907 | `scripts/prop.gd:11` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _hit_cd := 0.0` |
| 908 | `scripts/prop.gd:12` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _flash := 0.0` |
| 909 | `scripts/prop.gd:34` | 世界侧 | ×1（数值不变） | `26 22` | `26 / 22` | `rect.size = Vector2(26, 22)` |
| 910 | `scripts/prop.gd:41` | 世界侧 | ×1（数值不变） | `0 2` | `0 / 2` | `_sprite.position = Vector2(0, 2)` |
| 911 | `scripts/prop.gd:92` | 敌人侧 | ×0.5 | `10 0` | `5 / 0` | `Game.main.drop_pickup(global_position + Vector2(10, 0), "heal")` |
| 912 | `scripts/secret_wall.gd:5` | 敌人侧 | ×0.5 | `1` | `1/2` | `var hp := 1  # 一颗炸弹就能开` |
| 913 | `scripts/secret_wall.gd:17` | 敌人侧 | ×0.5 | `46 30` | `23 / 15` | `rect.size = Vector2(46, 30)` |
| 914 | `scripts/secret_wall.gd:23` | 主角侧 | ×2 | `1.5 1.0` | `3 / 2` | `_sprite.scale = Vector2(1.5, 1.0)` |
| 915 | `scripts/shop_stand.gd:6` | 敌人侧 | ×0.5 | `20` | `10` | `var price := 20` |
| 916 | `scripts/shop_stand.gd:27` | 主角侧 | ×2 | `26.0` | `52` | `circle.radius = 26.0` |
| 917 | `scripts/shop_stand.gd:33` | 敌人侧 | ×0.5 | `0 6` | `0 / 3` | `base.position = Vector2(0, 6)` |
| 918 | `scripts/shop_stand.gd:40` | 敌人侧 | ×0.5 | `` | `` | `_icon.scale = Vector2.ONE` |
| 919 | `scripts/shop_stand.gd:45` | 敌人侧 | ×0.5 | `0 -8` | `0 / -4` | `_icon.position = Vector2(0, -8)` |
| 920 | `scripts/shop_stand.gd:55` | 敌人侧 | ×0.5 | `-20 14` | `-10 / 7` | `_price_label.position = Vector2(-20, 14)` |
| 921 | `scripts/shrine_panel.gd:66` | UI 侧 | ×1（独立尺度批） | `220 220` | `220 / 220` | `card.custom_minimum_size = Vector2(220, 220)` |
| 922 | `scripts/shrine_panel.gd:89` | UI 侧 | ×1（独立尺度批） | `190 0` | `190 / 0` | `desc.custom_minimum_size = Vector2(190, 0)` |
| 923 | `scripts/shrine_panel.gd:103` | UI 侧 | ×1（独立尺度批） | `190 0` | `190 / 0` | `flavor.custom_minimum_size = Vector2(190, 0)` |
| 924 | `scripts/slug.gd:8` | 敌人侧 | ×0.5 | `36` | `18` | `const CONTRACT := 36` |
| 925 | `scripts/slug.gd:9` | 敌人侧 | ×0.5 | `360` | `180` | `const POSSESSED := 360` |
| 926 | `scripts/slug.gd:10` | 敌人侧 | ×0.5 | `18` | `9` | `const RELEASE := 18` |
| 927 | `scripts/slug.gd:11` | 敌人侧 | ×0.5 | `48` | `24` | `const STAGGER := 48` |
| 928 | `scripts/slug.gd:12` | 敌人侧 | ×0.5 | `60` | `30` | `const SHORTEN := 60` |
| 929 | `scripts/slug.gd:13` | 敌人侧 | ×0.5 | `3` | `3/2` | `const MAX_SHORTEN := 3` |
| 930 | `scripts/slug.gd:20` | 敌人侧 | ×0.5 | `0` | `0` | `var life_borrow_frames_left := 0` |
| 931 | `scripts/slug.gd:21` | 敌人侧 | ×0.5 | `0` | `0` | `var life_borrow_shorten_count := 0` |
| 932 | `scripts/slug.gd:28` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_cycle := 0` |
| 933 | `scripts/slug.gd:29` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_age_frames := 0` |
| 934 | `scripts/slug.gd:33` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _signature_echo_amount := 0.0` |
| 935 | `scripts/slug.gd:35` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_repair_left := 0` |
| 936 | `scripts/slug.gd:36` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_repair_done := 0` |
| 937 | `scripts/slug.gd:39` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_vines_left := 0` |
| 938 | `scripts/slug.gd:41` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_windup_left := 0` |
| 939 | `scripts/slug.gd:42` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_recovery_left := 0` |
| 940 | `scripts/slug.gd:43` | 敌人侧 | ×0.5 | `30` | `15` | `var _signature_cd := 30` |
| 941 | `scripts/slug.gd:44` | 敌人侧 | ×0.5 | `0` | `0` | `var _signature_effect_left := 0` |
| 942 | `scripts/slug.gd:52` | 敌人侧 | ×0.5 | `3.0` | `3/2` | `var hp := 3.0` |
| 943 | `scripts/slug.gd:53` | 敌人侧 | ×0.5 | `3.0` | `3/2` | `var max_hp := 3.0` |
| 944 | `scripts/slug.gd:54` | 敌人侧 | ×0.5 | `50.0` | `25` | `var speed := 50.0` |
| 945 | `scripts/slug.gd:55` | 敌人侧 | ×0.5 | `1` | `1/2` | `var dmg := 1` |
| 946 | `scripts/slug.gd:56` | 敌人侧 | ×0.5 | `1` | `1/2` | `var xp_value := 1` |
| 947 | `scripts/slug.gd:57` | 敌人侧 | ×0.5 | `10` | `5` | `var score_value := 10` |
| 948 | `scripts/slug.gd:60` | 敌人侧 | ×0.5 | `0` | `0` | `var shield_hits := 0` |
| 949 | `scripts/slug.gd:63` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _heal_t := 0.0` |
| 950 | `scripts/slug.gd:67` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _hit_cd := 0.0` |
| 951 | `scripts/slug.gd:68` | 敌人侧 | ×0.5 | `2.0` | `1` | `var _shoot_cd := 2.0` |
| 952 | `scripts/slug.gd:69` | 敌人侧 | ×0.5 | `6.0` | `3` | `var _summon_cd := 6.0` |
| 953 | `scripts/slug.gd:71` | 敌人侧 | ×0.5 | `0` | `0` | `var _prime_t := 0` |
| 954 | `scripts/slug.gd:72` | 敌人侧 | ×0.5 | `4.5` | `9/4` | `var _dash_cd := 4.5` |
| 955 | `scripts/slug.gd:73` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _dash_t := 0.0` |
| 956 | `scripts/slug.gd:78` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_windup_left := 0` |
| 957 | `scripts/slug.gd:79` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_active_left := 0` |
| 958 | `scripts/slug.gd:80` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_recovery_left := 0` |
| 959 | `scripts/slug.gd:86` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_ai_checked := 0` |
| 960 | `scripts/slug.gd:87` | 敌人侧 | ×0.5 | `0` | `0` | `var _r106_ai_failed := 0` |
| 961 | `scripts/slug.gd:88` | 敌人侧 | ×0.5 | `1.0` | `1/2` | `var _slow_mult := 1.0` |
| 962 | `scripts/slug.gd:89` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _slow_t := 0.0` |
| 963 | `scripts/slug.gd:90` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _stun_t := 0.0     # S40-c／C1：眩晕剩余（秒，FIXED_DT 递减）。⛔ 进存档、⛔ 进 E1 指纹串` |
| 964 | `scripts/slug.gd:91` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _phase := 0.0` |
| 965 | `scripts/slug.gd:92` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _bob := 0.0` |
| 966 | `scripts/slug.gd:94` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _echo_t := 0.0   # F3/B 回响：镜像/突进周期计时（E6 固定步）` |
| 967 | `scripts/slug.gd:95` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _poison_t := 0.0` |
| 968 | `scripts/slug.gd:96` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _poison_dps := 0.0` |
| 969 | `scripts/slug.gd:97` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _poison_acc := 0.0` |
| 970 | `scripts/slug.gd:111` | 主角侧 | ×2 | `9.0` | `18` | `circle.radius = 9.0` |
| 971 | `scripts/slug.gd:117` | 敌人侧 | ×0.5 | `0 12` | `0 / 6` | `_shadow.position = Vector2(0, 12)` |
| 972 | `scripts/slug.gd:161` | 敌人侧 | ×0.5 | `` | `` | `scale = Vector2.ONE` |
| 973 | `scripts/slug.gd:182` | 敌人侧 | ×0.5 | `` | `` | `scale = Vector2.ONE * float(_cfg["scale"])` |
| 974 | `scripts/slug.gd:229` | 敌人侧 | ×0.5 | `` | `` | `scale = Vector2.ONE * float(_cfg["scale"])` |
| 975 | `scripts/slug.gd:248` | 敌人侧 | ×0.5 | `0 -20` | `0 / -10` | `ic.position = Vector2(0, -20)` |
| 976 | `scripts/slug.gd:249` | 敌人侧 | ×0.5 | `0.7 0.7` | `7/20 / 7/20` | `ic.scale = Vector2(0.7, 0.7)` |
| 977 | `scripts/slug.gd:387` | 敌人侧 | ×0.5 | `1.0 6.0 0.04` | `1/2 / 3 / 1/50` | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| 978 | `scripts/slug.gd:442` | 敌人侧 | ×0.5 | `1.0 6.0 0.04` | `1/2 / 3 / 1/50` | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| 979 | `scripts/slug.gd:571` | 敌人侧 | ×0.5 | `0` | `0` | `var healed := 0` |
| 980 | `scripts/slug.gd:779` | 敌人侧 | ×0.5 | `0.0` | `0` | `velocity = Vector2(signf(horizontal), 0.0) * speed + _knock` |
| 981 | `scripts/slug.gd:801` | 敌人侧 | ×0.5 | `82.0` | `41` | `var keep := 82.0` |
| 982 | `scripts/slug.gd:807` | 敌人侧 | ×0.5 | `0.7` | `7/20` | `velocity = Vector2(dir.y, -dir.x) * speed * 0.7 + _knock` |
| 983 | `scripts/slug.gd:831` | 敌人侧 | ×0.5 | `0.0` | `0` | `var audio_dist := 0.0` |
| 984 | `scripts/slug.gd:961` | 敌人侧 | ×0.5 | `18.0 0 -4` | `9 / 0 / -2` | `var ash_pos := Vector2.from_angle(angle) * 18.0 + Vector2(0, -4)` |
| 985 | `scripts/slug.gd:965` | 敌人侧 | ×0.5 | `-10 -28 10` | `-5 / -14 / 5` | `draw_line(Vector2(-10, -28), Vector2(10, -16), Color(0.78, 0.95, 0.62), 2.0)` |
| 986 | `scripts/slug.gd:966` | 敌人侧 | ×0.5 | `10 -28 -10` | `5 / -14 / -5` | `draw_line(Vector2(10, -28), Vector2(-10, -16), Color(0.78, 0.95, 0.62), 2.0)` |
| 987 | `scripts/slug.gd:968` | 敌人侧 | ×0.5 | `-8 -30 16` | `-4 / -15 / 8` | `draw_rect(Rect2(Vector2(-8, -30), Vector2(16, 14)), Color(0.78, 0.95, 0.62), false, 2.0)` |
| 988 | `scripts/slug.gd:971` | 敌人侧 | ×0.5 | `-10 10 -30` | `-5 / 5 / -15` | `draw_line(Vector2(-10 + i * 10, -30), Vector2(-6 + i * 10, -14), Color(0.55, 1.05, 0.55), 2.0)` |
| 989 | `scripts/slug.gd:974` | 敌人侧 | ×0.5 | `-10 -22 10` | `-5 / -11 / 5` | `draw_line(Vector2(-10, -22), Vector2(10, -22), Color(0.72, 0.9, 1.25), 2.0)` |
| 990 | `scripts/slug.gd:975` | 敌人侧 | ×0.5 | `0 -32 0` | `0 / -16 / 0` | `draw_line(Vector2(0, -32), Vector2(0, -12), Color(0.72, 0.9, 1.25), 2.0)` |
| 991 | `scripts/slug.gd:978` | 敌人侧 | ×0.5 | `-10 8 -28` | `-5 / 4 / -14` | `draw_line(Vector2(-10 + i * 8, -28 + i * 5), Vector2(-6 + i * 8, -20 + i * 5), Color(0.72, 0.9, 1.25), 1` |
| 992 | `scripts/slug.gd:981` | 敌人侧 | ×0.5 | `1.0 42` | `1/2 / 21` | `var progress := 1.0 - float(_signature_repair_left) / float(_cfg.get("repair_frames", 42))` |
| 993 | `scripts/slug.gd:982` | 敌人侧 | ×0.5 | `0 -22 10.0` | `0 / -11 / 5` | `draw_arc(Vector2(0, -22), 10.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 16, Color(1.0, 0.55, 0.2), 2.0)` |
| 994 | `scripts/slug.gd:984` | 主角侧 | ×2 | `0 -22 4.0` | `0 / -44 / 8` | `draw_circle(Vector2(0, -22), 4.0, Color(1.0, 0.85, 0.25))` |
| 995 | `scripts/slug.gd:988` | 敌人侧 | ×0.5 | `0 -22 6.0` | `0 / -11 / 3` | `draw_arc(Vector2(0, -22), 6.0, 0.0, TAU, 12, mark, 1.5)` |
| 996 | `scripts/slug.gd:990` | 敌人侧 | ×0.5 | `0 -28 6` | `0 / -14 / 3` | `draw_polyline(PackedVector2Array([Vector2(0, -28), Vector2(6, -22), Vector2(0, -16), Vector2(-6, -22), V` |
| 997 | `scripts/slug.gd:992` | 敌人侧 | ×0.5 | `0 -22 6.0` | `0 / -11 / 3` | `draw_arc(Vector2(0, -22), 6.0, 0.4, PI - 0.4, 8, mark, 1.5)` |
| 998 | `scripts/slug.gd:994` | 敌人侧 | ×0.5 | `-6 -28 6` | `-3 / -14 / 3` | `draw_line(Vector2(-6, -28), Vector2(6, -16), mark, 1.5)` |
| 999 | `scripts/slug.gd:995` | 敌人侧 | ×0.5 | `6 -28 -6` | `3 / -14 / -3` | `draw_line(Vector2(6, -28), Vector2(-6, -16), mark, 1.5)` |
| 1000 | `scripts/slug.gd:997` | 敌人侧 | ×0.5 | `-7 -22 7` | `-7/2 / -11 / 7/2` | `draw_line(Vector2(-7, -22), Vector2(7, -22), mark, 1.5)` |
| 1001 | `scripts/slug.gd:998` | 敌人侧 | ×0.5 | `0 -29 0` | `0 / -29/2 / 0` | `draw_line(Vector2(0, -29), Vector2(0, -15), mark, 1.5)` |
| 1002 | `scripts/slug.gd:1000` | 敌人侧 | ×0.5 | `-6 -28 12` | `-3 / -14 / 6` | `draw_rect(Rect2(Vector2(-6, -28), Vector2(12, 12)), mark, false, 1.5)` |
| 1003 | `scripts/slug.gd:1002` | 敌人侧 | ×0.5 | `0 -29 6` | `0 / -29/2 / 3` | `draw_polyline(PackedVector2Array([Vector2(0, -29), Vector2(6, -22), Vector2(0, -15), Vector2(-6, -22), V` |
| 1004 | `scripts/slug.gd:1108` | 主角侧 | ×2 | `0.8 1.0` | `8/5 / 2` | `sprite.scale = Vector2(0.8, 1.0)` |
| 1005 | `scripts/slug.gd:1110` | 主角侧 | ×2 | `1.0 0.8` | `2 / 8/5` | `sprite.scale = Vector2(1.0, 0.8)` |
| 1006 | `scripts/slug.gd:1115` | 主角侧 | ×2 | `` | `` | `sprite.scale = Vector2.ONE)` |
| 1007 | `scripts/slug.gd:1138` | 敌人侧 | ×0.5 | `50 0 100` | `25 / 0 / 50` | `_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(50, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "线段中心命` |
| 1008 | `scripts/slug.gd:1139` | 敌人侧 | ×0.5 | `50 20 100` | `25 / 10 / 50` | `_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 20), Vector2.ZERO, Vector2(100, 0), 7.0), "` |
| 1009 | `scripts/slug.gd:1140` | 敌人侧 | ×0.5 | `100 0 100` | `50 / 0 / 50` | `_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(100, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "零长段端` |
| 1010 | `scripts/slug.gd:1141` | 敌人侧 | ×0.5 | `50 8 100` | `25 / 4 / 50` | `_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 8), Vector2.ZERO, Vector2(100, 0), 7.0), "胶` |
| 1011 | `scripts/slug.gd:1154` | 敌人侧 | ×0.5 | `12` | `6` | `var declared := 12` |
| 1012 | `scripts/slug.gd:1207` | 敌人侧 | ×0.5 | `-10 20 0` | `-5 / 10 / 0` | `Game.main.spawn_slug("mini", global_position + Vector2(-10 + i * 20, 0))` |
| 1013 | `scripts/slug.gd:1216` | 敌人侧 | ×0.5 | `-10 0 10` | `-5 / 0 / 5` | `for off in [Vector2(-10, 0), Vector2(10, 0)]:` |
| 1014 | `scripts/toxic_cloud.gd:5` | 敌人侧 | ×0.5 | `42.0` | `21` | `var radius := 42.0` |
| 1015 | `scripts/toxic_cloud.gd:6` | 敌人侧 | ×0.5 | `5.0` | `5/2` | `var life := 5.0` |
| 1016 | `scripts/toxic_cloud.gd:7` | 敌人侧 | ×0.5 | `0.8` | `2/5` | `var tick := 0.8` |
| 1017 | `scripts/toxic_cloud.gd:9` | 敌人侧 | ×0.5 | `0.5` | `1/4` | `var slow_mult := 0.5     # friendly：区域内敌人减速系数` |
| 1018 | `scripts/toxic_cloud.gd:10` | 敌人侧 | ×0.5 | `0.5` | `1/4` | `var dot_dmg := 0.5       # friendly：每次 tick 对敌人伤害` |
| 1019 | `scripts/toxic_cloud.gd:15` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _t := 0.0` |
| 1020 | `scripts/toxic_cloud.gd:16` | 敌人侧 | ×0.5 | `0.0` | `0` | `var _tick_t := 0.0` |
| 1021 | `scripts/toxic_cloud.gd:38` | 敌人侧 | ×0.5 | `4 0` | `2 / 0` | `s.texture = Assets.at(Assets.T_BOOM, Rect2(Assets.BOOM_FRAME * 4, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAM` |
| 1022 | `scripts/toxic_cloud.gd:39` | 敌人侧 | ×0.5 | `0.28 0.28 0.8` | `7/50 / 7/50 / 2/5` | `s.scale = Vector2(0.28, 0.28) * (0.8 + i * 0.12)` |
| 1023 | `scripts/toxic_cloud.gd:41` | 敌人侧 | ×0.5 | `5.0 10.0` | `5/2 / 5` | `s.position = Vector2.from_angle(TAU * i / 5.0) * 10.0` |
| 1024 | `scripts/toxic_cloud.gd:54` | 敌人侧 | ×0.5 | `5.0 0.9 10.0` | `5/2 / 9/20 / 5` | `s.position = Vector2.from_angle(TAU * i / 5.0 + _t * 0.9) * (10.0 + sin(_t * 3.0 + i) * 3.0)` |
| 1025 | `scripts/turret.gd:17` | 世界侧 | ×1（数值不变） | `0` | `0` | `var tier := 0` |
| 1026 | `scripts/turret.gd:19` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _orbit_angle := 0.0` |
| 1027 | `scripts/turret.gd:20` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var _fire_cd := 0.0` |
| 1028 | `scripts/turret.gd:22` | 世界侧 | ×1（数值不变） | `0` | `0` | `var _unit_index := 0` |
| 1029 | `scripts/turret.gd:62` | 世界侧 | ×1（数值不变） | `0 -10` | `0 / -10` | `var anchor: Vector2 = target.global_position + Vector2(0, -10)` |
| 1030 | `scripts/upgrade_panel.gd:68` | UI 侧 | ×1（独立尺度批） | `210 280` | `210 / 280` | `card.custom_minimum_size = Vector2(210, 280)` |
| 1031 | `scripts/upgrade_panel.gd:83` | UI 侧 | ×1（独立尺度批） | `64 64` | `64 / 64` | `icon.custom_minimum_size = Vector2(64, 64)` |
| 1032 | `scripts/upgrade_panel.gd:98` | UI 侧 | ×1（独立尺度批） | `180 0` | `180 / 0` | `desc.custom_minimum_size = Vector2(180, 0)` |
| 1033 | `scripts/upgrade_panel.gd:110` | UI 侧 | ×1（独立尺度批） | `180 0` | `180 / 0` | `set_hint.custom_minimum_size = Vector2(180, 0)` |
| 1034 | `scripts/upgrade_panel.gd:177` | UI 侧 | ×1（独立尺度批） | `999` | `999` | `var best_left := 999` |
| 1035 | `scripts/upgrade_panel.gd:201` | UI 侧 | ×1（独立尺度批） | `0` | `0` | `var _shot_idx := 0   # 每次开面板独立编号，避免后开覆盖先开（A3 需要看第一次 2/3 状态）` |
| 1036 | `scripts/upgrade_panel.gd:247` | UI 侧 | ×1（独立尺度批） | `15` | `15` | `const REROLL_COST := 15` |
| 1037 | `scripts/upgrades.gd:66` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 1038 | `scripts/upgrades.gd:91` | 世界侧 | ×1（数值不变） | `1.0` | `1` | `var mult := 1.0` |
| 1039 | `scripts/validate.gd:296` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var damage_sum := 0.0` |
| 1040 | `scripts/validate.gd:439` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 1041 | `scripts/validate.gd:531` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var prev_hp := 0.0` |
| 1042 | `scripts/validate.gd:532` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var prev_speed := 0.0` |
| 1043 | `scripts/validate.gd:533` | 世界侧 | ×1（数值不变） | `0.0` | `0` | `var prev_dmg := 0.0` |
| 1044 | `scripts/validate.gd:568` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n_melee := 0` |
| 1045 | `scripts/validate.gd:823` | 世界侧 | ×1（数值不变） | `0` | `0` | `var tier1 := 0` |
| 1046 | `scripts/validate.gd:824` | 世界侧 | ×1（数值不变） | `0` | `0` | `var tier2 := 0` |
| 1047 | `scripts/validate.gd:825` | 世界侧 | ×1（数值不变） | `0` | `0` | `var exempt := 0` |
| 1048 | `scripts/validate.gd:826` | 世界侧 | ×1（数值不变） | `0` | `0` | `var miss := 0` |
| 1049 | `scripts/validate.gd:844` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ghost := 0` |
| 1050 | `scripts/validate.gd:869` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 1051 | `scripts/validate.gd:883` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 1052 | `scripts/validate.gd:928` | 世界侧 | ×1（数值不变） | `0` | `0` | `var total := 0` |
| 1053 | `scripts/validate.gd:1134` | 世界侧 | ×1（数值不变） | `0` | `0` | `var ungated := 0` |
| 1054 | `scripts/validate.gd:1208` | 世界侧 | ×1（数值不变） | `0` | `0` | `var n := 0` |
| 1055 | `scripts/validate.gd:1335` | 世界侧 | ×1（数值不变） | `0` | `0` | `var checked := 0` |
| 1056 | `scripts/validate.gd:1391` | 世界侧 | ×1（数值不变） | `2` | `2` | `const LING_COST_MIN := 2	# V-03 基准区间下沿（裁-144 初稿标定）` |
| 1057 | `scripts/validate.gd:1392` | 世界侧 | ×1（数值不变） | `14` | `14` | `const LING_COST_MAX := 14	# V-03 基准区间上沿` |

## 四、本刀的结论与边界

1. 🔴 **主角 scale 与敌人 scale 不同带**：主角在 `sprite`（⛔ 碰碰撞）・敌人在 `self`（连碰撞一起缩）・⇒ 丁档「敌人 ×0.5」会把敌人受击框一起减半・**需人判**是否同时把敌人碰撞半径补回（见 CS|SELF-SCALE-WARN）。
2. 🔴 `camera.zoom` 与 `_pcam.zoom` 成对（`game_main.gd:5423/5436`）・`⛔ 只改一处`＝运行时被 PhantomCamera 覆盖（刀 B 已实测过这条接管链：`phantom_camera_host.gd:877/882/884/886`）。
3. ✅ 全仓 ⛔ 手动世界↔屏幕换算（无 `×/÷ ZOOM`）・换算都走引擎 canvas 变换 ⇒ ZOOM 变运行时阶梯的**代码冲击面很小**、主要冲击在**断言与基线**（V-12 像素级・`:1242-1258` 一带）。
4. ⚠ `data.gd` 敌人 `scale` 配置值非整族（0.6/0.95/1.15/1.35/1.5/2.4…）・律五「scale×ZOOM＝T」下要么改配置要么重烘源图・枚数与逐条见 CS|CFG-SCALE 与交付③（r272）。
5. 场地：丁档视野 480×270 世界px・场地 704×448 不变 ⇒ §九 9.3 阻塞消失（v2 表 §二·五 降级为「若改 60 格视野」备查）。
6. ⛔ 实现・⛔ 动任何被扫件・⛔ 定档位表（§10.2 四档由主理人定）・⛔ 自裁 UI/信样。

## 五、复现

```
python _tools/sp46_quality/r273_zoom_census.py
```
