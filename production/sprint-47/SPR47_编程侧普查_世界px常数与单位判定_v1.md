# SPR47-A・编程侧普查・世界 px 常数与单位判定（全量逐条・机生成）v1

- 生成件：`_tools/sp46_quality/r270_worldpx_census.py`・前缀 `CS|`・全量逐条机生成（⛔ 抽样代表全体）
- ×4 定义＝目标态主角 `scale 0.25→1.0`（`SPR47_设计实稿_世界尺度换代与真点同轴_v1.md:42`）・`TILE 16` ⛔ 动（:45）
- 单位判定＝规则判・**非权威判**・凡不确定一律 `需人判=是`・⛔ 编程侧自裁（本表 ⛔ 构成施工依据）
- 扫描面＝`scripts/*.gd`（39 件）＋ `scene/game.tscn` ＋ `tests/**` ＋ `project.godot`・⛔ `addons/**`／`_backup/**`／`_tools/**`
- 总命中行数＝**2580**・分类：未定=1741／世界px（候选）=276／UI 文案/数值=232／无量纲/数值=112／UI px=91／无量纲倍率=59／时间/帧=29／图集texel坐标=25／格数/世界px 混合=15

| # | 文件:行 | 单位判定 | 命中规则 | 现值 | ×4 后值 | 需人判 | 原行（截 120 字） |
|---|---|---|---|---|---|---|---|
| 1 | `scripts/ally.gd:7` | 时间/帧 | 名含时间关键字 LIFE | 30.0 | ⛔（按单位判定不适用） | 否 | `const LIFE := 30.0` |
| 2 | `scripts/ally.gd:8` | 无量纲/数值 | 名含非像素关键字 DMG | 2.0 | ⛔（按单位判定不适用） | 否 | `const CONTACT_DMG := 2.0` |
| 3 | `scripts/ally.gd:10` | 世界px（候选） | 名含几何关键字 SPEED | 85.0 | 340.0 | 否 | `var speed := 85.0` |
| 4 | `scripts/ally.gd:12` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _hit_cd := 0.0` |
| 5 | `scripts/ally.gd:13` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _bob := 0.0` |
| 6 | `scripts/ally.gd:23` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 7.0 | 28.0 | 是 | `circle.radius = 7.0` |
| 7 | `scripts/ally.gd:29` | 未定 | 无几何关键字命中 | 0.6, 1.0, 0.9, 0.95 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(0.6, 1.0, 0.9, 0.95)` |
| 8 | `scripts/ally.gd:37` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_hit_cd = maxf(0.0, _hit_cd - Game.FIXED_DT)` |
| 9 | `scripts/ally.gd:38` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _life <= 0.0:` |
| 10 | `scripts/ally.gd:40` | 未定 | 无几何关键字命中 | 0.0, 0.4 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(sprite, "modulate:a", 0.0, 0.4)` |
| 11 | `scripts/ally.gd:45` | 未定 | 无几何关键字命中 | 0.95, 3.0, 0.4, 0.55, 4.0 | ⛔（按单位判定不适用） | 是 | `sprite.modulate.a = 0.95 if _life > 3.0 else 0.4 + 0.55 * absf(sin(_life * 4.0))` |
| 12 | `scripts/ally.gd:46` | 未定 | 无几何关键字命中 | 6.0, 1.5, 1.0 | ⛔（按单位判定不适用） | 是 | `sprite.position.y = sin(_bob * 6.0) * 1.5 - 1.0` |
| 13 | `scripts/ally.gd:50` | 未定 | 无几何关键字命中 | 200.0 | ⛔（按单位判定不适用） | 是 | `velocity = velocity.move_toward(Vector2.ZERO, 200.0 * Game.FIXED_DT)` |
| 14 | `scripts/ally.gd:57` | 未定 | 无几何关键字命中 | 0.0, 14.0 | ⛔（按单位判定不适用） | 是 | `if _hit_cd <= 0.0 and global_position.distance_to(target.global_position) < 14.0:` |
| 15 | `scripts/ally.gd:59` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `_hit_cd = 0.6` |
| 16 | `scripts/answer_director.gd:7` | 时间/帧 | 名含时间关键字 BEAT | 5 | ⛔（按单位判定不适用） | 否 | `const ECHO_BEATS := 5` |
| 17 | `scripts/answer_director.gd:8` | 时间/帧 | 名含时间关键字 FRAME | 12 | ⛔（按单位判定不适用） | 否 | `const ECHO_BEAT_FRAMES := 12` |
| 18 | `scripts/answer_director.gd:9` | 时间/帧 | 名含时间关键字 FRAME | 36 | ⛔（按单位判定不适用） | 否 | `const GATE_FRAMES := 36` |
| 19 | `scripts/answer_director.gd:10` | 时间/帧 | 名含时间关键字 FRAME | 6 | ⛔（按单位判定不适用） | 否 | `const ACTIVE_FRAMES := 6` |
| 20 | `scripts/answer_director.gd:11` | 时间/帧 | 名含时间关键字 FRAME | 18 | ⛔（按单位判定不适用） | 否 | `const PUNISH_FRAMES := 18` |
| 21 | `scripts/answer_director.gd:12` | 时间/帧 | 名含时间关键字 FRAME | 150 | ⛔（按单位判定不适用） | 否 | `const WATCHDOG_FRAMES := 150` |
| 22 | `scripts/answer_director.gd:25` | UI 文案/数值 | UI 文件 answer_director.gd | 90.0 | ⛔（按单位判定不适用） | 否 | `var gate_range := 90.0` |
| 23 | `scripts/answer_director.gd:26` | UI 文案/数值 | UI 文件 answer_director.gd | 120.0 | ⛔（按单位判定不适用） | 否 | `var gate_arc := 120.0` |
| 24 | `scripts/answer_director.gd:27` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 2.0 | ⛔（按单位判定不适用） | 是 | `var gate_width := 2.0` |
| 25 | `scripts/answer_director.gd:43` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, 8 | ⛔（按单位判定不适用） | 是 | `page_area.position = Vector2(0, 8)` |
| 26 | `scripts/answer_director.gd:48` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 26.0 | ⛔（按单位判定不适用） | 是 | `circle.radius = 26.0` |
| 27 | `scripts/answer_director.gd:119` | UI 文案/数值 | UI 文件 answer_director.gd | 1.0, -4.0 | ⛔（按单位判定不适用） | 否 | `Game.sfx("secret", 1.0, -4.0)` |
| 28 | `scripts/answer_director.gd:131` | UI 文案/数值 | UI 文件 answer_director.gd | 0.0001 | ⛔（按单位判定不适用） | 否 | `if echo_direction.length_squared() <= 0.0001:` |
| 29 | `scripts/answer_director.gd:143` | UI 文案/数值 | UI 文件 answer_director.gd | 0.9, 0.05, -8.0 | ⛔（按单位判定不适用） | 否 | `Game.sfx("melee_sw", 0.9 + float(page_index) * 0.05, -8.0)` |
| 30 | `scripts/answer_director.gd:151` | UI 文案/数值 | UI 文件 answer_director.gd | 0.0001 | ⛔（按单位判定不适用） | 否 | `if face.length_squared() <= 0.0001:` |
| 31 | `scripts/answer_director.gd:153` | UI 文案/数值 | UI 文件 answer_director.gd | 28.0 | ⛔（按单位判定不适用） | 否 | `global_position = player.global_position - face * 28.0` |
| 32 | `scripts/answer_director.gd:155` | UI 文案/数值 | UI 文件 answer_director.gd | 90.0 | ⛔（按单位判定不适用） | 否 | `gate_range = 90.0` |
| 33 | `scripts/answer_director.gd:156` | UI 文案/数值 | UI 文件 answer_director.gd | 120.0 | ⛔（按单位判定不适用） | 否 | `gate_arc = 120.0` |
| 34 | `scripts/answer_director.gd:157` | UI 文案/数值 | UI 文件 answer_director.gd | 2.0 | ⛔（按单位判定不适用） | 否 | `gate_width = 2.0` |
| 35 | `scripts/answer_director.gd:184` | UI 文案/数值 | UI 文件 answer_director.gd | 0.5 | ⛔（按单位判定不适用） | 否 | `var in_arc := absf(angle_difference(face.angle(), to_player.angle())) <= deg_to_rad(gate_arc * 0.5)` |
| 36 | `scripts/answer_director.gd:210` | UI 文案/数值 | UI 文件 answer_director.gd | 1.2, -8.0 | ⛔（按单位判定不适用） | 否 | `Game.sfx("melee_hit", 1.2, -8.0)` |
| 37 | `scripts/answer_director.gd:231` | UI 文案/数值 | UI 文件 answer_director.gd | 1.0, 240.0 | ⛔（按单位判定不适用） | 否 | `var range_value := _number(echo_snapshot.get("range"), 1.0, 240.0)` |
| 38 | `scripts/answer_director.gd:232` | UI 文案/数值 | UI 文件 answer_director.gd | 1.0, 360.0 | ⛔（按单位判定不适用） | 否 | `var arc_value := _number(echo_snapshot.get("arc"), 1.0, 360.0)` |
| 39 | `scripts/answer_director.gd:233` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 1.0, 8.0 | ⛔（按单位判定不适用） | 是 | `var width_value := _number(echo_snapshot.get("width"), 1.0, 8.0)` |
| 40 | `scripts/answer_director.gd:243` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 1.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var alpha := _number(echo_snapshot.get("edge_alpha", 1.0), 0.0, 1.0)` |
| 41 | `scripts/answer_director.gd:320` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | -18, -24, 36, 48 | ⛔（按单位判定不适用） | 是 | `var rect := Rect2(Vector2(-18, -24), Vector2(36, 48))` |
| 42 | `scripts/answer_director.gd:321` | UI 文案/数值 | UI 文件 answer_director.gd | 0.92, 0.88, 0.76 | ⛔（按单位判定不适用） | 否 | `draw_rect(rect, Color(0.92, 0.88, 0.76), true)` |
| 43 | `scripts/answer_director.gd:322` | UI 文案/数值 | UI 文件 answer_director.gd | 0.32, 0.24, 0.42, 2.0 | ⛔（按单位判定不适用） | 否 | `draw_rect(rect, Color(0.32, 0.24, 0.42), false, 2.0)` |
| 44 | `scripts/answer_director.gd:324` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | -10, -14, 8, 10, -14, 8…（共 10 个数） | ⛔（按单位判定不适用） | 是 | `draw_line(Vector2(-10, -14 + i * 8), Vector2(10, -14 + i * 8), Color(0.45, 0.36, 0.52), 1.0)` |
| 45 | `scripts/answer_director.gd:325` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, 18, 3.0, 0.55, 0.32, 0.68 | ⛔（按单位判定不适用） | 是 | `draw_circle(Vector2(0, 18), 3.0, Color(0.55, 0.32, 0.68))` |
| 46 | `scripts/answer_director.gd:329` | UI 文案/数值 | UI 文件 answer_director.gd | 0.72, 0.52, 0.95 | ⛔（按单位判定不适用） | 否 | `var tint := Color(0.72, 0.52, 0.95)` |
| 47 | `scripts/answer_director.gd:333` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 0.5 | ⛔（按单位判定不适用） | 是 | `var half := deg_to_rad(gate_arc * 0.5)` |
| 48 | `scripts/answer_director.gd:335` | UI 文案/数值 | UI 文件 answer_director.gd | 18.0, 10.0 | ⛔（按单位判定不适用） | 否 | `var radius := 18.0 + float(i) * 10.0` |
| 49 | `scripts/answer_director.gd:336` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 0.18, 0.12 | ⛔（按单位判定不适用） | 是 | `var alpha := 0.18 + float(i) * 0.12` |
| 50 | `scripts/answer_director.gd:337` | UI 文案/数值 | UI 文件 answer_director.gd | 28, 1.5 | ⛔（按单位判定不适用） | 否 | `draw_arc(Vector2.ZERO, radius, center_angle - half, center_angle + half, 28, Color(tint.r, tint.g, tint.b, alpha), 1.5)` |
| 51 | `scripts/answer_director.gd:342` | UI 文案/数值 | UI 文件 answer_director.gd | 0.5, 2.0 | ⛔（按单位判定不适用） | 否 | `draw_polyline(local, Color(tint.r, tint.g, tint.b, 0.5), 2.0)` |
| 52 | `scripts/answer_director.gd:345` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 10, 0, 10, 0, 0.95, 0.86…（共 9 个数） | ⛔（按单位判定不适用） | 是 | `draw_line(player_pos - Vector2(10, 0), player_pos + Vector2(10, 0), Color(0.95, 0.86, 0.62, 0.7), 2.0)` |
| 53 | `scripts/answer_director.gd:346` | UI 文案/数值 | UI 文件 answer_director.gd | 16.0, 0.6, 0.6, 16, 0.95, 0.86…（共 9 个数） | ⛔（按单位判定不适用） | 否 | `draw_arc(player_pos, 16.0, center_angle - 0.6, center_angle + 0.6, 16, Color(0.95, 0.86, 0.62, 0.45), 1.5)` |
| 54 | `scripts/answer_director.gd:351` | UI 文案/数值 | UI 文件 answer_director.gd | -72.0, 0, 72.0 | ⛔（按单位判定不适用） | 否 | `var x := -72.0 if i == 0 else 72.0` |
| 55 | `scripts/answer_director.gd:352` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 30, -34, 60, 68 | ⛔（按单位判定不适用） | 是 | `var rect := Rect2(Vector2(x - 30, -34), Vector2(60, 68))` |
| 56 | `scripts/answer_director.gd:353` | UI 文案/数值 | UI 文件 answer_director.gd | 0.95, 0.82, 0.55, 0.38, 0.3, 0.48 | ⛔（按单位判定不适用） | 否 | `var edge := Color(0.95, 0.82, 0.55) if i == choice else Color(0.38, 0.3, 0.48)` |
| 57 | `scripts/answer_director.gd:354` | UI 文案/数值 | UI 文件 answer_director.gd | 0.12, 0.09, 0.16, 0.92 | ⛔（按单位判定不适用） | 否 | `draw_rect(rect, Color(0.12, 0.09, 0.16, 0.92), true)` |
| 58 | `scripts/answer_director.gd:355` | UI 文案/数值 | UI 文件 answer_director.gd | 3.0, 1.0 | ⛔（按单位判定不适用） | 否 | `draw_rect(rect, edge, false, 3.0 if i == choice else 1.0)` |
| 59 | `scripts/answer_director.gd:356` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | -2, 0, 18 | ⛔（按单位判定不适用） | 是 | `_text(Vector2(x, -2), "收下" if i == 0 else "合上", 18, edge)` |
| 60 | `scripts/answer_director.gd:357` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, 58, 14, 0.78, 0.72, 0.86 | ⛔（按单位判定不适用） | 是 | `_text(Vector2(0, 58), "← → 选择 · Enter 确认 · Esc 合上", 14, Color(0.78, 0.72, 0.86))` |
| 61 | `scripts/answer_director.gd:362` | UI 文案/数值 | UI 文件 answer_director.gd | -24.0, 24.0 | ⛔（按单位判定不适用） | 否 | `var x := -24.0 + float(i) * 24.0` |
| 62 | `scripts/answer_director.gd:363` | UI 文案/数值 | UI 文件 answer_director.gd | 0.92, 0.84, 0.62, 0.25, 0.22, 0.3 | ⛔（按单位判定不适用） | 否 | `var color := Color(0.92, 0.84, 0.62) if i < rules else Color(0.25, 0.22, 0.3)` |
| 63 | `scripts/answer_director.gd:364` | UI px | UI 文件 answer_director.gd・律五⛔覆盖 UI（独立尺度批另议） | 8, -52, 8, -52, 3.0 | ⛔（按单位判定不适用） | 是 | `draw_line(Vector2(x - 8, -52), Vector2(x + 8, -52), color, 3.0)` |
| 64 | `scripts/assets.gd:49` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 32 | ⛔（按单位判定不适用） | 是 | `const S_CELL := 32` |
| 65 | `scripts/assets.gd:50` | 无量纲/数值 | 名含非像素关键字 ROW | 0 | ⛔（按单位判定不适用） | 否 | `const S_ROW_RUSHER := 0` |
| 66 | `scripts/assets.gd:51` | 无量纲/数值 | 名含非像素关键字 ROW | 1 | ⛔（按单位判定不适用） | 否 | `const S_ROW_BRUTE := 1` |
| 67 | `scripts/assets.gd:52` | 无量纲/数值 | 名含非像素关键字 ROW | 2 | ⛔（按单位判定不适用） | 否 | `const S_ROW_SPIT := 2` |
| 68 | `scripts/assets.gd:53` | 无量纲/数值 | 名含非像素关键字 ROW | 3 | ⛔（按单位判定不适用） | 否 | `const S_ROW_ELITE := 3` |
| 69 | `scripts/assets.gd:54` | 无量纲/数值 | 名含非像素关键字 ROW | 4 | ⛔（按单位判定不适用） | 否 | `const S_ROW_BOMBER := 4` |
| 70 | `scripts/assets.gd:55` | 无量纲/数值 | 名含非像素关键字 ROW | 5 | ⛔（按单位判定不适用） | 否 | `const S_ROW_GIB := 5` |
| 71 | `scripts/assets.gd:59` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 0, 16, 16 | ⛔（按单位判定不适用） | 否 | `"clock": Rect2(0, 0, 16, 16),` |
| 72 | `scripts/assets.gd:60` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 16, 16, 16 | ⛔（按单位判定不适用） | 否 | `"face": Rect2(0, 16, 16, 16),` |
| 73 | `scripts/assets.gd:61` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 16, 16, 16, 16 | ⛔（按单位判定不适用） | 否 | `"dot": Rect2(16, 16, 16, 16),` |
| 74 | `scripts/assets.gd:62` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 32, 16, 16 | ⛔（按单位判定不适用） | 否 | `"boots": Rect2(0, 32, 16, 16),` |
| 75 | `scripts/assets.gd:63` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 16, 32, 16, 16 | ⛔（按单位判定不适用） | 否 | `"ears": Rect2(16, 32, 16, 16),` |
| 76 | `scripts/assets.gd:64` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 32, 32, 16, 16 | ⛔（按单位判定不适用） | 否 | `"diamond": Rect2(32, 32, 16, 16),` |
| 77 | `scripts/assets.gd:65` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 48, 16, 16 | ⛔（按单位判定不适用） | 否 | `"bunny": Rect2(0, 48, 16, 16),` |
| 78 | `scripts/assets.gd:66` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 16, 48, 16, 16 | ⛔（按单位判定不适用） | 否 | `"cards": Rect2(16, 48, 16, 16),` |
| 79 | `scripts/assets.gd:67` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 32, 48, 16, 16 | ⛔（按单位判定不适用） | 否 | `"chest": Rect2(32, 48, 16, 16),` |
| 80 | `scripts/assets.gd:68` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 64, 16, 16 | ⛔（按单位判定不适用） | 否 | `"bomb": Rect2(0, 64, 16, 16),` |
| 81 | `scripts/assets.gd:69` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 16, 64, 16, 16 | ⛔（按单位判定不适用） | 否 | `"book": Rect2(16, 64, 16, 16),` |
| 82 | `scripts/assets.gd:70` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 32, 64, 16, 16 | ⛔（按单位判定不适用） | 否 | `"gold": Rect2(32, 64, 16, 16),` |
| 83 | `scripts/assets.gd:72` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 16, 1, 48, 14 | ⛔（按单位判定不适用） | 否 | `const HP_BAR_RECT := Rect2(16, 1, 48, 14)` |
| 84 | `scripts/assets.gd:75` | 时间/帧 | 名含时间关键字 FRAME | 48 | ⛔（按单位判定不适用） | 否 | `const BOOM_FRAME := 48` |
| 85 | `scripts/assets.gd:78` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 80, 32, 16, 32, 80…（共 8 个数） | ⛔（按单位判定不适用） | 否 | `const DYN_CRATE := [Rect2(0, 80, 32, 16), Rect2(32, 80, 32, 16)]` |
| 86 | `scripts/assets.gd:79` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 0, 32, 16, 32, 0…（共 8 个数） | ⛔（按单位判定不适用） | 否 | `const DYN_ALARM := [Rect2(0, 0, 32, 16), Rect2(32, 0, 32, 16)]` |
| 87 | `scripts/assets.gd:80` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 64, 32, 16, 32, 64…（共 8 个数） | ⛔（按单位判定不适用） | 否 | `const DYN_SCREEN := [Rect2(0, 64, 32, 16), Rect2(32, 64, 32, 16)]` |
| 88 | `scripts/assets.gd:83` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0, 1, 1, 1, 2…（共 10 个数） | 0.0・0.0・4.0・4.0・4.0・8.0 | 是 | `const TILE_FLOORS := [Vector2i(0, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(0, 1), Vector2i(0, 2)]` |
| 89 | `scripts/assets.gd:85` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, 1 | 8.0・4.0 | 是 | `const TILE_HAZARD := Vector2i(2, 1)` |
| 90 | `scripts/assets.gd:86` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, 2 | 8.0・8.0 | 是 | `const TILE_CABLE := Vector2i(2, 2)` |
| 91 | `scripts/assets.gd:87` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, 3 | 8.0・12.0 | 是 | `const TILE_TRIM := Vector2i(2, 3)` |
| 92 | `scripts/assets.gd:88` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 3, 2 | 12.0・8.0 | 是 | `const TILE_WALL := Vector2i(3, 2)` |
| 93 | `scripts/assets.gd:89` | 无量纲/数值 | 名含非像素关键字 ID | 3, 0 | ⛔（按单位判定不适用） | 否 | `const TILE_VOID := Vector2i(3, 0)` |
| 94 | `scripts/assets.gd:92` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 2, 1, 12, 30 | ⛔（按单位判定不适用） | 否 | `const TURRET_FRAME_A := Rect2(2, 1, 12, 30)` |
| 95 | `scripts/assets.gd:93` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 50, 1, 12, 30 | ⛔（按单位判定不适用） | 否 | `const TURRET_FRAME_A2 := Rect2(50, 1, 12, 30)` |
| 96 | `scripts/assets.gd:94` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 34, 2, 12, 18 | ⛔（按单位判定不适用） | 否 | `const TURRET_SHOT_RECT := Rect2(34, 2, 12, 18)` |
| 97 | `scripts/assets.gd:223` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 32 | ⛔（按单位判定不适用） | 是 | `const HERO_CELL := 32` |
| 98 | `scripts/assets.gd:229` | 无量纲/数值 | 名含非像素关键字 COL | 4 | ⛔（按单位判定不适用） | 否 | `const HERO_COLS := 4` |
| 99 | `scripts/assets.gd:230` | 无量纲/数值 | 名含非像素关键字 ROW | 20 | ⛔（按单位判定不适用） | 否 | `const HERO_ROWS := 20` |
| 100 | `scripts/assets.gd:258` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 128 | ⛔（按单位判定不适用） | 是 | `const HERO_ATLAS_CELL := 128` |
| 101 | `scripts/assets.gd:309` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 1 | 0.0・4.0 | 是 | `"down": return Vector2i(0, 1)` |
| 102 | `scripts/assets.gd:310` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 1 | 4.0・4.0 | 是 | `"downright": return Vector2i(1, 1)` |
| 103 | `scripts/assets.gd:311` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 0 | 4.0・0.0 | 是 | `"right": return Vector2i(1, 0)` |
| 104 | `scripts/assets.gd:312` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, -1 | 4.0・-4.0 | 是 | `"upright": return Vector2i(1, -1)` |
| 105 | `scripts/assets.gd:313` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -1 | 0.0・-4.0 | 是 | `"up": return Vector2i(0, -1)` |
| 106 | `scripts/assets.gd:314` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 1 | 0.0・4.0 | 是 | `return Vector2i(0, 1)` |
| 107 | `scripts/assets.gd:321` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `0: return Vector2i(0, col)` |
| 108 | `scripts/assets.gd:322` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 0, -1, 0, 1 | 4.0・0.0・-4.0・0.0・4.0 | 是 | `1: return Vector2i(0, -1 if col == 0 else col - 1)` |
| 109 | `scripts/assets.gd:323` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, -2, 0 | 8.0・-8.0・0.0 | 是 | `2: return Vector2i(-2 + col, 0)` |
| 110 | `scripts/assets.gd:324` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 3, 0, 1, 2 | 12.0・0.0・4.0・8.0 | 是 | `3: return Vector2i(0, 1 + col * 2)` |
| 111 | `scripts/assets.gd:330` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1 | 4.0 | 是 | `img.fill_rect(Rect2i(ox, oy, HERO_CELL, 1), HERO_EDGE)` |
| 112 | `scripts/assets.gd:331` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 1 | 4.0・4.0 | 是 | `img.fill_rect(Rect2i(ox, oy + HERO_CELL - 1, HERO_CELL, 1), HERO_EDGE)` |
| 113 | `scripts/assets.gd:332` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1 | 4.0 | 是 | `img.fill_rect(Rect2i(ox, oy, 1, HERO_CELL), HERO_EDGE)` |
| 114 | `scripts/assets.gd:333` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 1 | 4.0・4.0 | 是 | `img.fill_rect(Rect2i(ox + HERO_CELL - 1, oy, 1, HERO_CELL), HERO_EDGE)` |
| 115 | `scripts/assets.gd:384` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `var fps := 3.0` |
| 116 | `scripts/assets.gd:387` | 未定 | 无几何关键字命中 | 12.0 | ⛔（按单位判定不适用） | 是 | `fps = 12.0` |
| 117 | `scripts/assets.gd:389` | 未定 | 无几何关键字命中 | 12.0 | ⛔（按单位判定不适用） | 是 | `fps = 12.0` |
| 118 | `scripts/assets.gd:392` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `fps = 6.0` |
| 119 | `scripts/assets.gd:407` | 未定 | 无几何关键字命中 | 0, 1, 2, 8.0 | ⛔（按单位判定不适用） | 是 | `_add_anim(f, T_SLUG, "walk", [slug_rect(0, row), slug_rect(1, row), slug_rect(2, row)], 8.0, true)` |
| 120 | `scripts/assets.gd:408` | 未定 | 无几何关键字命中 | 0, 1, 2, 10.0 | ⛔（按单位判定不适用） | 是 | `_add_anim(f, T_SLUG, "die", [slug_rect(0, S_ROW_GIB), slug_rect(1, S_ROW_GIB), slug_rect(2, S_ROW_GIB)], 10.0, false)` |
| 121 | `scripts/assets.gd:421` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 32, 32, 32, 32, 32…（共 13 个数） | ⛔（按单位判定不适用） | 否 | `Rect2(0, row * 32, 32, 32), Rect2(32, row * 32, 32, 32), Rect2(64, row * 32, 32, 32)], 9.0, true)` |
| 122 | `scripts/assets.gd:423` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 5, 32, 32, 32, 32…（共 16 个数） | ⛔（按单位判定不适用） | 否 | `Rect2(0, 5 * 32, 32, 32), Rect2(32, 5 * 32, 32, 32), Rect2(64, 5 * 32, 32, 32)], 10.0, false)` |
| 123 | `scripts/assets.gd:445` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 0, 0, 0, 20.0 | ⛔（按单位判定不适用） | 否 | `_add_anim(f, T_BOOM, "spark", [Rect2(0, 0, BOOM_FRAME, BOOM_FRAME), Rect2(BOOM_FRAME, 0, BOOM_FRAME, BOOM_FRAME)], 20.0,` |
| 124 | `scripts/assets.gd:447` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 2, 0 | ⛔（按单位判定不适用） | 否 | `Rect2(BOOM_FRAME * 2, 0, BOOM_FRAME, BOOM_FRAME),` |
| 125 | `scripts/assets.gd:448` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 3, 0 | ⛔（按单位判定不适用） | 否 | `Rect2(BOOM_FRAME * 3, 0, BOOM_FRAME, BOOM_FRAME),` |
| 126 | `scripts/assets.gd:449` | 图集texel坐标 | assets.gd 的 Rect2 帧区 | 4, 0 | ⛔（按单位判定不适用） | 否 | `Rect2(BOOM_FRAME * 4, 0, BOOM_FRAME, BOOM_FRAME),` |
| 127 | `scripts/assets.gd:450` | 未定 | 无几何关键字命中 | 14.0 | ⛔（按单位判定不适用） | 是 | `], 14.0, false)` |
| 128 | `scripts/assets.gd:460` | 未定 | 无几何关键字命中 | 5.0 | ⛔（按单位判定不适用） | 是 | `_add_anim(f, T_TURRET, "hover", [TURRET_FRAME_A, TURRET_FRAME_A2], 5.0, true)` |
| 129 | `scripts/assets.gd:474` | 未定 | 无几何关键字命中 | 0, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `_add_anim(f, T_DYN, "blink", [DYN_ALARM[0], DYN_ALARM[1]], 2.0, true)` |
| 130 | `scripts/assets.gd:484` | 未定 | 无几何关键字命中 | 0, 1, 3.0 | ⛔（按单位判定不适用） | 是 | `_add_anim(f, T_DYN, "flicker", [DYN_SCREEN[0], DYN_SCREEN[1]], 3.0, true)` |
| 131 | `scripts/attack_tell.gd:4` | 无量纲/数值 | 名含非像素关键字 ID | 2.0 | ⛔（按单位判定不适用） | 否 | `const LINE_WIDTH := 2.0` |
| 132 | `scripts/attack_tell.gd:5` | 无量纲/数值 | 名含非像素关键字 ALPHA | 0.18 | ⛔（按单位判定不适用） | 否 | `const FILL_ALPHA := 0.18` |
| 133 | `scripts/attack_tell.gd:6` | 未定 | 无几何关键字命中 | 35 | ⛔（按单位判定不适用） | 是 | `const DRAW_Z := 35` |
| 134 | `scripts/attack_tell.gd:8` | 未定 | 无几何关键字命中 | 1.0, 0.20, 0.16, 1.0 | ⛔（按单位判定不适用） | 是 | `const EDGE_RED := Color(1.0, 0.20, 0.16, 1.0)` |
| 135 | `scripts/attack_tell.gd:9` | 未定 | 无几何关键字命中 | 1.0, 1.0, 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `const EDGE_WHITE := Color(1.0, 1.0, 1.0, 1.0)` |
| 136 | `scripts/attack_tell.gd:10` | 未定 | 无几何关键字命中 | 1.0, 0.72, 0.25, 1.0 | ⛔（按单位判定不适用） | 是 | `const EDGE_AMBER := Color(1.0, 0.72, 0.25, 1.0)` |
| 137 | `scripts/attack_tell.gd:11` | 未定 | 无几何关键字命中 | 1.0, 0.86, 0.20, 1.0 | ⛔（按单位判定不适用） | 是 | `const EDGE_YELLOW := Color(1.0, 0.86, 0.20, 1.0)` |
| 138 | `scripts/attack_tell.gd:24` | 世界px（候选） | 名含几何关键字 RANGE | 0.0 | 0.0 | 否 | `var _range := 0.0` |
| 139 | `scripts/attack_tell.gd:25` | 无量纲/数值 | 名含非像素关键字 ID | 2.0 | ⛔（按单位判定不适用） | 否 | `var _width := 2.0` |
| 140 | `scripts/attack_tell.gd:26` | 世界px（候选） | 名含几何关键字 ARC | 0.0 | 0.0 | 否 | `var _arc := 0.0` |
| 141 | `scripts/attack_tell.gd:27` | 世界px（候选） | 名含几何关键字 RADIUS | 0.0 | 0.0 | 否 | `var _radius := 0.0` |
| 142 | `scripts/attack_tell.gd:30` | 无量纲/数值 | 名含非像素关键字 DEG | 90.0 | ⛔（按单位判定不适用） | 否 | `var _gap_deg := 90.0` |
| 143 | `scripts/attack_tell.gd:49` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `if not VALID_SHAPES.has(next_shape) or direction.length_squared() <= 0.0001:` |
| 144 | `scripts/attack_tell.gd:63` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_range = float(row.get("range", 0.0))` |
| 145 | `scripts/attack_tell.gd:65` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_arc = float(row.get("arc", 0.0))` |
| 146 | `scripts/attack_tell.gd:66` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_radius = float(row.get("radius", 0.0))` |
| 147 | `scripts/attack_tell.gd:67` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `_gap_deg = float(row.get("gap_deg", 90.0))` |
| 148 | `scripts/attack_tell.gd:89` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `if not _ended and direction.length_squared() > 0.0001:` |
| 149 | `scripts/attack_tell.gd:144` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_range = 0.0` |
| 150 | `scripts/attack_tell.gd:146` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_arc = 0.0` |
| 151 | `scripts/attack_tell.gd:147` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_radius = 0.0` |
| 152 | `scripts/attack_tell.gd:148` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `_gap_deg = 90.0` |
| 153 | `scripts/attack_tell.gd:179` | 无量纲/数值 | 名含非像素关键字 ALPHA | 1.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 否 | `var alpha := clampf(float(_attack.get("edge_alpha", 1.0)), 0.0, 1.0)` |
| 154 | `scripts/attack_tell.gd:215` | 未定 | 无几何关键字命中 | 8.0, 6.0 | ⛔（按单位判定不适用） | 是 | `func _dashed_line(from: Vector2, to: Vector2, color: Color, dash := 8.0, gap := 6.0) -> void:` |
| 155 | `scripts/attack_tell.gd:218` | 未定 | 无几何关键字命中 | 0.001 | ⛔（按单位判定不适用） | 是 | `if length <= 0.001:` |
| 156 | `scripts/attack_tell.gd:221` | 世界px（候选） | 名含几何关键字 DIST | 0.0 | 0.0 | 否 | `var distance := 0.0` |
| 157 | `scripts/attack_tell.gd:228` | 未定 | 无几何关键字命中 | 7.0, 5.0 | ⛔（按单位判定不适用） | 是 | `func _dashed_path(points: PackedVector2Array, color: Color, dash := 7.0, gap := 5.0) -> void:` |
| 158 | `scripts/attack_tell.gd:233` | 未定 | 无几何关键字命中 | 7.0 | ⛔（按单位判定不适用） | 是 | `func _arrow(from: Vector2, to: Vector2, color: Color, size := 7.0) -> void:` |
| 159 | `scripts/attack_tell.gd:235` | 未定 | 无几何关键字命中 | 0.001 | ⛔（按单位判定不适用） | 是 | `if direction.length_squared() <= 0.001:` |
| 160 | `scripts/attack_tell.gd:239` | 无量纲/数值 | 名含非像素关键字 ID | 0.5 | ⛔（按单位判定不适用） | 否 | `var side := direction.orthogonal() * size * 0.5` |
| 161 | `scripts/attack_tell.gd:246` | 无量纲/数值 | 名含非像素关键字 ID | 0.5 | ⛔（按单位判定不适用） | 否 | `var side := _direction.orthogonal() * _width * 0.5` |
| 162 | `scripts/attack_tell.gd:250` | 未定 | 无几何关键字命中 | 8.0, 8.0, 5.0, 9.0 | ⛔（按单位判定不适用） | 是 | `_dashed_line(_origin + _direction * 8.0, end - _direction * 8.0, edge, 5.0, 9.0)` |
| 163 | `scripts/attack_tell.gd:251` | 未定 | 无几何关键字命中 | 0.62, 0.78, 9.0 | ⛔（按单位判定不适用） | 是 | `_arrow(_origin + _direction * _range * 0.62, _origin + _direction * _range * 0.78, edge, 9.0)` |
| 164 | `scripts/attack_tell.gd:256` | 世界px（候选） | 名含几何关键字 ARC | 0.5 | 2.0 | 否 | `var half_arc := deg_to_rad(_arc * 0.5)` |
| 165 | `scripts/attack_tell.gd:258` | 未定 | 无几何关键字命中 | 359.9 | ⛔（按单位判定不适用） | 是 | `if _arc >= 359.9:` |
| 166 | `scripts/attack_tell.gd:259` | 未定 | 无几何关键字命中 | 0.0, 48 | ⛔（按单位判定不适用） | 是 | `points = _arc_points(_range, 0.0, TAU, 48)` |
| 167 | `scripts/attack_tell.gd:262` | 未定 | 无几何关键字命中 | 2.0, 36 | ⛔（按单位判定不适用） | 是 | `points.append_array(_arc_points(_range, center_angle - half_arc, half_arc * 2.0, 36))` |
| 168 | `scripts/attack_tell.gd:264` | 未定 | 无几何关键字命中 | 359.9 | ⛔（按单位判定不适用） | 是 | `if _arc >= 359.9:` |
| 169 | `scripts/attack_tell.gd:265` | 未定 | 无几何关键字命中 | 0.0, 48 | ⛔（按单位判定不适用） | 是 | `_dashed_path(_arc_points(_range, 0.0, TAU, 48), edge)` |
| 170 | `scripts/attack_tell.gd:267` | 无量纲/数值 | 名含非像素关键字 ANGLE | 4.0 | ⛔（按单位判定不适用） | 否 | `var angle := float(i) * TAU / 4.0` |
| 171 | `scripts/attack_tell.gd:268` | 未定 | 无几何关键字命中 | 0.68, 0.84 | ⛔（按单位判定不适用） | 是 | `_arrow(_origin + Vector2.from_angle(angle) * _range * 0.68, _origin + Vector2.from_angle(angle) * _range * 0.84, edge)` |
| 172 | `scripts/attack_tell.gd:270` | 未定 | 无几何关键字命中 | 2.0, 36 | ⛔（按单位判定不适用） | 是 | `_dashed_path(_arc_points(_range, center_angle - half_arc, half_arc * 2.0, 36), edge)` |
| 173 | `scripts/attack_tell.gd:274` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.66, 0.66 | ⛔（按单位判定不适用） | 否 | `var angle := center_angle - half_arc * 0.66 + half_arc * 0.66 * float(i)` |
| 174 | `scripts/attack_tell.gd:275` | 未定 | 无几何关键字命中 | 0.58, 0.76 | ⛔（按单位判定不适用） | 是 | `_arrow(_origin + Vector2.from_angle(angle) * _range * 0.58, _origin + Vector2.from_angle(angle) * _range * 0.76, edge)` |
| 175 | `scripts/attack_tell.gd:277` | 未定 | 无几何关键字命中 | 0.90, 0.0, 48 | ⛔（按单位判定不适用） | 是 | `draw_arc(_origin, _range * 0.90, 0.0, TAU, 48, _edge_with_alpha(EDGE_WHITE), LINE_WIDTH, false)` |
| 176 | `scripts/attack_tell.gd:278` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -7, 7, 0, 0, 7…（共 8 个数） | 0.0・-28.0・28.0・0.0・0.0・28.0 | 是 | `var diamond := PackedVector2Array([_origin + Vector2(0, -7), _origin + Vector2(7, 0), _origin + Vector2(0, 7), _origin +` |
| 177 | `scripts/attack_tell.gd:284` | 无量纲/数值 | 名含非像素关键字 ANGLE | 4.0, 0.25 | ⛔（按单位判定不适用） | 否 | `var angle := float(i) * TAU / 4.0 + PI * 0.25` |
| 178 | `scripts/attack_tell.gd:286` | 未定 | 无几何关键字命中 | 10.0, 10.0, 6.0 | ⛔（按单位判定不适用） | 是 | `_dashed_line(_origin + direction * 10.0, _origin + direction * _range, edge, 10.0, 6.0)` |
| 179 | `scripts/attack_tell.gd:287` | 未定 | 无几何关键字命中 | 0.55, 0.78, 8.0 | ⛔（按单位判定不适用） | 是 | `_arrow(_origin + direction * _range * 0.55, _origin + direction * _range * 0.78, edge, 8.0)` |
| 180 | `scripts/attack_tell.gd:288` | 未定 | 无几何关键字命中 | 0.0, 48 | ⛔（按单位判定不适用） | 是 | `draw_arc(_origin, _range, 0.0, TAU, 48, edge, LINE_WIDTH, false)` |
| 181 | `scripts/attack_tell.gd:293` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `var start := gap_center_angle() + gap * 0.5` |
| 182 | `scripts/attack_tell.gd:302` | 未定 | 无几何关键字命中 | 5.0, 7.0 | ⛔（按单位判定不适用） | 是 | `_dashed_path(inner, edge, 5.0, 7.0)` |
| 183 | `scripts/attack_tell.gd:305` | 未定 | 无几何关键字命中 | 0.16 | ⛔（按单位判定不适用） | 是 | `var cross := _radius * 0.16` |
| 184 | `scripts/attack_tell.gd:311` | 未定 | 无几何关键字命中 | 0.0, 48 | ⛔（按单位判定不适用） | 是 | `var circle := _arc_points(_radius, 0.0, TAU, 48)` |
| 185 | `scripts/attack_tell.gd:313` | 未定 | 无几何关键字命中 | 6.0, 6.0 | ⛔（按单位判定不适用） | 是 | `_dashed_path(circle, edge, 6.0, 6.0)` |
| 186 | `scripts/attack_tell.gd:314` | 未定 | 无几何关键字命中 | 0.42 | ⛔（按单位判定不适用） | 是 | `var cross := _radius * 0.42` |
| 187 | `scripts/attack_tell.gd:315` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `draw_line(_origin - Vector2(cross, 0), _origin + Vector2(cross, 0), edge, LINE_WIDTH, false)` |
| 188 | `scripts/attack_tell.gd:316` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `draw_line(_origin - Vector2(0, cross), _origin + Vector2(0, cross), edge, LINE_WIDTH, false)` |
| 189 | `scripts/attack_tell.gd:317` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 12.0 | 0.0・48.0 | 是 | `var shadow := _origin + Vector2(0, -_radius - 12.0)` |
| 190 | `scripts/attack_tell.gd:318` | 未定 | 无几何关键字命中 | 0.32, 0.0, 32 | ⛔（按单位判定不适用） | 是 | `draw_arc(shadow, _radius * 0.32, 0.0, TAU, 32, edge, LINE_WIDTH, false)` |
| 191 | `scripts/attack_tell.gd:319` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0.32, 0, 4.0, 5.0 | 0.0・1.28・0.0・16.0・20.0 | 是 | `_dashed_line(shadow + Vector2(0, _radius * 0.32), _origin - Vector2(0, _radius), edge, 4.0, 5.0)` |
| 192 | `scripts/attack_tell.gd:321` | 无量纲/数值 | 名含非像素关键字 ANGLE | 4.0, 0.25 | ⛔（按单位判定不适用） | 否 | `var angle := float(i) * TAU / 4.0 + PI * 0.25` |
| 193 | `scripts/attack_tell.gd:323` | 未定 | 无几何关键字命中 | 0.82 | ⛔（按单位判定不适用） | 是 | `draw_line(_origin + direction * _radius * 0.82, _origin + direction * _radius, edge, LINE_WIDTH, false)` |
| 194 | `scripts/attack_tell.gd:333` | 未定 | 无几何关键字命中 | 0.001 | ⛔（按单位判定不适用） | 是 | `if direction.length_squared() <= 0.001:` |
| 195 | `scripts/attack_tell.gd:336` | 无量纲/数值 | 名含非像素关键字 ID | 0.5 | ⛔（按单位判定不适用） | 否 | `var side := direction.orthogonal() * _width * 0.5` |
| 196 | `scripts/attack_tell.gd:338` | 无量纲/数值 | 名含非像素关键字 ID | 0.5 | ⛔（按单位判定不适用） | 否 | `var middle := (from + to) * 0.5` |
| 197 | `scripts/attack_tell.gd:339` | 未定 | 无几何关键字命中 | 7.0, 7.0, 7.0 | ⛔（按单位判定不适用） | 是 | `_arrow(middle - direction * 7.0, middle + direction * 7.0, edge, 7.0)` |
| 198 | `scripts/attack_tell.gd:340` | 未定 | 无几何关键字命中 | 8.0, 7.0 | ⛔（按单位判定不适用） | 是 | `_dashed_path(_path, edge, 8.0, 7.0)` |
| 199 | `scripts/bomb.gd:5` | 世界px（候选） | 名含几何关键字 RADIUS | 46.0 | 184.0 | 否 | `var radius := 46.0` |
| 200 | `scripts/bomb.gd:6` | 无量纲/数值 | 名含非像素关键字 DMG | 6.0 | ⛔（按单位判定不适用） | 否 | `var dmg := 6.0` |
| 201 | `scripts/bomb.gd:9` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `var _fuse := 0.5` |
| 202 | `scripts/bomb.gd:34` | 未定 | 无几何关键字命中 | 0.65, -10.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("reload", 0.65, -10.0)` |
| 203 | `scripts/bomb.gd:36` | 未定 | 无几何关键字命中 | 0.6, 0.6, 0.6, 0.0, 0.25 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_sprite, "modulate", Color(0.6, 0.6, 0.6, 0.0), 0.25)` |
| 204 | `scripts/bomb.gd:47` | 未定 | 无几何关键字命中 | 260.0, 0.25, 0.6 | ⛔（按单位判定不适用） | 是 | `var dur := clampf(from.distance_to(to) / 260.0, 0.25, 0.6)` |
| 205 | `scripts/bomb.gd:48` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_method(_arc_step.bind(from, to), 0.0, 1.0, dur)` |
| 206 | `scripts/bomb.gd:54` | 未定 | 无几何关键字命中 | 26.0 | ⛔（按单位判定不适用） | 是 | `_sprite.position.y = -sin(t * PI) * 26.0` |
| 207 | `scripts/bomb.gd:55` | 未定 | 无几何关键字命中 | 0.2 | ⛔（按单位判定不适用） | 是 | `_sprite.rotation += 0.2` |
| 208 | `scripts/bomb.gd:61` | 未定 | 无几何关键字命中 | 2.5, 0.8, 0.8, 8.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_sprite, "modulate", Color(2.5, 0.8, 0.8), _fuse / 8.0)` |
| 209 | `scripts/bomb.gd:62` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_sprite, "modulate", Color.WHITE, _fuse / 8.0)` |
| 210 | `scripts/boss.gd:10` | 时间/帧 | 名含时间关键字 INTERVAL | 3.0 | ⛔（按单位判定不适用） | 否 | `const BOSS_SKILL_INTERVAL := 3.0` |
| 211 | `scripts/boss.gd:11` | 未定 | 无几何关键字命中 | 1.6 | ⛔（按单位判定不适用） | 是 | `const INTRO_DUR := 1.6` |
| 212 | `scripts/boss.gd:12` | 世界px（候选） | 名含几何关键字 RADIUS | 64.0 | 256.0 | 否 | `const SHIELD_RADIUS := 64.0` |
| 213 | `scripts/boss.gd:13` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `const DYING_DUR := 1.2` |
| 214 | `scripts/boss.gd:14` | 时间/帧 | 名含时间关键字 FRAME | 60 | ⛔（按单位判定不适用） | 否 | `const CORE_EXPOSURE_FRAMES := 60` |
| 215 | `scripts/boss.gd:15` | 未定 | 无几何关键字命中 | 3 | ⛔（按单位判定不适用） | 是 | `const BREAK_THRESHOLD := 3` |
| 216 | `scripts/boss.gd:18` | 时间/帧 | 名含时间关键字 INTERVAL | 3.0 | ⛔（按单位判定不适用） | 否 | `var skill_interval := 3.0` |
| 217 | `scripts/boss.gd:24` | 无量纲/数值 | 名含非像素关键字 HP | 320.0 | ⛔（按单位判定不适用） | 否 | `var max_hp := 320.0` |
| 218 | `scripts/boss.gd:25` | 无量纲/数值 | 名含非像素关键字 HP | 320.0 | ⛔（按单位判定不适用） | 否 | `var hp := 320.0` |
| 219 | `scripts/boss.gd:34` | 世界px（候选） | 名含几何关键字 SPEED | 42.0 | 168.0 | 否 | `var speed := 42.0` |
| 220 | `scripts/boss.gd:42` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var boss_cd_accum := 0.0` |
| 221 | `scripts/boss.gd:43` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var phase_t := 0.0` |
| 222 | `scripts/boss.gd:44` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var phase_dot_accum := 0.0` |
| 223 | `scripts/boss.gd:45` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _strafe_t := 0.0` |
| 224 | `scripts/boss.gd:47` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _dying_t := 0.0` |
| 225 | `scripts/boss.gd:48` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.0 | ⛔（按单位判定不适用） | 否 | `var _intro_shards_angle := 0.0` |
| 226 | `scripts/boss.gd:82` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _hit_cd := 0.0` |
| 227 | `scripts/boss.gd:83` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _hit_flash := 0.0` |
| 228 | `scripts/boss.gd:87` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _slow_mult := 1.0` |
| 229 | `scripts/boss.gd:88` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _slow_t := 0.0` |
| 230 | `scripts/boss.gd:106` | 未定 | 无几何关键字命中 | 320.0, 1.0, 4, 0.12 | ⛔（按单位判定不适用） | 是 | `max_hp = 320.0 * (1.0 + (floor_num - 4) * 0.12) * Game.main.abyss_hp_mult` |
| 231 | `scripts/boss.gd:121` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 16.0 | 64.0 | 是 | `circle.radius = 16.0` |
| 232 | `scripts/boss.gd:133` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 3.0, 34.0 | 12.0・136.0 | 是 | `s.position = Vector2.from_angle(TAU * float(k) / 3.0) * 34.0` |
| 233 | `scripts/boss.gd:137` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 2, 2 | ⛔（按单位判定不适用） | 是 | `scale = Vector2(2, 2)` |
| 234 | `scripts/boss.gd:139` | 未定 | 无几何关键字命中 | 1.0, -2.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_intro", 1.0, -2.0)` |
| 235 | `scripts/boss.gd:150` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `_intro_shards_angle += 1.5 * Game.FIXED_DT` |
| 236 | `scripts/boss.gd:153` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 3.0, 34.0 | 12.0・136.0 | 是 | `s.position = Vector2.from_angle(_intro_shards_angle + TAU * float(k) / 3.0) * 34.0` |
| 237 | `scripts/boss.gd:162` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_hit_cd = maxf(0.0, _hit_cd - dt)` |
| 238 | `scripts/boss.gd:163` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_slow_t = maxf(0.0, _slow_t - dt)` |
| 239 | `scripts/boss.gd:164` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _slow_t <= 0.0:` |
| 240 | `scripts/boss.gd:165` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_slow_mult = 1.0` |
| 241 | `scripts/boss.gd:166` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _hit_flash > 0.0:` |
| 242 | `scripts/boss.gd:167` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_hit_flash = maxf(0.0, _hit_flash - dt)` |
| 243 | `scripts/boss.gd:168` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _hit_flash <= 0.0 and core != null:` |
| 244 | `scripts/boss.gd:171` | 未定 | 无几何关键字命中 | 1.2, 1.8, 2.2 | ⛔（按单位判定不适用） | 是 | `core.modulate = Color(1.2, 1.8, 2.2)` |
| 245 | `scripts/boss.gd:193` | 未定 | 无几何关键字命中 | 0.66 | ⛔（按单位判定不适用） | 是 | `if st == St.ACTIVE and hp <= 0.66 * max_hp:` |
| 246 | `scripts/boss.gd:195` | 未定 | 无几何关键字命中 | 0.33 | ⛔（按单位判定不适用） | 是 | `elif st == St.PHASE_2 and hp <= 0.33 * max_hp:` |
| 247 | `scripts/boss.gd:213` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _strafe_t <= 0.0:` |
| 248 | `scripts/boss.gd:214` | 未定 | 无几何关键字命中 | 2.5 | ⛔（按单位判定不适用） | 是 | `_strafe_t = 2.5` |
| 249 | `scripts/boss.gd:216` | 未定 | 无几何关键字命中 | 0.45 | ⛔（按单位判定不适用） | 是 | `velocity = (dir + _strafe_dir * 0.45).normalized() * speed * _slow_mult` |
| 250 | `scripts/boss.gd:218` | 未定 | 无几何关键字命中 | 0.0, 22.0 | ⛔（按单位判定不适用） | 是 | `if action_state in ["IDLE", "RECOVERY"] and _hit_cd <= 0.0 and dist < 22.0 and not player.dead:` |
| 251 | `scripts/boss.gd:220` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `_hit_cd = 0.8` |
| 252 | `scripts/boss.gd:310` | 未定 | 无几何关键字命中 | 220.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_enemy_bullet_from(global_position, _warden_locked_direction, 220.0, float(row["damage"]),` |
| 253 | `scripts/boss.gd:311` | 未定 | 无几何关键字命中 | 0.8, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `Color(0.8, 0.45, 1.0), String(row["id"]), self)` |
| 254 | `scripts/boss.gd:316` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `var spread := deg_to_rad(float(row.get("arc", 60.0)))` |
| 255 | `scripts/boss.gd:318` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.5, 2.0 | ⛔（按单位判定不适用） | 否 | `var angle := base - spread * 0.5 + spread * float(i) / 2.0` |
| 256 | `scripts/boss.gd:319` | 未定 | 无几何关键字命中 | 210.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_enemy_bullet_from(global_position, Vector2.from_angle(angle), 210.0, float(row["damage"]),` |
| 257 | `scripts/boss.gd:320` | 未定 | 无几何关键字命中 | 0.8, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `Color(0.8, 0.45, 1.0), String(row["id"]), self)` |
| 258 | `scripts/boss.gd:325` | 无量纲/数值 | 名含非像素关键字 ANGLE | 8.0 | ⛔（按单位判定不适用） | 否 | `var angle := float(i) * TAU / 8.0` |
| 259 | `scripts/boss.gd:326` | 未定 | 无几何关键字命中 | 190.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_enemy_bullet_from(global_position, Vector2.from_angle(angle), 190.0, float(row["damage"]),` |
| 260 | `scripts/boss.gd:327` | 未定 | 无几何关键字命中 | 0.8, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `Color(0.8, 0.45, 1.0), String(row["id"]), self)` |
| 261 | `scripts/boss.gd:337` | 未定 | 无几何关键字命中 | 0.5, 8.0 | ⛔（按单位判定不适用） | 是 | `if is_player_valid() and _point_segment_distance(Game.main.player.global_position, from, to) <= float(row["width"]) * 0.` |
| 262 | `scripts/boss.gd:352` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `if dist <= float(row["range"]) and absf(angle_difference(angle, _warden_locked_direction.angle())) <= deg_to_rad(float(r` |
| 263 | `scripts/boss.gd:383` | 世界px（候选） | 名含几何关键字 GAP | 90.0 | 360.0 | 否 | `var gap := deg_to_rad(float(row.get("gap_deg", 90.0)))` |
| 264 | `scripts/boss.gd:384` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `if absf(angle_difference(to_player.angle(), center)) <= gap * 0.5:` |
| 265 | `scripts/boss.gd:389` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if float(row["damage"]) > 0.0:` |
| 266 | `scripts/boss.gd:429` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `if denom <= 0.0001:` |
| 267 | `scripts/boss.gd:431` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var t := clampf((point - a).dot(ab) / denom, 0.0, 1.0)` |
| 268 | `scripts/boss.gd:569` | 未定 | 无几何关键字命中 | 0.66 | ⛔（按单位判定不适用） | 是 | `if st == St.ACTIVE and hp <= 0.66 * max_hp:` |
| 269 | `scripts/boss.gd:571` | 未定 | 无几何关键字命中 | 0.33 | ⛔（按单位判定不适用） | 是 | `elif st == St.PHASE_2 and hp <= 0.33 * max_hp:` |
| 270 | `scripts/boss.gd:638` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _strafe_t <= 0.0:` |
| 271 | `scripts/boss.gd:639` | 未定 | 无几何关键字命中 | 2.5 | ⛔（按单位判定不适用） | 是 | `_strafe_t = 2.5` |
| 272 | `scripts/boss.gd:641` | 未定 | 无几何关键字命中 | 0.45 | ⛔（按单位判定不适用） | 是 | `velocity = (dir + _strafe_dir * 0.45).normalized() * speed * _slow_mult` |
| 273 | `scripts/boss.gd:646` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `boss_cd_accum = 0.0` |
| 274 | `scripts/boss.gd:652` | 未定 | 无几何关键字命中 | 0, 0.0, 22.0 | ⛔（按单位判定不适用） | 是 | `if _core_exposure_frames_left <= 0 and _hit_cd <= 0.0 and dist < 22.0 and not player.dead:` |
| 275 | `scripts/boss.gd:654` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `_hit_cd = 0.8` |
| 276 | `scripts/boss.gd:662` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `phase_t = 0.0` |
| 277 | `scripts/boss.gd:663` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `boss_cd_accum = 0.0` |
| 278 | `scripts/boss.gd:668` | 未定 | 无几何关键字命中 | 1.0, -2.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_phase", 1.0, -2.0)` |
| 279 | `scripts/boss.gd:693` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `phase_t = 0.0` |
| 280 | `scripts/boss.gd:694` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `boss_cd_accum = 0.0` |
| 281 | `scripts/boss.gd:699` | 未定 | 无几何关键字命中 | 1.0, -2.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_phase", 1.0, -2.0)` |
| 282 | `scripts/boss.gd:739` | 时间/帧 | 名含时间关键字 DELAY | 0.0 | ⛔（按单位判定不适用） | 否 | `var delay := 0.0` |
| 283 | `scripts/boss.gd:749` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `global_position + Vector2.from_angle(Game.rng.randf() * TAU) * 90.0)` |
| 284 | `scripts/boss.gd:752` | 未定 | 无几何关键字命中 | 0.25 | ⛔（按单位判定不适用） | 是 | `delay += 0.25` |
| 285 | `scripts/boss.gd:768` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `c.life = 3.0` |
| 286 | `scripts/boss.gd:769` | 未定 | 无几何关键字命中 | 1.0, 0.6, 0.35, 0.55 | ⛔（按单位判定不适用） | 是 | `c.puff_tint = Color(1.0, 0.6, 0.35, 0.55)` |
| 287 | `scripts/boss.gd:771` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 8.0, 90.0 | 32.0・360.0 | 是 | `c.position = clamp_pos(global_position + Vector2.from_angle(TAU * i / 8.0) * 90.0)` |
| 288 | `scripts/boss.gd:777` | 未定 | 无几何关键字命中 | 0.55, 3.0 | ⛔（按单位判定不适用） | 是 | `Game.main.player.apply_slow(0.55, 3.0)` |
| 289 | `scripts/boss.gd:780` | 未定 | 无几何关键字命中 | 6.0, 70.0 | ⛔（按单位判定不适用） | 是 | `clamp_pos(global_position + Vector2.from_angle(TAU * i / 6.0) * 70.0), false)` |
| 290 | `scripts/boss.gd:786` | 未定 | 无几何关键字命中 | 4.0, 0.4, 110.0 | ⛔（按单位判定不适用） | 是 | `clamp_pos(global_position + Vector2.from_angle(TAU * i / 4.0 + 0.4) * 110.0))` |
| 291 | `scripts/boss.gd:791` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -70, 0, 70, 0 | -280.0・0.0・280.0・0.0 | 是 | `for off in [Vector2.ZERO, Vector2(-70, 0), Vector2(70, 0)]:` |
| 292 | `scripts/boss.gd:793` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `c.life = 4.0` |
| 293 | `scripts/boss.gd:803` | 未定 | 无几何关键字命中 | 5.0, 90.0 | ⛔（按单位判定不适用） | 是 | `clamp_pos(global_position + Vector2.from_angle(TAU * i / 5.0) * 90.0),` |
| 294 | `scripts/boss.gd:809` | 未定 | 无几何关键字命中 | 200.0 | ⛔（按单位判定不适用） | 是 | `if pd < 200.0:` |
| 295 | `scripts/boss.gd:811` | 未定 | 无几何关键字命中 | 260.0 | ⛔（按单位判定不适用） | 是 | `(Game.main.player.global_position - global_position).normalized() * 260.0)` |
| 296 | `scripts/boss.gd:812` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `Game.shake(0.5)` |
| 297 | `scripts/boss.gd:813` | 未定 | 无几何关键字命中 | 1.0, -4.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_skill", 1.0, -4.0)` |
| 298 | `scripts/boss.gd:817` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `Game.main.player.relic_suppress_t = 2.0` |
| 299 | `scripts/boss.gd:818` | 未定 | 无几何关键字命中 | 0.8, 2.0 | ⛔（按单位判定不适用） | 是 | `Game.main.player.apply_slow(0.8, 2.0)` |
| 300 | `scripts/boss.gd:819` | 未定 | 无几何关键字命中 | 0.8, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_skill", 0.8, -6.0)` |
| 301 | `scripts/boss.gd:835` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if dead or st == St.INTRO or st == St.DYING or amount <= 0.0:` |
| 302 | `scripts/boss.gd:844` | 未定 | 无几何关键字命中 | 0.66, 0.33 | ⛔（按单位判定不适用） | 是 | `if codex_id == "prism_warden" and st == St.ACTIVE and old_hp > 0.66 * max_hp and hp <= 0.33 * max_hp:` |
| 303 | `scripts/boss.gd:845` | 未定 | 无几何关键字命中 | 0.33, 1.0 | ⛔（按单位判定不适用） | 是 | `hp = 0.33 * max_hp + 1.0` |
| 304 | `scripts/boss.gd:853` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.boss_hp_changed.emit(maxf(hp, 0.0), max_hp)` |
| 305 | `scripts/boss.gd:854` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `_hit_flash = 0.1` |
| 306 | `scripts/boss.gd:856` | 未定 | 无几何关键字命中 | 2.0, 1.6, 1.6 | ⛔（按单位判定不适用） | 是 | `core.modulate = Color(2.0, 1.6, 1.6)` |
| 307 | `scripts/boss.gd:857` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if hp <= 0.0:` |
| 308 | `scripts/boss.gd:858` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `hp = 0.0` |
| 309 | `scripts/boss.gd:886` | 未定 | 无几何关键字命中 | 1.2, 1.8, 2.2 | ⛔（按单位判定不适用） | 是 | `core.modulate = Color(1.2, 1.8, 2.2)` |
| 310 | `scripts/boss.gd:887` | 未定 | 无几何关键字命中 | 0.8, -3.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_phase", 0.8, -3.0)` |
| 311 | `scripts/boss.gd:919` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boss_phase", 0.8)` |
| 312 | `scripts/boss.gd:929` | 未定 | 无几何关键字命中 | 40.0, 110.0 | ⛔（按单位判定不适用） | 是 | `var dir := Vector2.from_angle(Game.rng.randf() * TAU) * Game.rng.randf_range(40.0, 110.0)` |
| 313 | `scripts/boss.gd:932` | 未定 | 无几何关键字命中 | -6.0, 6.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(s, "rotation", Game.rng.randf_range(-6.0, 6.0), DYING_DUR)` |
| 314 | `scripts/boss.gd:933` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(s, "modulate:a", 0.0, DYING_DUR)` |
| 315 | `scripts/boss.gd:935` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.boss_hp_changed.emit(0.0, max_hp)` |
| 316 | `scripts/boss2.gd:29` | 未定 | 无几何关键字命中 | 360.0, 1.0, 4, 0.12 | ⛔（按单位判定不适用） | 是 | `max_hp = 360.0 * (1.0 + (floor_num - 4) * 0.12) * Game.main.abyss_hp_mult` |
| 317 | `scripts/boss2.gd:31` | 未定 | 无几何关键字命中 | 2.2 | ⛔（按单位判定不适用） | 是 | `skill_interval = 2.2` |
| 318 | `scripts/boss3.gd:33` | 未定 | 无几何关键字命中 | 360.0, 1.0, 4, 0.12 | ⛔（按单位判定不适用） | 是 | `max_hp = 360.0 * (1.0 + (floor_num - 4) * 0.12) * Game.main.abyss_hp_mult` |
| 319 | `scripts/boss3.gd:35` | 未定 | 无几何关键字命中 | 2.6 | ⛔（按单位判定不适用） | 是 | `skill_interval = 2.6` |
| 320 | `scripts/bullet.gd:10` | 无量纲/数值 | 名含非像素关键字 DMG | 1.0 | ⛔（按单位判定不适用） | 否 | `var dmg := 1.0` |
| 321 | `scripts/bullet.gd:13` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var explosive := 0.0` |
| 322 | `scripts/bullet.gd:15` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var frost := 0.0` |
| 323 | `scripts/bullet.gd:22` | 时间/帧 | 名含时间关键字 LIFE | 1.4 | ⛔（按单位判定不适用） | 否 | `var _life := 1.4` |
| 324 | `scripts/bullet.gd:27` | 未定 | 无几何关键字命中 | 0.0, 1.4 | ⛔（按单位判定不适用） | 是 | `tint: Color, scale_f: float, pierce_v: int, explosive_v := 0.0, life_v := 1.4,` |
| 325 | `scripts/bullet.gd:28` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `bounce_v := 0, frost_v := 0.0, crit_v := false, crit_boom_v := false,` |
| 326 | `scripts/bullet.gd:45` | 未定 | 无几何关键字命中 | 0.0, 1.4 | ⛔（按单位判定不适用） | 是 | `_life = life_v if life_v > 0.0 else 1.4` |
| 327 | `scripts/bullet.gd:54` | 未定 | 无几何关键字命中 | 0, 0.0, 0 | ⛔（按单位判定不适用） | 是 | `return (not friendly and pierce == 0 and explosive == 0.0 and bounce == 0` |
| 328 | `scripts/bullet.gd:55` | 未定 | 无几何关键字命中 | 0.0, 0, 0 | ⛔（按单位判定不适用） | 是 | `and frost == 0.0 and not homing and arc == 0 and cluster == 0)` |
| 329 | `scripts/bullet.gd:70` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 3.0 | 12.0 | 是 | `circle.radius = 3.0` |
| 330 | `scripts/bullet.gd:76` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.9 | ⛔（按单位判定不适用） | 是 | `s.scale = Vector2.ONE * 0.9` |
| 331 | `scripts/bullet.gd:88` | 未定 | 无几何关键字命中 | 6.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `vel = vel.lerp(want * vel.length(), clampf(delta * 6.0, 0.0, 1.0))` |
| 332 | `scripts/bullet.gd:92` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _life <= 0.0:` |
| 333 | `scripts/bullet.gd:121` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if pl.chain_chance > 0.0 and Game.rng.randf() < pl.chain_chance:` |
| 334 | `scripts/bullet.gd:122` | 未定 | 无几何关键字命中 | 0.45 | ⛔（按单位判定不适用） | 是 | `_chain(global_position, dmg * 0.45, body)` |
| 335 | `scripts/bullet.gd:123` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if pl.poison_chance > 0.0 and Game.rng.randf() < pl.poison_chance and body.has_method("apply_poison"):` |
| 336 | `scripts/bullet.gd:124` | 未定 | 无几何关键字命中 | 2.0, 3.0 | ⛔（按单位判定不适用） | 是 | `body.apply_poison(2.0, 3.0)` |
| 337 | `scripts/bullet.gd:127` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `_splash(global_position, dmg * 0.35)` |
| 338 | `scripts/bullet.gd:130` | 未定 | 无几何关键字命中 | 42.0, 0.6 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, 42.0, dmg * 0.6, false)` |
| 339 | `scripts/bullet.gd:134` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if frost > 0.0 and Game.rng.randf() < frost:` |
| 340 | `scripts/bullet.gd:135` | 未定 | 无几何关键字命中 | 0.6, 2.0 | ⛔（按单位判定不适用） | 是 | `body.apply_slow(0.6, 2.0)` |
| 341 | `scripts/bullet.gd:136` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if explosive > 0.0:` |
| 342 | `scripts/bullet.gd:140` | 未定 | 无几何关键字命中 | 34.0, 10.0, 0.8 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, 34.0 + 10.0 * explosive, dmg * 0.8, false)` |
| 343 | `scripts/bullet.gd:148` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if explosive > 0.0:` |
| 344 | `scripts/bullet.gd:151` | 未定 | 无几何关键字命中 | 34.0, 10.0, 0.8 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, 34.0 + 10.0 * explosive, dmg * 0.8, false)` |
| 345 | `scripts/bullet.gd:154` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `body.take_damage(int(dmg), global_position - vel.normalized() * 4.0, null, attack_id)` |
| 346 | `scripts/bullet.gd:161` | 未定 | 无几何关键字命中 | 260.0 | ⛔（按单位判定不适用） | 是 | `var best_d := 260.0` |
| 347 | `scripts/bullet.gd:177` | 未定 | 无几何关键字命中 | 44.0 | ⛔（按单位判定不适用） | 是 | `if e.global_position.distance_to(from) > 44.0:` |
| 348 | `scripts/bullet.gd:185` | 未定 | 无几何关键字命中 | 130.0 | ⛔（按单位判定不适用） | 是 | `var best_d := 130.0` |
| 349 | `scripts/bullet.gd:197` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `ex.setup("spark", 0.5, false)` |
| 350 | `scripts/bullet.gd:199` | 未定 | 无几何关键字命中 | 0.6, 0.95, 1.0 | ⛔（按单位判定不适用） | 是 | `ex.modulate = Color(0.6, 0.95, 1.0)` |
| 351 | `scripts/bullet.gd:210` | 未定 | 无几何关键字命中 | 150.0 | ⛔（按单位判定不适用） | 是 | `var best_d := 150.0` |
| 352 | `scripts/bullet.gd:222` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `ex.setup("spark", 0.5, false)` |
| 353 | `scripts/bullet.gd:224` | 未定 | 无几何关键字命中 | 0.5, 0.8, 1.0 | ⛔（按单位判定不适用） | 是 | `ex.modulate = Color(0.5, 0.8, 1.0)` |
| 354 | `scripts/bullet.gd:228` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `d *= 0.7` |
| 355 | `scripts/bullet.gd:234` | 未定 | 无几何关键字命中 | 3.0, 0.4 | ⛔（按单位判定不适用） | 是 | `var ang := TAU * float(i) / 3.0 + Game.rng.randf() * 0.4` |
| 356 | `scripts/bullet.gd:236` | 未定 | 无几何关键字命中 | 220.0, 0.4 | ⛔（按单位判定不适用） | 是 | `b.setup(global_position, Vector2.from_angle(ang), 220.0, dmg_v * 0.4, true,` |
| 357 | `scripts/bullet.gd:237` | 未定 | 无几何关键字命中 | 1.0, 0.75, 0.35, 0.7, 0, 0.0…（共 9 个数） | ⛔（按单位判定不适用） | 是 | `Color(1.0, 0.75, 0.35), 0.7, 0, 0.0, 0.5, 0, 0.0)` |
| 358 | `scripts/bullet.gd:243` | 未定 | 无几何关键字命中 | 0.35, 0.0 | ⛔（按单位判定不适用） | 是 | `ex.setup("spark", 0.35, vel.x < 0.0)` |
| 359 | `scripts/crate.gd:18` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 26, 12 | 104.0・48.0 | 是 | `rect.size = Vector2(26, 12)` |
| 360 | `scripts/crate.gd:31` | 未定 | 无几何关键字命中 | 2.0, 1.6, 1.6 | ⛔（按单位判定不适用） | 是 | `_sprite.modulate = Color(2.0, 1.6, 1.6)` |
| 361 | `scripts/crate.gd:32` | 未定 | 无几何关键字命中 | 0.08 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.08, false, true).timeout.connect(func() -> void:` |
| 362 | `scripts/crate.gd:45` | 未定 | 无几何关键字命中 | 0.8, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("die", 0.8, -8.0)` |
| 363 | `scripts/crate.gd:48` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `ex.setup("spark", 0.6)` |
| 364 | `scripts/crate.gd:55` | 未定 | 无几何关键字命中 | 0.2 | ⛔（按单位判定不适用） | 是 | `if r < 0.2:` |
| 365 | `scripts/crate.gd:57` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `elif r < 0.35:` |
| 366 | `scripts/data.gd:9` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 3.0, 55.0, 1, 1, 10, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 3.0, "speed": 55.0, "dmg": 1, "xp": 1, "score": 10, "scale": 1.0},` |
| 367 | `scripts/data.gd:11` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 14.0, 34.0, 2, 3, 30, 1.15 | ⛔（按单位判定不适用） | 是 | `"hp": 14.0, "speed": 34.0, "dmg": 2, "xp": 3, "score": 30, "scale": 1.15},` |
| 368 | `scripts/data.gd:13` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 5.0, 42.0, 1, 2, 20, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 5.0, "speed": 42.0, "dmg": 1, "xp": 2, "score": 20, "scale": 1.0},` |
| 369 | `scripts/data.gd:15` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 4.0, 80.0, 0, 2, 25, 0.95 | ⛔（按单位判定不适用） | 是 | `"hp": 4.0, "speed": 80.0, "dmg": 0, "xp": 2, "score": 25, "scale": 0.95},` |
| 370 | `scripts/data.gd:17` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 46.0, 27.0, 3, 8, 120, 1.5 | ⛔（按单位判定不适用） | 是 | `"hp": 46.0, "speed": 27.0, "dmg": 3, "xp": 8, "score": 120, "scale": 1.5},` |
| 371 | `scripts/data.gd:19` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 240.0, 26.0, 3, 20, 1000, 2.4 | ⛔（按单位判定不适用） | 是 | `"hp": 240.0, "speed": 26.0, "dmg": 3, "xp": 20, "score": 1000, "scale": 2.4},` |
| 372 | `scripts/data.gd:21` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 6.0, 48.0, 1, 3, 40, 1.1 | ⛔（按单位判定不适用） | 是 | `"hp": 6.0, "speed": 48.0, "dmg": 1, "xp": 3, "score": 40, "scale": 1.1},` |
| 373 | `scripts/data.gd:23` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.2, 78.0, 1, 1, 5, 0.6 | ⛔（按单位判定不适用） | 是 | `"hp": 1.2, "speed": 78.0, "dmg": 1, "xp": 1, "score": 5, "scale": 0.6},` |
| 374 | `scripts/data.gd:27` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 3.5, 62.0, 1, 1, 12, 0.95 | ⛔（按单位判定不适用） | 是 | `"hp": 3.5, "speed": 62.0, "dmg": 1, "xp": 1, "score": 12, "scale": 0.95,` |
| 375 | `scripts/data.gd:30` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 5.0, 48.0, 1, 2, 16, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 5.0, "speed": 48.0, "dmg": 1, "xp": 2, "score": 16, "scale": 1.0,` |
| 376 | `scripts/data.gd:33` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 11.0, 26.0, 2, 3, 28, 1.05 | ⛔（按单位判定不适用） | 是 | `"hp": 11.0, "speed": 26.0, "dmg": 2, "xp": 3, "score": 28, "scale": 1.05,` |
| 377 | `scripts/data.gd:36` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 15.0, 36.0, 2, 3, 34, 1.1 | ⛔（按单位判定不适用） | 是 | `"hp": 15.0, "speed": 36.0, "dmg": 2, "xp": 3, "score": 34, "scale": 1.1},` |
| 378 | `scripts/data.gd:38` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 3.0, 70.0, 1, 1, 14, 0.85 | ⛔（按单位判定不适用） | 是 | `"hp": 3.0, "speed": 70.0, "dmg": 1, "xp": 1, "score": 14, "scale": 0.85,` |
| 379 | `scripts/data.gd:41` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 7.0, 40.0, 1, 2, 22, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 7.0, "speed": 40.0, "dmg": 1, "xp": 2, "score": 22, "scale": 1.0,` |
| 380 | `scripts/data.gd:44` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 6.0, 0.0, 1, 2, 20, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 6.0, "speed": 0.0, "dmg": 1, "xp": 2, "score": 20, "scale": 1.0,` |
| 381 | `scripts/data.gd:47` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 3.5, 76.0, 1, 2, 18, 0.8 | ⛔（按单位判定不适用） | 是 | `"hp": 3.5, "speed": 76.0, "dmg": 1, "xp": 2, "score": 18, "scale": 0.8},` |
| 382 | `scripts/data.gd:49` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 10.0, 44.0, 2, 4, 40, 1.05 | ⛔（按单位判定不适用） | 是 | `"hp": 10.0, "speed": 44.0, "dmg": 2, "xp": 4, "score": 40, "scale": 1.05,` |
| 383 | `scripts/data.gd:52` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 12.0, 0.0, 2, 4, 38, 1.1 | ⛔（按单位判定不适用） | 是 | `"hp": 12.0, "speed": 0.0, "dmg": 2, "xp": 4, "score": 38, "scale": 1.1,` |
| 384 | `scripts/data.gd:55` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 9.0, 24.0, 1, 4, 44, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 9.0, "speed": 24.0, "dmg": 1, "xp": 4, "score": 44, "scale": 1.0,` |
| 385 | `scripts/data.gd:58` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 7.0, 32.0, 1, 2, 18, 0.95 | ⛔（按单位判定不适用） | 是 | `"hp": 7.0, "speed": 32.0, "dmg": 1, "xp": 2, "score": 18, "scale": 0.95,` |
| 386 | `scripts/data.gd:61` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 5.0, 52.0, 1, 2, 20, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 5.0, "speed": 52.0, "dmg": 1, "xp": 2, "score": 20, "scale": 1.0,` |
| 387 | `scripts/data.gd:65` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `"knight": {"name": "盾骑士", "tex": "knight", "ai": "chase", "armor": 0.7,` |
| 388 | `scripts/data.gd:66` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 20.0, 34.0, 3, 7, 110, 1.35 | ⛔（按单位判定不适用） | 是 | `"hp": 20.0, "speed": 34.0, "dmg": 3, "xp": 7, "score": 110, "scale": 1.35,` |
| 389 | `scripts/data.gd:68` | 未定 | 无几何关键字命中 | 0.85 | ⛔（按单位判定不适用） | 是 | `"ogre": {"name": "食人魔", "tex": "ogre", "ai": "chase", "armor": 0.85,` |
| 390 | `scripts/data.gd:69` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 52.0, 26.0, 4, 10, 150, 1.5 | ⛔（按单位判定不适用） | 是 | `"hp": 52.0, "speed": 26.0, "dmg": 4, "xp": 10, "score": 150, "scale": 1.5,` |
| 391 | `scripts/data.gd:72` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 44.0, 32.0, 3, 10, 150, 1.45 | ⛔（按单位判定不适用） | 是 | `"hp": 44.0, "speed": 32.0, "dmg": 3, "xp": 10, "score": 150, "scale": 1.45,` |
| 392 | `scripts/data.gd:75` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 36.0, 18.0, 2, 9, 140, 1.28 | ⛔（按单位判定不适用） | 是 | `"hp": 36.0, "speed": 18.0, "dmg": 2, "xp": 9, "score": 140, "scale": 1.28,` |
| 393 | `scripts/data.gd:80` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 220.0, 24.0, 3, 20, 900, 2.0 | ⛔（按单位判定不适用） | 是 | `"hp": 220.0, "speed": 24.0, "dmg": 3, "xp": 20, "score": 900, "scale": 2.0},` |
| 394 | `scripts/data.gd:82` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 300.0, 30.0, 4, 24, 1400, 2.1 | ⛔（按单位判定不适用） | 是 | `"hp": 300.0, "speed": 30.0, "dmg": 4, "xp": 24, "score": 1400, "scale": 2.1},` |
| 395 | `scripts/data.gd:84` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 380.0, 28.0, 5, 28, 1800, 2.3 | ⛔（按单位判定不适用） | 是 | `"hp": 380.0, "speed": 28.0, "dmg": 5, "xp": 28, "score": 1800, "scale": 2.3},` |
| 396 | `scripts/data.gd:86` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 8.0, 90.0, 1, 6, 80, 1.0 | ⛔（按单位判定不适用） | 是 | `"hp": 8.0, "speed": 90.0, "dmg": 1, "xp": 6, "score": 80, "scale": 1.0},` |
| 397 | `scripts/data.gd:87` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 4.0, 36.0, 0, 0, 0, 1.0…（共 7 个数） | ⛔（按单位判定不适用） | 是 | `"jie_shou": {"name": "借寿鬼", "tex": "wraith", "ai": "chase", "float": true, "hp": 4.0, "speed": 36.0, "dmg": 0, "xp": 0, ` |
| 398 | `scripts/data.gd:89` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 6.0, 52.0, 1, 4, 70, 0.9 | ⛔（按单位判定不适用） | 是 | `"mode": "ash", "hp": 6.0, "speed": 52.0, "dmg": 1, "xp": 4, "score": 70, "scale": 0.9,` |
| 399 | `scripts/data.gd:90` | 未定 | 无几何关键字命中 | 0.9, 0.82, 0.68 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(0.9, 0.82, 0.68),` |
| 400 | `scripts/data.gd:91` | 未定 | 无几何关键字命中 | 48, 0.15 | ⛔（按单位判定不适用） | 是 | `"veil_after": 48, "veil_edge_alpha": 0.15, "desc": "香灰遮线，白弧仍留形与声"},` |
| 401 | `scripts/data.gd:93` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 6.0, 60.0, 1, 4, 70, 0.95 | ⛔（按单位判定不适用） | 是 | `"mode": "debt", "hp": 6.0, "speed": 60.0, "dmg": 1, "xp": 4, "score": 70, "scale": 0.95,` |
| 402 | `scripts/data.gd:94` | 未定 | 无几何关键字命中 | 1.2, 0.72, 0.55 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(1.2, 0.72, 0.55),` |
| 403 | `scripts/data.gd:95` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `"echo_max_dmg": 3.0, "desc": "先借一击，再把同一招还回来"},` |
| 404 | `scripts/data.gd:97` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 6.0, 46.0, 1, 4, 70, 1.0 | ⛔（按单位判定不适用） | 是 | `"mode": "hush", "hp": 6.0, "speed": 46.0, "dmg": 1, "xp": 4, "score": 70, "scale": 1.0,` |
| 405 | `scripts/data.gd:98` | 未定 | 无几何关键字命中 | 0.62, 0.66, 0.9 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(0.62, 0.66, 0.9),` |
| 406 | `scripts/data.gd:99` | 未定 | 无几何关键字命中 | 120.0 | ⛔（按单位判定不适用） | 是 | `"hush_range": 120.0, "desc": "近处吞声，白弧只留轮廓"},` |
| 407 | `scripts/data.gd:101` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 10.0, 30.0, 1, 5, 90, 1.1 | ⛔（按单位判定不适用） | 是 | `"mode": "smith", "hp": 10.0, "speed": 30.0, "dmg": 1, "xp": 5, "score": 90, "scale": 1.1,` |
| 408 | `scripts/data.gd:102` | 未定 | 无几何关键字命中 | 1.25, 0.78, 0.42 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(1.25, 0.78, 0.42),` |
| 409 | `scripts/data.gd:103` | 未定 | 无几何关键字命中 | 42, 56.0, 3.0, 48 | ⛔（按单位判定不适用） | 是 | `"repair_frames": 42, "repair_range": 56.0, "repair_heal": 3.0, "core_frames": 48,` |
| 410 | `scripts/data.gd:106` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 8.0, 58.0, 1, 5, 90, 0.9 | ⛔（按单位判定不适用） | 是 | `"mode": "mirror", "hp": 8.0, "speed": 58.0, "dmg": 1, "xp": 5, "score": 90, "scale": 0.9,` |
| 411 | `scripts/data.gd:107` | 未定 | 无几何关键字命中 | 0.72, 0.9, 1.25 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(0.72, 0.9, 1.25),` |
| 412 | `scripts/data.gd:108` | 未定 | 无几何关键字命中 | 48, 6.0, 0.5 | ⛔（按单位判定不适用） | 是 | `"mirror_entry_frames": 48, "mirror_focus_hp": 6.0, "mirror_damage_mult": 0.5,` |
| 413 | `scripts/data.gd:111` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 9.0, 34.0, 1, 5, 90, 1.15 | ⛔（按单位判定不适用） | 是 | `"mode": "burden", "hp": 9.0, "speed": 34.0, "dmg": 1, "xp": 5, "score": 90, "scale": 1.15,` |
| 414 | `scripts/data.gd:112` | 未定 | 无几何关键字命中 | 0.78, 0.95, 0.62 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(0.78, 0.95, 0.62),` |
| 415 | `scripts/data.gd:113` | 未定 | 无几何关键字命中 | 120.0, 0.85 | ⛔（按单位判定不适用） | 是 | `"burden_range": 120.0, "burden_slow": 0.85, "desc": "近身负重，黄点只在袋口"},` |
| 416 | `scripts/data.gd:115` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 8.0, 24.0, 1, 5, 90, 1.1 | ⛔（按单位判定不适用） | 是 | `"mode": "vine", "hp": 8.0, "speed": 24.0, "dmg": 1, "xp": 5, "score": 90, "scale": 1.1,` |
| 417 | `scripts/data.gd:116` | 未定 | 无几何关键字命中 | 0.55, 1.05, 0.55 | ⛔（按单位判定不适用） | 是 | `"attack": "parry_strike", "break_attack": "break_point", "tint": Color(0.55, 1.05, 0.55),` |
| 418 | `scripts/data.gd:117` | 未定 | 无几何关键字命中 | 2, 0.3 | ⛔（按单位判定不适用） | 是 | `"vine_count": 2, "vine_damage_mult": 0.3, "desc": "藤蔓替身，逐节斩断才见核心"},` |
| 419 | `scripts/data.gd:121` | 无量纲/数值 | 名含非像素关键字 RATIO | 0.78 | ⛔（按单位判定不适用） | 否 | `const RING_INNER_RATIO := 0.78` |
| 420 | `scripts/data.gd:271` | 未定 | 无几何关键字命中 | 90, 120, 2.0 | ⛔（按单位判定不适用） | 是 | `"kind": "melee", "reach": 90, "arc_deg": 120, "dmg": 2.0,` |
| 421 | `scripts/data.gd:272` | 未定 | 无几何关键字命中 | 0.80, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.80, 0.45, 1.0), "pose": "warden_sweep",` |
| 422 | `scripts/data.gd:275` | 未定 | 无几何关键字命中 | 90, 120, 2.0 | ⛔（按单位判定不适用） | 是 | `"kind": "melee", "reach": 90, "arc_deg": 120, "dmg": 2.0,` |
| 423 | `scripts/data.gd:276` | 未定 | 无几何关键字命中 | 0.66, 0.78, 1.0 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.66, 0.78, 1.0), "pose": "mirror_sweep",` |
| 424 | `scripts/data.gd:285` | 未定 | 无几何关键字命中 | 0.66, 0.33 | ⛔（按单位判定不适用） | 是 | `"phase_thresholds": {"PHASE_2": 0.66, "PHASE_3": 0.33},` |
| 425 | `scripts/data.gd:327` | 未定 | 无几何关键字命中 | 0.95, 0.85, 0.6 | ⛔（按单位判定不适用） | 是 | `"boss": "skeleton_king", "tint": Color(0.95, 0.85, 0.6), "mark": "◆"},` |
| 426 | `scripts/data.gd:329` | 未定 | 无几何关键字命中 | 0.62, 0.85, 0.55 | ⛔（按单位判定不适用） | 是 | `"boss": "demon", "tint": Color(0.62, 0.85, 0.55), "mark": "●"},` |
| 427 | `scripts/data.gd:331` | 未定 | 无几何关键字命中 | 0.95, 0.58, 0.5 | ⛔（按单位判定不适用） | 是 | `"boss": "dragon", "tint": Color(0.95, 0.58, 0.5), "mark": "▲"},` |
| 428 | `scripts/data.gd:333` | 未定 | 无几何关键字命中 | 0.58, 0.6, 0.85 | ⛔（按单位判定不适用） | 是 | `"boss": "boss", "tint": Color(0.58, 0.6, 0.85), "mark": "□"},` |
| 429 | `scripts/data.gd:335` | 未定 | 无几何关键字命中 | 1.0, 0.62, 0.42 | ⛔（按单位判定不适用） | 是 | `"boss": "demon", "tint": Color(1.0, 0.62, 0.42), "mark": "★"},` |
| 430 | `scripts/data.gd:337` | 未定 | 无几何关键字命中 | 0.72, 0.86, 1.0 | ⛔（按单位判定不适用） | 是 | `"boss": "skeleton_king", "tint": Color(0.72, 0.86, 1.0), "mark": "◇"},` |
| 431 | `scripts/data.gd:339` | 未定 | 无几何关键字命中 | 0.68, 0.92, 0.62 | ⛔（按单位判定不适用） | 是 | `"boss": "demon", "tint": Color(0.68, 0.92, 0.62), "mark": "▽"},` |
| 432 | `scripts/data.gd:341` | 未定 | 无几何关键字命中 | 0.52, 0.85, 0.56 | ⛔（按单位判定不适用） | 是 | `"boss": "dragon", "tint": Color(0.52, 0.85, 0.56), "mark": "■"},` |
| 433 | `scripts/data.gd:369` | 未定 | 无几何关键字命中 | 1.38, 0.7, 1.25, 1.3 | ⛔（按单位判定不适用） | 是 | `"swift": {"name": "迅捷", "speed": 1.38, "tint": Color(0.7, 1.25, 1.3), "icon": "affix_swift"},` |
| 434 | `scripts/data.gd:370` | 未定 | 无几何关键字命中 | 0.62, 1.15, 1.15, 1.3 | ⛔（按单位判定不适用） | 是 | `"armored": {"name": "甲壳", "taken": 0.62, "tint": Color(1.15, 1.15, 1.3), "icon": "affix_armor"},` |
| 435 | `scripts/data.gd:371` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 46.0, 1.35, 0.95, 0.8 | ⛔（按单位判定不适用） | 是 | `"volatile": {"name": "爆裂", "death_boom": 46.0, "tint": Color(1.35, 0.95, 0.8), "icon": "affix_boom"},` |
| 436 | `scripts/data.gd:372` | 未定 | 无几何关键字命中 | 2, 0.95, 0.8, 1.15 | ⛔（按单位判定不适用） | 是 | `"death": {"name": "亡语", "split": 2, "tint": Color(0.95, 0.8, 1.15), "icon": "affix_death"},` |
| 437 | `scripts/data.gd:373` | 未定 | 无几何关键字命中 | 2.2, 1.2, 1.1, 0.75 | ⛔（按单位判定不适用） | 是 | `"ranged": {"name": "远程", "shoot_cd": 2.2, "tint": Color(1.2, 1.1, 0.75), "icon": "affix_ranged"},` |
| 438 | `scripts/data.gd:374` | 未定 | 无几何关键字命中 | 1, 0.8, 1.1, 1.3 | ⛔（按单位判定不适用） | 是 | `"shielded": {"name": "护盾", "shield": 1, "tint": Color(0.8, 1.1, 1.3), "icon": "affix_shield"},` |
| 439 | `scripts/data.gd:375` | 未定 | 无几何关键字命中 | 2.0, 90.0, 4.0 | ⛔（按单位判定不适用） | 是 | `"mender": {"name": "治疗", "heal": 2.0, "heal_range": 90.0, "heal_cd": 4.0,` |
| 440 | `scripts/data.gd:376` | 未定 | 无几何关键字命中 | 0.75, 1.2, 0.85 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.75, 1.2, 0.85), "icon": "affix_mender"},` |
| 441 | `scripts/data.gd:423` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `"effect": "theme_hazard", "cd": 2.0,` |
| 442 | `scripts/data.gd:426` | 未定 | 无几何关键字命中 | 6.0, 1 | ⛔（按单位判定不适用） | 是 | `"effect": "heal", "cd": 6.0, "amount": 1,` |
| 443 | `scripts/data.gd:429` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `"effect": "theme_hazard", "cd": 3.0,` |
| 444 | `scripts/data.gd:432` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `"effect": "brief_shield", "cd": 8.0,` |
| 445 | `scripts/data.gd:435` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `"effect": "theme_hazard", "cd": 4.0,` |
| 446 | `scripts/data.gd:438` | 未定 | 无几何关键字命中 | 5.0, 0.5, 2.0 | ⛔（按单位判定不适用） | 是 | `"effect": "slow_all", "cd": 5.0, "slow": 0.5, "slow_dur": 2.0,` |
| 447 | `scripts/data.gd:441` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `"effect": "theme_hazard", "cd": 3.0,` |
| 448 | `scripts/data.gd:444` | 未定 | 无几何关键字命中 | 2.0, 1 | ⛔（按单位判定不适用） | 是 | `"effect": "heal", "cd": 2.0, "amount": 1,` |
| 449 | `scripts/data.gd:468` | 未定 | 无几何关键字命中 | 9.0, 2.5 | ⛔（按单位判定不适用） | 是 | `"orb_shield": {"name": "环绕护盾", "cd": 9.0, "duration": 2.5,` |
| 450 | `scripts/data.gd:470` | 未定 | 无几何关键字命中 | 6.0, 0.4 | ⛔（按单位判定不适用） | 是 | `"dash_dodge": {"name": "冲刺闪避", "cd": 6.0, "duration": 0.4,` |
| 451 | `scripts/data.gd:472` | 未定 | 无几何关键字命中 | 12.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"volley_burst": {"name": "齐射爆发", "cd": 12.0, "duration": 0.0,` |
| 452 | `scripts/data.gd:474` | 未定 | 无几何关键字命中 | 10.0, 4.0 | ⛔（按单位判定不适用） | 是 | `"toxic_freeze": {"name": "毒云凝霜符", "cd": 10.0, "duration": 4.0,` |
| 453 | `scripts/data.gd:482` | 未定 | 无几何关键字命中 | 100.0, 220.0, 2.2, 1 | ⛔（按单位判定不适用） | 是 | `"spitter": {"ai_keep": 100.0, "ai_range": 220.0, "ai_cd": 2.2, "ai_burst": 1,` |
| 454 | `scripts/data.gd:483` | 未定 | 无几何关键字命中 | 0.25, 95.0 | ⛔（按单位判定不适用） | 是 | `"ai_spread": 0.25, "ai_bullet_speed": 95.0},` |
| 455 | `scripts/data.gd:484` | 未定 | 无几何关键字命中 | 160.0, 300.0, 1.6, 2 | ⛔（按单位判定不适用） | 是 | `"wraith": {"ai_keep": 160.0, "ai_range": 300.0, "ai_cd": 1.6, "ai_burst": 2,` |
| 456 | `scripts/data.gd:485` | 未定 | 无几何关键字命中 | 0.18, 110.0 | ⛔（按单位判定不适用） | 是 | `"ai_spread": 0.18, "ai_bullet_speed": 110.0},` |
| 457 | `scripts/data.gd:486` | 未定 | 无几何关键字命中 | 300.0, 2.6, 2, 0.08 | ⛔（按单位判定不适用） | 是 | `"plant": {"ai_range": 300.0, "ai_cd": 2.6, "ai_burst": 2, "ai_spread": 0.08,` |
| 458 | `scripts/data.gd:487` | 未定 | 无几何关键字命中 | 80.0 | ⛔（按单位判定不适用） | 是 | `"ai_bullet_speed": 80.0},` |
| 459 | `scripts/data.gd:488` | 未定 | 无几何关键字命中 | 260.0, 2.0, 3, 0.16 | ⛔（按单位判定不适用） | 是 | `"flameskull": {"ai_range": 260.0, "ai_cd": 2.0, "ai_burst": 3, "ai_spread": 0.16,` |
| 460 | `scripts/data.gd:489` | 未定 | 无几何关键字命中 | 95.0 | ⛔（按单位判定不适用） | 是 | `"ai_bullet_speed": 95.0},` |
| 461 | `scripts/data.gd:490` | 未定 | 无几何关键字命中 | 340.0, 2.4, 4, 0.22 | ⛔（按单位判定不适用） | 是 | `"beholder": {"ai_range": 340.0, "ai_cd": 2.4, "ai_burst": 4, "ai_spread": 0.22,` |
| 462 | `scripts/data.gd:491` | 未定 | 无几何关键字命中 | 115.0 | ⛔（按单位判定不适用） | 是 | `"ai_bullet_speed": 115.0},` |
| 463 | `scripts/data.gd:492` | 未定 | 无几何关键字命中 | 320.0, 0.24, 2.8, 240.0 | ⛔（按单位判定不适用） | 是 | `"vampire": {"ai_dash": 320.0, "ai_dash_time": 0.24, "ai_cd": 2.8, "ai_range": 240.0},` |
| 464 | `scripts/data.gd:493` | 未定 | 无几何关键字命中 | 280.0, 0.30, 3.0, 220.0 | ⛔（按单位判定不适用） | 是 | `"wolf": {"ai_dash": 280.0, "ai_dash_time": 0.30, "ai_cd": 3.0, "ai_range": 220.0},` |
| 465 | `scripts/data.gd:494` | 未定 | 无几何关键字命中 | 300.0, 0.30, 3.0 | ⛔（按单位判定不适用） | 是 | `"minotaur": {"ai_dash": 300.0, "ai_dash_time": 0.30, "ai_cd": 3.0},` |
| 466 | `scripts/data.gd:495` | 未定 | 无几何关键字命中 | 200.0, 5.0, 3, 200.0 | ⛔（按单位判定不适用） | 是 | `"mush": {"ai_keep": 200.0, "ai_cd": 5.0, "ai_n": 3, "ai_range": 200.0},` |
| 467 | `scripts/data.gd:496` | 未定 | 无几何关键字命中 | 4.5, 1.0 | ⛔（按单位判定不适用） | 是 | `"imp": {"ai_sway": 4.5, "ai_sway_amp": 1.0},` |
| 468 | `scripts/data.gd:497` | 未定 | 无几何关键字命中 | 2.6, 0.6 | ⛔（按单位判定不适用） | 是 | `"faerie": {"ai_sway": 2.6, "ai_sway_amp": 0.6},` |
| 469 | `scripts/data.gd:498` | 未定 | 无几何关键字命中 | 45.0 | ⛔（按单位判定不适用） | 是 | `"bomber": {"ai_range": 45.0},` |
| 470 | `scripts/data.gd:499` | 未定 | 无几何关键字命中 | 260.0, 0.44, 3.6, 4 | ⛔（按单位判定不适用） | 是 | `"skeleton_king": {"ai_dash": 260.0, "ai_dash_time": 0.44, "ai_cd": 3.6, "ai_burst": 4,` |
| 471 | `scripts/data.gd:500` | 未定 | 无几何关键字命中 | 0.22, 150.0 | ⛔（按单位判定不适用） | 是 | `"ai_spread": 0.22, "ai_bullet_speed": 150.0},` |
| 472 | `scripts/data.gd:501` | 未定 | 无几何关键字命中 | 270.0, 3.4, 5, 0.26 | ⛔（按单位判定不适用） | 是 | `"demon": {"ai_dash": 270.0, "ai_cd": 3.4, "ai_burst": 5, "ai_spread": 0.26,` |
| 473 | `scripts/data.gd:502` | 未定 | 无几何关键字命中 | 160.0 | ⛔（按单位判定不适用） | 是 | `"ai_bullet_speed": 160.0},` |
| 474 | `scripts/data.gd:503` | 未定 | 无几何关键字命中 | 260.0, 0.42, 3.8, 4 | ⛔（按单位判定不适用） | 是 | `"dragon": {"ai_dash": 260.0, "ai_dash_time": 0.42, "ai_cd": 3.8, "ai_burst": 4,` |
| 475 | `scripts/data.gd:504` | 未定 | 无几何关键字命中 | 0.19, 150.0, 2.0 | ⛔（按单位判定不适用） | 是 | `"ai_spread": 0.19, "ai_bullet_speed": 150.0, "ai_bullet_dmg": 2.0},` |
| 476 | `scripts/data.gd:533` | 未定 | 无几何关键字命中 | 0.7, 0.7, 0.7, 0 | ⛔（按单位判定不适用） | 是 | `"start": {"name": "起点", "color": Color(0.7, 0.7, 0.7), "bgm": 0, "mark": ""},` |
| 477 | `scripts/data.gd:534` | 未定 | 无几何关键字命中 | 0.85, 0.85, 0.85, 0 | ⛔（按单位判定不适用） | 是 | `"combat": {"name": "战斗", "color": Color(0.85, 0.85, 0.85), "bgm": 0, "mark": ""},` |
| 478 | `scripts/data.gd:535` | 未定 | 无几何关键字命中 | 0.95, 0.72, 0.95, 1 | ⛔（按单位判定不适用） | 是 | `"signature": {"name": "遗痕回响", "color": Color(0.95, 0.72, 0.95), "bgm": 1, "mark": "R"},` |
| 479 | `scripts/data.gd:536` | 未定 | 无几何关键字命中 | 1.0, 0.6, 0.25, 1 | ⛔（按单位判定不适用） | 是 | `"elite": {"name": "精英", "color": Color(1.0, 0.6, 0.25), "bgm": 1, "mark": ""},` |
| 480 | `scripts/data.gd:537` | 未定 | 无几何关键字命中 | 1.0, 0.85, 0.35, 0 | ⛔（按单位判定不适用） | 是 | `"treasure": {"name": "宝箱", "color": Color(1.0, 0.85, 0.35), "bgm": 0, "mark": "T"},` |
| 481 | `scripts/data.gd:538` | 未定 | 无几何关键字命中 | 0.45, 1.0, 0.65, 0 | ⛔（按单位判定不适用） | 是 | `"shop": {"name": "商店", "color": Color(0.45, 1.0, 0.65), "bgm": 0, "mark": "S"},` |
| 482 | `scripts/data.gd:539` | 未定 | 无几何关键字命中 | 1.0, 0.35, 0.35, 2 | ⛔（按单位判定不适用） | 是 | `"boss": {"name": "BOSS", "color": Color(1.0, 0.35, 0.35), "bgm": 2, "mark": "B"},` |
| 483 | `scripts/data.gd:540` | 未定 | 无几何关键字命中 | 0.62, 0.42, 0.82, 2 | ⛔（按单位判定不适用） | 是 | `"answer": {"name": "答案", "color": Color(0.62, 0.42, 0.82), "bgm": 2, "mark": "答"},` |
| 484 | `scripts/data.gd:541` | 未定 | 无几何关键字命中 | 0.65, 0.55, 1.0, 0 | ⛔（按单位判定不适用） | 是 | `"secret": {"name": "秘密", "color": Color(0.65, 0.55, 1.0), "bgm": 0, "mark": "?"},` |
| 485 | `scripts/data.gd:542` | 未定 | 无几何关键字命中 | 1.0, 0.78, 0.3, 0 | ⛔（按单位判定不适用） | 是 | `"super_secret": {"name": "超级秘密", "color": Color(1.0, 0.78, 0.3), "bgm": 0, "mark": "*"},` |
| 486 | `scripts/data.gd:543` | 未定 | 无几何关键字命中 | 1.0, 0.5, 0.85, 0 | ⛔（按单位判定不适用） | 是 | `"challenge": {"name": "无伤挑战", "color": Color(1.0, 0.5, 0.85), "bgm": 0, "mark": "!"},` |
| 487 | `scripts/data.gd:544` | 未定 | 无几何关键字命中 | 0.85, 0.25, 0.35, 0 | ⛔（按单位判定不适用） | 是 | `"cursed": {"name": "诅咒", "color": Color(0.85, 0.25, 0.35), "bgm": 0, "mark": ""},` |
| 488 | `scripts/data.gd:545` | 未定 | 无几何关键字命中 | 0.62, 0.9, 1.0, 0 | ⛔（按单位判定不适用） | 是 | `"shrine": {"name": "圣所", "color": Color(0.62, 0.9, 1.0), "bgm": 0, "mark": "+"},` |
| 489 | `scripts/data.gd:568` | 未定 | 无几何关键字命中 | 2.5, 3.0, 1.5 | ⛔（按单位判定不适用） | 是 | `const ECHO_TUNING := {"mirror_time": 2.5, "cycle": 3.0, "chase_mult": 1.5,` |
| 490 | `scripts/data.gd:569` | 未定 | 无几何关键字命中 | 1.8, 0.5, 1.35, 2.0 | ⛔（按单位判定不适用） | 是 | `"dash_mult": 1.8, "creep_mult": 0.5, "buff_mult": 1.35, "buff_time": 2.0}` |
| 491 | `scripts/data.gd:579` | 无量纲/数值 | 名含非像素关键字 RATIO | 1.25 | ⛔（按单位判定不适用） | 否 | `const WEAPON_SURPASS_RATIO := 1.25` |
| 492 | `scripts/data.gd:586` | 未定 | 无几何关键字命中 | 2.0, 3.0 | ⛔（按单位判定不适用） | 是 | `"prism_warden": {"dmg": 2.0, "interval": 3.0},` |
| 493 | `scripts/data.gd:587` | 未定 | 无几何关键字命中 | 2.0, 2.2 | ⛔（按单位判定不适用） | 是 | `"pyrothalassian": {"dmg": 2.0, "interval": 2.2},` |
| 494 | `scripts/data.gd:588` | 未定 | 无几何关键字命中 | 2.0, 2.6 | ⛔（按单位判定不适用） | 是 | `"third_boss": {"dmg": 2.0, "interval": 2.6},` |
| 495 | `scripts/data.gd:727` | 无量纲/数值 | 名含非像素关键字 TIER | 10 | ⛔（按单位判定不适用） | 否 | `const ABYSS_MAX_TIER := 10` |
| 496 | `scripts/data.gd:729` | 未定 | 无几何关键字命中 | 1, 1.10, 1.05, 1.07 | ⛔（按单位判定不适用） | 是 | `1:  {"hp": 1.10, "speed": 1.05, "dmg": 1.07},` |
| 497 | `scripts/data.gd:730` | 未定 | 无几何关键字命中 | 2, 1.20, 1.10, 1.14 | ⛔（按单位判定不适用） | 是 | `2:  {"hp": 1.20, "speed": 1.10, "dmg": 1.14},` |
| 498 | `scripts/data.gd:731` | 未定 | 无几何关键字命中 | 3, 1.30, 1.15, 1.21 | ⛔（按单位判定不适用） | 是 | `3:  {"hp": 1.30, "speed": 1.15, "dmg": 1.21},` |
| 499 | `scripts/data.gd:732` | 未定 | 无几何关键字命中 | 4, 1.40, 1.20, 1.28 | ⛔（按单位判定不适用） | 是 | `4:  {"hp": 1.40, "speed": 1.20, "dmg": 1.28},` |
| 500 | `scripts/data.gd:733` | 未定 | 无几何关键字命中 | 5, 1.50, 1.25, 1.35 | ⛔（按单位判定不适用） | 是 | `5:  {"hp": 1.50, "speed": 1.25, "dmg": 1.35},` |
| 501 | `scripts/data.gd:734` | 未定 | 无几何关键字命中 | 6, 1.60, 1.30, 1.42 | ⛔（按单位判定不适用） | 是 | `6:  {"hp": 1.60, "speed": 1.30, "dmg": 1.42},` |
| 502 | `scripts/data.gd:735` | 未定 | 无几何关键字命中 | 7, 1.70, 1.35, 1.49 | ⛔（按单位判定不适用） | 是 | `7:  {"hp": 1.70, "speed": 1.35, "dmg": 1.49},` |
| 503 | `scripts/data.gd:736` | 未定 | 无几何关键字命中 | 8, 1.80, 1.40, 1.56 | ⛔（按单位判定不适用） | 是 | `8:  {"hp": 1.80, "speed": 1.40, "dmg": 1.56},` |
| 504 | `scripts/data.gd:737` | 未定 | 无几何关键字命中 | 9, 1.90, 1.45, 1.63 | ⛔（按单位判定不适用） | 是 | `9:  {"hp": 1.90, "speed": 1.45, "dmg": 1.63},` |
| 505 | `scripts/data.gd:738` | 未定 | 无几何关键字命中 | 10, 2.00, 1.50, 1.70 | ⛔（按单位判定不适用） | 是 | `10: {"hp": 2.00, "speed": 1.50, "dmg": 1.70},` |
| 506 | `scripts/data.gd:743` | 未定 | 无几何关键字命中 | 1, 58.0 | ⛔（按单位判定不适用） | 是 | `"barrel": {"hp": 1, "explode": 58.0},` |
| 507 | `scripts/data.gd:802` | 未定 | 无几何关键字命中 | 0.06, 0.03, 0.22 | ⛔（按单位判定不适用） | 是 | `if allow_affix and Game.rng.randf() < minf(0.06 + floor_num * 0.03, 0.22):` |
| 508 | `scripts/dev_log.gd:5` | UI 文案/数值 | UI 文件 dev_log.gd | 80 | ⛔（按单位判定不适用） | 否 | `const MAX_ENTRIES := 80` |
| 509 | `scripts/dev_log.gd:36` | UI 文案/数值 | UI 文件 dev_log.gd | 1000.0 | ⛔（按单位判定不适用） | 否 | `entries.append({"sec": Time.get_ticks_msec() / 1000.0, "lvl": lvl, "tag": tag, "msg": msg})` |
| 510 | `scripts/dev_overlay.gd:9` | UI 文案/数值 | UI 文件 dev_overlay.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `var _acc := 0.0` |
| 511 | `scripts/dev_overlay.gd:17` | UI px | UI 文件 dev_overlay.gd・律五⛔覆盖 UI（独立尺度批另议） | 10, 118 | ⛔（按单位判定不适用） | 是 | `_panel.position = Vector2(10, 118)` |
| 512 | `scripts/dev_overlay.gd:18` | UI px | UI 文件 dev_overlay.gd・律五⛔覆盖 UI（独立尺度批另议） | 430, 250 | ⛔（按单位判定不适用） | 是 | `_panel.custom_minimum_size = Vector2(430, 250)` |
| 513 | `scripts/dev_overlay.gd:20` | UI 文案/数值 | UI 文件 dev_overlay.gd | 0.06, 0.06, 0.09, 0.9 | ⛔（按单位判定不适用） | 否 | `sb.bg_color = Color(0.06, 0.06, 0.09, 0.9)` |
| 514 | `scripts/dev_overlay.gd:21` | UI 文案/数值 | UI 文件 dev_overlay.gd | 0.45, 0.38, 0.22 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(0.45, 0.38, 0.22)` |
| 515 | `scripts/dev_overlay.gd:30` | UI 文案/数值 | UI 文件 dev_overlay.gd | 0.82, 0.86, 0.9 | ⛔（按单位判定不适用） | 否 | `_label.add_theme_color_override("font_color", Color(0.82, 0.86, 0.9))` |
| 516 | `scripts/dev_overlay.gd:45` | UI 文案/数值 | UI 文件 dev_overlay.gd | 0.2 | ⛔（按单位判定不适用） | 否 | `if _acc < 0.2:` |
| 517 | `scripts/dev_overlay.gd:47` | UI 文案/数值 | UI 文件 dev_overlay.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_acc = 0.0` |
| 518 | `scripts/door.gd:20` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 40, 34 | 160.0・136.0 | 是 | `rect.size = Vector2(40, 34)` |
| 519 | `scripts/door.gd:33` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 44, 36 | 176.0・144.0 | 是 | `br.size = Vector2(44, 36)` |
| 520 | `scripts/dungeon.gd:5` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -1, 0, 1, -1, 0…（共 8 个数） | 0.0・-4.0・0.0・4.0・-4.0・0.0 | 是 | `const DIRS := [Vector2i(0, -1), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(1, 0)]` |
| 521 | `scripts/dungeon.gd:6` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 999, 999 | 3996.0・3996.0 | 是 | `const NO_CELL := Vector2i(999, 999)` |
| 522 | `scripts/dungeon.gd:47` | 未定 | 无几何关键字命中 | 0.62 | ⛔（按单位判定不适用） | 是 | `var kind := "combat" if roll < 0.62 else "elite"` |
| 523 | `scripts/dungeon.gd:121` | 未定 | 无几何关键字命中 | 3, 0.5 | ⛔（按单位判定不适用） | 是 | `if cursed_pool.size() >= 3 and rng.randf() < 0.5:` |
| 524 | `scripts/dungeon.gd:130` | 未定 | 无几何关键字命中 | 3, 0.8 | ⛔（按单位判定不适用） | 是 | `if combat_rooms.size() >= 3 and rng.randf() < 0.8:` |
| 525 | `scripts/dungeon.gd:252` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `if d.has_room(c + Vector2i(dx, 0)) and d.has_room(c + Vector2i(0, dy)) \` |
| 526 | `scripts/explosion.gd:17` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `var scale_f: float = get_meta("scale_f", 1.0)` |
| 527 | `scripts/faceless.gd:7` | 无量纲/数值 | 名含非像素关键字 HP | 40.0 | ⛔（按单位判定不适用） | 否 | `var hp := 40.0` |
| 528 | `scripts/faceless.gd:8` | 无量纲/数值 | 名含非像素关键字 HP | 40.0 | ⛔（按单位判定不适用） | 否 | `var max_hp := 40.0` |
| 529 | `scripts/faceless.gd:29` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 18.0 | 72.0 | 是 | `circle.radius = 18.0` |
| 530 | `scripts/faceless.gd:46` | 未定 | 无几何关键字命中 | 18.0 | ⛔（按单位判定不适用） | 是 | `velocity = face * 18.0` |
| 531 | `scripts/faceless.gd:61` | 世界px（候选） | 名含几何关键字 ARC | 120.0, 0.5 | 480.0・2.0 | 否 | `var in_arc := absf(angle_difference(attack_dir.angle(), to_player.angle())) <= deg_to_rad(float(Data.ATTACKS["parry_stri` |
| 532 | `scripts/faceless.gd:62` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `if not hit_done and dist <= 90.0 and in_arc:` |
| 533 | `scripts/faceless.gd:75` | 未定 | 无几何关键字命中 | 0, 0.5 | ⛔（按单位判定不适用） | 是 | `if arms == 0 and hp <= max_hp * 0.5:` |
| 534 | `scripts/faceless.gd:109` | 未定 | 无几何关键字命中 | 1.2, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("melee_hit", 1.2, -8.0)` |
| 535 | `scripts/faceless.gd:113` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `func take_damage(amount: float, _from_dir: Vector2, _crit: bool, _knock_in := 60.0) -> void:` |
| 536 | `scripts/faceless.gd:121` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `hp = maxf(1.0, hp - amount)` |
| 537 | `scripts/faceless.gd:138` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `hp = 1.0` |
| 538 | `scripts/faceless.gd:144` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `Game.boss_hp_changed.emit(0.0, 0.0)` |
| 539 | `scripts/faceless.gd:152` | 未定 | 无几何关键字命中 | 0.32, 0.34, 0.42 | ⛔（按单位判定不适用） | 是 | `var shell := Color(0.32, 0.34, 0.42)` |
| 540 | `scripts/faceless.gd:153` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -12, 17.0 | 0.0・-48.0・68.0 | 是 | `draw_circle(Vector2(0, -12), 17.0, shell)` |
| 541 | `scripts/faceless.gd:154` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -15, 11.0, 0.08, 0.09, 0.13 | 0.0・-60.0・44.0・0.32・0.36・0.52 | 是 | `draw_circle(Vector2(0, -15), 11.0, Color(0.08, 0.09, 0.13))` |
| 542 | `scripts/faceless.gd:155` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -5, -20, 1, -11, 0.55, 0.58…（共 8 个数） | -20.0・-80.0・4.0・-44.0・2.2・2.32 | 是 | `draw_line(Vector2(-5, -20), Vector2(1, -11), Color(0.55, 0.58, 0.7), 1.5)` |
| 543 | `scripts/faceless.gd:156` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, -11, 7, -5, 0.55, 0.58…（共 8 个数） | 4.0・-44.0・28.0・-20.0・2.2・2.32 | 是 | `draw_line(Vector2(1, -11), Vector2(7, -5), Color(0.55, 0.58, 0.7), 1.5)` |
| 544 | `scripts/faceless.gd:158` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.5, 1, 0.7 | ⛔（按单位判定不适用） | 否 | `var angle := -PI * 0.5 + float(i - 1) * 0.7` |
| 545 | `scripts/faceless.gd:160` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -12, 14.0, 0, -12, 30.0…（共 10 个数） | 0.0・-48.0・56.0・0.0・-48.0・120.0 | 是 | `draw_line(Vector2(0, -12) + direction * 14.0, Vector2(0, -12) + direction * 30.0, Color(0.85, 0.82, 0.95), 2.0)` |
| 546 | `scripts/faceless.gd:162` | 未定 | 无几何关键字命中 | 1.0, 54.0 | ⛔（按单位判定不适用） | 是 | `var progress := 1.0 - float(frames) / 54.0` |
| 547 | `scripts/faceless.gd:163` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -12, 24.0, 0.5, 0.5, 24…（共 10 个数） | 0.0・-48.0・96.0・2.0・2.0・96.0 | 是 | `draw_arc(Vector2(0, -12), 24.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 24, Color(1.0, 0.55, 0.25), 2.0)` |
| 548 | `scripts/game_main.gd:59` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 44 | ⛔（按单位判定不适用） | 是 | `const ARENA_W := 44` |
| 549 | `scripts/game_main.gd:60` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 28 | ⛔（按单位判定不适用） | 是 | `const ARENA_H := 28` |
| 550 | `scripts/game_main.gd:61` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 16 | ⛔（按单位判定不适用） | 是 | `const TILE := 16` |
| 551 | `scripts/game_main.gd:62` | 未定 | 无几何关键字命中 | 12 | ⛔（按单位判定不适用） | 是 | `const CAMPAIGN_FLOORS := 12` |
| 552 | `scripts/game_main.gd:63` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 3, 2 | 12.0・8.0 | 是 | `const WALL_COORD := Vector2i(3, 2)` |
| 553 | `scripts/game_main.gd:64` | 无量纲/数值 | 名含非像素关键字 ID | 3, 0 | ⛔（按单位判定不适用） | 否 | `const VOID_COORD := Vector2i(3, 0)` |
| 554 | `scripts/game_main.gd:65` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, 1 | 8.0・4.0 | 是 | `const HAZARD_COORD := Vector2i(2, 1)` |
| 555 | `scripts/game_main.gd:66` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, 2 | 8.0・8.0 | 是 | `const CABLE_COORD := Vector2i(2, 2)` |
| 556 | `scripts/game_main.gd:67` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `const ZOOM := 3.0` |
| 557 | `scripts/game_main.gd:70` | 未定 | 无几何关键字命中 | 0.82, 0.9, 1.14 | ⛔（按单位判定不适用） | 是 | `Color(0.82, 0.9, 1.14),` |
| 558 | `scripts/game_main.gd:71` | 未定 | 无几何关键字命中 | 1.16, 0.85, 0.82 | ⛔（按单位判定不适用） | 是 | `Color(1.16, 0.85, 0.82),` |
| 559 | `scripts/game_main.gd:72` | 未定 | 无几何关键字命中 | 0.85, 1.14, 0.88 | ⛔（按单位判定不适用） | 是 | `Color(0.85, 1.14, 0.88),` |
| 560 | `scripts/game_main.gd:73` | 未定 | 无几何关键字命中 | 1.12, 1.05, 0.8 | ⛔（按单位判定不适用） | 是 | `Color(1.12, 1.05, 0.8),` |
| 561 | `scripts/game_main.gd:110` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _trauma := 0.0` |
| 562 | `scripts/game_main.gd:120` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _smoke_stall_t: float = 0.0` |
| 563 | `scripts/game_main.gd:132` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var enemy_hp_mult := 1.0` |
| 564 | `scripts/game_main.gd:133` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var enemy_speed_mult := 1.0` |
| 565 | `scripts/game_main.gd:134` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var abyss_hp_mult := 1.0` |
| 566 | `scripts/game_main.gd:135` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var abyss_speed_mult := 1.0` |
| 567 | `scripts/game_main.gd:136` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var abyss_dmg_mult := 1.0` |
| 568 | `scripts/game_main.gd:147` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 999, 999 | 3996.0・3996.0 | 是 | `var _smoke_controller_last_room := Vector2i(999, 999)` |
| 569 | `scripts/game_main.gd:150` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var diamond_mult := 1.0` |
| 570 | `scripts/game_main.gd:155` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _theme_t := 0.0` |
| 571 | `scripts/game_main.gd:163` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _spawn_cd := 0.0` |
| 572 | `scripts/game_main.gd:172` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _stall_t := 0.0` |
| 573 | `scripts/game_main.gd:178` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _calamity_saved_diamond_mult := 1.0` |
| 574 | `scripts/game_main.gd:180` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _calamity_saved_ling_mult := 1.0` |
| 575 | `scripts/game_main.gd:183` | 无量纲/数值 | 名含非像素关键字 RATIO | 0.2 | ⛔（按单位判定不适用） | 否 | `var _calamity_frail_ratio := 0.2` |
| 576 | `scripts/game_main.gd:184` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _calamity_speed_mult_applied := 1.0` |
| 577 | `scripts/game_main.gd:187` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _calamity_ling_mult_applied := 1.0` |
| 578 | `scripts/game_main.gd:191` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var ling_mult := 1.0` |
| 579 | `scripts/game_main.gd:193` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _mod_enemy_speed_mult := 1.0` |
| 580 | `scripts/game_main.gd:194` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _mod_diamond_mult := 1.0` |
| 581 | `scripts/game_main.gd:203` | 未定 | 无几何关键字命中 | 2.0, 1.0 | ⛔（按单位判定不适用） | 是 | `Engine.time_scale = 2.0 if _smoke else 1.0` |
| 582 | `scripts/game_main.gd:213` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.5 | 2.0 | 是 | `player.position = Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 583 | `scripts/game_main.gd:230` | 未定 | 无几何关键字命中 | -80.0 | ⛔（按单位判定不适用） | 是 | `p.volume_db = -80.0` |
| 584 | `scripts/game_main.gd:353` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `death_probe.wait_time = 1.0` |
| 585 | `scripts/game_main.gd:361` | 未定 | 无几何关键字命中 | 10.0 | ⛔（按单位判定不适用） | 是 | `player.bullet_dmg_mult = 10.0` |
| 586 | `scripts/game_main.gd:362` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `player.fire_rate_mult = 3.0` |
| 587 | `scripts/game_main.gd:366` | 未定 | 无几何关键字命中 | 50.0 | ⛔（按单位判定不适用） | 是 | `player.bullet_dmg_mult = 50.0` |
| 588 | `scripts/game_main.gd:372` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `player.chain_chance = 0.5` |
| 589 | `scripts/game_main.gd:373` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `player.poison_chance = 0.6` |
| 590 | `scripts/game_main.gd:516` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var ad_hz_walk := float(player._step_plays) / ad_walk_sec if ad_walk_sec > 0.0 else 0.0` |
| 591 | `scripts/game_main.gd:517` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var ad_hz_moving := float(player._step_plays) / ad_moving_sec if ad_moving_sec > 0.0 else 0.0` |
| 592 | `scripts/game_main.gd:518` | 未定 | 无几何关键字命中 | 1.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var ad_hz_ceiling := 1.0 / ad_cycle if ad_cycle > 0.0 else 0.0` |
| 593 | `scripts/game_main.gd:519` | 时间/帧 | 名含时间关键字 FRAME | 60.0 | ⛔（按单位判定不适用） | 否 | `var ad_cycle_frames := int(round(ad_cycle * 60.0))` |
| 594 | `scripts/game_main.gd:534` | 未定 | 无几何关键字命中 | 0.0, 4.0, 4.0, 4.0 | ⛔（按单位判定不适用） | 是 | `[ad_cycle > 0.0 and ad_hz_ceiling < 4.0 and ad_hz_walk < 4.0 and ad_hz_moving < 4.0,` |
| 595 | `scripts/game_main.gd:576` | 未定 | 无几何关键字命中 | 0.0, 2.4 | ⛔（按单位判定不适用） | 是 | `_trauma = maxf(0.0, _trauma - 2.4 * delta)` |
| 596 | `scripts/game_main.gd:578` | 未定 | 无几何关键字命中 | 12.0 | ⛔（按单位判定不适用） | 是 | `var s := _trauma * _trauma * 12.0` |
| 597 | `scripts/game_main.gd:622` | 无量纲/数值 | 名含非像素关键字 HP | 0.0 | ⛔（按单位判定不适用） | 否 | `var enemy_hp: float = float(e.get("hp")) if e.get("hp") != null else 0.0` |
| 598 | `scripts/game_main.gd:629` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_stall_t = 0.0` |
| 599 | `scripts/game_main.gd:630` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `if _stall_t > 8.0 and not get_tree().get_nodes_in_group("enemies").is_empty():` |
| 600 | `scripts/game_main.gd:631` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_stall_t = 0.0` |
| 601 | `scripts/game_main.gd:636` | 无量纲/数值 | 名含非像素关键字 HP | 0.0 | ⛔（按单位判定不适用） | 否 | `var enemy_hp: float = float(e.get("hp")) if e.get("hp") != null else 0.0` |
| 602 | `scripts/game_main.gd:652` | 未定 | 无几何关键字命中 | 10.0 | ⛔（按单位判定不适用） | 是 | `if _smoke_stall_t >= 10.0:` |
| 603 | `scripts/game_main.gd:653` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `if player.global_position.distance_to(_smoke_stall_pos) < 8.0:` |
| 604 | `scripts/game_main.gd:657` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_smoke_stall_t = 0.0` |
| 605 | `scripts/game_main.gd:763` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `faceless._physics_process(1.0 / 60.0)` |
| 606 | `scripts/game_main.gd:769` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `faceless.hp = minf(faceless.hp, faceless.max_hp * 0.5)` |
| 607 | `scripts/game_main.gd:775` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `faceless._physics_process(1.0 / 60.0)` |
| 608 | `scripts/game_main.gd:778` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `faceless._physics_process(1.0 / 60.0)` |
| 609 | `scripts/game_main.gd:791` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `director._physics_process(1.0 / 60.0)` |
| 610 | `scripts/game_main.gd:794` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `director._physics_process(1.0 / 60.0)` |
| 611 | `scripts/game_main.gd:805` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `director._physics_process(1.0 / 60.0)` |
| 612 | `scripts/game_main.gd:829` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 999, 999 | 3996.0・3996.0 | 是 | `if coord == Vector2i(999, 999):` |
| 613 | `scripts/game_main.gd:841` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 999, 999 | 3996.0・3996.0 | 是 | `return Vector2i(999, 999)` |
| 614 | `scripts/game_main.gd:892` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if Game.hitstop_t > 0.0:` |
| 615 | `scripts/game_main.gd:926` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"id": attack_id, "range": float(row.get("range", 0.0)),` |
| 616 | `scripts/game_main.gd:927` | 未定 | 无几何关键字命中 | 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `"arc": float(row.get("arc", 0.0)), "width": float(row.get("width", 2.0)),` |
| 617 | `scripts/game_main.gd:929` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `"edge_alpha": float(row.get("edge_alpha", 1.0)),` |
| 618 | `scripts/game_main.gd:942` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `if direction.length_squared() <= 0.0001:` |
| 619 | `scripts/game_main.gd:952` | 未定 | 无几何关键字命中 | 1.0, 1.0, 240.0 | ⛔（按单位判定不适用） | 是 | `"range": clampf(float(snapshot.get("range", 1.0)), 1.0, 240.0),` |
| 620 | `scripts/game_main.gd:953` | 未定 | 无几何关键字命中 | 1.0, 1.0, 360.0 | ⛔（按单位判定不适用） | 是 | `"arc": clampf(float(snapshot.get("arc", 1.0)), 1.0, 360.0),` |
| 621 | `scripts/game_main.gd:954` | 未定 | 无几何关键字命中 | 2.0, 1.0, 8.0 | ⛔（按单位判定不适用） | 是 | `"width": clampf(float(snapshot.get("width", 2.0)), 1.0, 8.0),` |
| 622 | `scripts/game_main.gd:956` | 未定 | 无几何关键字命中 | 1.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `"edge_alpha": clampf(float(snapshot.get("edge_alpha", 1.0)), 0.0, 1.0),` |
| 623 | `scripts/game_main.gd:1009` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `assert(is_equal_approx(Game.FIXED_DT, 1.0 / 60.0), "R106 tell 必须共用 Game.FIXED_DT")` |
| 624 | `scripts/game_main.gd:1048` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -80, 20 | -320.0・80.0 | 是 | `path = PackedVector2Array([fake_attacker.global_position + Vector2(-80, 20), \` |
| 625 | `scripts/game_main.gd:1049` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -20, 90, 10 | 0.0・-80.0・360.0・40.0 | 是 | `fake_attacker.global_position + Vector2(0, -20), fake_attacker.global_position + Vector2(90, 10)])` |
| 626 | `scripts/game_main.gd:1076` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(float(initial_frames) * Game.FIXED_DT, float(initial_frames) / 60.0), \` |
| 627 | `scripts/game_main.gd:1211` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return "%s\|%s\|%s" % [str(bool(res.get("ok", false))), String(res.get("feel", "")), str(float(res.get("amount", 0.0)))]` |
| 628 | `scripts/game_main.gd:1248` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1, 0, 0 | -4.0・-4.0・0.0・0.0 | 是 | `return Rect2(-1, -1, 0, 0)` |
| 629 | `scripts/game_main.gd:1251` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1, 0, 0 | -4.0・-4.0・0.0・0.0 | 是 | `return Rect2(-1, -1, 0, 0)` |
| 630 | `scripts/game_main.gd:1254` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1, 0, 0 | -4.0・-4.0・0.0・0.0 | 是 | `return Rect2(-1, -1, 0, 0)` |
| 631 | `scripts/game_main.gd:1256` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `var origin := -sz * 0.5 if bool(spr.centered) else Vector2.ZERO` |
| 632 | `scripts/game_main.gd:1285` | 未定 | 无几何关键字命中 | 7.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("讳", "faceless", 7.0, "faceless")) == "true\|full\|7.0", "A1 讳×甲 满伤拦不住")` |
| 633 | `scripts/game_main.gd:1286` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("俗", "goblin", 4.0, "enemy")) == "true\|full\|4.0", "A1 俗×丁 满伤")` |
| 634 | `scripts/game_main.gd:1287` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("俗", "ogre", 9.0, "enemy")) == "true\|cap\|1.0", "A1 俗×丙 封顶 1")` |
| 635 | `scripts/game_main.gd:1288` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("俗", "boss", 9.0, "enemy")) == "false\|dissipate\|0.0", "A1 俗×乙 恒0 散成烟")` |
| 636 | `scripts/game_main.gd:1289` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("俗", "faceless", 9.0, "faceless")) == "false\|silent\|0.0", "A1 俗×甲 恒0 无回应")` |
| 637 | `scripts/game_main.gd:1290` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("术", "goblin", 4.0, "enemy")) == "true\|full\|4.0", "A1 术×丁 满伤")` |
| 638 | `scripts/game_main.gd:1291` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("术", "ogre", 4.0, "enemy")) == "true\|full\|4.0", "A1 术×丙 满伤")` |
| 639 | `scripts/game_main.gd:1292` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("术", "boss", 9.0, "enemy")) == "true\|dissipate\|4.0", "A1 术×乙 减半 9→4")` |
| 640 | `scripts/game_main.gd:1293` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("术", "dragon", 1.0, "enemy")) == "false\|dissipate\|0.0", "A1 术×乙 减半归 0 视同恒0")` |
| 641 | `scripts/game_main.gd:1294` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("术", "faceless", 9.0, "faceless")) == "false\|silent\|0.0", "A1 术×甲 恒0 无回应")` |
| 642 | `scripts/game_main.gd:1295` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("器", "goblin", 6.0, "enemy")) == "true\|full\|6.0", "A1 器×丁 满伤")` |
| 643 | `scripts/game_main.gd:1296` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("器", "boss", 6.0, "enemy")) == "true\|full\|6.0", "A1 器×乙 满伤")` |
| 644 | `scripts/game_main.gd:1297` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(_tr_shot(TraceRank.gate("器", "faceless", 6.0, "faceless")) == "true\|cap\|1.0", "A1 器×甲 只留浅浅一道")` |
| 645 | `scripts/game_main.gd:1301` | 未定 | 无几何关键字命中 | 0, 3.0, 1 | ⛔（按单位判定不适用） | 是 | `if not bool(TraceRank.gate(TraceRank.DEFAULT_FAMILY, String(probe[0]), 3.0, String(probe[1])).get("ok", false)):` |
| 646 | `scripts/game_main.gd:1306` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `if bool(TraceRank.gate(fam, "faceless", 9.0, "faceless").get("ok", false)):` |
| 647 | `scripts/game_main.gd:1376` | 未定 | 无几何关键字命中 | 90.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e0 = _ml_place("goblin", 90.0, 0.0)` |
| 648 | `scripts/game_main.gd:1380` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `e0.take_damage(0.0, Vector2.RIGHT, false)` |
| 649 | `scripts/game_main.gd:1387` | 未定 | 无几何关键字命中 | 90.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e1 = _ml_place("boss", 90.0, 0.0)` |
| 650 | `scripts/game_main.gd:1391` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `e1.take_damage(9.0, Vector2.RIGHT, false)` |
| 651 | `scripts/game_main.gd:1416` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `wd.take_damage(9.0, Vector2.RIGHT, false)` |
| 652 | `scripts/game_main.gd:1424` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `wd.take_damage(9.0, Vector2.RIGHT, false)` |
| 653 | `scripts/game_main.gd:1435` | 未定 | 无几何关键字命中 | 0.0, 9.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(delta_we == 0.0 and delta_wc == 9.0 and wd_lab_b == wd_lab_a and tgt_we == "boss" and tgt_wc == "boss" \` |
| 654 | `scripts/game_main.gd:1440` | 未定 | 无几何关键字命中 | 60.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e2 = _ml_place("boss", 60.0, 0.0)` |
| 655 | `scripts/game_main.gd:1445` | 未定 | 无几何关键字命中 | 52.0, 9.9, 0.5, 0.5, 0.45, 0.9…（共 8 个数） | ⛔（按单位判定不适用） | 是 | `cloud.setup_friendly(52.0, 9.9, 0.5, 0.5, Color(0.45, 0.9, 0.95, 0.5), true)` |
| 656 | `scripts/game_main.gd:1451` | 未定 | 无几何关键字命中 | 1.0, 0.0001, 0.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(absf(float(e2._slow_mult) - 1.0) < 0.0001 and float(e2._slow_t) == 0.0, "V-01(c) 恒0 跳整拍 ⇒ 减速一并吞掉")` |
| 657 | `scripts/game_main.gd:1473` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_trauma = 0.0` |
| 658 | `scripts/game_main.gd:1481` | 未定 | 无几何关键字命中 | 60.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var v12_t = _ml_place("boss", 60.0, 0.0)` |
| 659 | `scripts/game_main.gd:1491` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `and _spawn_cd > 1.0e8 and _trauma == 0.0 and not bool(v12_t.is_physics_processing()), \` |
| 660 | `scripts/game_main.gd:1501` | 世界px（候选） | 名含几何关键字 PAD | 6, 6 | 24.0・24.0 | 否 | `var v12_pad := Vector2(6, 6)` |
| 661 | `scripts/game_main.gd:1502` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2.0 | 8.0 | 是 | `var v12_crop := Rect2(v12_rect_a.position - v12_pad, v12_rect_a.size + v12_pad * 2.0)` |
| 662 | `scripts/game_main.gd:1504` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1, 0, 0 | -4.0・-4.0・0.0・0.0 | 是 | `var v12_lab_rect := Rect2(-1, -1, 0, 0)` |
| 663 | `scripts/game_main.gd:1511` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `str(v12_crop.position.x >= 0.0 and v12_crop.position.y >= 0.0 and v12_crop.end.x <= float(v12_vp.x) and v12_crop.end.y <` |
| 664 | `scripts/game_main.gd:1513` | 未定 | 无几何关键字命中 | 8.0, 8.0 | ⛔（按单位判定不适用） | 是 | `_tr_assert(v12_rect_a.size.x >= 8.0 and v12_rect_a.size.y >= 8.0 and v12_rect_a == v12_rect_b \` |
| 665 | `scripts/game_main.gd:1515` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `and v12_crop.position.x >= 0.0 and v12_crop.position.y >= 0.0 \` |
| 666 | `scripts/game_main.gd:1533` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `v12_t.take_damage(9.0, Vector2.RIGHT, false)` |
| 667 | `scripts/game_main.gd:1545` | 未定 | 无几何关键字命中 | 0.0, 0.0, 9.0, 0, 0, 1 | ⛔（按单位判定不适用） | 是 | `and v12_deltas == [0.0, 0.0, 9.0] and v12_labelplus == [0, 0, 1] \` |
| 668 | `scripts/game_main.gd:1561` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `v12_t.take_damage(9.0, Vector2.RIGHT, false)` |
| 669 | `scripts/game_main.gd:1564` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `var v12_lmod := 1.0 if v12_lab == null else float(v12_lab.modulate.a)` |
| 670 | `scripts/game_main.gd:1565` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1, 0, 0 | -4.0・-4.0・0.0・0.0 | 是 | `var v12_lrect := Rect2(-1, -1, 0, 0) if v12_lab == null else v12_lab.get_global_rect()` |
| 671 | `scripts/game_main.gd:1592` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._swap_t = 0.0` |
| 672 | `scripts/game_main.gd:1598` | 未定 | 无几何关键字命中 | 90.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var wf_e = _ml_place("boss", 90.0, 0.0)` |
| 673 | `scripts/game_main.gd:1601` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `wf_e.take_damage(9.0, Vector2.RIGHT, false)` |
| 674 | `scripts/game_main.gd:1603` | 未定 | 无几何关键字命中 | 9.0, 9, 1 | ⛔（按单位判定不适用） | 是 | `_tr_assert(absf(wf_delta - 9.0) < 1e-9 and trace_events == wf_te + 1 and trace_last_feel == "full", \` |
| 675 | `scripts/game_main.gd:1607` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._swap_t = 0.0` |
| 676 | `scripts/game_main.gd:1611` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._swap_t = 0.0` |
| 677 | `scripts/game_main.gd:1650` | 未定 | 无几何关键字命中 | 60.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e0 = _ml_place("skeleton", 60.0, 0.0)` |
| 678 | `scripts/game_main.gd:1658` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `_tb_assert(absf(float(e0._stun_t) - _trace_beat_seconds(TABOO_STUN_BEATS)) < 0.0001 \` |
| 679 | `scripts/game_main.gd:1659` | 未定 | 无几何关键字命中 | 4.8, 0.001 | ⛔（按单位判定不适用） | 是 | `and absf(float(e0._stun_t) - 4.8) < 0.001, "B2 定身＝24 拍＝4.8 秒")` |
| 680 | `scripts/game_main.gd:1661` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var b1 = _ml_place("skeleton", 40.0, 0.0)` |
| 681 | `scripts/game_main.gd:1662` | 未定 | 无几何关键字命中 | 120.0, 90.0 | ⛔（按单位判定不适用） | 是 | `var b2 = _ml_place("skeleton", 120.0, 90.0)` |
| 682 | `scripts/game_main.gd:1665` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_tb_assert(float(b1._stun_t) > 0.0 and float(b2._stun_t) > 0.0 \` |
| 683 | `scripts/game_main.gd:1666` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `and absf(float(b1._stun_t) - float(b2._stun_t)) < 0.0001, "B2 同名全体响应（出视野也吃）")` |
| 684 | `scripts/game_main.gd:1669` | 未定 | 无几何关键字命中 | 60.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e3 = _ml_place("skeleton", 60.0, 0.0)` |
| 685 | `scripts/game_main.gd:1670` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `e3.hp = 1.0` |
| 686 | `scripts/game_main.gd:1673` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_tb_assert(float(e3.hp) == 1.0 and not bool(e3.dead), "B3 点名⛔致死（V-08）")` |
| 687 | `scripts/game_main.gd:1676` | 未定 | 无几何关键字命中 | 60.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e4 = _ml_place("skeleton", 60.0, 0.0)` |
| 688 | `scripts/game_main.gd:1679` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_tb_assert(float(e4._stun_t) == 0.0, "B4 乙 阶⛔任何定身")` |
| 689 | `scripts/game_main.gd:1685` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_tb_assert(float(e4._stun_t) == 0.0 and trace_last_feel == feel_before, "B5 甲 阶不吃控制、不串痕阶读数")` |
| 690 | `scripts/game_main.gd:1716` | 未定 | 无几何关键字命中 | 4.8, 0.001 | ⛔（按单位判定不适用） | 是 | `_tb_assert(absf(_trace_beat_seconds(TABOO_STUN_BEATS) - 4.8) < 0.001, "B8 拍换算只经 _trace_beat_seconds 一处")` |
| 691 | `scripts/game_main.gd:1754` | 未定 | 无几何关键字命中 | 56.0, 0.7, 0.0001 | ⛔（按单位判定不适用） | 是 | `_ic_assert(INCENSE_SCATTER_RADIUS == 56.0 and absf(INCENSE_SCATTER_SLOW - 0.7) < 0.0001 \` |
| 692 | `scripts/game_main.gd:1757` | 未定 | 无几何关键字命中 | 60, 12.0, 0.001, 24, 4.8, 0.001 | ⛔（按单位判定不适用） | 是 | `_ic_assert(absf(_trace_beat_seconds(60) - 12.0) < 0.001 and absf(_trace_beat_seconds(24) - 4.8) < 0.001, "C1 拍→秒折算")` |
| 693 | `scripts/game_main.gd:1766` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var d1 = _ml_place("skeleton", 40.0, 0.0)` |
| 694 | `scripts/game_main.gd:1775` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 70.0, 0.0 | 280.0・0.0 | 是 | `f.global_position = pl.global_position + Vector2(70.0, 0.0)` |
| 695 | `scripts/game_main.gd:1783` | 未定 | 无几何关键字命中 | 30.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var near = _ml_place("skeleton", 30.0, 0.0)` |
| 696 | `scripts/game_main.gd:1784` | 未定 | 无几何关键字命中 | 120.0, 90.0 | ⛔（按单位判定不适用） | 是 | `_ml_place("skeleton", 120.0, 90.0)` |
| 697 | `scripts/game_main.gd:1786` | 未定 | 无几何关键字命中 | 60.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var blind = _ml_place("skeleton", INCENSE_SIGHT_RADIUS + 60.0, 0.0)` |
| 698 | `scripts/game_main.gd:1791` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var yin = _ml_place("skeleton", 40.0, 0.0)` |
| 699 | `scripts/game_main.gd:1792` | 未定 | 无几何关键字命中 | 40.0, 90.0 | ⛔（按单位判定不适用） | 是 | `var yang = _ml_place("goblin", 40.0, 90.0)` |
| 700 | `scripts/game_main.gd:1793` | 未定 | 无几何关键字命中 | 90.0, 200.0 | ⛔（按单位判定不适用） | 是 | `var out = _ml_place("skeleton", 90.0, 200.0)` |
| 701 | `scripts/game_main.gd:1798` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `_ic_assert(absf(float(yin._slow_mult) - INCENSE_SCATTER_SLOW) < 0.0001, "C6 阴性×0.7")` |
| 702 | `scripts/game_main.gd:1799` | 未定 | 无几何关键字命中 | 0.0001 | ⛔（按单位判定不适用） | 是 | `_ic_assert(absf(float(yin._slow_t) - _trace_beat_seconds(INCENSE_SCATTER_BEATS)) < 0.0001, "C6 减速 60 拍＝12 秒")` |
| 703 | `scripts/game_main.gd:1800` | 未定 | 无几何关键字命中 | 1.0, 0.0001, 0.0 | ⛔（按单位判定不适用） | 是 | `_ic_assert(absf(float(yang._slow_mult) - 1.0) < 0.0001 and float(yang._slow_t) == 0.0, "C6 阳性不吃撒香")` |
| 704 | `scripts/game_main.gd:1801` | 未定 | 无几何关键字命中 | 1.0, 0.0001 | ⛔（按单位判定不适用） | 是 | `_ic_assert(absf(float(out._slow_mult) - 1.0) < 0.0001, "C6 半径 56 外不吃撒香")` |
| 705 | `scripts/game_main.gd:1806` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 20.0, 0.0 | 80.0・0.0 | 是 | `f2.global_position = pl.global_position + Vector2(20.0, 0.0)` |
| 706 | `scripts/game_main.gd:1909` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_hp_mult = 1.0` |
| 707 | `scripts/game_main.gd:1910` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_speed_mult = 1.0` |
| 708 | `scripts/game_main.gd:1911` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_dmg_mult = 1.0` |
| 709 | `scripts/game_main.gd:1974` | 未定 | 无几何关键字命中 | 1.0, 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(abyss_hp_mult == 1.0 and abyss_speed_mult == 1.0 and abyss_dmg_mult == 1.0,` |
| 710 | `scripts/game_main.gd:1988` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_hp_mult = 1.0` |
| 711 | `scripts/game_main.gd:1989` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_speed_mult = 1.0` |
| 712 | `scripts/game_main.gd:1990` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_dmg_mult = 1.0` |
| 713 | `scripts/game_main.gd:2009` | 未定 | 无几何关键字命中 | 1.0, 1, 0.12, 1.0, 1, 0.55 | ⛔（按单位判定不适用） | 是 | `var baseline := base_hp * (1.0 + 1 * 0.12) * (1.0 + 1 * 0.55) * enemy_hp_mult` |
| 714 | `scripts/game_main.gd:2035` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player._invuln_t = 0.0` |
| 715 | `scripts/game_main.gd:2072` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `if not _calamity_forced and rolled > 0.15:` |
| 716 | `scripts/game_main.gd:2082` | 未定 | 无几何关键字命中 | 0.9, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("calamity", 0.9, -6.0)` |
| 717 | `scripts/game_main.gd:2091` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `"vein": return 0.1` |
| 718 | `scripts/game_main.gd:2092` | 未定 | 无几何关键字命中 | 0.4 | ⛔（按单位判定不适用） | 是 | `"silent": return 0.4` |
| 719 | `scripts/game_main.gd:2093` | 未定 | 无几何关键字命中 | 0.2 | ⛔（按单位判定不适用） | 是 | `return 0.2` |
| 720 | `scripts/game_main.gd:2103` | 未定 | 无几何关键字命中 | 100.0, 1 | ⛔（按单位判定不适用） | 是 | `return "虚弱（生命上限 -%d%%）" % int(round(100.0 * float(_calamity_frail_cut) / float(maxi(1, player.max_hp + _calamity_frail_c` |
| 721 | `scripts/game_main.gd:2106` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `if _calamity_speed_mult_applied <= 1.0:` |
| 722 | `scripts/game_main.gd:2108` | 未定 | 无几何关键字命中 | 1.0, 100.0 | ⛔（按单位判定不适用） | 是 | `return "狂乱（敌人加速 %d%%）" % int(round((_calamity_speed_mult_applied - 1.0) * 100.0))` |
| 723 | `scripts/game_main.gd:2112` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `if _calamity_ling_mult_applied >= 1.0:` |
| 724 | `scripts/game_main.gd:2114` | 未定 | 无几何关键字命中 | 1.0, 100.0 | ⛔（按单位判定不适用） | 是 | `return "灵光枯竭（灵光回复 -%d%%）" % int(round((1.0 - _calamity_ling_mult_applied) * 100.0))` |
| 725 | `scripts/game_main.gd:2116` | 未定 | 无几何关键字命中 | 0.001 | ⛔（按单位判定不适用） | 是 | `var base: float = maxf(_calamity_saved_diamond_mult, 0.001)` |
| 726 | `scripts/game_main.gd:2117` | 未定 | 无几何关键字命中 | 1.0, 0.7 | ⛔（按单位判定不适用） | 是 | `var ore_cut := 1.0 - 0.7 / base` |
| 727 | `scripts/game_main.gd:2119` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if ore_cut <= 0.0:` |
| 728 | `scripts/game_main.gd:2121` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `return "残响枯竭（残响掉落 -%d%%）" % int(round(ore_cut * 100.0))` |
| 729 | `scripts/game_main.gd:2148` | 未定 | 无几何关键字命中 | 1.45 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.45` |
| 730 | `scripts/game_main.gd:2150` | 未定 | 无几何关键字命中 | 1.4 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.4` |
| 731 | `scripts/game_main.gd:2152` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.25` |
| 732 | `scripts/game_main.gd:2159` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `ling_mult = 0.7` |
| 733 | `scripts/game_main.gd:2166` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `Game.main.diamond_mult = minf(Game.main.diamond_mult, 0.7)` |
| 734 | `scripts/game_main.gd:2179` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.0` |
| 735 | `scripts/game_main.gd:2186` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 736 | `scripts/game_main.gd:2190` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_saved_diamond_mult = 1.0` |
| 737 | `scripts/game_main.gd:2192` | 未定 | 无几何关键字命中 | 0.2 | ⛔（按单位判定不适用） | 是 | `_calamity_frail_ratio = 0.2` |
| 738 | `scripts/game_main.gd:2193` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_speed_mult_applied = 1.0` |
| 739 | `scripts/game_main.gd:2194` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_ling_mult_applied = 1.0` |
| 740 | `scripts/game_main.gd:2195` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.0` |
| 741 | `scripts/game_main.gd:2220` | 未定 | 无几何关键字命中 | 4, 1.0, 10.0 | ⛔（按单位判定不适用） | 是 | `[4, "frail", 1.0, 10.0, "vein"],` |
| 742 | `scripts/game_main.gd:2221` | 未定 | 无几何关键字命中 | 7, 4.0, 10.0 | ⛔（按单位判定不适用） | 是 | `[7, "frail", 4.0, 10.0, "silent"],` |
| 743 | `scripts/game_main.gd:2222` | 未定 | 无几何关键字命中 | 10, 1.45, 1.0 | ⛔（按单位判定不适用） | 是 | `[10, "frenzy", 1.45, 1.0, "swamp"],` |
| 744 | `scripts/game_main.gd:2223` | 未定 | 无几何关键字命中 | 9, 1.4, 1.0 | ⛔（按单位判定不适用） | 是 | `[9, "frenzy", 1.4, 1.0, "ice"],` |
| 745 | `scripts/game_main.gd:2267` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.0` |
| 746 | `scripts/game_main.gd:2268` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 1.0` |
| 747 | `scripts/game_main.gd:2269` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 748 | `scripts/game_main.gd:2278` | 未定 | 无几何关键字命中 | -1.0 | ⛔（按单位判定不适用） | 是 | `return -1.0` |
| 749 | `scripts/game_main.gd:2294` | 未定 | 无几何关键字命中 | 2.0, 10.0 | ⛔（按单位判定不适用） | 是 | `"frail": return [2.0, 10.0]` |
| 750 | `scripts/game_main.gd:2295` | 未定 | 无几何关键字命中 | 1.25, 1.0 | ⛔（按单位判定不适用） | 是 | `"frenzy": return [1.25, 1.0]` |
| 751 | `scripts/game_main.gd:2296` | 未定 | 无几何关键字命中 | 0.7, 1.0 | ⛔（按单位判定不适用） | 是 | `"scarce_ling": return [0.7, 1.0]` |
| 752 | `scripts/game_main.gd:2297` | 未定 | 无几何关键字命中 | 0.7, 1.0 | ⛔（按单位判定不适用） | 是 | `"scarce_ore": return [0.7, 1.0]` |
| 753 | `scripts/game_main.gd:2298` | 未定 | 无几何关键字命中 | -1.0, -1.0 | ⛔（按单位判定不适用） | 是 | `return [-1.0, -1.0]` |
| 754 | `scripts/game_main.gd:2312` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 755 | `scripts/game_main.gd:2317` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.25` |
| 756 | `scripts/game_main.gd:2322` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 757 | `scripts/game_main.gd:2331` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.enemy_speed_mult = 1.0` |
| 758 | `scripts/game_main.gd:2336` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `Game.enemy_speed_mult = 1.25` |
| 759 | `scripts/game_main.gd:2426` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_enemy_speed_mult = 1.0` |
| 760 | `scripts/game_main.gd:2427` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.0` |
| 761 | `scripts/game_main.gd:2436` | 未定 | 无几何关键字命中 | 10.0, 10.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(player.max_hp, 10.0), "④换层时序 frail: max_hp 还原", player.max_hp, 10.0)` |
| 762 | `scripts/game_main.gd:2444` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(ling_mult, 1.0), "④换层时序 ammo: mag_cap 还原", ling_mult, 1.0)` |
| 763 | `scripts/game_main.gd:2453` | 未定 | 无几何关键字命中 | 1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑮1 ④ore 换层 clear 后、主题重建前 diamond==1.5", diamond_mult, 1.5)` |
| 764 | `scripts/game_main.gd:2456` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.0), "④换层时序 ore@pressure: 主题重建后回落 _mod_*（段级归一 1.0）", diamond_mult, 1.0)` |
| 765 | `scripts/game_main.gd:2464` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(Game.calamity_speed_mult, 1.0), "④换层时序 frenzy: 敌速还原", Game.calamity_speed_mult, 1.0)` |
| 766 | `scripts/game_main.gd:2550` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `ap_exp = 0.7` |
| 767 | `scripts/game_main.gd:2551` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `cl_exp = 1.5` |
| 768 | `scripts/game_main.gd:2578` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 1.5` |
| 769 | `scripts/game_main.gd:2579` | 未定 | 无几何关键字命中 | 1.7 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.7` |
| 770 | `scripts/game_main.gd:2582` | 未定 | 无几何关键字命中 | 1.5, 1.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5) and is_equal_approx(ling_mult, 1.7),` |
| 771 | `scripts/game_main.gd:2596` | 无量纲/数值 | 名含非像素关键字 ID | 2, 1.0 | ⛔（按单位判定不适用） | 否 | `var frail_side := _calamity_frail_cut == 2 and is_equal_approx(Game.calamity_speed_mult, 1.0)` |
| 772 | `scripts/game_main.gd:2603` | 无量纲/数值 | 名含非像素关键字 ID | 1.25, 10 | ⛔（按单位判定不适用） | 否 | `var frenzy_side: bool = is_equal_approx(Game.calamity_speed_mult, 1.25) and player.max_hp == 10` |
| 773 | `scripts/game_main.gd:2657` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(purify_still == "scarce_ore" and is_equal_approx(purify_dm, 1.0),` |
| 774 | `scripts/game_main.gd:2681` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_enemy_speed_mult = 1.0` |
| 775 | `scripts/game_main.gd:2682` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.0` |
| 776 | `scripts/game_main.gd:2691` | 未定 | 无几何关键字命中 | 1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑮2 ⑥4 换层 clear 后、主题重建前 diamond==1.5", diamond_mult, 1.5)` |
| 777 | `scripts/game_main.gd:2694` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.0), "⑥4 6→7 主题重建后 diamond_mult 回落 _mod_*（段级归一 1.0）", diamond_mult, 1.0)` |
| 778 | `scripts/game_main.gd:2703` | 未定 | 无几何关键字命中 | 1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑥5 净化路径 6 层 diamond_mult 精确还原==saved(1.5)", diamond_mult, 1.5)` |
| 779 | `scripts/game_main.gd:2730` | 未定 | 无几何关键字命中 | 1.45 | ⛔（按单位判定不适用） | 是 | `_ct_assert(n10 == "狂乱（敌人加速 45%）" and is_equal_approx(Game.calamity_speed_mult, 1.45), "⑦frenzy 实值", "%s speed=%s" % [n10` |
| 780 | `scripts/game_main.gd:2741` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(n8 == "灵光枯竭（灵光回复 -30%）" and is_equal_approx(ling_mult, 0.7), "⑦ammo 实值", "%s ling=%s" % [n8, ling_mult], "-30` |
| 781 | `scripts/game_main.gd:2750` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(n6 == "残响枯竭（残响掉落 -53%）" and is_equal_approx(diamond_mult, 0.7), "⑦ore 实值@pressure", "%s dm=%s" % [n6, diamond` |
| 782 | `scripts/game_main.gd:2771` | 未定 | 无几何关键字命中 | 0.7, 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(ore_apply, 0.7), "③B f8×ore 段1 施加=0.7", ore_apply, 0.7)` |
| 783 | `scripts/game_main.gd:2781` | 未定 | 无几何关键字命中 | 3, 0.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(ore_mono and is_equal_approx(ore_seq[3], 0.5),` |
| 784 | `scripts/game_main.gd:2787` | 未定 | 无几何关键字命中 | 0.5, 0.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 0.5), "③B f8×ore 段3 下限钳制", diamond_mult, 0.5)` |
| 785 | `scripts/game_main.gd:2791` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.0), "③B f8×ore 段4 换层还原=saved", diamond_mult, 1.0)` |
| 786 | `scripts/game_main.gd:2796` | 未定 | 无几何关键字命中 | 0.7, 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 0.7), "③B f8×ore 段5 再施加=初值", diamond_mult, 0.7)` |
| 787 | `scripts/game_main.gd:2801` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_enemy_speed_mult = 1.0` |
| 788 | `scripts/game_main.gd:2802` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.0` |
| 789 | `scripts/game_main.gd:2809` | 未定 | 无几何关键字命中 | 1.3, 6, 1.0 | ⛔（按单位判定不适用） | 是 | `var we8: float = 1.3 if int(f) == 6 else 1.0` |
| 790 | `scripts/game_main.gd:2810` | 未定 | 无几何关键字命中 | 1.5, 6, 1.0 | ⛔（按单位判定不适用） | 是 | `var wd8: float = 1.5 if int(f) == 6 else 1.0` |
| 791 | `scripts/game_main.gd:2816` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.25, 1.0, 1.0, 0.7 | 5.0・4.0・4.0・2.8 | 是 | `var og_table := {"rage": Vector2(1.25, 1.0), "barren": Vector2(1.0, 0.7),` |
| 792 | `scripts/game_main.gd:2817` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.0, 1.5, 1.0, 1.0 | 4.0・6.0・4.0・4.0 | 是 | `"swarm": Vector2(1.0, 1.5), "none": Vector2(1.0, 1.0),` |
| 793 | `scripts/game_main.gd:2818` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.0, 1.0, 1.0, 1.0 | 4.0・4.0・4.0・4.0 | 是 | `"overload": Vector2(1.0, 1.0), "glass": Vector2(1.0, 1.0)}` |
| 794 | `scripts/game_main.gd:2819` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.0, 1.0 | 4.0・4.0 | 是 | `var want_pair: Vector2 = og_table.get(modifier, Vector2(1.0, 1.0))` |
| 795 | `scripts/game_main.gd:2825` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `_mod_enemy_speed_mult = 1.25` |
| 796 | `scripts/game_main.gd:2828` | 未定 | 无几何关键字命中 | 1.3, 1.3 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(enemy_speed_mult, 1.3), "⑩a rage×pressure（maxf 掩蔽组）", enemy_speed_mult, 1.3)` |
| 797 | `scripts/game_main.gd:2829` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 0.7` |
| 798 | `scripts/game_main.gd:2832` | 未定 | 无几何关键字命中 | 1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑩b barren×pressure（maxf 掩蔽组）", diamond_mult, 1.5)` |
| 799 | `scripts/game_main.gd:2833` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.5` |
| 800 | `scripts/game_main.gd:2836` | 未定 | 无几何关键字命中 | 1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑩c swarm×pressure（maxf 掩蔽组）", diamond_mult, 1.5)` |
| 801 | `scripts/game_main.gd:2838` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `_mod_enemy_speed_mult = 1.25` |
| 802 | `scripts/game_main.gd:2841` | 未定 | 无几何关键字命中 | 1.25, 1.25 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(enemy_speed_mult, 1.25), "⑪a rage@第7层（C1 正面靶子）", enemy_speed_mult, 1.25)` |
| 803 | `scripts/game_main.gd:2842` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 0.7` |
| 804 | `scripts/game_main.gd:2845` | 未定 | 无几何关键字命中 | 0.7, 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 0.7), "⑪b barren@第7层（C1 正面靶子）", diamond_mult, 0.7)` |
| 805 | `scripts/game_main.gd:2846` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.5` |
| 806 | `scripts/game_main.gd:2849` | 未定 | 无几何关键字命中 | 1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑪c swarm@第7层（C1 正面靶子）", diamond_mult, 1.5)` |
| 807 | `scripts/game_main.gd:2851` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `_mod_enemy_speed_mult = 1.25` |
| 808 | `scripts/game_main.gd:2852` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 0.7` |
| 809 | `scripts/game_main.gd:2857` | 未定 | 无几何关键字命中 | 1.25, 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(enemy_speed_mult, 1.25) and is_equal_approx(diamond_mult, 0.7),` |
| 810 | `scripts/game_main.gd:2870` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 220, 0 | 880.0・0.0 | 是 | `var pos13: Vector2 = Game.main.clamp_to_arena(player.global_position + Vector2(220, 0))` |
| 811 | `scripts/game_main.gd:2871` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 812 | `scripts/game_main.gd:2875` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 100, 0 | 400.0・0.0 | 是 | `bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))` |
| 813 | `scripts/game_main.gd:2877` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `_ct_assert(float(pa13[0]) > 0.0 and is_equal_approx(float(pa13[1]) / float(pa13[0]), 1.25),` |
| 814 | `scripts/game_main.gd:2879` | 未定 | 无几何关键字命中 | 1, 0, 0.0001, 0 | ⛔（按单位判定不适用） | 是 | `"ratio=%.4f v0=%s" % [float(pa13[1]) / maxf(float(pa13[0]), 0.0001), pa13[0]], "1.2500 且 v0>0")` |
| 815 | `scripts/game_main.gd:2883` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 5000, 0 | 20000.0・0.0 | 是 | `player.trail.append(player.global_position + Vector2(5000, 0))` |
| 816 | `scripts/game_main.gd:2884` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `s13._echo_t = 0.0` |
| 817 | `scripts/game_main.gd:2886` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `_ct_assert(float(pb13[0]) > 0.0 and is_equal_approx(float(pb13[1]) / float(pb13[0]), 1.25),` |
| 818 | `scripts/game_main.gd:2888` | 未定 | 无几何关键字命中 | 1, 0, 0.0001, 0 | ⛔（按单位判定不适用） | 是 | `"ratio=%.4f v0=%s" % [float(pb13[1]) / maxf(float(pb13[0]), 0.0001), pb13[0]], "1.2500 且 v0>0")` |
| 819 | `scripts/game_main.gd:2892` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `s13._echo_t = 3.0` |
| 820 | `scripts/game_main.gd:2894` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `_ct_assert(float(pc13[0]) > 0.0 and is_equal_approx(float(pc13[1]) / float(pc13[0]), 1.25),` |
| 821 | `scripts/game_main.gd:2896` | 未定 | 无几何关键字命中 | 1, 0, 0.0001, 0 | ⛔（按单位判定不适用） | 是 | `"ratio=%.4f v0=%s" % [float(pc13[1]) / maxf(float(pc13[0]), 0.0001), pc13[0]], "1.2500 且 v0>0")` |
| 822 | `scripts/game_main.gd:2900` | 未定 | 无几何关键字命中 | 2.9 | ⛔（按单位判定不适用） | 是 | `s13._echo_t = 2.9` |
| 823 | `scripts/game_main.gd:2902` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `_ct_assert(float(pd13[0]) > 0.0 and is_equal_approx(float(pd13[1]) / float(pd13[0]), 1.25),` |
| 824 | `scripts/game_main.gd:2904` | 未定 | 无几何关键字命中 | 1, 0, 0.0001, 0 | ⛔（按单位判定不适用） | 是 | `"ratio=%.4f v0=%s" % [float(pd13[1]) / maxf(float(pd13[0]), 0.0001), pd13[0]], "1.2500 且 v0>0")` |
| 825 | `scripts/game_main.gd:2907` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 826 | `scripts/game_main.gd:2912` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 100, 0 | 400.0・0.0 | 是 | `bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))` |
| 827 | `scripts/game_main.gd:2914` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `if not (float(w14a[0]) > 0.0 and is_equal_approx(float(w14a[1]) / float(w14a[0]), 1.25)):` |
| 828 | `scripts/game_main.gd:2918` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 5000, 0 | 20000.0・0.0 | 是 | `player.trail.append(player.global_position + Vector2(5000, 0))` |
| 829 | `scripts/game_main.gd:2919` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `s13._echo_t = 0.0` |
| 830 | `scripts/game_main.gd:2921` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `if not (float(w14b[0]) > 0.0 and is_equal_approx(float(w14b[1]) / float(w14b[0]), 1.25)):` |
| 831 | `scripts/game_main.gd:2925` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `s13._echo_t = 3.0` |
| 832 | `scripts/game_main.gd:2927` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `if not (float(w14c[0]) > 0.0 and is_equal_approx(float(w14c[1]) / float(w14c[0]), 1.25)):` |
| 833 | `scripts/game_main.gd:2931` | 未定 | 无几何关键字命中 | 2.9 | ⛔（按单位判定不适用） | 是 | `s13._echo_t = 2.9` |
| 834 | `scripts/game_main.gd:2933` | 未定 | 无几何关键字命中 | 0, 0.0, 1, 0, 1.25 | ⛔（按单位判定不适用） | 是 | `if not (float(w14d[0]) > 0.0 and is_equal_approx(float(w14d[1]) / float(w14d[0]), 1.25)):` |
| 835 | `scripts/game_main.gd:2943` | 未定 | 无几何关键字命中 | 1.25, 1.0 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(enemy_speed_mult, 1.25) and is_equal_approx(diamond_mult, 1.0)` |
| 836 | `scripts/game_main.gd:2944` | 未定 | 无几何关键字命中 | 1.25, 1.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(_mod_enemy_speed_mult, 1.25) and is_equal_approx(_mod_diamond_mult, 1.0),` |
| 837 | `scripts/game_main.gd:2948` | 未定 | 无几何关键字命中 | 1.0, 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(enemy_speed_mult, 1.0) and is_equal_approx(diamond_mult, 0.7)` |
| 838 | `scripts/game_main.gd:2949` | 未定 | 无几何关键字命中 | 1.0, 0.7 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(_mod_enemy_speed_mult, 1.0) and is_equal_approx(_mod_diamond_mult, 0.7),` |
| 839 | `scripts/game_main.gd:2953` | 未定 | 无几何关键字命中 | 1.0, 1.5 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(enemy_speed_mult, 1.0) and is_equal_approx(diamond_mult, 1.5)` |
| 840 | `scripts/game_main.gd:2954` | 未定 | 无几何关键字命中 | 1.0, 1.5 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(_mod_enemy_speed_mult, 1.0) and is_equal_approx(_mod_diamond_mult, 1.5),` |
| 841 | `scripts/game_main.gd:2960` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `if not (is_equal_approx(enemy_speed_mult, 1.0) and is_equal_approx(diamond_mult, 1.0)` |
| 842 | `scripts/game_main.gd:2961` | 未定 | 无几何关键字命中 | 1.0, 1.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(_mod_enemy_speed_mult, 1.0) and is_equal_approx(_mod_diamond_mult, 1.0)):` |
| 843 | `scripts/game_main.gd:2985` | 未定 | 无几何关键字命中 | 0.1, 0.1 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(_calamity_frail_ratio, 0.1), "G03 f12 frail 比例==vein 实值 0.1（实读 _frail_ratio vein 支）", _calami` |
| 844 | `scripts/game_main.gd:2986` | 未定 | 无几何关键字命中 | 1.0, 1 | ⛔（按单位判定不适用） | 是 | `_ct_assert(float(g_old_hp - player.max_hp) == 1.0, "G04 f12 实际削减==1（10×0.1，maxi(1,…) 钳）", g_old_hp - player.max_hp, 1)` |
| 845 | `scripts/game_main.gd:3004` | 未定 | 无几何关键字命中 | 100.0, 1 | ⛔（按单位判定不适用） | 是 | `var h_pct := int(round(100.0 * float(h_cut) / float(maxi(1, h_old))))` |
| 846 | `scripts/game_main.gd:3023` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 0.7` |
| 847 | `scripts/game_main.gd:3028` | 未定 | 无几何关键字命中 | 0.7, 0.7 | ⛔（按单位判定不适用） | 是 | `_ct_assert(is_equal_approx(_calamity_saved_diamond_mult, 0.7), "H06 前提守卫（恒过）：构造真的在 base=0.7", _calamity_saved_diamond_mu` |
| 848 | `scripts/game_main.gd:3056` | 未定 | 无几何关键字命中 | 0.2 | ⛔（按单位判定不适用） | 是 | `_calamity_frail_ratio = 0.2` |
| 849 | `scripts/game_main.gd:3058` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_saved_diamond_mult = 1.0` |
| 850 | `scripts/game_main.gd:3059` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_saved_ling_mult = 1.0` |
| 851 | `scripts/game_main.gd:3094` | 未定 | 无几何关键字命中 | 1.6 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.6` |
| 852 | `scripts/game_main.gd:3102` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_speed_mult_applied = 1.0` |
| 853 | `scripts/game_main.gd:3105` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `_calamity_speed_mult_applied = 1.25` |
| 854 | `scripts/game_main.gd:3117` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `ling_mult = 0.9` |
| 855 | `scripts/game_main.gd:3131` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_ling_mult_applied = 1.0` |
| 856 | `scripts/game_main.gd:3134` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_calamity_ling_mult_applied = 0.7` |
| 857 | `scripts/game_main.gd:3138` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.0` |
| 858 | `scripts/game_main.gd:3139` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 1.0` |
| 859 | `scripts/game_main.gd:3148` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 1.2` |
| 860 | `scripts/game_main.gd:3154` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 1.0` |
| 861 | `scripts/game_main.gd:3163` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_mod_diamond_mult = 0.7` |
| 862 | `scripts/game_main.gd:3164` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 0.7` |
| 863 | `scripts/game_main.gd:3174` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_calamity_saved_diamond_mult = 1.0` |
| 864 | `scripts/game_main.gd:3175` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `_calamity_speed_mult_applied = 1.25` |
| 865 | `scripts/game_main.gd:3176` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_calamity_ling_mult_applied = 0.7` |
| 866 | `scripts/game_main.gd:3207` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 3, 4, 3, 5, 4, 4…（共 8 个数） | 12.0・16.0・12.0・20.0・16.0・16.0 | 是 | `const _S32_EIGHT := [Vector2i(3, 4), Vector2i(3, 5), Vector2i(4, 4), Vector2i(0, 1),` |
| 867 | `scripts/game_main.gd:3208` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -2, 7, 7, -3, 1, 1…（共 8 个数） | -8.0・28.0・28.0・-12.0・4.0・4.0 | 是 | `Vector2i(-2, 7), Vector2i(7, -3), Vector2i(1, 1), Vector2i(20, 20)]` |
| 868 | `scripts/game_main.gd:3268` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return 0.0` |
| 869 | `scripts/game_main.gd:3354` | 未定 | 无几何关键字命中 | 0.99 | ⛔（按单位判定不适用） | 是 | `_s32_assert(r1 >= 0.99, "S1 ice pref命中率", "%.4f" % r1, ">=0.99 (1.0000)")` |
| 870 | `scripts/game_main.gd:3358` | 未定 | 无几何关键字命中 | 0.05, 0.20 | ⛔（按单位判定不适用） | 是 | `_s32_assert(r2 >= 0.05 and r2 <= 0.20, "S2 ice down压低未消失", "%.4f" % r2, "[0.05,0.20] (0.1077)")` |
| 871 | `scripts/game_main.gd:3363` | 未定 | 无几何关键字命中 | 0.99, 0.05, 0.20 | ⛔（按单位判定不适用） | 是 | `_s32_assert(r3h >= 0.99 and r3w >= 0.05 and r3w <= 0.20, "S3 toxic交叉",` |
| 872 | `scripts/game_main.gd:3370` | 未定 | 无几何关键字命中 | 0.70, 0.70, 0.20, 0.36 | ⛔（按单位判定不适用） | 是 | `_s32_assert(r4o >= 0.70 and r4w >= 0.70 and r4g >= 0.20 and r4g <= 0.36, "S4 vein双pref+down",` |
| 873 | `scripts/game_main.gd:3377` | 未定 | 无几何关键字命中 | 0.22, 0.33 | ⛔（按单位判定不适用） | 是 | `if rr < 0.22 or rr > 0.33:` |
| 874 | `scripts/game_main.gd:3406` | 未定 | 无几何关键字命中 | 0.99, 0.0 | ⛔（按单位判定不适用） | 是 | `_s32_assert(m5w >= 0.99 and m5p == 0.0, "M5 pressure首轮单向上行",` |
| 875 | `scripts/game_main.gd:3413` | 未定 | 无几何关键字命中 | 0.99, 0.05, 0.20, 0 | ⛔（按单位判定不适用） | 是 | `_s32_assert(m6w >= 0.99 and m6p >= 0.05 and m6p <= 0.20 and m6s == 0, "M6 pressure第14层双向",` |
| 876 | `scripts/game_main.gd:3418` | 未定 | 无几何关键字命中 | 0.99 | ⛔（按单位判定不适用） | 是 | `_s32_assert(m7 >= 0.99, "M7 silent灾祸 purify唯一", "%.4f" % m7, ">=0.99")` |
| 877 | `scripts/game_main.gd:3443` | 未定 | 无几何关键字命中 | 0.99, 10 | ⛔（按单位判定不适用） | 是 | `_s32_assert(m9h >= 0.99 and m9n == 10, "M9 vines down空≠只卖heal",` |
| 878 | `scripts/game_main.gd:3496` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `var d3_f1 := _shrine_offers_for(Vector2i(0, 0)).size()` |
| 879 | `scripts/game_main.gd:3498` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `var d3_f2 := _shrine_offers_for(Vector2i(0, 0)).size()` |
| 880 | `scripts/game_main.gd:3783` | 未定 | 无几何关键字命中 | 2000.0, 1.5 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(float(s7a) / 2000.0, 1.5) \` |
| 881 | `scripts/game_main.gd:3784` | 未定 | 无几何关键字命中 | 2000.0, 1.25 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(float(s7b) / 2000.0, 1.25) \` |
| 882 | `scripts/game_main.gd:3785` | 未定 | 无几何关键字命中 | 2000.0, 1.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(float(s7c) / 2000.0, 1.0)` |
| 883 | `scripts/game_main.gd:3829` | 无量纲/数值 | 名含非像素关键字 RATIO | 0, 0.0 | ⛔（按单位判定不适用） | 否 | `var sc9_ratio := float(sc9_p0) / float(sc9_n) if sc9_n > 0 else 0.0` |
| 884 | `scripts/game_main.gd:3830` | 未定 | 无几何关键字命中 | 0, 0, 0.99 | ⛔（按单位判定不适用） | 是 | `_scl_assert(sc9_p9 == 0 and sc9_p7 == 0 and sc9_ratio >= 0.99, "SC9",` |
| 885 | `scripts/game_main.gd:3862` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.25, 1.0 | 5.0・4.0 | 是 | `return Vector2(1.25, 1.0)` |
| 886 | `scripts/game_main.gd:3864` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.0, 0.7 | 4.0・2.8 | 是 | `return Vector2(1.0, 0.7)` |
| 887 | `scripts/game_main.gd:3866` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.0, 1.5 | 4.0・6.0 | 是 | `return Vector2(1.0, 1.5)` |
| 888 | `scripts/game_main.gd:3868` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1.0, 1.0 | 4.0・4.0 | 是 | `return Vector2(1.0, 1.0)` |
| 889 | `scripts/game_main.gd:3884` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `enemy_hp_mult = 1.0` |
| 890 | `scripts/game_main.gd:3885` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `enemy_speed_mult = 1.0` |
| 891 | `scripts/game_main.gd:3886` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_hp_mult = 1.0` |
| 892 | `scripts/game_main.gd:3887` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_speed_mult = 1.0` |
| 893 | `scripts/game_main.gd:3888` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_dmg_mult = 1.0` |
| 894 | `scripts/game_main.gd:3889` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `diamond_mult = 1.0` |
| 895 | `scripts/game_main.gd:3893` | 未定 | 无几何关键字命中 | 0.85 | ⛔（按单位判定不适用） | 是 | `enemy_hp_mult = 0.85` |
| 896 | `scripts/game_main.gd:3897` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `player.skill_cd_mult = 0.6` |
| 897 | `scripts/game_main.gd:3901` | 未定 | 无几何关键字命中 | 0.2, 0.8 | ⛔（按单位判定不适用） | 是 | `player.crit_chance = minf(player.crit_chance + 0.2, 0.8)` |
| 898 | `scripts/game_main.gd:3902` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `player.speed_base *= 0.9` |
| 899 | `scripts/game_main.gd:3926` | 未定 | 无几何关键字命中 | 0.42 | ⛔（按单位判定不适用） | 是 | `Game.settings["sfx"] = 0.42` |
| 900 | `scripts/game_main.gd:3929` | 未定 | 无几何关键字命中 | -1.0 | ⛔（按单位判定不适用） | 是 | `var got: float = float(Game.settings.get("sfx", -1.0))` |
| 901 | `scripts/game_main.gd:3932` | 未定 | 无几何关键字命中 | 0.42, 0.001 | ⛔（按单位判定不适用） | 是 | `var set_ok: bool = absf(got - 0.42) < 0.001` |
| 902 | `scripts/game_main.gd:4119` | 世界px（候选） | 名含几何关键字 REACH | 0.0 | 0.0 | 否 | `var reach_v := float(d.get("reach", 0.0))` |
| 903 | `scripts/game_main.gd:4120` | 无量纲/数值 | 名含非像素关键字 DEG | 0.0 | ⛔（按单位判定不适用） | 否 | `var deg := float(d.get("arc_deg", 0.0))` |
| 904 | `scripts/game_main.gd:4121` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(reach_v > 0.0, "meta", "近战条目 %s reach=%f 非正（扇形半径为零＝永不命中）" % [String(wid), reach_v])` |
| 905 | `scripts/game_main.gd:4122` | 未定 | 无几何关键字命中 | 0.0, 180.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(deg > 0.0 and deg <= 180.0, "meta",` |
| 906 | `scripts/game_main.gd:4158` | 未定 | 无几何关键字命中 | 0, 0, 0.0, 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `phase_boom = int(pb.get("n", 0)) > 0 and float(pb.get("radius", 0.0)) > 0.0 and float(pb.get("mult", 0.0)) > 0.0` |
| 907 | `scripts/game_main.gd:4162` | 未定 | 无几何关键字命中 | 100.0, 1.0, 1.0, 0, 0.0, 1.4…（共 8 个数） | ⛔（按单位判定不适用） | 是 | `b.setup(Vector2.ZERO, Vector2.RIGHT, 100.0, 1.0, true, Color.WHITE, 1.0, 0, 0.0, 1.4, 0, 0.0,` |
| 908 | `scripts/game_main.gd:4210` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.1)` |
| 909 | `scripts/game_main.gd:4218` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_theme_t = 0.0` |
| 910 | `scripts/game_main.gd:4233` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `player.terrain_accel_mult = 1.0` |
| 911 | `scripts/game_main.gd:4234` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `player.terrain_speed_mult = 1.0` |
| 912 | `scripts/game_main.gd:4237` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `enemy_speed_mult = maxf(enemy_speed_mult, 1.3)` |
| 913 | `scripts/game_main.gd:4238` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `diamond_mult = maxf(diamond_mult, 1.5)` |
| 914 | `scripts/game_main.gd:4241` | 未定 | 无几何关键字命中 | 0.3 | ⛔（按单位判定不适用） | 是 | `player.terrain_accel_mult = 0.3` |
| 915 | `scripts/game_main.gd:4244` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `player.terrain_speed_mult = 0.7` |
| 916 | `scripts/game_main.gd:4249` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `_wall_layer.modulate = tint.lerp(Color.WHITE, 0.35)` |
| 917 | `scripts/game_main.gd:4287` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -40, -30 | -160.0・-120.0 | 是 | `_ally.position = clamp_to_arena(player.global_position + Vector2(-40, -30))` |
| 918 | `scripts/game_main.gd:4290` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `player.dash_boost_mult = 1.3` |
| 919 | `scripts/game_main.gd:4299` | 未定 | 无几何关键字命中 | 2.5 | ⛔（按单位判定不适用） | 是 | `player.relic_shield_t = maxf(player.relic_shield_t, 2.5)` |
| 920 | `scripts/game_main.gd:4318` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `if _theme_t >= 3.0:` |
| 921 | `scripts/game_main.gd:4319` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_theme_t = 0.0` |
| 922 | `scripts/game_main.gd:4323` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `if _theme_t >= 0.5:` |
| 923 | `scripts/game_main.gd:4324` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_theme_t = 0.0` |
| 924 | `scripts/game_main.gd:4342` | 未定 | 无几何关键字命中 | 0.5, 0.05, 0.001 | ⛔（按单位判定不适用） | 是 | `var dm_new := maxf(0.5, snappedf(diamond_mult - 0.05, 0.001))` |
| 925 | `scripts/game_main.gd:4349` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 0, -70 | 4.0・0.0・-280.0 | 是 | `player.take_damage(1, player.global_position + Vector2(0, -70))` |
| 926 | `scripts/game_main.gd:4366` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `player.grant_invuln(1.5)` |
| 927 | `scripts/game_main.gd:4368` | 无量纲/数值 | 名含非像素关键字 DMG | 9.0, 6.0 | ⛔（按单位判定不适用） | 否 | `var burst_dmg := 9.0 if player.has_resocore else 6.0` |
| 928 | `scripts/game_main.gd:4378` | 未定 | 无几何关键字命中 | 1.4 | ⛔（按单位判定不适用） | 是 | `ex.setup("blast", 1.4)` |
| 929 | `scripts/game_main.gd:4395` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _spawn_cd <= 0.0:` |
| 930 | `scripts/game_main.gd:4397` | 未定 | 无几何关键字命中 | 1.1, 0.06, 0.3, 1.1 | ⛔（按单位判定不适用） | 是 | `_spawn_cd = clampf(1.1 - Game.floor_num * 0.06, 0.3, 1.1)` |
| 931 | `scripts/game_main.gd:4408` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -72, 0.9 | 0.0・-288.0・3.6 | 是 | `_telegraph_slug(signature_id, _arena_center() + Vector2(0, -72), 0.9)` |
| 932 | `scripts/game_main.gd:4417` | 世界px（候选） | 名含几何关键字 RADIUS | 210.0, 300.0 | 840.0・1200.0 | 否 | `var radius := 210.0 if bool(m.get("front", true)) else 300.0` |
| 933 | `scripts/game_main.gd:4420` | 未定 | 无几何关键字命中 | 150.0 | ⛔（按单位判定不适用） | 是 | `if pos.distance_to(player.global_position) < 150.0:` |
| 934 | `scripts/game_main.gd:4422` | 未定 | 无几何关键字命中 | 190.0 | ⛔（按单位判定不适用） | 是 | `+ Vector2.from_angle(Game.rng.randf() * TAU) * 190.0)` |
| 935 | `scripts/game_main.gd:4423` | 未定 | 无几何关键字命中 | 0.55 | ⛔（按单位判定不适用） | 是 | `_telegraph_slug(String(m["id"]), pos, 0.55, String(m.get("affix", "")),` |
| 936 | `scripts/game_main.gd:4427` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `Game.safe_delay(1.2, self, false, func() -> void:` |
| 937 | `scripts/game_main.gd:4431` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 70, 0 | 280.0・0.0 | 是 | `var bpos := clamp_to_arena(pos + Vector2(70, 0))` |
| 938 | `scripts/game_main.gd:4432` | 未定 | 无几何关键字命中 | 1.0, 0.0 | ⛔（按单位判定不适用） | 是 | `bomb.setup(bpos, bpos, 1.0, 0.0)` |
| 939 | `scripts/game_main.gd:4433` | 未定 | 无几何关键字命中 | 9.0 | ⛔（按单位判定不适用） | 是 | `bomb.set_fuse(9.0)` |
| 940 | `scripts/game_main.gd:4438` | 未定 | 无几何关键字命中 | 0, 0.55, 1 | ⛔（按单位判定不适用） | 是 | `_telegraph_slug(String(pick[0]), _pick_spawn_pos(), 0.55, String(pick[1]))` |
| 941 | `scripts/game_main.gd:4449` | 未定 | 无几何关键字命中 | 3, 0.4 | ⛔（按单位判定不适用） | 是 | `if Game.floor_num < 3 or (forced == "" and gate > 0.4):` |
| 942 | `scripts/game_main.gd:4578` | 未定 | 无几何关键字命中 | 150.0 | ⛔（按单位判定不适用） | 是 | `if p.distance_to(player.global_position) > 150.0:` |
| 943 | `scripts/game_main.gd:4580` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 24, 24 | 96.0・96.0 | 是 | `return Vector2(24, 24)` |
| 944 | `scripts/game_main.gd:4602` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -40, 40, -40, 40, 1 | -160.0・160.0・-160.0・160.0・4.0 | 是 | `drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40)), "diamond", 1` |
| 945 | `scripts/game_main.gd:4603` | 未定 | 无几何关键字命中 | 0.14 | ⛔（按单位判定不适用） | 是 | `if Game.rng.randf() < 0.14:` |
| 946 | `scripts/game_main.gd:4618` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 30 | 0.0・120.0 | 是 | `drop_pickup(_arena_center() + Vector2(0, 30), "stairs")` |
| 947 | `scripts/game_main.gd:4619` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -34, -10, 1 | -136.0・-40.0・4.0 | 是 | `drop_pickup(_arena_center() + Vector2(-34, -10), "weapon", 1, _boss_weapon_drop())` |
| 948 | `scripts/game_main.gd:4620` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 34, -10, 1, 1, 0 | 136.0・-40.0・4.0・4.0・0.0 | 是 | `drop_pickup(_arena_center() + Vector2(34, -10), "relic", 1, Relics.roll(1)[0]["id"])` |
| 949 | `scripts/game_main.gd:4629` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -40, 40, -40, 40, 1 | -160.0・160.0・-160.0・160.0・4.0 | 是 | `drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40)), "diamond", 1` |
| 950 | `scripts/game_main.gd:4638` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 26 | 0.0・104.0 | 是 | `drop_pickup(_arena_center() + Vector2(0, 26), "chest_big")` |
| 951 | `scripts/game_main.gd:4686` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.5 | 2.0 | 是 | `return Vector2(ARENA_W, ARENA_H) * TILE * 0.5` |
| 952 | `scripts/game_main.gd:4701` | 未定 | 无几何关键字命中 | 0.4 | ⛔（按单位判定不适用） | 是 | `_spawn_cd = 0.4` |
| 953 | `scripts/game_main.gd:4741` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -24 | 0.0・-96.0 | 是 | `answer.position = _arena_center() + Vector2(0, -24)` |
| 954 | `scripts/game_main.gd:4779` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 120 | 0.0・480.0 | 是 | `boss3.position = _arena_center() - Vector2(0, 120)` |
| 955 | `scripts/game_main.gd:4788` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 120 | 0.0・480.0 | 是 | `boss2.position = _arena_center() - Vector2(0, 120)` |
| 956 | `scripts/game_main.gd:4797` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 120 | 0.0・480.0 | 是 | `faceless.position = _arena_center() - Vector2(0, 120)` |
| 957 | `scripts/game_main.gd:4807` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 120 | 0.0・480.0 | 是 | `warden.position = _arena_center() - Vector2(0, 120)` |
| 958 | `scripts/game_main.gd:4814` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 120, 1.2 | 0.0・480.0・4.8 | 是 | `_telegraph_slug(Data.boss_for_floor(Game.floor_num), _arena_center() - Vector2(0, 120), 1.2)` |
| 959 | `scripts/game_main.gd:4817` | 未定 | 无几何关键字命中 | 5, 3, 1.6, 1.0 | ⛔（按单位判定不适用） | 是 | `_room_budget = int((5 + Game.floor_num * 3) * (1.6 if kind == "elite" else 1.0))` |
| 960 | `scripts/game_main.gd:4843` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -58 | 0.0・-232.0 | 是 | `m.position = _arena_center() + Vector2(0, -58)` |
| 961 | `scripts/game_main.gd:4855` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -26, 6, 1, 1, 0 | -104.0・24.0・4.0・4.0・0.0 | 是 | `drop_pickup(_arena_center() + Vector2(-26, 6), "relic", 1, Relics.roll(1)[0]["id"])` |
| 962 | `scripts/game_main.gd:4856` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 26, 6, 8 | 104.0・24.0・32.0 | 是 | `drop_pickup(_arena_center() + Vector2(26, 6), "diamond", 8)` |
| 963 | `scripts/game_main.gd:4867` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -34, -12, 1 | -136.0・-48.0・4.0 | 是 | `drop_pickup(_arena_center() + Vector2(-34, -12), "relic", 1, rid0)` |
| 964 | `scripts/game_main.gd:4868` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 34, -12, 1 | 136.0・-48.0・4.0 | 是 | `drop_pickup(_arena_center() + Vector2(34, -12), "relic", 1, rid1)` |
| 965 | `scripts/game_main.gd:4869` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 30, 12 | 0.0・120.0・48.0 | 是 | `drop_pickup(_arena_center() + Vector2(0, 30), "diamond", 12)` |
| 966 | `scripts/game_main.gd:4888` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -30, 0, 1, 1, 0 | -120.0・0.0・4.0・4.0・0.0 | 是 | `drop_pickup(_arena_center() + Vector2(-30, 0), "relic", 1, Relics.roll(1)[0]["id"])` |
| 967 | `scripts/game_main.gd:4889` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 30, 0, 8 | 120.0・0.0・32.0 | 是 | `drop_pickup(_arena_center() + Vector2(30, 0), "diamond", 8)` |
| 968 | `scripts/game_main.gd:4897` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 30 | 0.0・120.0 | 是 | `drop_pickup(_arena_center() + Vector2(0, 30), "stairs")` |
| 969 | `scripts/game_main.gd:4909` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.36 | 1.44 | 是 | `player.position = clamp_to_arena(_arena_center() - Vector2(arrive_dir) * Vector2(ARENA_W, ARENA_H) * TILE * 0.36)` |
| 970 | `scripts/game_main.gd:4913` | 未定 | 无几何关键字命中 | 24.0 | ⛔（按单位判定不适用） | 是 | `if dd.global_position.distance_to(player.global_position) < 24.0:` |
| 971 | `scripts/game_main.gd:4943` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 10 | 40.0 | 是 | `s.position = _arena_center() + Vector2(xs[i], 10)` |
| 972 | `scripts/game_main.gd:4971` | 未定 | 无几何关键字命中 | 0.4 | ⛔（按单位判定不适用） | 是 | `add_shake(0.4)` |
| 973 | `scripts/game_main.gd:5017` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 40 | 0.0・160.0 | 是 | `drop_pickup(_arena_center() + Vector2(0, 40), "heal")` |
| 974 | `scripts/game_main.gd:5021` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 0.9))` |
| 975 | `scripts/game_main.gd:5039` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 30 | 0.0・120.0 | 是 | `stairs.position = _arena_center() + Vector2(0, 30)` |
| 976 | `scripts/game_main.gd:5090` | 未定 | 无几何关键字命中 | 1.0, 0.22 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_fade_rect, "color:a", 1.0, 0.22)` |
| 977 | `scripts/game_main.gd:5095` | 未定 | 无几何关键字命中 | 0.0, 0.22 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_fade_rect, "color:a", 0.0, 0.22)` |
| 978 | `scripts/game_main.gd:5113` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 99, 99 | 0.0・396.0・396.0 | 是 | `if found[0] == Vector2i(99, 99):` |
| 979 | `scripts/game_main.gd:5118` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 99, 99 | 396.0・396.0 | 是 | `if goal != Vector2i(99, 99):` |
| 980 | `scripts/game_main.gd:5152` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 99, 99 | 396.0・396.0 | 是 | `var prev := {dungeon.current: Vector2i(99, 99)}` |
| 981 | `scripts/game_main.gd:5163` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 99, 99 | 396.0・396.0 | 是 | `return [Vector2i(99, 99), prev]` |
| 982 | `scripts/game_main.gd:5169` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 24.0, 24.0 | ⛔（按单位判定不适用） | 是 | `clampf(p.x, 24.0, ARENA_W * TILE - 24.0),` |
| 983 | `scripts/game_main.gd:5170` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 24.0, 24.0 | ⛔（按单位判定不适用） | 是 | `clampf(p.y, 24.0, ARENA_H * TILE - 24.0))` |
| 984 | `scripts/game_main.gd:5209` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -8, -8, 8, -8, 8, 8…（共 8 个数） | -32.0・-32.0・32.0・-32.0・32.0・32.0 | 是 | `Vector2(-8, -8), Vector2(8, -8), Vector2(8, 8), Vector2(-8, 8)]))` |
| 985 | `scripts/game_main.gd:5237` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -1, 0, 1, 1 | 0.0・-4.0・0.0・4.0・4.0 | 是 | `if gaps.has(Vector2i(0, -1)) and y == 0 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 986 | `scripts/game_main.gd:5239` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 1, 1, 1, 1 | 0.0・4.0・4.0・4.0・4.0 | 是 | `if gaps.has(Vector2i(0, 1)) and y == ARENA_H - 1 and x >= mid_w - 1 and x <= mid_w + 1:` |
| 987 | `scripts/game_main.gd:5241` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, 0, 0, 1, 1 | -4.0・0.0・0.0・4.0・4.0 | 是 | `if gaps.has(Vector2i(-1, 0)) and x == 0 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 988 | `scripts/game_main.gd:5243` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 0, 1, 1, 1 | 4.0・0.0・4.0・4.0・4.0 | 是 | `if gaps.has(Vector2i(1, 0)) and x == ARENA_W - 1 and y >= mid_h - 1 and y <= mid_h + 1:` |
| 989 | `scripts/game_main.gd:5250` | 未定 | 无几何关键字命中 | 0.02 | ⛔（按单位判定不适用） | 是 | `if roll < 0.02:` |
| 990 | `scripts/game_main.gd:5252` | 未定 | 无几何关键字命中 | 0.04 | ⛔（按单位判定不适用） | 是 | `elif roll < 0.04:` |
| 991 | `scripts/game_main.gd:5259` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -1, 8, 12 | 0.0・-4.0・32.0・48.0 | 是 | `[Vector2i(0, -1), Vector2(mid_w * TILE + 8, 12)],` |
| 992 | `scripts/game_main.gd:5260` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 1, 8, 12 | 0.0・4.0・32.0・48.0 | 是 | `[Vector2i(0, 1), Vector2(mid_w * TILE + 8, ARENA_H * TILE - 12)],` |
| 993 | `scripts/game_main.gd:5261` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, 0, 12, 8 | -4.0・0.0・48.0・32.0 | 是 | `[Vector2i(-1, 0), Vector2(12, mid_h * TILE + 8)],` |
| 994 | `scripts/game_main.gd:5262` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 0, 12, 8 | 4.0・0.0・48.0・32.0 | 是 | `[Vector2i(1, 0), Vector2(ARENA_W * TILE - 12, mid_h * TILE + 8)],` |
| 995 | `scripts/game_main.gd:5278` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 1 | 4.0 | 是 | `wall.position = dd[1]` |
| 996 | `scripts/game_main.gd:5285` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 1 | 4.0 | 是 | `door.position = dd[1]` |
| 997 | `scripts/game_main.gd:5315` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -170, -80, 170, 80, -120, 96…（共 8 个数） | -680.0・-320.0・680.0・320.0・-480.0・384.0 | 是 | `Vector2(-170, -80), Vector2(170, 80), Vector2(-120, 96), Vector2(120, -96),` |
| 998 | `scripts/game_main.gd:5316` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -150, -120, 150, 120, -210, 0…（共 8 个数） | -600.0・-480.0・600.0・480.0・-840.0・0.0 | 是 | `Vector2(-150, -120), Vector2(150, 120), Vector2(-210, 0), Vector2(210, 0),` |
| 999 | `scripts/game_main.gd:5317` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -80, -176, 80, 176, -240, -80…（共 8 个数） | -320.0・-704.0・320.0・704.0・-960.0・-320.0 | 是 | `Vector2(-80, -176), Vector2(80, 176), Vector2(-240, -80), Vector2(240, -80),` |
| 1000 | `scripts/game_main.gd:5330` | 未定 | 无几何关键字命中 | 0.3 | ⛔（按单位判定不适用） | 是 | `if Game.rng.randf() < 0.3:` |
| 1001 | `scripts/game_main.gd:5334` | 未定 | 无几何关键字命中 | 0.25 | ⛔（按单位判定不适用） | 是 | `if Game.rng.randf() < 0.25:` |
| 1002 | `scripts/game_main.gd:5336` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 100 | 0.0・400.0 | 是 | `_spawn_prop("spike", center + (spots[idx] as Vector2) + Vector2(0, i * 100))` |
| 1003 | `scripts/game_main.gd:5368` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 1, 3, 1 | 4.0・4.0・12.0・4.0 | 是 | `Vector2i(1, 1), Vector2i(ARENA_W - 3, 1),` |
| 1004 | `scripts/game_main.gd:5369` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 3, 3, 3 | 4.0・12.0・12.0・12.0 | 是 | `Vector2i(1, ARENA_H - 3), Vector2i(ARENA_W - 3, ARENA_H - 3),` |
| 1005 | `scripts/game_main.gd:5376` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 16, 16 | 64.0・64.0 | 是 | `a.position = Vector2(c * TILE) + Vector2(16, 16)` |
| 1006 | `scripts/game_main.gd:5385` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 16, 16 | 64.0・64.0 | 是 | `s.position = Vector2(i * TILE + 16, TILE + 16)` |
| 1007 | `scripts/game_main.gd:5394` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 3, 4, 3, 4 | 12.0・16.0・12.0・16.0 | 是 | `var cell := Vector2i(Game.rng.randi_range(3, ARENA_W - 4), Game.rng.randi_range(3, ARENA_H - 4))` |
| 1008 | `scripts/game_main.gd:5395` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 8, 8 | 32.0・32.0 | 是 | `var pos := Vector2(cell * TILE) + Vector2(8, 8)` |
| 1009 | `scripts/game_main.gd:5398` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 5, 5, 8, 8 | 20.0・20.0・32.0・32.0 | 是 | `return Vector2(5, 5) * TILE + Vector2(8, 8)` |
| 1010 | `scripts/game_main.gd:5443` | 未定 | 无几何关键字命中 | 0.55 | ⛔（按单位判定不适用） | 是 | `func _telegraph_slug(variant: String, pos: Vector2, delay := 0.55, affix := "", defuser := false) -> void:` |
| 1011 | `scripts/game_main.gd:5447` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 0 | 0.0・0.0 | 是 | `mark.texture = Assets.at(Assets.T_BOOM, Rect2(0, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 1012 | `scripts/game_main.gd:5448` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.35, 0.35 | ⛔（按单位判定不适用） | 是 | `mark.scale = Vector2(0.35, 0.35)` |
| 1013 | `scripts/game_main.gd:5449` | 未定 | 无几何关键字命中 | 1.0, 0.25, 0.2, 0.8 | ⛔（按单位判定不适用） | 是 | `mark.modulate = Color(1.0, 0.25, 0.2, 0.8)` |
| 1014 | `scripts/game_main.gd:5454` | 未定 | 无几何关键字命中 | 0.18 | ⛔（按单位判定不适用） | 是 | `tw.set_loops(int(delay / 0.18))` |
| 1015 | `scripts/game_main.gd:5455` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.5, 0.5, 0.09 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(mark, "scale", Vector2(0.5, 0.5), 0.09)` |
| 1016 | `scripts/game_main.gd:5456` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.35, 0.35, 0.09 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(mark, "scale", Vector2(0.35, 0.35), 0.09)` |
| 1017 | `scripts/game_main.gd:5472` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.4 | ⛔（按单位判定不适用） | 是 | `if _smoke and (String(Data.enemy(variant).get("ai", "")) == "boss" or affix != "" or slug.scale.x > 1.4):` |
| 1018 | `scripts/game_main.gd:5479` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `if kind == "diamond" and diamond_mult != 1.0:` |
| 1019 | `scripts/game_main.gd:5485` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -8, 8, -8, 8 | -32.0・32.0・-32.0・32.0 | 是 | `pk.position = clamp_to_arena(pos + Vector2(Game.rng.randf_range(-8, 8), Game.rng.randf_range(-8, 8)))` |
| 1020 | `scripts/game_main.gd:5492` | 未定 | 无几何关键字命中 | 12 | ⛔（按单位判定不适用） | 是 | `const LING_FIELD_CAP := 12` |
| 1021 | `scripts/game_main.gd:5507` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -8, 8, -8, 8 | -32.0・32.0・-32.0・32.0 | 是 | `pk.position = clamp_to_arena(pos + Vector2(Game.fx_rng.randf_range(-8, 8), Game.fx_rng.randf_range(-8, 8)))` |
| 1022 | `scripts/game_main.gd:5534` | 未定 | 无几何关键字命中 | 0.9, 1.15, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("die", Game.fx_rng.randf_range(0.9, 1.15), -6.0)` |
| 1023 | `scripts/game_main.gd:5563` | 无量纲/数值 | 名含非像素关键字 CHANCE | 0.06 | ⛔（按单位判定不适用） | 否 | `var suffix_chance := 0.06` |
| 1024 | `scripts/game_main.gd:5565` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `suffix_chance = 1.0` |
| 1025 | `scripts/game_main.gd:5568` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 14, 1 | 0.0・56.0・4.0 | 是 | `drop_pickup(slug.global_position + Vector2(0, 14), "suffix", 1,` |
| 1026 | `scripts/game_main.gd:5571` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if player.lifesteal_chance > 0.0 and Game.rng.randf() < player.lifesteal_chance:` |
| 1027 | `scripts/game_main.gd:5575` | 未定 | 无几何关键字命中 | 0.10 | ⛔（按单位判定不适用） | 是 | `if Game.rng.randf() < 0.10:` |
| 1028 | `scripts/game_main.gd:5578` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `if Game.rng.randf() < 0.15:` |
| 1029 | `scripts/game_main.gd:5584` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `add_shake(0.8)` |
| 1030 | `scripts/game_main.gd:5601` | 世界px（候选） | 名含几何关键字 RADIUS | 240.0 | 960.0 | 否 | `const INCENSE_SIGHT_RADIUS := 240.0` |
| 1031 | `scripts/game_main.gd:5602` | 世界px（候选） | 名含几何关键字 RADIUS | 56.0 | 224.0 | 否 | `const INCENSE_SCATTER_RADIUS := 56.0` |
| 1032 | `scripts/game_main.gd:5603` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `const INCENSE_SCATTER_SLOW := 0.7` |
| 1033 | `scripts/game_main.gd:5604` | 时间/帧 | 名含时间关键字 BEAT | 60 | ⛔（按单位判定不适用） | 否 | `const INCENSE_SCATTER_BEATS := 60` |
| 1034 | `scripts/game_main.gd:5605` | 时间/帧 | 名含时间关键字 BEAT | 24 | ⛔（按单位判定不适用） | 否 | `const TABOO_STUN_BEATS := 24` |
| 1035 | `scripts/game_main.gd:5714` | 未定 | 无几何关键字命中 | 0.85, -4.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("reload", 0.85, -4.0)` |
| 1036 | `scripts/game_main.gd:5718` | 未定 | 无几何关键字命中 | 1.0, 0.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("secret", 1.0, 0.0)` |
| 1037 | `scripts/game_main.gd:5735` | 未定 | 无几何关键字命中 | 1.7, -10.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("boom", 1.7, -10.0)` |
| 1038 | `scripts/game_main.gd:5818` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 20.0 | ⛔（按单位判定不适用） | 是 | `ex.scale = Vector2.ONE * (radius / 20.0)` |
| 1039 | `scripts/game_main.gd:5821` | 未定 | 无几何关键字命中 | 0.55 | ⛔（按单位判定不适用） | 是 | `add_shake(0.55)` |
| 1040 | `scripts/game_main.gd:5826` | 未定 | 无几何关键字命中 | 10.0 | ⛔（按单位判定不适用） | 是 | `if d < radius + 10.0:` |
| 1041 | `scripts/game_main.gd:5827` | 未定 | 无几何关键字命中 | 1.0, 0.4 | ⛔（按单位判定不适用） | 是 | `slug.take_damage(dmg * (1.0 - 0.4 * d / radius), (slug.global_position - pos).normalized(), false)` |
| 1042 | `scripts/game_main.gd:5829` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `if is_instance_valid(crate) and crate.global_position.distance_to(pos) < radius + 6.0:` |
| 1043 | `scripts/game_main.gd:5832` | 未定 | 无几何关键字命中 | 14.0 | ⛔（按单位判定不适用） | 是 | `if is_instance_valid(wall) and wall.global_position.distance_to(pos) < radius + 14.0:` |
| 1044 | `scripts/game_main.gd:5836` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `if pd < radius + 8.0:` |
| 1045 | `scripts/game_main.gd:5838` | 未定 | 无几何关键字命中 | 210.0, 1.0, 8.0 | ⛔（按单位判定不适用） | 是 | `player.apply_blast_push((player.global_position - pos).normalized() * 210.0 * (1.0 - pd / (radius + 8.0)))` |
| 1046 | `scripts/game_main.gd:5842` | 未定 | 无几何关键字命中 | 0.0, 1.4, 0, 0.0 | ⛔（按单位判定不适用） | 是 | `tint: Color, scale_f: float, explosive := 0.0, life := 1.4, bounce := 0, frost := 0.0,` |
| 1047 | `scripts/game_main.gd:5850` | 未定 | 无几何关键字命中 | 95.0, 1.0 | ⛔（按单位判定不适用） | 是 | `func spawn_enemy_bullet(pos: Vector2, dir: Vector2, speed := 95.0, dmg := 1.0,` |
| 1048 | `scripts/game_main.gd:5851` | 未定 | 无几何关键字命中 | 0.8, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `tint := Color(0.8, 0.45, 1.0), attack_id := "") -> void:` |
| 1049 | `scripts/game_main.gd:5855` | 未定 | 无几何关键字命中 | 95.0, 1.0 | ⛔（按单位判定不适用） | 是 | `func spawn_enemy_bullet_from(pos: Vector2, dir: Vector2, speed := 95.0, dmg := 1.0,` |
| 1050 | `scripts/game_main.gd:5856` | 未定 | 无几何关键字命中 | 0.8, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `tint := Color(0.8, 0.45, 1.0), attack_id := "", source_node: Node = null) -> void:` |
| 1051 | `scripts/game_main.gd:5863` | 未定 | 无几何关键字命中 | 0.85, 0 | ⛔（按单位判定不适用） | 是 | `b.setup(pos, dir, speed, dmg, false, tint, 0.85, 0)` |
| 1052 | `scripts/game_main.gd:5916` | 未定 | 无几何关键字命中 | 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(root, "modulate:a", 0.0, 2.0 * Game.FIXED_DT)` |
| 1053 | `scripts/game_main.gd:5930` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `if delta.length_squared() < 1.0:` |
| 1054 | `scripts/game_main.gd:5934` | 未定 | 无几何关键字命中 | 42.0 | ⛔（按单位判定不适用） | 是 | `var travel := minf(delta.length(), 42.0)` |
| 1055 | `scripts/game_main.gd:5936` | 世界px（候选） | 名含几何关键字 OFFSET | 1, 7.0 | 4.0・28.0 | 否 | `var offset := float(i - 1) * 7.0` |
| 1056 | `scripts/game_main.gd:5937` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `var start := -direction * travel + tangent * offset + direction * float(i) * 3.0` |
| 1057 | `scripts/game_main.gd:5938` | 世界px（候选） | 名含几何关键字 LENGTH | 12.0, 4.0 | 48.0・16.0 | 否 | `var length := 12.0 + float(i) * 4.0` |
| 1058 | `scripts/game_main.gd:5940` | 未定 | 无几何关键字命中 | 2.0, 1, 1.0 | ⛔（按单位判定不适用） | 是 | `tint, 2.0 if i == 1 else 1.0))` |
| 1059 | `scripts/game_main.gd:5950` | 无量纲/数值 | 名含非像素关键字 DEG | 0.0 | ⛔（按单位判定不适用） | 否 | `var arc_deg := effective_arc_deg if effective_arc_deg > 0.0 else float(row["arc_deg"])` |
| 1060 | `scripts/game_main.gd:5955` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.0, 0.0 | ⛔（按单位判定不适用） | 否 | `var base_angle := direction.angle() if direction.length_squared() > 0.0 else 0.0` |
| 1061 | `scripts/game_main.gd:5956` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `var half := deg_to_rad(arc_deg) * 0.5` |
| 1062 | `scripts/game_main.gd:5959` | 无量纲/数值 | 名含非像素关键字 ANGLE | 2.0, 24.0 | ⛔（按单位判定不适用） | 否 | `var angle := base_angle - half + 2.0 * half * float(i) / 24.0` |
| 1063 | `scripts/game_main.gd:5960` | 世界px（候选） | 名含几何关键字 RADIUS | 1.0, 0.08, 3 | 4.0・0.32・12.0 | 否 | `var radius := reach * (1.0 - 0.08 * float(i % 3))` |
| 1064 | `scripts/game_main.gd:5962` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `root.add_child(_k3_borrow_line(points, tint, 3.0))` |
| 1065 | `scripts/game_main.gd:5963` | 未定 | 无几何关键字命中 | 0.62, 0.78, 0.70 | ⛔（按单位判定不适用） | 是 | `var radial_factors := [0.62, 0.78, 0.70]` |
| 1066 | `scripts/game_main.gd:5964` | 无量纲/数值 | 名含非像素关键字 ANGLE | -0.55, 0.0, 0.55 | ⛔（按单位判定不适用） | 否 | `var angle_factors := [-0.55, 0.0, 0.55]` |
| 1067 | `scripts/game_main.gd:5971` | 未定 | 无几何关键字命中 | 4.0, 4.0 | ⛔（按单位判定不适用） | 是 | `scrap = PackedVector2Array([p - tangent * 4.0, p + tangent * 4.0])` |
| 1068 | `scripts/game_main.gd:5973` | 未定 | 无几何关键字命中 | 3.0, 2.0, 3.0 | ⛔（按单位判定不适用） | 是 | `scrap = PackedVector2Array([p - radial * 3.0, p + tangent * 2.0, p + radial * 3.0])` |
| 1069 | `scripts/game_main.gd:5975` | 未定 | 无几何关键字命中 | 5.0, 2.0, 5.0 | ⛔（按单位判定不适用） | 是 | `scrap = PackedVector2Array([p - tangent * 5.0, p - tangent * 2.0, p + tangent * 5.0])` |
| 1070 | `scripts/game_main.gd:5976` | 未定 | 无几何关键字命中 | 0.12, 1.0 | ⛔（按单位判定不适用） | 是 | `root.add_child(_k3_borrow_line(scrap, tint.lightened(0.12), 1.0))` |
| 1071 | `scripts/game_main.gd:5982` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -96, 36 | -384.0・144.0 | 是 | `cloud.position = _arena_center() + Vector2(-96, 36)` |
| 1072 | `scripts/game_main.gd:5983` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 52.0 | 208.0 | 是 | `cloud.radius = 52.0` |
| 1073 | `scripts/game_main.gd:5984` | 未定 | 无几何关键字命中 | 999.0 | ⛔（按单位判定不适用） | 是 | `cloud.life = 999.0` |
| 1074 | `scripts/game_main.gd:5985` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `cloud.tick = 0.8` |
| 1075 | `scripts/game_main.gd:5986` | 未定 | 无几何关键字命中 | 1.0, 0.42, 0.12, 0.55 | ⛔（按单位判定不适用） | 是 | `cloud.puff_tint = Color(1.0, 0.42, 0.12, 0.55)` |
| 1076 | `scripts/game_main.gd:6003` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.0, -48.0 | 0.0・-192.0 | 是 | `ghost.position = _arena_center() + Vector2(0.0, -48.0)` |
| 1077 | `scripts/game_main.gd:6035` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `ex.setup("spark", 0.5, flip)` |
| 1078 | `scripts/game_main.gd:6047` | 未定 | 无几何关键字命中 | 1.0, 0.85, 0.3, 1, 1, 1 | ⛔（按单位判定不适用） | 是 | `l.add_theme_color_override("font_color", Color(1.0, 0.85, 0.3) if crit else Color(1, 1, 1))` |
| 1079 | `scripts/game_main.gd:6048` | 未定 | 无几何关键字命中 | 0.1, 0.08, 0.1 | ⛔（按单位判定不适用） | 是 | `l.add_theme_color_override("font_outline_color", Color(0.1, 0.08, 0.1))` |
| 1080 | `scripts/game_main.gd:6050` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -14, -18 | -56.0・-72.0 | 是 | `l.position = pos + Vector2(-14, -18)` |
| 1081 | `scripts/game_main.gd:6055` | 未定 | 无几何关键字命中 | 24.0, 0.5 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(l, "position:y", l.position.y - 24.0, 0.5)` |
| 1082 | `scripts/game_main.gd:6056` | 未定 | 无几何关键字命中 | 0.0, 0.5 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(l, "modulate:a", 0.0, 0.5).set_ease(Tween.EASE_IN)` |
| 1083 | `scripts/game_main.gd:6063` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `_trauma = clampf(_trauma + amount, 0.0, 1.0)` |
| 1084 | `scripts/game_main.gd:6070` | 未定 | 无几何关键字命中 | 0.2, 1.0 | ⛔（按单位判定不适用） | 是 | `var dur := 0.2 if instant else 1.0` |
| 1085 | `scripts/game_main.gd:6074` | 未定 | 无几何关键字命中 | -80.0 | ⛔（按单位判定不适用） | 是 | `nxt.volume_db = -80.0` |
| 1086 | `scripts/game_main.gd:6079` | 未定 | 无几何关键字命中 | -80.0 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(cur, "volume_db", -80.0, dur)` |
| 1087 | `scripts/game_main.gd:6086` | 未定 | 无几何关键字命中 | -6.0, 0.8, 0.001, 1.0 | ⛔（按单位判定不适用） | 是 | `return -6.0 + linear_to_db(clampf(float(Game.settings.get("bgm", 0.8)), 0.001, 1.0))` |
| 1088 | `scripts/game_main.gd:6096` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(p, "volume_db", target, 0.15)` |
| 1089 | `scripts/game_main.gd:6109` | 未定 | 无几何关键字命中 | 0.35, 0.45, 0.8, 0.22, 0.25 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_fx_rect, "color", Color(0.35, 0.45, 0.8, 0.22), 0.25)` |
| 1090 | `scripts/game_main.gd:6113` | 未定 | 无几何关键字命中 | 0, 0, 0, 0, 0.6 | ⛔（按单位判定不适用） | 是 | `tw2.tween_property(_fx_rect, "color", Color(0, 0, 0, 0), 0.6))` |
| 1091 | `scripts/game_main.gd:6141` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.1)` |
| 1092 | `scripts/game_main.gd:6346` | 未定 | 无几何关键字命中 | 1.25, 120.0 | ⛔（按单位判定不适用） | 是 | `player.buff("boots", 1.25, 120.0)` |
| 1093 | `scripts/game_main.gd:6348` | 未定 | 无几何关键字命中 | 1.3, 90.0 | ⛔（按单位判定不适用） | 是 | `player.buff("book", 1.3, 90.0)` |
| 1094 | `scripts/game_main.gd:6388` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.1)` |
| 1095 | `scripts/game_main.gd:6461` | 未定 | 无几何关键字命中 | 0, 1 | ⛔（按单位判定不适用） | 是 | `var H := 0 if o.is_empty() else 1` |
| 1096 | `scripts/game_main.gd:6462` | 未定 | 无几何关键字命中 | 1, 1, 0 | ⛔（按单位判定不适用） | 是 | `var D := 1 if (H == 1 and bool(o.get("done", false))) else 0` |
| 1097 | `scripts/game_main.gd:6579` | 未定 | 无几何关键字命中 | 1.15 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.15)` |
| 1098 | `scripts/game_main.gd:6601` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.5, 12 | 2.0・48.0 | 是 | `var pos := Vector2(ARENA_W * TILE * 0.5, 12)` |
| 1099 | `scripts/game_main.gd:6603` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 1, 0.5, 12 | 0.0・4.0・2.0・48.0 | 是 | `Vector2i(0, 1): pos = Vector2(ARENA_W * TILE * 0.5, ARENA_H * TILE - 12)` |
| 1100 | `scripts/game_main.gd:6604` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, 0, 12, 0.5 | -4.0・0.0・48.0・2.0 | 是 | `Vector2i(-1, 0): pos = Vector2(12, ARENA_H * TILE * 0.5)` |
| 1101 | `scripts/game_main.gd:6605` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 1, 0, 12, 0.5 | 4.0・0.0・48.0・2.0 | 是 | `Vector2i(1, 0): pos = Vector2(ARENA_W * TILE - 12, ARENA_H * TILE * 0.5)` |
| 1102 | `scripts/game_main.gd:6606` | 未定 | 无几何关键字命中 | 58.0, 3.0 | ⛔（按单位判定不适用） | 是 | `explode(pos, 58.0, 3.0, false)` |
| 1103 | `scripts/game_main.gd:6614` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `if dungeon and dungeon.room(dungeon.current).get("kind") == "shop" and Game.time > 2.0:` |
| 1104 | `scripts/game_main.gd:6651` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `add_shake(0.9)` |
| 1105 | `scripts/game_main.gd:6657` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.safe_delay(1.0, self, false, func() -> void: Game.reset(); get_tree().reload_current_scene())` |
| 1106 | `scripts/game_main.gd:6735` | 未定 | 无几何关键字命中 | 0.95 | ⛔（按单位判定不适用） | 是 | `pl.crit_chance = 0.95` |
| 1107 | `scripts/game_main.gd:6782` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._reload_t = 0.0` |
| 1108 | `scripts/game_main.gd:6783` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._swap_t = 0.0` |
| 1109 | `scripts/game_main.gd:6785` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.crit_chance = 0.0` |
| 1110 | `scripts/game_main.gd:6837` | 未定 | 无几何关键字命中 | 1.80, 46.0, 110.0, 0.55, 4.0, 0.9 | ⛔（按单位判定不适用） | 是 | `"ml_cleaver": [1.80, 46.0, 110.0, 0.55, 4.0, 0.9],` |
| 1111 | `scripts/game_main.gd:6838` | 未定 | 无几何关键字命中 | 2.40, 78.0, 42.0, 0.72, 3.0, 1.1 | ⛔（按单位判定不适用） | 是 | `"sp_thorn": [2.40, 78.0, 42.0, 0.72, 3.0, 1.1],` |
| 1112 | `scripts/game_main.gd:6839` | 未定 | 无几何关键字命中 | 1.20, 34.0, 150.0, 0.90, 3.0, 1.3 | ⛔（按单位判定不适用） | 是 | `"sh_bulwark": [1.20, 34.0, 150.0, 0.90, 3.0, 1.3],` |
| 1113 | `scripts/game_main.gd:6856` | 未定 | 无几何关键字命中 | 0.001 | ⛔（按单位判定不适用） | 是 | `return absf(a - b) < 0.001` |
| 1114 | `scripts/game_main.gd:6880` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `e.speed = 0.0` |
| 1115 | `scripts/game_main.gd:6905` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._reload_t = 0.0` |
| 1116 | `scripts/game_main.gd:6906` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._fire_cd = 0.0` |
| 1117 | `scripts/game_main.gd:6907` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._swap_t = 0.0` |
| 1118 | `scripts/game_main.gd:6913` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.0` |
| 1119 | `scripts/game_main.gd:6914` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.skill_t = 0.0` |
| 1120 | `scripts/game_main.gd:6915` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.crit_chance = 0.0` |
| 1121 | `scripts/game_main.gd:6922` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl.damage_mult = 1.0` |
| 1122 | `scripts/game_main.gd:6923` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl.bullet_dmg_mult = 1.0` |
| 1123 | `scripts/game_main.gd:6958` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `crit := 0.0, boom := false, mods := {}) -> Dictionary:` |
| 1124 | `scripts/game_main.gd:7020` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"cd_orb": float(pl.active_relic_cds.get("orb_shield", 0.0)),` |
| 1125 | `scripts/game_main.gd:7021` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"cd_dash": float(pl.active_relic_cds.get("dash_dodge", 0.0)),` |
| 1126 | `scripts/game_main.gd:7022` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"cd_volley": float(pl.active_relic_cds.get("volley_burst", 0.0)),` |
| 1127 | `scripts/game_main.gd:7023` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"cd_toxic": float(pl.active_relic_cds.get("toxic_freeze", 0.0)),` |
| 1128 | `scripts/game_main.gd:7040` | 未定 | 无几何关键字命中 | 9.0, 6.0, 12.0, 10.0 | ⛔（按单位判定不适用） | 是 | `pl.active_relic_cds = {"orb_shield": 9.0, "dash_dodge": 6.0, "volley_burst": 12.0, "toxic_freeze": 10.0}` |
| 1129 | `scripts/game_main.gd:7041` | 未定 | 无几何关键字命中 | 5.0 | ⛔（按单位判定不适用） | 是 | `pl.relic_shield_t = 5.0` |
| 1130 | `scripts/game_main.gd:7042` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `pl.relic_suppress_t = 4.0` |
| 1131 | `scripts/game_main.gd:7102` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var r1 := _ml_shot("ml_cleaver", [[40.0, 0.0]])` |
| 1132 | `scripts/game_main.gd:7103` | 未定 | 无几何关键字命中 | 0, 1.80, 0, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(r1["deltas"][0]), 1.80), "B1 r40 Δ0 恰一次全额", r1["deltas"][0], 1.80)` |
| 1133 | `scripts/game_main.gd:7104` | 未定 | 无几何关键字命中 | 50.0, -50.0 | ⛔（按单位判定不适用） | 是 | `for deg in [50.0, -50.0]:` |
| 1134 | `scripts/game_main.gd:7105` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `var rr := _ml_shot("ml_cleaver", [[40.0, deg]])` |
| 1135 | `scripts/game_main.gd:7106` | 未定 | 无几何关键字命中 | 0, 1.80, 0, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rr["deltas"][0]), 1.80), "B1 r40 Δ%s 命中" % str(deg), rr["deltas"][0], 1.80)` |
| 1136 | `scripts/game_main.gd:7107` | 未定 | 无几何关键字命中 | 60.0, -60.0 | ⛔（按单位判定不适用） | 是 | `for deg in [60.0, -60.0]:` |
| 1137 | `scripts/game_main.gd:7108` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `var rr := _ml_shot("ml_cleaver", [[40.0, deg]])` |
| 1138 | `scripts/game_main.gd:7109` | 未定 | 无几何关键字命中 | 0, 0.0, 0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rr["deltas"][0]), 0.0), "B1 r40 Δ%s 不命中（半角 55）" % str(deg), rr["deltas"][0], 0.0)` |
| 1139 | `scripts/game_main.gd:7110` | 未定 | 无几何关键字命中 | 52.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var r2 := _ml_shot("ml_cleaver", [[52.0, 0.0]])` |
| 1140 | `scripts/game_main.gd:7111` | 未定 | 无几何关键字命中 | 0, 0.0, 0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(r2["deltas"][0]), 0.0), "B2 r52 超 reach 不命中", r2["deltas"][0], 0.0)` |
| 1141 | `scripts/game_main.gd:7114` | 未定 | 无几何关键字命中 | 40.0, 0.0, 40.0, 20.0, 40.0, -20.0 | ⛔（按单位判定不适用） | 是 | `var r3 := _ml_shot("ml_cleaver", [[40.0, 0.0], [40.0, 20.0], [40.0, -20.0]])` |
| 1142 | `scripts/game_main.gd:7116` | 未定 | 无几何关键字命中 | 1.80, 1, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(r3["deltas"][i]), 1.80), "B3 第%d只全额" % (i + 1), r3["deltas"][i], 1.80)` |
| 1143 | `scripts/game_main.gd:7119` | 未定 | 无几何关键字命中 | 15.0, -15.0 | ⛔（按单位判定不适用） | 是 | `for deg in [15.0, -15.0]:` |
| 1144 | `scripts/game_main.gd:7120` | 未定 | 无几何关键字命中 | 70.0 | ⛔（按单位判定不适用） | 是 | `var rr := _ml_shot("sp_thorn", [[70.0, deg]])` |
| 1145 | `scripts/game_main.gd:7121` | 未定 | 无几何关键字命中 | 0, 2.40, 0, 2.40 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rr["deltas"][0]), 2.40), "B4 荆刺 r70 Δ%s 命中" % str(deg), rr["deltas"][0], 2.40)` |
| 1146 | `scripts/game_main.gd:7122` | 未定 | 无几何关键字命中 | 25.0, -25.0 | ⛔（按单位判定不适用） | 是 | `for deg in [25.0, -25.0]:` |
| 1147 | `scripts/game_main.gd:7123` | 未定 | 无几何关键字命中 | 70.0 | ⛔（按单位判定不适用） | 是 | `var rr := _ml_shot("sp_thorn", [[70.0, deg]])` |
| 1148 | `scripts/game_main.gd:7124` | 未定 | 无几何关键字命中 | 0, 0.0, 0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rr["deltas"][0]), 0.0), "B4 荆刺 r70 Δ%s 不命中（半角 21）" % str(deg), rr["deltas"][0], 0.0)` |
| 1149 | `scripts/game_main.gd:7128` | 未定 | 无几何关键字命中 | 40.0, 0.0, 40.0, 30.0, 40.0, -30.0 | ⛔（按单位判定不适用） | 是 | `var spots := [[40.0, 0.0], [40.0, 30.0], [40.0, -30.0]]` |
| 1150 | `scripts/game_main.gd:7134` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if float(n_sp[i]) > 0.0:` |
| 1151 | `scripts/game_main.gd:7136` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if float(n_cl[i]) > 0.0:` |
| 1152 | `scripts/game_main.gd:7142` | 未定 | 无几何关键字命中 | 30.0, 0.0, 30.0, 80.0 | ⛔（按单位判定不适用） | 是 | `var r5 := _ml_shot("sh_bulwark", [[30.0, 0.0], [30.0, 80.0]])` |
| 1153 | `scripts/game_main.gd:7143` | 未定 | 无几何关键字命中 | 0, 0.6, 0, 0.6 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(_ml_enemies[0]._slow_mult), 0.6), "B5 命中者速度系数", _ml_enemies[0]._slow_mult, 0.6)` |
| 1154 | `scripts/game_main.gd:7144` | 未定 | 无几何关键字命中 | 0, 1.2, 0, 1.2 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(_ml_enemies[0]._slow_t), 1.2), "B5 命中者减速时长", _ml_enemies[0]._slow_t, 1.2)` |
| 1155 | `scripts/game_main.gd:7145` | 未定 | 无几何关键字命中 | 1, 1.0, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(_ml_enemies[1]._slow_mult), 1.0) and _ml_close(float(r5["deltas"][1]), 0.0),` |
| 1156 | `scripts/game_main.gd:7149` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var r6a := _ml_shot("ml_cleaver", [[40.0, 0.0]], "player", "knight")` |
| 1157 | `scripts/game_main.gd:7150` | 未定 | 无几何关键字命中 | 0, 0.54, 0, 0.54 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(r6a["deltas"][0]), 0.54), "B6 盾骑士正面挨阔刃（armor 0.7）", r6a["deltas"][0], 0.54)` |
| 1158 | `scripts/game_main.gd:7151` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var r6b := _ml_shot("ml_cleaver", [[40.0, 0.0]], "away", "knight")` |
| 1159 | `scripts/game_main.gd:7152` | 未定 | 无几何关键字命中 | 0, 1.80, 0, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(r6b["deltas"][0]), 1.80), "B6 绕背全额", r6b["deltas"][0], 1.80)` |
| 1160 | `scripts/game_main.gd:7155` | 未定 | 无几何关键字命中 | 70.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var r7 := _ml_shot("sp_thorn", [[70.0, 0.0]], "player", "knight")` |
| 1161 | `scripts/game_main.gd:7156` | 未定 | 无几何关键字命中 | 0, 2.40, 0, 2.40 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(r7["deltas"][0]), 2.40), "B7 荆刺正面捅盾骑士＝全额", r7["deltas"][0], 2.40)` |
| 1162 | `scripts/game_main.gd:7161` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `kn.take_damage(1.0, to_kn, false)` |
| 1163 | `scripts/game_main.gd:7162` | 未定 | 无几何关键字命中 | 0.30 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(hp_before - kn.hp), 0.30), "B7 紧接下一次 take_damage 重新按 armor 减伤",` |
| 1164 | `scripts/game_main.gd:7163` | 未定 | 无几何关键字命中 | 0.30 | ⛔（按单位判定不适用） | 是 | `hp_before - kn.hp, 0.30)` |
| 1165 | `scripts/game_main.gd:7172` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var dead_e := _ml_place("goblin", 40.0, 0.0)` |
| 1166 | `scripts/game_main.gd:7184` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 40.0, 0.0 | 160.0・0.0 | 是 | `crate.position = pl.global_position + Vector2(40.0, 0.0)` |
| 1167 | `scripts/game_main.gd:7195` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 40.0, 0.0 | 160.0・0.0 | 是 | `swall.position = pl.global_position + Vector2(40.0, 0.0)` |
| 1168 | `scripts/game_main.gd:7219` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e2_one: int = _ml_shot("ml_cleaver", [[40.0, 0.0]])["state"]` |
| 1169 | `scripts/game_main.gd:7220` | 未定 | 无几何关键字命中 | 40.0, 0.0, 40.0, 20.0, 40.0, -20.0…（共 10 个数） | ⛔（按单位判定不适用） | 是 | `var e2_five: int = _ml_shot("ml_cleaver", [[40.0, 0.0], [40.0, 20.0], [40.0, -20.0], [30.0, 40.0], [30.0, -40.0]])["stat` |
| 1170 | `scripts/game_main.gd:7243` | 未定 | 无几何关键字命中 | 40.0, 0.0, 99, 0.0, 1.5 | ⛔（按单位判定不适用） | 是 | `var rd1 := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0, false, {"damage_mult": 1.5})` |
| 1171 | `scripts/game_main.gd:7244` | 未定 | 无几何关键字命中 | 0, 2.70, 0, 2.70 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rd1["deltas"][0]), 2.70), "D1 damage_mult=1.5 同步放大", rd1["deltas"][0], 2.70)` |
| 1172 | `scripts/game_main.gd:7245` | 未定 | 无几何关键字命中 | 40.0, 0.0, 99, 0.0, 1.5 | ⛔（按单位判定不适用） | 是 | `var rd1b := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0, false, {"bullet_dmg_mult": 1.5})` |
| 1173 | `scripts/game_main.gd:7246` | 未定 | 无几何关键字命中 | 0, 2.70, 0, 2.70 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rd1b["deltas"][0]), 2.70), "D1 bullet_dmg_mult=1.5 同步放大", rd1b["deltas"][0], 2.70)` |
| 1174 | `scripts/game_main.gd:7247` | 未定 | 无几何关键字命中 | 40.0, 0.0, 99, 0.0, 3.0 | ⛔（按单位判定不适用） | 是 | `var rd1c := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0, false, {"bullet_scale": 3.0})` |
| 1175 | `scripts/game_main.gd:7248` | 未定 | 无几何关键字命中 | 0, 1.80, 0, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rd1c["deltas"][0]), 1.80), "D1 bullet_scale 不参与近战伤害", rd1c["deltas"][0], 1.80)` |
| 1176 | `scripts/game_main.gd:7249` | 未定 | 无几何关键字命中 | 40.0, 0.0, 99, 0.0 | ⛔（按单位判定不适用） | 是 | `var rd2a := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0)` |
| 1177 | `scripts/game_main.gd:7250` | 未定 | 无几何关键字命中 | 0, 1.80, 0, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rd2a["deltas"][0]), 1.80), "D2 crit_chance=0 永不暴击", rd2a["deltas"][0], 1.80)` |
| 1178 | `scripts/game_main.gd:7251` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl.crit_chance = 1.0` |
| 1179 | `scripts/game_main.gd:7252` | 未定 | 无几何关键字命中 | 40.0, 0.0, 99, 1.0 | ⛔（按单位判定不适用） | 是 | `var rd2b := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 1.0)` |
| 1180 | `scripts/game_main.gd:7253` | 未定 | 无几何关键字命中 | 0, 3.60, 0, 3.60 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rd2b["deltas"][0]), 3.60), "D2 crit_chance=1 必暴击（×2.0）", rd2b["deltas"][0], 3.60)` |
| 1181 | `scripts/game_main.gd:7261` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var eA := _ml_place("goblin", 40.0, 0.0)` |
| 1182 | `scripts/game_main.gd:7262` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 21.0, 0.0 | 84.0・0.0 | 是 | `var eB := _ml_place_at("goblin", eA.global_position + Vector2(21.0, 0.0), "right")` |
| 1183 | `scripts/game_main.gd:7266` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl.crit_chance = 1.0` |
| 1184 | `scripts/game_main.gd:7269` | 未定 | 无几何关键字命中 | 5.76, 5.76 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(hpA - eA.hp), 5.76), "D3 暴击目标＝近战全额＋自家爆炸", hpA - eA.hp, 5.76)` |
| 1185 | `scripts/game_main.gd:7270` | 未定 | 无几何关键字命中 | 1.728 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(hpB - eB.hp), 1.728), "D3 扇外第二只吃的爆炸伤（系数 0.6×衰减 0.8）",` |
| 1186 | `scripts/game_main.gd:7271` | 未定 | 无几何关键字命中 | 1.728 | ⛔（按单位判定不适用） | 是 | `hpB - eB.hp, 1.728)` |
| 1187 | `scripts/game_main.gd:7273` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var eC := _ml_place("goblin", 40.0, 0.0)` |
| 1188 | `scripts/game_main.gd:7274` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 21.0, 0.0 | 84.0・0.0 | 是 | `var eD := _ml_place_at("goblin", eC.global_position + Vector2(21.0, 0.0), "right")` |
| 1189 | `scripts/game_main.gd:7277` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.crit_chance = 0.0` |
| 1190 | `scripts/game_main.gd:7279` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(hpD - eD.hp), 0.0), "D3 非暴击 ⇒ 无爆炸", hpD - eD.hp, 0.0)` |
| 1191 | `scripts/game_main.gd:7282` | 未定 | 无几何关键字命中 | 1.0, 1.0, 1.0, 4, 3 | ⛔（按单位判定不适用） | 是 | `for hook in [["chain", 1.0], ["poison", 1.0], ["frost", 1.0], ["bounce", 4], ["pierce", 3]]:` |
| 1192 | `scripts/game_main.gd:7284` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var rh := _ml_shot("ml_cleaver", [[40.0, 0.0]])` |
| 1193 | `scripts/game_main.gd:7285` | 未定 | 无几何关键字命中 | 0, 1.80, 0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rh["deltas"][0]), 1.80), "D4 %s 挂上后近战伤害不变" % String(hook[0]),` |
| 1194 | `scripts/game_main.gd:7286` | 未定 | 无几何关键字命中 | 0, 1.80 | ⛔（按单位判定不适用） | 是 | `rh["deltas"][0], 1.80)` |
| 1195 | `scripts/game_main.gd:7287` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.set("chain", 0.0)` |
| 1196 | `scripts/game_main.gd:7288` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.set("poison", 0.0)` |
| 1197 | `scripts/game_main.gd:7289` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.set("frost", 0.0)` |
| 1198 | `scripts/game_main.gd:7293` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var rf := _ml_shot("ml_cleaver", [[40.0, 0.0]])` |
| 1199 | `scripts/game_main.gd:7294` | 未定 | 无几何关键字命中 | 0, 1.80, 0, 1.80 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(rf["deltas"][0]), 1.80), "D4 set_fire 挂上后近战伤害不变", rf["deltas"][0], 1.80)` |
| 1200 | `scripts/game_main.gd:7307` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var eX := _ml_place("goblin", 40.0, 0.0)` |
| 1201 | `scripts/game_main.gd:7313` | 未定 | 无几何关键字命中 | 0.9, 0.9 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(reload_seen, 0.9), "C1 第 4 发打完进入 0.9s 过载", pl._reload_t, 0.9)` |
| 1202 | `scripts/game_main.gd:7315` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(hpX - eX.hp), 0.0), "C1 第 5 次输入不结算伤害", hpX - eX.hp, 0.0)` |
| 1203 | `scripts/game_main.gd:7344` | 未定 | 无几何关键字命中 | 40.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var eY := _ml_place("goblin", 40.0, 0.0)` |
| 1204 | `scripts/game_main.gd:7346` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(float(pl._reload_t) > 0.0, "C2 过载已开启（await 前置）", pl._reload_t > 0.0, true)` |
| 1205 | `scripts/game_main.gd:7348` | 未定 | 无几何关键字命中 | 0.0, 240 | ⛔（按单位判定不适用） | 是 | `while pl._reload_t > 0.0 and waited < 240:` |
| 1206 | `scripts/game_main.gd:7353` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(eY.hp), eY.max_hp) or eY.hp > 0.0, "C2 复位期间探针敌人未被打死",` |
| 1207 | `scripts/game_main.gd:7354` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `eY.hp > 0.0, true)` |
| 1208 | `scripts/game_main.gd:7362` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(float(pl._reload_t) > 0.0, "C2b 切枪前过载已开启", pl._reload_t > 0.0, true)` |
| 1209 | `scripts/game_main.gd:7364` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(String(pl.cur_weapon()) == "sp_thorn" and _ml_close(float(pl._reload_t), 0.0),` |
| 1210 | `scripts/game_main.gd:7368` | 未定 | 无几何关键字命中 | 4.0, 240 | ⛔（按单位判定不适用） | 是 | `while float(pl.slot_mags["ml_cleaver"]) < 4.0 and waited0 < 240:` |
| 1211 | `scripts/game_main.gd:7379` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(int(pl.slot_mags["ml_cleaver"]) == 0 and float(pl._reload_t) > 0.0,` |
| 1212 | `scripts/game_main.gd:7381` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"%s/%s" % [pl.slot_mags["ml_cleaver"], pl._reload_t > 0.0], "0/true")` |
| 1213 | `scripts/game_main.gd:7399` | 未定 | 无几何关键字命中 | 0.25, 0.25 | ⛔（按单位判定不适用） | 是 | `_ml_assert(_ml_close(float(pl._swap_t), 0.25), "C4 近战 Q 切换 _swap_t=0.25", pl._swap_t, 0.25)` |
| 1214 | `scripts/game_main.gd:7403` | 未定 | 无几何关键字命中 | 0.0, 120 | ⛔（按单位判定不适用） | 是 | `while pl._swap_t > 0.0 and waited2 < 120:` |
| 1215 | `scripts/game_main.gd:7414` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl.poison_chance = 1.0` |
| 1216 | `scripts/game_main.gd:7416` | 未定 | 无几何关键字命中 | 90.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var eZ := _ml_place("goblin", 90.0, 0.0)` |
| 1217 | `scripts/game_main.gd:7419` | 未定 | 无几何关键字命中 | 300.0, 1.0, 0, 1.0 | ⛔（按单位判定不适用） | 是 | `spawn_player_bullet(pl.global_position, Vector2.RIGHT, 300.0, 1.0, 0, Color.WHITE, 1.0)` |
| 1218 | `scripts/game_main.gd:7421` | 未定 | 无几何关键字命中 | 0.0, 120 | ⛔（按单位判定不适用） | 是 | `while eZ._poison_t <= 0.0 and is_instance_valid(eZ) and waited3 < 120:` |
| 1219 | `scripts/game_main.gd:7424` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(is_instance_valid(eZ) and float(eZ._poison_t) > 0.0, "D4 反向·弹幕侧 poison_chance 仍生效",` |
| 1220 | `scripts/game_main.gd:7425` | 未定 | 无几何关键字命中 | -1.0 | ⛔（按单位判定不适用） | 是 | `eZ._poison_t if is_instance_valid(eZ) else -1.0, ">0")` |
| 1221 | `scripts/game_main.gd:7426` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.poison_chance = 0.0` |
| 1222 | `scripts/game_main.gd:7433` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_ml_assert(str(dS) == str(dN) and bool(dS["orbit"]) and float(dS["shield_t"]) > 0.0,` |
| 1223 | `scripts/game_main.gd:7471` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `["S1 反例②explosive≠0", {"explosive": 1.0}, false],` |
| 1224 | `scripts/game_main.gd:7473` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `["S1 反例④frost≠0", {"frost": 0.5}, false],` |
| 1225 | `scripts/game_main.gd:7502` | 未定 | 无几何关键字命中 | 120.0 | ⛔（按单位判定不适用） | 是 | `b.setup(pl.global_position + dir * r, dir, float(ov.get("speed", 120.0)),` |
| 1226 | `scripts/game_main.gd:7503` | 未定 | 无几何关键字命中 | 1.0, 0.80, 0.45, 1.00, 0.85 | ⛔（按单位判定不适用） | 是 | `float(ov.get("dmg", 1.0)), bool(ov.get("friendly", false)), Color(0.80, 0.45, 1.00), 0.85,` |
| 1227 | `scripts/game_main.gd:7504` | 未定 | 无几何关键字命中 | 0, 0.0, 30.0 | ⛔（按单位判定不适用） | 是 | `int(ov.get("pierce", 0)), float(ov.get("explosive", 0.0)), 30.0,` |
| 1228 | `scripts/game_main.gd:7505` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `int(ov.get("bounce", 0)), float(ov.get("frost", 0.0)), false, false,` |
| 1229 | `scripts/game_main.gd:7563` | 未定 | 无几何关键字命中 | 20.0, 0.0, 1 | ⛔（按单位判定不适用） | 是 | `made.append(_sw_place(20.0, 0.0, c[1]))` |
| 1230 | `scripts/game_main.gd:7585` | 无量纲/数值 | 名含非像素关键字 ID | 0.5 | ⛔（按单位判定不适用） | 否 | `var mid_r := (reach_b + reach_c) * 0.5` |
| 1231 | `scripts/game_main.gd:7586` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var b1 := _sw_place(mid_r, 0.0)` |
| 1232 | `scripts/game_main.gd:7597` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var b2 := _sw_place(reach_c, 0.0)` |
| 1233 | `scripts/game_main.gd:7604` | 未定 | 无几何关键字命中 | 0.5, 179.0 | ⛔（按单位判定不适用） | 是 | `var b3 := _sw_place(reach_c * 0.5, 179.0)` |
| 1234 | `scripts/game_main.gd:7611` | 未定 | 无几何关键字命中 | 0.6, 74.0 | ⛔（按单位判定不适用） | 是 | `var b4 := _sw_place(reach_b * 0.6, 74.0)` |
| 1235 | `scripts/game_main.gd:7615` | 未定 | 无几何关键字命中 | 0.6, 80.0 | ⛔（按单位判定不适用） | 是 | `var b5 := _sw_place(reach_b * 0.6, 80.0)` |
| 1236 | `scripts/game_main.gd:7621` | 未定 | 无几何关键字命中 | 20.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e7 := _ml_place("goblin", 20.0, 0.0)` |
| 1237 | `scripts/game_main.gd:7623` | 未定 | 无几何关键字命中 | 20.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var b6 := _sw_place(20.0, 0.0)` |
| 1238 | `scripts/game_main.gd:7627` | 未定 | 无几何关键字命中 | -1.0 | ⛔（按单位判定不适用） | 是 | `float(e7.hp) if is_instance_valid(e7) else -1.0, "<%.1f" % hp7)` |
| 1239 | `scripts/game_main.gd:7641` | 未定 | 无几何关键字命中 | 18.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_sw_place(18.0, 0.0)` |
| 1240 | `scripts/game_main.gd:7680` | 未定 | 无几何关键字命中 | 20.0, 8.0, 16.0 | ⛔（按单位判定不适用） | 是 | `_sw_place(20.0, float(i) * 8.0 - 16.0)` |
| 1241 | `scripts/game_main.gd:7690` | 未定 | 无几何关键字命中 | 20.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var b7 := _sw_place(20.0, 0.0)` |
| 1242 | `scripts/game_main.gd:7701` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_sw_assert(float(pl._reload_t) > 0.0, "S5 过载早退确实走进 _start_reload()", pl._reload_t, ">0")` |
| 1243 | `scripts/game_main.gd:7712` | 未定 | 无几何关键字命中 | 20.0, 10.0, 10.0 | ⛔（按单位判定不适用） | 是 | `_sw_place(20.0, float(i) * 10.0 - 10.0)` |
| 1244 | `scripts/game_main.gd:7713` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.skill_cd = 0.0` |
| 1245 | `scripts/game_main.gd:7722` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.skill_t = 0.0` |
| 1246 | `scripts/game_main.gd:7732` | 未定 | 无几何关键字命中 | 5.0 | ⛔（按单位判定不适用） | 是 | `pl.relic_shield_t = 5.0` |
| 1247 | `scripts/game_main.gd:7734` | 未定 | 无几何关键字命中 | 20.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var bp := _sw_place(20.0, 0.0, {"speed": 0.0})` |
| 1248 | `scripts/game_main.gd:7744` | 未定 | 无几何关键字命中 | 20.0, 12.0, 12.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_sw_place(20.0, float(i) * 12.0 - 12.0, {"speed": 0.0})` |
| 1249 | `scripts/game_main.gd:7755` | 未定 | 无几何关键字命中 | 20.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var bq := _sw_place(20.0, 0.0, {"speed": 0.0})` |
| 1250 | `scripts/game_main.gd:7784` | 未定 | 无几何关键字命中 | 20.0, 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var bm := _sw_place(20.0, 0.0, {"speed": 0.0, "dmg": 0.0})` |
| 1251 | `scripts/game_main.gd:7790` | 未定 | 无几何关键字命中 | 20.0 | ⛔（按单位判定不适用） | 是 | `_sw_pin_in_sector(bm, 20.0)` |
| 1252 | `scripts/game_main.gd:7797` | 未定 | 无几何关键字命中 | 52.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var eg := _ml_place("goblin", 52.0, 0.0)` |
| 1253 | `scripts/game_main.gd:7800` | 未定 | 无几何关键字命中 | 20.0, 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var ba := _sw_place(20.0, 0.0, {"speed": 0.0, "dmg": 0.0})` |
| 1254 | `scripts/game_main.gd:7806` | 未定 | 无几何关键字命中 | 20.0 | ⛔（按单位判定不适用） | 是 | `_sw_pin_in_sector(ba, 20.0)` |
| 1255 | `scripts/game_main.gd:7856` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl._stance_t = 1.0` |
| 1256 | `scripts/game_main.gd:7897` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.relic_shield_t = 0.0` |
| 1257 | `scripts/game_main.gd:7898` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._invuln_t = 0.0` |
| 1258 | `scripts/game_main.gd:7903` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `abyss_dmg_mult = 1.0` |
| 1259 | `scripts/game_main.gd:7916` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._stance_t = 0.0` |
| 1260 | `scripts/game_main.gd:7931` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `pl._stance_t = 1.0` |
| 1261 | `scripts/game_main.gd:7940` | 未定 | 无几何关键字命中 | 0.20 | ⛔（按单位判定不适用） | 是 | `_pd_assert(round(0.20 / Game.FIXED_DT) == float(Player.PARRY_FRAMES),` |
| 1262 | `scripts/game_main.gd:7942` | 未定 | 无几何关键字命中 | 0.20 | ⛔（按单位判定不适用） | 是 | `round(0.20 / Game.FIXED_DT), float(Player.PARRY_FRAMES))` |
| 1263 | `scripts/game_main.gd:7943` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._stance_t = 0.0` |
| 1264 | `scripts/game_main.gd:7971` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var b1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})` |
| 1265 | `scripts/game_main.gd:7993` | 未定 | 无几何关键字命中 | 2.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var out := _sw_place(reach_b + 2.0, 0.0, {"speed": 0.0})` |
| 1266 | `scripts/game_main.gd:7999` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 1 | ⛔（按单位判定不适用） | 是 | `var lp := _sw_place(18.0, 0.0, {"speed": 0.0, "pierce": 1})` |
| 1267 | `scripts/game_main.gd:8000` | 未定 | 无几何关键字命中 | 18.0, 90.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var fr := _sw_place(18.0, 90.0, {"speed": 0.0, "friendly": true})` |
| 1268 | `scripts/game_main.gd:8010` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var c1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})` |
| 1269 | `scripts/game_main.gd:8016` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var c2 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})` |
| 1270 | `scripts/game_main.gd:8023` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var c3 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})` |
| 1271 | `scripts/game_main.gd:8035` | 未定 | 无几何关键字命中 | 18.0, 45.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `ring.append(_sw_place(18.0, float(i) * 45.0, {"speed": 0.0, "dmg": 2.0}))` |
| 1272 | `scripts/game_main.gd:8053` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `pl.relic_shield_t = 2.0` |
| 1273 | `scripts/game_main.gd:8054` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var o1 := _sw_place(18.0, 0.0, {"speed": 0.0})` |
| 1274 | `scripts/game_main.gd:8063` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl.relic_shield_t = 0.0` |
| 1275 | `scripts/game_main.gd:8064` | 未定 | 无几何关键字命中 | 64.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(64.0 > reach_b,` |
| 1276 | `scripts/game_main.gd:8066` | 未定 | 无几何关键字命中 | 64.0 | ⛔（按单位判定不适用） | 是 | `64.0 > reach_b, true)` |
| 1277 | `scripts/game_main.gd:8067` | 未定 | 无几何关键字命中 | 40.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var o2 := _sw_place(reach_b + 40.0, 0.0, {"speed": 0.0})` |
| 1278 | `scripts/game_main.gd:8090` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var rb1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})` |
| 1279 | `scripts/game_main.gd:8091` | 未定 | 无几何关键字命中 | 18.0, 90.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var rb2 := _sw_place(18.0, 90.0, {"speed": 0.0, "dmg": 1.0})` |
| 1280 | `scripts/game_main.gd:8117` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var h2 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})` |
| 1281 | `scripts/game_main.gd:8119` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `pl._invuln_t = 0.0` |
| 1282 | `scripts/game_main.gd:8131` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var h1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})` |
| 1283 | `scripts/game_main.gd:8148` | 未定 | 无几何关键字命中 | 20.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var e1 := _ml_place("goblin", 20.0, 0.0)` |
| 1284 | `scripts/game_main.gd:8149` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `e1.speed = 60.0` |
| 1285 | `scripts/game_main.gd:8151` | 未定 | 无几何关键字命中 | 20.0, 180.0 | ⛔（按单位判定不适用） | 是 | `var e2 := _ml_place("goblin", 20.0, 180.0)` |
| 1286 | `scripts/game_main.gd:8152` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `e2.speed = 60.0` |
| 1287 | `scripts/game_main.gd:8154` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(e1._stun_t) == 0.0, "P8 新摆的怪初始未晕", e1._stun_t, 0.0)` |
| 1288 | `scripts/game_main.gd:8155` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `e1.apply_stun(0.1)` |
| 1289 | `scripts/game_main.gd:8156` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(e1._stun_t) > 0.0, "P8 apply_stun 置上计时位", e1._stun_t, ">0")` |
| 1290 | `scripts/game_main.gd:8161` | 未定 | 无几何关键字命中 | 30.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(e2.velocity.length() > 30.0,` |
| 1291 | `scripts/game_main.gd:8163` | 未定 | 无几何关键字命中 | 0.5, 1.0 | ⛔（按单位判定不适用） | 是 | `e1.apply_slow(0.5, 1.0)` |
| 1292 | `scripts/game_main.gd:8164` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `e1.apply_stun(0.1)` |
| 1293 | `scripts/game_main.gd:8166` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(e1._slow_t) == 1.0,` |
| 1294 | `scripts/game_main.gd:8168` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `e1._slow_t, 1.0)` |
| 1295 | `scripts/game_main.gd:8169` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `e1._stun_t = 0.0` |
| 1296 | `scripts/game_main.gd:8172` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(e1._slow_t) < 1.0,` |
| 1297 | `scripts/game_main.gd:8174` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 60.0, 0.0 | 240.0・0.0 | 是 | `e1.global_position = pl.global_position + Vector2(60.0, 0.0)` |
| 1298 | `scripts/game_main.gd:8175` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `e1.apply_stun(0.5)` |
| 1299 | `scripts/game_main.gd:8176` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `e1._knock = Vector2.RIGHT * 60.0` |
| 1300 | `scripts/game_main.gd:8181` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(e1.velocity == Vector2.RIGHT * 60.0,` |
| 1301 | `scripts/game_main.gd:8183` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `e1.velocity, Vector2.RIGHT * 60.0)` |
| 1302 | `scripts/game_main.gd:8184` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(e1._knock.length()) < 60.0,` |
| 1303 | `scripts/game_main.gd:8186` | 未定 | 无几何关键字命中 | 20.0, 90.0 | ⛔（按单位判定不适用） | 是 | `var e3 := _ml_place("goblin", 20.0, 90.0)` |
| 1304 | `scripts/game_main.gd:8187` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `e3.speed = 60.0` |
| 1305 | `scripts/game_main.gd:8189` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `e3.apply_stun(0.1)` |
| 1306 | `scripts/game_main.gd:8192` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(e3._stun_t) == 0.0, "P8 0.1s＝6 拍后计时归零（FIXED_DT 递减的换算面）",` |
| 1307 | `scripts/game_main.gd:8193` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `e3._stun_t, 0.0)` |
| 1308 | `scripts/game_main.gd:8194` | 未定 | 无几何关键字命中 | 30.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(e3.velocity.length() > 30.0, "P8 晕到期后主动位移恢复", e3.velocity.length(), ">30")` |
| 1309 | `scripts/game_main.gd:8195` | 未定 | 无几何关键字命中 | 20.0, 45.0 | ⛔（按单位判定不适用） | 是 | `var eb := _ml_place("goblin", 20.0, 45.0)` |
| 1310 | `scripts/game_main.gd:8197` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `eb.apply_stun(1.0)` |
| 1311 | `scripts/game_main.gd:8198` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `eb.apply_stun(1.0)` |
| 1312 | `scripts/game_main.gd:8199` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_pd_assert(float(eb._stun_t) == 0.0,` |
| 1313 | `scripts/game_main.gd:8200` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"P8 boss 变体的 Slug 免疫：连调两次 '_stun_t' 仍为 0（实稿 §3.3 硬约束）", eb._stun_t, 0.0)` |
| 1314 | `scripts/game_main.gd:8221` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var g1 := _sw_place(18.0, 0.0, {"speed": 0.0})` |
| 1315 | `scripts/game_main.gd:8253` | 未定 | 无几何关键字命中 | 18.0, 0.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var pb1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})` |
| 1316 | `scripts/game_main.gd:8265` | 未定 | 无几何关键字命中 | 18.0, 45.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var pc1 := _sw_place(18.0, 45.0, {"speed": 0.0, "dmg": 2.0})` |
| 1317 | `scripts/game_main.gd:8271` | 未定 | 无几何关键字命中 | 18.0, 135.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var pc2 := _sw_place(18.0, 135.0, {"speed": 0.0, "dmg": 2.0})` |
| 1318 | `scripts/game_main.gd:8277` | 未定 | 无几何关键字命中 | 18.0, 225.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `var pc3 := _sw_place(18.0, 225.0, {"speed": 0.0, "dmg": 2.0})` |
| 1319 | `scripts/game_main.gd:8287` | 未定 | 无几何关键字命中 | 18.0, 315.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var pd1 := _sw_place(18.0, 315.0, {"speed": 0.0, "dmg": 1.0})` |
| 1320 | `scripts/game_main.gd:8297` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 40.0, 0.0, 250.0, 2.0, 0 | 160.0・0.0・1000.0・8.0・0.0 | 是 | `spawn_player_bullet(pl.global_position + Vector2(40.0, 0.0), Vector2.RIGHT, 250.0, 2.0, 0,` |
| 1321 | `scripts/game_main.gd:8298` | 未定 | 无几何关键字命中 | 1.0, 0.62, 0.25, 1.0, 0.0, 1.4…（共 10 个数） | ⛔（按单位判定不适用） | 是 | `Color(1.0, 0.62, 0.25), 1.0, 0.0, 1.4, 0, 0.0, false, false, false, 0, 0)` |
| 1322 | `scripts/game_main.gd:8320` | 未定 | 无几何关键字命中 | 18.0, 45.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `kb.append(_sw_place(18.0, float(k8_i) * 45.0, {"speed": 0.0, "dmg": 1.0}))` |
| 1323 | `scripts/game_main.gd:8322` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var k8_max_d := 0.0` |
| 1324 | `scripts/game_main.gd:8482` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1 | -4.0・-4.0 | 是 | `var _og_body := Vector2i(-1, -1)` |
| 1325 | `scripts/game_main.gd:8650` | 未定 | 无几何关键字命中 | 0, 2.9 | ⛔（按单位判定不适用） | 是 | `_og_flat(0); _og_set_last_run(_og_oath_ne(), 2.9, true); _og_grant()` |
| 1326 | `scripts/game_main.gd:8898` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1 | -4.0・-4.0 | 是 | `_og_body = Vector2i(-1, -1)` |
| 1327 | `scripts/game_main.gd:8920` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -1, -1 | -4.0・-4.0 | 是 | `return Vector2i(-1, -1)` |
| 1328 | `scripts/game_main.gd:8927` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 2, 1 | 8.0・4.0 | 是 | `return Vector2i(s + 2, last + 1)` |
| 1329 | `scripts/game_main.gd:9521` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player._invuln_t = 0.0` |
| 1330 | `scripts/game_main.gd:9681` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(1.2, true, true).timeout` |
| 1331 | `scripts/game_main.gd:9700` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.crit_chance = 0.0` |
| 1332 | `scripts/game_main.gd:9701` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.skill_t = 0.0` |
| 1333 | `scripts/game_main.gd:9706` | 未定 | 无几何关键字命中 | 100.0, 100.0 | ⛔（按单位判定不适用） | 是 | `_la(player.mana_max == 100.0 and player.mana == 100.0, "A-01 上限=100 且 reset 后满",` |
| 1334 | `scripts/game_main.gd:9720` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 40.0` |
| 1335 | `scripts/game_main.gd:9734` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `if player.mana != 40.0:` |
| 1336 | `scripts/game_main.gd:9736` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 40.0` |
| 1337 | `scripts/game_main.gd:9762` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `_la(player.mana == 40.0 and idle_lo == idle_hi, "A-02 静置 %d 帧蓝量逐字不变" % _LING_IDLE_FRAMES,` |
| 1338 | `scripts/game_main.gd:9791` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 100.0` |
| 1339 | `scripts/game_main.gd:9795` | 未定 | 无几何关键字命中 | 2, 98.0, 0, 1 | ⛔（按单位判定不适用） | 是 | `_la(cost_z == 2 and player.mana == 98.0 and int(player.slot_shots.get("zhushan", 0)) == sh0 + 1,` |
| 1340 | `scripts/game_main.gd:9808` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 1.0` |
| 1341 | `scripts/game_main.gd:9811` | 未定 | 无几何关键字命中 | 1.0, 0 | ⛔（按单位判定不适用） | 是 | `_la(player.mana == 1.0 and int(player.slot_shots.get("zhushan", 0)) == sh1,` |
| 1342 | `scripts/game_main.gd:9816` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 0.0` |
| 1343 | `scripts/game_main.gd:9821` | 未定 | 无几何关键字命中 | 0.0, 0, 12 | ⛔（按单位判定不适用） | 是 | `_la(player.mana == 0.0 and int(player.slot_shots.get("zhushan", 0)) == sh2 + 12 and player.skill_active(),` |
| 1344 | `scripts/game_main.gd:9824` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.skill_t = 0.0` |
| 1345 | `scripts/game_main.gd:9827` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.0` |
| 1346 | `scripts/game_main.gd:9828` | 未定 | 无几何关键字命中 | 50.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 50.0` |
| 1347 | `scripts/game_main.gd:9829` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `var pk7 := _ling_spawn(6.0, Vector2.RIGHT)` |
| 1348 | `scripts/game_main.gd:9831` | 未定 | 无几何关键字命中 | 58.0 | ⛔（按单位判定不适用） | 是 | `_la(gone7 and is_equal_approx(player.mana, 58.0), "A-04 拾取灵光 +8",` |
| 1349 | `scripts/game_main.gd:9839` | 未定 | 无几何关键字命中 | 95.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 95.0` |
| 1350 | `scripts/game_main.gd:9840` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `var pk8 := _ling_spawn(6.0, Vector2.RIGHT)` |
| 1351 | `scripts/game_main.gd:9842` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `_la(gone8 and player.mana == 100.0, "B-04 95+8 封顶 100", "mana=%s ling_left=%s" % [player.mana, _ling_all_count()], "100.` |
| 1352 | `scripts/game_main.gd:9846` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 100.0` |
| 1353 | `scripts/game_main.gd:9847` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `var pk9 := _ling_spawn(6.0, Vector2.RIGHT)` |
| 1354 | `scripts/game_main.gd:9849` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `_la(gone9 and player.mana == 100.0, "B-05 满蓝拾取不溢出且消失",` |
| 1355 | `scripts/game_main.gd:9854` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 60.0` |
| 1356 | `scripts/game_main.gd:9855` | 未定 | 无几何关键字命中 | 6.0, 3 | ⛔（按单位判定不适用） | 是 | `var pk10 := _ling_spawn(6.0, Vector2.RIGHT, "diamond", 3)` |
| 1357 | `scripts/game_main.gd:9857` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `_la(gone10 and player.mana == 60.0, "A-05 拾取 diamond 蓝量不变",` |
| 1358 | `scripts/game_main.gd:9861` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `ling_mult = 0.7` |
| 1359 | `scripts/game_main.gd:9863` | 未定 | 无几何关键字命中 | 50.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 50.0` |
| 1360 | `scripts/game_main.gd:9864` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `var pk11 := _ling_spawn(6.0, Vector2.RIGHT)` |
| 1361 | `scripts/game_main.gd:9866` | 未定 | 无几何关键字命中 | 55.6 | ⛔（按单位判定不适用） | 是 | `_la(gone11 and is_equal_approx(player.mana, 55.6), "A-07 灾祸生效回蓝 5.6",` |
| 1362 | `scripts/game_main.gd:9868` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `ling_mult = 1.0` |
| 1363 | `scripts/game_main.gd:9879` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 100.0` |
| 1364 | `scripts/game_main.gd:9882` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `var pk12 := _ling_spawn(40.0, Vector2.UP)` |
| 1365 | `scripts/game_main.gd:9893` | 未定 | 无几何关键字命中 | 1, 0, 2, 0.0 | ⛔（按单位判定不适用） | 是 | `var net12: float = (float(d12[d12.size() - 1]) - float(d12[0])) if d12.size() >= 2 else 0.0` |
| 1366 | `scripts/game_main.gd:9894` | 未定 | 无几何关键字命中 | -8.0 | ⛔（按单位判定不适用） | 是 | `_la(mono12 and net12 <= -8.0, "V-07 40px 内吸附（严格递减且净靠近≥8px）",` |
| 1367 | `scripts/game_main.gd:9905` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `var pk13 := _ling_spawn(60.0, Vector2.DOWN)` |
| 1368 | `scripts/game_main.gd:9911` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 999.0, 0.0 | 3996.0・0.0 | 是 | `var p13b: Vector2 = pk13.global_position if alive13 else p13a + Vector2(999.0, 0.0)` |
| 1369 | `scripts/game_main.gd:9922` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 30.0, 30.0 | 120.0・120.0 | 是 | `var far := Vector2(30.0, 30.0)` |
| 1370 | `scripts/game_main.gd:9929` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 99999.0, 99999.0 | 399996.0・399996.0 | 是 | `drop_ling(Vector2(99999.0, 99999.0))` |
| 1371 | `scripts/game_main.gd:9931` | 未定 | 无几何关键字命中 | 24.0, 24.0 | ⛔（按单位判定不适用） | 是 | `var inb: bool = last.global_position.x >= 24.0 and last.global_position.y >= 24.0 \` |
| 1372 | `scripts/game_main.gd:9932` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 24.0, 24.0 | ⛔（按单位判定不适用） | 是 | `and last.global_position.x <= ARENA_W * TILE - 24.0 and last.global_position.y <= ARENA_H * TILE - 24.0` |
| 1373 | `scripts/game_main.gd:9934` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 24.0, 24.0 | ⛔（按单位判定不适用） | 是 | `"[24, %s] 内" % str([ARENA_W * TILE - 24.0, ARENA_H * TILE - 24.0]))` |
| 1374 | `scripts/game_main.gd:9940` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player._reload_t = 0.0` |
| 1375 | `scripts/game_main.gd:9941` | 未定 | 无几何关键字命中 | 70.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 70.0` |
| 1376 | `scripts/game_main.gd:9944` | 未定 | 无几何关键字命中 | 70.0, 1 | ⛔（按单位判定不适用） | 是 | `_la(player.mana == 70.0 and Player.melee_swings == sw0 + 1, "A-03' 近战 swing 蓝量变化=0",` |
| 1377 | `scripts/game_main.gd:9948` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 0.0` |
| 1378 | `scripts/game_main.gd:9950` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player._reload_t = 0.0` |
| 1379 | `scripts/game_main.gd:9953` | 未定 | 无几何关键字命中 | 0.0, 1 | ⛔（按单位判定不适用） | 是 | `_la(player.mana == 0.0 and Player.melee_swings == sw1 + 1, "B-02 蓝量 0 近战照常出手",` |
| 1380 | `scripts/game_main.gd:9957` | 未定 | 无几何关键字命中 | 33.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 33.0` |
| 1381 | `scripts/game_main.gd:9960` | 未定 | 无几何关键字命中 | 33.0, 100.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(hud._mana_bar.value, 33.0) and is_equal_approx(hud._mana_bar.max_value, 100.0),` |
| 1382 | `scripts/game_main.gd:9964` | 未定 | 无几何关键字命中 | 50.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 50.0` |
| 1383 | `scripts/game_main.gd:9979` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 0.0` |
| 1384 | `scripts/game_main.gd:9986` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if player.mana != 0.0:` |
| 1385 | `scripts/game_main.gd:9988` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 0.0` |
| 1386 | `scripts/game_main.gd:9998` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `_la(player.mana == 0.0 and hud._mana_bar.visible and hud._mana_bar.value == 0.0 and Game.kills == kills19_0,` |
| 1387 | `scripts/game_main.gd:10006` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `player.mana = 3.0` |
| 1388 | `scripts/game_main.gd:10007` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player._reload_t = 0.0` |
| 1389 | `scripts/game_main.gd:10011` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_la(player._reload_t == rt0 and player.mana == 1.0,` |
| 1390 | `scripts/game_main.gd:10086` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `player._invuln_t = 0.0` |
| 1391 | `scripts/game_main.gd:10218` | 未定 | 无几何关键字命中 | 21 | ⛔（按单位判定不适用） | 是 | `const F8_DECLARED := 21` |
| 1392 | `scripts/game_main.gd:10245` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(f8.get_animation_speed("idle_" + f8_f2), 3.0) or not f8.get_animation_loop("idle_" + f8_f2):` |
| 1393 | `scripts/game_main.gd:10247` | 未定 | 无几何关键字命中 | 12.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(f8.get_animation_speed("walk_" + f8_f2), 12.0) or not f8.get_animation_loop("walk_" + f8_f2):` |
| 1394 | `scripts/game_main.gd:10249` | 未定 | 无几何关键字命中 | 12.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(f8.get_animation_speed("attack_" + f8_f2), 12.0) or f8.get_animation_loop("attack_" + f8_f2):` |
| 1395 | `scripts/game_main.gd:10251` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(f8.get_animation_speed("die_" + f8_f2), 6.0) or f8.get_animation_loop("die_" + f8_f2):` |
| 1396 | `scripts/game_main.gd:10271` | 未定 | 无几何关键字命中 | 32, 32, 0.0 | ⛔（按单位判定不适用） | 是 | `if f8_page.get_pixel(f8_c * 32 + f8_x, f8_r * 32 + f8_y).a > 0.0:` |
| 1397 | `scripts/game_main.gd:10291` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `if f8_p.a != 0.0 and f8_p.a != 1.0:` |
| 1398 | `scripts/game_main.gd:10310` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 128, 32, 32 | 0.0・512.0・128.0・128.0 | 是 | `var f8_ca := f8_page.get_region(Rect2i(0, f8_i * 128, 32, 32))` |
| 1399 | `scripts/game_main.gd:10311` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 128, 32, 32 | 0.0・512.0・128.0・128.0 | 是 | `var f8_cb := f8_page.get_region(Rect2i(0, f8_j * 128, 32, 32))` |
| 1400 | `scripts/game_main.gd:10324` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 128, 32, 32, 32 | 0.0・512.0・128.0・128.0・128.0 | 是 | `var f8_cell := f8_page.get_region(Rect2i(0, f8_i2 * 128 + f8_m2 * 32, 32, 32))` |
| 1401 | `scripts/game_main.gd:10327` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 99, 99 | 396.0・396.0 | 是 | `var f8_min := Vector2i(99, 99)` |
| 1402 | `scripts/game_main.gd:10363` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 32, 32 | 128.0・128.0 | 是 | `var f8_reg := f8_page.get_region(Rect2i(f8_rx, f8_ry, 32, 32))` |
| 1403 | `scripts/game_main.gd:10386` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 128, 128 | 512.0・512.0 | 是 | `if f8_at == null or f8_at.region.size != Vector2(128, 128) \` |
| 1404 | `scripts/game_main.gd:10392` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 128, 128 | 512.0・512.0 | 是 | `var f8_cr := Vector2i(int(f8_at.region.position.x) / 128, int(f8_at.region.position.y) / 128)` |
| 1405 | `scripts/game_main.gd:10396` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 128, 128, 128, 128 | 512.0・512.0・512.0・512.0 | 是 | `f8_cells[f8_cr] = f8_apage.get_region(Rect2i(f8_cr.x * 128, f8_cr.y * 128, 128, 128)) \` |
| 1406 | `scripts/game_main.gd:10430` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 45.0, 45.0 | 180.0・180.0 | 是 | `var f8_v := Vector2(cos(deg_to_rad(45.0 * f8_a)), sin(deg_to_rad(45.0 * f8_a)))` |
| 1407 | `scripts/game_main.gd:10446` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 22.5, 45.0, 22.5, 45.0 | 90.0・180.0・90.0・180.0 | 是 | `var f8_bv := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_b)), sin(deg_to_rad(22.5 + 45.0 * f8_b)))` |
| 1408 | `scripts/game_main.gd:10460` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 22.5, 45.0, 22.5, 45.0 | 90.0・180.0・90.0・180.0 | 是 | `var f8_bv2 := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_bd)), sin(deg_to_rad(22.5 + 45.0 * f8_bd)))` |
| 1409 | `scripts/game_main.gd:10472` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 45.0, 7.0, 45.0, 7.0 | 180.0・28.0・180.0・28.0 | 是 | `var f8_v2 := Vector2(cos(deg_to_rad(45.0 * f8_c2 + 7.0)), sin(deg_to_rad(45.0 * f8_c2 + 7.0)))` |
| 1410 | `scripts/game_main.gd:10488` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 45.0, 45.0 | 180.0・180.0 | 是 | `var f8_dv := Vector2(cos(deg_to_rad(45.0 * f8_d)), sin(deg_to_rad(45.0 * f8_d)))` |
| 1411 | `scripts/game_main.gd:10495` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `player.velocity = f8_dv * 100.0` |
| 1412 | `scripts/game_main.gd:10505` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 135.0, 135.0 | 540.0・540.0 | 是 | `player._aim = Vector2(cos(deg_to_rad(135.0)), sin(deg_to_rad(135.0)))` |
| 1413 | `scripts/game_main.gd:10508` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 225.0, 225.0 | 900.0・900.0 | 是 | `player._aim = Vector2(cos(deg_to_rad(225.0)), sin(deg_to_rad(225.0)))` |
| 1414 | `scripts/game_main.gd:10529` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 4.0, 12.0, 3 | ⛔（按单位判定不适用） | 是 | `var f8_b3: bool = is_equal_approx(player._attack_anim_len(), 4.0 / 12.0) and player._attack_last_cell() == 3` |
| 1415 | `scripts/game_main.gd:10531` | 未定 | 无几何关键字命中 | 4.0, 12.0 | ⛔（按单位判定不适用） | 是 | `f8_b3 = f8_b3 and is_equal_approx(player._walk_cycle_len(), 4.0 / 12.0)` |
| 1416 | `scripts/game_main.gd:10545` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 22.5, 22.5 | 90.0・90.0 | 是 | `var f8_base := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))` |
| 1417 | `scripts/game_main.gd:10547` | 未定 | 无几何关键字命中 | -3.0, 2, 0, 3.0 | ⛔（按单位判定不适用） | 是 | `player._aim = f8_base.rotated(deg_to_rad(-3.0 if f8_s % 2 == 0 else 3.0))` |
| 1418 | `scripts/game_main.gd:10569` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 22.5, 22.5 | 90.0・90.0 | 是 | `var f8_base_b := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))` |
| 1419 | `scripts/game_main.gd:10571` | 未定 | 无几何关键字命中 | -3.0, 2, 0, 3.0, 100.0 | ⛔（按单位判定不适用） | 是 | `var f8_vb: Vector2 = f8_base_b.rotated(deg_to_rad(-3.0 if f8_sb % 2 == 0 else 3.0)) * 100.0` |
| 1420 | `scripts/game_main.gd:10602` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 100 | 0.0・400.0 | 是 | `player.velocity = Vector2(0, 100)` |
| 1421 | `scripts/game_main.gd:10676` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 128, 128 | 512.0・512.0 | 是 | `if at2 != null and at2.region.size == Vector2(128, 128):` |
| 1422 | `scripts/game_state.gd:20` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `const COMBO_WINDOW := 3.0` |
| 1423 | `scripts/game_state.gd:22` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `const FIXED_DT := 1.0 / 60.0` |
| 1424 | `scripts/game_state.gd:24` | 未定 | 无几何关键字命中 | 8 | ⛔（按单位判定不适用） | 是 | `const R106_BUFFER_TTL := 8` |
| 1425 | `scripts/game_state.gd:47` | 时间/帧 | 名含时间关键字 TIME | 0.0 | ⛔（按单位判定不适用） | 否 | `var time := 0.0` |
| 1426 | `scripts/game_state.gd:55` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var combo_t := 0.0` |
| 1427 | `scripts/game_state.gd:57` | 世界px（候选） | 名含几何关键字 STEP | 4 | 16.0 | 否 | `const HITSTOP_STEPS := 4` |
| 1428 | `scripts/game_state.gd:58` | 世界px（候选） | 名含几何关键字 STEP | 6 | 24.0 | 否 | `const HITSTOP_STEPS_HEAVY := 6` |
| 1429 | `scripts/game_state.gd:59` | 世界px（候选） | 名含几何关键字 STEP | 3 | 12.0 | 否 | `const HITSTOP_STEPS_BOSS := 3` |
| 1430 | `scripts/game_state.gd:60` | 世界px（候选） | 名含几何关键字 STEP | 5 | 20.0 | 否 | `const HITSTOP_STEPS_BOSS_HEAVY := 5` |
| 1431 | `scripts/game_state.gd:61` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var hitstop_t := 0.0` |
| 1432 | `scripts/game_state.gd:84` | 未定 | 无几何关键字命中 | 1.0, 0.8, 0.9, 1.0 | ⛔（按单位判定不适用） | 是 | `var settings := {"master": 1.0, "bgm": 0.8, "sfx": 0.9, "shake": 1.0, "compact_hud": false,` |
| 1433 | `scripts/game_state.gd:89` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var enemy_speed_mult := 1.0` |
| 1434 | `scripts/game_state.gd:108` | 未定 | 无几何关键字命中 | 0.0, 0, 0, 0 | ⛔（按单位判定不适用） | 是 | `"total_time": 0.0, "total_earned": 0, "last_played": 0, "saved_at": 0,` |
| 1435 | `scripts/game_state.gd:193` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if combo_t <= 0.0:` |
| 1436 | `scripts/game_state.gd:200` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if hitstop_t > 0.0:` |
| 1437 | `scripts/game_state.gd:201` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `hitstop_t = maxf(0.0, hitstop_t - delta)` |
| 1438 | `scripts/game_state.gd:349` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 10, 10, 1 | 40.0・40.0・4.0 | 是 | `inject_r106_input("bomb", Vector2.RIGHT, Vector2(10, 10), false, 1)` |
| 1439 | `scripts/game_state.gd:350` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 20, 20, 1 | 80.0・80.0・4.0 | 是 | `inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)` |
| 1440 | `scripts/game_state.gd:353` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 20, 20, 1 | 80.0・80.0・4.0 | 是 | `inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)` |
| 1441 | `scripts/game_state.gd:393` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `hitstop_t = 0.0` |
| 1442 | `scripts/game_state.gd:395` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `time = 0.0` |
| 1443 | `scripts/game_state.gd:403` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `combo_t = 0.0` |
| 1444 | `scripts/game_state.gd:405` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `enemy_speed_mult = 1.0` |
| 1445 | `scripts/game_state.gd:414` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `calamity_speed_mult = 1.0` |
| 1446 | `scripts/game_state.gd:470` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `time = float(d.get("time", 0.0))` |
| 1447 | `scripts/game_state.gd:511` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `const META_RATE := 2.0` |
| 1448 | `scripts/game_state.gd:695` | 未定 | 无几何关键字命中 | 1.0, 0.5 | ⛔（按单位判定不适用） | 是 | `n = int(n * (1.0 + 0.5 * float(calamity_floors.size()) / float(_d_total)))` |
| 1449 | `scripts/game_state.gd:791` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var t := float(e.get("time", 0.0))` |
| 1450 | `scripts/game_state.gd:792` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `if layers < 0 or t < 0.0:` |
| 1451 | `scripts/game_state.gd:815` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var t := int(e.get("time", 0.0))` |
| 1452 | `scripts/game_state.gd:817` | 未定 | 无几何关键字命中 | 0, 60.0, 60 | ⛔（按单位判定不适用） | 是 | `int(e.get("layers", 0)), int(t / 60.0), t % 60])` |
| 1453 | `scripts/game_state.gd:827` | 时间/帧 | 名含时间关键字 TIME | 0.0 | ⛔（按单位判定不适用） | 否 | `var prev_time := float(cfg.get_value("daily", k + "_time", 0.0))` |
| 1454 | `scripts/game_state.gd:828` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var better := layers > prev_layers or (layers == prev_layers and (prev_time <= 0.0 or time_sec < prev_time))` |
| 1455 | `scripts/game_state.gd:856` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `"time": float(cfg.get_value("daily", k + "_time", 0.0))}` |
| 1456 | `scripts/game_state.gd:862` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var calamity_speed_mult := 1.0` |
| 1457 | `scripts/game_state.gd:925` | 未定 | 无几何关键字命中 | 1.0, 0.0 | ⛔（按单位判定不适用） | 是 | `func sfx(name: String, pitch := 1.0, volume_db := 0.0) -> void:` |
| 1458 | `scripts/game_state.gd:954` | 未定 | 无几何关键字命中 | 1.0, 0.0, 2.0 | ⛔（按单位判定不适用） | 是 | `main.add_shake(amount * clampf(float(settings.get("shake", 1.0)), 0.0, 2.0))` |
| 1459 | `scripts/game_state.gd:959` | 未定 | 无几何关键字命中 | 1.0, 0.001, 1.0 | ⛔（按单位判定不适用） | 是 | `return linear_to_db(clampf(float(settings.get(key, 1.0)), 0.001, 1.0))` |
| 1460 | `scripts/game_state.gd:1025` | 未定 | 无几何关键字命中 | 0.0, 0, 0, 0 | ⛔（按单位判定不适用） | 是 | `"total_time": 0.0, "total_earned": 0, "last_played": 0, "saved_at": 0,` |
| 1461 | `scripts/game_state.gd:1103` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `meta["total_time"] = maxf(0.0, float(cfg.get_value("meta", "total_time", 0.0)))` |
| 1462 | `scripts/game_state.gd:1305` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `meta["total_time"] = float(meta.get("total_time", 0.0)) + float(stats.get("time", 0.0))` |
| 1463 | `scripts/game_state.gd:1372` | 未定 | 无几何关键字命中 | 1.0, 1, 0.1 | ⛔（按单位判定不适用） | 是 | `add_score(int(base_score * (1.0 + (combo - 1) * 0.1)))` |
| 1464 | `scripts/game_state.gd:1401` | 未定 | 无几何关键字命中 | 1.0, 0.6 | ⛔（按单位判定不适用） | 是 | `_slow_tween.tween_property(self, "enemy_speed_mult", 1.0, 0.6)` |
| 1465 | `scripts/hud.gd:9` | UI 文案/数值 | UI 文件 hud.gd | 12.0 | ⛔（按单位判定不适用） | 否 | `const LEFT_COL_X := 12.0` |
| 1466 | `scripts/hud.gd:10` | UI 文案/数值 | UI 文件 hud.gd | 12.0 | ⛔（按单位判定不适用） | 否 | `const LEFT_COL_GAP := 12.0` |
| 1467 | `scripts/hud.gd:75` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `var _trace_lift := 0.0` |
| 1468 | `scripts/hud.gd:81` | UI 文案/数值 | UI 文件 hud.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `var _font_scale := 1.0` |
| 1469 | `scripts/hud.gd:91` | UI 文案/数值 | UI 文件 hud.gd | 0.85, 1.0, 1.2, 1, 0, 2 | ⛔（按单位判定不适用） | 否 | `_font_scale = [0.85, 1.0, 1.2][clampi(int(Game.settings.get("ui_font", 1)), 0, 2)]` |
| 1470 | `scripts/hud.gd:100` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 12, 12 | ⛔（按单位判定不适用） | 是 | `panel.position = Vector2(12, 12)` |
| 1471 | `scripts/hud.gd:109` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 44, 44 | ⛔（按单位判定不适用） | 是 | `face.custom_minimum_size = Vector2(44, 44)` |
| 1472 | `scripts/hud.gd:118` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 170, 14 | ⛔（按单位判定不适用） | 是 | `_hp_bar.custom_minimum_size = Vector2(170, 14)` |
| 1473 | `scripts/hud.gd:123` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 170, 6 | ⛔（按单位判定不适用） | 是 | `_xp_bar.custom_minimum_size = Vector2(170, 6)` |
| 1474 | `scripts/hud.gd:131` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 170, 8 | ⛔（按单位判定不适用） | 是 | `_mana_bar.custom_minimum_size = Vector2(170, 8)` |
| 1475 | `scripts/hud.gd:159` | UI 文案/数值 | UI 文件 hud.gd | -14.0 | ⛔（按单位判定不适用） | 否 | `tr.offset_right = -14.0` |
| 1476 | `scripts/hud.gd:160` | UI 文案/数值 | UI 文件 hud.gd | 10.0 | ⛔（按单位判定不适用） | 否 | `tr.offset_top = 10.0` |
| 1477 | `scripts/hud.gd:161` | UI 文案/数值 | UI 文件 hud.gd | -190.0 | ⛔（按单位判定不适用） | 否 | `tr.offset_left = -190.0` |
| 1478 | `scripts/hud.gd:172` | UI 文案/数值 | UI 文件 hud.gd | 64.0 | ⛔（按单位判定不适用） | 否 | `_banner.offset_top = 64.0` |
| 1479 | `scripts/hud.gd:175` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_banner.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1480 | `scripts/hud.gd:177` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_banner.modulate.a = 0.0` |
| 1481 | `scripts/hud.gd:183` | UI 文案/数值 | UI 文件 hud.gd | 14.0 | ⛔（按单位判定不适用） | 否 | `_boss_box.offset_top = 14.0` |
| 1482 | `scripts/hud.gd:184` | UI 文案/数值 | UI 文件 hud.gd | -170.0 | ⛔（按单位判定不适用） | 否 | `_boss_box.offset_left = -170.0` |
| 1483 | `scripts/hud.gd:185` | UI 文案/数值 | UI 文件 hud.gd | 170.0 | ⛔（按单位判定不适用） | 否 | `_boss_box.offset_right = 170.0` |
| 1484 | `scripts/hud.gd:194` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, 10 | ⛔（按单位判定不适用） | 是 | `_boss_bar.custom_minimum_size = Vector2(0, 10)` |
| 1485 | `scripts/hud.gd:203` | UI 文案/数值 | UI 文件 hud.gd | -36.0 | ⛔（按单位判定不适用） | 否 | `_combo.offset_right = -36.0` |
| 1486 | `scripts/hud.gd:204` | UI 文案/数值 | UI 文件 hud.gd | 200.0 | ⛔（按单位判定不适用） | 否 | `_combo.offset_top = 200.0` |
| 1487 | `scripts/hud.gd:206` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.7, 0.3 | ⛔（按单位判定不适用） | 否 | `_combo.add_theme_color_override("font_color", Color(1.0, 0.7, 0.3))` |
| 1488 | `scripts/hud.gd:207` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_combo.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1489 | `scripts/hud.gd:209` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_combo.modulate.a = 0.0` |
| 1490 | `scripts/hud.gd:218` | UI 文案/数值 | UI 文件 hud.gd | -12.0 | ⛔（按单位判定不适用） | 否 | `_hint_label.offset_bottom = -12.0` |
| 1491 | `scripts/hud.gd:221` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_hint_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1492 | `scripts/hud.gd:225` | UI 文案/数值 | UI 文件 hud.gd | 9.0 | ⛔（按单位判定不适用） | 否 | `hint_tw.tween_interval(9.0)` |
| 1493 | `scripts/hud.gd:226` | UI 文案/数值 | UI 文件 hud.gd | 0.0, 1.2 | ⛔（按单位判定不适用） | 否 | `hint_tw.tween_property(_hint_label, "modulate:a", 0.0, 1.2)` |
| 1494 | `scripts/hud.gd:237` | UI 文案/数值 | UI 文件 hud.gd | 0.9, 0.25, 0.2 | ⛔（按单位判定不适用） | 否 | `var go := _overlay(root, "你倒下了", Color(0.9, 0.25, 0.2))` |
| 1495 | `scripts/hud.gd:248` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.82, 0.42 | ⛔（按单位判定不适用） | 否 | `_crystal_label.add_theme_color_override("font_color", Color(1.0, 0.82, 0.42))` |
| 1496 | `scripts/hud.gd:253` | UI 文案/数值 | UI 文件 hud.gd | 0.72, 0.72, 0.78 | ⛔（按单位判定不适用） | 否 | `_balance_label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))` |
| 1497 | `scripts/hud.gd:258` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 420, 0 | ⛔（按单位判定不适用） | 是 | `_unlock_label.custom_minimum_size = Vector2(420, 0)` |
| 1498 | `scripts/hud.gd:260` | UI 文案/数值 | UI 文件 hud.gd | 0.72, 0.72, 0.78 | ⛔（按单位判定不适用） | 否 | `_unlock_label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))` |
| 1499 | `scripts/hud.gd:269` | UI 文案/数值 | UI 文件 hud.gd | 0.25, 0.55 | ⛔（按单位判定不适用） | 否 | `blink.tween_property(retry, "modulate:a", 0.25, 0.55)` |
| 1500 | `scripts/hud.gd:270` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.55 | ⛔（按单位判定不适用） | 否 | `blink.tween_property(retry, "modulate:a", 1.0, 0.55)` |
| 1501 | `scripts/hud.gd:274` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 160, 36 | ⛔（按单位判定不适用） | 是 | `to_menu.custom_minimum_size = Vector2(160, 36)` |
| 1502 | `scripts/hud.gd:282` | UI 文案/数值 | UI 文件 hud.gd | 0.9, 0.8, 0.5 | ⛔（按单位判定不适用） | 否 | `var ps := _overlay(root, "已暂停", Color(0.9, 0.8, 0.5))` |
| 1503 | `scripts/hud.gd:307` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_boss_box.visible = hp > 0.0` |
| 1504 | `scripts/hud.gd:336` | UI 文案/数值 | UI 文件 hud.gd | -14.0 | ⛔（按单位判定不适用） | 否 | `map_panel.offset_right = -14.0` |
| 1505 | `scripts/hud.gd:337` | UI 文案/数值 | UI 文件 hud.gd | 92.0 | ⛔（按单位判定不适用） | 否 | `map_panel.offset_top = 92.0` |
| 1506 | `scripts/hud.gd:341` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 130, 96 | ⛔（按单位判定不适用） | 是 | `_minimap.custom_minimum_size = Vector2(130, 96)` |
| 1507 | `scripts/hud.gd:349` | UI 文案/数值 | UI 文件 hud.gd | 12.0 | ⛔（按单位判定不适用） | 否 | `bl.offset_left = 12.0` |
| 1508 | `scripts/hud.gd:350` | UI 文案/数值 | UI 文件 hud.gd | -44.0 | ⛔（按单位判定不适用） | 否 | `bl.offset_bottom = -44.0` |
| 1509 | `scripts/hud.gd:360` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_skill_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1510 | `scripts/hud.gd:364` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 110, 8 | ⛔（按单位判定不适用） | 是 | `_skill_bar.custom_minimum_size = Vector2(110, 8)` |
| 1511 | `scripts/hud.gd:366` | UI 文案/数值 | UI 文件 hud.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `_skill_bar.max_value = 1.0` |
| 1512 | `scripts/hud.gd:367` | UI 文案/数值 | UI 文件 hud.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `_skill_bar.value = 1.0` |
| 1513 | `scripts/hud.gd:377` | UI 文案/数值 | UI 文件 hud.gd | 0.08, 0.08, 0.12, 0.85 | ⛔（按单位判定不适用） | 否 | `sb.bg_color = Color(0.08, 0.08, 0.12, 0.85)` |
| 1514 | `scripts/hud.gd:378` | UI 文案/数值 | UI 文件 hud.gd | 0.35, 0.35, 0.4 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(0.35, 0.35, 0.4)` |
| 1515 | `scripts/hud.gd:383` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 46, 26 | ⛔（按单位判定不适用） | 是 | `p.custom_minimum_size = Vector2(46, 26)` |
| 1516 | `scripts/hud.gd:395` | UI 文案/数值 | UI 文件 hud.gd | 0.75, 0.75, 0.8 | ⛔（按单位判定不适用） | 否 | `swap_hint.add_theme_color_override("font_color", Color(0.75, 0.75, 0.8))` |
| 1517 | `scripts/hud.gd:396` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `swap_hint.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1518 | `scripts/hud.gd:404` | UI 文案/数值 | UI 文件 hud.gd | 0.78, 0.62, 1.0 | ⛔（按单位判定不适用） | 否 | `_suffix_label.add_theme_color_override("font_color", Color(0.78, 0.62, 1.0))` |
| 1519 | `scripts/hud.gd:405` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_suffix_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1520 | `scripts/hud.gd:414` | UI 文案/数值 | UI 文件 hud.gd | -40.0 | ⛔（按单位判定不适用） | 否 | `_toast.offset_bottom = -40.0` |
| 1521 | `scripts/hud.gd:417` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.85, 0.4 | ⛔（按单位判定不适用） | 否 | `_toast.add_theme_color_override("font_color", Color(1.0, 0.85, 0.4))` |
| 1522 | `scripts/hud.gd:418` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_toast.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1523 | `scripts/hud.gd:420` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_toast.modulate.a = 0.0` |
| 1524 | `scripts/hud.gd:438` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 20, 20 | ⛔（按单位判定不适用） | 是 | `icon.custom_minimum_size = Vector2(20, 20)` |
| 1525 | `scripts/hud.gd:445` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `lbl.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1526 | `scripts/hud.gd:460` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_incense_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1527 | `scripts/hud.gd:466` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_trace_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1528 | `scripts/hud.gd:482` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `var lift: float = _trace_lift if c == _trace_label else 0.0` |
| 1529 | `scripts/hud.gd:507` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_trace_lift = 0.0` |
| 1530 | `scripts/hud.gd:513` | UI 文案/数值 | UI 文件 hud.gd | 0.45, 0.9, 0.95 | ⛔（按单位判定不适用） | 否 | `_trace_label.modulate = Color(0.45, 0.9, 0.95)` |
| 1531 | `scripts/hud.gd:515` | UI 文案/数值 | UI 文件 hud.gd | 0.15, 0.9 | ⛔（按单位判定不适用） | 否 | `_trace_tw.tween_property(_trace_label, "modulate:a", 0.15, 0.9)` |
| 1532 | `scripts/hud.gd:516` | UI 文案/数值 | UI 文件 hud.gd | -8.0, 0.9 | ⛔（按单位判定不适用） | 否 | `_trace_tw.parallel().tween_property(self, "_trace_lift", -8.0, 0.9)` |
| 1533 | `scripts/hud.gd:520` | UI 文案/数值 | UI 文件 hud.gd | 0.42, 0.42, 0.46 | ⛔（按单位判定不适用） | 否 | `_trace_label.modulate = Color(0.42, 0.42, 0.46)` |
| 1534 | `scripts/hud.gd:523` | UI 文案/数值 | UI 文件 hud.gd | 0.95, 0.8, 0.4 | ⛔（按单位判定不适用） | 否 | `_trace_label.modulate = Color(0.95, 0.8, 0.4)` |
| 1535 | `scripts/hud.gd:526` | UI 文案/数值 | UI 文件 hud.gd | 0.98, 0.96, 0.9 | ⛔（按单位判定不适用） | 否 | `_trace_label.modulate = Color(0.98, 0.96, 0.9)` |
| 1536 | `scripts/hud.gd:546` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 16, 16 | ⛔（按单位判定不适用） | 是 | `_modifier_icon.custom_minimum_size = Vector2(16, 16)` |
| 1537 | `scripts/hud.gd:553` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_modifier_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1538 | `scripts/hud.gd:562` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 16, 16 | ⛔（按单位判定不适用） | 是 | `ri.custom_minimum_size = Vector2(16, 16)` |
| 1539 | `scripts/hud.gd:569` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_resonance_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1540 | `scripts/hud.gd:582` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `l.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1541 | `scripts/hud.gd:591` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_theme_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1542 | `scripts/hud.gd:599` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_floor_sign_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1543 | `scripts/hud.gd:607` | UI 文案/数值 | UI 文件 hud.gd | 0.72, 0.72, 0.76 | ⛔（按单位判定不适用） | 否 | `_floor_sign_sub_label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.76))` |
| 1544 | `scripts/hud.gd:608` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_floor_sign_sub_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1545 | `scripts/hud.gd:616` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `_abyss_tier_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1546 | `scripts/hud.gd:634` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.85, 0.35 | ⛔（按单位判定不适用） | 否 | `Upgrades.TAGS[key]["color"] if n < need else Color(1.0, 0.85, 0.35))` |
| 1547 | `scripts/hud.gd:659` | UI 文案/数值 | UI 文件 hud.gd | 100.0 | ⛔（按单位判定不适用） | 否 | `int(roundf(p.chain_chance * 100.0)),` |
| 1548 | `scripts/hud.gd:660` | UI 文案/数值 | UI 文件 hud.gd | 100.0 | ⛔（按单位判定不适用） | 否 | `int(roundf(p.poison_chance * 100.0)),` |
| 1549 | `scripts/hud.gd:687` | UI 文案/数值 | UI 文件 hud.gd | 1, 1, 1, 0.4 | ⛔（按单位判定不适用） | 否 | `_slot_panels[i].modulate = Color(1, 1, 1, 0.4)` |
| 1550 | `scripts/hud.gd:690` | UI 文案/数值 | UI 文件 hud.gd | 1, 1, 1, 0.55 | ⛔（按单位判定不适用） | 否 | `_slot_panels[i].modulate = Color.WHITE if i == slot else Color(1, 1, 1, 0.55)` |
| 1551 | `scripts/hud.gd:692` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.72, 0.3, 0.35, 0.35, 0.4 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(1.0, 0.72, 0.3) if i == slot else Color(0.35, 0.35, 0.4)` |
| 1552 | `scripts/hud.gd:740` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 99, 99 | ⛔（按单位判定不适用） | 是 | `var min_c := Vector2i(99, 99)` |
| 1553 | `scripts/hud.gd:741` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | -99, -99 | ⛔（按单位判定不适用） | 是 | `var max_c := Vector2i(-99, -99)` |
| 1554 | `scripts/hud.gd:747` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 1, 1 | ⛔（按单位判定不适用） | 是 | `var span := Vector2(max_c.x - min_c.x + 1, max_c.y - min_c.y + 1)` |
| 1555 | `scripts/hud.gd:748` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 65, 14, 2.0, 48, 12, 2.0 | ⛔（按单位判定不适用） | 是 | `var origin := Vector2(65 - span.x * 14 / 2.0, 48 - span.y * 12 / 2.0)` |
| 1556 | `scripts/hud.gd:764` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 14, 12 | ⛔（按单位判定不适用） | 是 | `var pos := origin + Vector2(coord.x - min_c.x, coord.y - min_c.y) * Vector2(14, 12)` |
| 1557 | `scripts/hud.gd:766` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 11, 9 | ⛔（按单位判定不适用） | 是 | `r.size = Vector2(11, 9)` |
| 1558 | `scripts/hud.gd:770` | UI 文案/数值 | UI 文件 hud.gd | 0.95, 0.6, 0.25, 0.5, 0.52, 0.58 | ⛔（按单位判定不适用） | 否 | `r.color = Color(0.95, 0.6, 0.25) if not info["cleared"] else Color(0.5, 0.52, 0.58)` |
| 1559 | `scripts/hud.gd:772` | UI 文案/数值 | UI 文件 hud.gd | 0.28, 0.3, 0.36 | ⛔（按单位判定不适用） | 否 | `r.color = Color(0.28, 0.3, 0.36)` |
| 1560 | `scripts/hud.gd:779` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 3, -2 | ⛔（按单位判定不适用） | 是 | `l.position = pos + Vector2(3, -2)` |
| 1561 | `scripts/hud.gd:790` | UI 文案/数值 | UI 文件 hud.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `_toast.modulate.a = 1.0` |
| 1562 | `scripts/hud.gd:792` | UI 文案/数值 | UI 文件 hud.gd | 2.2 | ⛔（按单位判定不适用） | 否 | `_toast_tw.tween_interval(2.2)` |
| 1563 | `scripts/hud.gd:793` | UI 文案/数值 | UI 文件 hud.gd | 0.0, 0.5 | ⛔（按单位判定不适用） | 否 | `_toast_tw.tween_property(_toast, "modulate:a", 0.0, 0.5)` |
| 1564 | `scripts/hud.gd:800` | UI 文案/数值 | UI 文件 hud.gd | 0.0, 1.0 | ⛔（按单位判定不适用） | 否 | `var total: float = p.SKILL_CD if p.skill_cd > 0.0 else 1.0` |
| 1565 | `scripts/hud.gd:801` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 否 | `_skill_bar.value = 1.0 - p.skill_cd / total if p.skill_cd > 0.0 else 1.0` |
| 1566 | `scripts/hud.gd:802` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_skill_label.text = "空格·过载！" if p.skill_active() else ("空格·过载" if p.skill_cd <= 0.0 else "过载冷却")` |
| 1567 | `scripts/hud.gd:806` | UI 文案/数值 | UI 文件 hud.gd | 0.0001 | ⛔（按单位判定不适用） | 否 | `_mana_label.text = "蓝量 %d/%d" % [int(floor(p.mana + 0.0001)), int(p.mana_max)]` |
| 1568 | `scripts/hud.gd:841` | UI 文案/数值 | UI 文件 hud.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `l.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 1569 | `scripts/hud.gd:850` | UI px | UI 文件 hud.gd・律五⛔覆盖 UI（独立尺度批另议） | 16, 16 | ⛔（按单位判定不适用） | 是 | `t.custom_minimum_size = Vector2(16, 16)` |
| 1570 | `scripts/hud.gd:858` | UI 文案/数值 | UI 文件 hud.gd | 0.10, 0.10, 0.14, 0.82 | ⛔（按单位判定不适用） | 否 | `sb.bg_color = Color(0.10, 0.10, 0.14, 0.82)` |
| 1571 | `scripts/hud.gd:859` | UI 文案/数值 | UI 文件 hud.gd | 0.55, 0.35, 0.2 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(0.55, 0.35, 0.2)` |
| 1572 | `scripts/hud.gd:868` | UI 文案/数值 | UI 文件 hud.gd | 0.08, 0.08, 0.1, 0.9 | ⛔（按单位判定不适用） | 否 | `bg.bg_color = Color(0.08, 0.08, 0.1, 0.9)` |
| 1573 | `scripts/hud.gd:884` | UI 文案/数值 | UI 文件 hud.gd | 0, 0, 0, 0.62 | ⛔（按单位判定不适用） | 否 | `shade.color = Color(0, 0, 0, 0.62)` |
| 1574 | `scripts/hud.gd:908` | UI 文案/数值 | UI 文件 hud.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `_banner.modulate.a = 0.0` |
| 1575 | `scripts/hud.gd:910` | UI 文案/数值 | UI 文件 hud.gd | 1.0, 0.22 | ⛔（按单位判定不适用） | 否 | `_banner_tw.tween_property(_banner, "modulate:a", 1.0, 0.22)` |
| 1576 | `scripts/hud.gd:911` | UI 文案/数值 | UI 文件 hud.gd | 1.4 | ⛔（按单位判定不适用） | 否 | `_banner_tw.tween_interval(1.4)` |
| 1577 | `scripts/hud.gd:912` | UI 文案/数值 | UI 文件 hud.gd | 0.0, 0.45 | ⛔（按单位判定不适用） | 否 | `_banner_tw.tween_property(_banner, "modulate:a", 0.0, 0.45)` |
| 1578 | `scripts/hud.gd:920` | UI 文案/数值 | UI 文件 hud.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `_combo.modulate.a = 1.0` |
| 1579 | `scripts/hud.gd:921` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.25, 1.25 | ⛔（按单位判定不适用） | 是 | `_combo.scale = Vector2(1.25, 1.25)` |
| 1580 | `scripts/hud.gd:924` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.18 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(_combo, "scale", Vector2.ONE, 0.18)` |
| 1581 | `scripts/hud.gd:925` | UI 文案/数值 | UI 文件 hud.gd | 0.0, 1.6, 0.9 | ⛔（按单位判定不适用） | 否 | `tw.tween_property(_combo, "modulate:a", 0.0, 1.6).set_delay(0.9)` |
| 1582 | `scripts/hud.gd:971` | UI 文案/数值 | UI 文件 hud.gd | 0, 0.8 | ⛔（按单位判定不适用） | 否 | `_crystal_label.text = _crystal_line(picked, int(v)), 0, pay, 0.8)` |
| 1583 | `scripts/menu.gd:35` | UI 文案/数值 | UI 文件 menu.gd | 0.05, 0.04, 0.07, 0.93 | ⛔（按单位判定不适用） | 否 | `_shade.color = Color(0.05, 0.04, 0.07, 0.93)` |
| 1584 | `scripts/menu.gd:44` | UI 文案/数值 | UI 文件 menu.gd | 0.62, 0.62, 0.72, 0.5 | ⛔（按单位判定不适用） | 否 | `bg.modulate = Color(0.62, 0.62, 0.72, 0.5)` |
| 1585 | `scripts/menu.gd:55` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.82, 0.42 | ⛔（按单位判定不适用） | 否 | `_title.add_theme_color_override("font_color", Color(1.0, 0.82, 0.42))` |
| 1586 | `scripts/menu.gd:56` | UI 文案/数值 | UI 文件 menu.gd | 0.08, 0.05, 0.07 | ⛔（按单位判定不适用） | 否 | `_title.add_theme_color_override("font_outline_color", Color(0.08, 0.05, 0.07))` |
| 1587 | `scripts/menu.gd:81` | UI 文案/数值 | UI 文件 menu.gd | 0.05, 0.04, 0.07, 0.985 | ⛔（按单位判定不适用） | 否 | `_shade.color = Color(0.05, 0.04, 0.07, 0.985)` |
| 1588 | `scripts/menu.gd:111` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.86, 0.52 | ⛔（按单位判定不适用） | 否 | `big.add_theme_color_override("font_color", Color(1.0, 0.86, 0.52))` |
| 1589 | `scripts/menu.gd:112` | UI 文案/数值 | UI 文件 menu.gd | 0.10, 0.05, 0.04 | ⛔（按单位判定不适用） | 否 | `big.add_theme_color_override("font_outline_color", Color(0.10, 0.05, 0.04))` |
| 1590 | `scripts/menu.gd:118` | UI 文案/数值 | UI 文件 menu.gd | 0.74, 0.70, 0.78 | ⛔（按单位判定不适用） | 否 | `en.add_theme_color_override("font_color", Color(0.74, 0.70, 0.78))` |
| 1591 | `scripts/menu.gd:121` | UI 文案/数值 | UI 文件 menu.gd | 0.95, 0.72, 0.32, 0.85 | ⛔（按单位判定不适用） | 否 | `rule.color = Color(0.95, 0.72, 0.32, 0.85)` |
| 1592 | `scripts/menu.gd:122` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 320, 2 | ⛔（按单位判定不适用） | 是 | `rule.custom_minimum_size = Vector2(320, 2)` |
| 1593 | `scripts/menu.gd:128` | UI 文案/数值 | UI 文件 menu.gd | 0.58, 0.56, 0.63 | ⛔（按单位判定不适用） | 否 | `tag.add_theme_color_override("font_color", Color(0.58, 0.56, 0.63))` |
| 1594 | `scripts/menu.gd:134` | UI 文案/数值 | UI 文件 menu.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `var bt := int(best.get("time", 0.0))` |
| 1595 | `scripts/menu.gd:135` | UI 文案/数值 | UI 文件 menu.gd | 60.0, 60 | ⛔（按单位判定不适用） | 否 | `best_label.text = "今日最佳：第 %d 层 · %02d:%02d" % [int(best["layers"]), int(bt / 60.0), bt % 60]` |
| 1596 | `scripts/menu.gd:137` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.9, 0.95 | ⛔（按单位判定不适用） | 否 | `best_label.add_theme_color_override("font_color", Color(0.6, 0.9, 0.95))` |
| 1597 | `scripts/menu.gd:144` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 268, 0 | ⛔（按单位判定不适用） | 是 | `right.custom_minimum_size = Vector2(268, 0)` |
| 1598 | `scripts/menu.gd:181` | UI 文案/数值 | UI 文件 menu.gd | 0.60, 0.58, 0.64 | ⛔（按单位判定不适用） | 否 | `foot.add_theme_color_override("font_color", Color(0.60, 0.58, 0.64))` |
| 1599 | `scripts/menu.gd:194` | UI 文案/数值 | UI 文件 menu.gd | 0.85, 0.78, 0.55 | ⛔（按单位判定不适用） | 否 | `share_label.add_theme_color_override("font_color", Color(0.85, 0.78, 0.55))` |
| 1600 | `scripts/menu.gd:201` | UI 文案/数值 | UI 文件 menu.gd | 0.62, 0.72, 0.68 | ⛔（按单位判定不适用） | 否 | `hist_label.add_theme_color_override("font_color", Color(0.62, 0.72, 0.68))` |
| 1601 | `scripts/menu.gd:207` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 188, 28 | ⛔（按单位判定不适用） | 是 | `edit.custom_minimum_size = Vector2(188, 28)` |
| 1602 | `scripts/menu.gd:212` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 52, 28 | ⛔（按单位判定不适用） | 是 | `copy_btn.custom_minimum_size = Vector2(52, 28)` |
| 1603 | `scripts/menu.gd:217` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 52, 28 | ⛔（按单位判定不适用） | 是 | `load_btn.custom_minimum_size = Vector2(52, 28)` |
| 1604 | `scripts/menu.gd:246` | UI 文案/数值 | UI 文件 menu.gd | 0.85, 0.55, 0.20, 0.06 | ⛔（按单位判定不适用） | 否 | `band.color = Color(0.85, 0.55, 0.20, 0.06)` |
| 1605 | `scripts/menu.gd:247` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, 0 | ⛔（按单位判定不适用） | 是 | `band.position = Vector2(0, 0)` |
| 1606 | `scripts/menu.gd:248` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 430, 720 | ⛔（按单位判定不适用） | 是 | `band.size = Vector2(430, 720)` |
| 1607 | `scripts/menu.gd:251` | UI 文案/数值 | UI 文件 menu.gd | 64.0, 656.0 | ⛔（按单位判定不适用） | 否 | `for y in [64.0, 656.0]:` |
| 1608 | `scripts/menu.gd:253` | UI 文案/数值 | UI 文件 menu.gd | 0.92, 0.70, 0.34, 0.26 | ⛔（按单位判定不适用） | 否 | `ln.color = Color(0.92, 0.70, 0.34, 0.26)` |
| 1609 | `scripts/menu.gd:254` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 90 | ⛔（按单位判定不适用） | 是 | `ln.position = Vector2(90, y)` |
| 1610 | `scripts/menu.gd:255` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 1100, 1 | ⛔（按单位判定不适用） | 是 | `ln.size = Vector2(1100, 1)` |
| 1611 | `scripts/menu.gd:259` | UI 文案/数值 | UI 文件 menu.gd | 0.92, 0.70, 0.34, 0.32 | ⛔（按单位判定不适用） | 否 | `sep.color = Color(0.92, 0.70, 0.34, 0.32)` |
| 1612 | `scripts/menu.gd:260` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 700, 205 | ⛔（按单位判定不适用） | 是 | `sep.position = Vector2(700, 205)` |
| 1613 | `scripts/menu.gd:261` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 1, 310 | ⛔（按单位判定不适用） | 是 | `sep.size = Vector2(1, 310)` |
| 1614 | `scripts/menu.gd:266` | UI 文案/数值 | UI 文件 menu.gd | 26.0, 3.5 | ⛔（按单位判定不适用） | 否 | `var sz := 26.0 - i * 3.5` |
| 1615 | `scripts/menu.gd:267` | UI 文案/数值 | UI 文件 menu.gd | 0.95, 0.72, 0.32, 0.17, 0.026 | ⛔（按单位判定不适用） | 否 | `r.color = Color(0.95, 0.72, 0.32, 0.17 - i * 0.026)` |
| 1616 | `scripts/menu.gd:269` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 2.0, 2.0 | ⛔（按单位判定不适用） | 是 | `r.pivot_offset = Vector2(sz / 2.0, sz / 2.0)` |
| 1617 | `scripts/menu.gd:270` | UI 文案/数值 | UI 文件 menu.gd | 4.0 | ⛔（按单位判定不适用） | 否 | `r.rotation = PI / 4.0` |
| 1618 | `scripts/menu.gd:271` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 112, 34, 150, 12 | ⛔（按单位判定不适用） | 是 | `r.position = Vector2(112 + i * 34, 150 + i * 12)` |
| 1619 | `scripts/menu.gd:276` | UI 文案/数值 | UI 文件 menu.gd | 22.0, 3.0 | ⛔（按单位判定不适用） | 否 | `var sz2 := 22.0 - i * 3.0` |
| 1620 | `scripts/menu.gd:277` | UI 文案/数值 | UI 文件 menu.gd | 0.95, 0.72, 0.32, 0.15, 0.023 | ⛔（按单位判定不适用） | 否 | `r2.color = Color(0.95, 0.72, 0.32, 0.15 - i * 0.023)` |
| 1621 | `scripts/menu.gd:279` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 2.0, 2.0 | ⛔（按单位判定不适用） | 是 | `r2.pivot_offset = Vector2(sz2 / 2.0, sz2 / 2.0)` |
| 1622 | `scripts/menu.gd:280` | UI 文案/数值 | UI 文件 menu.gd | 4.0 | ⛔（按单位判定不适用） | 否 | `r2.rotation = PI / 4.0` |
| 1623 | `scripts/menu.gd:281` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 1090, 30, 570, 10 | ⛔（按单位判定不适用） | 是 | `r2.position = Vector2(1090 - i * 30, 570 - i * 10)` |
| 1624 | `scripts/menu.gd:290` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 268, 50 | ⛔（按单位判定不适用） | 是 | `b.custom_minimum_size = Vector2(268, 50)` |
| 1625 | `scripts/menu.gd:296` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.90, 0.60 | ⛔（按单位判定不适用） | 否 | `b.add_theme_color_override("font_color", Color(1.0, 0.90, 0.60))` |
| 1626 | `scripts/menu.gd:298` | UI 文案/数值 | UI 文件 menu.gd | 0.26, 0.19, 0.10, 0.96 | ⛔（按单位判定不适用） | 否 | `sb.bg_color = Color(0.26, 0.19, 0.10, 0.96)` |
| 1627 | `scripts/menu.gd:299` | UI 文案/数值 | UI 文件 menu.gd | 0.95, 0.72, 0.32 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(0.95, 0.72, 0.32)` |
| 1628 | `scripts/menu.gd:304` | UI 文案/数值 | UI 文件 menu.gd | 0.38, 0.28, 0.13, 0.98 | ⛔（按单位判定不适用） | 否 | `hov.bg_color = Color(0.38, 0.28, 0.13, 0.98)` |
| 1629 | `scripts/menu.gd:305` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `hov.border_color = Color(1.0, 0.85, 0.45)` |
| 1630 | `scripts/menu.gd:308` | UI 文案/数值 | UI 文件 menu.gd | 0.44, 0.32, 0.14, 1.0 | ⛔（按单位判定不适用） | 否 | `prs.bg_color = Color(0.44, 0.32, 0.14, 1.0)` |
| 1631 | `scripts/menu.gd:329` | UI 文案/数值 | UI 文件 menu.gd | 0.05, 0.04, 0.07, 0.93 | ⛔（按单位判定不适用） | 否 | `_shade.color = Color(0.05, 0.04, 0.07, 0.93)` |
| 1632 | `scripts/menu.gd:412` | UI 文案/数值 | UI 文件 menu.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `var t := int(lr.get("time", 0.0))` |
| 1633 | `scripts/menu.gd:424` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `replay.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))` |
| 1634 | `scripts/menu.gd:436` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.95, 0.7, 0.72, 0.75, 0.82 | ⛔（按单位判定不适用） | 否 | `Color(0.6, 0.95, 0.7) if bool(oath.get("done", false)) else Color(0.72, 0.75, 0.82))` |
| 1635 | `scripts/menu.gd:452` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.95, 0.7, 0.72, 0.75, 0.82 | ⛔（按单位判定不适用） | 否 | `Color(0.6, 0.95, 0.7) if s_done else Color(0.72, 0.75, 0.82))` |
| 1636 | `scripts/menu.gd:460` | UI 文案/数值 | UI 文件 menu.gd | 0.78, 0.82, 0.9 | ⛔（按单位判定不适用） | 否 | `bl.add_theme_color_override("font_color", Color(0.78, 0.82, 0.9))` |
| 1637 | `scripts/menu.gd:471` | UI 文案/数值 | UI 文件 menu.gd | 0.78, 0.82, 0.9 | ⛔（按单位判定不适用） | 否 | `el.add_theme_color_override("font_color", Color(0.78, 0.82, 0.9))` |
| 1638 | `scripts/menu.gd:508` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.9, 0.95 | ⛔（按单位判定不适用） | 否 | `head.add_theme_color_override("font_color", Color(0.6, 0.9, 0.95))` |
| 1639 | `scripts/menu.gd:516` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 560, 6 | ⛔（按单位判定不适用） | 是 | `bar.custom_minimum_size = Vector2(560, 6)` |
| 1640 | `scripts/menu.gd:517` | UI 文案/数值 | UI 文件 menu.gd | 0.5, 0.9, 0.75 | ⛔（按单位判定不适用） | 否 | `bar.modulate = Color(0.5, 0.9, 0.75)` |
| 1641 | `scripts/menu.gd:530` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 560, 0 | ⛔（按单位判定不适用） | 是 | `body.custom_minimum_size = Vector2(560, 0)` |
| 1642 | `scripts/menu.gd:533` | UI 文案/数值 | UI 文件 menu.gd | 0.78, 0.82, 0.9, 0, 0.5, 0.52…（共 7 个数） | ⛔（按单位判定不适用） | 否 | `Color(0.78, 0.82, 0.9) if parts.size() > 0 else Color(0.5, 0.52, 0.58))` |
| 1643 | `scripts/menu.gd:549` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 560, 0 | ⛔（按单位判定不适用） | 是 | `fl_l.custom_minimum_size = Vector2(560, 0)` |
| 1644 | `scripts/menu.gd:551` | UI 文案/数值 | UI 文件 menu.gd | 0.62, 0.66, 0.72 | ⛔（按单位判定不适用） | 否 | `fl_l.add_theme_color_override("font_color", Color(0.62, 0.66, 0.72))` |
| 1645 | `scripts/menu.gd:572` | UI 文案/数值 | UI 文件 menu.gd | 0.75, 0.75, 0.8 | ⛔（按单位判定不适用） | 否 | `head.add_theme_color_override("font_color", Color(0.75, 0.75, 0.8))` |
| 1646 | `scripts/menu.gd:576` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 430, 208 | ⛔（按单位判定不适用） | 是 | `scroll.custom_minimum_size = Vector2(430, 208)` |
| 1647 | `scripts/menu.gd:592` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 110, 0 | ⛔（按单位判定不适用） | 是 | `l.custom_minimum_size = Vector2(110, 0)` |
| 1648 | `scripts/menu.gd:597` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 230, 26 | ⛔（按单位判定不适用） | 是 | `b.custom_minimum_size = Vector2(230, 26)` |
| 1649 | `scripts/menu.gd:605` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 150, 30 | ⛔（按单位判定不适用） | 是 | `reset.custom_minimum_size = Vector2(150, 30)` |
| 1650 | `scripts/menu.gd:663` | UI 文案/数值 | UI 文件 menu.gd | 1.4 | ⛔（按单位判定不适用） | 否 | `Game.safe_delay(1.4, self, true, func() -> void:` |
| 1651 | `scripts/menu.gd:703` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.9, 0.95 | ⛔（按单位判定不适用） | 否 | `balance.add_theme_color_override("font_color", Color(0.6, 0.9, 0.95))` |
| 1652 | `scripts/menu.gd:719` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.95, 0.7, 0.72, 0.75, 0.82 | ⛔（按单位判定不适用） | 否 | `Color(0.6, 0.95, 0.7) if odone else Color(0.72, 0.75, 0.82))` |
| 1653 | `scripts/menu.gd:732` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.95, 0.7, 0.72, 0.75, 0.82 | ⛔（按单位判定不适用） | 否 | `Color(0.6, 0.95, 0.7) if s2_done else Color(0.72, 0.75, 0.82))` |
| 1654 | `scripts/menu.gd:741` | UI 文案/数值 | UI 文件 menu.gd | 0.78, 0.62, 1.0 | ⛔（按单位判定不适用） | 否 | `eq_label.add_theme_color_override("font_color", Color(0.78, 0.62, 1.0))` |
| 1655 | `scripts/menu.gd:745` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 560, 280 | ⛔（按单位判定不适用） | 是 | `scroll.custom_minimum_size = Vector2(560, 280)` |
| 1656 | `scripts/menu.gd:764` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 24, 24 | ⛔（按单位判定不适用） | 是 | `ic.custom_minimum_size = Vector2(24, 24)` |
| 1657 | `scripts/menu.gd:779` | UI 文案/数值 | UI 文件 menu.gd | 0.72, 0.72, 0.78 | ⛔（按单位判定不适用） | 否 | `ds.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))` |
| 1658 | `scripts/menu.gd:785` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 170, 32 | ⛔（按单位判定不适用） | 是 | `b.custom_minimum_size = Vector2(170, 32)` |
| 1659 | `scripts/menu.gd:814` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `balance.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))` |
| 1660 | `scripts/menu.gd:818` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 560, 330 | ⛔（按单位判定不适用） | 是 | `scroll.custom_minimum_size = Vector2(560, 330)` |
| 1661 | `scripts/menu.gd:870` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 32, 32 | ⛔（按单位判定不适用） | 是 | `icon_rect.custom_minimum_size = Vector2(32, 32)` |
| 1662 | `scripts/menu.gd:877` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 110, 0 | ⛔（按单位判定不适用） | 是 | `name_l.custom_minimum_size = Vector2(110, 0)` |
| 1663 | `scripts/menu.gd:883` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 240, 0 | ⛔（按单位判定不适用） | 是 | `desc.custom_minimum_size = Vector2(240, 0)` |
| 1664 | `scripts/menu.gd:886` | UI 文案/数值 | UI 文件 menu.gd | 0.78, 0.78, 0.84 | ⛔（按单位判定不适用） | 否 | `desc.add_theme_color_override("font_color", Color(0.78, 0.78, 0.84))` |
| 1665 | `scripts/menu.gd:896` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 104, 0 | ⛔（按单位判定不适用） | 是 | `state.custom_minimum_size = Vector2(104, 0)` |
| 1666 | `scripts/menu.gd:900` | UI 文案/数值 | UI 文件 menu.gd | 0.55, 0.95, 0.6 | ⛔（按单位判定不适用） | 否 | `state.add_theme_color_override("font_color", Color(0.55, 0.95, 0.6))` |
| 1667 | `scripts/menu.gd:903` | UI 文案/数值 | UI 文件 menu.gd | 0.6, 0.6, 0.65 | ⛔（按单位判定不适用） | 否 | `state.add_theme_color_override("font_color", Color(0.6, 0.6, 0.65))` |
| 1668 | `scripts/menu.gd:906` | UI 文案/数值 | UI 文件 menu.gd | 0.88, 0.55, 0.48 | ⛔（按单位判定不适用） | 否 | `state.add_theme_color_override("font_color", Color(0.88, 0.55, 0.48))` |
| 1669 | `scripts/menu.gd:909` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `state.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))` |
| 1670 | `scripts/menu.gd:915` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 86, 32 | ⛔（按单位判定不适用） | 是 | `btn.custom_minimum_size = Vector2(86, 32)` |
| 1671 | `scripts/menu.gd:967` | UI 文案/数值 | UI 文件 menu.gd | 0.7, -6.0 | ⛔（按单位判定不适用） | 否 | `Game.sfx("pickup", 0.7, -6.0)` |
| 1672 | `scripts/menu.gd:979` | UI 文案/数值 | UI 文件 menu.gd | 0.72, 0.72, 0.76 | ⛔（按单位判定不适用） | 否 | `lock.add_theme_color_override("font_color", Color(0.72, 0.72, 0.76))` |
| 1673 | `scripts/menu.gd:987` | UI 文案/数值 | UI 文件 menu.gd | 0.72, 0.72, 0.76 | ⛔（按单位判定不适用） | 否 | `sub.add_theme_color_override("font_color", Color(0.72, 0.72, 0.76))` |
| 1674 | `scripts/menu.gd:1005` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 240, 44 | ⛔（按单位判定不适用） | 是 | `b.custom_minimum_size = Vector2(240, 44)` |
| 1675 | `scripts/menu.gd:1008` | UI 文案/数值 | UI 文件 menu.gd | 0.14, 0.13, 0.18, 0.95 | ⛔（按单位判定不适用） | 否 | `bg.bg_color = Color(0.14, 0.13, 0.18, 0.95)` |
| 1676 | `scripts/menu.gd:1009` | UI 文案/数值 | UI 文件 menu.gd | 0.55, 0.4, 0.22 | ⛔（按单位判定不适用） | 否 | `bg.border_color = Color(0.55, 0.4, 0.22)` |
| 1677 | `scripts/menu.gd:1016` | UI 文案/数值 | UI 文件 menu.gd | 0.23, 0.21, 0.27, 0.98 | ⛔（按单位判定不适用） | 否 | `hov.bg_color = Color(0.23, 0.21, 0.27, 0.98)` |
| 1678 | `scripts/menu.gd:1017` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.75, 0.35 | ⛔（按单位判定不适用） | 否 | `hov.border_color = Color(1.0, 0.75, 0.35)` |
| 1679 | `scripts/menu.gd:1020` | UI 文案/数值 | UI 文件 menu.gd | 0.30, 0.25, 0.18, 1.0 | ⛔（按单位判定不适用） | 否 | `prs.bg_color = Color(0.30, 0.25, 0.18, 1.0)` |
| 1680 | `scripts/menu.gd:1021` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `prs.border_color = Color(1.0, 0.85, 0.45)` |
| 1681 | `scripts/menu.gd:1033` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 120, 0 | ⛔（按单位判定不适用） | 是 | `l.custom_minimum_size = Vector2(120, 0)` |
| 1682 | `scripts/menu.gd:1037` | UI 文案/数值 | UI 文件 menu.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `s.min_value = 0.0` |
| 1683 | `scripts/menu.gd:1038` | UI 文案/数值 | UI 文件 menu.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `s.max_value = 1.0` |
| 1684 | `scripts/menu.gd:1039` | UI 文案/数值 | UI 文件 menu.gd | 0.05 | ⛔（按单位判定不适用） | 否 | `s.step = 0.05` |
| 1685 | `scripts/menu.gd:1040` | UI 文案/数值 | UI 文件 menu.gd | 1.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 否 | `s.value = clampf(float(Game.settings.get(key, 1.0)), 0.0, 1.0)` |
| 1686 | `scripts/menu.gd:1041` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 220, 26 | ⛔（按单位判定不适用） | 是 | `s.custom_minimum_size = Vector2(220, 26)` |
| 1687 | `scripts/menu.gd:1044` | UI 文案/数值 | UI 文件 menu.gd | 100.0 | ⛔（按单位判定不适用） | 否 | `val.text = "%d%%" % int(s.value * 100.0)` |
| 1688 | `scripts/menu.gd:1045` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 60, 0 | ⛔（按单位判定不适用） | 是 | `val.custom_minimum_size = Vector2(60, 0)` |
| 1689 | `scripts/menu.gd:1050` | UI 文案/数值 | UI 文件 menu.gd | 100.0 | ⛔（按单位判定不适用） | 否 | `val.text = "%d%%" % int(v * 100.0))` |
| 1690 | `scripts/menu.gd:1060` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 120, 0 | ⛔（按单位判定不适用） | 是 | `l.custom_minimum_size = Vector2(120, 0)` |
| 1691 | `scripts/menu.gd:1069` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 220, 30 | ⛔（按单位判定不适用） | 是 | `o.custom_minimum_size = Vector2(220, 30)` |
| 1692 | `scripts/menu.gd:1080` | UI px | UI 文件 menu.gd・律五⛔覆盖 UI（独立尺度批另议） | 120, 0 | ⛔（按单位判定不适用） | 是 | `l.custom_minimum_size = Vector2(120, 0)` |
| 1693 | `scripts/merchant.gd:4` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _t := 0.0` |
| 1694 | `scripts/merchant.gd:5` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _base_y := 0.0` |
| 1695 | `scripts/merchant.gd:12` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -4 | 0.0・-16.0 | 是 | `body.position = Vector2(0, -4)` |
| 1696 | `scripts/merchant.gd:21` | 未定 | 无几何关键字命中 | 1.0, 0.88, 0.6 | ⛔（按单位判定不适用） | 是 | `label.add_theme_color_override("font_color", Color(1.0, 0.88, 0.6))` |
| 1697 | `scripts/merchant.gd:22` | 未定 | 无几何关键字命中 | 0.1, 0.08, 0.06 | ⛔（按单位判定不适用） | 是 | `label.add_theme_color_override("font_outline_color", Color(0.1, 0.08, 0.06))` |
| 1698 | `scripts/merchant.gd:24` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -18, -34 | -72.0・-136.0 | 是 | `label.position = Vector2(-18, -34)` |
| 1699 | `scripts/merchant.gd:32` | 未定 | 无几何关键字命中 | 2.0, 1.5 | ⛔（按单位判定不适用） | 是 | `position.y = _base_y + sin(_t * 2.0) * 1.5` |
| 1700 | `scripts/merchant_ledger.gd:6` | UI px | UI 文件 merchant_ledger.gd・律五⛔覆盖 UI（独立尺度批另议） | 1 | ⛔（按单位判定不适用） | 是 | `const SCHEMA := 1` |
| 1701 | `scripts/merchant_ledger.gd:7` | UI 文案/数值 | UI 文件 merchant_ledger.gd | 24 | ⛔（按单位判定不适用） | 否 | `const LIMIT := 24` |
| 1702 | `scripts/meta.gd:15` | 未定 | 无几何关键字命中 | 1 | ⛔（按单位判定不适用） | 是 | `const VERSION := 1` |
| 1703 | `scripts/meta.gd:77` | 未定 | 无几何关键字命中 | 0.10 | ⛔（按单位判定不适用） | 是 | `"rate": 0.10,` |
| 1704 | `scripts/meta.gd:82` | 未定 | 无几何关键字命中 | 45.0 | ⛔（按单位判定不适用） | 是 | `"min_seconds": 45.0,` |
| 1705 | `scripts/meta.gd:93` | 未定 | 无几何关键字命中 | 3 | ⛔（按单位判定不适用） | 是 | `const BOOST_RUNS := 3` |
| 1706 | `scripts/meta.gd:170` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var secs := float(stats.get("time", 0.0))` |
| 1707 | `scripts/pickup.gd:21` | 世界px（候选） | 名含几何关键字 RADIUS | 48.0 | 192.0 | 否 | `const LING_MAGNET_RADIUS := 48.0` |
| 1708 | `scripts/pickup.gd:23` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `const LING_GAIN := 8.0` |
| 1709 | `scripts/pickup.gd:30` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _t := 0.0` |
| 1710 | `scripts/pickup.gd:32` | 时间/帧 | 名含时间关键字 LIFE | 20.0 | ⛔（按单位判定不适用） | 否 | `var _life := 20.0` |
| 1711 | `scripts/pickup.gd:52` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.4, 1.4 | ⛔（按单位判定不适用） | 是 | `_sprite.scale = Vector2(1.4, 1.4)` |
| 1712 | `scripts/pickup.gd:59` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.3, 1.3 | ⛔（按单位判定不适用） | 是 | `_sprite.scale = Vector2(1.3, 1.3)` |
| 1713 | `scripts/pickup.gd:70` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.1, 1.1 | ⛔（按单位判定不适用） | 是 | `_sprite.scale = Vector2(1.1, 1.1)` |
| 1714 | `scripts/pickup.gd:79` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 4, 0 | 16.0・0.0 | 是 | `_sprite.texture = Assets.at(Assets.T_BOOM, Rect2(Assets.BOOM_FRAME * 4, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 1715 | `scripts/pickup.gd:80` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.6, 0.6 | ⛔（按单位判定不适用） | 是 | `_sprite.scale = Vector2(0.6, 0.6)` |
| 1716 | `scripts/pickup.gd:88` | 未定 | 无几何关键字命中 | 0.35, 0.75, 1.0 | ⛔（按单位判定不适用） | 是 | `_sprite.modulate = Color(0.35, 0.75, 1.0)` |
| 1717 | `scripts/pickup.gd:89` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.75, 0.75 | ⛔（按单位判定不适用） | 是 | `_sprite.scale = Vector2(0.75, 0.75)` |
| 1718 | `scripts/pickup.gd:96` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 8.0 | 32.0 | 是 | `circle.radius = 8.0` |
| 1719 | `scripts/pickup.gd:114` | 未定 | 无几何关键字命中 | 170.0, 60.0, 4.0 | ⛔（按单位判定不适用） | 是 | `global_position = global_position.move_toward(_player.global_position, (170.0 + (60.0 - dl) * 4.0) * delta)` |
| 1720 | `scripts/pickup.gd:117` | 未定 | 无几何关键字命中 | 3.0, 2.0 | ⛔（按单位判定不适用） | 是 | `_sprite.position.y = sin(_t * 3.0) * 2.0` |
| 1721 | `scripts/pickup.gd:119` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _life <= 0.0:` |
| 1722 | `scripts/pickup.gd:121` | 未定 | 无几何关键字命中 | 0.0, 0.4 | ⛔（按单位判定不适用） | 是 | `tw.tween_property(self, "modulate:a", 0.0, 0.4)` |
| 1723 | `scripts/pickup.gd:134` | 未定 | 无几何关键字命中 | 170.0, 60.0, 4.0 | ⛔（按单位判定不适用） | 是 | `global_position = global_position.move_toward(_player.global_position, (170.0 + (60.0 - d) * 4.0) * delta)` |
| 1724 | `scripts/pickup.gd:152` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var mult := 1.0` |
| 1725 | `scripts/pickup.gd:156` | 未定 | 无几何关键字命中 | 1.4, 1.7, -14.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("pickup", Game.fx_rng.randf_range(1.4, 1.7), -14.0)` |
| 1726 | `scripts/pickup.gd:160` | 未定 | 无几何关键字命中 | 1.4, 1.7, -14.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("pickup", Game.fx_rng.randf_range(1.4, 1.7), -14.0)` |
| 1727 | `scripts/pickup.gd:163` | 未定 | 无几何关键字命中 | 1.3, -4.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.3, -4.0)` |
| 1728 | `scripts/pickup.gd:166` | 未定 | 无几何关键字命中 | 1.4, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("reload", 1.4, -6.0)` |
| 1729 | `scripts/pickup.gd:174` | 未定 | 无几何关键字命中 | 1.3, 15.0 | ⛔（按单位判定不适用） | 是 | `player.buff("boots", 1.3, 15.0)` |
| 1730 | `scripts/pickup.gd:175` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.2)` |
| 1731 | `scripts/pickup.gd:177` | 未定 | 无几何关键字命中 | 1.5, 15.0 | ⛔（按单位判定不适用） | 是 | `player.buff("book", 1.5, 15.0)` |
| 1732 | `scripts/pickup.gd:178` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 0.9)` |
| 1733 | `scripts/pickup.gd:180` | 未定 | 无几何关键字命中 | 4.0, 0.45 | ⛔（按单位判定不适用） | 是 | `Game.slowmo(4.0, 0.45)` |
| 1734 | `scripts/pickup.gd:181` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `Game.main.slowmo_fx(4.0)` |
| 1735 | `scripts/pickup.gd:182` | 未定 | 无几何关键字命中 | 0.8, -4.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("secret", 0.8, -4.0)` |
| 1736 | `scripts/pickup.gd:190` | 未定 | 无几何关键字命中 | 1.2, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("secret", 1.2, -6.0)` |
| 1737 | `scripts/pickup.gd:195` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `ex.setup("spark", 0.8)` |
| 1738 | `scripts/pickup.gd:198` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `if Game.rng.randf() < 0.5:` |
| 1739 | `scripts/pickup.gd:199` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -14, 1 | 0.0・-56.0・4.0 | 是 | `Game.main.drop_pickup(global_position + Vector2(0, -14), "weapon", 1, _random_weapon())` |
| 1740 | `scripts/pickup.gd:201` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -14, 1 | 0.0・-56.0・4.0 | 是 | `Game.main.drop_pickup(global_position + Vector2(0, -14), "relic", 1, _random_relic())` |
| 1741 | `scripts/pickup.gd:202` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, 6, 2 | -40.0・24.0・8.0 | 是 | `Game.main.drop_pickup(global_position + Vector2(-10, 6), "diamond", 2)` |
| 1742 | `scripts/pickup.gd:203` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 10, 6, 2 | 40.0・24.0・8.0 | 是 | `Game.main.drop_pickup(global_position + Vector2(10, 6), "diamond", 2)` |
| 1743 | `scripts/pickup.gd:209` | 未定 | 无几何关键字命中 | 1.1, -2.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.1, -2.0)` |
| 1744 | `scripts/player.gd:19` | 世界px（候选） | 名含几何关键字 SPEED | 95.0 | 380.0 | 否 | `const BASE_SPEED := 95.0` |
| 1745 | `scripts/player.gd:20` | 未定 | 无几何关键字命中 | 14.0 | ⛔（按单位判定不适用） | 是 | `const ACCEL := 14.0` |
| 1746 | `scripts/player.gd:21` | 未定 | 无几何关键字命中 | 22.0 | ⛔（按单位判定不适用） | 是 | `const SKILL_CD := 22.0` |
| 1747 | `scripts/player.gd:22` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `const SKILL_DUR := 6.0` |
| 1748 | `scripts/player.gd:24` | 无量纲/数值 | 名含非像素关键字 HP | 3 | ⛔（按单位判定不适用） | 否 | `const BASE_MAX_HP := 3` |
| 1749 | `scripts/player.gd:35` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `var mana_max := 100.0` |
| 1750 | `scripts/player.gd:36` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `var mana := 100.0` |
| 1751 | `scripts/player.gd:51` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var fire_rate_mult := 1.0` |
| 1752 | `scripts/player.gd:52` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var bullet_speed_mult := 1.0` |
| 1753 | `scripts/player.gd:56` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var skill_cd := 0.0` |
| 1754 | `scripts/player.gd:57` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var skill_cd_mult := 1.0` |
| 1755 | `scripts/player.gd:58` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var skill_t := 0.0` |
| 1756 | `scripts/player.gd:62` | 时间/帧 | 名含时间关键字 LIFE | 0.0 | ⛔（按单位判定不适用） | 否 | `var lifesteal_chance := 0.0` |
| 1757 | `scripts/player.gd:65` | 无量纲/数值 | 名含非像素关键字 CHANCE | 0.0 | ⛔（按单位判定不适用） | 否 | `var frost_chance := 0.0` |
| 1758 | `scripts/player.gd:66` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `var bullet_scale := 1.0` |
| 1759 | `scripts/player.gd:67` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var bullet_dmg_mult := 1.0` |
| 1760 | `scripts/player.gd:68` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var invuln_bonus := 0.0` |
| 1761 | `scripts/player.gd:69` | 世界px（候选） | 名含几何关键字 SPEED | 1.0 | 4.0 | 否 | `var speed_base := 1.0` |
| 1762 | `scripts/player.gd:70` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var terrain_speed_mult := 1.0` |
| 1763 | `scripts/player.gd:71` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var terrain_accel_mult := 1.0` |
| 1764 | `scripts/player.gd:72` | 无量纲/数值 | 名含非像素关键字 CHANCE | 0.0 | ⛔（按单位判定不适用） | 否 | `var crit_chance := 0.0` |
| 1765 | `scripts/player.gd:73` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _boss_slow_mult := 1.0` |
| 1766 | `scripts/player.gd:74` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _boss_slow_t := 0.0` |
| 1767 | `scripts/player.gd:75` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var relic_suppress_t := 0.0` |
| 1768 | `scripts/player.gd:76` | 无量纲/数值 | 名含非像素关键字 CHANCE | 0.0 | ⛔（按单位判定不适用） | 否 | `var chain_chance := 0.0` |
| 1769 | `scripts/player.gd:77` | 无量纲/数值 | 名含非像素关键字 CHANCE | 0.0 | ⛔（按单位判定不适用） | 否 | `var poison_chance := 0.0` |
| 1770 | `scripts/player.gd:85` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var dash_boost_mult := 1.0` |
| 1771 | `scripts/player.gd:89` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var rate_buff_mult := 1.0` |
| 1772 | `scripts/player.gd:92` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _trail_t := 0.0` |
| 1773 | `scripts/player.gd:93` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var relic_shield_t := 0.0` |
| 1774 | `scripts/player.gd:94` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _dash_t := 0.0` |
| 1775 | `scripts/player.gd:110` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var luck := 0.0` |
| 1776 | `scripts/player.gd:111` | 世界px（候选） | 名含几何关键字 RADIUS | 60.0 | 240.0 | 否 | `var magnet_radius := 60.0` |
| 1777 | `scripts/player.gd:112` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var damage_mult := 1.0` |
| 1778 | `scripts/player.gd:113` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var speed_mult := 1.0` |
| 1779 | `scripts/player.gd:120` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _reload_t := 0.0` |
| 1780 | `scripts/player.gd:124` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _swap_t := 0.0` |
| 1781 | `scripts/player.gd:125` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _fire_cd := 0.0` |
| 1782 | `scripts/player.gd:126` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _heavy_hold_t := 0.0` |
| 1783 | `scripts/player.gd:128` | 世界px（候选） | 名含几何关键字 STEP | 0.0 | 0.0 | 否 | `var _step_t := 0.0` |
| 1784 | `scripts/player.gd:134` | 世界px（候选） | 名含几何关键字 STEP | 0.0 | 0.0 | 否 | `var _step_cycle := 0.0` |
| 1785 | `scripts/player.gd:177` | 时间/帧 | 名含时间关键字 FRAME | 12 | ⛔（按单位判定不适用） | 否 | `const PARRY_FRAMES := 12` |
| 1786 | `scripts/player.gd:178` | 未定 | 无几何关键字命中 | 6 | ⛔（按单位判定不适用） | 是 | `const PARRY_HIT_CD := 6` |
| 1787 | `scripts/player.gd:179` | 时间/帧 | 名含时间关键字 FRAME | 12 | ⛔（按单位判定不适用） | 否 | `const BREAK_CONTROL_FRAMES := 12` |
| 1788 | `scripts/player.gd:186` | 无量纲/数值 | 名含非像素关键字 MULT | 0.5 | ⛔（按单位判定不适用） | 否 | `const BLOCK_MULT := 0.5` |
| 1789 | `scripts/player.gd:187` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _invuln_t := 0.0` |
| 1790 | `scripts/player.gd:195` | 未定 | 无几何关键字命中 | 0.41421356237309503 | ⛔（按单位判定不适用） | 是 | `const _TAN225 := 0.41421356237309503` |
| 1791 | `scripts/player.gd:196` | 未定 | 无几何关键字命中 | 0.1227845609029046 | ⛔（按单位判定不适用） | 是 | `const _TAN7 := 0.1227845609029046` |
| 1792 | `scripts/player.gd:198` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _turn_t := 0.0` |
| 1793 | `scripts/player.gd:201` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _wander_t := 0.0` |
| 1794 | `scripts/player.gd:202` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _dbg_t := 0.0` |
| 1795 | `scripts/player.gd:206` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _stance_t := 0.0` |
| 1796 | `scripts/player.gd:207` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _sweep_flow_t := 0.0` |
| 1797 | `scripts/player.gd:214` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _sp_hold_t := 0.0` |
| 1798 | `scripts/player.gd:220` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _sp_len := 0.0` |
| 1799 | `scripts/player.gd:221` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _sp_delta_sum := 0.0` |
| 1800 | `scripts/player.gd:239` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _nav_t := 0.0` |
| 1801 | `scripts/player.gd:240` | 无量纲/数值 | 名含非像素关键字 ID | 0.0 | ⛔（按单位判定不适用） | 否 | `var _avoid_t := 0.0` |
| 1802 | `scripts/player.gd:241` | 无量纲/数值 | 名含非像素关键字 ID | 1.0 | ⛔（按单位判定不适用） | 否 | `var _avoid_sign := 1.0` |
| 1803 | `scripts/player.gd:242` | 时间/帧 | 名含时间关键字 WAIT | 0.0 | ⛔（按单位判定不适用） | 否 | `var _door_wait := 0.0` |
| 1804 | `scripts/player.gd:255` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 7.0 | 28.0 | 是 | `circle.radius = 7.0` |
| 1805 | `scripts/player.gd:257` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 4 | 0.0・16.0 | 是 | `shape.position = Vector2(0, 4)` |
| 1806 | `scripts/player.gd:265` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -64, -118 | -256.0・-472.0 | 是 | `sprite.offset = Vector2(-64, -118)` |
| 1807 | `scripts/player.gd:278` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `active_relic_cds[id] = 0.0` |
| 1808 | `scripts/player.gd:389` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_reload_t = 0.0` |
| 1809 | `scripts/player.gd:402` | 未定 | 无几何关键字命中 | 1, 0.0 | ⛔（按单位判定不适用） | 是 | `if weapon_slots[1] == "" or _swap_t > 0.0:` |
| 1810 | `scripts/player.gd:404` | 未定 | 无几何关键字命中 | 0.25 | ⛔（按单位判定不适用） | 是 | `_swap_t = 0.25` |
| 1811 | `scripts/player.gd:405` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_reload_t = 0.0` |
| 1812 | `scripts/player.gd:407` | 未定 | 无几何关键字命中 | 1.3, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("reload", 1.3, -8.0)` |
| 1813 | `scripts/player.gd:415` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if skill_cd > 0.0 or dead:` |
| 1814 | `scripts/player.gd:419` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.2)` |
| 1815 | `scripts/player.gd:424` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return skill_t > 0.0` |
| 1816 | `scripts/player.gd:440` | 未定 | 无几何关键字命中 | 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `and (_fire_cd > 0.0 or _reload_t > 0.0 or _swap_t > 0.0):` |
| 1817 | `scripts/player.gd:444` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var relic_suppressed := relic_suppress_t > 0.0 and Game._r106_is_relic_action(action)` |
| 1818 | `scripts/player.gd:454` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `_r106_replay_bomb_target = entry.get("target_snapshot", global_position + _aim * 90.0)` |
| 1819 | `scripts/player.gd:505` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_tick_buffs(0.0)` |
| 1820 | `scripts/player.gd:517` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_tick_buffs(0.0)` |
| 1821 | `scripts/player.gd:589` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_tick_buffs(0.0)` |
| 1822 | `scripts/player.gd:597` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `if _dbg_t >= 2.0:` |
| 1823 | `scripts/player.gd:598` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_dbg_t = 0.0` |
| 1824 | `scripts/player.gd:601` | 未定 | 无几何关键字命中 | 300.0 | ⛔（按单位判定不适用） | 是 | `velocity = velocity.move_toward(Vector2.ZERO, 300.0 * delta)` |
| 1825 | `scripts/player.gd:619` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_sweep_flow_t = maxf(0.0, _sweep_flow_t - Game.FIXED_DT)` |
| 1826 | `scripts/player.gd:622` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `if _trail_t >= 0.1:` |
| 1827 | `scripts/player.gd:623` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_trail_t = 0.0` |
| 1828 | `scripts/player.gd:630` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 16.0 | 64.0 | 是 | `var lim := Vector2(Game.main.ARENA_W, Game.main.ARENA_H) * 16.0` |
| 1829 | `scripts/player.gd:631` | 未定 | 无几何关键字命中 | 8.0, 8.0 | ⛔（按单位判定不适用） | 是 | `if global_position.x < 8.0 or global_position.y < 8.0 \` |
| 1830 | `scripts/player.gd:632` | 未定 | 无几何关键字命中 | 8.0, 8.0 | ⛔（按单位判定不适用） | 是 | `or global_position.x > lim.x - 8.0 or global_position.y > lim.y - 8.0:` |
| 1831 | `scripts/player.gd:647` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `velocity = velocity.move_toward(target_vel + _knock, ACCEL * 60.0 * delta * terrain_accel_mult)` |
| 1832 | `scripts/player.gd:649` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _dash_t > 0.0:` |
| 1833 | `scripts/player.gd:650` | 未定 | 无几何关键字命中 | 300.0 | ⛔（按单位判定不适用） | 是 | `velocity = _dash_dir * 300.0` |
| 1834 | `scripts/player.gd:654` | 未定 | 无几何关键字命中 | 400.0 | ⛔（按单位判定不适用） | 是 | `_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)` |
| 1835 | `scripts/player.gd:657` | 未定 | 无几何关键字命中 | 0.1 | ⛔（按单位判定不适用） | 是 | `if input_vec.length() > 0.1:` |
| 1836 | `scripts/player.gd:669` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if autopilot and skill_cd <= 0.0 and _nearest_enemy() != null:` |
| 1837 | `scripts/player.gd:677` | 未定 | 无几何关键字命中 | 0.6, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `return 0.6 if _reload_t > 0.0 else 1.0` |
| 1838 | `scripts/player.gd:684` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if ax == 0.0 and ay == 0.0:` |
| 1839 | `scripts/player.gd:689` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if v.x > 0.0:` |
| 1840 | `scripts/player.gd:690` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if v.y >= 0.0:` |
| 1841 | `scripts/player.gd:693` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if v.y >= 0.0:` |
| 1842 | `scripts/player.gd:696` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if v.x > 0.0:` |
| 1843 | `scripts/player.gd:697` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if v.y > 0.0:` |
| 1844 | `scripts/player.gd:700` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if v.y > 0.0:` |
| 1845 | `scripts/player.gd:712` | 未定 | 无几何关键字命中 | 0.25 | ⛔（按单位判定不适用） | 是 | `return 0.25` |
| 1846 | `scripts/player.gd:714` | 未定 | 无几何关键字命中 | 0.0, 0.25 | ⛔（按单位判定不适用） | 是 | `return v if v > 0.0 else 0.25` |
| 1847 | `scripts/player.gd:737` | 无量纲/数值 | 名含非像素关键字 DEG | 45.0, 22.5, 1, 45.0, 22.5 | ⛔（按单位判定不适用） | 否 | `var deg := 45.0 * a + 22.5 if d == 1 else 45.0 * a - 22.5` |
| 1848 | `scripts/player.gd:740` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if dt <= 0.0:` |
| 1849 | `scripts/player.gd:749` | 未定 | 无几何关键字命中 | 1.3, 1.05, 0.85, 0.3, 0.15 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(1.3, 1.05, 0.85) if fmod(skill_t, 0.3) > 0.15 else Color.WHITE` |
| 1850 | `scripts/player.gd:750` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `elif _invuln_t <= 0.0:` |
| 1851 | `scripts/player.gd:754` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `var moving := velocity.length() > 8.0` |
| 1852 | `scripts/player.gd:761` | 未定 | 无几何关键字命中 | 0.16 | ⛔（按单位判定不适用） | 是 | `_turn_t = 0.16` |
| 1853 | `scripts/player.gd:763` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_turn_t = maxf(0.0, _turn_t - delta)` |
| 1854 | `scripts/player.gd:764` | 未定 | 无几何关键字命中 | 2.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `sprite.speed_scale = 2.0 if _turn_t > 0.0 else 1.0` |
| 1855 | `scripts/player.gd:773` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_stance_t = maxf(0.0, _stance_t - Game.FIXED_DT)` |
| 1856 | `scripts/player.gd:805` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return 0.0` |
| 1857 | `scripts/player.gd:807` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return 0.0` |
| 1858 | `scripts/player.gd:809` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `/ maxf(float(sprite.sprite_frames.get_animation_speed(anim)), 1.0)` |
| 1859 | `scripts/player.gd:825` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if cycle <= 0.0:` |
| 1860 | `scripts/player.gd:832` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_step_t = 0.0` |
| 1861 | `scripts/player.gd:845` | 未定 | 无几何关键字命中 | 1.0, -9.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("footstep", 1.0, -9.0)` |
| 1862 | `scripts/player.gd:854` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return 0.0` |
| 1863 | `scripts/player.gd:856` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `/ maxf(float(sprite.sprite_frames.get_animation_speed(_an)), 1.0)` |
| 1864 | `scripts/player.gd:869` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _stance_t > 0.0:` |
| 1865 | `scripts/player.gd:891` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _sp_pending and _sp_hold_t > 0.0:` |
| 1866 | `scripts/player.gd:901` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var fpsv := 0.0` |
| 1867 | `scripts/player.gd:930` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_sp_hold_t = maxf(0.0, _sp_hold_t - Game.FIXED_DT)` |
| 1868 | `scripts/player.gd:931` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _sp_hold_t <= 0.0:` |
| 1869 | `scripts/player.gd:968` | 时间/帧 | 名含时间关键字 WAIT | 0.0 | ⛔（按单位判定不适用） | 否 | `var waited := 0.0` |
| 1870 | `scripts/player.gd:971` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(1.0, true, true).timeout` |
| 1871 | `scripts/player.gd:972` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `waited += 1.0` |
| 1872 | `scripts/player.gd:973` | 未定 | 无几何关键字命中 | 0.0, 0 | ⛔（按单位判定不适用） | 是 | `var mean_delta := 0.0 if _sp_samples == 0 else _sp_delta_sum / _sp_samples` |
| 1873 | `scripts/player.gd:974` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var budget := 0.0 if mean_delta <= 0.0 else _sp_len / mean_delta` |
| 1874 | `scripts/player.gd:1018` | 未定 | 无几何关键字命中 | 1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `_sp_samples, mean_delta, 1.0 / 60.0, Engine.time_scale, Game.FIXED_DT, budget,` |
| 1875 | `scripts/player.gd:1037` | 未定 | 无几何关键字命中 | 250.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var flight := global_position.distance_to(target.global_position) / maxf(250.0, 1.0)` |
| 1876 | `scripts/player.gd:1054` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if want_shoot and _fire_cd <= 0.0 and _swap_t <= 0.0:` |
| 1877 | `scripts/player.gd:1062` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _reload_t <= 0.0:` |
| 1878 | `scripts/player.gd:1074` | 无量纲/数值 | 名含非像素关键字 PITCH | 0.92, 1.1, 0.8, 0.7 | ⛔（按单位判定不适用） | 否 | `var pitch := Game.fx_rng.randf_range(0.92, 1.1) * (0.8 if not heavy else 0.7)` |
| 1879 | `scripts/player.gd:1075` | 未定 | 无几何关键字命中 | -8.0, 0.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("melee_sw" if not heavy else "melee_heavy", pitch, -8.0 if not heavy else 0.0)` |
| 1880 | `scripts/player.gd:1100` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `base *= 0.35` |
| 1881 | `scripts/player.gd:1114` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `cost = 0.0` |
| 1882 | `scripts/player.gd:1126` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 10.0, 0, -6 | 40.0・0.0・-24.0 | 是 | `var muzzle := global_position + _aim * 10.0 + Vector2(0, -6)` |
| 1883 | `scripts/player.gd:1127` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_muzzle_spark(muzzle, _aim.x < 0.0)` |
| 1884 | `scripts/player.gd:1128` | 未定 | 无几何关键字命中 | 0.92, 1.1, -4.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("shoot", Game.fx_rng.randf_range(0.92, 1.1), -4.0)` |
| 1885 | `scripts/player.gd:1131` | 世界px（候选） | 名含几何关键字 RANGE | 240.0 | 960.0 | 否 | `var echo_range := 240.0` |
| 1886 | `scripts/player.gd:1132` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if float(d["life"]) > 0.0:` |
| 1887 | `scripts/player.gd:1133` | 未定 | 无几何关键字命中 | 240.0 | ⛔（按单位判定不适用） | 是 | `echo_range = minf(float(d["speed"]) * float(d["life"]), 240.0)` |
| 1888 | `scripts/player.gd:1134` | 世界px（候选） | 名含几何关键字 ARC | 1.0, 0, 1 | 4.0・0.0・4.0 | 否 | `var echo_arc := maxf(1.0, float(maxi(0, n - 1)) * absf(float(d["spread"])))` |
| 1889 | `scripts/player.gd:1137` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `"range": echo_range, "arc": echo_arc, "width": 2.0,` |
| 1890 | `scripts/player.gd:1138` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `"edge_tint": d["tint"], "edge_alpha": 1.0, "direction": _aim,` |
| 1891 | `scripts/player.gd:1144` | 无量纲/数值 | 名含非像素关键字 DEG | 1, 0.5 | ⛔（按单位判定不适用） | 否 | `var offset_deg := (float(i) - float(n - 1) * 0.5) * float(d["spread"])` |
| 1892 | `scripts/player.gd:1146` | 未定 | 无几何关键字命中 | -1.5, 1.5 | ⛔（按单位判定不适用） | 是 | `offset_deg += Game.rng.randf_range(-1.5, 1.5)` |
| 1893 | `scripts/player.gd:1149` | 无量纲/数值 | 名含非像素关键字 DMG | 2.0, 1.0 | ⛔（按单位判定不适用） | 否 | `var dmg: float = float(d["dmg"]) * damage_mult * bullet_dmg_mult * (2.0 if crit else 1.0)` |
| 1894 | `scripts/player.gd:1152` | 未定 | 无几何关键字命中 | 1.0, 0.35, 0.2 | ⛔（按单位判定不适用） | 是 | `tint = Color(1.0, 0.35, 0.2)` |
| 1895 | `scripts/player.gd:1155` | 未定 | 无几何关键字命中 | 1.25, 1.0 | ⛔（按单位判定不适用） | 是 | `int(d["pierce"]) + pierce_bonus, tint, bullet_scale * (1.25 if crit else 1.0),` |
| 1896 | `scripts/player.gd:1201` | 未定 | 无几何关键字命中 | 0.5, 1.5, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `var half := deg_to_rad(float(d["arc_deg"])) * 0.5 * (1.5 if _sweep_flow_t > 0.0 else 1.0)` |
| 1897 | `scripts/player.gd:1204` | 未定 | 无几何关键字命中 | 2.0, 2.0 | ⛔（按单位判定不适用） | 是 | `"range": reach, "arc": rad_to_deg(half * 2.0), "width": 2.0,` |
| 1898 | `scripts/player.gd:1205` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `"edge_tint": d["tint"], "edge_alpha": 1.0, "direction": _aim,` |
| 1899 | `scripts/player.gd:1209` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_borrow_slash(borrow_id, global_position, _aim, rad_to_deg(half * 2.0))` |
| 1900 | `scripts/player.gd:1212` | 无量纲/数值 | 名含非像素关键字 DMG | 2.0, 1.0 | ⛔（按单位判定不适用） | 否 | `var dmg := float(d["dmg"]) * damage_mult * bullet_dmg_mult * (2.0 if crit else 1.0)` |
| 1901 | `scripts/player.gd:1232` | 未定 | 无几何关键字命中 | 0.000001 | ⛔（按单位判定不适用） | 是 | `if absf(angle_difference(to_e.angle(), _aim.angle())) > half + 0.000001:` |
| 1902 | `scripts/player.gd:1239` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `e.take_damage(dmg, to_e.normalized(), crit, float(d.get("knock", 60.0)))` |
| 1903 | `scripts/player.gd:1243` | 未定 | 无几何关键字命中 | 0.6, 1.2 | ⛔（按单位判定不适用） | 是 | `e.apply_slow(0.6, 1.2)` |
| 1904 | `scripts/player.gd:1263` | 未定 | 无几何关键字命中 | 0.000001 | ⛔（按单位判定不适用） | 是 | `if absf(angle_difference(to_b.angle(), _aim.angle())) > half + 0.000001:` |
| 1905 | `scripts/player.gd:1269` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_muzzle_spark(b.global_position, back.x < 0.0)` |
| 1906 | `scripts/player.gd:1276` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `_sweep_flow_t = 0.6` |
| 1907 | `scripts/player.gd:1280` | 未定 | 无几何关键字命中 | 42.0, 0.6 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(p, 42.0, dmg * 0.6, false)` |
| 1908 | `scripts/player.gd:1292` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return String(cur_def().get("kind", "")) == "shieldbash" and _stance_t > 0.0` |
| 1909 | `scripts/player.gd:1310` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `return float(cur_def().get("reach", 0.0))` |
| 1910 | `scripts/player.gd:1347` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_muzzle_spark(from_node.global_position, (global_position - from_node.global_position).x < 0.0)` |
| 1911 | `scripts/player.gd:1368` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_muzzle_spark(from_pos, (global_position - from_pos).x < 0.0)` |
| 1912 | `scripts/player.gd:1385` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if relic_shield_t > 0.0:` |
| 1913 | `scripts/player.gd:1443` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `var hit_from: Vector2 = b.global_position - b.vel.normalized() * 4.0` |
| 1914 | `scripts/player.gd:1456` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_muzzle_spark(b.global_position, back.x < 0.0)` |
| 1915 | `scripts/player.gd:1460` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _reload_t > 0.0 or mag() >= mag_cap():` |
| 1916 | `scripts/player.gd:1470` | 未定 | 无几何关键字命中 | 1.0, -3.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("reload", 1.0, -3.0)` |
| 1917 | `scripts/player.gd:1483` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `var target := global_position + _aim * 90.0` |
| 1918 | `scripts/player.gd:1485` | 未定 | 无几何关键字命中 | 0, 0.004 | ⛔（按单位判定不适用） | 是 | `if _nearest_enemy() != null and bombs > 0 and Game.rng.randf() < 0.004:` |
| 1919 | `scripts/player.gd:1493` | 未定 | 无几何关键字命中 | 130.0 | ⛔（按单位判定不适用） | 是 | `if target.distance_to(global_position) > 130.0:` |
| 1920 | `scripts/player.gd:1494` | 未定 | 无几何关键字命中 | 130.0 | ⛔（按单位判定不适用） | 是 | `target = global_position + (target - global_position).normalized() * 130.0` |
| 1921 | `scripts/player.gd:1500` | 未定 | 无几何关键字命中 | 46.0, 8.0, 6.0, 2.0 | ⛔（按单位判定不适用） | 是 | `bomb.setup(global_position, target, 46.0 + 8.0 * bomb_level, 6.0 + 2.0 * bomb_level)` |
| 1922 | `scripts/player.gd:1512` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if replay_skill and skill_cd > 0.0:` |
| 1923 | `scripts/player.gd:1516` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if replay_swap and _swap_t > 0.0:` |
| 1924 | `scripts/player.gd:1531` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if control_locked or relic_suppress_t > 0.0:` |
| 1925 | `scripts/player.gd:1546` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(active_relic_cds.get(id, 0.0)) > 0.0:` |
| 1926 | `scripts/player.gd:1559` | 未定 | 无几何关键字命中 | 0.05 | ⛔（按单位判定不适用） | 是 | `grant_invuln(_dash_t + 0.05)` |
| 1927 | `scripts/player.gd:1570` | 无量纲/数值 | 名含非像素关键字 DMG | 1.0, 2.0, 1.0 | ⛔（按单位判定不适用） | 否 | `var dmg := 1.0 * damage_mult * bullet_dmg_mult * (2.0 if crit else 1.0)` |
| 1928 | `scripts/player.gd:1571` | 未定 | 无几何关键字命中 | 12.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_player_bullet(global_position + vdir * 12.0, vdir,` |
| 1929 | `scripts/player.gd:1572` | 未定 | 无几何关键字命中 | 250.0, 0, 1.0, 0.8, 0.4, 1.0…（共 10 个数） | ⛔（按单位判定不适用） | 是 | `250.0 * bullet_speed_mult, dmg, 0, Color(1.0, 0.8, 0.4), 1.0, 0, 0.0, 0, 0)` |
| 1930 | `scripts/player.gd:1580` | 未定 | 无几何关键字命中 | 120.0, 0.5, 0.5 | ⛔（按单位判定不适用） | 是 | `cloud.setup_friendly(120.0, float(def["duration"]), 0.5, 0.5)` |
| 1931 | `scripts/player.gd:1581` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 80.0 | 320.0 | 是 | `cloud.position = Game.main.clamp_to_arena(global_position + _aim * 80.0)` |
| 1932 | `scripts/player.gd:1585` | 未定 | 无几何关键字命中 | 1.3, -4.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.3, -4.0)` |
| 1933 | `scripts/player.gd:1592` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `active_relic_cds[id] = maxf(0.0, float(active_relic_cds[id]) - Game.FIXED_DT)` |
| 1934 | `scripts/player.gd:1593` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if relic_shield_t > 0.0:` |
| 1935 | `scripts/player.gd:1594` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `relic_shield_t = maxf(0.0, relic_shield_t - Game.FIXED_DT)` |
| 1936 | `scripts/player.gd:1596` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if relic_shield_t <= 0.0 and _relic_shield_orbit != null:` |
| 1937 | `scripts/player.gd:1602` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _dash_t > 0.0:` |
| 1938 | `scripts/player.gd:1603` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_dash_t = maxf(0.0, _dash_t - Game.FIXED_DT)` |
| 1939 | `scripts/player.gd:1604` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _dash_t <= 0.0:` |
| 1940 | `scripts/player.gd:1606` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _boss_slow_t > 0.0:` |
| 1941 | `scripts/player.gd:1607` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_boss_slow_t = maxf(0.0, _boss_slow_t - Game.FIXED_DT)` |
| 1942 | `scripts/player.gd:1608` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _boss_slow_t <= 0.0:` |
| 1943 | `scripts/player.gd:1609` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_boss_slow_mult = 1.0` |
| 1944 | `scripts/player.gd:1610` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if relic_suppress_t > 0.0:` |
| 1945 | `scripts/player.gd:1611` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `relic_suppress_t = maxf(0.0, relic_suppress_t - Game.FIXED_DT)` |
| 1946 | `scripts/player.gd:1613` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_suffix_cds[sid] = maxf(0.0, float(_suffix_cds[sid]) - Game.FIXED_DT)` |
| 1947 | `scripts/player.gd:1620` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `_relic_shield_orbit.rotation += 4.0 * Game.FIXED_DT` |
| 1948 | `scripts/player.gd:1623` | 未定 | 无几何关键字命中 | 64.0 | ⛔（按单位判定不适用） | 是 | `if is_instance_valid(b) and b.global_position.distance_to(global_position) < 64.0:` |
| 1949 | `scripts/player.gd:1626` | 未定 | 无几何关键字命中 | 1.7, -14.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("hit", 1.7, -14.0)` |
| 1950 | `scripts/player.gd:1641` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.1, 1.1 | ⛔（按单位判定不适用） | 是 | `s.scale = Vector2(1.1, 1.1)` |
| 1951 | `scripts/player.gd:1642` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 3.0, 64.0 | 12.0・256.0 | 是 | `s.position = Vector2.from_angle(TAU * float(i) / 3.0) * 64.0` |
| 1952 | `scripts/player.gd:1658` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.8, true, true).timeout` |
| 1953 | `scripts/player.gd:1664` | 时间/帧 | 名含时间关键字 WAIT | 0.0 | ⛔（按单位判定不适用） | 否 | `var waited := 0.0` |
| 1954 | `scripts/player.gd:1665` | 未定 | 无几何关键字命中 | 30.0 | ⛔（按单位判定不适用） | 是 | `while waited < 30.0:` |
| 1955 | `scripts/player.gd:1667` | 未定 | 无几何关键字命中 | 250.0 | ⛔（按单位判定不适用） | 是 | `if e != null and e.global_position.distance_to(global_position) < 250.0:` |
| 1956 | `scripts/player.gd:1669` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.5, true, true).timeout` |
| 1957 | `scripts/player.gd:1670` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `waited += 0.5` |
| 1958 | `scripts/player.gd:1675` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var cd_left := float(active_relic_cds.get(id, 0.0))` |
| 1959 | `scripts/player.gd:1676` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.7, true, true).timeout` |
| 1960 | `scripts/player.gd:1710` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(_suffix_cds.get(sid, 0.0)) > 0.0:` |
| 1961 | `scripts/player.gd:1712` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `_suffix_cds[sid] = float(def.get("cd", 2.0))` |
| 1962 | `scripts/player.gd:1719` | 未定 | 无几何关键字命中 | 0.6, 0.9, 0.9 | ⛔（按单位判定不适用） | 是 | `var tint: Color = Data.theme_for_floor(Game.floor_num).get("tint", Color(0.6, 0.9, 0.9))` |
| 1963 | `scripts/player.gd:1722` | 未定 | 无几何关键字命中 | 70.0, 2.0, 0.6, 0.5 | ⛔（按单位判定不适用） | 是 | `cloud.setup_friendly(70.0, 2.0, 0.6, 0.5, tint, true)` |
| 1964 | `scripts/player.gd:1734` | 未定 | 无几何关键字命中 | 0.5, 2.0 | ⛔（按单位判定不适用） | 是 | `e.apply_slow(float(def.get("slow", 0.5)), float(def.get("slow_dur", 2.0)))` |
| 1965 | `scripts/player.gd:1740` | 未定 | 无几何关键字命中 | 0.9, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("suffix", 0.9, -6.0)` |
| 1966 | `scripts/player.gd:1748` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.8, true, true).timeout` |
| 1967 | `scripts/player.gd:1771` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 1968 | `scripts/player.gd:1793` | 未定 | 无几何关键字命中 | 2.5 | ⛔（按单位判定不适用） | 是 | `ok = relic_shield_t >= 2.5` |
| 1969 | `scripts/player.gd:1796` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `ok = dash_boost_mult == 1.3` |
| 1970 | `scripts/player.gd:1817` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.main.diamond_mult = 1.0` |
| 1971 | `scripts/player.gd:1820` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(Game.main.diamond_mult < 1.0, "sigil_cov", "scarce_ore 削减")` |
| 1972 | `scripts/player.gd:1822` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(Game.main.diamond_mult == 1.0, "sigil_cov", "scarce_ore 还原")` |
| 1973 | `scripts/player.gd:1828` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `Game.main.diamond_mult = 1.5` |
| 1974 | `scripts/player.gd:1829` | 未定 | 无几何关键字命中 | 1.7 | ⛔（按单位判定不适用） | 是 | `Game.main.ling_mult = 1.7` |
| 1975 | `scripts/player.gd:1831` | 未定 | 无几何关键字命中 | 1.5, 1.7 | ⛔（按单位判定不适用） | 是 | `Dev.check(Game.main.diamond_mult == 1.5 and Game.main.ling_mult == 1.7, "sigil_cov",` |
| 1976 | `scripts/player.gd:1842` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `Dev.check(Game.main.diamond_mult == 1.5, "sigil_cov",` |
| 1977 | `scripts/player.gd:1872` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 1978 | `scripts/player.gd:1926` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 1979 | `scripts/player.gd:1932` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 3, 4 | 12.0・16.0 | 是 | `var coord := Vector2i(3, 4)` |
| 1980 | `scripts/player.gd:1939` | 无量纲/数值 | 名含非像素关键字 ID | 1, 0 | ⛔（按单位判定不适用） | 否 | `var ids_c := _shrine_ids(gm._shrine_offers_for(coord + Vector2i(1, 0)))` |
| 1981 | `scripts/player.gd:1952` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(1.2, true, true).timeout` |
| 1982 | `scripts/player.gd:1959` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.main.ling_mult = 1.0` |
| 1983 | `scripts/player.gd:1960` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.main.diamond_mult = 1.0` |
| 1984 | `scripts/player.gd:1961` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Game.calamity_speed_mult = 1.0` |
| 1985 | `scripts/player.gd:1966` | 未定 | 无几何关键字命中 | 6, 1.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(max_hp == 6 and is_equal_approx(Game.main.ling_mult, 1.0) \` |
| 1986 | `scripts/player.gd:1967` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(Game.main.diamond_mult, 1.0) \` |
| 1987 | `scripts/player.gd:1968` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(Game.calamity_speed_mult, 1.0) \` |
| 1988 | `scripts/player.gd:1989` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `Dev.check(_buffs.has("boots") and is_equal_approx(float(_buffs["boots"].mult), 1.25) \` |
| 1989 | `scripts/player.gd:1990` | 未定 | 无几何关键字命中 | 0.0, 120 | ⛔（按单位判定不适用） | 是 | `and float(_buffs["boots"].t) > 0.0 and Game.score == 120, "shrine",` |
| 1990 | `scripts/player.gd:1993` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `Dev.check(_buffs.has("book") and is_equal_approx(float(_buffs["book"].mult), 1.3) \` |
| 1991 | `scripts/player.gd:1994` | 未定 | 无几何关键字命中 | 0.0, 2 | ⛔（按单位判定不适用） | 是 | `and float(_buffs["book"].t) > 0.0 and max_hp == pre_hp2 - 2, "shrine",` |
| 1992 | `scripts/player.gd:2028` | 未定 | 无几何关键字命中 | 1.4 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(1.4, true, true).timeout` |
| 1993 | `scripts/player.gd:2038` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.8, true, true).timeout` |
| 1994 | `scripts/player.gd:2040` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.9, true, true).timeout` |
| 1995 | `scripts/player.gd:2096` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 1996 | `scripts/player.gd:2110` | 未定 | 无几何关键字命中 | 12, 34, 5, 83.0, 900 | ⛔（按单位判定不适用） | 是 | `Game.set_codex_last_run({"diamonds": 12, "kills": 34, "max_floor": 5, "time": 83.0, "score": 900})` |
| 1997 | `scripts/player.gd:2177` | 未定 | 无几何关键字命中 | 0.42 | ⛔（按单位判定不适用） | 是 | `gm._calamity_saved_diamond_mult = 0.42` |
| 1998 | `scripts/player.gd:2179` | 未定 | 无几何关键字命中 | 0.42 | ⛔（按单位判定不适用） | 是 | `Dev.check(is_equal_approx(float(gm._calamity_saved_diamond_mult), 0.42), "codex", "B6: 空 clear 保留 saved 值")` |
| 1999 | `scripts/player.gd:2180` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `gm._calamity_saved_diamond_mult = 1.0` |
| 2000 | `scripts/player.gd:2185` | 未定 | 无几何关键字命中 | -9, -2.5 | ⛔（按单位判定不适用） | 是 | `cfgf.set_value("codex", "last_run", {"max_floor": -9, "time": -2.5})` |
| 2001 | `scripts/player.gd:2259` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2002 | `scripts/player.gd:2332` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2003 | `scripts/player.gd:2362` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2004 | `scripts/player.gd:2447` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2005 | `scripts/player.gd:2523` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2006 | `scripts/player.gd:2639` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(is_equal_approx(Game.main.hud._toast.modulate.a, 1.0), "flavor",` |
| 2007 | `scripts/player.gd:2687` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2008 | `scripts/player.gd:2711` | 未定 | 无几何关键字命中 | 3, 125.0 | ⛔（按单位判定不适用） | 是 | `Game.record_daily_best(3, 125.0)` |
| 2009 | `scripts/player.gd:2713` | 未定 | 无几何关键字命中 | -1, 3, -1.0, 125.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(int(today.get("layers", -1)) == 3 and is_equal_approx(float(today.get("time", -1.0)), 125.0),` |
| 2010 | `scripts/player.gd:2718` | 未定 | 无几何关键字命中 | 0, -1.0, 125.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(float(hist[0].get("time", -1.0)), 125.0),` |
| 2011 | `scripts/player.gd:2720` | 未定 | 无几何关键字命中 | 1, 200.0 | ⛔（按单位判定不适用） | 是 | `Game.record_daily_best(1, 200.0)` |
| 2012 | `scripts/player.gd:2722` | 未定 | 无几何关键字命中 | 5, 60.0 | ⛔（按单位判定不适用） | 是 | `Game.record_daily_best(5, 60.0)` |
| 2013 | `scripts/player.gd:2724` | 未定 | 无几何关键字命中 | -1.0, 60.0 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(float(Game.daily_best_today().get("time", -1.0)), 60.0),` |
| 2014 | `scripts/player.gd:2754` | 未定 | 无几何关键字命中 | -1.0 | ⛔（按单位判定不适用） | 是 | `float(Game.daily_best_today().get("time", -1.0)),` |
| 2015 | `scripts/player.gd:2843` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _avoid_t > 0.0:` |
| 2016 | `scripts/player.gd:2845` | 未定 | 无几何关键字命中 | 1.4 | ⛔（按单位判定不适用） | 是 | `return (dir + dir.orthogonal() * 1.4 * _avoid_sign).normalized()` |
| 2017 | `scripts/player.gd:2847` | 未定 | 无几何关键字命中 | 0.4 | ⛔（按单位判定不适用） | 是 | `if _nav_t >= 0.4:` |
| 2018 | `scripts/player.gd:2848` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `if _nav_last != Vector2.ZERO and global_position.distance_to(_nav_last) < 8.0:` |
| 2019 | `scripts/player.gd:2849` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `_avoid_t = 0.5` |
| 2020 | `scripts/player.gd:2852` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_nav_t = 0.0` |
| 2021 | `scripts/player.gd:2867` | 未定 | 无几何关键字命中 | 90.0 | ⛔（按单位判定不适用） | 是 | `if global_position.distance_to(door_pos) < 90.0:` |
| 2022 | `scripts/player.gd:2869` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `if _door_wait >= 1.2:` |
| 2023 | `scripts/player.gd:2870` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_door_wait = 0.0` |
| 2024 | `scripts/player.gd:2873` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_door_wait = 0.0` |
| 2025 | `scripts/player.gd:2878` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _wander_t <= 0.0:` |
| 2026 | `scripts/player.gd:2879` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `_wander_t = 1.2` |
| 2027 | `scripts/player.gd:2881` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `return _wander * 0.5` |
| 2028 | `scripts/player.gd:2886` | 未定 | 无几何关键字命中 | 1.0, 100.0, 0.0, 150.0, -0.5 | ⛔（按单位判定不适用） | 是 | `var move := away * (1.0 if d < 100.0 else (0.0 if d < 150.0 else -0.5))` |
| 2029 | `scripts/player.gd:2887` | 未定 | 无几何关键字命中 | 0.5, 2.2 | ⛔（按单位判定不适用） | 是 | `move += away.orthogonal() * 0.5 * sin(Game.time * 2.2)` |
| 2030 | `scripts/player.gd:2888` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `return move.limit_length(1.0)` |
| 2031 | `scripts/player.gd:2896` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if relic_shield_t > 0.0:` |
| 2032 | `scripts/player.gd:2905` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `from_node.take_damage(1.0, Vector2.ZERO, false)` |
| 2033 | `scripts/player.gd:2914` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if dead or _invuln_t > 0.0 or control_locked:` |
| 2034 | `scripts/player.gd:2924` | 未定 | 无几何关键字命中 | 1, 0.8 | ⛔（按单位判定不适用） | 是 | `dmg = maxi(1, int(round(dmg * 0.8)))` |
| 2035 | `scripts/player.gd:2932` | 未定 | 无几何关键字命中 | 1.4, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.4, -6.0)` |
| 2036 | `scripts/player.gd:2933` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `_invuln_t = 0.6` |
| 2037 | `scripts/player.gd:2940` | 未定 | 无几何关键字命中 | 1.4, 2.0 | ⛔（按单位判定不适用） | 是 | `buff("kinetic", 1.4, 2.0)` |
| 2038 | `scripts/player.gd:2941` | 未定 | 无几何关键字命中 | 0.9 | ⛔（按单位判定不适用） | 是 | `_invuln_t = 0.9 + invuln_bonus` |
| 2039 | `scripts/player.gd:2942` | 未定 | 无几何关键字命中 | 130.0 | ⛔（按单位判定不适用） | 是 | `_knock = (global_position - from_pos).normalized() * 130.0` |
| 2040 | `scripts/player.gd:2946` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `Game.shake(0.35)` |
| 2041 | `scripts/player.gd:2947` | 未定 | 无几何关键字命中 | 0.7, -2.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("hit", 0.7, -2.0)` |
| 2042 | `scripts/player.gd:2948` | 未定 | 无几何关键字命中 | 1.0, 0.4, 0.4 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(1.0, 0.4, 0.4)` |
| 2043 | `scripts/player.gd:2949` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.15, false, true).timeout.connect(func() -> void:` |
| 2044 | `scripts/player.gd:2956` | 未定 | 无几何关键字命中 | 1.6 | ⛔（按单位判定不适用） | 是 | `_invuln_t = 1.6` |
| 2045 | `scripts/player.gd:2959` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.5)` |
| 2046 | `scripts/player.gd:2998` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `Game.safe_delay(0.8, self, false, func() -> void: died.emit())` |
| 2047 | `scripts/player.gd:3024` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `damage_mult = 1.0` |
| 2048 | `scripts/player.gd:3025` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `rate_buff_mult = 1.0` |
| 2049 | `scripts/player.gd:3027` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `speed_mult *= 1.2` |
| 2050 | `scripts/player.gd:3031` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _buffs[id].t <= 0.0:` |
| 2051 | `scripts/player.gd:3047` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `speed_mult *= 1.0` |
| 2052 | `scripts/player.gd:3048` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `rate_buff_mult *= 1.0` |
| 2053 | `scripts/player.gd:3049` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `damage_mult *= 1.0` |
| 2054 | `scripts/player.gd:3051` | 未定 | 无几何关键字命中 | 0.85 | ⛔（按单位判定不适用） | 是 | `speed_mult *= 0.85` |
| 2055 | `scripts/player.gd:3052` | 未定 | 无几何关键字命中 | 0.85 | ⛔（按单位判定不适用） | 是 | `rate_buff_mult *= 0.85` |
| 2056 | `scripts/player.gd:3053` | 未定 | 无几何关键字命中 | 0.90 | ⛔（按单位判定不适用） | 是 | `damage_mult *= 0.90` |
| 2057 | `scripts/player.gd:3055` | 未定 | 无几何关键字命中 | 0.70 | ⛔（按单位判定不适用） | 是 | `speed_mult *= 0.70` |
| 2058 | `scripts/player.gd:3056` | 未定 | 无几何关键字命中 | 0.75 | ⛔（按单位判定不适用） | 是 | `rate_buff_mult *= 0.75` |
| 2059 | `scripts/player.gd:3057` | 未定 | 无几何关键字命中 | 0.80 | ⛔（按单位判定不适用） | 是 | `damage_mult *= 0.80` |
| 2060 | `scripts/player.gd:3061` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_invuln_t = maxf(0.0, _invuln_t - delta)` |
| 2061 | `scripts/player.gd:3063` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_reload_t = maxf(0.0, _reload_t - delta)` |
| 2062 | `scripts/player.gd:3064` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_swap_t = maxf(0.0, _swap_t - delta)` |
| 2063 | `scripts/player.gd:3065` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `skill_cd = maxf(0.0, skill_cd - delta)` |
| 2064 | `scripts/player.gd:3066` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `skill_t = maxf(0.0, skill_t - delta)` |
| 2065 | `scripts/player.gd:3073` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_heavy_hold_t = 0.0` |
| 2066 | `scripts/player.gd:3078` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `elif _heavy_hold_t > 0.0:` |
| 2067 | `scripts/player.gd:3079` | 未定 | 无几何关键字命中 | 0.30 | ⛔（按单位判定不适用） | 是 | `var charged := _heavy_hold_t >= 0.30` |
| 2068 | `scripts/player.gd:3080` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_heavy_hold_t = 0.0` |
| 2069 | `scripts/player.gd:3081` | 未定 | 无几何关键字命中 | 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if charged and _fire_cd <= 0.0 and _reload_t <= 0.0 and _swap_t <= 0.0:` |
| 2070 | `scripts/player.gd:3086` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _invuln_t > 0.0:` |
| 2071 | `scripts/player.gd:3087` | 未定 | 无几何关键字命中 | 0.2, 0.1 | ⛔（按单位判定不适用） | 是 | `sprite.visible = fmod(_invuln_t, 0.2) > 0.1` |
| 2072 | `scripts/player.gd:3094` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2073 | `scripts/player.gd:3101` | 未定 | 无几何关键字命中 | 320.0, 1.0, 11, 4, 0.12 | ⛔（按单位判定不适用） | 是 | `var base_w: float = 320.0 * (1.0 + (11 - 4) * 0.12)` |
| 2074 | `scripts/player.gd:3102` | 未定 | 无几何关键字命中 | 360.0, 1.0, 11, 4, 0.12 | ⛔（按单位判定不适用） | 是 | `var base_b: float = 360.0 * (1.0 + (11 - 4) * 0.12)` |
| 2075 | `scripts/player.gd:3104` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `gm.abyss_hp_mult = 1.0` |
| 2076 | `scripts/player.gd:3105` | 未定 | 无几何关键字命中 | 5.0 | ⛔（按单位判定不适用） | 是 | `gm.enemy_hp_mult = 5.0` |
| 2077 | `scripts/player.gd:3117` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `gm.abyss_hp_mult = 1.1` |
| 2078 | `scripts/player.gd:3124` | 未定 | 无几何关键字命中 | 1.1, 1.1 | ⛔（按单位判定不适用） | 是 | `Dev.check(is_equal_approx(w1.max_hp, base_w * 1.1) and is_equal_approx(b21.max_hp, base_b * 1.1)` |
| 2079 | `scripts/player.gd:3125` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `and is_equal_approx(b31.max_hp, base_b * 1.1), "abyss",` |
| 2080 | `scripts/player.gd:3131` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `Dev.check(is_equal_approx(w_t1.max_hp, base_w * 1.1), "abyss",` |
| 2081 | `scripts/player.gd:3139` | 未定 | 无几何关键字命中 | 2.0, 2.0 | ⛔（按单位判定不适用） | 是 | `Dev.check(is_equal_approx(w_t10.max_hp, base_w * 2.0) and is_equal_approx(b_t10.max_hp, base_b * 2.0),` |
| 2082 | `scripts/player.gd:3157` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `await get_tree().create_timer(0.6, true, true).timeout` |
| 2083 | `scripts/prop.gd:11` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _hit_cd := 0.0` |
| 2084 | `scripts/prop.gd:12` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _flash := 0.0` |
| 2085 | `scripts/prop.gd:34` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 26, 22 | 104.0・88.0 | 是 | `rect.size = Vector2(26, 22)` |
| 2086 | `scripts/prop.gd:41` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 2 | 0.0・8.0 | 是 | `_sprite.position = Vector2(0, 2)` |
| 2087 | `scripts/prop.gd:49` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_hit_cd = maxf(0.0, _hit_cd - delta)` |
| 2088 | `scripts/prop.gd:51` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _hit_cd <= 0.0 and is_instance_valid(p) and not p.dead \` |
| 2089 | `scripts/prop.gd:52` | 未定 | 无几何关键字命中 | 16.0 | ⛔（按单位判定不适用） | 是 | `and p.global_position.distance_to(global_position) < 16.0:` |
| 2090 | `scripts/prop.gd:53` | 未定 | 无几何关键字命中 | 1.2 | ⛔（按单位判定不适用） | 是 | `_hit_cd = 1.2` |
| 2091 | `scripts/prop.gd:55` | 未定 | 无几何关键字命中 | 2.2, 1.2, 1.2 | ⛔（按单位判定不适用） | 是 | `_sprite.modulate = Color(2.2, 1.2, 1.2)` |
| 2092 | `scripts/prop.gd:56` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _flash <= 0.0:` |
| 2093 | `scripts/prop.gd:57` | 未定 | 无几何关键字命中 | 0.12 | ⛔（按单位判定不适用） | 是 | `_flash = 0.12` |
| 2094 | `scripts/prop.gd:58` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _flash > 0.0:` |
| 2095 | `scripts/prop.gd:60` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _flash <= 0.0 and is_instance_valid(_sprite):` |
| 2096 | `scripts/prop.gd:71` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `hp -= int(maxf(amount, 0.0))` |
| 2097 | `scripts/prop.gd:74` | 未定 | 无几何关键字命中 | 2.4, 1.8, 1.6 | ⛔（按单位判定不适用） | 是 | `_sprite.modulate = Color(2.4, 1.8, 1.6)` |
| 2098 | `scripts/prop.gd:75` | 未定 | 无几何关键字命中 | 0.08 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.08, false, true).timeout.connect(func() -> void:` |
| 2099 | `scripts/prop.gd:88` | 未定 | 无几何关键字命中 | 3.0 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, float(Data.OBSTACLES["barrel"]["explode"]), 3.0, true)` |
| 2100 | `scripts/prop.gd:92` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 10, 0 | 40.0・0.0 | 是 | `Game.main.drop_pickup(global_position + Vector2(10, 0), "heal")` |
| 2101 | `scripts/prop.gd:95` | 未定 | 无几何关键字命中 | 0.8, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("die", 0.8, -8.0)` |
| 2102 | `scripts/relics.gd:71` | 未定 | 无几何关键字命中 | 0.08 | ⛔（按单位判定不适用） | 是 | `player.lifesteal_chance += 0.08` |
| 2103 | `scripts/relics.gd:77` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `player.frost_chance += 0.15` |
| 2104 | `scripts/relics.gd:79` | 未定 | 无几何关键字命中 | 1.4 | ⛔（按单位判定不适用） | 是 | `player.bullet_scale *= 1.4` |
| 2105 | `scripts/relics.gd:80` | 未定 | 无几何关键字命中 | 1.15 | ⛔（按单位判定不适用） | 是 | `player.bullet_dmg_mult *= 1.15` |
| 2106 | `scripts/relics.gd:85` | 未定 | 无几何关键字命中 | 0.10, 0.7 | ⛔（按单位判定不适用） | 是 | `player.crit_chance = minf(player.crit_chance + 0.10, 0.7)` |
| 2107 | `scripts/relics.gd:87` | 未定 | 无几何关键字命中 | 0.3 | ⛔（按单位判定不适用） | 是 | `player.invuln_bonus += 0.3` |
| 2108 | `scripts/relics.gd:88` | 未定 | 无几何关键字命中 | 1.08 | ⛔（按单位判定不适用） | 是 | `player.speed_base *= 1.08` |
| 2109 | `scripts/secret_wall.gd:17` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 46, 30 | 184.0・120.0 | 是 | `rect.size = Vector2(46, 30)` |
| 2110 | `scripts/secret_wall.gd:23` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.5, 1.0 | ⛔（按单位判定不适用） | 是 | `_sprite.scale = Vector2(1.5, 1.0)` |
| 2111 | `scripts/secret_wall.gd:30` | 未定 | 无几何关键字命中 | 2.2, 1.7, 1.4 | ⛔（按单位判定不适用） | 是 | `_sprite.modulate = Color(2.2, 1.7, 1.4)` |
| 2112 | `scripts/secret_wall.gd:31` | 未定 | 无几何关键字命中 | 0.08 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.08, false, true).timeout.connect(func() -> void:` |
| 2113 | `scripts/shop_stand.gd:27` | UI px | UI 文件 shop_stand.gd・律五⛔覆盖 UI（独立尺度批另议） | 26.0 | ⛔（按单位判定不适用） | 是 | `circle.radius = 26.0` |
| 2114 | `scripts/shop_stand.gd:33` | UI px | UI 文件 shop_stand.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, 6 | ⛔（按单位判定不适用） | 是 | `base.position = Vector2(0, 6)` |
| 2115 | `scripts/shop_stand.gd:45` | UI px | UI 文件 shop_stand.gd・律五⛔覆盖 UI（独立尺度批另议） | 0, -8 | ⛔（按单位判定不适用） | 是 | `_icon.position = Vector2(0, -8)` |
| 2116 | `scripts/shop_stand.gd:55` | UI px | UI 文件 shop_stand.gd・律五⛔覆盖 UI（独立尺度批另议） | -20, 14 | ⛔（按单位判定不适用） | 是 | `_price_label.position = Vector2(-20, 14)` |
| 2117 | `scripts/shop_stand.gd:78` | UI 文案/数值 | UI 文件 shop_stand.gd | 1.1, -3.0 | ⛔（按单位判定不适用） | 否 | `Game.sfx("secret", 1.1, -3.0)` |
| 2118 | `scripts/shop_stand.gd:88` | UI 文案/数值 | UI 文件 shop_stand.gd | 0.6, 0.6, 0.6 | ⛔（按单位判定不适用） | 否 | `_price_label.modulate = Color(0.6, 0.6, 0.6)` |
| 2119 | `scripts/shop_stand.gd:91` | UI 文案/数值 | UI 文件 shop_stand.gd | 0.7, -6.0 | ⛔（按单位判定不适用） | 否 | `Game.sfx("pickup", 0.7, -6.0)` |
| 2120 | `scripts/shrine_panel.gd:32` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0, 0, 0, 0.55 | ⛔（按单位判定不适用） | 否 | `shade.color = Color(0, 0, 0, 0.55)` |
| 2121 | `scripts/shrine_panel.gd:46` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.62, 0.9, 1.0 | ⛔（按单位判定不适用） | 否 | `title.add_theme_color_override("font_color", Color(0.62, 0.9, 1.0))` |
| 2122 | `scripts/shrine_panel.gd:66` | UI px | UI 文件 shrine_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 220, 220 | ⛔（按单位判定不适用） | 是 | `card.custom_minimum_size = Vector2(220, 220)` |
| 2123 | `scripts/shrine_panel.gd:68` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.1, 0.12, 0.17, 0.97 | ⛔（按单位判定不适用） | 否 | `sb.bg_color = Color(0.1, 0.12, 0.17, 0.97)` |
| 2124 | `scripts/shrine_panel.gd:69` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.35, 0.6, 0.75 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(0.35, 0.6, 0.75)` |
| 2125 | `scripts/shrine_panel.gd:83` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.75, 0.92, 1.0 | ⛔（按单位判定不适用） | 否 | `name_l.add_theme_color_override("font_color", Color(0.75, 0.92, 1.0))` |
| 2126 | `scripts/shrine_panel.gd:89` | UI px | UI 文件 shrine_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 190, 0 | ⛔（按单位判定不适用） | 是 | `desc.custom_minimum_size = Vector2(190, 0)` |
| 2127 | `scripts/shrine_panel.gd:96` | UI 文案/数值 | UI 文件 shrine_panel.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `cost.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))` |
| 2128 | `scripts/shrine_panel.gd:103` | UI px | UI 文件 shrine_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 190, 0 | ⛔（按单位判定不适用） | 是 | `flavor.custom_minimum_size = Vector2(190, 0)` |
| 2129 | `scripts/shrine_panel.gd:105` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.62, 0.64, 0.70 | ⛔（按单位判定不适用） | 否 | `flavor.add_theme_color_override("font_color", Color(0.62, 0.64, 0.70))` |
| 2130 | `scripts/shrine_panel.gd:112` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.7, 0.7, 0.75 | ⛔（按单位判定不适用） | 否 | `hint.add_theme_color_override("font_color", Color(0.7, 0.7, 0.75))` |
| 2131 | `scripts/shrine_panel.gd:154` | UI 文案/数值 | UI 文件 shrine_panel.gd | 0.5 | ⛔（按单位判定不适用） | 否 | `Game.safe_delay(0.5, self, true, func() -> void:` |
| 2132 | `scripts/shrine_panel.gd:176` | UI 文案/数值 | UI 文件 shrine_panel.gd | 1, 1, 1, 1, 0.45, 0.45…（共 8 个数） | ⛔（按单位判定不适用） | 否 | `_cards[i].modulate = Color(1, 1, 1, 1) if ok else Color(0.45, 0.45, 0.45, 0.75)` |
| 2133 | `scripts/shrine_panel.gd:178` | UI 文案/数值 | UI 文件 shrine_panel.gd | 1.0, 0.85, 0.45, 0.95, 0.45, 0.45 | ⛔（按单位判定不适用） | 否 | `Color(1.0, 0.85, 0.45) if ok else Color(0.95, 0.45, 0.45))` |
| 2134 | `scripts/slug.gd:8` | 未定 | 无几何关键字命中 | 36 | ⛔（按单位判定不适用） | 是 | `const CONTRACT := 36` |
| 2135 | `scripts/slug.gd:9` | 未定 | 无几何关键字命中 | 360 | ⛔（按单位判定不适用） | 是 | `const POSSESSED := 360` |
| 2136 | `scripts/slug.gd:10` | 未定 | 无几何关键字命中 | 18 | ⛔（按单位判定不适用） | 是 | `const RELEASE := 18` |
| 2137 | `scripts/slug.gd:11` | 未定 | 无几何关键字命中 | 48 | ⛔（按单位判定不适用） | 是 | `const STAGGER := 48` |
| 2138 | `scripts/slug.gd:12` | 未定 | 无几何关键字命中 | 60 | ⛔（按单位判定不适用） | 是 | `const SHORTEN := 60` |
| 2139 | `scripts/slug.gd:13` | 未定 | 无几何关键字命中 | 3 | ⛔（按单位判定不适用） | 是 | `const MAX_SHORTEN := 3` |
| 2140 | `scripts/slug.gd:33` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _signature_echo_amount := 0.0` |
| 2141 | `scripts/slug.gd:52` | 无量纲/数值 | 名含非像素关键字 HP | 3.0 | ⛔（按单位判定不适用） | 否 | `var hp := 3.0` |
| 2142 | `scripts/slug.gd:53` | 无量纲/数值 | 名含非像素关键字 HP | 3.0 | ⛔（按单位判定不适用） | 否 | `var max_hp := 3.0` |
| 2143 | `scripts/slug.gd:54` | 世界px（候选） | 名含几何关键字 SPEED | 50.0 | 200.0 | 否 | `var speed := 50.0` |
| 2144 | `scripts/slug.gd:63` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _heal_t := 0.0` |
| 2145 | `scripts/slug.gd:67` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _hit_cd := 0.0` |
| 2146 | `scripts/slug.gd:68` | 未定 | 无几何关键字命中 | 2.0 | ⛔（按单位判定不适用） | 是 | `var _shoot_cd := 2.0` |
| 2147 | `scripts/slug.gd:69` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `var _summon_cd := 6.0` |
| 2148 | `scripts/slug.gd:72` | 未定 | 无几何关键字命中 | 4.5 | ⛔（按单位判定不适用） | 是 | `var _dash_cd := 4.5` |
| 2149 | `scripts/slug.gd:73` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _dash_t := 0.0` |
| 2150 | `scripts/slug.gd:88` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var _slow_mult := 1.0` |
| 2151 | `scripts/slug.gd:89` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _slow_t := 0.0` |
| 2152 | `scripts/slug.gd:90` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _stun_t := 0.0` |
| 2153 | `scripts/slug.gd:91` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _phase := 0.0` |
| 2154 | `scripts/slug.gd:92` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _bob := 0.0` |
| 2155 | `scripts/slug.gd:94` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _echo_t := 0.0` |
| 2156 | `scripts/slug.gd:95` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _poison_t := 0.0` |
| 2157 | `scripts/slug.gd:96` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _poison_dps := 0.0` |
| 2158 | `scripts/slug.gd:97` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _poison_acc := 0.0` |
| 2159 | `scripts/slug.gd:111` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 9.0 | 36.0 | 是 | `circle.radius = 9.0` |
| 2160 | `scripts/slug.gd:117` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, 12 | 0.0・48.0 | 是 | `_shadow.position = Vector2(0, 12)` |
| 2161 | `scripts/slug.gd:155` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `max_hp = 4.0` |
| 2162 | `scripts/slug.gd:156` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `hp = 4.0` |
| 2163 | `scripts/slug.gd:157` | 未定 | 无几何关键字命中 | 36.0 | ⛔（按单位判定不适用） | 是 | `speed = 36.0` |
| 2164 | `scripts/slug.gd:193` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_signature_echo_amount = 0.0` |
| 2165 | `scripts/slug.gd:217` | 未定 | 无几何关键字命中 | 1.0, 0.12, 1.0, 0.55 | ⛔（按单位判定不适用） | 是 | `max_hp = float(_cfg["hp"]) * (1.0 + wave * 0.12) * (1.0 + floor_num * 0.55) * Game.main.enemy_hp_mult * Game.main.abyss_` |
| 2166 | `scripts/slug.gd:219` | 未定 | 无几何关键字命中 | 1.15 | ⛔（按单位判定不适用） | 是 | `max_hp *= 1.15` |
| 2167 | `scripts/slug.gd:221` | 未定 | 无几何关键字命中 | 1.0, 0.05 | ⛔（按单位判定不适用） | 是 | `speed = float(_cfg["speed"]) * (1.0 + floor_num * 0.05) * Game.main.enemy_speed_mult * Game.main.abyss_speed_mult` |
| 2168 | `scripts/slug.gd:242` | 未定 | 无几何关键字命中 | 0.4, 1.6 | ⛔（按单位判定不适用） | 是 | `_shoot_cd = Game.rng.randf_range(0.4, 1.6)` |
| 2169 | `scripts/slug.gd:248` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -20 | 0.0・-80.0 | 是 | `ic.position = Vector2(0, -20)` |
| 2170 | `scripts/slug.gd:249` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.7, 0.7 | ⛔（按单位判定不适用） | 是 | `ic.scale = Vector2(0.7, 0.7)` |
| 2171 | `scripts/slug.gd:282` | 未定 | 无几何关键字命中 | 400.0 | ⛔（按单位判定不适用） | 是 | `_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)` |
| 2172 | `scripts/slug.gd:291` | 未定 | 无几何关键字命中 | 20.0, 20.0 | ⛔（按单位判定不适用） | 是 | `if global_position.x < 20.0 or global_position.y < 20.0 \` |
| 2173 | `scripts/slug.gd:292` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 16.0, 20.0 | ⛔（按单位判定不适用） | 是 | `or global_position.x > Game.main.ARENA_W * 16.0 - 20.0 \` |
| 2174 | `scripts/slug.gd:293` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 16.0, 20.0 | ⛔（按单位判定不适用） | 是 | `or global_position.y > Game.main.ARENA_H * 16.0 - 20.0:` |
| 2175 | `scripts/slug.gd:300` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_hit_cd = maxf(0.0, _hit_cd - delta)` |
| 2176 | `scripts/slug.gd:308` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _stun_t > 0.0:` |
| 2177 | `scripts/slug.gd:309` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_stun_t = maxf(0.0, _stun_t - Game.FIXED_DT)` |
| 2178 | `scripts/slug.gd:311` | 未定 | 无几何关键字命中 | 400.0 | ⛔（按单位判定不适用） | 是 | `_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)` |
| 2179 | `scripts/slug.gd:314` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_slow_t = maxf(0.0, _slow_t - delta)` |
| 2180 | `scripts/slug.gd:316` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _poison_t > 0.0:` |
| 2181 | `scripts/slug.gd:319` | 未定 | 无几何关键字命中 | 0.6, 1.3, 0.6, 0.5 | ⛔（按单位判定不适用） | 是 | `sprite.self_modulate = sprite.self_modulate.lerp(Color(0.6, 1.3, 0.6), 0.5)` |
| 2182 | `scripts/slug.gd:320` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `if _poison_acc >= 0.5:` |
| 2183 | `scripts/slug.gd:321` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_poison_acc = 0.0` |
| 2184 | `scripts/slug.gd:323` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `var burn: Dictionary = Game.main.trace_dot(self, _poison_dps * 0.5)` |
| 2185 | `scripts/slug.gd:327` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if hp <= 0.0:` |
| 2186 | `scripts/slug.gd:330` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _poison_t <= 0.0:` |
| 2187 | `scripts/slug.gd:331` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_poison_dps = 0.0` |
| 2188 | `scripts/slug.gd:333` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _slow_t <= 0.0:` |
| 2189 | `scripts/slug.gd:334` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_slow_mult = 1.0` |
| 2190 | `scripts/slug.gd:337` | 未定 | 无几何关键字命中 | 0.0, 560.0 | ⛔（按单位判定不适用） | 是 | `if _shoot_cd <= 0.0 and dist < 560.0:` |
| 2191 | `scripts/slug.gd:339` | 未定 | 无几何关键字命中 | 130.0, 1, 1.0, 0.85, 0.5 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_enemy_bullet(global_position, dir, 130.0, 1, Color(1.0, 0.85, 0.5))` |
| 2192 | `scripts/slug.gd:340` | 未定 | 无几何关键字命中 | 0.6, -9.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("shoot", 0.6, -9.0)` |
| 2193 | `scripts/slug.gd:364` | 未定 | 无几何关键字命中 | 14.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if dist < 14.0 and _dash_t <= 0.0:` |
| 2194 | `scripts/slug.gd:370` | 未定 | 无几何关键字命中 | 4.0 | ⛔（按单位判定不适用） | 是 | `if _heal_t >= float(_mender_cfg.get("heal_cd", 4.0)):` |
| 2195 | `scripts/slug.gd:371` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_heal_t = 0.0` |
| 2196 | `scripts/slug.gd:372` | 未定 | 无几何关键字命中 | 2.0, 90.0 | ⛔（按单位判定不适用） | 是 | `_heal_allies(float(_mender_cfg.get("heal", 2.0)), float(_mender_cfg.get("heal_range", 90.0)))` |
| 2197 | `scripts/slug.gd:374` | 未定 | 无几何关键字命中 | 240.0 | ⛔（按单位判定不适用） | 是 | `var bomb: Node2D = _nearest_bomb(240.0)` |
| 2198 | `scripts/slug.gd:376` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `velocity = (bomb.global_position - global_position).normalized() * speed * 1.25 \` |
| 2199 | `scripts/slug.gd:378` | 未定 | 无几何关键字命中 | 18.0 | ⛔（按单位判定不适用） | 是 | `if global_position.distance_to(bomb.global_position) < 18.0:` |
| 2200 | `scripts/slug.gd:381` | 未定 | 无几何关键字命中 | 400.0 | ⛔（按单位判定不适用） | 是 | `_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)` |
| 2201 | `scripts/slug.gd:384` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `sprite.flip_h = dir.x < 0.0` |
| 2202 | `scripts/slug.gd:386` | 未定 | 无几何关键字命中 | 6.0, 1.2, 1.0 | ⛔（按单位判定不适用） | 是 | `sprite.position.y = sin(_bob * 6.0 + _phase) * 1.2 - 1.0` |
| 2203 | `scripts/slug.gd:387` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.0, 6.0, 0.04 | ⛔（按单位判定不适用） | 是 | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| 2204 | `scripts/slug.gd:390` | 未定 | 无几何关键字命中 | 0.0, 0, 14.0 | ⛔（按单位判定不适用） | 是 | `and _hit_cd <= 0.0 and dmg > 0 and dist < 14.0 and not player.dead:` |
| 2205 | `scripts/slug.gd:392` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_hit_cd = 0.7` |
| 2206 | `scripts/slug.gd:394` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `hp = minf(hp + 1.0, max_hp)` |
| 2207 | `scripts/slug.gd:402` | 未定 | 无几何关键字命中 | 400.0 | ⛔（按单位判定不适用） | 是 | `_knock = _knock.move_toward(Vector2.ZERO, 400.0 * Game.FIXED_DT)` |
| 2208 | `scripts/slug.gd:410` | 未定 | 无几何关键字命中 | 42.0 | ⛔（按单位判定不适用） | 是 | `if dist <= float(_cfg.get("contract_range", 42.0)) and _life_borrow_has_other_living_enemy():` |
| 2209 | `scripts/slug.gd:439` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `sprite.flip_h = dir.x < 0.0` |
| 2210 | `scripts/slug.gd:440` | 未定 | 无几何关键字命中 | 6.0, 1.2, 1.0 | ⛔（按单位判定不适用） | 是 | `sprite.position.y = sin(_bob * 6.0 + _phase) * 1.2 - 1.0` |
| 2211 | `scripts/slug.gd:442` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.0, 6.0, 0.04 | ⛔（按单位判定不适用） | 是 | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| 2212 | `scripts/slug.gd:581` | 未定 | 无几何关键字命中 | 1.6, -12.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.6, -12.0)` |
| 2213 | `scripts/slug.gd:582` | 未定 | 无几何关键字命中 | 0.65, 1.5, 0.75 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(0.65, 1.5, 0.75)` |
| 2214 | `scripts/slug.gd:583` | 未定 | 无几何关键字命中 | 0.12 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.12, false, true).timeout.connect(func() -> void:` |
| 2215 | `scripts/slug.gd:589` | 未定 | 无几何关键字命中 | 0.85, 0.85, 1.0 | ⛔（按单位判定不适用） | 是 | `func _fire_burst(dir: Vector2, n: int, spread: float, color := Color(0.85, 0.85, 1.0)) -> void:` |
| 2216 | `scripts/slug.gd:592` | 未定 | 无几何关键字命中 | 1, 0.5 | ⛔（按单位判定不适用） | 是 | `var off: float = (float(i) - float(cnt - 1) * 0.5) * spread` |
| 2217 | `scripts/slug.gd:594` | 未定 | 无几何关键字命中 | 95.0, 1.0 | ⛔（按单位判定不适用） | 是 | `float(_cfg.get("ai_bullet_speed", 95.0)), float(_cfg.get("ai_bullet_dmg", 1.0)), color)` |
| 2218 | `scripts/slug.gd:598` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(dir, 1.0)` |
| 2219 | `scripts/slug.gd:618` | 无量纲/数值 | 名含非像素关键字 MULT | 0.5 | ⛔（按单位判定不适用） | 否 | `var mult := float(Data.ECHO_TUNING["dash_mult"]) if cycle > float(Data.ECHO_TUNING["cycle"]) - 0.5 \` |
| 2220 | `scripts/slug.gd:624` | 未定 | 无几何关键字命中 | 3.2, 0.8 | ⛔（按单位判定不适用） | 是 | `var sway := dir.rotated(sin(_bob * float(_cfg.get("ai_sway", 3.2)) + _phase) * float(_cfg.get("ai_sway_amp", 0.8)))` |
| 2221 | `scripts/slug.gd:625` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(sway, 1.0)` |
| 2222 | `scripts/slug.gd:630` | 未定 | 无几何关键字命中 | 100.0 | ⛔（按单位判定不适用） | 是 | `var keep: float = float(_cfg.get("ai_keep", 100.0))` |
| 2223 | `scripts/slug.gd:631` | 未定 | 无几何关键字命中 | 30.0 | ⛔（按单位判定不适用） | 是 | `if dist > keep + 30.0:` |
| 2224 | `scripts/slug.gd:632` | 未定 | 无几何关键字命中 | 1.7, 0.5, 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(dir.rotated(sin(_bob * 1.7 + _phase) * 0.5), 1.0)` |
| 2225 | `scripts/slug.gd:633` | 未定 | 无几何关键字命中 | 20.0 | ⛔（按单位判定不适用） | 是 | `elif dist < keep - 20.0:` |
| 2226 | `scripts/slug.gd:634` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_move_with(-dir, 0.7)` |
| 2227 | `scripts/slug.gd:638` | 未定 | 无几何关键字命中 | 0.0, 220.0 | ⛔（按单位判定不适用） | 是 | `if _shoot_cd <= 0.0 and dist < float(_cfg.get("ai_range", 220.0)):` |
| 2228 | `scripts/slug.gd:639` | 未定 | 无几何关键字命中 | 1.8 | ⛔（按单位判定不适用） | 是 | `var cd: float = float(_cfg.get("ai_cd", 1.8))` |
| 2229 | `scripts/slug.gd:640` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `_shoot_cd = Game.rng.randf_range(cd, cd + 0.8)` |
| 2230 | `scripts/slug.gd:641` | 未定 | 无几何关键字命中 | 1, 0.25 | ⛔（按单位判定不适用） | 是 | `_fire_burst(dir, int(_cfg.get("ai_burst", 1)), float(_cfg.get("ai_spread", 0.25)))` |
| 2231 | `scripts/slug.gd:642` | 未定 | 无几何关键字命中 | 0.6, -10.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("shoot", 0.6, -10.0)` |
| 2232 | `scripts/slug.gd:648` | 未定 | 无几何关键字命中 | 0.0, 260.0 | ⛔（按单位判定不适用） | 是 | `if _shoot_cd <= 0.0 and dist < float(_cfg.get("ai_range", 260.0)):` |
| 2233 | `scripts/slug.gd:649` | 未定 | 无几何关键字命中 | 1.6 | ⛔（按单位判定不适用） | 是 | `var cd: float = float(_cfg.get("ai_cd", 1.6))` |
| 2234 | `scripts/slug.gd:650` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `_shoot_cd = Game.rng.randf_range(cd, cd + 0.8)` |
| 2235 | `scripts/slug.gd:651` | 未定 | 无几何关键字命中 | 3, 0.16 | ⛔（按单位判定不适用） | 是 | `_fire_burst(dir, int(_cfg.get("ai_burst", 3)), float(_cfg.get("ai_spread", 0.16)))` |
| 2236 | `scripts/slug.gd:652` | 未定 | 无几何关键字命中 | 0.55, -12.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("shoot", 0.55, -12.0)` |
| 2237 | `scripts/slug.gd:659` | 未定 | 无几何关键字命中 | 1, 1, 1, 8, 4, 2.0…（共 8 个数） | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(1, 1, 1) if _prime_t % 8 > 4 else Color(2.0, 1.2, 0.6)` |
| 2238 | `scripts/slug.gd:667` | 未定 | 无几何关键字命中 | 52.0, 3.0 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, 52.0, 3.0, true, "blast")` |
| 2239 | `scripts/slug.gd:670` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(dir, 1.0)` |
| 2240 | `scripts/slug.gd:671` | 未定 | 无几何关键字命中 | 40.0 | ⛔（按单位判定不适用） | 是 | `if dist < float(_cfg.get("ai_range", 40.0)):` |
| 2241 | `scripts/slug.gd:676` | 未定 | 无几何关键字命中 | 1.6, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("pickup", 1.6, -8.0)` |
| 2242 | `scripts/slug.gd:686` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_dash_cd = maxf(0.0, _dash_cd - Game.FIXED_DT)` |
| 2243 | `scripts/slug.gd:687` | 世界px（候选） | 名含几何关键字 RANGE | 220.0 | 880.0 | 否 | `var in_range := boss_variant or dist < float(_cfg.get("ai_range", 220.0))` |
| 2244 | `scripts/slug.gd:688` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _dash_cd <= 0.0 and in_range:` |
| 2245 | `scripts/slug.gd:698` | 未定 | 无几何关键字命中 | 2.0, 1.4, 1.4, 1.8, 1.3, 1.3 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(2.0, 1.4, 1.4) if boss_variant else Color(1.8, 1.3, 1.3)` |
| 2246 | `scripts/slug.gd:699` | 未定 | 无几何关键字命中 | 0.8, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("reload", 0.8, -6.0)` |
| 2247 | `scripts/slug.gd:701` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(dir, 1.0)` |
| 2248 | `scripts/slug.gd:727` | 未定 | 无几何关键字命中 | 250.0 | ⛔（按单位判定不适用） | 是 | `velocity = _dash_dir * float(_cfg.get("ai_dash", 250.0)) + _knock` |
| 2249 | `scripts/slug.gd:730` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `_dash_t = 0.0` |
| 2250 | `scripts/slug.gd:738` | 未定 | 无几何关键字命中 | 3.4 | ⛔（按单位判定不适用） | 是 | `_dash_cd = float(_cfg.get("ai_cd", 3.4))` |
| 2251 | `scripts/slug.gd:752` | 世界px（候选） | 名含几何关键字 RADIUS | 0.5, 7.0 | 2.0・28.0 | 否 | `var capsule_radius := float(row["width"]) * 0.5 + 7.0` |
| 2252 | `scripts/slug.gd:757` | 未定 | 无几何关键字命中 | 0.7 | ⛔（按单位判定不适用） | 是 | `_hit_cd = 0.7` |
| 2253 | `scripts/slug.gd:768` | 未定 | 无几何关键字命中 | 120.0 | ⛔（按单位判定不适用） | 是 | `and dist <= float(_cfg.get("burden_range", 120.0)):` |
| 2254 | `scripts/slug.gd:769` | 未定 | 无几何关键字命中 | 0.85, 0.1 | ⛔（按单位判定不适用） | 是 | `Game.main.player.apply_slow(float(_cfg.get("burden_slow", 0.85)), 0.1)` |
| 2255 | `scripts/slug.gd:775` | 未定 | 无几何关键字命中 | 0.01 | ⛔（按单位判定不适用） | 是 | `if absf(horizontal) < 0.01:` |
| 2256 | `scripts/slug.gd:777` | 未定 | 无几何关键字命中 | 0.01 | ⛔（按单位判定不适用） | 是 | `if absf(horizontal) < 0.01:` |
| 2257 | `scripts/slug.gd:778` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `horizontal = 1.0` |
| 2258 | `scripts/slug.gd:779` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.0 | 0.0 | 是 | `velocity = Vector2(signf(horizontal), 0.0) * speed + _knock` |
| 2259 | `scripts/slug.gd:786` | 未定 | 无几何关键字命中 | 0.35, 0 | ⛔（按单位判定不适用） | 是 | `sprite.self_modulate = tint.lightened(0.35) if _signature_effect_left > 0 else tint` |
| 2260 | `scripts/slug.gd:801` | 未定 | 无几何关键字命中 | 82.0 | ⛔（按单位判定不适用） | 是 | `var keep := 82.0` |
| 2261 | `scripts/slug.gd:803` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(dir, 1.0)` |
| 2262 | `scripts/slug.gd:804` | 未定 | 无几何关键字命中 | 52.0 | ⛔（按单位判定不适用） | 是 | `elif dist < 52.0:` |
| 2263 | `scripts/slug.gd:805` | 未定 | 无几何关键字命中 | 0.6 | ⛔（按单位判定不适用） | 是 | `_move_with(-dir, 0.6)` |
| 2264 | `scripts/slug.gd:807` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0.7 | 2.8 | 是 | `velocity = Vector2(dir.y, -dir.x) * speed * 0.7 + _knock` |
| 2265 | `scripts/slug.gd:812` | 未定 | 无几何关键字命中 | 130.0, 0 | ⛔（按单位判定不适用） | 是 | `if dist <= 130.0 and _signature_cd <= 0:` |
| 2266 | `scripts/slug.gd:828` | 未定 | 无几何关键字命中 | 0.8, 0.45, 1.0 | ⛔（按单位判定不适用） | 是 | `row_override["edge_tint"] = Color(0.8, 0.45, 1.0)` |
| 2267 | `scripts/slug.gd:831` | 世界px（候选） | 名含几何关键字 DIST | 0.0 | 0.0 | 否 | `var audio_dist := 0.0` |
| 2268 | `scripts/slug.gd:835` | 未定 | 无几何关键字命中 | 1.15, -10.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("melee_sw", 1.15, -10.0)` |
| 2269 | `scripts/slug.gd:837` | 未定 | 无几何关键字命中 | 1.3, -10.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("melee_sw", 1.3, -10.0)` |
| 2270 | `scripts/slug.gd:840` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `row_override["edge_alpha"] = float(_cfg.get("veil_edge_alpha", 0.15))` |
| 2271 | `scripts/slug.gd:860` | 未定 | 无几何关键字命中 | 3.0, 1 | ⛔（按单位判定不适用） | 是 | `attack_damage = mini(int(_cfg.get("echo_max_dmg", 3.0)), maxi(1, int(round(_signature_echo_amount))))` |
| 2272 | `scripts/slug.gd:864` | 世界px（候选） | 名含几何关键字 REACH | 0.0 | 0.0 | 否 | `var reach := float(row.get("range", 0.0))` |
| 2273 | `scripts/slug.gd:866` | 未定 | 无几何关键字命中 | 24.0, 8.0 | ⛔（按单位判定不适用） | 是 | `reach = float(row.get("radius", 24.0)) + 8.0` |
| 2274 | `scripts/slug.gd:871` | 未定 | 无几何关键字命中 | 120.0, 0.5 | ⛔（按单位判定不适用） | 是 | `in_white_arc = absf(angle_difference(_signature_locked_dir.angle(), to_player.angle())) <= deg_to_rad(float(row.get("arc` |
| 2275 | `scripts/slug.gd:886` | 未定 | 无几何关键字命中 | 1.0, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("melee_hit", 1.0, -8.0)` |
| 2276 | `scripts/slug.gd:899` | 未定 | 无几何关键字命中 | 6.0 | ⛔（按单位判定不适用） | 是 | `hp = minf(hp, float(_cfg.get("mirror_focus_hp", 6.0)))` |
| 2277 | `scripts/slug.gd:926` | 未定 | 无几何关键字命中 | 3.0, 0.0 | ⛔（按单位判定不适用） | 是 | `var healed := minf(float(_cfg.get("repair_heal", 3.0)), maxf(0.0, max_hp - hp))` |
| 2278 | `scripts/slug.gd:928` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if healed > 0.0:` |
| 2279 | `scripts/slug.gd:933` | 未定 | 无几何关键字命中 | 56.0 | ⛔（按单位判定不适用） | 是 | `if to_pool.length() <= float(_cfg.get("repair_range", 56.0)):` |
| 2280 | `scripts/slug.gd:937` | 未定 | 无几何关键字命中 | 0.8 | ⛔（按单位判定不适用） | 是 | `_move_with(to_pool.normalized(), 0.8)` |
| 2281 | `scripts/slug.gd:945` | 未定 | 无几何关键字命中 | 120.0 | ⛔（按单位判定不适用） | 是 | `return dist > float(_cfg.get("hush_range", 120.0))` |
| 2282 | `scripts/slug.gd:960` | 无量纲/数值 | 名含非像素关键字 ANGLE | 6.0, 12, 0.03 | ⛔（按单位判定不适用） | 否 | `var angle := float(i) * TAU / 6.0 + float(_signature_age_frames % 12) * 0.03` |
| 2283 | `scripts/slug.gd:961` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 18.0, 0, -4 | 72.0・0.0・-16.0 | 是 | `var ash_pos := Vector2.from_angle(angle) * 18.0 + Vector2(0, -4)` |
| 2284 | `scripts/slug.gd:962` | 未定 | 无几何关键字命中 | 1.2, 2, 0.6, 0.75, 0.7, 0.6…（共 7 个数） | ⛔（按单位判定不适用） | 是 | `draw_circle(ash_pos, 1.2 + float(i % 2) * 0.6, Color(0.75, 0.7, 0.6, 0.55))` |
| 2285 | `scripts/slug.gd:965` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, -28, 10, -16, 0.78, 0.95…（共 8 个数） | -40.0・-112.0・40.0・-64.0・3.12・3.8 | 是 | `draw_line(Vector2(-10, -28), Vector2(10, -16), Color(0.78, 0.95, 0.62), 2.0)` |
| 2286 | `scripts/slug.gd:966` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 10, -28, -10, -16, 0.78, 0.95…（共 8 个数） | 40.0・-112.0・-40.0・-64.0・3.12・3.8 | 是 | `draw_line(Vector2(10, -28), Vector2(-10, -16), Color(0.78, 0.95, 0.62), 2.0)` |
| 2287 | `scripts/slug.gd:968` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -8, -30, 16, 14, 0.78, 0.95…（共 8 个数） | -32.0・-120.0・64.0・56.0・3.12・3.8 | 是 | `draw_rect(Rect2(Vector2(-8, -30), Vector2(16, 14)), Color(0.78, 0.95, 0.62), false, 2.0)` |
| 2288 | `scripts/slug.gd:971` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, 10, -30, -6, 10, -14…（共 10 个数） | -40.0・40.0・-120.0・-24.0・40.0・-56.0 | 是 | `draw_line(Vector2(-10 + i * 10, -30), Vector2(-6 + i * 10, -14), Color(0.55, 1.05, 0.55), 2.0)` |
| 2289 | `scripts/slug.gd:974` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, -22, 10, -22, 0.72, 0.9…（共 8 个数） | -40.0・-88.0・40.0・-88.0・2.88・3.6 | 是 | `draw_line(Vector2(-10, -22), Vector2(10, -22), Color(0.72, 0.9, 1.25), 2.0)` |
| 2290 | `scripts/slug.gd:975` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -32, 0, -12, 0.72, 0.9…（共 8 个数） | 0.0・-128.0・0.0・-48.0・2.88・3.6 | 是 | `draw_line(Vector2(0, -32), Vector2(0, -12), Color(0.72, 0.9, 1.25), 2.0)` |
| 2291 | `scripts/slug.gd:978` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, 8, -28, 5, -6, 8…（共 12 个数） | -40.0・32.0・-112.0・20.0・-24.0・32.0 | 是 | `draw_line(Vector2(-10 + i * 8, -28 + i * 5), Vector2(-6 + i * 8, -20 + i * 5), Color(0.72, 0.9, 1.25), 1.5)` |
| 2292 | `scripts/slug.gd:981` | 未定 | 无几何关键字命中 | 1.0, 42 | ⛔（按单位判定不适用） | 是 | `var progress := 1.0 - float(_signature_repair_left) / float(_cfg.get("repair_frames", 42))` |
| 2293 | `scripts/slug.gd:982` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -22, 10.0, 0.5, 0.5, 16…（共 10 个数） | 0.0・-88.0・40.0・2.0・2.0・64.0 | 是 | `draw_arc(Vector2(0, -22), 10.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 16, Color(1.0, 0.55, 0.2), 2.0)` |
| 2294 | `scripts/slug.gd:984` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -22, 4.0, 1.0, 0.85, 0.25 | 0.0・-88.0・16.0・4.0・3.4・1.0 | 是 | `draw_circle(Vector2(0, -22), 4.0, Color(1.0, 0.85, 0.25))` |
| 2295 | `scripts/slug.gd:985` | 未定 | 无几何关键字命中 | 0.95, 0.8, 0.95 | ⛔（按单位判定不适用） | 是 | `var mark := Color(0.95, 0.8, 0.95)` |
| 2296 | `scripts/slug.gd:988` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -22, 6.0, 0.0, 12, 1.5 | 0.0・-88.0・24.0・0.0・48.0・6.0 | 是 | `draw_arc(Vector2(0, -22), 6.0, 0.0, TAU, 12, mark, 1.5)` |
| 2297 | `scripts/slug.gd:990` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -28, 6, -22, 0, -16…（共 11 个数） | 0.0・-112.0・24.0・-88.0・0.0・-64.0 | 是 | `draw_polyline(PackedVector2Array([Vector2(0, -28), Vector2(6, -22), Vector2(0, -16), Vector2(-6, -22), Vector2(0, -28)])` |
| 2298 | `scripts/slug.gd:992` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -22, 6.0, 0.4, 0.4, 8…（共 7 个数） | 0.0・-88.0・24.0・1.6・1.6・32.0 | 是 | `draw_arc(Vector2(0, -22), 6.0, 0.4, PI - 0.4, 8, mark, 1.5)` |
| 2299 | `scripts/slug.gd:994` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -6, -28, 6, -16, 1.5 | -24.0・-112.0・24.0・-64.0・6.0 | 是 | `draw_line(Vector2(-6, -28), Vector2(6, -16), mark, 1.5)` |
| 2300 | `scripts/slug.gd:995` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 6, -28, -6, -16, 1.5 | 24.0・-112.0・-24.0・-64.0・6.0 | 是 | `draw_line(Vector2(6, -28), Vector2(-6, -16), mark, 1.5)` |
| 2301 | `scripts/slug.gd:997` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -7, -22, 7, -22, 1.5 | -28.0・-88.0・28.0・-88.0・6.0 | 是 | `draw_line(Vector2(-7, -22), Vector2(7, -22), mark, 1.5)` |
| 2302 | `scripts/slug.gd:998` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -29, 0, -15, 1.5 | 0.0・-116.0・0.0・-60.0・6.0 | 是 | `draw_line(Vector2(0, -29), Vector2(0, -15), mark, 1.5)` |
| 2303 | `scripts/slug.gd:1000` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -6, -28, 12, 12, 1.5 | -24.0・-112.0・48.0・48.0・6.0 | 是 | `draw_rect(Rect2(Vector2(-6, -28), Vector2(12, 12)), mark, false, 1.5)` |
| 2304 | `scripts/slug.gd:1002` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -29, 6, -22, 0, -15…（共 11 个数） | 0.0・-116.0・24.0・-88.0・0.0・-60.0 | 是 | `draw_polyline(PackedVector2Array([Vector2(0, -29), Vector2(6, -22), Vector2(0, -15), Vector2(-6, -22), Vector2(0, -29)])` |
| 2305 | `scripts/slug.gd:1006` | 未定 | 无几何关键字命中 | 200.0 | ⛔（按单位判定不适用） | 是 | `var keep: float = float(_cfg.get("ai_keep", 200.0))` |
| 2306 | `scripts/slug.gd:1008` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `_move_with(dir, 1.0)` |
| 2307 | `scripts/slug.gd:1010` | 未定 | 无几何关键字命中 | 0.45 | ⛔（按单位判定不适用） | 是 | `_move_with(-dir, 0.45)` |
| 2308 | `scripts/slug.gd:1012` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _summon_cd <= 0.0:` |
| 2309 | `scripts/slug.gd:1013` | 未定 | 无几何关键字命中 | 6.5 | ⛔（按单位判定不适用） | 是 | `_summon_cd = float(_cfg.get("ai_cd", 6.5))` |
| 2310 | `scripts/slug.gd:1017` | 未定 | 无几何关键字命中 | 26.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_slug(kid, global_position + Vector2.from_angle(Game.rng.randf() * TAU) * 26.0)` |
| 2311 | `scripts/slug.gd:1018` | 未定 | 无几何关键字命中 | 0.6, -12.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 0.6, -12.0)` |
| 2312 | `scripts/slug.gd:1025` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _shoot_cd <= 0.0:` |
| 2313 | `scripts/slug.gd:1026` | 未定 | 无几何关键字命中 | 3.2 | ⛔（按单位判定不适用） | 是 | `_shoot_cd = 3.2` |
| 2314 | `scripts/slug.gd:1030` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _summon_cd <= 0.0:` |
| 2315 | `scripts/slug.gd:1031` | 未定 | 无几何关键字命中 | 8.0 | ⛔（按单位判定不适用） | 是 | `_summon_cd = 8.0` |
| 2316 | `scripts/slug.gd:1034` | 未定 | 无几何关键字命中 | 42.0 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_slug(kid, global_position + Vector2.from_angle(Game.rng.randf() * TAU) * 42.0)` |
| 2317 | `scripts/slug.gd:1041` | 未定 | 无几何关键字命中 | 8.0, 110.0, 2, 1.0, 0.45, 0.2 | ⛔（按单位判定不适用） | 是 | `Game.main.spawn_enemy_bullet(global_position, dir.rotated(TAU * i / 8.0), 110.0, 2, Color(1.0, 0.45, 0.2))` |
| 2318 | `scripts/slug.gd:1043` | 未定 | 无几何关键字命中 | 4, 0.19 | ⛔（按单位判定不适用） | 是 | `_fire_burst(dir, int(_cfg.get("ai_burst", 4)), float(_cfg.get("ai_spread", 0.19)),` |
| 2319 | `scripts/slug.gd:1044` | 未定 | 无几何关键字命中 | 0.55, 0.7, 1.0 | ⛔（按单位判定不适用） | 是 | `Color(0.55, 0.7, 1.0))` |
| 2320 | `scripts/slug.gd:1046` | 未定 | 无几何关键字命中 | 3, 0.2 | ⛔（按单位判定不适用） | 是 | `_fire_burst(dir, int(_cfg.get("ai_burst", 3)), float(_cfg.get("ai_spread", 0.2)))` |
| 2321 | `scripts/slug.gd:1047` | 未定 | 无几何关键字命中 | 0.5, -8.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("shoot", 0.5, -8.0)` |
| 2322 | `scripts/slug.gd:1050` | 未定 | 无几何关键字命中 | 60.0 | ⛔（按单位判定不适用） | 是 | `func take_damage(amount: float, from_dir: Vector2, crit: bool, knock_in := 60.0) -> void:` |
| 2323 | `scripts/slug.gd:1062` | 未定 | 无几何关键字命中 | 1.4, -6.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("hit", 1.4, -6.0)` |
| 2324 | `scripts/slug.gd:1063` | 未定 | 无几何关键字命中 | 0.7, 1.3, 1.5 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(0.7, 1.3, 1.5)` |
| 2325 | `scripts/slug.gd:1064` | 未定 | 无几何关键字命中 | 0.12 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.12, false, true).timeout.connect(func() -> void:` |
| 2326 | `scripts/slug.gd:1075` | 未定 | 无几何关键字命中 | 0.3 | ⛔（按单位判定不适用） | 是 | `final *= float(_cfg.get("vine_damage_mult", 0.3))` |
| 2327 | `scripts/slug.gd:1077` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `final *= float(_cfg.get("mirror_damage_mult", 0.5))` |
| 2328 | `scripts/slug.gd:1079` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `final *= 1.5` |
| 2329 | `scripts/slug.gd:1081` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var armor := float(_cfg.get("armor", 0.0))` |
| 2330 | `scripts/slug.gd:1086` | 未定 | 无几何关键字命中 | 0.0, -0.35 | ⛔（按单位判定不适用） | 是 | `if armor > 0.0 and from_dir.dot(_face) < -0.35 and not pierce_armor:` |
| 2331 | `scripts/slug.gd:1087` | 未定 | 无几何关键字命中 | 1.0 | ⛔（按单位判定不适用） | 是 | `final *= (1.0 - armor)` |
| 2332 | `scripts/slug.gd:1092` | 未定 | 无几何关键字命中 | 1.1, 1.3, -10.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("hit", Game.fx_rng.randf_range(1.1, 1.3), -10.0)` |
| 2333 | `scripts/slug.gd:1102` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if Game.hitstop_t <= 0.0:` |
| 2334 | `scripts/slug.gd:1104` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `Game.boss_hp_changed.emit(maxf(hp, 0.0), max_hp)` |
| 2335 | `scripts/slug.gd:1108` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.8, 1.0 | ⛔（按单位判定不适用） | 是 | `sprite.scale = Vector2(0.8, 1.0)` |
| 2336 | `scripts/slug.gd:1110` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 1.0, 0.8 | ⛔（按单位判定不适用） | 是 | `sprite.scale = Vector2(1.0, 0.8)` |
| 2337 | `scripts/slug.gd:1111` | 未定 | 无几何关键字命中 | 1.9, 1.25, 1.25 | ⛔（按单位判定不适用） | 是 | `sprite.modulate = Color(1.9, 1.25, 1.25)` |
| 2338 | `scripts/slug.gd:1112` | 未定 | 无几何关键字命中 | 0.08 | ⛔（按单位判定不适用） | 是 | `get_tree().create_timer(0.08, false, true).timeout.connect(func() -> void:` |
| 2339 | `scripts/slug.gd:1116` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if hp <= 0.0:` |
| 2340 | `scripts/slug.gd:1138` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 50, 0, 100, 0, 7.0 | 200.0・0.0・400.0・0.0・28.0 | 是 | `_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(50, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "线段中心命中")` |
| 2341 | `scripts/slug.gd:1139` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 50, 20, 100, 0, 7.0 | 200.0・80.0・400.0・0.0・28.0 | 是 | `_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 20), Vector2.ZERO, Vector2(100, 0), 7.0), "线段外侧不命中")` |
| 2342 | `scripts/slug.gd:1140` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 100, 0, 100, 0, 7.0 | 400.0・0.0・400.0・0.0・28.0 | 是 | `_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(100, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "零长段端点命中")` |
| 2343 | `scripts/slug.gd:1141` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 50, 8, 100, 0, 7.0 | 200.0・32.0・400.0・0.0・28.0 | 是 | `_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 8), Vector2.ZERO, Vector2(100, 0), 7.0), "胶囊边界外侧不命中")` |
| 2344 | `scripts/slug.gd:1185` | 未定 | 无几何关键字命中 | 0.6, 0.55, 0.55 | ⛔（按单位判定不适用） | 是 | `sprite.self_modulate = Color(0.6, 0.55, 0.55)` |
| 2345 | `scripts/slug.gd:1186` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `Game.safe_delay(0.35, self, false, queue_free)` |
| 2346 | `scripts/slug.gd:1201` | 未定 | 无几何关键字命中 | 0.6, 0.55, 0.55 | ⛔（按单位判定不适用） | 是 | `sprite.self_modulate = Color(0.6, 0.55, 0.55)` |
| 2347 | `scripts/slug.gd:1203` | 格数/世界px 混合 | 行含 TILE/ARENA/GRID/CELL・是「格」还是「px」需看乘子 | 2.0 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, float(Data.AFFIXES["volatile"]["death_boom"]), 2.0, false)` |
| 2348 | `scripts/slug.gd:1207` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, 20, 0 | -40.0・80.0・0.0 | 是 | `Game.main.spawn_slug("mini", global_position + Vector2(-10 + i * 20, 0))` |
| 2349 | `scripts/slug.gd:1209` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if is_instance_valid(Game.main.player) and Game.main.player.set_elem and _poison_t > 0.0:` |
| 2350 | `scripts/slug.gd:1210` | 未定 | 无几何关键字命中 | 34.0, 2.0 | ⛔（按单位判定不适用） | 是 | `Game.main.explode(global_position, 34.0, 2.0, false)` |
| 2351 | `scripts/slug.gd:1216` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | -10, 0, 10, 0 | -40.0・0.0・40.0・0.0 | 是 | `for off in [Vector2(-10, 0), Vector2(10, 0)]:` |
| 2352 | `scripts/slug.gd:1218` | 未定 | 无几何关键字命中 | 0.35 | ⛔（按单位判定不适用） | 是 | `Game.safe_delay(0.35, self, false, queue_free)` |
| 2353 | `scripts/toxic_cloud.gd:5` | 世界px（候选） | 名含几何关键字 RADIUS | 42.0 | 168.0 | 否 | `var radius := 42.0` |
| 2354 | `scripts/toxic_cloud.gd:6` | 时间/帧 | 名含时间关键字 LIFE | 5.0 | ⛔（按单位判定不适用） | 否 | `var life := 5.0` |
| 2355 | `scripts/toxic_cloud.gd:7` | 时间/帧 | 名含时间关键字 TICK | 0.8 | ⛔（按单位判定不适用） | 否 | `var tick := 0.8` |
| 2356 | `scripts/toxic_cloud.gd:9` | 无量纲/数值 | 名含非像素关键字 MULT | 0.5 | ⛔（按单位判定不适用） | 否 | `var slow_mult := 0.5` |
| 2357 | `scripts/toxic_cloud.gd:10` | 无量纲/数值 | 名含非像素关键字 DMG | 0.5 | ⛔（按单位判定不适用） | 否 | `var dot_dmg := 0.5` |
| 2358 | `scripts/toxic_cloud.gd:11` | 未定 | 无几何关键字命中 | 0.62, 0.95, 0.45, 0.55 | ⛔（按单位判定不适用） | 是 | `var puff_tint := Color(0.62, 0.95, 0.45, 0.55)` |
| 2359 | `scripts/toxic_cloud.gd:15` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _t := 0.0` |
| 2360 | `scripts/toxic_cloud.gd:16` | 时间/帧 | 名含时间关键字 TICK | 0.0 | ⛔（按单位判定不适用） | 否 | `var _tick_t := 0.0` |
| 2361 | `scripts/toxic_cloud.gd:22` | 未定 | 无几何关键字命中 | 0.45, 0.9, 0.95, 0.5 | ⛔（按单位判定不适用） | 是 | `tint_v := Color(0.45, 0.9, 0.95, 0.5), triggerless_v := false) -> void:` |
| 2362 | `scripts/toxic_cloud.gd:25` | 未定 | 无几何关键字命中 | 0.5 | ⛔（按单位判定不适用） | 是 | `tick = 0.5` |
| 2363 | `scripts/toxic_cloud.gd:38` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 4, 0 | 16.0・0.0 | 是 | `s.texture = Assets.at(Assets.T_BOOM, Rect2(Assets.BOOM_FRAME * 4, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))` |
| 2364 | `scripts/toxic_cloud.gd:39` | 无量纲倍率 | scale 赋值（换代杠杆本身・⛔ 按世界px ×4 处理） | 0.28, 0.28, 0.8, 0.12 | ⛔（按单位判定不适用） | 是 | `s.scale = Vector2(0.28, 0.28) * (0.8 + i * 0.12)` |
| 2365 | `scripts/toxic_cloud.gd:41` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 5.0, 10.0 | 20.0・40.0 | 是 | `s.position = Vector2.from_angle(TAU * i / 5.0) * 10.0` |
| 2366 | `scripts/toxic_cloud.gd:54` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 5.0, 0.9, 10.0, 3.0, 3.0 | 20.0・3.6・40.0・12.0・12.0 | 是 | `s.position = Vector2.from_angle(TAU * i / 5.0 + _t * 0.9) * (10.0 + sin(_t * 3.0 + i) * 3.0)` |
| 2367 | `scripts/toxic_cloud.gd:55` | 未定 | 无几何关键字命中 | 0.55, 1.0, 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `s.modulate.a = 0.55 * clampf(1.0 - _t / life, 0.0, 1.0)` |
| 2368 | `scripts/toxic_cloud.gd:56` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _tick_t <= 0.0:` |
| 2369 | `scripts/toxic_cloud.gd:84` | 未定 | 无几何关键字命中 | 0.2 | ⛔（按单位判定不适用） | 是 | `a.apply_slow(slow_mult, tick + 0.2)` |
| 2370 | `scripts/toxic_cloud.gd:87` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if a.hp <= 0.0:` |
| 2371 | `scripts/trace_rank.gd:46` | UI 文案/数值 | UI 文件 trace_rank.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `return _hit(min(amount, 1.0), "cap")` |
| 2372 | `scripts/trace_rank.gd:52` | UI px | UI 文件 trace_rank.gd・律五⛔覆盖 UI（独立尺度批另议） | 2.0 | ⛔（按单位判定不适用） | 是 | `var halved: float = floor(amount / 2.0)` |
| 2373 | `scripts/trace_rank.gd:53` | UI 文案/数值 | UI 文件 trace_rank.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `return _void("dissipate") if halved <= 0.0 else _hit(halved, "dissipate")` |
| 2374 | `scripts/trace_rank.gd:55` | UI 文案/数值 | UI 文件 trace_rank.gd | 1.0 | ⛔（按单位判定不适用） | 否 | `return _hit(amount, "full") if rank != "甲" else _hit(min(amount, 1.0), "cap")` |
| 2375 | `scripts/trace_rank.gd:64` | UI 文案/数值 | UI 文件 trace_rank.gd | 0.0 | ⛔（按单位判定不适用） | 否 | `return {"ok": false, "amount": 0.0, "feel": feel}` |
| 2376 | `scripts/turret.gd:8` | 未定 | 无几何关键字命中 | 0.55, 0.62, 0.8 | ⛔（按单位判定不适用） | 是 | `Color(0.55, 0.62, 0.8),` |
| 2377 | `scripts/turret.gd:9` | 未定 | 无几何关键字命中 | 0.78, 0.5, 1.0 | ⛔（按单位判定不适用） | 是 | `Color(0.78, 0.5, 1.0),` |
| 2378 | `scripts/turret.gd:10` | 未定 | 无几何关键字命中 | 1.0, 0.82, 0.3 | ⛔（按单位判定不适用） | 是 | `Color(1.0, 0.82, 0.3),` |
| 2379 | `scripts/turret.gd:12` | 无量纲/数值 | 名含非像素关键字 DMG | 0.0, 1.0, 2.0, 3.0, 4.0 | ⛔（按单位判定不适用） | 否 | `const TIER_DMG := [0.0, 1.0, 2.0, 3.0, 4.0]` |
| 2380 | `scripts/turret.gd:13` | 时间/帧 | 名含时间关键字 INTERVAL | 0.0, 1.3, 1.05, 0.85, 0.65 | ⛔（按单位判定不适用） | 否 | `const TIER_INTERVAL := [0.0, 1.3, 1.05, 0.85, 0.65]` |
| 2381 | `scripts/turret.gd:14` | 无量纲/数值 | 名含非像素关键字 TIER | 0.0, 130.0, 140.0, 150.0, 170.0 | ⛔（按单位判定不适用） | 否 | `const TIER_RANGE := [0.0, 130.0, 140.0, 150.0, 170.0]` |
| 2382 | `scripts/turret.gd:19` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.0 | ⛔（按单位判定不适用） | 否 | `var _orbit_angle := 0.0` |
| 2383 | `scripts/turret.gd:20` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `var _fire_cd := 0.0` |
| 2384 | `scripts/turret.gd:21` | 无量纲/数值 | 名含非像素关键字 ANGLE | 0.0 | ⛔（按单位判定不适用） | 否 | `var _unit_angles: Array = [0.0]` |
| 2385 | `scripts/turret.gd:61` | 未定 | 无几何关键字命中 | 1.6 | ⛔（按单位判定不适用） | 是 | `_orbit_angle += 1.6 * delta` |
| 2386 | `scripts/turret.gd:62` | 世界px（候选） | 行含 Vector2/Rect2 构造・单位由所在节点定 | 0, -10 | 0.0・-40.0 | 是 | `var anchor: Vector2 = target.global_position + Vector2(0, -10)` |
| 2387 | `scripts/turret.gd:66` | 世界px（候选） | 行给几何属性赋值 radius/position/offset/size | 22.0 | 88.0 | 是 | `sprites[i].global_position = anchor + Vector2.from_angle(ang) * 22.0` |
| 2388 | `scripts/turret.gd:67` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `sprites[i].flip_h = cos(ang) < 0.0` |
| 2389 | `scripts/turret.gd:70` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if _fire_cd > 0.0:` |
| 2390 | `scripts/turret.gd:81` | 未定 | 无几何关键字命中 | 10.0 | ⛔（按单位判定不适用） | 是 | `_fire(dir.rotated(deg_to_rad(10.0)), from)` |
| 2391 | `scripts/turret.gd:86` | 未定 | 无几何关键字命中 | 8.0, 230.0, 1, 3, 0 | ⛔（按单位判定不适用） | 是 | `from + dir * 8.0, dir, 230.0, TIER_DMG[tier], 1 if tier >= 3 else 0,` |
| 2392 | `scripts/turret.gd:87` | 未定 | 无几何关键字命中 | 0.8, 0, 1.4, 0, 0.0 | ⛔（按单位判定不适用） | 是 | `TIER_COLOR[tier], 0.8, 0, 1.4, 0, 0.0)` |
| 2393 | `scripts/turret.gd:88` | 未定 | 无几何关键字命中 | 1.5, -12.0 | ⛔（按单位判定不适用） | 是 | `Game.sfx("shoot", 1.5, -12.0)` |
| 2394 | `scripts/upgrade_panel.gd:35` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0, 0, 0, 0.55 | ⛔（按单位判定不适用） | 否 | `shade.color = Color(0, 0, 0, 0.55)` |
| 2395 | `scripts/upgrade_panel.gd:68` | UI px | UI 文件 upgrade_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 210, 280 | ⛔（按单位判定不适用） | 是 | `card.custom_minimum_size = Vector2(210, 280)` |
| 2396 | `scripts/upgrade_panel.gd:70` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.12, 0.11, 0.16, 0.97 | ⛔（按单位判定不适用） | 否 | `sb.bg_color = Color(0.12, 0.11, 0.16, 0.97)` |
| 2397 | `scripts/upgrade_panel.gd:71` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.55, 0.35, 0.2 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(0.55, 0.35, 0.2)` |
| 2398 | `scripts/upgrade_panel.gd:83` | UI px | UI 文件 upgrade_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 64, 64 | ⛔（按单位判定不适用） | 是 | `icon.custom_minimum_size = Vector2(64, 64)` |
| 2399 | `scripts/upgrade_panel.gd:92` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 1.0, 0.8, 0.4 | ⛔（按单位判定不适用） | 否 | `name_l.add_theme_color_override("font_color", Color(1.0, 0.8, 0.4))` |
| 2400 | `scripts/upgrade_panel.gd:98` | UI px | UI 文件 upgrade_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 180, 0 | ⛔（按单位判定不适用） | 是 | `desc.custom_minimum_size = Vector2(180, 0)` |
| 2401 | `scripts/upgrade_panel.gd:110` | UI px | UI 文件 upgrade_panel.gd・律五⛔覆盖 UI（独立尺度批另议） | 180, 0 | ⛔（按单位判定不适用） | 是 | `set_hint.custom_minimum_size = Vector2(180, 0)` |
| 2402 | `scripts/upgrade_panel.gd:122` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.7, 0.7, 0.75 | ⛔（按单位判定不适用） | 否 | `hint.add_theme_color_override("font_color", Color(0.7, 0.7, 0.75))` |
| 2403 | `scripts/upgrade_panel.gd:129` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 1.0, 0.75, 0.35 | ⛔（按单位判定不适用） | 否 | `sb.border_color = Color(1.0, 0.75, 0.35))` |
| 2404 | `scripts/upgrade_panel.gd:132` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.55, 0.35, 0.2 | ⛔（按单位判定不适用） | 否 | `else Color(0.55, 0.35, 0.2))` |
| 2405 | `scripts/upgrade_panel.gd:166` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.5 | ⛔（按单位判定不适用） | 否 | `Game.safe_delay(0.5, self, true, func() -> void:` |
| 2406 | `scripts/upgrade_panel.gd:194` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `label.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))` |
| 2407 | `scripts/upgrade_panel.gd:197` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.72, 0.72, 0.78 | ⛔（按单位判定不适用） | 否 | `label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))` |
| 2408 | `scripts/upgrade_panel.gd:223` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.1, 0.06, 0.08 | ⛔（按单位判定不适用） | 否 | `l.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))` |
| 2409 | `scripts/upgrade_panel.gd:247` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 15 | ⛔（按单位判定不适用） | 否 | `const REROLL_COST := 15` |
| 2410 | `scripts/upgrade_panel.gd:266` | UI 文案/数值 | UI 文件 upgrade_panel.gd | 0.6, 0.6, 0.65, 1.0, 0.85, 0.45 | ⛔（按单位判定不适用） | 否 | `Color(0.6, 0.6, 0.65) if _rerolled else Color(1.0, 0.85, 0.45))` |
| 2411 | `scripts/upgrades.gd:31` | 未定 | 无几何关键字命中 | 3, 1.0, 0.55, 0.25 | ⛔（按单位判定不适用） | 是 | `"fire": {"name": "火力", "need": 3, "color": Color(1.0, 0.55, 0.25)},` |
| 2412 | `scripts/upgrades.gd:32` | 未定 | 无几何关键字命中 | 3, 0.55, 0.85, 1.0 | ⛔（按单位判定不适用） | 是 | `"elem": {"name": "元素", "need": 3, "color": Color(0.55, 0.85, 1.0)},` |
| 2413 | `scripts/upgrades.gd:33` | 未定 | 无几何关键字命中 | 3, 0.55, 0.95, 0.6 | ⛔（按单位判定不适用） | 是 | `"surv": {"name": "生存", "need": 3, "color": Color(0.55, 0.95, 0.6)},` |
| 2414 | `scripts/upgrades.gd:38` | 无量纲/数值 | 名含非像素关键字 COL | 0.75, 0.75, 0.78, 0.35, 0.75, 1.0…（共 9 个数） | ⛔（按单位判定不适用） | 否 | `const RARITY_COLOR := {"common": Color(0.75, 0.75, 0.78), "rare": Color(0.35, 0.75, 1.0), "epic": Color(0.85, 0.55, 1.0)` |
| 2415 | `scripts/upgrades.gd:91` | 无量纲/数值 | 名含非像素关键字 MULT | 1.0 | ⛔（按单位判定不适用） | 否 | `var mult := 1.0` |
| 2416 | `scripts/upgrades.gd:94` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `mult = 1.5` |
| 2417 | `scripts/upgrades.gd:96` | 未定 | 无几何关键字命中 | 1.5, 6.0 | ⛔（按单位判定不适用） | 是 | `mult = 1.5 * 6.0` |
| 2418 | `scripts/upgrades.gd:101` | 未定 | 无几何关键字命中 | 0.75, 0.75, 0.78 | ⛔（按单位判定不适用） | 是 | `return RARITY_COLOR.get(p.get("rarity", "common"), Color(0.75, 0.75, 0.78))` |
| 2419 | `scripts/upgrades.gd:113` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `player.bullet_dmg_mult *= 1.3` |
| 2420 | `scripts/upgrades.gd:115` | 未定 | 无几何关键字命中 | 1.18 | ⛔（按单位判定不适用） | 是 | `player.fire_rate_mult *= 1.18` |
| 2421 | `scripts/upgrades.gd:119` | 未定 | 无几何关键字命中 | 1.12 | ⛔（按单位判定不适用） | 是 | `player.speed_base *= 1.12` |
| 2422 | `scripts/upgrades.gd:129` | 未定 | 无几何关键字命中 | 1.5 | ⛔（按单位判定不适用） | 是 | `player.magnet_radius *= 1.5` |
| 2423 | `scripts/upgrades.gd:131` | 未定 | 无几何关键字命中 | 0.15, 0.6 | ⛔（按单位判定不适用） | 是 | `player.crit_chance = minf(player.crit_chance + 0.15, 0.6)` |
| 2424 | `scripts/upgrades.gd:133` | 未定 | 无几何关键字命中 | 1.25 | ⛔（按单位判定不适用） | 是 | `player.bullet_speed_mult *= 1.25` |
| 2425 | `scripts/upgrades.gd:135` | 未定 | 无几何关键字命中 | 0.25, 0.75 | ⛔（按单位判定不适用） | 是 | `player.chain_chance = minf(player.chain_chance + 0.25, 0.75)` |
| 2426 | `scripts/upgrades.gd:137` | 未定 | 无几何关键字命中 | 0.3, 0.9 | ⛔（按单位判定不适用） | 是 | `player.poison_chance = minf(player.poison_chance + 0.3, 0.9)` |
| 2427 | `scripts/upgrades.gd:141` | 未定 | 无几何关键字命中 | 0.15 | ⛔（按单位判定不适用） | 是 | `player.luck += 0.15` |
| 2428 | `scripts/upgrades.gd:142` | 未定 | 无几何关键字命中 | 0.08, 0.75 | ⛔（按单位判定不适用） | 是 | `player.crit_chance = minf(player.crit_chance + 0.08, 0.75)` |
| 2429 | `scripts/upgrades.gd:146` | 未定 | 无几何关键字命中 | 1.1 | ⛔（按单位判定不适用） | 是 | `player.bullet_dmg_mult *= 1.1` |
| 2430 | `scripts/upgrades.gd:203` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `player.fire_rate_mult *= 1.3` |
| 2431 | `scripts/upgrades.gd:206` | 未定 | 无几何关键字命中 | 0.15, 0.9 | ⛔（按单位判定不适用） | 是 | `player.chain_chance = minf(player.chain_chance + 0.15, 0.9)` |
| 2432 | `scripts/upgrades.gd:212` | 未定 | 无几何关键字命中 | 1.3 | ⛔（按单位判定不适用） | 是 | `Game.sfx("powerup", 1.3)` |
| 2433 | `scripts/validate.gd:141` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(e.get("hp", 0)) <= 0.0:` |
| 2434 | `scripts/validate.gd:195` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if not (typeof(reach_value) == TYPE_INT or typeof(reach_value) == TYPE_FLOAT) or float(reach_value) <= 0.0:` |
| 2435 | `scripts/validate.gd:198` | 未定 | 无几何关键字命中 | 0.0, 180.0 | ⛔（按单位判定不适用） | 是 | `if not (typeof(arc_value) == TYPE_INT or typeof(arc_value) == TYPE_FLOAT) or float(arc_value) <= 0.0 or float(arc_value)` |
| 2436 | `scripts/validate.gd:201` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if not (typeof(dmg_value) == TYPE_INT or typeof(dmg_value) == TYPE_FLOAT) or float(dmg_value) <= 0.0:` |
| 2437 | `scripts/validate.gd:210` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(float(row.get("reach", 0.0)), float(source.get("range", 0.0))):` |
| 2438 | `scripts/validate.gd:212` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(float(row.get("arc_deg", 0.0)), float(source.get("arc", 0.0))):` |
| 2439 | `scripts/validate.gd:214` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if not is_equal_approx(float(row.get("dmg", 0.0)), float(source.get("damage", 0.0))):` |
| 2440 | `scripts/validate.gd:248` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if not (typeof(geometry) == TYPE_INT or typeof(geometry) == TYPE_FLOAT) or float(geometry) < 0.0:` |
| 2441 | `scripts/validate.gd:255` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if damage < 0.0 or (damage == 0.0 and not ATTACK_ZERO_DAMAGE_IDS.has(id)):` |
| 2442 | `scripts/validate.gd:258` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if not (typeof(knockback) == TYPE_INT or typeof(knockback) == TYPE_FLOAT) or float(knockback) < 0.0:` |
| 2443 | `scripts/validate.gd:270` | 未定 | 无几何关键字命中 | 0.0, 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if range_value <= 0.0 or width_value <= 0.0 or arc_value != 0.0 or radius_value != 0.0:` |
| 2444 | `scripts/validate.gd:273` | 未定 | 无几何关键字命中 | 0.0, 0.0, 0.0, 360.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if range_value <= 0.0 or width_value <= 0.0 or arc_value <= 0.0 or arc_value > 360.0 or radius_value != 0.0:` |
| 2445 | `scripts/validate.gd:276` | 未定 | 无几何关键字命中 | 0.0, 0.0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if radius_value <= 0.0 or width_value <= 0.0 or range_value != 0.0 or arc_value != 0.0:` |
| 2446 | `scripts/validate.gd:279` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if arc_value != 0.0 or radius_value != 0.0:` |
| 2447 | `scripts/validate.gd:283` | 未定 | 无几何关键字命中 | 0.0, 360.0 | ⛔（按单位判定不适用） | 是 | `if shape != "broken_ring" or not (typeof(gap) == TYPE_INT or typeof(gap) == TYPE_FLOAT) or float(gap) <= 0.0 or float(ga` |
| 2448 | `scripts/validate.gd:296` | 无量纲/数值 | 名含非像素关键字 DAMAGE | 0.0 | ⛔（按单位判定不适用） | 否 | `var damage_sum := 0.0` |
| 2449 | `scripts/validate.gd:390` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(r.get("cd", 0)) <= 0.0:` |
| 2450 | `scripts/validate.gd:410` | 未定 | 无几何关键字命中 | 0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(s.get("cd", 0)) <= 0.0:` |
| 2451 | `scripts/validate.gd:531` | 无量纲/数值 | 名含非像素关键字 HP | 0.0 | ⛔（按单位判定不适用） | 否 | `var prev_hp := 0.0` |
| 2452 | `scripts/validate.gd:532` | 世界px（候选） | 名含几何关键字 SPEED | 0.0 | 0.0 | 否 | `var prev_speed := 0.0` |
| 2453 | `scripts/validate.gd:533` | 无量纲/数值 | 名含非像素关键字 DMG | 0.0 | ⛔（按单位判定不适用） | 否 | `var prev_dmg := 0.0` |
| 2454 | `scripts/validate.gd:544` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if not is_finite(v) or v <= 0.0:` |
| 2455 | `scripts/validate.gd:589` | 世界px（候选） | 名含几何关键字 ARC | 0.0 | 0.0 | 否 | `var arc := float(d.get("arc_deg", 0.0))` |
| 2456 | `scripts/validate.gd:590` | 未定 | 无几何关键字命中 | 0.0, 180.0 | ⛔（按单位判定不适用） | 是 | `if arc <= 0.0 or arc > 180.0:` |
| 2457 | `scripts/validate.gd:593` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(d.get("interval", 0.0)) <= 0.0:` |
| 2458 | `scripts/validate.gd:595` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `String(wid), float(d.get("interval", 0.0))])` |
| 2459 | `scripts/validate.gd:599` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `if float(d.get("reload", 0.0)) <= 0.0:` |
| 2460 | `scripts/validate.gd:601` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `String(wid), float(d.get("reload", 0.0))])` |
| 2461 | `scripts/validate.gd:663` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `if not w.has("dmg") or not w.has("interval") or float(w["interval"]) <= 0.0:` |
| 2462 | `scripts/validate.gd:756` | 未定 | 无几何关键字命中 | 42, 1, 1, -1, -1.0 | ⛔（按单位判定不适用） | 是 | `for bad in ["garbage", 42, {"x": 1}, [1, "x", {"key": "bad", "layers": -1, "time": -1.0}]]:` |
| 2463 | `scripts/validate.gd:765` | 未定 | 无几何关键字命中 | 0, 0, 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `or int(e.get("layers", 0)) < 0 or float(e.get("time", 0.0)) < 0.0:` |
| 2464 | `scripts/validate.gd:1255` | 未定 | 无几何关键字命中 | 0.0 | ⛔（按单位判定不适用） | 是 | `elif float(v) <= 0.0:` |
| 2465 | `scripts/validate.gd:1289` | 未定 | 无几何关键字命中 | 120.0 | ⛔（按单位判定不适用） | 是 | `stats["time"] = 120.0` |
| 2466 | `scripts/validate.gd:1391` | 无量纲/数值 | 名含非像素关键字 COST | 2 | ⛔（按单位判定不适用） | 否 | `const LING_COST_MIN := 2` |
| 2467 | `scripts/validate.gd:1392` | 无量纲/数值 | 名含非像素关键字 COST | 14 | ⛔（按单位判定不适用） | 否 | `const LING_COST_MAX := 14` |
| 2468 | `scripts/weapons.gd:51` | 未定 | 无几何关键字命中 | 1.0, 0.30, 1, 4.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.0, "interval": 0.30, "count": 1, "spread": 4.0,` |
| 2469 | `scripts/weapons.gd:52` | 未定 | 无几何关键字命中 | 250.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 250.0, "pierce": 0,` |
| 2470 | `scripts/weapons.gd:53` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2471 | `scripts/weapons.gd:54` | 未定 | 无几何关键字命中 | 1.0, 0.62, 0.25 | ⛔（按单位判定不适用） | 是 | `"tint": Color(1.0, 0.62, 0.25), "icon": "wpn_zhushan",` |
| 2472 | `scripts/weapons.gd:60` | 未定 | 无几何关键字命中 | 0.7, 0.72, 5, 22.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.7, "interval": 0.72, "count": 5, "spread": 22.0,` |
| 2473 | `scripts/weapons.gd:61` | 未定 | 无几何关键字命中 | 225.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 225.0, "pierce": 0,` |
| 2474 | `scripts/weapons.gd:62` | 未定 | 无几何关键字命中 | 0.40, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.40, "explosive": 0.0,` |
| 2475 | `scripts/weapons.gd:63` | 未定 | 无几何关键字命中 | 1.0, 0.82, 0.5 | ⛔（按单位判定不适用） | 是 | `"tint": Color(1.0, 0.82, 0.5), "icon": "wpn_liechi",` |
| 2476 | `scripts/weapons.gd:69` | 未定 | 无几何关键字命中 | 3.5, 0.9, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 3.5, "interval": 0.9, "count": 1, "spread": 0.0,` |
| 2477 | `scripts/weapons.gd:70` | 未定 | 无几何关键字命中 | 430.0, 3 | ⛔（按单位判定不适用） | 是 | `"speed": 430.0, "pierce": 3,` |
| 2478 | `scripts/weapons.gd:71` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2479 | `scripts/weapons.gd:72` | 未定 | 无几何关键字命中 | 0.5, 0.9, 1.0 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.5, 0.9, 1.0), "icon": "wpn_guanglei",` |
| 2480 | `scripts/weapons.gd:78` | 未定 | 无几何关键字命中 | 1.6, 0.85, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.6, "interval": 0.85, "count": 1, "spread": 2.0,` |
| 2481 | `scripts/weapons.gd:79` | 未定 | 无几何关键字命中 | 180.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 180.0, "pierce": 0,` |
| 2482 | `scripts/weapons.gd:80` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 1.0,` |
| 2483 | `scripts/weapons.gd:81` | 未定 | 无几何关键字命中 | 0.6, 1.0, 0.55 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.6, 1.0, 0.55), "icon": "wpn_fushe",` |
| 2484 | `scripts/weapons.gd:88` | 未定 | 无几何关键字命中 | 0.8, 0.16, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.8, "interval": 0.16, "count": 1, "spread": 0.0,` |
| 2485 | `scripts/weapons.gd:89` | 未定 | 无几何关键字命中 | 300.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 300.0, "pierce": 0,` |
| 2486 | `scripts/weapons.gd:90` | 未定 | 无几何关键字命中 | 1.6, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 1.6, "explosive": 0.0,` |
| 2487 | `scripts/weapons.gd:91` | 未定 | 无几何关键字命中 | 0.70, 1.0, 0.55 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.70, 1.0, 0.55), "icon": "wpn_swarm",` |
| 2488 | `scripts/weapons.gd:98` | 未定 | 无几何关键字命中 | 0.6, 0.45, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.6, "interval": 0.45, "count": 1, "spread": 0.0,` |
| 2489 | `scripts/weapons.gd:99` | 未定 | 无几何关键字命中 | 260.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 260.0, "pierce": 0,` |
| 2490 | `scripts/weapons.gd:100` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2491 | `scripts/weapons.gd:101` | 未定 | 无几何关键字命中 | 0.50, 0.80, 1.0 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.50, 0.80, 1.0), "icon": "wpn_arc",` |
| 2492 | `scripts/weapons.gd:108` | 未定 | 无几何关键字命中 | 1.6, 0.85, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.6, "interval": 0.85, "count": 1, "spread": 2.0,` |
| 2493 | `scripts/weapons.gd:109` | 未定 | 无几何关键字命中 | 180.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 180.0, "pierce": 0,` |
| 2494 | `scripts/weapons.gd:110` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 1.0,` |
| 2495 | `scripts/weapons.gd:111` | 未定 | 无几何关键字命中 | 1.0, 0.75, 0.35 | ⛔（按单位判定不适用） | 是 | `"tint": Color(1.0, 0.75, 0.35), "icon": "wpn_fushe",` |
| 2496 | `scripts/weapons.gd:125` | 未定 | 无几何关键字命中 | 5.0, 1.10, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 5.0, "interval": 1.10, "count": 1, "spread": 0.0,` |
| 2497 | `scripts/weapons.gd:126` | 未定 | 无几何关键字命中 | 400.0, 4 | ⛔（按单位判定不适用） | 是 | `"speed": 400.0, "pierce": 4,` |
| 2498 | `scripts/weapons.gd:127` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2499 | `scripts/weapons.gd:128` | 未定 | 无几何关键字命中 | 0.62, 0.86, 1.0 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.62, 0.86, 1.0), "icon": "wpn_bw_latch",` |
| 2500 | `scripts/weapons.gd:134` | 未定 | 无几何关键字命中 | 1.0, 1.00, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.0, "interval": 1.00, "count": 1, "spread": 0.0,` |
| 2501 | `scripts/weapons.gd:135` | 未定 | 无几何关键字命中 | 300.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 300.0, "pierce": 0,` |
| 2502 | `scripts/weapons.gd:136` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2503 | `scripts/weapons.gd:137` | 未定 | 无几何关键字命中 | 0.72, 0.92, 1.0 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.72, 0.92, 1.0), "icon": "wpn_bw_seam",` |
| 2504 | `scripts/weapons.gd:144` | 未定 | 无几何关键字命中 | 1.5, 2.40, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.5, "interval": 2.40, "count": 1, "spread": 2.0,` |
| 2505 | `scripts/weapons.gd:145` | 未定 | 无几何关键字命中 | 190.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 190.0, "pierce": 0,` |
| 2506 | `scripts/weapons.gd:146` | 未定 | 无几何关键字命中 | 0.0, 1.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 1.0,` |
| 2507 | `scripts/weapons.gd:147` | 未定 | 无几何关键字命中 | 0.90, 0.70, 0.40 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.90, 0.70, 0.40), "icon": "wpn_bw_hammer",` |
| 2508 | `scripts/weapons.gd:153` | 未定 | 无几何关键字命中 | 0.35, 0.62, 6, 14.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.35, "interval": 0.62, "count": 6, "spread": 14.0,` |
| 2509 | `scripts/weapons.gd:154` | 未定 | 无几何关键字命中 | 240.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 240.0, "pierce": 0,` |
| 2510 | `scripts/weapons.gd:155` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2511 | `scripts/weapons.gd:156` | 未定 | 无几何关键字命中 | 0.66, 0.88, 0.98 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.66, 0.88, 0.98), "icon": "wpn_bw_ring",` |
| 2512 | `scripts/weapons.gd:162` | 未定 | 无几何关键字命中 | 0.50, 0.80, 1, 3.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.50, "interval": 0.80, "count": 1, "spread": 3.0,` |
| 2513 | `scripts/weapons.gd:163` | 未定 | 无几何关键字命中 | 320.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 320.0, "pierce": 0,` |
| 2514 | `scripts/weapons.gd:164` | 未定 | 无几何关键字命中 | 0.18, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.18, "explosive": 0.0,` |
| 2515 | `scripts/weapons.gd:165` | 未定 | 无几何关键字命中 | 0.58, 0.62, 0.70 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.58, 0.62, 0.70), "icon": "wpn_bw_quiet",` |
| 2516 | `scripts/weapons.gd:171` | 未定 | 无几何关键字命中 | 0.55, 0.35, 1, 3.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.55, "interval": 0.35, "count": 1, "spread": 3.0,` |
| 2517 | `scripts/weapons.gd:172` | 未定 | 无几何关键字命中 | 280.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 280.0, "pierce": 0,` |
| 2518 | `scripts/weapons.gd:173` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2519 | `scripts/weapons.gd:174` | 未定 | 无几何关键字命中 | 1.0, 0.66, 0.36 | ⛔（按单位判定不适用） | 是 | `"tint": Color(1.0, 0.66, 0.36), "icon": "wpn_bw_tide",` |
| 2520 | `scripts/weapons.gd:180` | 未定 | 无几何关键字命中 | 2.0, 1.40, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 2.0, "interval": 1.40, "count": 1, "spread": 2.0,` |
| 2521 | `scripts/weapons.gd:181` | 未定 | 无几何关键字命中 | 210.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 210.0, "pierce": 0,` |
| 2522 | `scripts/weapons.gd:182` | 未定 | 无几何关键字命中 | 0.0, 1.2 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 1.2,` |
| 2523 | `scripts/weapons.gd:183` | 未定 | 无几何关键字命中 | 1.0, 0.55, 0.25 | ⛔（按单位判定不适用） | 是 | `"tint": Color(1.0, 0.55, 0.25), "icon": "wpn_bw_fang",` |
| 2524 | `scripts/weapons.gd:189` | 未定 | 无几何关键字命中 | 0.90, 1.10, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.90, "interval": 1.10, "count": 1, "spread": 2.0,` |
| 2525 | `scripts/weapons.gd:190` | 未定 | 无几何关键字命中 | 300.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 300.0, "pierce": 0,` |
| 2526 | `scripts/weapons.gd:191` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2527 | `scripts/weapons.gd:192` | 未定 | 无几何关键字命中 | 0.94, 0.72, 0.44 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.94, 0.72, 0.44), "icon": "wpn_bw_slack",` |
| 2528 | `scripts/weapons.gd:198` | 未定 | 无几何关键字命中 | 0.70, 0.85, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.70, "interval": 0.85, "count": 1, "spread": 2.0,` |
| 2529 | `scripts/weapons.gd:199` | 未定 | 无几何关键字命中 | 190.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 190.0, "pierce": 0,` |
| 2530 | `scripts/weapons.gd:200` | 未定 | 无几何关键字命中 | 0.0, 0.8 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.8,` |
| 2531 | `scripts/weapons.gd:201` | 未定 | 无几何关键字命中 | 0.86, 0.52, 0.30 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.86, 0.52, 0.30), "icon": "wpn_bw_rake",` |
| 2532 | `scripts/weapons.gd:208` | 未定 | 无几何关键字命中 | 0.85, 1.00, 1, 1.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.85, "interval": 1.00, "count": 1, "spread": 1.0,` |
| 2533 | `scripts/weapons.gd:209` | 未定 | 无几何关键字命中 | 260.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 260.0, "pierce": 0,` |
| 2534 | `scripts/weapons.gd:210` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2535 | `scripts/weapons.gd:211` | 未定 | 无几何关键字命中 | 1.0, 0.38, 0.30 | ⛔（按单位判定不适用） | 是 | `"tint": Color(1.0, 0.38, 0.30), "icon": "wpn_bw_dial",` |
| 2536 | `scripts/weapons.gd:217` | 未定 | 无几何关键字命中 | 4.5, 1.30, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 4.5, "interval": 1.30, "count": 1, "spread": 0.0,` |
| 2537 | `scripts/weapons.gd:218` | 未定 | 无几何关键字命中 | 360.0, 1 | ⛔（按单位判定不适用） | 是 | `"speed": 360.0, "pierce": 1,` |
| 2538 | `scripts/weapons.gd:219` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2539 | `scripts/weapons.gd:220` | 未定 | 无几何关键字命中 | 0.48, 0.52, 0.66 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.48, 0.52, 0.66), "icon": "wpn_bw_ledger",` |
| 2540 | `scripts/weapons.gd:226` | 未定 | 无几何关键字命中 | 0.90, 0.90, 3, 10.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.90, "interval": 0.90, "count": 3, "spread": 10.0,` |
| 2541 | `scripts/weapons.gd:227` | 未定 | 无几何关键字命中 | 260.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 260.0, "pierce": 0,` |
| 2542 | `scripts/weapons.gd:228` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2543 | `scripts/weapons.gd:229` | 未定 | 无几何关键字命中 | 0.56, 0.60, 0.72 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.56, 0.60, 0.72), "icon": "wpn_bw_beat",` |
| 2544 | `scripts/weapons.gd:235` | 未定 | 无几何关键字命中 | 0.60, 0.90, 1, 4.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.60, "interval": 0.90, "count": 1, "spread": 4.0,` |
| 2545 | `scripts/weapons.gd:236` | 未定 | 无几何关键字命中 | 180.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 180.0, "pierce": 0,` |
| 2546 | `scripts/weapons.gd:237` | 未定 | 无几何关键字命中 | 0.30, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.30, "explosive": 0.0,` |
| 2547 | `scripts/weapons.gd:238` | 未定 | 无几何关键字命中 | 0.42, 0.44, 0.48 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.42, 0.44, 0.48), "icon": "wpn_bw_silt",` |
| 2548 | `scripts/weapons.gd:244` | 未定 | 无几何关键字命中 | 0.65, 1.00, 1, 0.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.65, "interval": 1.00, "count": 1, "spread": 0.0,` |
| 2549 | `scripts/weapons.gd:245` | 未定 | 无几何关键字命中 | 420.0, 2 | ⛔（按单位判定不适用） | 是 | `"speed": 420.0, "pierce": 2,` |
| 2550 | `scripts/weapons.gd:246` | 未定 | 无几何关键字命中 | 0.0, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.0, "explosive": 0.0,` |
| 2551 | `scripts/weapons.gd:247` | 未定 | 无几何关键字命中 | 0.74, 0.68, 0.50 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.74, 0.68, 0.50), "icon": "wpn_bw_key",` |
| 2552 | `scripts/weapons.gd:263` | 未定 | 无几何关键字命中 | 1.80, 0.55, 46, 110 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.80, "interval": 0.55, "reach": 46, "arc_deg": 110,` |
| 2553 | `scripts/weapons.gd:264` | 未定 | 无几何关键字命中 | 4, 0.9 | ⛔（按单位判定不适用） | 是 | `"mag": 4, "reload": 0.9,` |
| 2554 | `scripts/weapons.gd:265` | 未定 | 无几何关键字命中 | 0.98, 0.70, 0.40 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.98, 0.70, 0.40), "icon": "wpn_ml_cleaver",` |
| 2555 | `scripts/weapons.gd:271` | 未定 | 无几何关键字命中 | 0.65, 0.26, 34, 60 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.65, "interval": 0.26, "reach": 34, "arc_deg": 60,` |
| 2556 | `scripts/weapons.gd:272` | 未定 | 无几何关键字命中 | 7, 0.8 | ⛔（按单位判定不适用） | 是 | `"mag": 7, "reload": 0.8,` |
| 2557 | `scripts/weapons.gd:273` | 未定 | 无几何关键字命中 | 0.72, 0.86, 0.92 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.72, 0.86, 0.92), "icon": "wpn_ml_needle",` |
| 2558 | `scripts/weapons.gd:279` | 未定 | 无几何关键字命中 | 2.40, 0.72, 78, 42 | ⛔（按单位判定不适用） | 是 | `"dmg": 2.40, "interval": 0.72, "reach": 78, "arc_deg": 42,` |
| 2559 | `scripts/weapons.gd:280` | 未定 | 无几何关键字命中 | 3, 1.1 | ⛔（按单位判定不适用） | 是 | `"mag": 3, "reload": 1.1,` |
| 2560 | `scripts/weapons.gd:281` | 未定 | 无几何关键字命中 | 0.86, 0.62, 0.34 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.86, 0.62, 0.34), "icon": "wpn_sp_thorn",` |
| 2561 | `scripts/weapons.gd:287` | 未定 | 无几何关键字命中 | 1.20, 0.90, 34, 150 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.20, "interval": 0.90, "reach": 34, "arc_deg": 150,` |
| 2562 | `scripts/weapons.gd:288` | 未定 | 无几何关键字命中 | 3, 1.3 | ⛔（按单位判定不适用） | 是 | `"mag": 3, "reload": 1.3,` |
| 2563 | `scripts/weapons.gd:289` | 未定 | 无几何关键字命中 | 0.62, 0.66, 0.74 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.62, 0.66, 0.74), "icon": "wpn_sh_bulwark",` |
| 2564 | `scripts/weapons.gd:297` | 未定 | 无几何关键字命中 | 2.20, 0.90, 1, 3.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 2.20, "interval": 0.90, "count": 1, "spread": 3.0,` |
| 2565 | `scripts/weapons.gd:298` | 未定 | 无几何关键字命中 | 150.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 150.0, "pierce": 0,` |
| 2566 | `scripts/weapons.gd:299` | 未定 | 无几何关键字命中 | 0.55, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 0.55, "explosive": 0.0,` |
| 2567 | `scripts/weapons.gd:300` | 未定 | 无几何关键字命中 | 0.80, 0.74, 0.58 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.80, 0.74, 0.58), "icon": "wpn_th_kunai",` |
| 2568 | `scripts/weapons.gd:306` | 未定 | 无几何关键字命中 | 0.45, 0.90, 2, 6.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 0.45, "interval": 0.90, "count": 2, "spread": 6.0,` |
| 2569 | `scripts/weapons.gd:307` | 未定 | 无几何关键字命中 | 210.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 210.0, "pierce": 0,` |
| 2570 | `scripts/weapons.gd:308` | 未定 | 无几何关键字命中 | 1.40, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 1.40, "explosive": 0.0,` |
| 2571 | `scripts/weapons.gd:310` | 未定 | 无几何关键字命中 | 0.66, 0.78, 1.00 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.66, 0.78, 1.00), "icon": "wpn_wd_whisper",` |
| 2572 | `scripts/weapons.gd:317` | 未定 | 无几何关键字命中 | 1.95, 0.585, 44, 96 | ⛔（按单位判定不适用） | 是 | `"dmg": 1.95, "interval": 0.585, "reach": 44, "arc_deg": 96,` |
| 2573 | `scripts/weapons.gd:318` | 未定 | 无几何关键字命中 | 4, 0.95 | ⛔（按单位判定不适用） | 是 | `"mag": 4, "reload": 0.95,` |
| 2574 | `scripts/weapons.gd:319` | 未定 | 无几何关键字命中 | 55.0, 0.5, 1.0 | ⛔（按单位判定不适用） | 是 | `"knock": 55.0, "slow_on_hit": {"mult": 0.5, "dur": 1.0},` |
| 2575 | `scripts/weapons.gd:320` | 未定 | 无几何关键字命中 | 0.66, 0.84, 0.94 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.66, 0.84, 0.94), "icon": "wpn_ml_cleaver",` |
| 2576 | `scripts/weapons.gd:326` | 未定 | 无几何关键字命中 | 2.60, 0.78, 1, 2.0 | ⛔（按单位判定不适用） | 是 | `"dmg": 2.60, "interval": 0.78, "count": 1, "spread": 2.0,` |
| 2577 | `scripts/weapons.gd:327` | 未定 | 无几何关键字命中 | 190.0, 0 | ⛔（按单位判定不适用） | 是 | `"speed": 190.0, "pierce": 0,` |
| 2578 | `scripts/weapons.gd:328` | 未定 | 无几何关键字命中 | 1.10, 0.0 | ⛔（按单位判定不适用） | 是 | `"life": 1.10, "explosive": 0.0,` |
| 2579 | `scripts/weapons.gd:330` | 未定 | 无几何关键字命中 | 3, 42.0, 0.6 | ⛔（按单位判定不适用） | 是 | `"phase_boom": {"n": 3, "radius": 42.0, "mult": 0.6},` |
| 2580 | `scripts/weapons.gd:332` | 未定 | 无几何关键字命中 | 0.95, 0.55, 0.30 | ⛔（按单位判定不适用） | 是 | `"tint": Color(0.95, 0.55, 0.30), "icon": "wpn_fushe",` |

## 计数与否定句

- 单位 `未定` ＝ 1741 行
- 单位 `世界px（候选）` ＝ 276 行
- 单位 `UI 文案/数值` ＝ 232 行
- 单位 `无量纲/数值` ＝ 112 行
- 单位 `UI px` ＝ 91 行
- 单位 `无量纲倍率` ＝ 59 行
- 单位 `时间/帧` ＝ 29 行
- 单位 `图集texel坐标` ＝ 25 行
- 单位 `格数/世界px 混合` ＝ 15 行
- 世界 px 候选合计 276 行・其中需人判=是 237 条・=否 39 条
- 本表由机生成・⛔ 手工增删行・修订请另立 v2（同 I-17/I-18 采的「另立并存」纪律）
