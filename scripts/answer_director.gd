class_name AnswerDirector
extends Node2D
## 答案寄生终幕：三段复演后各留一道白反规则闸；导演无血、不可选中、不可击杀。

const ACCEPT_TEXT := "答案有了读者。"
const CLOSE_TEXT := "读者成了答案。"
const ECHO_BEATS := 5
const ECHO_BEAT_FRAMES := 12
const GATE_FRAMES := 36
const ACTIVE_FRAMES := 6
const PUNISH_FRAMES := 18
const WATCHDOG_FRAMES := 150

var state := "PAGE"
var page_index := 0
var rules := 3
var beat := 0
var echo_clock := 0
var windup := 0
var active := 0
var recovery := 0
var hit_done := false
var token := ""
var face := Vector2.RIGHT
var gate_range := 90.0
var gate_arc := 120.0
var gate_width := 2.0
var gate_watchdog_frames := 0
var ending := ""
var page_touched := false
var echo_snapshot: Dictionary = {}
var echo_path := PackedVector2Array()
var echo_direction := Vector2.RIGHT
var choice := 0
var page_area: Area2D
var _control_was_locked := false


func _ready() -> void:
	set_meta("answer_director", true)
	z_index = 20
	page_area = Area2D.new()
	page_area.position = Vector2(0, 8)
	page_area.collision_layer = 0
	page_area.collision_mask = 2
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 26.0
	shape.shape = circle
	page_area.add_child(shape)
	page_area.body_entered.connect(_on_page_entered)
	add_child(page_area)
	queue_redraw()


func _physics_process(_delta: float) -> void:
	if Game.main == null or not is_instance_valid(Game.main.player):
		_abort()
		return
	if not Game.playing:
		if state != "PAGE" and state != "PARASITIZED":
			_abort()
		return
	if state in ["WINDUP", "ACTIVE"]:
		gate_watchdog_frames += 1
		if gate_watchdog_frames >= WATCHDOG_FRAMES:
			_end_tell()
			_restore_control()
			_advance_page()
			return
	match state:
		"PAGE":
			if page_touched and not Game.main._transitioning:
				_begin()
		"ECHO":
			_tick_echo()
		"WINDUP":
			_tick_windup()
		"ACTIVE":
			_tick_active()
		"PUNISH", "RECOVERY":
			_tick_recovery()
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if state != "CHOICE":
		return
	if event.is_action_pressed("ui_left"):
		choice = 0
		queue_redraw()
	elif event.is_action_pressed("ui_right"):
		choice = 1
		queue_redraw()
	elif event.is_action_pressed("ui_accept"):
		choose(choice)
	elif event.is_action_pressed("ui_cancel"):
		choose(1)


func _on_page_entered(body: Node) -> void:
	if body == Game.main.player:
		page_touched = true
		page_area.monitoring = false
		queue_redraw()


func _begin() -> void:
	if state != "PAGE":
		return
	state = "ECHO"
	page_index = 0
	rules = 3
	page_area.visible = false
	_lock_control()
	_capture_echo()
	if is_instance_valid(Game.main.hud):
		Game.main.hud.banner("答案开始复演你。")
	Game.sfx("secret", 1.0, -4.0)


func _capture_echo() -> void:
	echo_snapshot = {}
	var history: Array = Game.main.attack_echo_history
	if not history.is_empty():
		echo_snapshot = history[mini(page_index, history.size() - 1)].duplicate(true)
	var raw_path = echo_snapshot.get("path", PackedVector2Array())
	echo_path = raw_path if raw_path is PackedVector2Array else PackedVector2Array()
	var raw_direction = echo_snapshot.get("direction", face)
	echo_direction = raw_direction if raw_direction is Vector2 else face
	if echo_direction.length_squared() <= 0.0001:
		echo_direction = face
	beat = 0
	echo_clock = 0


func _tick_echo() -> void:
	echo_clock += 1
	if echo_clock < ECHO_BEAT_FRAMES:
		return
	echo_clock = 0
	beat += 1
	Game.sfx("melee_sw", 0.9 + float(page_index) * 0.05, -8.0)
	if beat >= ECHO_BEATS:
		_begin_gate()


func _begin_gate() -> void:
	var player: Node2D = Game.main.player
	face = (player.global_position - global_position).normalized()
	if face.length_squared() <= 0.0001:
		face = Vector2.RIGHT
	global_position = player.global_position - face * 28.0
	_restore_control()
	gate_range = 90.0
	gate_arc = 120.0
	gate_width = 2.0
	var override := _gate_row()
	if not override.is_empty():
		gate_range = float(override["range"])
		gate_arc = float(override["arc"])
		gate_width = float(override["width"])
	state = "WINDUP"
	windup = GATE_FRAMES
	hit_done = false
	token = Game.main._begin_attack_tell(self, "parry_strike", face, PackedVector2Array(), override)
	Game.main._lock_attack_tell_direction(token, face)
	gate_watchdog_frames = 0


func _tick_windup() -> void:
	windup -= 1
	Game.main._advance_attack_tell_from_windup(token, 1)
	if windup <= 0:
		_end_tell()
		state = "ACTIVE"
		active = ACTIVE_FRAMES
		hit_done = false


func _tick_active() -> void:
	var player: Node2D = Game.main.player
	var to_player := player.global_position - global_position
	var in_arc := absf(angle_difference(face.angle(), to_player.angle())) <= deg_to_rad(gate_arc * 0.5)
	if not hit_done and to_player.length() <= gate_range and in_arc:
		hit_done = true
		player.take_damage_from(2, self, "parry_strike")
		if state != "ACTIVE":
			return
	active -= 1
	if active <= 0:
		_end_tell()
		state = "RECOVERY"
		recovery = PUNISH_FRAMES


func _tick_recovery() -> void:
	recovery -= 1
	if recovery <= 0:
		_advance_page()


func apply_parry_punish(attack_id: String) -> void:
	if state not in ["WINDUP", "ACTIVE"] or attack_id != "parry_strike":
		return
	_end_tell()
	rules = maxi(0, rules - 1)
	state = "PUNISH"
	recovery = PUNISH_FRAMES
	Game.sfx("melee_hit", 1.2, -8.0)


func _advance_page() -> void:
	_end_tell()
	page_index += 1
	if page_index >= 3:
		state = "CHOICE"
		choice = 0
		_lock_control()
		if is_instance_valid(Game.main.hud):
			Game.main.hud.banner("收下答案，还是合上它？")
		return
	state = "ECHO"
	_lock_control()
	_capture_echo()


func _gate_row() -> Dictionary:
	if echo_snapshot.is_empty():
		return {}
	var range_value := _number(echo_snapshot.get("range"), 1.0, 240.0)
	var arc_value := _number(echo_snapshot.get("arc"), 1.0, 360.0)
	var width_value := _number(echo_snapshot.get("width"), 1.0, 8.0)
	if is_nan(range_value) or is_nan(arc_value) or is_nan(width_value):
		return {}
	var row: Dictionary = Data.ATTACKS["parry_strike"].duplicate(true)
	row["range"] = range_value
	row["arc"] = arc_value
	row["width"] = width_value
	var tint = echo_snapshot.get("edge_tint", null)
	if tint is Color:
		row["edge_tint"] = tint
	var alpha := _number(echo_snapshot.get("edge_alpha", 1.0), 0.0, 1.0)
	if not is_nan(alpha):
		row["edge_alpha"] = alpha
	return row


func _number(value, low: float, high: float) -> float:
	if not (value is float or value is int):
		return NAN
	var number := float(value)
	if is_nan(number) or is_inf(number) or number < low or number > high:
		return NAN
	return number


func choose(index: int) -> void:
	if state != "CHOICE":
		return
	var selected := "accept" if index == 0 else "close"
	ending = ending_text(selected)
	if Game.main._on_answer_choice(selected):
		state = "PARASITIZED"
		visible = false


static func ending_text(choice_name: String) -> String:
	if choice_name == "accept":
		return ACCEPT_TEXT
	if choice_name == "close":
		return CLOSE_TEXT
	return ""


func _lock_control() -> void:
	var player: Node2D = Game.main.player
	if "control_locked" in player:
		_control_was_locked = bool(player.control_locked)
		player.control_locked = true


func _restore_control() -> void:
	var player: Node2D = Game.main.player
	if "control_locked" in player:
		player.control_locked = _control_was_locked


func _end_tell() -> void:
	if token != "":
		Game.main._end_attack_tell(token)
		token = ""


func _abort() -> void:
	_end_tell()
	_restore_control()
	state = "ABORTED"
	visible = false


func _exit_tree() -> void:
	_end_tell()
	_restore_control()


func _draw() -> void:
	if state == "PARASITIZED" or state == "ABORTED":
		return
	if state == "PAGE":
		_draw_page()
	elif state == "ECHO":
		_draw_echo()
	elif state == "CHOICE":
		_draw_choice()
	_draw_rules()


func _draw_page() -> void:
	var rect := Rect2(Vector2(-18, -24), Vector2(36, 48))
	draw_rect(rect, Color(0.92, 0.88, 0.76), true)
	draw_rect(rect, Color(0.32, 0.24, 0.42), false, 2.0)
	for i in 4:
		draw_line(Vector2(-10, -14 + i * 8), Vector2(10, -14 + i * 8), Color(0.45, 0.36, 0.52), 1.0)
	draw_circle(Vector2(0, 18), 3.0, Color(0.55, 0.32, 0.68))


func _draw_echo() -> void:
	var tint := Color(0.72, 0.52, 0.95)
	if echo_snapshot.get("edge_tint") is Color:
		tint = echo_snapshot.get("edge_tint")
	var center_angle := echo_direction.angle()
	var half := deg_to_rad(gate_arc * 0.5)
	for i in beat:
		var radius := 18.0 + float(i) * 10.0
		var alpha := 0.18 + float(i) * 0.12
		draw_arc(Vector2.ZERO, radius, center_angle - half, center_angle + half, 28, Color(tint.r, tint.g, tint.b, alpha), 1.5)
	if echo_path.size() >= 2:
		var local := PackedVector2Array()
		for point in echo_path:
			local.append(to_local(point))
		draw_polyline(local, Color(tint.r, tint.g, tint.b, 0.5), 2.0)
	var player: Node2D = Game.main.player
	var player_pos := to_local(player.global_position)
	draw_line(player_pos - Vector2(10, 0), player_pos + Vector2(10, 0), Color(0.95, 0.86, 0.62, 0.7), 2.0)
	draw_arc(player_pos, 16.0, center_angle - 0.6, center_angle + 0.6, 16, Color(0.95, 0.86, 0.62, 0.45), 1.5)


func _draw_choice() -> void:
	for i in 2:
		var x := -72.0 if i == 0 else 72.0
		var rect := Rect2(Vector2(x - 30, -34), Vector2(60, 68))
		var edge := Color(0.95, 0.82, 0.55) if i == choice else Color(0.38, 0.3, 0.48)
		draw_rect(rect, Color(0.12, 0.09, 0.16, 0.92), true)
		draw_rect(rect, edge, false, 3.0 if i == choice else 1.0)
		_text(Vector2(x, -2), "收下" if i == 0 else "合上", 18, edge)
	_text(Vector2(0, 58), "← → 选择 · Enter 确认 · Esc 合上", 14, Color(0.78, 0.72, 0.86))


func _draw_rules() -> void:
	for i in 3:
		var x := -24.0 + float(i) * 24.0
		var color := Color(0.92, 0.84, 0.62) if i < rules else Color(0.25, 0.22, 0.3)
		draw_line(Vector2(x - 8, -52), Vector2(x + 8, -52), color, 3.0)


func _text(pos: Vector2, value: String, size: int, color: Color) -> void:
	var font := ThemeDB.fallback_font
	if font != null:
		draw_string(font, pos, value, HORIZONTAL_ALIGNMENT_CENTER, 220, size, color)
