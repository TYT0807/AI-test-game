# SPR47 编程侧普查 v2 · 世界 px 常数分带表 ＋ 主角 scale 连带冲击面（S47-A 交付①）

> 出件：编程侧 ・ 扫描时刻 2026-12-10 12:48:21 ・ 刀号 r270b（v1＝r270・`8883f780`・就地冻结 ⛔ 覆写）
> 目标态＝**③′**（主理人 12:4x 口径变更・见 `SPR47_设计实稿…_v1.md` §八 `d9c930ae`）：`viewport 1280x720`／`ZOOM 2.0`／`hero sprite.scale 0.25→1.0`／`b=1`／⛔ 重烘／NPC scale 不动。
> **v1→v2 的实质差别**：v1 按「世界尺度整体 ×4」给 `×4 后值`，前提错了——现扫 `player.gd:267` 缩放落在 **sprite 子节点**、`:258` 碰撞形状挂在 **未缩放的 self** ⇒ 同文件两种单位空间。v2 改为**分带**，×4 只对 A 带自动成立、B 带是「若维持比例则需手改 ×4」、C/D/E/F/G/H 带 ⛔ 乘 4。

## 〇、被扫件身份（现扫）

| 件 | md5_8/B/LF/CR |
|---|---|
| `scripts/game_main.gd` | 7a536120/544790B/LF10756/CR10756 |
| `scripts/player.gd` | 163a94d5/169999B/LF3314/CR0 |
| `scripts/merchant.gd` | 92242d06/943B/LF32/CR0 |
| `scripts/assets.gd` | 0056ac94/27985B/LF670/CR0 |
| `scripts/data.gd` | ac37e52d/48586B/LF835/CR0 |
| `scripts/slug.gd` | 5d16310a/47659B/LF1218/CR0 |
| `scripts/boss.gd` | 0bab1e33/32927B/LF937/CR0 |
| `scripts/bullet.gd` | 6e0a019d/8388B/LF247/CR0 |
| `scripts/pickup.gd` | a6ec1598/7081B/LF218/CR0 |
| `project.godot` | eed0440a/1280B/LF52/CR0 |
| `scene/game.tscn` | e6fcf64d/200B/LF6/CR0 |

## 一、带定义与 ×4 语义

| 带 | 含义 | 换档传导 | ×4 列的含义 |
|---|---|---|---|
| A | A 主角sprite局部（自动×4） | 随 `sprite.scale` 自动放大 | ⛔ 手改（改了＝双重放大） |
| B | B 根空间·锚主角（换代必查） | ⛔ 自动传导（挂在未缩放根节点） | 若维持视觉/碰撞比＝×4・需人判 |
| C | C 世界空间·与主角无关（数值不变） | 数值不变（只有相对观感变） | 不适用・需人判的另说 |
| D | D 实体自缩放（杠杆） | 由实体自定・③′ 下 ⛔ 改值 | 不适用（律五整数性另查 r272） |
| E | E UI px | 不随世界换代（UI 独立尺度批） | 不适用 |
| F | F 图集texel | 图集侧・⛔ 代码换算 | 不适用 |
| G | G 时间/帧 | ⛔ 空间量纲 | 不适用 |
| H | H 无量纲/数值 | ⛔ 空间量纲 | 不适用 |
| U | U 未定 | 未定 | 不适用 |
| 杠杆 | 杠杆（scale 本身） | 杠杆本身 | 不适用 |

### 1.1 T 值核算（律五・全场同轴）

| 档 | b | hero scale | ZOOM | viewport | T@1280 | T@1920 | T@2560 |
|---|---|---|---|---|---|---|---|
| 现网 | 1 | 0.25 | 3.0 | 960x540 | 1 | 3/2 | 2 |
| **③′（推荐）** | **1** | **1.0** | **2.0** | **1280x720** | 2 | 3 | 4 |
| ③（备选・64真点重烘） | 2 | 1.0 | 2.0 | 1280x720 | 4 | 6 | 8 |

⇒ **③′ 的 T＝2/3/4 三档全整**（与 §八:106 逐字对上）・现网 T＝0.75/1.125/1.5 **全非整**（＝主角必糊的根因）。

### 1.2 主角身体几何（根空间・世界 px）

| 量 | 现网 | ③′ | 口径 |
|---|---|---|---|
| 格高（128 texel） | 32 | **128** | 128×scale |
| 内容高（83 texel） | 83/4 | **83** | r269 主连通块 166 物理px ÷ T=2 |
| 内容换算格数 | 1.3 | **5.19** | ÷TILE 16 |
| 碰撞圆直径 | 14 | 14 | `player.gd:255 radius 7.0`・挂未缩放 self ⇒ 不自动变 |
| 视觉(格)/碰撞比 | 2.29 | **9.14** | 主理人 §八 的 2.3→9 复算成立 |
| 磁吸半径／视觉半宽 | 60／16 | **60／64 ⚠** | `player.gd:111`・新档吸附圈整个缩进身体剪影 |
| 占屏高 | 11.5% | **23.1%** | 内容高 ÷ 视野高 |

## 二、连带冲击面（主理人 12:4x 加的一项・逐条）

| # | 文件:行 | 带 | 现值 | ③′ 目标值 | 需人判 | 冲击说明 | 原行 |
|---|---|---|---|---|---|---|---|
| 1 | `scripts/player.gd:255` | B | 7.0（世界px・半径） | 28.0（×4） | 是 | 挂在未缩放 self ⇒ 视觉变 4 倍而碰撞不变・碰撞/视觉比从 1:2.29 掉到 1:9.14 | `circle.radius = 7.0` |
| 2 | `scripts/player.gd:257` | B | (0, 4)（世界px） | (0, 16)（×4） | 是 | 圆心的脚底偏移同带・⛔ 只改 radius 会偏心 | `shape.position = Vector2(0, 4)` |
| 3 | `scripts/player.gd:265` | A | (-64,-118)（texel 级局部） | 不变（自动 ×4） | 否 | 见 CS\|OFFSET-COMPOSE・改了＝双重放大・脚底锚点会漂 | `sprite.offset = Vector2(-64, -118)` |
| 4 | `scripts/player.gd:267` | 杠杆 | 0.25（缺省） | 1.0 | 否 | 换代杠杆本身・:708 注释明写「⛔ 影响碰撞／相机（只动 sprite.scale）」——此注释在换代后仍成立但语义要重述（归主理人） | `sprite.scale = Vector2(_hero_scale(), _hero_scale())` |
| 5 | `scripts/player.gd:712` | 杠杆 | 0.25 | 1.0 | 否 | 缺省值落点・环境变量 SMOKE_HERO_SCALE 可覆盖（:710） | `return 0.25` |
| 6 | `scripts/player.gd:111` | B | 60.0（世界px） | 240.0（×4） | 是 | ⚠ 新档下视觉半宽＝64 世界px > 60 ⇒ 拾取圈整个落在身体剪影内・等于「走到身上才吃」 | `var magnet_radius := 60.0` |
| 7 | `scripts/player.gd:1126` | B | 出膛点 +10 / (0,-6)（世界px） | +40 / (0,-24)（×4） | 是 | 新档身体占根空间 y∈[-118,10]・y=-6 已从「胸口」落到「脚踝」 | `var muzzle := global_position + _aim * 10.0 + Vector2(0, -6)` |
| 8 | `scripts/player.gd:1483` | B | 90.0（世界px） | 360.0（×4） | 是 | 指向/瞄准投影距离・与视野同阶（新档可见世界高仅 360） | `var target := global_position + _aim * 90.0` |
| 9 | `scripts/player.gd:1494` | B | 130.0（世界px） | 520.0（×4） | 是 | 同上族 | `target = global_position + (target - global_position).normalized() * 130.0` |
| 10 | `scripts/player.gd:454` | B | 90.0（世界px） | 360.0（×4） | 是 | r106 回放炸点兜底・同族 | `_r106_replay_bomb_target = entry.get("target_snapshot", global_position + _aim * 90.0)` |
| 11 | `scripts/player.gd:1571` | B | 12.0（世界px） | 48.0（×4） | 是 | 近战/挥击命中点前推・新档仍在身体内（半宽 64） | `Game.main.spawn_player_bullet(global_position + vdir * 12.0, vdir,` |
| 12 | `scripts/player.gd:1581` | B | 80.0（世界px） | 320.0（×4） | 是 | 毒云落点・⚠ 80 已超出新档半视野余量 | `cloud.position = Game.main.clamp_to_arena(global_position + _aim * 80.0)` |
| 13 | `scripts/player.gd:2942` | B | 130.0（世界px/s 冲量） | 需手感回归 | 是 | 受击击退・单位是世界px/秒 ⇒ ⛔ 机械 ×4・与弹速同判 | `_knock = (global_position - from_pos).normalized() * 130.0` |
| 14 | `scripts/player.gd:654` | C | 400.0（世界px/s²） | 需手感回归 | 是 | 击退衰减・与 2942 成对・⛔ 只改一端 | `_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)` |
| 15 | `scripts/player.gd:647` | C | ACCEL×60（世界px/s） | 需手感回归 | 是 | 加速度・跨带（ACCEL 本体另列） | `velocity = velocity.move_toward(target_vel + _knock, ACCEL * 60.0 * delta * terrain_accel_mult)` |
| 16 | `scripts/player.gd:1642` | B | 64.0（根空间px） | 待判挂点 | 是 | 护体符环挂在 `_relic_shield_orbit`（Node2D・未缩放）・:1641 的 s.scale=1.1 是贴图级・环半径 64 与新身体半宽 64 恰好重合＝符环贴在轮廓上 | `s.position = Vector2.from_angle(TAU * float(i) / 3.0) * 64.0` |
| 17 | `scripts/game_main.gd:578` | C | 12.0（世界px 振幅） | 8.0（÷ZOOM 变化保屏幅） | 是 | ⚠ 已有前置裁定：`:569-570` 明写「⛔ `12.0` 本批不动（属裁-230 的 128 批）」⇒ 本条归 S47-C 引裁-230 处置・⛔ 我另立口径 | `var s := _trauma * _trauma * 12.0` |
| 18 | `scripts/game_main.gd:579` | C | 同 578 | 同 578 | 是 | 抖屏是 camera.offset（世界px）⇒ 物理振幅＝s×ZOOM×k_phys・ZOOM 3→2 本身就把抖幅砍 1/3 | `camera.offset = Vector2(Game.fx_rng.randf_range(-s, s), Game.fx_rng.randf_range(-s, s))` |
| 19 | `scripts/game_main.gd:5169` | C | 24.0（世界px 边距） | 待判（半宽 64 ⇒ 贴图越界 40px） | 是 | 夹取的是逻辑位置・新档身体半宽 64 > 边距 24 ⇒ 贴图像素会盖到场馆墙外 | `clampf(p.x, 24.0, ARENA_W * TILE - 24.0),` |
| 20 | `scripts/game_main.gd:5426` | C | 704（世界px） | 不变 | 否 | 场馆边界・⛔ 随主角放大・:5427 同（ARENA_H*TILE=448） | `camera.limit_right = ARENA_W * TILE` |
| 21 | `scripts/game_main.gd:213` | C | (352, 224) 世界px | 不变 | 否 | 出场点＝场馆中心・由格数导出・⛔ ×4（TILE 与 ARENA 都不动） | `player.position = Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 22 | `scripts/game_main.gd:5260` | C | +8 / -12（世界px） | 待判 | 是 | 门洞/连通口标记偏移・与 5262 成对・新档门洞 1 格=16px < 视觉宽 128 ⇒ 走廊过窄（SPR47 §四-1 已记） | `[Vector2i(0, 1), Vector2(mid_w * TILE + 8, ARENA_H * TILE - 12)],` |
| 23 | `scripts/merchant.gd`（无该行） | D | 无显式 scale 赋值 ⇒ 1.0 | ③′ 下不改 | 否 | 存在性否定见 CS|NEG-SCALE・merchant 与敌同带（D）・律五下 T_npc＝2/3/4 全整 ✓ | 存在性否定：本刀全件扫 `.scale` 命中 0 |

## 二·五A、场地放大方案（硬阻塞・逐条）

现网 `ARENA_W/H = 44/28` 格 × `TILE 16` ＝ **704×448 世界px**・`camera.limit_*` 同值。
③′ 视野 ＝ 1280/2 × 720/2 ＝ **640×360 世界px** ⇒ 相机可移动量只有 **64×88 世界px**（＝场地的 9.1%／19.6%），**场地实质退化成 1.1 屏**——这才是阻塞点（不是「露出场地外」：limits 把视野钉在 [0,704]×[0,448] 内）。

| 方案 | 格数 | 场地世界px | 视野占场地 | 场地格总量 | 相机可移动 |
|---|---|---|---|---|---|
| 甲 ×4 | 176×112 | 2816×1792 | 22.7% × 20.1% | 19712 格（现网 1232 的 16.0 倍） | 2176×1432 px |
| 乙 ×2 | 88×56 | 1408×896 | 45.5% × 40.2% | 4928 格（现网 1232 的 4.0 倍） | 768×536 px |
| 丙 不动 | 44×28 | 704×448 | 90.9% × 80.4% | 1232 格（现网 1232 的 1.0 倍） | 64×88 px |

| # | 文件:行 | 单位 | 现值 | 甲(×4)／乙(×2) 后 | 需人判 | 说明 | 原行 |
|---|---|---|---|---|---|---|---|
| 1 | `scripts/game_main.gd:59` | 格 | 44 | 176（甲）／88（乙） | 是 | 场地宽格数＝本方案的主杠杆・改它即改所有 `ARENA_W*TILE` 导出量 | `const ARENA_W := 44` |
| 2 | `scripts/game_main.gd:60` | 格 | 28 | 112（甲）／56（乙） | 是 | 同上（高） | `const ARENA_H := 28` |
| 3 | `scripts/game_main.gd:61` | 世界px/格 | 16 | 16 不变 | 否 | ③′ 口径明写 TILE 不动・放大只走 ARENA_* | `const TILE := 16` |
| 4 | `scripts/game_main.gd:5424` | 世界px | 0 | 0 | 否 | 四 limit 与 ARENA_* 联动・见 :5426/27 | `camera.limit_left = 0` |
| 5 | `scripts/game_main.gd:5426` | 世界px | 704 | 2816／1408 | 否 | 由格数导出・⛔ 单独手改（改了会和 ARENA_* 打架） | `camera.limit_right = ARENA_W * TILE` |
| 6 | `scripts/game_main.gd:5169` | 世界px | 24.0 | 待判 | 是 | ⚠ 主角视觉半宽 64 > 边距 24 ⇒ 逻辑位置合法但贴图压墙/出屏 | `clampf(p.x, 24.0, ARENA_W * TILE - 24.0),` |
| 7 | `scripts/slug.gd:292` | 世界px | 16.0 字面＋20.0 | 随 ARENA_W 自动・20.0 待判 | 是 | 场外兜底・⚠ 这里 TILE 是硬编码 16.0（不是常量）・换档后仍自动跟随 ARENA_W | `or global_position.x > Game.main.ARENA_W * 16.0 - 20.0 \` |
| 8 | `scripts/player.gd:630` | 世界px | 16.0 字面 | 随 ARENA_* 自动 | 是 | ⛔ 拿 `TILE` 常量的同款硬编码副本・登记为技术债、⛔ 本批顺手改 | `var lim := Vector2(Game.main.ARENA_W, Game.main.ARENA_H) * 16.0` |
| 9 | `scripts/game_main.gd:5225` | 格 | 22 | 88／44 | 否 | 门洞定位・格数导出（整数除法・甲乙都偶数 ✓） | `var mid_w := ARENA_W / 2` |
| 10 | `scripts/game_main.gd:5394` | 格 | 3..40 | 3..172／3..84 | 是 | 刷新点格数窗・⚠ 格窗不随视野缩放・新场地生成密度需人判 | `var cell := Vector2i(Game.rng.randi_range(3, ARENA_W - 4), Game.rng.randi_range(3, ARENA_H` |
| 11 | `scripts/game_main.gd:5380` | 格 | 6..38 步 7 | 6..170／6..82 | 是 | 掩体/柱间距（步 7 格）・场地放大后柱阵密度需人判 | `for i in range(6, ARENA_W - 6, 7):` |
| 12 | `scripts/game_main.gd:5368` | 格 | 41x27 角 | 173／85 | 否 | 四角取样・格数导出 | `Vector2i(1, 1), Vector2i(ARENA_W - 3, 1),` |
| 13 | `scripts/game_main.gd:6601` | 世界px | 12 / -12 | 待判 | 是 | 出入口标记落点边距（:6601-6605 四条同族）・场地放大后 12px 边距相对变小 | `var pos := Vector2(ARENA_W * TILE * 0.5, 12)` |
| 14 | `scripts/game_main.gd:9932` | 世界px | 24.0（断言里） | 随 ARENA_W・24.0 同 :5169 | 是 | ⚠ 这是**断言/探针**（:9934 打印 `[24, …] 内`）・场地或边距一改就红・归主理人裁口径 | `and last.global_position.x <= ARENA_W * TILE - 24.0 and last.global_position.y <= ARENA_H ` |

### 二·五B、其余含 `ARENA_`/`TILE` 的码行（普查命中行二次筛・逐条）

| # | 文件:行 | 带 | 现值 | 需人判 | 原行 |
|---|---|---|---|---|---|
| 1 | `scripts/game_main.gd:59` | C | 44 | 是 | `const ARENA_W := 44` |
| 2 | `scripts/game_main.gd:60` | C | 28 | 是 | `const ARENA_H := 28` |
| 3 | `scripts/game_main.gd:61` | C | 16 | 是 | `const TILE := 16` |
| 4 | `scripts/game_main.gd:213` | C | 0.5 | 是 | `player.position = Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 5 | `scripts/game_main.gd:4686` | C | 0.5 | 是 | `return Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 6 | `scripts/game_main.gd:4909` | C | 0.36 | 是 | `player.position = clamp_to_arena(_arena_center() - Vector2(arrive_dir) * Vector2(ARENA_W, ARENA_H) * TILE * 0.36)` |
| 7 | `scripts/game_main.gd:5239` | C | 0/1/1/1 | 是 | `if gaps.has(Vector2i(0, 1)) and y == ARENA_H - 1 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 8 | `scripts/game_main.gd:5243` | C | 1/0/1/1 | 是 | `if gaps.has(Vector2i(1, 0)) and x == ARENA_W - 1 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 9 | `scripts/game_main.gd:5259` | C | 0/-1/8/12 | 是 | `[Vector2i(0, -1), Vector2(mid_w * TILE + 8, 12)],` |
| 10 | `scripts/game_main.gd:5260` | C | 0/1/8/12 | 是 | `[Vector2i(0, 1), Vector2(mid_w * TILE + 8, ARENA_H * TILE - 12)],` |
| 11 | `scripts/game_main.gd:5261` | C | -1/0/12/8 | 是 | `[Vector2i(-1, 0), Vector2(12, mid_h * TILE + 8)],` |
| 12 | `scripts/game_main.gd:5262` | C | 1/0/12/8 | 是 | `[Vector2i(1, 0), Vector2(ARENA_W * TILE - 12, mid_h * TILE + 8)],` |
| 13 | `scripts/game_main.gd:5368` | C | 1/1/3/1 | 是 | `Vector2i(1, 1), Vector2i(ARENA_W - 3, 1),` |
| 14 | `scripts/game_main.gd:5369` | C | 1/3/3/3 | 是 | `Vector2i(1, ARENA_H - 3), Vector2i(ARENA_W - 3, ARENA_H - 3),` |
| 15 | `scripts/game_main.gd:5376` | C | 16/16 | 是 | `a.position = Vector2(c * TILE) + Vector2(16, 16)` |
| 16 | `scripts/game_main.gd:5385` | C | 16/16 | 是 | `s.position = Vector2(i * TILE + 16, TILE + 16)` |
| 17 | `scripts/game_main.gd:5394` | C | 3/4/3/4 | 是 | `var cell := Vector2i(Game.rng.randi_range(3, ARENA_W - 4), Game.rng.randi_range(3, ARENA_H - 4))` |
| 18 | `scripts/game_main.gd:5395` | C | 8/8 | 是 | `var pos := Vector2(cell * TILE) + Vector2(8, 8)` |
| 19 | `scripts/game_main.gd:5398` | C | 5/5/8/8 | 是 | `return Vector2(5, 5) * TILE + Vector2(8, 8)` |
| 20 | `scripts/game_main.gd:6601` | C | 0.5/12 | 是 | `var pos := Vector2(ARENA_W * TILE * 0.5, 12)` |
| 21 | `scripts/game_main.gd:6603` | C | 0/1/0.5/12 | 是 | `Vector2i(0, 1): pos = Vector2(ARENA_W * TILE * 0.5, ARENA_H * TILE - 12)` |
| 22 | `scripts/game_main.gd:6604` | C | -1/0/12/0.5 | 是 | `Vector2i(-1, 0): pos = Vector2(12, ARENA_H * TILE * 0.5)` |
| 23 | `scripts/game_main.gd:6605` | C | 1/0/12/0.5 | 是 | `Vector2i(1, 0): pos = Vector2(ARENA_W * TILE - 12, ARENA_H * TILE * 0.5)` |
| 24 | `scripts/player.gd:630` | B | 16.0 | 是 | `var lim := Vector2(Game.main.ARENA_W, Game.main.ARENA_H) * 16.0` |

⇒ 二·五A＋二·五B 合计覆盖 `ARENA_`/`TILE` 码行 **38 条**（口径＝本刀普查命中行・含 A 节锚点重复登记）・纯注释行 ⛔ 计入（本表只收码行）・⛔「若干／多处」


## 三、可操作集（A／B／C／D／杠杆 带 ＋ 定义/几何角色・逐条）

| # | 文件:行 | 带 | 角色 | 语法/命名依据 | 现值 | 需人判 | 原行 |
|---|---|---|---|---|---|---|---|
| 1 | `scripts/ally.gd:7` | U | 定义 | 无几何关键字命中 | 30.0 | 是 | `const LIFE := 30.0` |
| 2 | `scripts/ally.gd:8` | H | 定义 | 名含非像素关键字 DMG | 2.0 | 否 | `const CONTACT_DMG := 2.0` |
| 3 | `scripts/ally.gd:10` | C | 定义 | 名含几何关键字 SPEED | 85.0 | 是 | `var speed := 85.0` |
| 4 | `scripts/ally.gd:12` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _hit_cd := 0.0` |
| 5 | `scripts/ally.gd:13` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _bob := 0.0` |
| 6 | `scripts/ally.gd:23` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 7.0 | 是 | `circle.radius = 7.0` |
| 7 | `scripts/answer_director.gd:7` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 5 | 否 | `const ECHO_BEATS := 5` |
| 8 | `scripts/answer_director.gd:8` | G | 定义 | 名含时间/帧关键字 FRAMES | 12 | 否 | `const ECHO_BEAT_FRAMES := 12` |
| 9 | `scripts/answer_director.gd:9` | G | 定义 | 名含时间/帧关键字 FRAMES | 36 | 否 | `const GATE_FRAMES := 36` |
| 10 | `scripts/answer_director.gd:10` | G | 定义 | 名含时间/帧关键字 FRAMES | 6 | 否 | `const ACTIVE_FRAMES := 6` |
| 11 | `scripts/answer_director.gd:11` | G | 定义 | 名含时间/帧关键字 FRAMES | 18 | 否 | `const PUNISH_FRAMES := 18` |
| 12 | `scripts/answer_director.gd:12` | G | 定义 | 名含时间/帧关键字 FRAMES | 150 | 否 | `const WATCHDOG_FRAMES := 150` |
| 13 | `scripts/answer_director.gd:15` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var page_index := 0` |
| 14 | `scripts/answer_director.gd:16` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 3 | 否 | `var rules := 3` |
| 15 | `scripts/answer_director.gd:17` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var beat := 0` |
| 16 | `scripts/answer_director.gd:18` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var echo_clock := 0` |
| 17 | `scripts/answer_director.gd:19` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var windup := 0` |
| 18 | `scripts/answer_director.gd:20` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var active := 0` |
| 19 | `scripts/answer_director.gd:21` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var recovery := 0` |
| 20 | `scripts/answer_director.gd:25` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 90.0 | 否 | `var gate_range := 90.0` |
| 21 | `scripts/answer_director.gd:26` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 120.0 | 否 | `var gate_arc := 120.0` |
| 22 | `scripts/answer_director.gd:27` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 2.0 | 否 | `var gate_width := 2.0` |
| 23 | `scripts/answer_director.gd:28` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var gate_watchdog_frames := 0` |
| 24 | `scripts/answer_director.gd:34` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var choice := 0` |
| 25 | `scripts/answer_director.gd:43` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/8 | 是 | `page_area.position = Vector2(0, 8)` |
| 26 | `scripts/answer_director.gd:48` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 26.0 | 是 | `circle.radius = 26.0` |
| 27 | `scripts/answer_director.gd:320` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -18/-24/36/48 | 是 | `var rect := Rect2(Vector2(-18, -24), Vector2(36, 48))` |
| 28 | `scripts/answer_director.gd:324` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -10/-14/8/10 | 是 | `draw_line(Vector2(-10, -14 + i * 8), Vector2(10, -14 + i * 8), Color(0.45, 0.36, 0.52), 1.0)` |
| 29 | `scripts/answer_director.gd:325` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/18/3.0/0.55 | 是 | `draw_circle(Vector2(0, 18), 3.0, Color(0.55, 0.32, 0.68))` |
| 30 | `scripts/answer_director.gd:335` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 18.0/10.0 | 否 | `var radius := 18.0 + float(i) * 10.0` |
| 31 | `scripts/answer_director.gd:336` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0.18/0.12 | 否 | `var alpha := 0.18 + float(i) * 0.12` |
| 32 | `scripts/answer_director.gd:345` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 10/0/10/0 | 是 | `draw_line(player_pos - Vector2(10, 0), player_pos + Vector2(10, 0), Color(0.95, 0.86, 0.62, 0.7), 2.0)` |
| 33 | `scripts/answer_director.gd:351` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -72.0/0/72.0 | 否 | `var x := -72.0 if i == 0 else 72.0` |
| 34 | `scripts/answer_director.gd:352` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 30/-34/60/68 | 是 | `var rect := Rect2(Vector2(x - 30, -34), Vector2(60, 68))` |
| 35 | `scripts/answer_director.gd:356` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -2/0/18 | 是 | `_text(Vector2(x, -2), "收下" if i == 0 else "合上", 18, edge)` |
| 36 | `scripts/answer_director.gd:357` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/58/14/0.78 | 是 | `_text(Vector2(0, 58), "← → 选择 · Enter 确认 · Esc 合上", 14, Color(0.78, 0.72, 0.86))` |
| 37 | `scripts/answer_director.gd:362` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -24.0/24.0 | 否 | `var x := -24.0 + float(i) * 24.0` |
| 38 | `scripts/answer_director.gd:364` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 8/-52/8/-52 | 是 | `draw_line(Vector2(x - 8, -52), Vector2(x + 8, -52), color, 3.0)` |
| 39 | `scripts/assets.gd:49` | C | 定义 | 含 TILE/ARENA/GRID/CELL・「格」还是「px」看乘子 | 32 | 是 | `const S_CELL := 32` |
| 40 | `scripts/assets.gd:50` | H | 定义 | 名含非像素关键字 ROW | 0 | 否 | `const S_ROW_RUSHER := 0` |
| 41 | `scripts/assets.gd:51` | H | 定义 | 名含非像素关键字 ROW | 1 | 否 | `const S_ROW_BRUTE := 1` |
| 42 | `scripts/assets.gd:52` | H | 定义 | 名含非像素关键字 ROW | 2 | 否 | `const S_ROW_SPIT := 2` |
| 43 | `scripts/assets.gd:53` | H | 定义 | 名含非像素关键字 ROW | 3 | 否 | `const S_ROW_ELITE := 3` |
| 44 | `scripts/assets.gd:54` | H | 定义 | 名含非像素关键字 ROW | 4 | 否 | `const S_ROW_BOMBER := 4` |
| 45 | `scripts/assets.gd:55` | H | 定义 | 名含非像素关键字 ROW | 5 | 否 | `const S_ROW_GIB := 5` |
| 46 | `scripts/assets.gd:59` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/0/16/16 | 否 | `"clock": Rect2(0, 0, 16, 16),` |
| 47 | `scripts/assets.gd:60` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/16/16/16 | 否 | `"face": Rect2(0, 16, 16, 16),` |
| 48 | `scripts/assets.gd:61` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 16/16/16/16 | 否 | `"dot": Rect2(16, 16, 16, 16),` |
| 49 | `scripts/assets.gd:62` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/32/16/16 | 否 | `"boots": Rect2(0, 32, 16, 16),` |
| 50 | `scripts/assets.gd:63` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 16/32/16/16 | 否 | `"ears": Rect2(16, 32, 16, 16),` |
| 51 | `scripts/assets.gd:64` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 32/32/16/16 | 否 | `"diamond": Rect2(32, 32, 16, 16),` |
| 52 | `scripts/assets.gd:65` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/48/16/16 | 否 | `"bunny": Rect2(0, 48, 16, 16),` |
| 53 | `scripts/assets.gd:66` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 16/48/16/16 | 否 | `"cards": Rect2(16, 48, 16, 16),` |
| 54 | `scripts/assets.gd:67` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 32/48/16/16 | 否 | `"chest": Rect2(32, 48, 16, 16),` |
| 55 | `scripts/assets.gd:68` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/64/16/16 | 否 | `"bomb": Rect2(0, 64, 16, 16),` |
| 56 | `scripts/assets.gd:69` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 16/64/16/16 | 否 | `"book": Rect2(16, 64, 16, 16),` |
| 57 | `scripts/assets.gd:70` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 32/64/16/16 | 否 | `"gold": Rect2(32, 64, 16, 16),` |
| 58 | `scripts/assets.gd:72` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 16/1/48/14 | 否 | `const HP_BAR_RECT := Rect2(16, 1, 48, 14)` |
| 59 | `scripts/assets.gd:75` | U | 定义 | 无几何关键字命中 | 48 | 是 | `const BOOM_FRAME := 48` |
| 60 | `scripts/assets.gd:78` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/80/32/16 | 否 | `const DYN_CRATE := [Rect2(0, 80, 32, 16), Rect2(32, 80, 32, 16)]` |
| 61 | `scripts/assets.gd:79` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/0/32/16 | 否 | `const DYN_ALARM := [Rect2(0, 0, 32, 16), Rect2(32, 0, 32, 16)]` |
| 62 | `scripts/assets.gd:80` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/64/32/16 | 否 | `const DYN_SCREEN := [Rect2(0, 64, 32, 16), Rect2(32, 64, 32, 16)]` |
| 63 | `scripts/assets.gd:83` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0/1/1 | 是 | `const TILE_FLOORS := [Vector2i(0, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(0, 1), Vector2i(0, 2)]` |
| 64 | `scripts/assets.gd:85` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2/1 | 是 | `const TILE_HAZARD := Vector2i(2, 1)` |
| 65 | `scripts/assets.gd:86` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2/2 | 是 | `const TILE_CABLE := Vector2i(2, 2)` |
| 66 | `scripts/assets.gd:87` | G | 构造/调用 | 名含时间/帧关键字 _T | 2/3 | 否 | `const TILE_TRIM := Vector2i(2, 3)` |
| 67 | `scripts/assets.gd:88` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 3/2 | 是 | `const TILE_WALL := Vector2i(3, 2)` |
| 68 | `scripts/assets.gd:89` | H | 构造/调用 | 名含非像素关键字 ID | 3/0 | 否 | `const TILE_VOID := Vector2i(3, 0)` |
| 69 | `scripts/assets.gd:92` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 2/1/12/30 | 否 | `const TURRET_FRAME_A := Rect2(2, 1, 12, 30)` |
| 70 | `scripts/assets.gd:93` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 50/1/12/30 | 否 | `const TURRET_FRAME_A2 := Rect2(50, 1, 12, 30)` |
| 71 | `scripts/assets.gd:94` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 34/2/12/18 | 否 | `const TURRET_SHOT_RECT := Rect2(34, 2, 12, 18)` |
| 72 | `scripts/assets.gd:223` | C | 定义 | 含 TILE/ARENA/GRID/CELL・「格」还是「px」看乘子 | 32 | 是 | `const HERO_CELL := 32` |
| 73 | `scripts/assets.gd:229` | H | 定义 | 名含非像素关键字 COL | 4 | 否 | `const HERO_COLS := 4` |
| 74 | `scripts/assets.gd:230` | H | 定义 | 名含非像素关键字 ROW | 20 | 否 | `const HERO_ROWS := 20` |
| 75 | `scripts/assets.gd:258` | C | 定义 | 含 TILE/ARENA/GRID/CELL・「格」还是「px」看乘子 | 128 | 是 | `const HERO_ATLAS_CELL := 128` |
| 76 | `scripts/assets.gd:309` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/1 | 是 | `"down": return Vector2i(0, 1)` |
| 77 | `scripts/assets.gd:310` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/1 | 是 | `"downright": return Vector2i(1, 1)` |
| 78 | `scripts/assets.gd:311` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/0 | 是 | `"right": return Vector2i(1, 0)` |
| 79 | `scripts/assets.gd:312` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/-1 | 是 | `"upright": return Vector2i(1, -1)` |
| 80 | `scripts/assets.gd:313` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-1 | 是 | `"up": return Vector2i(0, -1)` |
| 81 | `scripts/assets.gd:314` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/1 | 是 | `return Vector2i(0, 1)` |
| 82 | `scripts/assets.gd:321` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `0: return Vector2i(0, col)` |
| 83 | `scripts/assets.gd:322` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/0/-1/0 | 是 | `1: return Vector2i(0, -1 if col == 0 else col - 1)` |
| 84 | `scripts/assets.gd:323` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2/-2/0 | 是 | `2: return Vector2i(-2 + col, 0)` |
| 85 | `scripts/assets.gd:324` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 3/0/1/2 | 是 | `3: return Vector2i(0, 1 + col * 2)` |
| 86 | `scripts/assets.gd:330` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1 | 是 | `img.fill_rect(Rect2i(ox, oy, HERO_CELL, 1), HERO_EDGE)` |
| 87 | `scripts/assets.gd:331` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/1 | 是 | `img.fill_rect(Rect2i(ox, oy + HERO_CELL - 1, HERO_CELL, 1), HERO_EDGE)` |
| 88 | `scripts/assets.gd:332` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1 | 是 | `img.fill_rect(Rect2i(ox, oy, 1, HERO_CELL), HERO_EDGE)` |
| 89 | `scripts/assets.gd:333` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/1 | 是 | `img.fill_rect(Rect2i(ox + HERO_CELL - 1, oy, 1, HERO_CELL), HERO_EDGE)` |
| 90 | `scripts/assets.gd:354` | H | 定义 | 名含非像素关键字 COL | 2 | 否 | `var cols: int = 2 if HERO_FAMS[mi] == "idle" else HERO_COLS` |
| 91 | `scripts/assets.gd:377` | H | 定义 | 名含非像素关键字 COL | 2 | 否 | `var cols: int = 2 if fam == "idle" else HERO_COLS` |
| 92 | `scripts/assets.gd:384` | U | 定义 | 无几何关键字命中 | 3.0 | 是 | `var fps := 3.0` |
| 93 | `scripts/assets.gd:421` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/32/32/32 | 否 | `Rect2(0, row * 32, 32, 32), Rect2(32, row * 32, 32, 32), Rect2(64, row * 32, 32, 32)], 9.0, true)` |
| 94 | `scripts/assets.gd:423` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/5/32/32 | 否 | `Rect2(0, 5 * 32, 32, 32), Rect2(32, 5 * 32, 32, 32), Rect2(64, 5 * 32, 32, 32)], 10.0, false)` |
| 95 | `scripts/assets.gd:445` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 0/0/0/20.0 | 否 | `_add_anim(f, T_BOOM, "spark", [Rect2(0, 0, BOOM_FRAME, BOOM_FRAME), Rect2(BOOM_FRAME, 0, BOOM_FRAME, BOOM_FRAME)], 20.` |
| 96 | `scripts/assets.gd:447` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 2/0 | 否 | `Rect2(BOOM_FRAME * 2, 0, BOOM_FRAME, BOOM_FRAME),` |
| 97 | `scripts/assets.gd:448` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 3/0 | 否 | `Rect2(BOOM_FRAME * 3, 0, BOOM_FRAME, BOOM_FRAME),` |
| 98 | `scripts/assets.gd:449` | F | 构造/调用 | assets.gd 帧区 Rect2＝图集 texel | 4/0 | 否 | `Rect2(BOOM_FRAME * 4, 0, BOOM_FRAME, BOOM_FRAME),` |
| 99 | `scripts/attack_tell.gd:4` | H | 定义 | 名含非像素关键字 ID | 2.0 | 否 | `const LINE_WIDTH := 2.0` |
| 100 | `scripts/attack_tell.gd:5` | H | 定义 | 名含非像素关键字 ALPHA | 0.18 | 否 | `const FILL_ALPHA := 0.18` |
| 101 | `scripts/attack_tell.gd:6` | U | 定义 | 无几何关键字命中 | 35 | 是 | `const DRAW_Z := 35` |
| 102 | `scripts/attack_tell.gd:17` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var windup_frames := 0` |
| 103 | `scripts/attack_tell.gd:18` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var advanced_frames := 0` |
| 104 | `scripts/attack_tell.gd:19` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var active_frames := 0` |
| 105 | `scripts/attack_tell.gd:20` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var recovery_frames := 0` |
| 106 | `scripts/attack_tell.gd:24` | C | 定义 | 名含几何关键字 RANGE | 0.0 | 是 | `var _range := 0.0` |
| 107 | `scripts/attack_tell.gd:25` | H | 定义 | 名含非像素关键字 ID | 2.0 | 否 | `var _width := 2.0` |
| 108 | `scripts/attack_tell.gd:26` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _arc := 0.0` |
| 109 | `scripts/attack_tell.gd:27` | C | 定义 | 名含几何关键字 RADIUS | 0.0 | 是 | `var _radius := 0.0` |
| 110 | `scripts/attack_tell.gd:30` | H | 定义 | 名含非像素关键字 DEG | 90.0 | 否 | `var _gap_deg := 90.0` |
| 111 | `scripts/attack_tell.gd:31` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _rotation_speed_frames := 0` |
| 112 | `scripts/attack_tell.gd:32` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _active_elapsed := 0` |
| 113 | `scripts/attack_tell.gd:221` | C | 定义 | 名含几何关键字 DIST | 0.0 | 是 | `var distance := 0.0` |
| 114 | `scripts/attack_tell.gd:278` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-7/7/0 | 是 | `var diamond := PackedVector2Array([_origin + Vector2(0, -7), _origin + Vector2(7, 0), _origin + Vector2(0, 7), _origin` |
| 115 | `scripts/attack_tell.gd:315` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `draw_line(_origin - Vector2(cross, 0), _origin + Vector2(cross, 0), edge, LINE_WIDTH, false)` |
| 116 | `scripts/attack_tell.gd:316` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `draw_line(_origin - Vector2(0, cross), _origin + Vector2(0, cross), edge, LINE_WIDTH, false)` |
| 117 | `scripts/attack_tell.gd:317` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/12.0 | 是 | `var shadow := _origin + Vector2(0, -_radius - 12.0)` |
| 118 | `scripts/attack_tell.gd:319` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0.32/0/4.0 | 是 | `_dashed_line(shadow + Vector2(0, _radius * 0.32), _origin - Vector2(0, _radius), edge, 4.0, 5.0)` |
| 119 | `scripts/bomb.gd:5` | C | 定义 | 名含几何关键字 RADIUS | 46.0 | 是 | `var radius := 46.0` |
| 120 | `scripts/bomb.gd:6` | H | 定义 | 名含非像素关键字 DMG | 6.0 | 否 | `var dmg := 6.0` |
| 121 | `scripts/bomb.gd:9` | U | 定义 | 无几何关键字命中 | 0.5 | 是 | `var _fuse := 0.5` |
| 122 | `scripts/boss.gd:10` | U | 定义 | 无几何关键字命中 | 3.0 | 是 | `const BOSS_SKILL_INTERVAL := 3.0` |
| 123 | `scripts/boss.gd:11` | U | 定义 | 无几何关键字命中 | 1.6 | 是 | `const INTRO_DUR := 1.6` |
| 124 | `scripts/boss.gd:12` | C | 定义 | 名含几何关键字 RADIUS | 64.0 | 是 | `const SHIELD_RADIUS := 64.0` |
| 125 | `scripts/boss.gd:13` | U | 定义 | 无几何关键字命中 | 1.2 | 是 | `const DYING_DUR := 1.2` |
| 126 | `scripts/boss.gd:14` | G | 定义 | 名含时间/帧关键字 FRAMES | 60 | 否 | `const CORE_EXPOSURE_FRAMES := 60` |
| 127 | `scripts/boss.gd:15` | G | 定义 | 名含时间/帧关键字 _T | 3 | 否 | `const BREAK_THRESHOLD := 3` |
| 128 | `scripts/boss.gd:18` | U | 定义 | 无几何关键字命中 | 3.0 | 是 | `var skill_interval := 3.0` |
| 129 | `scripts/boss.gd:24` | H | 定义 | 名含非像素关键字 HP | 320.0 | 否 | `var max_hp := 320.0` |
| 130 | `scripts/boss.gd:25` | H | 定义 | 名含非像素关键字 HP | 320.0 | 否 | `var hp := 320.0` |
| 131 | `scripts/boss.gd:26` | H | 定义 | 名含非像素关键字 DMG | 2 | 否 | `var dmg := 2` |
| 132 | `scripts/boss.gd:27` | U | 定义 | 无几何关键字命中 | 40 | 是 | `var xp_value := 40` |
| 133 | `scripts/boss.gd:28` | H | 定义 | 名含非像素关键字 SCORE | 2000 | 否 | `var score_value := 2000` |
| 134 | `scripts/boss.gd:34` | C | 定义 | 名含几何关键字 SPEED | 42.0 | 是 | `var speed := 42.0` |
| 135 | `scripts/boss.gd:36` | U | 定义 | 无几何关键字命中 | 1 | 是 | `var _floor_num := 1` |
| 136 | `scripts/boss.gd:42` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var boss_cd_accum := 0.0` |
| 137 | `scripts/boss.gd:43` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var phase_t := 0.0` |
| 138 | `scripts/boss.gd:44` | H | 定义 | 名含非像素关键字 PHASE | 0.0 | 否 | `var phase_dot_accum := 0.0` |
| 139 | `scripts/boss.gd:45` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _strafe_t := 0.0` |
| 140 | `scripts/boss.gd:47` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _dying_t := 0.0` |
| 141 | `scripts/boss.gd:48` | H | 定义 | 名含非像素关键字 ANGLE | 0.0 | 否 | `var _intro_shards_angle := 0.0` |
| 142 | `scripts/boss.gd:49` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _core_exposure_frames_left := 0` |
| 143 | `scripts/boss.gd:50` | H | 定义 | 名含非像素关键字 COUNT | 0 | 否 | `var _effective_break_count := 0` |
| 144 | `scripts/boss.gd:51` | H | 定义 | 名含非像素关键字 PHASE | -1 | 否 | `var pending_phase := -1` |
| 145 | `scripts/boss.gd:53` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var shift_frames_left := 0` |
| 146 | `scripts/boss.gd:57` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sequence_index := 0` |
| 147 | `scripts/boss.gd:59` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var declaration_preview_frames := 0` |
| 148 | `scripts/boss.gd:61` | H | 定义 | 名含非像素关键字 PHASE | 0 | 否 | `var _warden_phase_index := 0` |
| 149 | `scripts/boss.gd:62` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _warden_action_frames_left := 0` |
| 150 | `scripts/boss.gd:63` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _warden_action_total_frames := 0` |
| 151 | `scripts/boss.gd:64` | G | 定义 | 名含时间/帧关键字 COOLDOWN | 0 | 否 | `var _warden_sequence_cooldown := 0` |
| 152 | `scripts/boss.gd:70` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _warden_last_attack_hits := 0` |
| 153 | `scripts/boss.gd:72` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _warden_combo_index := 0` |
| 154 | `scripts/boss.gd:82` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _hit_cd := 0.0` |
| 155 | `scripts/boss.gd:83` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _hit_flash := 0.0` |
| 156 | `scripts/boss.gd:87` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _slow_mult := 1.0` |
| 157 | `scripts/boss.gd:88` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _slow_t := 0.0` |
| 158 | `scripts/boss.gd:121` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 16.0 | 是 | `circle.radius = 16.0` |
| 159 | `scripts/boss.gd:133` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 3.0/34.0 | 是 | `s.position = Vector2.from_angle(TAU * float(k) / 3.0) * 34.0` |
| 160 | `scripts/boss.gd:137` | D | 构造/调用 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 2/2 | 是 | `scale = Vector2(2, 2)` |
| 161 | `scripts/boss.gd:153` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 3.0/34.0 | 是 | `s.position = Vector2.from_angle(_intro_shards_angle + TAU * float(k) / 3.0) * 34.0` |
| 162 | `scripts/boss.gd:568` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var target := -1` |
| 163 | `scripts/boss.gd:647` | H | 定义 | 名含非像素关键字 ID | 0/1/2 | 否 | `var idx := 0 if st == St.ACTIVE else (1 if st == St.PHASE_2 else 2)` |
| 164 | `scripts/boss.gd:721` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 165 | `scripts/boss.gd:739` | G | 定义 | 名含时间/帧关键字 DELAY | 0.0 | 否 | `var delay := 0.0` |
| 166 | `scripts/boss.gd:771` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 8.0/90.0 | 是 | `c.position = clamp_pos(global_position + Vector2.from_angle(TAU * i / 8.0) * 90.0)` |
| 167 | `scripts/boss.gd:791` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -70/0/70/0 | 是 | `for off in [Vector2.ZERO, Vector2(-70, 0), Vector2(70, 0)]:` |
| 168 | `scripts/boss2.gd:7` | G | 定义 | 名含时间/帧关键字 _T | 4 | 否 | `var _theme_offset := 4` |
| 169 | `scripts/boss3.gd:9` | G | 定义 | 名含时间/帧关键字 _T | 2 | 否 | `var _theme_offset := 2` |
| 170 | `scripts/boss3.gd:29` | U | 定义 | 无几何关键字命中 | 4/4/8 | 是 | `var key := 4 + posmod(floor_num - 4 + _theme_offset + k, 8)` |
| 171 | `scripts/bullet.gd:10` | H | 定义 | 名含非像素关键字 DMG | 1.0 | 否 | `var dmg := 1.0` |
| 172 | `scripts/bullet.gd:12` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var pierce := 0` |
| 173 | `scripts/bullet.gd:13` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var explosive := 0.0` |
| 174 | `scripts/bullet.gd:14` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var bounce := 0` |
| 175 | `scripts/bullet.gd:15` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var frost := 0.0` |
| 176 | `scripts/bullet.gd:19` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var arc := 0               # 电弧发射器 mw_arc：命中后连锁跳数` |
| 177 | `scripts/bullet.gd:20` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var cluster := 0           # 集束榴弹 mw_cluster：爆炸时分裂的小弹数` |
| 178 | `scripts/bullet.gd:22` | U | 定义 | 无几何关键字命中 | 1.4 | 是 | `var _life := 1.4` |
| 179 | `scripts/bullet.gd:70` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 3.0 | 是 | `circle.radius = 3.0` |
| 180 | `scripts/bullet.gd:76` | D | 表达式 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 0.9 | 是 | `s.scale = Vector2.ONE * 0.9` |
| 181 | `scripts/bullet.gd:161` | U | 定义 | 无几何关键字命中 | 260.0 | 是 | `var best_d := 260.0` |
| 182 | `scripts/bullet.gd:185` | U | 定义 | 无几何关键字命中 | 130.0 | 是 | `var best_d := 130.0` |
| 183 | `scripts/bullet.gd:210` | U | 定义 | 无几何关键字命中 | 150.0 | 是 | `var best_d := 150.0` |
| 184 | `scripts/crate.gd:5` | H | 定义 | 名含非像素关键字 HP | 3 | 否 | `var hp := 3` |
| 185 | `scripts/crate.gd:18` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 26/12 | 是 | `rect.size = Vector2(26, 12)` |
| 186 | `scripts/data.gd:121` | H | 定义 | 名含非像素关键字 RATIO | 0.78 | 否 | `const RING_INNER_RATIO := 0.78` |
| 187 | `scripts/data.gd:579` | H | 定义 | 名含非像素关键字 RATIO | 1.25 | 否 | `const WEAPON_SURPASS_RATIO := 1.25` |
| 188 | `scripts/data.gd:717` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 189 | `scripts/data.gd:727` | G | 定义 | 名含时间/帧关键字 _T | 10 | 否 | `const ABYSS_MAX_TIER := 10` |
| 190 | `scripts/data.gd:754` | U | 定义 | 无几何关键字命中 | 4/4 | 是 | `var key: int = 4 + ((n - 4) % FLOOR_THEMES.size())` |
| 191 | `scripts/data.gd:791` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 192 | `scripts/data.gd:827` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 193 | `scripts/dev_log.gd:5` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 80 | 否 | `const MAX_ENTRIES := 80` |
| 194 | `scripts/dev_log.gd:8` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var errors := 0` |
| 195 | `scripts/dev_log.gd:9` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var warnings := 0` |
| 196 | `scripts/dev_overlay.gd:9` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0.0 | 否 | `var _acc := 0.0` |
| 197 | `scripts/dev_overlay.gd:17` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 10/118 | 是 | `_panel.position = Vector2(10, 118)` |
| 198 | `scripts/dev_overlay.gd:18` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 430/250 | 是 | `_panel.custom_minimum_size = Vector2(430, 250)` |
| 199 | `scripts/door.gd:20` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 40/34 | 是 | `rect.size = Vector2(40, 34)` |
| 200 | `scripts/door.gd:33` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 44/36 | 是 | `br.size = Vector2(44, 36)` |
| 201 | `scripts/dungeon.gd:5` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-1/0/1 | 是 | `const DIRS := [Vector2i(0, -1), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(1, 0)]  # 上 下 左 右` |
| 202 | `scripts/dungeon.gd:6` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 999/999 | 是 | `const NO_CELL := Vector2i(999, 999)  # 找不到候选格子时的哨兵` |
| 203 | `scripts/dungeon.gd:8` | U | 定义 | 无几何关键字命中 | 1 | 是 | `var floor_num := 1` |
| 204 | `scripts/dungeon.gd:35` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var guard := 0` |
| 205 | `scripts/dungeon.gd:56` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var best := -1` |
| 206 | `scripts/dungeon.gd:73` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var tries := 0` |
| 207 | `scripts/dungeon.gd:203` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var cnt := 0` |
| 208 | `scripts/dungeon.gd:228` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var cnt := 0` |
| 209 | `scripts/dungeon.gd:252` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `if d.has_room(c + Vector2i(dx, 0)) and d.has_room(c + Vector2i(0, dy)) \` |
| 210 | `scripts/faceless.gd:7` | H | 定义 | 名含非像素关键字 HP | 40.0 | 否 | `var hp := 40.0` |
| 211 | `scripts/faceless.gd:8` | H | 定义 | 名含非像素关键字 HP | 40.0 | 否 | `var max_hp := 40.0` |
| 212 | `scripts/faceless.gd:9` | U | 定义 | 无几何关键字命中 | 3 | 是 | `var arms := 3` |
| 213 | `scripts/faceless.gd:11` | G | 定义 | 名含时间/帧关键字 FRAMES | 60 | 否 | `var frames := 60` |
| 214 | `scripts/faceless.gd:12` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var windup := 0` |
| 215 | `scripts/faceless.gd:13` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var active := 0` |
| 216 | `scripts/faceless.gd:14` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var recovery := 0` |
| 217 | `scripts/faceless.gd:29` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 18.0 | 是 | `circle.radius = 18.0` |
| 218 | `scripts/faceless.gd:153` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-12/17.0 | 是 | `draw_circle(Vector2(0, -12), 17.0, shell)` |
| 219 | `scripts/faceless.gd:154` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-15/11.0/0.08 | 是 | `draw_circle(Vector2(0, -15), 11.0, Color(0.08, 0.09, 0.13))` |
| 220 | `scripts/faceless.gd:155` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -5/-20/1/-11 | 是 | `draw_line(Vector2(-5, -20), Vector2(1, -11), Color(0.55, 0.58, 0.7), 1.5)` |
| 221 | `scripts/faceless.gd:156` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/-11/7/-5 | 是 | `draw_line(Vector2(1, -11), Vector2(7, -5), Color(0.55, 0.58, 0.7), 1.5)` |
| 222 | `scripts/faceless.gd:160` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-12/14.0/0 | 是 | `draw_line(Vector2(0, -12) + direction * 14.0, Vector2(0, -12) + direction * 30.0, Color(0.85, 0.82, 0.95), 2.0)` |
| 223 | `scripts/faceless.gd:162` | U | 定义 | 无几何关键字命中 | 1.0/54.0 | 是 | `var progress := 1.0 - float(frames) / 54.0` |
| 224 | `scripts/faceless.gd:163` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-12/24.0/0.5 | 是 | `draw_arc(Vector2(0, -12), 24.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 24, Color(1.0, 0.55, 0.25), 2.0)` |
| 225 | `scripts/game_main.gd:59` | C | 定义 | 含 TILE/ARENA/GRID/CELL・「格」还是「px」看乘子 | 44 | 是 | `const ARENA_W := 44` |
| 226 | `scripts/game_main.gd:60` | C | 定义 | 含 TILE/ARENA/GRID/CELL・「格」还是「px」看乘子 | 28 | 是 | `const ARENA_H := 28` |
| 227 | `scripts/game_main.gd:61` | C | 定义 | 含 TILE/ARENA/GRID/CELL・「格」还是「px」看乘子 | 16 | 是 | `const TILE := 16` |
| 228 | `scripts/game_main.gd:62` | U | 定义 | 无几何关键字命中 | 12 | 是 | `const CAMPAIGN_FLOORS := 12` |
| 229 | `scripts/game_main.gd:63` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 3/2 | 是 | `const WALL_COORD := Vector2i(3, 2)` |
| 230 | `scripts/game_main.gd:64` | H | 构造/调用 | 名含非像素关键字 ID | 3/0 | 否 | `const VOID_COORD := Vector2i(3, 0)` |
| 231 | `scripts/game_main.gd:65` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2/1 | 是 | `const HAZARD_COORD := Vector2i(2, 1)` |
| 232 | `scripts/game_main.gd:66` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2/2 | 是 | `const CABLE_COORD := Vector2i(2, 2)` |
| 233 | `scripts/game_main.gd:67` | U | 定义 | 无几何关键字命中 | 3.0 | 是 | `const ZOOM := 3.0` |
| 234 | `scripts/game_main.gd:81` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _r106_tell_checked := 0` |
| 235 | `scripts/game_main.gd:82` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _r106_tell_failed := 0` |
| 236 | `scripts/game_main.gd:83` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_guard_checked := 0` |
| 237 | `scripts/game_main.gd:84` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_guard_failed := 0` |
| 238 | `scripts/game_main.gd:85` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_boss_checked := 0` |
| 239 | `scripts/game_main.gd:86` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_boss_failed := 0` |
| 240 | `scripts/game_main.gd:88` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _tr_checked := 0` |
| 241 | `scripts/game_main.gd:89` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _tr_failed := 0` |
| 242 | `scripts/game_main.gd:90` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _tb_checked := 0` |
| 243 | `scripts/game_main.gd:91` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _tb_failed := 0` |
| 244 | `scripts/game_main.gd:92` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ic_checked := 0` |
| 245 | `scripts/game_main.gd:93` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ic_failed := 0` |
| 246 | `scripts/game_main.gd:107` | G | 定义 | 名含时间/帧关键字 _T | -1 | 否 | `var _bgm_track := -1` |
| 247 | `scripts/game_main.gd:108` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _bgm_cur := 0` |
| 248 | `scripts/game_main.gd:110` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _trauma := 0.0` |
| 249 | `scripts/game_main.gd:114` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _telegraphs := 0` |
| 250 | `scripts/game_main.gd:116` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _smoke_frame := 0` |
| 251 | `scripts/game_main.gd:120` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _smoke_stall_t: float = 0.0` |
| 252 | `scripts/game_main.gd:129` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _room_budget := 0` |
| 253 | `scripts/game_main.gd:132` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var enemy_hp_mult := 1.0` |
| 254 | `scripts/game_main.gd:133` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var enemy_speed_mult := 1.0` |
| 255 | `scripts/game_main.gd:134` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var abyss_hp_mult := 1.0` |
| 256 | `scripts/game_main.gd:135` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var abyss_speed_mult := 1.0` |
| 257 | `scripts/game_main.gd:136` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var abyss_dmg_mult := 1.0` |
| 258 | `scripts/game_main.gd:137` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var abyss_tier := 0` |
| 259 | `scripts/game_main.gd:141` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _smoke_controller_floor := 0` |
| 260 | `scripts/game_main.gd:142` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _smoke_controller_frames := 0` |
| 261 | `scripts/game_main.gd:143` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _smoke_controller_gates := 0` |
| 262 | `scripts/game_main.gd:144` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _smoke_controller_parries := 0` |
| 263 | `scripts/game_main.gd:145` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var _smoke_controller_wait := 0` |
| 264 | `scripts/game_main.gd:146` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _smoke_controller_last_floor := -1` |
| 265 | `scripts/game_main.gd:147` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 999/999 | 是 | `var _smoke_controller_last_room := Vector2i(999, 999)` |
| 266 | `scripts/game_main.gd:150` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var diamond_mult := 1.0` |
| 267 | `scripts/game_main.gd:151` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var resonance := 0` |
| 268 | `scripts/game_main.gd:152` | U | 定义 | 无几何关键字命中 | 5 | 是 | `var _resonance_step := 5` |
| 269 | `scripts/game_main.gd:155` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _theme_t := 0.0` |
| 270 | `scripts/game_main.gd:162` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _room_spawned := 0` |
| 271 | `scripts/game_main.gd:163` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _spawn_cd := 0.0` |
| 272 | `scripts/game_main.gd:170` | H | 定义 | 名含非像素关键字 ID | 0 | 否 | `var _shot_idx := 0` |
| 273 | `scripts/game_main.gd:171` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _stall_last_kills := 0` |
| 274 | `scripts/game_main.gd:172` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _stall_t := 0.0` |
| 275 | `scripts/game_main.gd:173` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _scholar_floor_done := -1  # 博学印记：本层已发过首次清场奖励` |
| 276 | `scripts/game_main.gd:176` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _calamity_floor := -1` |
| 277 | `scripts/game_main.gd:177` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _calamity_frail_cut := 0` |
| 278 | `scripts/game_main.gd:178` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _calamity_saved_diamond_mult := 1.0` |
| 279 | `scripts/game_main.gd:180` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _calamity_saved_ling_mult := 1.0` |
| 280 | `scripts/game_main.gd:183` | H | 定义 | 名含非像素关键字 RATIO | 0.2 | 否 | `var _calamity_frail_ratio := 0.2   # S27：本层实际虚弱比例（文案按实值显示，见 _calamity_name / _frail_ratio）` |
| 281 | `scripts/game_main.gd:184` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _calamity_speed_mult_applied := 1.0   # S31：frenzy 施加时实际倍率（文案只读快照，不读 live）` |
| 282 | `scripts/game_main.gd:187` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _calamity_ling_mult_applied := 1.0` |
| 283 | `scripts/game_main.gd:191` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var ling_mult := 1.0` |
| 284 | `scripts/game_main.gd:193` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _mod_enemy_speed_mult := 1.0   # S27 批三：modifier 贡献的敌速倍率（与主题贡献分离）` |
| 285 | `scripts/game_main.gd:194` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _mod_diamond_mult := 1.0       # S27 批三：modifier 贡献的残响倍率（同上——live 值 = _mod_* + 主题 maxf）` |
| 286 | `scripts/game_main.gd:213` | C | 几何赋值 | 连带冲击面锚点（盘上断言过） | 0.5 | 是 | `player.position = Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 287 | `scripts/game_main.gd:260` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var bl_checked := 0` |
| 288 | `scripts/game_main.gd:261` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var bl_failed := 0` |
| 289 | `scripts/game_main.gd:262` | U | 定义 | 无几何关键字命中 | 7 | 是 | `var bl_declared := 7` |
| 290 | `scripts/game_main.gd:271` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var bl_old_hits := 0` |
| 291 | `scripts/game_main.gd:502` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var ad_checked := 0` |
| 292 | `scripts/game_main.gd:503` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var ad_failed := 0` |
| 293 | `scripts/game_main.gd:504` | U | 定义 | 无几何关键字命中 | 8 | 是 | `var ad_declared := 8` |
| 294 | `scripts/game_main.gd:518` | U | 定义 | 无几何关键字命中 | 1.0/0.0/0.0 | 是 | `var ad_hz_ceiling := 1.0 / ad_cycle if ad_cycle > 0.0 else 0.0` |
| 295 | `scripts/game_main.gd:829` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 999/999 | 是 | `if coord == Vector2i(999, 999):` |
| 296 | `scripts/game_main.gd:841` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 999/999 | 是 | `return Vector2i(999, 999)` |
| 297 | `scripts/game_main.gd:1048` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -80/20 | 是 | `path = PackedVector2Array([fake_attacker.global_position + Vector2(-80, 20), \` |
| 298 | `scripts/game_main.gd:1049` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-20/90/10 | 是 | `fake_attacker.global_position + Vector2(0, -20), fake_attacker.global_position + Vector2(90, 10)])` |
| 299 | `scripts/game_main.gd:1090` | U | 定义 | 无几何关键字命中 | 42 | 是 | `var declared := 42` |
| 300 | `scripts/game_main.gd:1145` | U | 定义 | 无几何关键字命中 | 16 | 是 | `var declared := 16` |
| 301 | `scripts/game_main.gd:1171` | U | 定义 | 无几何关键字命中 | 5 | 是 | `var declared := 5` |
| 302 | `scripts/game_main.gd:1224` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 303 | `scripts/game_main.gd:1248` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1/0/0 | 是 | `return Rect2(-1, -1, 0, 0)` |
| 304 | `scripts/game_main.gd:1251` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1/0/0 | 是 | `return Rect2(-1, -1, 0, 0)` |
| 305 | `scripts/game_main.gd:1254` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1/0/0 | 是 | `return Rect2(-1, -1, 0, 0)` |
| 306 | `scripts/game_main.gd:1299` | H | 定义 | 名含非像素关键字 ID | 0 | 否 | `var voids := 0` |
| 307 | `scripts/game_main.gd:1304` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var armed := 0` |
| 308 | `scripts/game_main.gd:1322` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var boss_ai := 0` |
| 309 | `scripts/game_main.gd:1341` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var scanned := 0` |
| 310 | `scripts/game_main.gd:1467` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var v12_extra := 0` |
| 311 | `scripts/game_main.gd:1501` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 6/6 | 是 | `var v12_pad := Vector2(6, 6)` |
| 312 | `scripts/game_main.gd:1502` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2.0 | 是 | `var v12_crop := Rect2(v12_rect_a.position - v12_pad, v12_rect_a.size + v12_pad * 2.0)` |
| 313 | `scripts/game_main.gd:1504` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1/0/0 | 是 | `var v12_lab_rect := Rect2(-1, -1, 0, 0)` |
| 314 | `scripts/game_main.gd:1564` | U | 定义 | 无几何关键字命中 | 1.0 | 是 | `var v12_lmod := 1.0 if v12_lab == null else float(v12_lab.modulate.a)` |
| 315 | `scripts/game_main.gd:1565` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1/0/0 | 是 | `var v12_lrect := Rect2(-1, -1, 0, 0) if v12_lab == null else v12_lab.get_global_rect()` |
| 316 | `scripts/game_main.gd:1624` | U | 定义 | 无几何关键字命中 | 64 | 是 | `var declared := 64 + v12_extra` |
| 317 | `scripts/game_main.gd:1709` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var stray := 0` |
| 318 | `scripts/game_main.gd:1728` | U | 定义 | 无几何关键字命中 | 23 | 是 | `var declared := 23` |
| 319 | `scripts/game_main.gd:1775` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 70.0/0.0 | 是 | `f.global_position = pl.global_position + Vector2(70.0, 0.0)` |
| 320 | `scripts/game_main.gd:1806` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 20.0/0.0 | 是 | `f2.global_position = pl.global_position + Vector2(20.0, 0.0)` |
| 321 | `scripts/game_main.gd:1824` | U | 定义 | 无几何关键字命中 | 26 | 是 | `var declared := 26` |
| 322 | `scripts/game_main.gd:1901` | H | 定义 | 名含非像素关键字 COUNT | 7/0/2 | 否 | `var room_count := 7 + frng.randi_range(0, 2)` |
| 323 | `scripts/game_main.gd:2029` | H | 定义 | 名含非像素关键字 PROB | 100000 | 否 | `var hp_probe := 100000` |
| 324 | `scripts/game_main.gd:2030` | H | 定义 | 名含非像素关键字 DMG | 10 | 否 | `var test_dmg := 10` |
| 325 | `scripts/game_main.gd:2117` | U | 定义 | 无几何关键字命中 | 1.0/0.7 | 是 | `var ore_cut := 1.0 - 0.7 / base` |
| 326 | `scripts/game_main.gd:2210` | U | 定义 | 无几何关键字命中 | 105 | 是 | `const _CT_DECLARED := 105` |
| 327 | `scripts/game_main.gd:2238` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ct_checked := 0` |
| 328 | `scripts/game_main.gd:2243` | U | 定义 | 无几何关键字命中 | 11 | 是 | `const _S31_DECLARED := 11   # 🔴 SPR44 裁-186 删 A2t（12 → 11，删除理由见 `grep -n "裁-186 删除 A2t"`）：它测的 toxic tick 递减分支已随 裁-176 ` |
| 329 | `scripts/game_main.gd:2244` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _s31_checked := 0` |
| 330 | `scripts/game_main.gd:2528` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var scan_i := 0` |
| 331 | `scripts/game_main.gd:2809` | U | 定义 | 无几何关键字命中 | 1.3/6/1.0 | 是 | `var we8: float = 1.3 if int(f) == 6 else 1.0` |
| 332 | `scripts/game_main.gd:2810` | U | 定义 | 无几何关键字命中 | 1.5/6/1.0 | 是 | `var wd8: float = 1.5 if int(f) == 6 else 1.0` |
| 333 | `scripts/game_main.gd:2816` | G | 构造/调用 | 名含时间/帧关键字 _T | 1.25/1.0/1.0/0.7 | 否 | `var og_table := {"rage": Vector2(1.25, 1.0), "barren": Vector2(1.0, 0.7),` |
| 334 | `scripts/game_main.gd:2817` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.0/1.5/1.0/1.0 | 是 | `"swarm": Vector2(1.0, 1.5), "none": Vector2(1.0, 1.0),` |
| 335 | `scripts/game_main.gd:2818` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.0/1.0/1.0/1.0 | 是 | `"overload": Vector2(1.0, 1.0), "glass": Vector2(1.0, 1.0)}` |
| 336 | `scripts/game_main.gd:2819` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.0/1.0 | 是 | `var want_pair: Vector2 = og_table.get(modifier, Vector2(1.0, 1.0))` |
| 337 | `scripts/game_main.gd:2870` | C | 构造/调用 | 名含几何关键字 POS | 220/0 | 是 | `var pos13: Vector2 = Game.main.clamp_to_arena(player.global_position + Vector2(220, 0))` |
| 338 | `scripts/game_main.gd:2875` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 100/0 | 是 | `bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))` |
| 339 | `scripts/game_main.gd:2883` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 5000/0 | 是 | `player.trail.append(player.global_position + Vector2(5000, 0))` |
| 340 | `scripts/game_main.gd:2912` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 100/0 | 是 | `bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))` |
| 341 | `scripts/game_main.gd:2918` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 5000/0 | 是 | `player.trail.append(player.global_position + Vector2(5000, 0))` |
| 342 | `scripts/game_main.gd:3205` | U | 定义 | 无几何关键字命中 | 19 | 是 | `const _S32_DECLARED := 19` |
| 343 | `scripts/game_main.gd:3206` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _s32_checked := 0` |
| 344 | `scripts/game_main.gd:3207` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 3/4/3/5 | 是 | `const _S32_EIGHT := [Vector2i(3, 4), Vector2i(3, 5), Vector2i(4, 4), Vector2i(0, 1),` |
| 345 | `scripts/game_main.gd:3208` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -2/7/7/-3 | 是 | `Vector2i(-2, 7), Vector2i(7, -3), Vector2i(1, 1), Vector2i(20, 20)]` |
| 346 | `scripts/game_main.gd:3210` | H | 定义 | 名含非像素关键字 SEED | 12345 | 否 | `const _S32_FROZEN_SEED := 12345` |
| 347 | `scripts/game_main.gd:3235` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 348 | `scripts/game_main.gd:3240` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var dup := 0` |
| 349 | `scripts/game_main.gd:3394` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var m4_nonpref := 0` |
| 350 | `scripts/game_main.gd:3425` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var m8_bad := 0` |
| 351 | `scripts/game_main.gd:3426` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var m8_purify := 0` |
| 352 | `scripts/game_main.gd:3447` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var d1_bad := 0` |
| 353 | `scripts/game_main.gd:3496` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `var d3_f1 := _shrine_offers_for(Vector2i(0, 0)).size()` |
| 354 | `scripts/game_main.gd:3498` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `var d3_f2 := _shrine_offers_for(Vector2i(0, 0)).size()` |
| 355 | `scripts/game_main.gd:3511` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var d4_ok := 0` |
| 356 | `scripts/game_main.gd:3524` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var p1_bad := 0` |
| 357 | `scripts/game_main.gd:3525` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var p1_n := 0` |
| 358 | `scripts/game_main.gd:3558` | U | 定义 | 无几何关键字命中 | 9 | 是 | `const _SCL_DECLARED := 9` |
| 359 | `scripts/game_main.gd:3559` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _scl_checked := 0` |
| 360 | `scripts/game_main.gd:3660` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var d2x := 0` |
| 361 | `scripts/game_main.gd:3693` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc4_diff := 0` |
| 362 | `scripts/game_main.gd:3695` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc4_mix := 0   # 诊断用：旧判据（对空灾祸比）的差异数，含门禁混淆，不参与判绿` |
| 363 | `scripts/game_main.gd:3698` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var d4x := 0` |
| 364 | `scripts/game_main.gd:3717` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc5_case := 0` |
| 365 | `scripts/game_main.gd:3718` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc5_viol := 0` |
| 366 | `scripts/game_main.gd:3735` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc6_hits := 0` |
| 367 | `scripts/game_main.gd:3741` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc6_cf_dup := 0` |
| 368 | `scripts/game_main.gd:3755` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc6_rd_dup := 0` |
| 369 | `scripts/game_main.gd:3759` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc6_inter := 0` |
| 370 | `scripts/game_main.gd:3806` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc9_p9 := 0` |
| 371 | `scripts/game_main.gd:3813` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc9_p7 := 0` |
| 372 | `scripts/game_main.gd:3819` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc9_n := 0` |
| 373 | `scripts/game_main.gd:3820` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sc9_p0 := 0` |
| 374 | `scripts/game_main.gd:3862` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.25/1.0 | 是 | `return Vector2(1.25, 1.0)` |
| 375 | `scripts/game_main.gd:3864` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.0/0.7 | 是 | `return Vector2(1.0, 0.7)` |
| 376 | `scripts/game_main.gd:3866` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.0/1.5 | 是 | `return Vector2(1.0, 1.5)` |
| 377 | `scripts/game_main.gd:3868` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1.0/1.0 | 是 | `return Vector2(1.0, 1.0)` |
| 378 | `scripts/game_main.gd:4008` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 379 | `scripts/game_main.gd:4103` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_a := 0` |
| 380 | `scripts/game_main.gd:4104` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_a_bits := 0` |
| 381 | `scripts/game_main.gd:4105` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_b := 0` |
| 382 | `scripts/game_main.gd:4106` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_none := 0` |
| 383 | `scripts/game_main.gd:4287` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | -40/-30 | 是 | `_ally.position = clamp_to_arena(player.global_position + Vector2(-40, -30))` |
| 384 | `scripts/game_main.gd:4349` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/0/-70 | 是 | `player.take_damage(1, player.global_position + Vector2(0, -70))` |
| 385 | `scripts/game_main.gd:4368` | H | 定义 | 名含非像素关键字 DMG | 9.0/6.0 | 否 | `var burst_dmg := 9.0 if player.has_resocore else 6.0` |
| 386 | `scripts/game_main.gd:4408` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-72/0.9 | 是 | `_telegraph_slug(signature_id, _arena_center() + Vector2(0, -72), 0.9)` |
| 387 | `scripts/game_main.gd:4410` | U | 定义 | 无几何关键字命中 | 1/1/2/0 | 是 | `var batch := 1 + (1 if Game.floor_num >= 2 else 0)` |
| 388 | `scripts/game_main.gd:4417` | C | 定义 | 名含几何关键字 RADIUS | 210.0/300.0 | 是 | `var radius := 210.0 if bool(m.get("front", true)) else 300.0` |
| 389 | `scripts/game_main.gd:4431` | C | 构造/调用 | 名含几何关键字 POS | 70/0 | 是 | `var bpos := clamp_to_arena(pos + Vector2(70, 0))` |
| 390 | `scripts/game_main.gd:4452` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 391 | `scripts/game_main.gd:4498` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 392 | `scripts/game_main.gd:4536` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var ne := 0` |
| 393 | `scripts/game_main.gd:4580` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 24/24 | 是 | `return Vector2(24, 24)` |
| 394 | `scripts/game_main.gd:4602` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -40/40/-40/40 | 是 | `drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40)), "diamond",` |
| 395 | `scripts/game_main.gd:4618` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/30 | 是 | `drop_pickup(_arena_center() + Vector2(0, 30), "stairs")` |
| 396 | `scripts/game_main.gd:4619` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -34/-10/1 | 是 | `drop_pickup(_arena_center() + Vector2(-34, -10), "weapon", 1, _boss_weapon_drop())` |
| 397 | `scripts/game_main.gd:4620` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 34/-10/1/1 | 是 | `drop_pickup(_arena_center() + Vector2(34, -10), "relic", 1, Relics.roll(1)[0]["id"])` |
| 398 | `scripts/game_main.gd:4629` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -40/40/-40/40 | 是 | `drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40)), "diamond",` |
| 399 | `scripts/game_main.gd:4638` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/26 | 是 | `drop_pickup(_arena_center() + Vector2(0, 26), "chest_big")` |
| 400 | `scripts/game_main.gd:4686` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0.5 | 是 | `return Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 401 | `scripts/game_main.gd:4741` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/-24 | 是 | `answer.position = _arena_center() + Vector2(0, -24)` |
| 402 | `scripts/game_main.gd:4779` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/120 | 是 | `boss3.position = _arena_center() - Vector2(0, 120)` |
| 403 | `scripts/game_main.gd:4788` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/120 | 是 | `boss2.position = _arena_center() - Vector2(0, 120)` |
| 404 | `scripts/game_main.gd:4797` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/120 | 是 | `faceless.position = _arena_center() - Vector2(0, 120)` |
| 405 | `scripts/game_main.gd:4807` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/120 | 是 | `warden.position = _arena_center() - Vector2(0, 120)` |
| 406 | `scripts/game_main.gd:4814` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/120/1.2 | 是 | `_telegraph_slug(Data.boss_for_floor(Game.floor_num), _arena_center() - Vector2(0, 120), 1.2)` |
| 407 | `scripts/game_main.gd:4843` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/-58 | 是 | `m.position = _arena_center() + Vector2(0, -58)` |
| 408 | `scripts/game_main.gd:4855` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -26/6/1/1 | 是 | `drop_pickup(_arena_center() + Vector2(-26, 6), "relic", 1, Relics.roll(1)[0]["id"])` |
| 409 | `scripts/game_main.gd:4856` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 26/6/8 | 是 | `drop_pickup(_arena_center() + Vector2(26, 6), "diamond", 8)` |
| 410 | `scripts/game_main.gd:4867` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -34/-12/1 | 是 | `drop_pickup(_arena_center() + Vector2(-34, -12), "relic", 1, rid0)` |
| 411 | `scripts/game_main.gd:4868` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 34/-12/1 | 是 | `drop_pickup(_arena_center() + Vector2(34, -12), "relic", 1, rid1)` |
| 412 | `scripts/game_main.gd:4869` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/30/12 | 是 | `drop_pickup(_arena_center() + Vector2(0, 30), "diamond", 12)` |
| 413 | `scripts/game_main.gd:4888` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -30/0/1/1 | 是 | `drop_pickup(_arena_center() + Vector2(-30, 0), "relic", 1, Relics.roll(1)[0]["id"])` |
| 414 | `scripts/game_main.gd:4889` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 30/0/8 | 是 | `drop_pickup(_arena_center() + Vector2(30, 0), "diamond", 8)` |
| 415 | `scripts/game_main.gd:4897` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/30 | 是 | `drop_pickup(_arena_center() + Vector2(0, 30), "stairs")` |
| 416 | `scripts/game_main.gd:4909` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0.36 | 是 | `player.position = clamp_to_arena(_arena_center() - Vector2(arrive_dir) * Vector2(ARENA_W, ARENA_H) * TILE * 0.36)` |
| 417 | `scripts/game_main.gd:4933` | H | 定义 | 名含非像素关键字 PRICE | 15/5 | 否 | `var price_base := 15 + Game.floor_num * 5` |
| 418 | `scripts/game_main.gd:4943` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 10 | 是 | `s.position = _arena_center() + Vector2(xs[i], 10)` |
| 419 | `scripts/game_main.gd:5017` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/40 | 是 | `drop_pickup(_arena_center() + Vector2(0, 40), "heal")` |
| 420 | `scripts/game_main.gd:5039` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/30 | 是 | `stairs.position = _arena_center() + Vector2(0, 30)` |
| 421 | `scripts/game_main.gd:5113` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/99/99 | 是 | `if found[0] == Vector2i(99, 99):` |
| 422 | `scripts/game_main.gd:5118` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 99/99 | 是 | `if goal != Vector2i(99, 99):` |
| 423 | `scripts/game_main.gd:5152` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 99/99 | 是 | `var prev := {dungeon.current: Vector2i(99, 99)}` |
| 424 | `scripts/game_main.gd:5163` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 99/99 | 是 | `return [Vector2i(99, 99), prev]` |
| 425 | `scripts/game_main.gd:5209` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -8/-8/8/-8 | 是 | `Vector2(-8, -8), Vector2(8, -8), Vector2(8, 8), Vector2(-8, 8)]))` |
| 426 | `scripts/game_main.gd:5237` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-1/0/1 | 是 | `if gaps.has(Vector2i(0, -1)) and y == 0 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 427 | `scripts/game_main.gd:5239` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/1/1/1 | 是 | `if gaps.has(Vector2i(0, 1)) and y == ARENA_H - 1 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 428 | `scripts/game_main.gd:5241` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/0/0/1 | 是 | `if gaps.has(Vector2i(-1, 0)) and x == 0 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 429 | `scripts/game_main.gd:5243` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/0/1/1 | 是 | `if gaps.has(Vector2i(1, 0)) and x == ARENA_W - 1 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 430 | `scripts/game_main.gd:5259` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-1/8/12 | 是 | `[Vector2i(0, -1), Vector2(mid_w * TILE + 8, 12)],` |
| 431 | `scripts/game_main.gd:5260` | C | 构造/调用 | 连带冲击面锚点（盘上断言过） | 0/1/8/12 | 是 | `[Vector2i(0, 1), Vector2(mid_w * TILE + 8, ARENA_H * TILE - 12)],` |
| 432 | `scripts/game_main.gd:5261` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/0/12/8 | 是 | `[Vector2i(-1, 0), Vector2(12, mid_h * TILE + 8)],` |
| 433 | `scripts/game_main.gd:5262` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/0/12/8 | 是 | `[Vector2i(1, 0), Vector2(ARENA_W * TILE - 12, mid_h * TILE + 8)],` |
| 434 | `scripts/game_main.gd:5278` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 1 | 是 | `wall.position = dd[1]` |
| 435 | `scripts/game_main.gd:5285` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 1 | 是 | `door.position = dd[1]` |
| 436 | `scripts/game_main.gd:5315` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -170/-80/170/80 | 是 | `Vector2(-170, -80), Vector2(170, 80), Vector2(-120, 96), Vector2(120, -96),` |
| 437 | `scripts/game_main.gd:5316` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -150/-120/150/120 | 是 | `Vector2(-150, -120), Vector2(150, 120), Vector2(-210, 0), Vector2(210, 0),` |
| 438 | `scripts/game_main.gd:5317` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -80/-176/80/176 | 是 | `Vector2(-80, -176), Vector2(80, 176), Vector2(-240, -80), Vector2(240, -80),` |
| 439 | `scripts/game_main.gd:5320` | H | 定义 | 名含非像素关键字 ID | 0 | 否 | `var idx := 0` |
| 440 | `scripts/game_main.gd:5336` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/100 | 是 | `_spawn_prop("spike", center + (spots[idx] as Vector2) + Vector2(0, i * 100))` |
| 441 | `scripts/game_main.gd:5355` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 442 | `scripts/game_main.gd:5368` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/1/3/1 | 是 | `Vector2i(1, 1), Vector2i(ARENA_W - 3, 1),` |
| 443 | `scripts/game_main.gd:5369` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/3/3/3 | 是 | `Vector2i(1, ARENA_H - 3), Vector2i(ARENA_W - 3, ARENA_H - 3),` |
| 444 | `scripts/game_main.gd:5376` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 16/16 | 是 | `a.position = Vector2(c * TILE) + Vector2(16, 16)` |
| 445 | `scripts/game_main.gd:5385` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 16/16 | 是 | `s.position = Vector2(i * TILE + 16, TILE + 16)` |
| 446 | `scripts/game_main.gd:5394` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 3/4/3/4 | 是 | `var cell := Vector2i(Game.rng.randi_range(3, ARENA_W - 4), Game.rng.randi_range(3, ARENA_H - 4))` |
| 447 | `scripts/game_main.gd:5395` | C | 构造/调用 | 名含几何关键字 POS | 8/8 | 是 | `var pos := Vector2(cell * TILE) + Vector2(8, 8)` |
| 448 | `scripts/game_main.gd:5398` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 5/5/8/8 | 是 | `return Vector2(5, 5) * TILE + Vector2(8, 8)` |
| 449 | `scripts/game_main.gd:5447` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/0 | 是 | `mark.texture = Assets.at(Assets.T_BOOM, Rect2(0, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 450 | `scripts/game_main.gd:5448` | D | 构造/调用 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 0.35/0.35 | 是 | `mark.scale = Vector2(0.35, 0.35)` |
| 451 | `scripts/game_main.gd:5455` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0.5/0.5/0.09 | 是 | `tw.tween_property(mark, "scale", Vector2(0.5, 0.5), 0.09)` |
| 452 | `scripts/game_main.gd:5456` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0.35/0.35/0.09 | 是 | `tw.tween_property(mark, "scale", Vector2(0.35, 0.35), 0.09)` |
| 453 | `scripts/game_main.gd:5472` | D | 表达式 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 1.4 | 是 | `if _smoke and (String(Data.enemy(variant).get("ai", "")) == "boss" or affix != "" or slug.scale.x > 1.4):` |
| 454 | `scripts/game_main.gd:5485` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | -8/8/-8/8 | 是 | `pk.position = clamp_to_arena(pos + Vector2(Game.rng.randf_range(-8, 8), Game.rng.randf_range(-8, 8)))` |
| 455 | `scripts/game_main.gd:5492` | U | 定义 | 无几何关键字命中 | 12 | 是 | `const LING_FIELD_CAP := 12` |
| 456 | `scripts/game_main.gd:5507` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | -8/8/-8/8 | 是 | `pk.position = clamp_to_arena(pos + Vector2(Game.fx_rng.randf_range(-8, 8), Game.fx_rng.randf_range(-8, 8)))` |
| 457 | `scripts/game_main.gd:5526` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 458 | `scripts/game_main.gd:5563` | H | 定义 | 名含非像素关键字 CHANCE | 0.06 | 否 | `var suffix_chance := 0.06` |
| 459 | `scripts/game_main.gd:5568` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/14/1 | 是 | `drop_pickup(slug.global_position + Vector2(0, 14), "suffix", 1,` |
| 460 | `scripts/game_main.gd:5601` | C | 定义 | 名含几何关键字 RADIUS | 240.0 | 是 | `const INCENSE_SIGHT_RADIUS := 240.0` |
| 461 | `scripts/game_main.gd:5602` | C | 定义 | 名含几何关键字 RADIUS | 56.0 | 是 | `const INCENSE_SCATTER_RADIUS := 56.0` |
| 462 | `scripts/game_main.gd:5603` | U | 定义 | 无几何关键字命中 | 0.7 | 是 | `const INCENSE_SCATTER_SLOW := 0.7` |
| 463 | `scripts/game_main.gd:5604` | U | 定义 | 无几何关键字命中 | 60 | 是 | `const INCENSE_SCATTER_BEATS := 60` |
| 464 | `scripts/game_main.gd:5605` | U | 定义 | 无几何关键字命中 | 24 | 是 | `const TABOO_STUN_BEATS := 24` |
| 465 | `scripts/game_main.gd:5608` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var trace_events := 0` |
| 466 | `scripts/game_main.gd:5611` | G | 定义 | 名含时间/帧关键字 _T | -1 | 否 | `var _taboo_memory_floor := -1` |
| 467 | `scripts/game_main.gd:5723` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var slowed := 0` |
| 468 | `scripts/game_main.gd:5766` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var ended := 0` |
| 469 | `scripts/game_main.gd:5803` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var stunned := 0` |
| 470 | `scripts/game_main.gd:5818` | D | 表达式 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 20.0 | 是 | `ex.scale = Vector2.ONE * (radius / 20.0)` |
| 471 | `scripts/game_main.gd:5938` | U | 定义 | 无几何关键字命中 | 12.0/4.0 | 是 | `var length := 12.0 + float(i) * 4.0` |
| 472 | `scripts/game_main.gd:5982` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | -96/36 | 是 | `cloud.position = _arena_center() + Vector2(-96, 36)` |
| 473 | `scripts/game_main.gd:5983` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 52.0 | 是 | `cloud.radius = 52.0` |
| 474 | `scripts/game_main.gd:6003` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0.0/-48.0 | 是 | `ghost.position = _arena_center() + Vector2(0.0, -48.0)` |
| 475 | `scripts/game_main.gd:6050` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | -14/-18 | 是 | `l.position = pos + Vector2(-14, -18)` |
| 476 | `scripts/game_main.gd:6070` | U | 定义 | 无几何关键字命中 | 0.2/1.0 | 是 | `var dur := 0.2 if instant else 1.0` |
| 477 | `scripts/game_main.gd:6419` | U | 定义 | 无几何关键字命中 | 999 | 是 | `var cur := 999` |
| 478 | `scripts/game_main.gd:6433` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var best_n := -1` |
| 479 | `scripts/game_main.gd:6461` | U | 定义 | 无几何关键字命中 | 0/1 | 是 | `var H := 0 if o.is_empty() else 1` |
| 480 | `scripts/game_main.gd:6462` | U | 定义 | 无几何关键字命中 | 1/1/0 | 是 | `var D := 1 if (H == 1 and bool(o.get("done", false))) else 0` |
| 481 | `scripts/game_main.gd:6601` | C | 构造/调用 | 名含几何关键字 POS | 0.5/12 | 是 | `var pos := Vector2(ARENA_W * TILE * 0.5, 12)` |
| 482 | `scripts/game_main.gd:6603` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/1/0.5/12 | 是 | `Vector2i(0, 1): pos = Vector2(ARENA_W * TILE * 0.5, ARENA_H * TILE - 12)` |
| 483 | `scripts/game_main.gd:6604` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/0/12/0.5 | 是 | `Vector2i(-1, 0): pos = Vector2(12, ARENA_H * TILE * 0.5)` |
| 484 | `scripts/game_main.gd:6605` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 1/0/12/0.5 | 是 | `Vector2i(1, 0): pos = Vector2(ARENA_W * TILE - 12, ARENA_H * TILE * 0.5)` |
| 485 | `scripts/game_main.gd:6776` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_before := 0` |
| 486 | `scripts/game_main.gd:6833` | U | 定义 | 无几何关键字命中 | 92 | 是 | `const _ML_DECLARED := 92   # SPR44 裁-164：原 94，删 C3 两条（规则已被裁-112 取消）` |
| 487 | `scripts/game_main.gd:6834` | H | 定义 | 名含非像素关键字 STATE | 20261118 | 否 | `const _ML_STATE0 := 20261118` |
| 488 | `scripts/game_main.gd:6843` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ml_checked := 0` |
| 489 | `scripts/game_main.gd:6987` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 490 | `scripts/game_main.gd:7131` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var hit_sp := 0` |
| 491 | `scripts/game_main.gd:7132` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var hit_cl := 0` |
| 492 | `scripts/game_main.gd:7184` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 40.0/0.0 | 是 | `crate.position = pl.global_position + Vector2(40.0, 0.0)` |
| 493 | `scripts/game_main.gd:7195` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 40.0/0.0 | 是 | `swall.position = pl.global_position + Vector2(40.0, 0.0)` |
| 494 | `scripts/game_main.gd:7262` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 21.0/0.0 | 是 | `var eB := _ml_place_at("goblin", eA.global_position + Vector2(21.0, 0.0), "right")` |
| 495 | `scripts/game_main.gd:7274` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 21.0/0.0 | 是 | `var eD := _ml_place_at("goblin", eC.global_position + Vector2(21.0, 0.0), "right")` |
| 496 | `scripts/game_main.gd:7347` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var waited := 0` |
| 497 | `scripts/game_main.gd:7367` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var waited0 := 0` |
| 498 | `scripts/game_main.gd:7383` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var waited5 := 0` |
| 499 | `scripts/game_main.gd:7402` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var waited2 := 0` |
| 500 | `scripts/game_main.gd:7420` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var waited3 := 0` |
| 501 | `scripts/game_main.gd:7465` | H | 定义 | 名含非像素关键字 STATE | 20261118 | 否 | `const _SW_STATE0 := 20261118` |
| 502 | `scripts/game_main.gd:7466` | U | 定义 | 无几何关键字命中 | 56 | 是 | `const _SW_DECLARED := 56` |
| 503 | `scripts/game_main.gd:7480` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sw_checked := 0` |
| 504 | `scripts/game_main.gd:7637` | H | 定义 | 名含非像素关键字 STATE | 0 | 否 | `var ref_state := 0` |
| 505 | `scripts/game_main.gd:7786` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var w0 := 0` |
| 506 | `scripts/game_main.gd:7802` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var w1 := 0` |
| 507 | `scripts/game_main.gd:7838` | H | 定义 | 名含非像素关键字 STATE | 20261119 | 否 | `const _PD_STATE0 := 20261119` |
| 508 | `scripts/game_main.gd:7839` | U | 定义 | 无几何关键字命中 | 83 | 是 | `const _PD_DECLARED := 83` |
| 509 | `scripts/game_main.gd:7841` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _pd_checked := 0` |
| 510 | `scripts/game_main.gd:8038` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var alive := 0` |
| 511 | `scripts/game_main.gd:8174` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 60.0/0.0 | 是 | `e1.global_position = pl.global_position + Vector2(60.0, 0.0)	# 拉开：一拍 knock 撞不上东墙` |
| 512 | `scripts/game_main.gd:8297` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 40.0/0.0/250.0/2.0 | 是 | `spawn_player_bullet(pl.global_position + Vector2(40.0, 0.0), Vector2.RIGHT, 250.0, 2.0, 0,` |
| 513 | `scripts/game_main.gd:8321` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var k8_alive := 0` |
| 514 | `scripts/game_main.gd:8322` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var k8_max_d := 0.0` |
| 515 | `scripts/game_main.gd:8330` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var k8_gone := 0` |
| 516 | `scripts/game_main.gd:8472` | U | 定义 | 无几何关键字命中 | 43 | 是 | `const _OG_DECLARED := 43` |
| 517 | `scripts/game_main.gd:8474` | H | 定义 | 名含非像素关键字 SEED | 12345 | 否 | `const _OG_PLAIN_SEED := 12345      # 实测该 seed 不走 barren（口径 §0.4 实验 D：默认档开局 3）` |
| 518 | `scripts/game_main.gd:8475` | H | 定义 | 名含非像素关键字 SEED | 777 | 否 | `const _OG_E2E_SEED := 777          # 实测该 seed 掷出 modifier=barren（口径 §0.4 实验 E：13）` |
| 519 | `scripts/game_main.gd:8477` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _og_checked := 0` |
| 520 | `scripts/game_main.gd:8478` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _og_sig_cnt := 0               # diamonds_changed 触发次数` |
| 521 | `scripts/game_main.gd:8479` | U | 定义 | 无几何关键字命中 | -999999 | 是 | `var _og_sig_last := -999999        # 末次实参` |
| 522 | `scripts/game_main.gd:8480` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _og_wire_fail := 0             # 探针是否接上授予函数（字符串 call 无静态检查，必须运行期自证）` |
| 523 | `scripts/game_main.gd:8482` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1 | 是 | `var _og_body := Vector2i(-1, -1)      # start_run 函数体 [首行, 末行]（1-based）；E04/E05 只在此范围定位` |
| 524 | `scripts/game_main.gd:8619` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var bad := 0` |
| 525 | `scripts/game_main.gd:8898` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1 | 是 | `_og_body = Vector2i(-1, -1)` |
| 526 | `scripts/game_main.gd:8914` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var s := -1` |
| 527 | `scripts/game_main.gd:8920` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -1/-1 | 是 | `return Vector2i(-1, -1)` |
| 528 | `scripts/game_main.gd:8927` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 2/1 | 是 | `return Vector2i(s + 2, last + 1)          # 首行取 func 头下一行（跳过函数签名本身）` |
| 529 | `scripts/game_main.gd:8991` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var s := -1` |
| 530 | `scripts/game_main.gd:8999` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var hits := 0` |
| 531 | `scripts/game_main.gd:9063` | U | 定义 | 无几何关键字命中 | 28 | 是 | `const _PC_DECLARED := 28` |
| 532 | `scripts/game_main.gd:9064` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _pc_checked := 0` |
| 533 | `scripts/game_main.gd:9242` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var alt_bad := 0` |
| 534 | `scripts/game_main.gd:9309` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var f01_cnt := -1` |
| 535 | `scripts/game_main.gd:9310` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var f01b_cnt := -1` |
| 536 | `scripts/game_main.gd:9376` | U | 定义 | 无几何关键字命中 | 15 | 是 | `const _SB_DECLARED := 15` |
| 537 | `scripts/game_main.gd:9377` | G | 定义 | 名含时间/帧关键字 _T | 3 | 否 | `const _SB_TIER := 3                 # ABYSS_TIERS 合法档内任取（断言只看是否 >0）` |
| 538 | `scripts/game_main.gd:9378` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sb_checked := 0` |
| 539 | `scripts/game_main.gd:9545` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var h_lo := -1` |
| 540 | `scripts/game_main.gd:9546` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var h_hi := -1` |
| 541 | `scripts/game_main.gd:9547` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var h_blk := -1` |
| 542 | `scripts/game_main.gd:9552` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var hs := -1` |
| 543 | `scripts/game_main.gd:9614` | U | 定义 | 无几何关键字命中 | 21 | 是 | `const _LING_DECLARED := 21` |
| 544 | `scripts/game_main.gd:9615` | G | 定义 | 名含时间/帧关键字 FRAMES | 1800 | 否 | `const _LING_IDLE_FRAMES := 1800   # A-02 静置窗口：1800 物理帧 = 30 秒 @60Hz（project.godot 未覆写 → 默认 60）` |
| 545 | `scripts/game_main.gd:9616` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ling_checked := 0` |
| 546 | `scripts/game_main.gd:9658` | G | 定义 | 名含时间/帧关键字 WAIT | 0 | 否 | `var _lg_waited := 0` |
| 547 | `scripts/game_main.gd:9729` | H | 定义 | 名含非像素关键字 ID | 0 | 否 | `var idle_settle := 0` |
| 548 | `scripts/game_main.gd:9911` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 999.0/0.0 | 是 | `var p13b: Vector2 = pk13.global_position if alive13 else p13a + Vector2(999.0, 0.0)` |
| 549 | `scripts/game_main.gd:9922` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 30.0/30.0 | 是 | `var far := Vector2(30.0, 30.0)   # 远离主角：⛔ 让吸附在本条期间吃掉计数` |
| 550 | `scripts/game_main.gd:9929` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 99999.0/99999.0 | 是 | `drop_ling(Vector2(99999.0, 99999.0))` |
| 551 | `scripts/game_main.gd:9981` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var b03_settle := 0   # 在途回蓝落地次数（实测 d5：入窗 1 颗 → 第 0 帧 mana=8.0 且场上 0 颗）` |
| 552 | `scripts/game_main.gd:10199` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 553 | `scripts/game_main.gd:10218` | U | 定义 | 无几何关键字命中 | 21 | 是 | `const F8_DECLARED := 21` |
| 554 | `scripts/game_main.gd:10219` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_checked := 0` |
| 555 | `scripts/game_main.gd:10220` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_failed := 0` |
| 556 | `scripts/game_main.gd:10231` | U | 定义 | 无几何关键字命中 | 2/4 | 是 | `var f8_w := 2 if f8_m == "idle" else 4` |
| 557 | `scripts/game_main.gd:10264` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_filled := 0` |
| 558 | `scripts/game_main.gd:10265` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_empty := 0` |
| 559 | `scripts/game_main.gd:10287` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_bad_a := 0` |
| 560 | `scripts/game_main.gd:10310` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/128/32/32 | 是 | `var f8_ca := f8_page.get_region(Rect2i(0, f8_i * 128, 32, 32))` |
| 561 | `scripts/game_main.gd:10311` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/128/32/32 | 是 | `var f8_cb := f8_page.get_region(Rect2i(0, f8_j * 128, 32, 32))` |
| 562 | `scripts/game_main.gd:10324` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/128/32/32 | 是 | `var f8_cell := f8_page.get_region(Rect2i(0, f8_i2 * 128 + f8_m2 * 32, 32, 32))` |
| 563 | `scripts/game_main.gd:10327` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 99/99 | 是 | `var f8_min := Vector2i(99, 99)` |
| 564 | `scripts/game_main.gd:10351` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_pairs := 0` |
| 565 | `scripts/game_main.gd:10357` | U | 定义 | 无几何关键字命中 | 2/4 | 是 | `var f8_nc := 2 if f8_fm == "idle" else 4` |
| 566 | `scripts/game_main.gd:10363` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 32/32 | 是 | `var f8_reg := f8_page.get_region(Rect2i(f8_rx, f8_ry, 32, 32))` |
| 567 | `scripts/game_main.gd:10369` | U | 定义 | 无几何关键字命中 | 2/31 | 是 | `var f8_src := 2 * f8_rx + 31 - (f8_rx + f8_xa)` |
| 568 | `scripts/game_main.gd:10375` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var f8_frames_b := 0` |
| 569 | `scripts/game_main.gd:10386` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 128/128 | 是 | `if f8_at == null or f8_at.region.size != Vector2(128, 128) \` |
| 570 | `scripts/game_main.gd:10392` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 128/128 | 是 | `var f8_cr := Vector2i(int(f8_at.region.position.x) / 128, int(f8_at.region.position.y) / 128)` |
| 571 | `scripts/game_main.gd:10396` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 128/128/128/128 | 是 | `f8_cells[f8_cr] = f8_apage.get_region(Rect2i(f8_cr.x * 128, f8_cr.y * 128, 128, 128)) \` |
| 572 | `scripts/game_main.gd:10430` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 45.0/45.0 | 是 | `var f8_v := Vector2(cos(deg_to_rad(45.0 * f8_a)), sin(deg_to_rad(45.0 * f8_a)))` |
| 573 | `scripts/game_main.gd:10446` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 22.5/45.0/22.5/45.0 | 是 | `var f8_bv := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_b)), sin(deg_to_rad(22.5 + 45.0 * f8_b)))` |
| 574 | `scripts/game_main.gd:10460` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 22.5/45.0/22.5/45.0 | 是 | `var f8_bv2 := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_bd)), sin(deg_to_rad(22.5 + 45.0 * f8_bd)))` |
| 575 | `scripts/game_main.gd:10472` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 45.0/7.0/45.0/7.0 | 是 | `var f8_v2 := Vector2(cos(deg_to_rad(45.0 * f8_c2 + 7.0)), sin(deg_to_rad(45.0 * f8_c2 + 7.0)))` |
| 576 | `scripts/game_main.gd:10488` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 45.0/45.0 | 是 | `var f8_dv := Vector2(cos(deg_to_rad(45.0 * f8_d)), sin(deg_to_rad(45.0 * f8_d)))` |
| 577 | `scripts/game_main.gd:10505` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 135.0/135.0 | 是 | `player._aim = Vector2(cos(deg_to_rad(135.0)), sin(deg_to_rad(135.0)))` |
| 578 | `scripts/game_main.gd:10508` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 225.0/225.0 | 是 | `player._aim = Vector2(cos(deg_to_rad(225.0)), sin(deg_to_rad(225.0)))` |
| 579 | `scripts/game_main.gd:10538` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_changes := 0` |
| 580 | `scripts/game_main.gd:10545` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 22.5/22.5 | 是 | `var f8_base := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))` |
| 581 | `scripts/game_main.gd:10560` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_changes_b := 0` |
| 582 | `scripts/game_main.gd:10561` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_flip_changes := 0` |
| 583 | `scripts/game_main.gd:10562` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f8_walk_hits := 0` |
| 584 | `scripts/game_main.gd:10569` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 22.5/22.5 | 是 | `var f8_base_b := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))` |
| 585 | `scripts/game_main.gd:10602` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/100 | 是 | `player.velocity = Vector2(0, 100)` |
| 586 | `scripts/game_main.gd:10630` | U | 定义 | 无几何关键字命中 | 5 | 是 | `const _HA_DECLARED := 5` |
| 587 | `scripts/game_main.gd:10638` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ha_checked := 0` |
| 588 | `scripts/game_main.gd:10639` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _ha_failed := 0` |
| 589 | `scripts/game_main.gd:10666` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_frame := 0` |
| 590 | `scripts/game_main.gd:10667` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_128 := 0` |
| 591 | `scripts/game_main.gd:10676` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 128/128 | 是 | `if at2 != null and at2.region.size == Vector2(128, 128):` |
| 592 | `scripts/game_main.gd:10689` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_real := 0` |
| 593 | `scripts/game_main.gd:10690` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_static := 0` |
| 594 | `scripts/game_state.gd:20` | U | 定义 | 无几何关键字命中 | 3.0 | 是 | `const COMBO_WINDOW := 3.0` |
| 595 | `scripts/game_state.gd:22` | U | 定义 | 无几何关键字命中 | 1.0/60.0 | 是 | `const FIXED_DT := 1.0 / 60.0` |
| 596 | `scripts/game_state.gd:24` | G | 定义 | 名含时间/帧关键字 _T | 8 | 否 | `const R106_BUFFER_TTL := 8` |
| 597 | `scripts/game_state.gd:47` | G | 定义 | 名含时间/帧关键字 TIME | 0.0 | 否 | `var time := 0.0` |
| 598 | `scripts/game_state.gd:48` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var kills := 0` |
| 599 | `scripts/game_state.gd:49` | H | 定义 | 名含非像素关键字 SCORE | 0 | 否 | `var score := 0` |
| 600 | `scripts/game_state.gd:50` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var wave := 0` |
| 601 | `scripts/game_state.gd:51` | H | 定义 | 名含非像素关键字 LEVEL | 1 | 否 | `var level := 1` |
| 602 | `scripts/game_state.gd:52` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var xp := 0` |
| 603 | `scripts/game_state.gd:53` | U | 定义 | 无几何关键字命中 | 5 | 是 | `var xp_need := 5` |
| 604 | `scripts/game_state.gd:54` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var combo := 0` |
| 605 | `scripts/game_state.gd:55` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var combo_t := 0.0` |
| 606 | `scripts/game_state.gd:57` | U | 定义 | 无几何关键字命中 | 4 | 是 | `const HITSTOP_STEPS := 4` |
| 607 | `scripts/game_state.gd:58` | U | 定义 | 无几何关键字命中 | 6 | 是 | `const HITSTOP_STEPS_HEAVY := 6` |
| 608 | `scripts/game_state.gd:59` | U | 定义 | 无几何关键字命中 | 3 | 是 | `const HITSTOP_STEPS_BOSS := 3` |
| 609 | `scripts/game_state.gd:60` | U | 定义 | 无几何关键字命中 | 5 | 是 | `const HITSTOP_STEPS_BOSS_HEAVY := 5` |
| 610 | `scripts/game_state.gd:61` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var hitstop_t := 0.0` |
| 611 | `scripts/game_state.gd:69` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_buffer_beat := 0` |
| 612 | `scripts/game_state.gd:77` | H | 定义 | 名含非像素关键字 PROB | 0 | 否 | `var _r106_buffer_probe_checked := 0` |
| 613 | `scripts/game_state.gd:78` | H | 定义 | 名含非像素关键字 PROB | 0 | 否 | `var _r106_buffer_probe_failed := 0` |
| 614 | `scripts/game_state.gd:89` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var enemy_speed_mult := 1.0` |
| 615 | `scripts/game_state.gd:91` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var diamonds := 0  # 可消费的残响（同时也是经验来源）` |
| 616 | `scripts/game_state.gd:92` | U | 定义 | 无几何关键字命中 | 1 | 是 | `var floor_num := 1` |
| 617 | `scripts/game_state.gd:94` | U | 定义 | 无几何关键字命中 | 1 | 是 | `var max_floor := 1` |
| 618 | `scripts/game_state.gd:97` | H | 定义 | 名含非像素关键字 SEED | 0 | 否 | `var run_seed := 0` |
| 619 | `scripts/game_state.gd:99` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var run_diamonds_earned := 0` |
| 620 | `scripts/game_state.gd:101` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var meta_spent := 0` |
| 621 | `scripts/game_state.gd:103` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _reso_pickups := 0` |
| 622 | `scripts/game_state.gd:117` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var sfx_missing_hits := 0` |
| 623 | `scripts/game_state.gd:349` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 10/10/1 | 是 | `inject_r106_input("bomb", Vector2.RIGHT, Vector2(10, 10), false, 1)` |
| 624 | `scripts/game_state.gd:350` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 20/20/1 | 是 | `inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)` |
| 625 | `scripts/game_state.gd:353` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 20/20/1 | 是 | `inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)` |
| 626 | `scripts/game_state.gd:382` | U | 定义 | 无几何关键字命中 | 12 | 是 | `var declared := 12` |
| 627 | `scripts/game_state.gd:511` | U | 定义 | 无几何关键字命中 | 2.0 | 是 | `const META_RATE := 2.0` |
| 628 | `scripts/game_state.gd:711` | H | 定义 | 名含非像素关键字 SEED | 0 | 否 | `var daily_seed := 0` |
| 629 | `scripts/game_state.gd:767` | U | 定义 | 无几何关键字命中 | 2166136261 | 是 | `var h := 2166136261` |
| 630 | `scripts/game_state.gd:862` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var calamity_speed_mult := 1.0   # frenzy：敌人移速 ×1.25` |
| 631 | `scripts/game_state.gd:1078` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var unknown := 0` |
| 632 | `scripts/hud.gd:9` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 12.0 | 否 | `const LEFT_COL_X := 12.0` |
| 633 | `scripts/hud.gd:10` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 12.0 | 否 | `const LEFT_COL_GAP := 12.0` |
| 634 | `scripts/hud.gd:61` | G | 定义 | 名含时间/帧关键字 _T | -1 | 否 | `var _p_trace_sig := -1` |
| 635 | `scripts/hud.gd:75` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _trace_lift := 0.0          # 乙阶「散成烟」上飘量（旧实现直接 tween position:y，与顺排互斥）` |
| 636 | `scripts/hud.gd:81` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 1.0 | 否 | `var _font_scale := 1.0` |
| 637 | `scripts/hud.gd:100` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 12/12 | 是 | `panel.position = Vector2(12, 12)` |
| 638 | `scripts/hud.gd:109` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 44/44 | 是 | `face.custom_minimum_size = Vector2(44, 44)` |
| 639 | `scripts/hud.gd:118` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 170/14 | 是 | `_hp_bar.custom_minimum_size = Vector2(170, 14)` |
| 640 | `scripts/hud.gd:123` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 170/6 | 是 | `_xp_bar.custom_minimum_size = Vector2(170, 6)` |
| 641 | `scripts/hud.gd:131` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 170/8 | 是 | `_mana_bar.custom_minimum_size = Vector2(170, 8)` |
| 642 | `scripts/hud.gd:194` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/10 | 是 | `_boss_bar.custom_minimum_size = Vector2(0, 10)` |
| 643 | `scripts/hud.gd:258` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 420/0 | 是 | `_unlock_label.custom_minimum_size = Vector2(420, 0)` |
| 644 | `scripts/hud.gd:274` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 160/36 | 是 | `to_menu.custom_minimum_size = Vector2(160, 36)` |
| 645 | `scripts/hud.gd:341` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 130/96 | 是 | `_minimap.custom_minimum_size = Vector2(130, 96)` |
| 646 | `scripts/hud.gd:364` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 110/8 | 是 | `_skill_bar.custom_minimum_size = Vector2(110, 8)` |
| 647 | `scripts/hud.gd:383` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 46/26 | 是 | `p.custom_minimum_size = Vector2(46, 26)` |
| 648 | `scripts/hud.gd:438` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 20/20 | 是 | `icon.custom_minimum_size = Vector2(20, 20)` |
| 649 | `scripts/hud.gd:546` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 16/16 | 是 | `_modifier_icon.custom_minimum_size = Vector2(16, 16)` |
| 650 | `scripts/hud.gd:562` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 16/16 | 是 | `ri.custom_minimum_size = Vector2(16, 16)` |
| 651 | `scripts/hud.gd:740` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 99/99 | 是 | `var min_c := Vector2i(99, 99)` |
| 652 | `scripts/hud.gd:741` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -99/-99 | 是 | `var max_c := Vector2i(-99, -99)` |
| 653 | `scripts/hud.gd:747` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 1/1 | 是 | `var span := Vector2(max_c.x - min_c.x + 1, max_c.y - min_c.y + 1)` |
| 654 | `scripts/hud.gd:748` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 65/14/2.0/48 | 是 | `var origin := Vector2(65 - span.x * 14 / 2.0, 48 - span.y * 12 / 2.0)` |
| 655 | `scripts/hud.gd:764` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 14/12 | 是 | `var pos := origin + Vector2(coord.x - min_c.x, coord.y - min_c.y) * Vector2(14, 12)` |
| 656 | `scripts/hud.gd:766` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 11/9 | 是 | `r.size = Vector2(11, 9)` |
| 657 | `scripts/hud.gd:779` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 3/-2 | 是 | `l.position = pos + Vector2(3, -2)` |
| 658 | `scripts/hud.gd:850` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 16/16 | 是 | `t.custom_minimum_size = Vector2(16, 16)` |
| 659 | `scripts/hud.gd:921` | D | 构造/调用 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 1.25/1.25 | 是 | `_combo.scale = Vector2(1.25, 1.25)` |
| 660 | `scripts/hud.gd:941` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var pay := 0` |
| 661 | `scripts/menu.gd:18` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var _unlock_icons_ok := 0   # §5.4：解锁页图标解析成功数（断言白框）` |
| 662 | `scripts/menu.gd:23` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var _capture_start_frame := 0 # 忽略发起点击自身的释放残波` |
| 663 | `scripts/menu.gd:122` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 320/2 | 是 | `rule.custom_minimum_size = Vector2(320, 2)` |
| 664 | `scripts/menu.gd:144` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 268/0 | 是 | `right.custom_minimum_size = Vector2(268, 0)` |
| 665 | `scripts/menu.gd:161` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _abyss_t: int = 0` |
| 666 | `scripts/menu.gd:207` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 188/28 | 是 | `edit.custom_minimum_size = Vector2(188, 28)` |
| 667 | `scripts/menu.gd:212` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 52/28 | 是 | `copy_btn.custom_minimum_size = Vector2(52, 28)` |
| 668 | `scripts/menu.gd:217` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 52/28 | 是 | `load_btn.custom_minimum_size = Vector2(52, 28)` |
| 669 | `scripts/menu.gd:247` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/0 | 是 | `band.position = Vector2(0, 0)` |
| 670 | `scripts/menu.gd:248` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 430/720 | 是 | `band.size = Vector2(430, 720)` |
| 671 | `scripts/menu.gd:254` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 90 | 是 | `ln.position = Vector2(90, y)` |
| 672 | `scripts/menu.gd:255` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 1100/1 | 是 | `ln.size = Vector2(1100, 1)` |
| 673 | `scripts/menu.gd:260` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 700/205 | 是 | `sep.position = Vector2(700, 205)` |
| 674 | `scripts/menu.gd:261` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 1/310 | 是 | `sep.size = Vector2(1, 310)` |
| 675 | `scripts/menu.gd:266` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 26.0/3.5 | 否 | `var sz := 26.0 - i * 3.5` |
| 676 | `scripts/menu.gd:269` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 2.0/2.0 | 是 | `r.pivot_offset = Vector2(sz / 2.0, sz / 2.0)` |
| 677 | `scripts/menu.gd:271` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 112/34/150/12 | 是 | `r.position = Vector2(112 + i * 34, 150 + i * 12)` |
| 678 | `scripts/menu.gd:276` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 22.0/3.0 | 否 | `var sz2 := 22.0 - i * 3.0` |
| 679 | `scripts/menu.gd:279` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 2.0/2.0 | 是 | `r2.pivot_offset = Vector2(sz2 / 2.0, sz2 / 2.0)` |
| 680 | `scripts/menu.gd:281` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 1090/30/570/10 | 是 | `r2.position = Vector2(1090 - i * 30, 570 - i * 10)` |
| 681 | `scripts/menu.gd:290` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 268/50 | 是 | `b.custom_minimum_size = Vector2(268, 50)` |
| 682 | `scripts/menu.gd:360` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var est := 0` |
| 683 | `scripts/menu.gd:516` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 560/6 | 是 | `bar.custom_minimum_size = Vector2(560, 6)` |
| 684 | `scripts/menu.gd:530` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 560/0 | 是 | `body.custom_minimum_size = Vector2(560, 0)` |
| 685 | `scripts/menu.gd:549` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 560/0 | 是 | `fl_l.custom_minimum_size = Vector2(560, 0)` |
| 686 | `scripts/menu.gd:576` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 430/208 | 是 | `scroll.custom_minimum_size = Vector2(430, 208)` |
| 687 | `scripts/menu.gd:592` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 110/0 | 是 | `l.custom_minimum_size = Vector2(110, 0)` |
| 688 | `scripts/menu.gd:597` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 230/26 | 是 | `b.custom_minimum_size = Vector2(230, 26)` |
| 689 | `scripts/menu.gd:605` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 150/30 | 是 | `reset.custom_minimum_size = Vector2(150, 30)` |
| 690 | `scripts/menu.gd:745` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 560/280 | 是 | `scroll.custom_minimum_size = Vector2(560, 280)` |
| 691 | `scripts/menu.gd:764` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 24/24 | 是 | `ic.custom_minimum_size = Vector2(24, 24)` |
| 692 | `scripts/menu.gd:785` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 170/32 | 是 | `b.custom_minimum_size = Vector2(170, 32)` |
| 693 | `scripts/menu.gd:818` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 560/330 | 是 | `scroll.custom_minimum_size = Vector2(560, 330)` |
| 694 | `scripts/menu.gd:870` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 32/32 | 是 | `icon_rect.custom_minimum_size = Vector2(32, 32)` |
| 695 | `scripts/menu.gd:877` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 110/0 | 是 | `name_l.custom_minimum_size = Vector2(110, 0)` |
| 696 | `scripts/menu.gd:883` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 240/0 | 是 | `desc.custom_minimum_size = Vector2(240, 0)` |
| 697 | `scripts/menu.gd:896` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 104/0 | 是 | `state.custom_minimum_size = Vector2(104, 0)` |
| 698 | `scripts/menu.gd:915` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 86/32 | 是 | `btn.custom_minimum_size = Vector2(86, 32)` |
| 699 | `scripts/menu.gd:1005` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 240/44 | 是 | `b.custom_minimum_size = Vector2(240, 44)` |
| 700 | `scripts/menu.gd:1033` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 120/0 | 是 | `l.custom_minimum_size = Vector2(120, 0)` |
| 701 | `scripts/menu.gd:1041` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 220/26 | 是 | `s.custom_minimum_size = Vector2(220, 26)` |
| 702 | `scripts/menu.gd:1045` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 60/0 | 是 | `val.custom_minimum_size = Vector2(60, 0)` |
| 703 | `scripts/menu.gd:1060` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 120/0 | 是 | `l.custom_minimum_size = Vector2(120, 0)` |
| 704 | `scripts/menu.gd:1069` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 220/30 | 是 | `o.custom_minimum_size = Vector2(220, 30)` |
| 705 | `scripts/menu.gd:1080` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 120/0 | 是 | `l.custom_minimum_size = Vector2(120, 0)` |
| 706 | `scripts/merchant.gd:4` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _t := 0.0` |
| 707 | `scripts/merchant.gd:5` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _base_y := 0.0` |
| 708 | `scripts/merchant.gd:12` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/-4 | 是 | `body.position = Vector2(0, -4)` |
| 709 | `scripts/merchant.gd:24` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | -18/-34 | 是 | `label.position = Vector2(-18, -34)` |
| 710 | `scripts/merchant_ledger.gd:6` | U | 定义 | 无几何关键字命中 | 1 | 是 | `const SCHEMA := 1` |
| 711 | `scripts/merchant_ledger.gd:7` | U | 定义 | 无几何关键字命中 | 24 | 是 | `const LIMIT := 24` |
| 712 | `scripts/meta.gd:15` | U | 定义 | 无几何关键字命中 | 1 | 是 | `const VERSION := 1` |
| 713 | `scripts/meta.gd:93` | U | 定义 | 无几何关键字命中 | 3 | 是 | `const BOOST_RUNS := 3` |
| 714 | `scripts/pickup.gd:21` | C | 定义 | 名含几何关键字 RADIUS | 48.0 | 是 | `const LING_MAGNET_RADIUS := 48.0` |
| 715 | `scripts/pickup.gd:23` | U | 定义 | 无几何关键字命中 | 8.0 | 是 | `const LING_GAIN := 8.0` |
| 716 | `scripts/pickup.gd:26` | U | 定义 | 无几何关键字命中 | 1 | 是 | `var value := 1` |
| 717 | `scripts/pickup.gd:30` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _t := 0.0` |
| 718 | `scripts/pickup.gd:32` | U | 定义 | 无几何关键字命中 | 20.0 | 是 | `var _life := 20.0` |
| 719 | `scripts/pickup.gd:52` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 1.4/1.4 | 否 | `_sprite.scale = Vector2(1.4, 1.4)` |
| 720 | `scripts/pickup.gd:59` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 1.3/1.3 | 否 | `_sprite.scale = Vector2(1.3, 1.3)` |
| 721 | `scripts/pickup.gd:70` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 1.1/1.1 | 否 | `_sprite.scale = Vector2(1.1, 1.1)` |
| 722 | `scripts/pickup.gd:79` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 4/0 | 是 | `_sprite.texture = Assets.at(Assets.T_BOOM, Rect2(Assets.BOOM_FRAME * 4, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 723 | `scripts/pickup.gd:80` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 0.6/0.6 | 否 | `_sprite.scale = Vector2(0.6, 0.6)` |
| 724 | `scripts/pickup.gd:89` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 0.75/0.75 | 否 | `_sprite.scale = Vector2(0.75, 0.75)` |
| 725 | `scripts/pickup.gd:96` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 8.0 | 是 | `circle.radius = 8.0` |
| 726 | `scripts/pickup.gd:152` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var mult := 1.0` |
| 727 | `scripts/pickup.gd:199` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-14/1 | 是 | `Game.main.drop_pickup(global_position + Vector2(0, -14), "weapon", 1, _random_weapon())` |
| 728 | `scripts/pickup.gd:201` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-14/1 | 是 | `Game.main.drop_pickup(global_position + Vector2(0, -14), "relic", 1, _random_relic())` |
| 729 | `scripts/pickup.gd:202` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/6/2 | 是 | `Game.main.drop_pickup(global_position + Vector2(-10, 6), "diamond", 2)` |
| 730 | `scripts/pickup.gd:203` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 10/6/2 | 是 | `Game.main.drop_pickup(global_position + Vector2(10, 6), "diamond", 2)` |
| 731 | `scripts/player.gd:19` | B | 定义 | 名含几何关键字 SPEED | 95.0 | 是 | `const BASE_SPEED := 95.0` |
| 732 | `scripts/player.gd:20` | U | 定义 | 无几何关键字命中 | 14.0 | 是 | `const ACCEL := 14.0` |
| 733 | `scripts/player.gd:21` | G | 定义 | 名含时间/帧关键字 _CD | 22.0 | 否 | `const SKILL_CD := 22.0` |
| 734 | `scripts/player.gd:22` | U | 定义 | 无几何关键字命中 | 6.0 | 是 | `const SKILL_DUR := 6.0` |
| 735 | `scripts/player.gd:24` | H | 定义 | 名含非像素关键字 HP | 3 | 否 | `const BASE_MAX_HP := 3` |
| 736 | `scripts/player.gd:26` | H | 定义 | 名含非像素关键字 HP | 3 | 否 | `var hp := 3` |
| 737 | `scripts/player.gd:27` | U | 定义 | 无几何关键字命中 | 2 | 是 | `var bombs := 2` |
| 738 | `scripts/player.gd:28` | U | 定义 | 无几何关键字命中 | 3 | 是 | `var bomb_cap := 3` |
| 739 | `scripts/player.gd:29` | H | 定义 | 名含非像素关键字 LEVEL | 0 | 否 | `var bomb_level := 0` |
| 740 | `scripts/player.gd:30` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var incense := 0` |
| 741 | `scripts/player.gd:31` | U | 定义 | 无几何关键字命中 | 3 | 是 | `var incense_cap := 3` |
| 742 | `scripts/player.gd:35` | U | 定义 | 无几何关键字命中 | 100.0 | 是 | `var mana_max := 100.0` |
| 743 | `scripts/player.gd:36` | U | 定义 | 无几何关键字命中 | 100.0 | 是 | `var mana := 100.0` |
| 744 | `scripts/player.gd:37` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var insight := 0` |
| 745 | `scripts/player.gd:42` | H | 定义 | 名含非像素关键字 SLOT | 0 | 否 | `var slot := 0` |
| 746 | `scripts/player.gd:50` | H | 定义 | 名含非像素关键字 COUNT | 0 | 否 | `var extra_count := 0        # 散射弹升级` |
| 747 | `scripts/player.gd:51` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var fire_rate_mult := 1.0   # 射速升级` |
| 748 | `scripts/player.gd:52` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var bullet_speed_mult := 1.0` |
| 749 | `scripts/player.gd:53` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var mag_bonus := 0          # 遗物「深膛」：近战架式配额 +4（裁-148：保留但仅近战）` |
| 750 | `scripts/player.gd:56` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var skill_cd := 0.0` |
| 751 | `scripts/player.gd:57` | G | 定义 | 名含时间/帧关键字 _CD | 1.0 | 否 | `var skill_cd_mult := 1.0` |
| 752 | `scripts/player.gd:58` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var skill_t := 0.0` |
| 753 | `scripts/player.gd:62` | H | 定义 | 名含非像素关键字 CHANCE | 0.0 | 否 | `var lifesteal_chance := 0.0` |
| 754 | `scripts/player.gd:64` | H | 定义 | 名含非像素关键字 COUNT | 0 | 否 | `var bounce_count := 0` |
| 755 | `scripts/player.gd:65` | H | 定义 | 名含非像素关键字 CHANCE | 0.0 | 否 | `var frost_chance := 0.0` |
| 756 | `scripts/player.gd:66` | U | 定义 | 无几何关键字命中 | 1.0 | 是 | `var bullet_scale := 1.0` |
| 757 | `scripts/player.gd:67` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var bullet_dmg_mult := 1.0` |
| 758 | `scripts/player.gd:68` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var invuln_bonus := 0.0` |
| 759 | `scripts/player.gd:69` | B | 定义 | 名含几何关键字 SPEED | 1.0 | 是 | `var speed_base := 1.0` |
| 760 | `scripts/player.gd:70` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var terrain_speed_mult := 1.0   # 楼层主题地形：移速系数（毒沼 0.7，其余 1.0，由 game_main 设置）` |
| 761 | `scripts/player.gd:71` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var terrain_accel_mult := 1.0   # 楼层主题地形：加减速系数（冰面 0.3 = 打滑）` |
| 762 | `scripts/player.gd:72` | H | 定义 | 名含非像素关键字 CHANCE | 0.0 | 否 | `var crit_chance := 0.0` |
| 763 | `scripts/player.gd:73` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _boss_slow_mult := 1.0   # Boss 冰面脉冲等来源的减速（E6 固定步计时）` |
| 764 | `scripts/player.gd:74` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _boss_slow_t := 0.0` |
| 765 | `scripts/player.gd:75` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var relic_suppress_t := 0.0  # Boss 静默脉冲：压制主动遗物输入` |
| 766 | `scripts/player.gd:76` | H | 定义 | 名含非像素关键字 CHANCE | 0.0 | 否 | `var chain_chance := 0.0     # 连锁闪电` |
| 767 | `scripts/player.gd:77` | H | 定义 | 名含非像素关键字 CHANCE | 0.0 | 否 | `var poison_chance := 0.0    # 淬毒弹头` |
| 768 | `scripts/player.gd:78` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var shield_charges := 0     # 护盾层数（挡一次伤害）` |
| 769 | `scripts/player.gd:85` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var dash_boost_mult := 1.0     # 疾行：冲刺距离/无敌帧倍率` |
| 770 | `scripts/player.gd:89` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var rate_buff_mult := 1.0      # 回响击败增益：攻速临时倍率（_tick_buffs 每帧复位）` |
| 771 | `scripts/player.gd:92` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _trail_t := 0.0` |
| 772 | `scripts/player.gd:93` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var relic_shield_t := 0.0` |
| 773 | `scripts/player.gd:94` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _dash_t := 0.0` |
| 774 | `scripts/player.gd:101` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var pierce_bonus := 0       # 贯穿弹头 mx_pierce：额外穿透层数` |
| 775 | `scripts/player.gd:110` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var luck := 0.0             # 幸运：影响掉落` |
| 776 | `scripts/player.gd:111` | B | 定义 | 连带冲击面锚点（盘上断言过） | 60.0 | 是 | `var magnet_radius := 60.0` |
| 777 | `scripts/player.gd:112` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var damage_mult := 1.0` |
| 778 | `scripts/player.gd:113` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var speed_mult := 1.0` |
| 779 | `scripts/player.gd:120` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _reload_t := 0.0` |
| 780 | `scripts/player.gd:123` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _reload_gen := 0` |
| 781 | `scripts/player.gd:124` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _swap_t := 0.0` |
| 782 | `scripts/player.gd:125` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _fire_cd := 0.0` |
| 783 | `scripts/player.gd:126` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _heavy_hold_t := 0.0	# R99a §H-2：长按 melee_heavy 的累计秒数——按下期间累加、松手当帧结算后立即归零（⛔ 另起第二把秒表）。` |
| 784 | `scripts/player.gd:128` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _step_t := 0.0` |
| 785 | `scripts/player.gd:129` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _step_frame := -1` |
| 786 | `scripts/player.gd:130` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _step_plays := 0` |
| 787 | `scripts/player.gd:131` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _step_suppressed := 0` |
| 788 | `scripts/player.gd:132` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _step_moving_ticks := 0` |
| 789 | `scripts/player.gd:133` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _step_walk_ticks := 0	# 时钟真推进的拍数（移动且动画是 walk*）——步频的两个分母之一，与 moving 同条并印` |
| 790 | `scripts/player.gd:134` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _step_cycle := 0.0	# 最近一次量到的行走周期（秒），只供探针印数，⛔ 当判定分母的替身` |
| 791 | `scripts/player.gd:135` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _step_gap_min := 0` |
| 792 | `scripts/player.gd:136` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _step_gap_max := 0` |
| 793 | `scripts/player.gd:151` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var life_borrow_frames_left: int = 0` |
| 794 | `scripts/player.gd:153` | H | 定义 | 名含非像素关键字 COUNT | 0 | 否 | `var life_borrow_shorten_count: int = 0` |
| 795 | `scripts/player.gd:177` | G | 定义 | 名含时间/帧关键字 FRAMES | 12 | 否 | `const PARRY_FRAMES := 12` |
| 796 | `scripts/player.gd:178` | G | 定义 | 名含时间/帧关键字 _CD | 6 | 否 | `const PARRY_HIT_CD := 6` |
| 797 | `scripts/player.gd:179` | G | 定义 | 名含时间/帧关键字 FRAMES | 12 | 否 | `const BREAK_CONTROL_FRAMES := 12` |
| 798 | `scripts/player.gd:181` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _break_control_frames_left := 0` |
| 799 | `scripts/player.gd:182` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _parry_frames_left := 0` |
| 800 | `scripts/player.gd:183` | G | 定义 | 名含时间/帧关键字 _CD | 0 | 否 | `var _parry_hit_cd := 0` |
| 801 | `scripts/player.gd:186` | H | 定义 | 名含非像素关键字 MULT | 0.5 | 否 | `const BLOCK_MULT := 0.5` |
| 802 | `scripts/player.gd:187` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _invuln_t := 0.0` |
| 803 | `scripts/player.gd:195` | G | 定义 | 名含时间/帧关键字 _T | 0.41421356237309503 | 否 | `const _TAN225 := 0.41421356237309503` |
| 804 | `scripts/player.gd:196` | G | 定义 | 名含时间/帧关键字 _T | 0.1227845609029046 | 否 | `const _TAN7 := 0.1227845609029046` |
| 805 | `scripts/player.gd:198` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _turn_t := 0.0` |
| 806 | `scripts/player.gd:201` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _wander_t := 0.0` |
| 807 | `scripts/player.gd:202` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _dbg_t := 0.0` |
| 808 | `scripts/player.gd:206` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _stance_t := 0.0` |
| 809 | `scripts/player.gd:207` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _sweep_flow_t := 0.0` |
| 810 | `scripts/player.gd:212` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_shots := 0` |
| 811 | `scripts/player.gd:214` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _sp_hold_t := 0.0` |
| 812 | `scripts/player.gd:215` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_window := 0` |
| 813 | `scripts/player.gd:216` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_moving_window := 0` |
| 814 | `scripts/player.gd:217` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_leaks := 0` |
| 815 | `scripts/player.gd:219` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_leaks_dead := 0` |
| 816 | `scripts/player.gd:220` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _sp_len := 0.0` |
| 817 | `scripts/player.gd:221` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _sp_delta_sum := 0.0` |
| 818 | `scripts/player.gd:222` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_samples := 0` |
| 819 | `scripts/player.gd:223` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _sp_frame_max := -1` |
| 820 | `scripts/player.gd:224` | U | 定义 | 无几何关键字命中 | 1/30 | 是 | `var _sp_gap_min := 1 << 30` |
| 821 | `scripts/player.gd:225` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_gap_max := 0` |
| 822 | `scripts/player.gd:226` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_gap_last := 0` |
| 823 | `scripts/player.gd:227` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _sp_truncated := 0` |
| 824 | `scripts/player.gd:228` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _sp_pf_last := -1` |
| 825 | `scripts/player.gd:229` | U | 定义 | 无几何关键字命中 | -1 | 是 | `var _sp_last_frame := -1` |
| 826 | `scripts/player.gd:230` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_played_out := 0` |
| 827 | `scripts/player.gd:231` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_released := 0` |
| 828 | `scripts/player.gd:234` | H | 定义 | 名含非像素关键字 ID | 0 | 否 | `var _sp_blocks_idle := 0` |
| 829 | `scripts/player.gd:235` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _sp_blocks_walk := 0` |
| 830 | `scripts/player.gd:236` | U | 定义 | 无几何关键字命中 | 7 | 是 | `const _STANCE_DECLARED := 7` |
| 831 | `scripts/player.gd:239` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _nav_t := 0.0                  # 自动驾驶：距上次采样的时间` |
| 832 | `scripts/player.gd:240` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _avoid_t := 0.0                # 自动驾驶：绕障剩余时间` |
| 833 | `scripts/player.gd:241` | H | 定义 | 名含非像素关键字 ID | 1.0 | 否 | `var _avoid_sign := 1.0             # 自动驾驶：绕障方向（左右交替）` |
| 834 | `scripts/player.gd:242` | G | 定义 | 名含时间/帧关键字 WAIT | 0.0 | 否 | `var _door_wait := 0.0              # 自动驾驶：贴门却进不去计时` |
| 835 | `scripts/player.gd:255` | B | 几何赋值 | 连带冲击面锚点（盘上断言过） | 7.0 | 是 | `circle.radius = 7.0` |
| 836 | `scripts/player.gd:257` | B | 几何赋值 | 连带冲击面锚点（盘上断言过） | 0/4 | 是 | `shape.position = Vector2(0, 4)` |
| 837 | `scripts/player.gd:265` | A | 几何赋值 | 连带冲击面锚点（盘上断言过） | -64/-118 | 是 | `sprite.offset = Vector2(-64, -118)` |
| 838 | `scripts/player.gd:630` | B | 构造/调用 | player.gd 根空间几何（锚在主角原点＝脚底） | 16.0 | 是 | `var lim := Vector2(Game.main.ARENA_W, Game.main.ARENA_H) * 16.0` |
| 839 | `scripts/player.gd:737` | H | 定义 | 名含非像素关键字 DEG | 45.0/22.5/1/45.0 | 否 | `var deg := 45.0 * a + 22.5 if d == 1 else 45.0 * a - 22.5` |
| 840 | `scripts/player.gd:900` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var nf := 0` |
| 841 | `scripts/player.gd:901` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var fpsv := 0.0` |
| 842 | `scripts/player.gd:968` | G | 定义 | 名含时间/帧关键字 WAIT | 0.0 | 否 | `var waited := 0.0` |
| 843 | `scripts/player.gd:973` | U | 定义 | 无几何关键字命中 | 0.0/0 | 是 | `var mean_delta := 0.0 if _sp_samples == 0 else _sp_delta_sum / _sp_samples` |
| 844 | `scripts/player.gd:974` | U | 定义 | 无几何关键字命中 | 0.0/0.0 | 是 | `var budget := 0.0 if mean_delta <= 0.0 else _sp_len / mean_delta` |
| 845 | `scripts/player.gd:975` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var checked := 0` |
| 846 | `scripts/player.gd:1126` | B | 构造/调用 | 连带冲击面锚点（盘上断言过） | 10.0/0/-6 | 是 | `var muzzle := global_position + _aim * 10.0 + Vector2(0, -6)` |
| 847 | `scripts/player.gd:1131` | B | 定义 | 名含几何关键字 RANGE | 240.0 | 是 | `var echo_range := 240.0` |
| 848 | `scripts/player.gd:1222` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var hits := 0` |
| 849 | `scripts/player.gd:1253` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var swept := 0` |
| 850 | `scripts/player.gd:1389` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var k_in_raise := 0` |
| 851 | `scripts/player.gd:1566` | U | 定义 | 无几何关键字命中 | 8 | 是 | `var n := 8` |
| 852 | `scripts/player.gd:1570` | H | 定义 | 名含非像素关键字 DMG | 1.0/2.0/1.0 | 否 | `var dmg := 1.0 * damage_mult * bullet_dmg_mult * (2.0 if crit else 1.0)` |
| 853 | `scripts/player.gd:1581` | B | 几何赋值 | 连带冲击面锚点（盘上断言过） | 80.0 | 是 | `cloud.position = Game.main.clamp_to_arena(global_position + _aim * 80.0)` |
| 854 | `scripts/player.gd:1621` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var destroyed := 0` |
| 855 | `scripts/player.gd:1641` | D | 构造/调用 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 1.1/1.1 | 是 | `s.scale = Vector2(1.1, 1.1)` |
| 856 | `scripts/player.gd:1642` | B | 几何赋值 | 连带冲击面锚点（盘上断言过） | 3.0/64.0 | 是 | `s.position = Vector2.from_angle(TAU * float(i) / 3.0) * 64.0` |
| 857 | `scripts/player.gd:1664` | G | 定义 | 名含时间/帧关键字 WAIT | 0.0 | 否 | `var waited := 0.0` |
| 858 | `scripts/player.gd:1731` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var slowed := 0` |
| 859 | `scripts/player.gd:1932` | B | 构造/调用 | player.gd 根空间几何（锚在主角原点＝脚底） | 3/4 | 是 | `var coord := Vector2i(3, 4)` |
| 860 | `scripts/player.gd:1939` | H | 构造/调用 | 名含非像素关键字 ID | 1/0 | 否 | `var ids_c := _shrine_ids(gm._shrine_offers_for(coord + Vector2i(1, 0)))` |
| 861 | `scripts/player.gd:2054` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var f_hits := 0` |
| 862 | `scripts/player.gd:2165` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var cnt5 := 0` |
| 863 | `scripts/player.gd:2453` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var ne_truth := 0` |
| 864 | `scripts/player.gd:3101` | U | 定义 | 无几何关键字命中 | 320.0/1.0/11/4 | 是 | `var base_w: float = 320.0 * (1.0 + (11 - 4) * 0.12)` |
| 865 | `scripts/player.gd:3102` | U | 定义 | 无几何关键字命中 | 360.0/1.0/11/4 | 是 | `var base_b: float = 360.0 * (1.0 + (11 - 4) * 0.12)` |
| 866 | `scripts/prop.gd:6` | H | 定义 | 名含非像素关键字 HP | 1 | 否 | `var max_hp := 1` |
| 867 | `scripts/prop.gd:7` | H | 定义 | 名含非像素关键字 HP | 1 | 否 | `var hp := 1` |
| 868 | `scripts/prop.gd:11` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _hit_cd := 0.0` |
| 869 | `scripts/prop.gd:12` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _flash := 0.0` |
| 870 | `scripts/prop.gd:34` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 26/22 | 是 | `rect.size = Vector2(26, 22)` |
| 871 | `scripts/prop.gd:41` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/2 | 是 | `_sprite.position = Vector2(0, 2)` |
| 872 | `scripts/prop.gd:92` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 10/0 | 是 | `Game.main.drop_pickup(global_position + Vector2(10, 0), "heal")` |
| 873 | `scripts/secret_wall.gd:5` | H | 定义 | 名含非像素关键字 HP | 1 | 否 | `var hp := 1  # 一颗炸弹就能开` |
| 874 | `scripts/secret_wall.gd:17` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 46/30 | 是 | `rect.size = Vector2(46, 30)` |
| 875 | `scripts/secret_wall.gd:23` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 1.5/1.0 | 否 | `_sprite.scale = Vector2(1.5, 1.0)` |
| 876 | `scripts/shop_stand.gd:6` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 20 | 否 | `var price := 20` |
| 877 | `scripts/shop_stand.gd:27` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 26.0 | 是 | `circle.radius = 26.0` |
| 878 | `scripts/shop_stand.gd:33` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/6 | 是 | `base.position = Vector2(0, 6)` |
| 879 | `scripts/shop_stand.gd:45` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0/-8 | 是 | `_icon.position = Vector2(0, -8)` |
| 880 | `scripts/shop_stand.gd:55` | E | 几何赋值 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | -20/14 | 是 | `_price_label.position = Vector2(-20, 14)` |
| 881 | `scripts/shrine_panel.gd:66` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 220/220 | 是 | `card.custom_minimum_size = Vector2(220, 220)` |
| 882 | `scripts/shrine_panel.gd:89` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 190/0 | 是 | `desc.custom_minimum_size = Vector2(190, 0)` |
| 883 | `scripts/shrine_panel.gd:103` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 190/0 | 是 | `flavor.custom_minimum_size = Vector2(190, 0)` |
| 884 | `scripts/slug.gd:8` | U | 定义 | 无几何关键字命中 | 36 | 是 | `const CONTRACT := 36` |
| 885 | `scripts/slug.gd:9` | C | 定义 | 名含几何关键字 POS | 360 | 是 | `const POSSESSED := 360` |
| 886 | `scripts/slug.gd:10` | U | 定义 | 无几何关键字命中 | 18 | 是 | `const RELEASE := 18` |
| 887 | `scripts/slug.gd:11` | U | 定义 | 无几何关键字命中 | 48 | 是 | `const STAGGER := 48` |
| 888 | `scripts/slug.gd:12` | U | 定义 | 无几何关键字命中 | 60 | 是 | `const SHORTEN := 60` |
| 889 | `scripts/slug.gd:13` | U | 定义 | 无几何关键字命中 | 3 | 是 | `const MAX_SHORTEN := 3` |
| 890 | `scripts/slug.gd:20` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var life_borrow_frames_left := 0` |
| 891 | `scripts/slug.gd:21` | H | 定义 | 名含非像素关键字 COUNT | 0 | 否 | `var life_borrow_shorten_count := 0` |
| 892 | `scripts/slug.gd:28` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_cycle := 0` |
| 893 | `scripts/slug.gd:29` | G | 定义 | 名含时间/帧关键字 FRAMES | 0 | 否 | `var _signature_age_frames := 0` |
| 894 | `scripts/slug.gd:33` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _signature_echo_amount := 0.0` |
| 895 | `scripts/slug.gd:35` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_repair_left := 0` |
| 896 | `scripts/slug.gd:36` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_repair_done := 0` |
| 897 | `scripts/slug.gd:39` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_vines_left := 0` |
| 898 | `scripts/slug.gd:41` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_windup_left := 0` |
| 899 | `scripts/slug.gd:42` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_recovery_left := 0` |
| 900 | `scripts/slug.gd:43` | G | 定义 | 名含时间/帧关键字 _CD | 30 | 否 | `var _signature_cd := 30` |
| 901 | `scripts/slug.gd:44` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _signature_effect_left := 0` |
| 902 | `scripts/slug.gd:52` | H | 定义 | 名含非像素关键字 HP | 3.0 | 否 | `var hp := 3.0` |
| 903 | `scripts/slug.gd:53` | H | 定义 | 名含非像素关键字 HP | 3.0 | 否 | `var max_hp := 3.0` |
| 904 | `scripts/slug.gd:54` | C | 定义 | 名含几何关键字 SPEED | 50.0 | 是 | `var speed := 50.0` |
| 905 | `scripts/slug.gd:55` | H | 定义 | 名含非像素关键字 DMG | 1 | 否 | `var dmg := 1` |
| 906 | `scripts/slug.gd:56` | U | 定义 | 无几何关键字命中 | 1 | 是 | `var xp_value := 1` |
| 907 | `scripts/slug.gd:57` | H | 定义 | 名含非像素关键字 SCORE | 10 | 否 | `var score_value := 10` |
| 908 | `scripts/slug.gd:60` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var shield_hits := 0` |
| 909 | `scripts/slug.gd:63` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _heal_t := 0.0` |
| 910 | `scripts/slug.gd:67` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _hit_cd := 0.0` |
| 911 | `scripts/slug.gd:68` | G | 定义 | 名含时间/帧关键字 _CD | 2.0 | 否 | `var _shoot_cd := 2.0` |
| 912 | `scripts/slug.gd:69` | G | 定义 | 名含时间/帧关键字 _CD | 6.0 | 否 | `var _summon_cd := 6.0` |
| 913 | `scripts/slug.gd:71` | G | 定义 | 名含时间/帧关键字 _T | 0 | 否 | `var _prime_t := 0` |
| 914 | `scripts/slug.gd:72` | G | 定义 | 名含时间/帧关键字 _CD | 4.5 | 否 | `var _dash_cd := 4.5` |
| 915 | `scripts/slug.gd:73` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _dash_t := 0.0` |
| 916 | `scripts/slug.gd:78` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_windup_left := 0` |
| 917 | `scripts/slug.gd:79` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_active_left := 0` |
| 918 | `scripts/slug.gd:80` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_recovery_left := 0` |
| 919 | `scripts/slug.gd:86` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_ai_checked := 0` |
| 920 | `scripts/slug.gd:87` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _r106_ai_failed := 0` |
| 921 | `scripts/slug.gd:88` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var _slow_mult := 1.0` |
| 922 | `scripts/slug.gd:89` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _slow_t := 0.0` |
| 923 | `scripts/slug.gd:90` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _stun_t := 0.0     # S40-c／C1：眩晕剩余（秒，FIXED_DT 递减）。⛔ 进存档、⛔ 进 E1 指纹串` |
| 924 | `scripts/slug.gd:91` | H | 定义 | 名含非像素关键字 PHASE | 0.0 | 否 | `var _phase := 0.0` |
| 925 | `scripts/slug.gd:92` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _bob := 0.0` |
| 926 | `scripts/slug.gd:94` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _echo_t := 0.0   # F3/B 回响：镜像/突进周期计时（E6 固定步）` |
| 927 | `scripts/slug.gd:95` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _poison_t := 0.0` |
| 928 | `scripts/slug.gd:96` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _poison_dps := 0.0` |
| 929 | `scripts/slug.gd:97` | U | 定义 | 无几何关键字命中 | 0.0 | 是 | `var _poison_acc := 0.0` |
| 930 | `scripts/slug.gd:111` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 9.0 | 是 | `circle.radius = 9.0` |
| 931 | `scripts/slug.gd:117` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/12 | 是 | `_shadow.position = Vector2(0, 12)` |
| 932 | `scripts/slug.gd:248` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 0/-20 | 是 | `ic.position = Vector2(0, -20)` |
| 933 | `scripts/slug.gd:249` | D | 构造/调用 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 0.7/0.7 | 是 | `ic.scale = Vector2(0.7, 0.7)` |
| 934 | `scripts/slug.gd:387` | D | 表达式 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 1.0/6.0/0.04 | 是 | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| 935 | `scripts/slug.gd:442` | D | 表达式 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 1.0/6.0/0.04 | 是 | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| 936 | `scripts/slug.gd:571` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var healed := 0` |
| 937 | `scripts/slug.gd:779` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0.0 | 是 | `velocity = Vector2(signf(horizontal), 0.0) * speed + _knock` |
| 938 | `scripts/slug.gd:801` | U | 定义 | 无几何关键字命中 | 82.0 | 是 | `var keep := 82.0` |
| 939 | `scripts/slug.gd:807` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0.7 | 是 | `velocity = Vector2(dir.y, -dir.x) * speed * 0.7 + _knock` |
| 940 | `scripts/slug.gd:831` | C | 定义 | 名含几何关键字 DIST | 0.0 | 是 | `var audio_dist := 0.0` |
| 941 | `scripts/slug.gd:961` | C | 构造/调用 | 名含几何关键字 POS | 18.0/0/-4 | 是 | `var ash_pos := Vector2.from_angle(angle) * 18.0 + Vector2(0, -4)` |
| 942 | `scripts/slug.gd:965` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/-28/10/-16 | 是 | `draw_line(Vector2(-10, -28), Vector2(10, -16), Color(0.78, 0.95, 0.62), 2.0)` |
| 943 | `scripts/slug.gd:966` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 10/-28/-10/-16 | 是 | `draw_line(Vector2(10, -28), Vector2(-10, -16), Color(0.78, 0.95, 0.62), 2.0)` |
| 944 | `scripts/slug.gd:968` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -8/-30/16/14 | 是 | `draw_rect(Rect2(Vector2(-8, -30), Vector2(16, 14)), Color(0.78, 0.95, 0.62), false, 2.0)` |
| 945 | `scripts/slug.gd:971` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/10/-30/-6 | 是 | `draw_line(Vector2(-10 + i * 10, -30), Vector2(-6 + i * 10, -14), Color(0.55, 1.05, 0.55), 2.0)` |
| 946 | `scripts/slug.gd:974` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/-22/10/-22 | 是 | `draw_line(Vector2(-10, -22), Vector2(10, -22), Color(0.72, 0.9, 1.25), 2.0)` |
| 947 | `scripts/slug.gd:975` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-32/0/-12 | 是 | `draw_line(Vector2(0, -32), Vector2(0, -12), Color(0.72, 0.9, 1.25), 2.0)` |
| 948 | `scripts/slug.gd:978` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/8/-28/5 | 是 | `draw_line(Vector2(-10 + i * 8, -28 + i * 5), Vector2(-6 + i * 8, -20 + i * 5), Color(0.72, 0.9, 1.25), 1.5)` |
| 949 | `scripts/slug.gd:981` | U | 定义 | 无几何关键字命中 | 1.0/42 | 是 | `var progress := 1.0 - float(_signature_repair_left) / float(_cfg.get("repair_frames", 42))` |
| 950 | `scripts/slug.gd:982` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-22/10.0/0.5 | 是 | `draw_arc(Vector2(0, -22), 10.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 16, Color(1.0, 0.55, 0.2), 2.0)` |
| 951 | `scripts/slug.gd:984` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-22/4.0/1.0 | 是 | `draw_circle(Vector2(0, -22), 4.0, Color(1.0, 0.85, 0.25))` |
| 952 | `scripts/slug.gd:988` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-22/6.0/0.0 | 是 | `draw_arc(Vector2(0, -22), 6.0, 0.0, TAU, 12, mark, 1.5)` |
| 953 | `scripts/slug.gd:990` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-28/6/-22 | 是 | `draw_polyline(PackedVector2Array([Vector2(0, -28), Vector2(6, -22), Vector2(0, -16), Vector2(-6, -22), Vector2(0, -28)` |
| 954 | `scripts/slug.gd:992` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-22/6.0/0.4 | 是 | `draw_arc(Vector2(0, -22), 6.0, 0.4, PI - 0.4, 8, mark, 1.5)` |
| 955 | `scripts/slug.gd:994` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -6/-28/6/-16 | 是 | `draw_line(Vector2(-6, -28), Vector2(6, -16), mark, 1.5)` |
| 956 | `scripts/slug.gd:995` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 6/-28/-6/-16 | 是 | `draw_line(Vector2(6, -28), Vector2(-6, -16), mark, 1.5)` |
| 957 | `scripts/slug.gd:997` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -7/-22/7/-22 | 是 | `draw_line(Vector2(-7, -22), Vector2(7, -22), mark, 1.5)` |
| 958 | `scripts/slug.gd:998` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-29/0/-15 | 是 | `draw_line(Vector2(0, -29), Vector2(0, -15), mark, 1.5)` |
| 959 | `scripts/slug.gd:1000` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -6/-28/12/12 | 是 | `draw_rect(Rect2(Vector2(-6, -28), Vector2(12, 12)), mark, false, 1.5)` |
| 960 | `scripts/slug.gd:1002` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-29/6/-22 | 是 | `draw_polyline(PackedVector2Array([Vector2(0, -29), Vector2(6, -22), Vector2(0, -15), Vector2(-6, -22), Vector2(0, -29)` |
| 961 | `scripts/slug.gd:1108` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 0.8/1.0 | 否 | `sprite.scale = Vector2(0.8, 1.0)` |
| 962 | `scripts/slug.gd:1110` | A | 构造/调用 | 行写 sprite.* ⇒ 受 sprite.scale 支配 | 1.0/0.8 | 否 | `sprite.scale = Vector2(1.0, 0.8)` |
| 963 | `scripts/slug.gd:1138` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 50/0/100/0 | 是 | `_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(50, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "线段中心命中")` |
| 964 | `scripts/slug.gd:1139` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 50/20/100/0 | 是 | `_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 20), Vector2.ZERO, Vector2(100, 0), 7.0), "线段外侧不命中")` |
| 965 | `scripts/slug.gd:1140` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 100/0/100/0 | 是 | `_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(100, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "零长段端点命中")` |
| 966 | `scripts/slug.gd:1141` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 50/8/100/0 | 是 | `_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 8), Vector2.ZERO, Vector2(100, 0), 7.0), "胶囊边界外侧不命中")` |
| 967 | `scripts/slug.gd:1154` | U | 定义 | 无几何关键字命中 | 12 | 是 | `var declared := 12` |
| 968 | `scripts/slug.gd:1207` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/20/0 | 是 | `Game.main.spawn_slug("mini", global_position + Vector2(-10 + i * 20, 0))` |
| 969 | `scripts/slug.gd:1216` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | -10/0/10/0 | 是 | `for off in [Vector2(-10, 0), Vector2(10, 0)]:` |
| 970 | `scripts/toxic_cloud.gd:5` | C | 定义 | 名含几何关键字 RADIUS | 42.0 | 是 | `var radius := 42.0` |
| 971 | `scripts/toxic_cloud.gd:6` | U | 定义 | 无几何关键字命中 | 5.0 | 是 | `var life := 5.0` |
| 972 | `scripts/toxic_cloud.gd:7` | U | 定义 | 无几何关键字命中 | 0.8 | 是 | `var tick := 0.8` |
| 973 | `scripts/toxic_cloud.gd:9` | H | 定义 | 名含非像素关键字 MULT | 0.5 | 否 | `var slow_mult := 0.5     # friendly：区域内敌人减速系数` |
| 974 | `scripts/toxic_cloud.gd:10` | H | 定义 | 名含非像素关键字 DMG | 0.5 | 否 | `var dot_dmg := 0.5       # friendly：每次 tick 对敌人伤害` |
| 975 | `scripts/toxic_cloud.gd:15` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _t := 0.0` |
| 976 | `scripts/toxic_cloud.gd:16` | G | 定义 | 名含时间/帧关键字 _T | 0.0 | 否 | `var _tick_t := 0.0` |
| 977 | `scripts/toxic_cloud.gd:38` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 4/0 | 是 | `s.texture = Assets.at(Assets.T_BOOM, Rect2(Assets.BOOM_FRAME * 4, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 978 | `scripts/toxic_cloud.gd:39` | D | 构造/调用 | scale 赋值＝杠杆或实体自缩放（⛔ 按世界px 换算） | 0.28/0.28/0.8/0.12 | 是 | `s.scale = Vector2(0.28, 0.28) * (0.8 + i * 0.12)` |
| 979 | `scripts/toxic_cloud.gd:41` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 5.0/10.0 | 是 | `s.position = Vector2.from_angle(TAU * i / 5.0) * 10.0` |
| 980 | `scripts/toxic_cloud.gd:54` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 5.0/0.9/10.0/3.0 | 是 | `s.position = Vector2.from_angle(TAU * i / 5.0 + _t * 0.9) * (10.0 + sin(_t * 3.0 + i) * 3.0)` |
| 981 | `scripts/turret.gd:17` | H | 定义 | 名含非像素关键字 TIER | 0 | 否 | `var tier := 0` |
| 982 | `scripts/turret.gd:19` | H | 定义 | 名含非像素关键字 ANGLE | 0.0 | 否 | `var _orbit_angle := 0.0` |
| 983 | `scripts/turret.gd:20` | G | 定义 | 名含时间/帧关键字 _CD | 0.0 | 否 | `var _fire_cd := 0.0` |
| 984 | `scripts/turret.gd:22` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var _unit_index := 0` |
| 985 | `scripts/turret.gd:62` | C | 构造/调用 | 行给几何属性赋值/构造・单位由节点定 | 0/-10 | 是 | `var anchor: Vector2 = target.global_position + Vector2(0, -10)` |
| 986 | `scripts/turret.gd:66` | C | 几何赋值 | 行给几何属性赋值/构造・单位由节点定 | 22.0 | 是 | `sprites[i].global_position = anchor + Vector2.from_angle(ang) * 22.0` |
| 987 | `scripts/upgrade_panel.gd:68` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 210/280 | 是 | `card.custom_minimum_size = Vector2(210, 280)` |
| 988 | `scripts/upgrade_panel.gd:83` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 64/64 | 是 | `icon.custom_minimum_size = Vector2(64, 64)` |
| 989 | `scripts/upgrade_panel.gd:98` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 180/0 | 是 | `desc.custom_minimum_size = Vector2(180, 0)` |
| 990 | `scripts/upgrade_panel.gd:110` | E | 构造/调用 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 180/0 | 是 | `set_hint.custom_minimum_size = Vector2(180, 0)` |
| 991 | `scripts/upgrade_panel.gd:177` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 999 | 否 | `var best_left := 999` |
| 992 | `scripts/upgrade_panel.gd:201` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 0 | 否 | `var _shot_idx := 0   # 每次开面板独立编号，避免后开覆盖先开（A3 需要看第一次 2/3 状态）` |
| 993 | `scripts/upgrade_panel.gd:247` | E | 定义 | UI 文件・律五⛔覆盖 UI（独立尺度批另议） | 15 | 否 | `const REROLL_COST := 15` |
| 994 | `scripts/upgrades.gd:66` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 995 | `scripts/upgrades.gd:91` | H | 定义 | 名含非像素关键字 MULT | 1.0 | 否 | `var mult := 1.0` |
| 996 | `scripts/validate.gd:296` | H | 定义 | 名含非像素关键字 DAMAGE | 0.0 | 否 | `var damage_sum := 0.0` |
| 997 | `scripts/validate.gd:439` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 998 | `scripts/validate.gd:531` | H | 定义 | 名含非像素关键字 HP | 0.0 | 否 | `var prev_hp := 0.0` |
| 999 | `scripts/validate.gd:532` | C | 定义 | 名含几何关键字 SPEED | 0.0 | 是 | `var prev_speed := 0.0` |
| 1000 | `scripts/validate.gd:533` | H | 定义 | 名含非像素关键字 DMG | 0.0 | 否 | `var prev_dmg := 0.0` |
| 1001 | `scripts/validate.gd:568` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n_melee := 0` |
| 1002 | `scripts/validate.gd:823` | H | 定义 | 名含非像素关键字 TIER | 0 | 否 | `var tier1 := 0` |
| 1003 | `scripts/validate.gd:824` | H | 定义 | 名含非像素关键字 TIER | 0 | 否 | `var tier2 := 0` |
| 1004 | `scripts/validate.gd:825` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var exempt := 0` |
| 1005 | `scripts/validate.gd:826` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var miss := 0` |
| 1006 | `scripts/validate.gd:844` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var ghost := 0` |
| 1007 | `scripts/validate.gd:869` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 1008 | `scripts/validate.gd:883` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 1009 | `scripts/validate.gd:928` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var total := 0` |
| 1010 | `scripts/validate.gd:1134` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var ungated := 0` |
| 1011 | `scripts/validate.gd:1208` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var n := 0` |
| 1012 | `scripts/validate.gd:1335` | U | 定义 | 无几何关键字命中 | 0 | 是 | `var checked := 0` |
| 1013 | `scripts/validate.gd:1391` | H | 定义 | 名含非像素关键字 COST | 2 | 否 | `const LING_COST_MIN := 2	# V-03 基准区间下沿（裁-144 初稿标定）` |
| 1014 | `scripts/validate.gd:1392` | H | 定义 | 名含非像素关键字 COST | 14 | 否 | `const LING_COST_MAX := 14	# V-03 基准区间上沿` |

## 四、附表：其余命中的计数（⛔ 当已排除）

- 按带：A=9・B=11・C=252・D=11・E=117・F=25・G=125・H=125・U=339
- 按角色：几何赋值=74・定义=643・构造/调用=292・表达式=5
- E/F/G/H/U 带里若含真实世界 px 常数，本表**只会以「未定」出现**、⛔ 被算进「已排除」——全量 2580 行逐条仍在 v1 表 `8883f780`・两表行号可直接对。

## 五、本刀的边界与自我声明

- ⛔ 动 `project.godot`・⛔ 动任何 `.gd`・⛔ 动 `resources/**`・⛔ 实现 ③′／③・⛔ 二选一（作者裁）。
- ⛔ 跑引擎：以上全部 T 值/几何数是「常量读盘 ＋ Fraction 复算」，主角贴图像素位置引 `r269 run1` 既有实测。
- 未覆盖面：`addons/**`（PhantomCamera 等第三方）・`resources/**` 内素材的**真点数**（交付②・r271）・NPC/敌人逐件源尺寸（交付③・r272）。
- 新血账候选（待主理人复扫入册）：`data.gd` 38 条敌人 `scale` 里大量非整比值（0.6/0.95/1.15/1.5/2.4…）在 ③′ 下会让 T 变非整——**律五「全场同轴」与「敌人体型差异靠 scale 做」这两条不能同时全成立**（详见 r272 交回）。
- 新血账候选 2：**回退路径的格尺寸被当成了真图集真点数**——`assets.gd:223 HERO_CELL := 32` 属占位块（`:220`／`:257` 自证），真图集格是 `:258 HERO_ATLAS_CELL := 128`。凡从代码里读到 32 就断言「32 真点」的，都是**拿常量名当运行时路径**（同血账 52 家族・结构假设代替现扫）。
- ⚠ 换代落地时会撞既有断言：`game_main.gd:9932-9934` 把「在 `[24, ARENA*TILE-24]` 内」写成了探针判据・`:569-570` 已把抖屏 `12.0` 判给「裁-230 的 128 批」——两条都**归主理人裁口径**，我 ⛔ 自改断言。
- 🔴 硬阻塞（本表新增结论）：③′ 下相机可移动量只剩 **64×88 世界px**（场地 704×448 − 视野 640×360）・场地实质退化为 1.1 屏 ⇒ **甲 ×4／乙 ×2 必须先于 S47-B 样张定档**・⛔ 我裁。

## 六、复现

```
python _tools/sp46_quality/r270b_worldpx_census_v2.py
```
