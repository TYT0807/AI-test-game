class_name PrismWarden
extends CharacterBody2D
## Sprint 11 B：主题相位 Boss「棱镜守望者 / Shiftwarden」
## 规格见 production/sprint-11/SPR11_B主题相位Boss_细化规格.md。
## 状态机 INTRO→ACTIVE→PHASE_2→PHASE_3→DYING；三阶段主题 = 纯函数（floor mod 8，零 rng）；
## 签名脉冲复用 F4 既有实体/机制（Boss 只作触发源，单一真相源）；
## 全部计时 Game.FIXED_DT（E6）；阶段增援路由既有 Game.rng 流 + 既有 squad 生成路径
## （Boss 战 rng 消耗已登记，E1 基线随本批重定）。

const BOSS_SKILL_INTERVAL := 3.0
const INTRO_DUR := 1.6
const SHIELD_RADIUS := 64.0
const DYING_DUR := 1.2
const CORE_EXPOSURE_FRAMES := 60
const BREAK_THRESHOLD := 3
const ToxicCloudScript := preload("res://scripts/toxic_cloud.gd")
## SPR55 T041：三只 codex 的 core 贴图单一取数口（与 `Data.BOSS_PHASE_GRAMMARS`／`BOSS_CORE_TINTED` 同形制；键集＝`Data.CODEX_BOSS_NAMES` 三键）
const CORE_TEXTURES := {
	"prism_warden": "boss_prism_core",
	"pyrothalassian": "boss_pyro_core",
	"third_boss": "boss_third_core",
}
## SPR56 T045：三只 codex 的 shard 贴图单一取数口（与 `CORE_TEXTURES` 同形制・键集同＝`Data.CODEX_BOSS_NAMES` 三键）；death_shard 不入本表（另件＝下面 `DEATH_TEXTURES`・SPR58 T056 起按 codex 分套・⛔ 再当「全 codex 共用件」读）
const SHARD_TEXTURES := {
	"prism_warden": "boss_prism_shard",
	"pyrothalassian": "boss_pyro_shard",
	"third_boss": "boss_third_shard",
}
## SPR58 T056：三只 codex 的 death_shard 贴图单一取数口（与 `CORE_TEXTURES`／`SHARD_TEXTURES` 同形制・键集同＝`Data.CODEX_BOSS_NAMES` 三键）；此前 `_die()` 写死 prism 一枚 ⇒ 三只同贴一张，现按 codex 分套
const DEATH_TEXTURES := {
	"prism_warden": "boss_prism_death_shard",
	"pyrothalassian": "boss_pyro_death_shard",
	"third_boss": "boss_third_death_shard",
}
## 脉冲间隔参数化（C/boss2 覆写为更密节奏）；名字供 DUMP/结算区分
var skill_interval := 3.0
var boss_name := "棱镜守望者"

enum St { INTRO, ACTIVE, PHASE_2, PHASE_3, DYING, SHIFT_1, SHIFT_2 }

var st: int = St.INTRO
var max_hp := 320.0
var hp := 320.0
var dmg := 2
var xp_value := 40
var score_value := 2000
var variant := "warden"
# Sprint 14 A：图鉴专用 id（不占 variant——boss2 的 variant="boss" 承载词缀必掉/宝箱/震屏
# 三条既有掉落契约，严禁改动；本字段只服务图鉴登记，boss2.setup 覆写为 "pyrothalassian"）
var codex_id := "prism_warden"
var dead := false
var speed := 42.0

var _floor_num := 1
var _phase_rules: Array = []     # 三阶段 rule（纯函数推导，零 rng）
var _phase_tints: Array = []     # 三阶段主题 tint（碎片颜色数据驱动）
var _reinforced := [false, false, false]
## SPR55：`_reinforced[k]` 的「真发过几次」计数（V16 `reinforce_once` 的可观测面；零行为改动）
var _reinforce_fired := [0, 0, 0]

# E6 计时（全部 Game.FIXED_DT 累加，规格 §六）
var boss_cd_accum := 0.0
var phase_t := 0.0
var phase_dot_accum := 0.0
var _strafe_t := 0.0
var _strafe_dir := Vector2.ZERO
var _dying_t := 0.0
var _intro_shards_angle := 0.0
var _core_exposure_frames_left := 0
var _effective_break_count := 0
var pending_phase := -1
var action_state := "IDLE"
var shift_frames_left := 0
var shift_stage := ""
var current_attack_id := ""
var current_attack_token := ""
var sequence_index := 0
var declaration_queue: Array = []
var declaration_preview_frames := 0
var stage_rule_signature := ""
var _warden_phase_index := 0
var _warden_action_frames_left := 0
var _warden_action_total_frames := 0
var _warden_sequence_cooldown := 0
var _warden_authored_payloads: Array = []
var _warden_tell_token := ""
var _warden_preview_token := ""
var _warden_locked_direction := Vector2.RIGHT
var _warden_target_hit := false
var _warden_last_attack_hits := 0
var _warden_space_state := ""
var _warden_combo_index := 0
var _warden_combo_failed := false
var _warden_combo_results: Array = []
var _warden_segment_id := ""
var _warden_segment_hit := false
var _warden_segment_parried := false
var _warden_in_combo := false
## SPR55：combo 父行 id（原写死 `w3_verdict`；三只各自的 combo 本体走同一取数口）
var _warden_combo_parent_id := ""

var core: Sprite2D
var shards: Array = []
var _hit_cd := 0.0
var _hit_flash := 0.0
# Sprint 19 收口批·范围外缺陷修复：PrismWarden 从未定义 apply_slow——慢速弹（bullet.gd:124）
# 与友方云（toxic_cloud.gd:80）打到 Boss 时每 tick 报错且减速静默失效（既有缺陷，本轮全量回归
# 因 boon 派生词缀落在减速类而显形）。镜像 Slug.apply_slow 语义，计时走 _tick 的 FIXED_DT（E6）。
var _slow_mult := 1.0
var _slow_t := 0.0


## 三阶段主题纯函数（零 rng）：k=0/1/2 → FLOOR_THEMES 键（4–11）
static func phase_theme_index(floor_num: int, k: int) -> int:
	return 4 + (((floor_num - 4) + k) % 8)


func setup(floor_num: int) -> void:
	_floor_num = floor_num
	_phase_rules = []
	_phase_tints = []
	for k in 3:
		var key := phase_theme_index(floor_num, k)
		_phase_rules.append(String(Data.FLOOR_THEMES[key]["rule"]))
		_phase_tints.append(Data.FLOOR_THEMES[key]["tint"])
	# Boss 血量随层数成长（11 层首遇 ≈ 422）。Sprint 21 收口批：折入深渊档乘子
	# （只接 abyss_hp_mult——enemy_hp_mult 是普通敌人缩放，接进来会动 E1 基线，红线不接）
	max_hp = 320.0 * (1.0 + (floor_num - 4) * 0.12) * Game.main.abyss_hp_mult
	hp = max_hp


func _ready() -> void:
	if _phase_rules.is_empty():
		setup(Game.floor_num)
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	collision_layer = 4
	collision_mask = 1
	add_to_group("enemies")
	add_to_group("boss")

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 16.0
	shape.shape = circle
	add_child(shape)

	core = Sprite2D.new()
	core.texture = Assets.g(CORE_TEXTURES[codex_id])
	add_child(core)
	# 三枚绕转碎片：颜色 = 各阶段主题 tint（k=0/1/2，数据驱动禁硬编码）
	for k in 3:
		var s := Sprite2D.new()
		s.texture = Assets.g(SHARD_TEXTURES[codex_id])
		s.modulate = _phase_tints[k]
		s.position = Vector2.from_angle(TAU * float(k) / 3.0) * 34.0
		add_child(s)
		shards.append(s)

	scale = Vector2(2, 2)
	Game.boss_hp_changed.emit(hp, max_hp)
	# SPR55：相位播报第一次（k=0）＝入场当场发；k≥1 那两次在 `_enter_phase` 发 ⇒ 每场恰 3 次
	Game.boss_phase_changed.emit(boss_name, 0, String(_grammar()["phases"]["ACTIVE"]["phase_name"]))
	Game.sfx("boss_intro", 1.0, -2.0)
	if OS.get_environment("SMOKE_BOSS") != "":
		print("[SMOKE-BOSS] warden spawn floor=%d rules=%s tints_ok=%s thresholds=66/33" % [
			_floor_num, str(_phase_rules), str(_phase_tints.all(func(c: Color) -> bool: return c is Color))])


func _physics_process(_delta: float) -> void:
	# E6：Boss 全部计时按固定步推进（规格 §〇/§六）
	_tick(Game.FIXED_DT)
	move_and_slide()
	if _core_exposure_frames_left <= 0:
		_intro_shards_angle += 1.5 * Game.FIXED_DT
		for k in shards.size():
			var s: Sprite2D = shards[k]
			s.position = Vector2.from_angle(_intro_shards_angle + TAU * float(k) / 3.0) * 34.0


func _tick(dt: float) -> void:
	if _core_exposure_frames_left > 0:
		_core_exposure_frames_left = maxi(0, _core_exposure_frames_left - 1)
		if _core_exposure_frames_left == 0 and core != null:
			core.modulate = _core_base()
	phase_t += dt
	_hit_cd = maxf(0.0, _hit_cd - dt)
	_slow_t = maxf(0.0, _slow_t - dt)
	if _slow_t <= 0.0:
		_slow_mult = 1.0
	if _hit_flash > 0.0:
		_hit_flash = maxf(0.0, _hit_flash - dt)
		if _hit_flash <= 0.0 and core != null:
			core.modulate = _core_base()
	if _core_exposure_frames_left > 0 and core != null:
		core.modulate = Color(1.2, 1.8, 2.2)
	# SPR55：三只同走 authored 相位机——原 `codex_id == "prism_warden"` 分岔闸与 generic 支（阈值即切）停用
	match st:
		St.INTRO:
			velocity = Vector2.ZERO
			if phase_t >= INTRO_DUR:
				_enter_phase(0)
		St.SHIFT_1, St.SHIFT_2:
			velocity = Vector2.ZERO
			_tick_shift()
		St.ACTIVE, St.PHASE_2, St.PHASE_3:
			_tick_warden(dt)
		St.DYING:
			velocity = Vector2.ZERO


func _tick_warden(dt: float) -> void:
	var player: Node2D = Game.main.player
	if player == null or not is_instance_valid(player) or not Game.playing:
		velocity = Vector2.ZERO
		return
	if _core_exposure_frames_left > 0:
		velocity = Vector2.ZERO
		return
	var to_player := player.global_position - global_position
	var dist := to_player.length()
	var dir := to_player.normalized()
	_strafe_t -= dt
	if _strafe_t <= 0.0:
		_strafe_t = 2.5
		_strafe_dir = Vector2.from_angle(Game.rng.randf() * TAU)
	velocity = (dir + _strafe_dir * 0.45).normalized() * speed * _slow_mult
	_tick_warden_action()
	if action_state in ["IDLE", "RECOVERY"] and _hit_cd <= 0.0 and dist < 22.0 and not player.dead:
		player.take_damage_from(dmg, self, "contact")
		_hit_cd = 0.8
	_check_warden_phase_threshold()


func _tick_warden_action() -> void:
	match action_state:
		"WINDUP":
			_warden_action_frames_left -= 1
			if _warden_tell_token != "":
				Game.main._advance_attack_tell_from_windup(_warden_tell_token, 1)
			if _warden_action_frames_left <= 0:
				action_state = "ACTIVE"
				_warden_action_frames_left = int(_warden_current_row()["active_frames"])
				_warden_on_active_start()
		"ACTIVE":
			if not _warden_combo_failed:
				_warden_on_active_tick()
			if _warden_tell_token != "":
				Game.main._advance_attack_tell_active(_warden_tell_token, 1)
			_warden_action_frames_left -= 1
			if _warden_action_frames_left <= 0:
				_warden_end_tell()
				action_state = "RECOVERY"
				_warden_action_frames_left = int(_warden_current_row()["recovery_frames"])
		"RECOVERY":
			_warden_action_frames_left -= 1
			if _warden_action_frames_left <= 0:
				if _warden_in_combo:
					_warden_on_combo_recovery_end()
				elif pending_phase >= 0:
					var next_phase := pending_phase
					pending_phase = -1
					_enter_phase(next_phase)
				else:
					_complete_warden_action()
		"IDLE":
			if _warden_sequence_cooldown > 0:
				_warden_sequence_cooldown -= 1
			else:
				_start_next_warden_attack(0)


func _warden_on_active_start() -> void:
	_warden_locked_direction = Vector2.RIGHT
	if is_player_valid():
		_warden_locked_direction = (Game.main.player.global_position - global_position).normalized()
	if _warden_tell_token != "":
		Game.main._lock_attack_tell_direction(_warden_tell_token, _warden_locked_direction)
	_warden_target_hit = false
	_warden_last_attack_hits = 0
	_warden_segment_hit = false
	_warden_segment_parried = false
	var row := _warden_current_row()
	if _warden_in_combo:
		return
	# SPR55：按 `class` 派发（⛔ 认 id）——三只的招式行共用同一台派发机
	match String(row.get("class", "")):
		"direct":
			_warden_spawn_bolt(row, 1)
		"fan":
			_warden_spawn_fan(row)
		"ring":
			_warden_spawn_ring(row)
		"dash", "parry_strike", "theme_ring":
			pass
		"field":
			_warden_space_state = "rule_lines_changed"
			if bool(row.get("theme_pulse", false)):
				_pulse_theme(String(_phase_rules[_warden_phase_index]), _warden_phase_index)


func _warden_on_active_tick() -> void:
	var row := _warden_current_row()
	match String(row.get("class", "")):
		"dash":
			_warden_dash_tick(row)
		"parry_strike":
			_warden_fan_tick(row)
		"theme_ring":
			_warden_ring_tick(row)


func _warden_spawn_bolt(row: Dictionary, count: int) -> void:
	for i in count:
		Game.main.spawn_enemy_bullet_from(global_position, _warden_locked_direction, 220.0, float(row["damage"]),
			_cur_tint(), String(row["id"]), self)


func _warden_spawn_fan(row: Dictionary) -> void:
	var base := _warden_locked_direction.angle()
	var spread := deg_to_rad(float(row.get("arc", 60.0)))
	for i in 3:
		var angle := base - spread * 0.5 + spread * float(i) / 2.0
		Game.main.spawn_enemy_bullet_from(global_position, Vector2.from_angle(angle), 210.0, float(row["damage"]),
			_cur_tint(), String(row["id"]), self)


func _warden_spawn_ring(row: Dictionary) -> void:
	for i in 8:
		var angle := float(i) * TAU / 8.0
		Game.main.spawn_enemy_bullet_from(global_position, Vector2.from_angle(angle), 190.0, float(row["damage"]),
			_cur_tint(), String(row["id"]), self)


func _warden_dash_tick(row: Dictionary) -> void:
	if _warden_target_hit:
		return
	var step := float(row["range"]) / float(maxi(1, int(row["active_frames"])))
	var from := global_position
	var to := clamp_pos(from + _warden_locked_direction * step)
	position = to
	if is_player_valid() and _point_segment_distance(Game.main.player.global_position, from, to) <= float(row["width"]) * 0.5 + 8.0:
		_warden_target_hit = true
		_warden_last_attack_hits = 1
		_warden_segment_hit = true
		Game.main.player.take_damage_from(int(row["damage"]), self, _warden_combat_id(row))
		if _warden_in_combo:
			_warden_fail_combo()


func _warden_fan_tick(row: Dictionary) -> void:
	if _warden_target_hit or not is_player_valid():
		return
	var to_player: Vector2 = Game.main.player.global_position - global_position
	var dist: float = to_player.length()
	var angle: float = to_player.angle()
	if dist <= float(row["range"]) and absf(angle_difference(angle, _warden_locked_direction.angle())) <= deg_to_rad(float(row["arc"]) * 0.5):
		_warden_target_hit = true
		_warden_last_attack_hits = 1
		_warden_segment_hit = true
		var before_parry: int = Game.main.player.parry_count
		Game.main.player.take_damage_from(int(row["damage"]), self, _warden_combat_id(row))
		if Game.main.player.parry_count > before_parry:
			_warden_segment_parried = true
		elif _warden_in_combo:
			_warden_fail_combo()


func _warden_ring_tick(row: Dictionary) -> void:
	if _warden_target_hit or not is_player_valid():
		return
	var to_player: Vector2 = Game.main.player.global_position - global_position
	var dist: float = to_player.length()
	var radius := float(row["radius"])
	var inner := radius * Data.RING_INNER_RATIO
	if dist < inner or dist > radius:
		return
	var center := _warden_locked_direction.angle()
	if _warden_tell_token != "" and Game.main._attack_tells.has(_warden_tell_token):
		var tell = Game.main._attack_tells[_warden_tell_token]
		if tell.has_method("gap_center_angle"):
			center = tell.gap_center_angle()
	else:
		var elapsed := _warden_action_total_frames - _warden_action_frames_left
		var rotation := int(row.get("rotation_speed_frames", 0))
		if rotation > 0:
			center += TAU * float(elapsed) / float(rotation)
	var gap := deg_to_rad(float(row.get("gap_deg", 90.0)))
	if absf(angle_difference(to_player.angle(), center)) <= gap * 0.5:
		return
	_warden_target_hit = true
	_warden_last_attack_hits = 1
	_warden_segment_hit = true
	if float(row["damage"]) > 0.0:
		Game.main.player.take_damage_from(int(row["damage"]), self, _warden_combat_id(row))
	if _warden_in_combo:
		_warden_fail_combo()


func _warden_fail_combo() -> void:
	if _warden_combo_failed:
		return
	_warden_combo_failed = true
	_warden_end_tell()
	action_state = "RECOVERY"
	_warden_action_frames_left = 42


func _warden_on_combo_recovery_end() -> void:
	if _warden_combo_failed:
		_warden_combo_results.append("failed")
		_warden_in_combo = false
		_complete_warden_action()
		return
	_warden_combo_results.append("success")
	if _warden_combo_index < 2:
		_warden_combo_index += 1
		_start_combo_segment(_warden_combo_index, 0)
	else:
		_warden_in_combo = false
		_enter_core_exposure(CORE_EXPOSURE_FRAMES)
		_complete_warden_action()


func _warden_end_tell() -> void:
	if _warden_tell_token != "":
		Game.main._end_attack_tell(_warden_tell_token)
		_warden_tell_token = ""


func _point_segment_distance(point: Vector2, a: Vector2, b: Vector2) -> float:
	var ab := b - a
	var denom := ab.length_squared()
	if denom <= 0.0001:
		return point.distance_to(a)
	var t := clampf((point - a).dot(ab) / denom, 0.0, 1.0)
	return point.distance_to(a + ab * t)


func _start_next_warden_attack(preview_frames: int = 0) -> void:
	var attack_id := ""
	if not declaration_queue.is_empty():
		attack_id = String(declaration_queue.pop_front())
	else:
		var phase_key := _warden_phase_key()
		var sequence: Array = _grammar()["phases"][phase_key]["sequence"]
		attack_id = String(sequence[sequence_index])
		sequence_index = (sequence_index + 1) % sequence.size()
	_start_warden_attack(attack_id, preview_frames)


func _start_warden_attack(attack_id: String, preview_frames: int = 0) -> void:
	current_attack_id = attack_id
	current_attack_token = "%s:%d" % [attack_id, get_instance_id()]
	action_state = "WINDUP"
	_warden_target_hit = false
	_warden_last_attack_hits = 0
	_warden_segment_hit = false
	_warden_segment_parried = false
	declaration_preview_frames = preview_frames
	if Data.ATTACKS[attack_id].has("segments"):
		_warden_in_combo = true
		_warden_combo_parent_id = attack_id
		_warden_combo_index = 0
		_warden_combo_failed = false
		_warden_combo_results = []
		_start_combo_segment(0, preview_frames)
		return
	_warden_in_combo = false
	_warden_combo_parent_id = ""
	var row: Dictionary = Data.ATTACKS[attack_id]
	_warden_action_total_frames = int(row["tell_frames"])
	_warden_action_frames_left = _warden_action_total_frames
	_begin_warden_tell(attack_id, row, preview_frames)


func _start_combo_segment(index: int, preview_frames: int = 0) -> void:
	var parent: Dictionary = Data.ATTACKS[_warden_combo_parent_id]
	var segment: Dictionary = parent["segments"][index]
	_warden_segment_id = String(segment["id"])
	_warden_action_total_frames = int(segment["tell_frames"])
	_warden_action_frames_left = _warden_action_total_frames
	declaration_preview_frames = preview_frames
	_begin_warden_tell(_warden_segment_id, segment, preview_frames)


func _begin_warden_tell(id: String, row: Dictionary, preview_frames: int) -> void:
	if preview_frames > 0 and _warden_preview_token != "":
		_warden_tell_token = _warden_preview_token
		_warden_preview_token = ""
		return
	var dir := Vector2.RIGHT
	if is_player_valid():
		dir = (Game.main.player.global_position - global_position).normalized()
	_warden_tell_token = Game.main._begin_attack_tell(self, id, dir, PackedVector2Array(), row, 0)


func _warden_current_row() -> Dictionary:
	if _warden_in_combo:
		return Data.ATTACKS[_warden_combo_parent_id]["segments"][_warden_combo_index]
	return Data.ATTACKS[current_attack_id]


func _warden_combat_id(row: Dictionary) -> String:
	if _warden_in_combo and String(row.get("class", "")) == "parry_strike":
		return "parry_strike"
	return String(row.get("id", ""))


func _complete_warden_action() -> void:
	_warden_end_tell()
	current_attack_id = ""
	current_attack_token = ""
	action_state = "IDLE"
	declaration_preview_frames = 0
	_warden_in_combo = false
	_warden_combo_failed = false
	_warden_segment_id = ""
	var phase_key := _warden_phase_key()
	_warden_sequence_cooldown = int(_grammar()["phases"][phase_key]["ordinary_interval_frames"])


func _queue_warden_declaration() -> void:
	var phase_key := _warden_phase_key()
	var declaration := String(_grammar()["phases"][phase_key]["declaration"])
	var sequence: Array = _grammar()["phases"][phase_key]["sequence"]
	declaration_queue = [declaration]
	sequence_index = (sequence.find(declaration) + 1) % sequence.size()


func _tick_shift() -> void:
	shift_frames_left -= 1
	if shift_frames_left > 38:
		shift_stage = "0-12"
	elif shift_frames_left > 24:
		shift_stage = "12-30"
	elif shift_frames_left > 6:
		shift_stage = "30-48"
	else:
		shift_stage = "48-54"
	if shift_frames_left <= 6:
		if _warden_preview_token == "":
			var declaration_id := String(_grammar()["phases"][_warden_phase_key()]["declaration"])
			var preview_row: Dictionary = Data.ATTACKS[declaration_id]
			if preview_row.has("segments"):
				preview_row = preview_row["segments"][0]
			var preview_dir := Vector2.RIGHT
			if is_player_valid():
				preview_dir = (Game.main.player.global_position - global_position).normalized()
			_warden_preview_token = Game.main._begin_attack_tell(self, String(preview_row["id"]), preview_dir, PackedVector2Array(), preview_row, 0)
		if _warden_preview_token != "":
			Game.main._advance_attack_tell_from_windup(_warden_preview_token, 1)
		declaration_preview_frames = 6 - shift_frames_left
	if shift_frames_left <= 0:
		var k := _warden_phase_index
		st = [St.ACTIVE, St.PHASE_2, St.PHASE_3][k]
		action_state = "IDLE"
		shift_stage = "DONE"
		if _warden_preview_token != "":
			var preview_tell = Game.main._attack_tells.get(_warden_preview_token, null)
			if preview_tell != null:
				preview_tell.extend_windup(6)
		_queue_warden_declaration()
		_start_next_warden_attack(declaration_preview_frames)
		_call_reinforcement(k)


func _check_warden_phase_threshold() -> void:
	if pending_phase >= 0:
		if action_state == "RECOVERY" and _warden_action_frames_left <= 0:
			var next_phase := pending_phase
			pending_phase = -1
			_enter_phase(next_phase)
		return
	var target := -1
	if st == St.ACTIVE and hp <= 0.66 * max_hp:
		target = 1
	elif st == St.PHASE_2 and hp <= 0.33 * max_hp:
		target = 2
	if target < 0:
		return
	if action_state in ["WINDUP", "ACTIVE"] and _warden_is_special(current_attack_id):
		pending_phase = target
	else:
		if action_state in ["WINDUP", "ACTIVE"]:
			action_state = "RECOVERY"
			_warden_action_frames_left = 0
		_enter_phase(target)


func _warden_is_special(attack_id: String) -> bool:
	if attack_id == "" or not Data.ATTACKS.has(attack_id):
		return false
	var row: Dictionary = Data.ATTACKS[attack_id]
	return String(row.get("guard_policy", "auto")) != "auto" or String(row.get("class", "")) in [
		"combo", "theme_ring", "parry_strike", "dash", "sweep", "blast", "field", "echo", "overhead", "break_point"]


func _warden_phase_key() -> String:
	if _warden_phase_index == 1:
		return "PHASE_2"
	if _warden_phase_index == 2:
		return "PHASE_3"
	return "ACTIVE"


## SPR55：三只共用的相位语法单一取数口（原写死 `Data.WARDEN_PHASE_GRAMMAR`）
func _grammar() -> Dictionary:
	return Data.BOSS_PHASE_GRAMMARS[codex_id]


## SPR55：当前相主题 tint（弹幕色单一出处；碎片／core 基值同源）
func _cur_tint() -> Color:
	if _phase_tints.is_empty():
		return Color(0.8, 0.45, 1.0)
	return _phase_tints[mini(_warden_phase_index, _phase_tints.size() - 1)]


## SPR55 补条①：core 基值＝受击闪／露核结束时回到的那个色。
## 守望者＝`Color.WHITE`（视觉零改）；熔潮／玄渊＝当前相 tint（否则相位色在受击 0.1s 与露核窗闪断掉回中性）。
## 取数口＝`Data.BOSS_CORE_TINTED`（与 `BOSS_PHASE_GRAMMARS` 同形制・一处取数・本文件 ⛔ 硬编码 id 分岔）。
func _core_base() -> Color:
	if bool(Data.BOSS_CORE_TINTED.get(codex_id, false)):
		return _cur_tint()
	return Color.WHITE


func _clear_warden_authored_payloads() -> void:
	_warden_preview_token = ""
	_warden_tell_token = ""
	for node in _warden_authored_payloads.duplicate():
		if is_instance_valid(node):
			node.queue_free()
	_warden_authored_payloads.clear()
	if Game.main != null and is_instance_valid(Game.main) and Game.main._attack_tells != null:
		var suffix := ":%d" % get_instance_id()
		for token in Game.main._attack_tells.keys():
			if String(token).ends_with(suffix):
				Game.main._end_attack_tell(token)
	for bullet in get_tree().get_nodes_in_group("enemy_bullets"):
		if is_instance_valid(bullet) and bullet.has_meta("source_node") and bullet.get_meta("source_node") == self:  # S69 票2 A①：source／attacker 两属性 Bullet 从未声明・owner 是 Node 内置但全仓零赋值点（子弹一律 `BulletScript.new()`＋`add_child` ⇒ 恒 null）⇒ 三枚恒假＝死条件・删；唯一真挂点＝`source_node` meta（写 game_main.gd:7350-7351・读 validate.gd:5182）
			bullet.queue_free()


func _track_warden_payload(node: Node) -> void:
	if is_instance_valid(node):
		_warden_authored_payloads.append(node)



func _enter_phase(k: int) -> void:
	# SPR50 §H513・场地大事＝唯一挂点放在相位迁移入口（三 Boss 同源：boss2.gd:36／boss3.gd:40 的覆写体只 super() 后改色 ⇒ 一处覆盖三只）
	# k=0（INTRO→ACTIVE）由 Main 侧首行即退＝票 §一 只在两阈值各一件；本行⛔ rng、⛔ 数值（只递交身份＋相位索引＋焦点世界坐标）
	if Game.main != null and is_instance_valid(Game.main):
		Game.main.arena_event(codex_id, k, global_position)
	# SPR55：原 `codex_id != "prism_warden"` 的 generic 早返块停用——三只共走下面这条 authored 路径
	_warden_phase_index = k
	stage_rule_signature = String(_grammar()["phases"][_warden_phase_key()]["space_signature"]) 			+ "|" + String(_grammar()["phases"][_warden_phase_key()]["state_signature"])
	pending_phase = -1
	_core_exposure_frames_left = 0
	_effective_break_count = 0
	action_state = "IDLE"
	current_attack_id = ""
	current_attack_token = ""
	_warden_tell_token = ""
	_warden_preview_token = ""
	_warden_in_combo = false
	_warden_combo_failed = false
	_warden_combo_results = []
	_warden_segment_id = ""
	_warden_space_state = ""
	declaration_queue.clear()
	declaration_preview_frames = 0
	_warden_sequence_cooldown = 0
	phase_t = 0.0
	boss_cd_accum = 0.0
	if k < shards.size():
		shards[k].modulate = _phase_tints[k]
		shards[(k + 1) % 3].modulate = _phase_tints[k]
		shards[(k + 2) % 3].modulate = _phase_tints[k]
	Game.sfx("boss_phase", 1.0, -2.0)
	if k == 0:
		st = St.ACTIVE
		_call_reinforcement(k)
		_queue_warden_declaration()
		_start_next_warden_attack(0)
	else:
		st = St.SHIFT_1 if k == 1 else St.SHIFT_2
		shift_frames_left = int(_grammar()["shift_frames"])
		shift_stage = "0-12"
		velocity = Vector2.ZERO
		_clear_warden_authored_payloads()
	# SPR55：k=0 的那一次由 `_ready` 发（⛔ 等 INTRO 走完）⇒ 每场恰 3 次（k=0/1/2）
	if k >= 1:
		Game.boss_phase_changed.emit(boss_name, k, String(_grammar()["phases"][_warden_phase_key()]["phase_name"]))
	if OS.get_environment("SMOKE_BOSS") != "":
		print("[SMOKE-BOSS] phase enter k=%d st=%s rule=%s tint=%s" % [
			k, str(st), String(_phase_rules[k]), str(_phase_tints[k])])



## SPR55：阶段增援＝按 grammar `reinforce[k]` 的固定编队落地（⛔ 权重随机抽・⛔ 新 rng 源）。
## 每相只真发一次（`_reinforced[k]` 闸・`_reinforce_fired[k]` 为 V16 `reinforce_once` 的可观测面）；
## 成员落点仍走既有 `Game.rng` 路径（延迟闭包内，本函数体零 rng 消费）。
func _call_reinforcement(k: int) -> void:
	if k < 0 or k >= _reinforced.size() or bool(_reinforced[k]):
		return
	var phase_key := "ACTIVE" if k == 0 else ("PHASE_2" if k == 1 else "PHASE_3")
	var squads: Array = _grammar()["phases"][phase_key].get("reinforce", [])
	_reinforced[k] = true
	_reinforce_fired[k] += 1
	for sid in squads:
		var squad_id := String(sid)
		if not Data.SQUADS.has(squad_id):
			continue
		var s: Dictionary = Data.SQUADS[squad_id]
		if _floor_num < int(s.get("min_floor", 3)):
			continue
		var delay := 0.0
		for m in s.get("members", []):
			var count := int(m.get("count", 1))
			for i in count:
				var member: Dictionary = m
				var d := delay
				Game.safe_delay(d, self, false, func() -> void:
					if _game_over_check():
						return
					var pos: Vector2 = Game.main.clamp_to_arena(
						global_position + Vector2.from_angle(Game.rng.randf() * TAU) * 90.0)
					Game.main.spawn_slug(String(member["id"]), pos, String(member.get("affix", "")),
						bool(member.get("defuser", false))))
				delay += 0.25


func _game_over_check() -> bool:
	return Game.main == null or not is_instance_valid(Game.main) or Game.main._game_over


## 签名脉冲（复用 F4 既有机制，Boss 只作触发源——规格 §五 铁律）
func _pulse_theme(rule: String, k: int) -> void:
	var tint: Color = _phase_tints[k]
	match rule:
		"magma":
			# 扩散 DoT 脉冲环：8 个敌方毒雾云围成环（复用 ToxicCloud enemy 模式）
			# 岩浆橙云色 + E6 固定步（Boss 脉冲为新来源，须合规——主理人裁定）
			for i in 8:
				var c := ToxicCloudScript.new()
				c.life = 3.0
				c.puff_tint = Color(1.0, 0.6, 0.35, 0.55)
				c.fixed_step = true
				c.position = clamp_pos(global_position + Vector2.from_angle(TAU * i / 8.0) * 90.0)
				get_parent().add_child(c)
				_track_warden_payload(c)
		"ice":
			# 减速斑块：玩家减速 + 环上冰花闪点
			if is_player_valid():
				Game.main.player.apply_slow(0.55, 3.0)
			for i in 6:
				Game.main.spawn_muzzle_spark(
					clamp_pos(global_position + Vector2.from_angle(TAU * i / 6.0) * 70.0), false)
		"vines":
			# 全向阻挡藤蔓：复用既有 prop_vine 生成路径
			var before_count: int = Game.main.entities.get_child_count()
			for i in 4:
				Game.main._spawn_prop("vine",
					clamp_pos(global_position + Vector2.from_angle(TAU * i / 4.0 + 0.4) * 110.0))
			for i in range(before_count, Game.main.entities.get_child_count()):
				_track_warden_payload(Game.main.entities.get_child(i))
		"toxic", "swamp":
			# 毒/沼 DoT 场：Boss 脚下 + 两翼敌方毒雾（主题色 + 固定步）
			for off in [Vector2.ZERO, Vector2(-70, 0), Vector2(70, 0)]:
				var c := ToxicCloudScript.new()
				c.life = 4.0
				c.puff_tint = _phase_tints[k]
				c.fixed_step = true
				c.position = clamp_pos(global_position + off)
				get_parent().add_child(c)
				_track_warden_payload(c)
		"vein":
			# 往生脉富集：环位散落残响（拾取走既有磁吸/经验路径）
			for i in 5:
				Game.main.drop_pickup(
					clamp_pos(global_position + Vector2.from_angle(TAU * i / 5.0) * 90.0),
					"diamond", 1)
		"pressure":
			# 范围压迫脉冲：环内玩家被击退（复用 apply_blast_push）+ 震屏
			if is_player_valid():
				var pd: float = Game.main.player.global_position.distance_to(global_position)
				if pd < 200.0:
					Game.main.player.apply_blast_push(
						(Game.main.player.global_position - global_position).normalized() * 260.0)
			Game.shake(Game.SHAKE_BOSS_PRESSURE)
			Game.sfx("boss_skill", 1.0, -4.0)
		"silent":
			# 静默层：能力压制 2 秒（F4 silent 仅影响生成 → 按规格降级为遗物压制 + 视觉压迫）
			if is_player_valid():
				Game.main.player.relic_suppress_t = 2.0
				Game.main.player.apply_slow(0.8, 2.0)
			Game.sfx("boss_skill", 0.8, -6.0)


func clamp_pos(p: Vector2) -> Vector2:
	if Game.main and is_instance_valid(Game.main):
		return Game.main.clamp_to_arena(p)
	return p


func is_player_valid() -> bool:
	return Game.main != null and is_instance_valid(Game.main) \
		and Game.main.player != null and is_instance_valid(Game.main.player) and not Game.main.player.dead


## 受击：Boss 血条走既有 boss_hp_changed；INTRO/DYING 免伤；阈值切换在 _tick 检测
func take_damage(amount: float, from_dir: Vector2, crit: bool) -> void:
	if dead or st == St.INTRO or st == St.DYING or amount <= 0.0:
		return
	# M2 痕阶（s512 T6.5）：图鉴 Boss 走 codex id 空间，⛔ 与 ENEMIES 的 "boss" 混键
	var gated: Dictionary = Game.main.trace_gate(self, amount)
	if not bool(gated["ok"]):
		return
	amount = float(gated["amount"])
	var old_hp := hp
	hp -= amount
	# SPR55：跨相钳制与破防计数三只同（原 `codex_id == "prism_warden"` 闸拆掉）
	if st == St.ACTIVE and old_hp > 0.66 * max_hp and hp <= 0.33 * max_hp:
		hp = 0.33 * max_hp + 1.0
	if _core_exposure_frames_left <= 0 \
			and Game.main != null and is_instance_valid(Game.main) and Game.main.player != null \
			and is_instance_valid(Game.main.player) and not Game.main.player.dead and Game.main.player.hp > 0 \
			and Game.main.player.can_break():
		_effective_break_count += 1
		if _effective_break_count >= BREAK_THRESHOLD:
			_enter_core_exposure(CORE_EXPOSURE_FRAMES)
	Game.boss_hp_changed.emit(maxf(hp, 0.0), max_hp)
	_hit_flash = 0.1
	if core != null:
		core.modulate = Color(2.0, 1.6, 1.6)
	if hp <= 0.0:
		hp = 0.0
		_die()


## Sprint 19 收口批：镜像 Slug.apply_slow——慢速弹/友方云命中 Boss 时不再报错，减速实际生效
func apply_slow(mult: float, dur: float) -> void:
	_slow_mult = mult
	_slow_t = dur


func apply_parry_punish(attack_id: String) -> void:
	# SPR55：盾反罚三只同（原非守望者直接 return）
	if _warden_in_combo:
		_warden_segment_parried = true
		return
	if not Data.ATTACKS.has(attack_id):
		return
	var row: Dictionary = Data.ATTACKS[attack_id]
	if String(row.get("punish_state", "")) != "stagger":
		return
	_enter_core_exposure(CORE_EXPOSURE_FRAMES)


func _enter_core_exposure(frames: int) -> void:
	_core_exposure_frames_left = maxi(0, frames)
	_effective_break_count = 0
	if core != null:
		core.modulate = Color(1.2, 1.8, 2.2)
	Game.sfx("boss_phase", 0.8, -3.0)


## S40-c／实稿 §3.3 硬约束的镜像位：主题 Boss **免疫**眩晕。三只 Boss 的伤害出口是签名脉冲弹幕，
## 若能被盾反无限打断＝S36/S38 的 Boss 设计整体作废。⇒ 本函数必须是空实现，⛔ 将来加 `_stun_t`
## 之类状态（那会把免疫变成可计时控制）。boss2/boss3 `extends PrismWarden` 自动继承本空实现。
func apply_stun(_dur: float) -> void:
	return


func _die() -> void:
	if st == St.DYING:
		return
	st = St.DYING
	dead = true
	pending_phase = -1
	action_state = "IDLE"
	shift_frames_left = 0
	current_attack_id = ""
	current_attack_token = ""
	_warden_tell_token = ""
	_warden_preview_token = ""
	_warden_in_combo = false
	_warden_combo_failed = false
	_warden_combo_results = []
	_warden_segment_id = ""
	declaration_queue.clear()
	_core_exposure_frames_left = 0
	_effective_break_count = 0
	collision_layer = 0
	collision_mask = 0
	velocity = Vector2.ZERO
	Game.sfx("boss_die", 1.0)	# SPR97 票2：击破独立件（原 `boss_phase` 别名复用＝与阶段切换同音）
	# 死亡碎裂 VFX：death_shard 四散 + 主题 tint（按 codex 取数＝`DEATH_TEXTURES`・⛔ 写死单枚・仍禁新粒子图）
	for i in 6:
		var s := Sprite2D.new()
		s.texture = Assets.g(DEATH_TEXTURES[codex_id])
		s.modulate = _phase_tints[mini(int(i / 2), 2)]
		s.position = global_position
		s.z_index = 50
		get_parent().add_child(s)
		var tw := s.create_tween()
		var dir := Vector2.from_angle(Game.rng.randf() * TAU) * Game.rng.randf_range(40.0, 110.0)
		tw.set_parallel(true)
		tw.tween_property(s, "position", s.position + dir, DYING_DUR)
		tw.tween_property(s, "rotation", Game.rng.randf_range(-6.0, 6.0), DYING_DUR)
		tw.tween_property(s, "modulate:a", 0.0, DYING_DUR)
		tw.chain().tween_callback(s.queue_free)
	Game.boss_hp_changed.emit(0.0, max_hp)
	Game.main.on_slug_killed(self)
	Game.safe_delay(DYING_DUR, self, false, queue_free)
