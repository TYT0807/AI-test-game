class_name Faceless
extends CharacterBody2D
## 无面神官·半残：三次白反卸规则臂，半血破壳撤退；⛔ 普通死亡/掉落/计分。

signal retreat_finished

var hp := 40.0
var max_hp := 40.0
var arms := 3
var state := "INTRO"
var frames := 60
var windup := 0
var active := 0
var recovery := 0
var hit_done := false
var dead := false
var token := ""
var face := Vector2.RIGHT
var attack_dir := Vector2.RIGHT


func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	collision_layer = 4
	collision_mask = 1 | 4
	add_to_group("enemies")
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 18.0
	shape.shape = circle
	add_child(shape)
	Game.boss_hp_changed.emit(hp, max_hp)


func _physics_process(delta: float) -> void:
	if dead:
		return
	var player: Node2D = Game.main.player
	if not is_instance_valid(player) or not Game.playing:
		return
	var to_player := player.global_position - global_position
	var dist := to_player.length()
	face = to_player.normalized()
	match state:
		"INTRO":
			velocity = face * 18.0
			frames -= 1
			if frames <= 0:
				_begin_attack()
		"WINDUP":
			velocity = Vector2.ZERO
			windup -= 1
			Game.main._advance_attack_tell_from_windup(token, 1)
			if windup <= 0:
				_end_tell()
				state = "ACTIVE"
				active = 6
				hit_done = false
		"ACTIVE":
			velocity = Vector2.ZERO
			var in_arc := absf(angle_difference(attack_dir.angle(), to_player.angle())) <= deg_to_rad(float(Data.ATTACKS["parry_strike"].get("arc", 120.0)) * 0.5)
			if not hit_done and dist <= 90.0 and in_arc:
				hit_done = true
				player.take_damage_from(2, self, "parry_strike")
				if state != "ACTIVE":
					return
			active -= 1
			if active <= 0:
				state = "RECOVERY"
				recovery = 48
		"RECOVERY":
			velocity = Vector2.ZERO
			recovery -= 1
			if recovery <= 0:
				if arms == 0 and hp <= max_hp * 0.5:
					state = "SHELL"
					frames = 54
				else:
					_begin_attack()
		"SHELL":
			velocity = Vector2.ZERO
			frames -= 1
			if frames <= 0:
				_retreat()
			return
	move_and_slide()
	queue_redraw()


func _begin_attack() -> void:
	state = "WINDUP"
	windup = 36
	hit_done = false
	attack_dir = face.normalized()
	if attack_dir == Vector2.ZERO:
		attack_dir = Vector2.RIGHT
	token = Game.main._begin_attack_tell(self, "parry_strike", attack_dir)
	Game.main._lock_attack_tell_direction(token, face)


func apply_parry_punish(attack_id: String) -> void:
	if state not in ["WINDUP", "ACTIVE"] or attack_id != "parry_strike":
		return
	_end_tell()
	arms = maxi(0, arms - 1)
	state = "RECOVERY"
	recovery = 48
	velocity = Vector2.ZERO
	Game.sfx("melee_hit", 1.2, -8.0)
	queue_redraw()


func take_damage(amount: float, _from_dir: Vector2, _crit: bool, _knock_in := 60.0) -> void:
	if dead:
		return
	# M2 痕阶（s512 T6.5）：神官＝独立第三路，阶只由 TraceRank 给；不可说的⛔ 在此重算
	var gated: Dictionary = Game.main.trace_gate(self, amount)
	if not bool(gated["ok"]):
		return
	amount = float(gated["amount"])
	hp = maxf(1.0, hp - amount)
	Game.boss_hp_changed.emit(hp, max_hp)
	Game.damage_number(global_position, amount, false)
	queue_redraw()


func _end_tell() -> void:
	if token != "":
		Game.main._end_attack_tell(token)
		token = ""


func _retreat() -> void:
	if dead:
		return
	_end_tell()
	dead = true
	hp = 1.0
	state = "RETREATED"
	remove_from_group("enemies")
	collision_layer = 0
	collision_mask = 0
	visible = false
	Game.boss_hp_changed.emit(0.0, 0.0)
	retreat_finished.emit()
	queue_free()


func _draw() -> void:
	if dead:
		return
	var shell := Color(0.32, 0.34, 0.42)
	draw_circle(Vector2(0, -12), 17.0, shell)
	draw_circle(Vector2(0, -15), 11.0, Color(0.08, 0.09, 0.13))
	draw_line(Vector2(-5, -20), Vector2(1, -11), Color(0.55, 0.58, 0.7), 1.5)
	draw_line(Vector2(1, -11), Vector2(7, -5), Color(0.55, 0.58, 0.7), 1.5)
	for i in arms:
		var angle := -PI * 0.5 + float(i - 1) * 0.7
		var direction := Vector2.from_angle(angle)
		draw_line(Vector2(0, -12) + direction * 14.0, Vector2(0, -12) + direction * 30.0, Color(0.85, 0.82, 0.95), 2.0)
	if state == "SHELL":
		var progress := 1.0 - float(frames) / 54.0
		draw_arc(Vector2(0, -12), 24.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 24, Color(1.0, 0.55, 0.25), 2.0)
