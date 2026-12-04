extends Node2D
## R106 AttackTell：只画硬边几何，不持有时钟、不自行推进、不消费 rng。
## 推进入口：_advance(token, 1) 管 windup；advance_active(steps) 管 active 旋转；攻击者先递减自己的固定拍。
const LINE_WIDTH := 2.0
const FILL_ALPHA := 0.18
const DRAW_Z := 35
const VALID_SHAPES := ["line", "fan", "broken_ring", "impact", "old_path"]
const EDGE_RED := Color(1.0, 0.20, 0.16, 1.0)
const EDGE_WHITE := Color(1.0, 1.0, 1.0, 1.0)
const EDGE_AMBER := Color(1.0, 0.72, 0.25, 1.0)
const EDGE_YELLOW := Color(1.0, 0.86, 0.20, 1.0)

var attack_token := ""
var attack_id := ""
var shape := "none"
var phase := "cleared"
var windup_frames := 0
var advanced_frames := 0
var active_frames := 0
var recovery_frames := 0
var _attack: Dictionary = {}
var _origin := Vector2.ZERO
var _direction := Vector2.RIGHT
var _range := 0.0
var _width := 2.0
var _arc := 0.0
var _radius := 0.0
var _path := PackedVector2Array()
var _ended := false
var _gap_deg := 90.0
var _rotation_speed_frames := 0
var _active_elapsed := 0


func _init() -> void:
	z_index = DRAW_Z
	visible = false


func begin(token: String, id: String, origin: Vector2, direction: Vector2, path := PackedVector2Array(), row_override: Dictionary = {}, preview_frames: int = 0) -> bool:
	if token == "":
		return false
	if row_override.is_empty() and (not Data.ATTACKS.has(id) or not Data.ATTACKS[id] is Dictionary):
		return false
	if attack_token != "" and not _ended:
		return false
	var row: Dictionary = row_override if not row_override.is_empty() else Data.ATTACKS[id]
	var next_shape := String(row.get("shape", "none"))
	if not VALID_SHAPES.has(next_shape) or direction.length_squared() <= 0.0001:
		return false
	if next_shape == "old_path" and path.size() < 2:
		return false
	var next_windup := int(row.get("tell_frames", 0))
	if next_windup <= 0:
		return false
	clear()
	attack_token = token
	attack_id = id
	shape = next_shape
	_attack = row.duplicate(true)
	_origin = origin
	_direction = direction.normalized()
	_range = float(row.get("range", 0.0))
	_width = float(row.get("width", LINE_WIDTH))
	_arc = float(row.get("arc", 0.0))
	_radius = float(row.get("radius", 0.0))
	_gap_deg = float(row.get("gap_deg", 90.0))
	_rotation_speed_frames = int(row.get("rotation_speed_frames", 0))
	_path = path.duplicate()
	windup_frames = next_windup + preview_frames
	advanced_frames = preview_frames
	active_frames = int(row.get("active_frames", 0))
	recovery_frames = int(row.get("recovery_frames", 0))
	phase = "windup"
	_ended = false
	visible = true
	z_index = DRAW_Z
	queue_redraw()
	return true


func extend_windup(frames: int) -> void:
	if frames > 0 and not _ended:
		windup_frames += frames
		queue_redraw()


func lock_direction(direction: Vector2) -> void:
	if not _ended and direction.length_squared() > 0.0001:
		_direction = direction.normalized()
		queue_redraw()


func advance_active(steps: int) -> int:
	if _ended or steps <= 0 or phase != "active":
		return 0
	_active_elapsed += steps
	queue_redraw()
	return steps


func gap_center_angle() -> float:
	var base := _direction.angle()
	if _rotation_speed_frames > 0:
		return base + TAU * float(_active_elapsed) / float(_rotation_speed_frames)
	return base


func _advance(token: String, steps: int) -> int:
	if _ended or token == "" or token != attack_token or steps <= 0 or phase != "windup":
		return 0
	var applied := mini(steps, windup_frames - advanced_frames)
	if applied <= 0:
		return 0
	advanced_frames += applied
	if advanced_frames >= windup_frames:
		phase = "active"
	queue_redraw()
	return applied


func end(token: String) -> bool:
	if _ended or token == "" or token != attack_token:
		return false
	_ended = true
	phase = "ended"
	visible = false
	queue_redraw()
	return true


func clear() -> void:
	attack_token = ""
	attack_id = ""
	shape = "none"
	phase = "cleared"
	windup_frames = 0
	advanced_frames = 0
	active_frames = 0
	recovery_frames = 0
	_attack = {}
	_origin = Vector2.ZERO
	_direction = Vector2.RIGHT
	_range = 0.0
	_width = LINE_WIDTH
	_arc = 0.0
	_radius = 0.0
	_gap_deg = 90.0
	_rotation_speed_frames = 0
	_active_elapsed = 0
	_path = PackedVector2Array()
	_ended = false
	visible = false
	queue_redraw()


func _draw() -> void:
	if not visible or _ended or _attack.is_empty():
		return
	var edge := _edge_color()
	var fill := Color(edge.r, edge.g, edge.b, FILL_ALPHA)
	if String(_attack.get("class", "")) == "field":
		_draw_field_shape(fill, edge)
		return
	match shape:
		"line":
			_draw_line_shape(fill, edge)
		"fan":
			_draw_fan_shape(fill, edge)
		"broken_ring":
			_draw_broken_ring(fill, edge)
		"impact":
			_draw_impact(fill, edge)
		"old_path":
			_draw_old_path(fill, edge)


func _edge_with_alpha(color: Color) -> Color:
	var alpha := clampf(float(_attack.get("edge_alpha", 1.0)), 0.0, 1.0)
	var tint = _attack.get("edge_tint", null)
	if tint is Color:
		return Color(tint.r, tint.g, tint.b, alpha)
	return Color(color.r, color.g, color.b, alpha)


func _edge_color() -> Color:
	var guard := String(_attack.get("guard_policy", "none"))
	var attack_class := String(_attack.get("class", ""))
	if guard == "parry":
		return _edge_with_alpha(EDGE_WHITE)
	if guard == "auto":
		return _edge_with_alpha(EDGE_AMBER)
	if attack_class == "break_point":
		return _edge_with_alpha(EDGE_YELLOW)
	return _edge_with_alpha(EDGE_RED)


func _fill_closed(points: PackedVector2Array, fill: Color, edge: Color) -> void:
	if points.size() < 3:
		return
	draw_colored_polygon(points, fill)
	var outline := points.duplicate()
	outline.append(points[0])
	draw_polyline(outline, edge, LINE_WIDTH, false)


func _arc_points(radius: float, start: float, sweep: float, segments: int) -> PackedVector2Array:
	var points := PackedVector2Array()
	for i in range(segments + 1):
		var angle := start + sweep * float(i) / float(segments)
		points.append(_origin + Vector2.from_angle(angle) * radius)
	return points


func _dashed_line(from: Vector2, to: Vector2, color: Color, dash := 8.0, gap := 6.0) -> void:
	var direction := to - from
	var length := direction.length()
	if length <= 0.001:
		return
	direction /= length
	var distance := 0.0
	while distance < length:
		var end_distance := minf(distance + dash, length)
		draw_line(from + direction * distance, from + direction * end_distance, color, LINE_WIDTH, false)
		distance += dash + gap


func _dashed_path(points: PackedVector2Array, color: Color, dash := 7.0, gap := 5.0) -> void:
	for i in range(points.size() - 1):
		_dashed_line(points[i], points[i + 1], color, dash, gap)


func _arrow(from: Vector2, to: Vector2, color: Color, size := 7.0) -> void:
	var direction := to - from
	if direction.length_squared() <= 0.001:
		return
	direction = direction.normalized()
	draw_line(from, to, color, LINE_WIDTH, false)
	var side := direction.orthogonal() * size * 0.5
	var base := to - direction * size
	_fill_closed(PackedVector2Array([to, base + side, base - side]), Color(color.r, color.g, color.b, FILL_ALPHA), color)


func _draw_line_shape(fill: Color, edge: Color) -> void:
	var end := _origin + _direction * _range
	var side := _direction.orthogonal() * _width * 0.5
	_fill_closed(PackedVector2Array([_origin - side, end - side, end + side, _origin + side]), fill, edge)
	_dashed_line(_origin - side, end - side, edge)
	_dashed_line(_origin + side, end + side, edge)
	_dashed_line(_origin + _direction * 8.0, end - _direction * 8.0, edge, 5.0, 9.0)
	_arrow(_origin + _direction * _range * 0.62, _origin + _direction * _range * 0.78, edge, 9.0)


func _draw_fan_shape(fill: Color, edge: Color) -> void:
	var center_angle := _direction.angle()
	var half_arc := deg_to_rad(_arc * 0.5)
	var points := PackedVector2Array()
	if _arc >= 359.9:
		points = _arc_points(_range, 0.0, TAU, 48)
	else:
		points.append(_origin)
		points.append_array(_arc_points(_range, center_angle - half_arc, half_arc * 2.0, 36))
	_fill_closed(points, fill, edge)
	if _arc >= 359.9:
		_dashed_path(_arc_points(_range, 0.0, TAU, 48), edge)
		for i in range(4):
			var angle := float(i) * TAU / 4.0
			_arrow(_origin + Vector2.from_angle(angle) * _range * 0.68, _origin + Vector2.from_angle(angle) * _range * 0.84, edge)
	else:
		_dashed_path(_arc_points(_range, center_angle - half_arc, half_arc * 2.0, 36), edge)
		_dashed_line(_origin, _origin + Vector2.from_angle(center_angle - half_arc) * _range, edge)
		_dashed_line(_origin, _origin + Vector2.from_angle(center_angle + half_arc) * _range, edge)
		for i in range(3):
			var angle := center_angle - half_arc * 0.66 + half_arc * 0.66 * float(i)
			_arrow(_origin + Vector2.from_angle(angle) * _range * 0.58, _origin + Vector2.from_angle(angle) * _range * 0.76, edge)
	if String(_attack.get("guard_policy", "")) == "parry":
		draw_arc(_origin, _range * 0.90, 0.0, TAU, 48, _edge_with_alpha(EDGE_WHITE), LINE_WIDTH, false)
		var diamond := PackedVector2Array([_origin + Vector2(0, -7), _origin + Vector2(7, 0), _origin + Vector2(0, 7), _origin + Vector2(-7, 0)])
		_fill_closed(diamond, Color(1, 1, 1, FILL_ALPHA), _edge_with_alpha(EDGE_WHITE))


func _draw_field_shape(fill: Color, edge: Color) -> void:
	for i in 4:
		var angle := float(i) * TAU / 4.0 + PI * 0.25
		var direction := Vector2.from_angle(angle)
		_dashed_line(_origin + direction * 10.0, _origin + direction * _range, edge, 10.0, 6.0)
		_arrow(_origin + direction * _range * 0.55, _origin + direction * _range * 0.78, edge, 8.0)
	draw_arc(_origin, _range, 0.0, TAU, 48, edge, LINE_WIDTH, false)


func _draw_broken_ring(fill: Color, edge: Color) -> void:
	var gap := deg_to_rad(_gap_deg)
	var start := gap_center_angle() + gap * 0.5
	var sweep := TAU - gap
	var outer := _arc_points(_radius, start, sweep, 48)
	var inner := _arc_points(_radius * Data.RING_INNER_RATIO, start, sweep, 48)
	inner.reverse()
	var ring := outer.duplicate()
	ring.append_array(inner)
	_fill_closed(ring, fill, edge)
	_dashed_path(outer, edge)
	_dashed_path(inner, edge, 5.0, 7.0)
	for angle in [start, start + sweep]:
		draw_line(_origin + Vector2.from_angle(angle) * _radius * Data.RING_INNER_RATIO, _origin + Vector2.from_angle(angle) * _radius, _edge_with_alpha(EDGE_WHITE), LINE_WIDTH, false)
	var cross := _radius * 0.16
	draw_line(_origin - Vector2(cross, cross), _origin + Vector2(cross, cross), edge, LINE_WIDTH, false)
	draw_line(_origin + Vector2(-cross, cross), _origin + Vector2(cross, -cross), edge, LINE_WIDTH, false)


func _draw_impact(fill: Color, edge: Color) -> void:
	var circle := _arc_points(_radius, 0.0, TAU, 48)
	_fill_closed(circle, fill, edge)
	_dashed_path(circle, edge, 6.0, 6.0)
	var cross := _radius * 0.42
	draw_line(_origin - Vector2(cross, 0), _origin + Vector2(cross, 0), edge, LINE_WIDTH, false)
	draw_line(_origin - Vector2(0, cross), _origin + Vector2(0, cross), edge, LINE_WIDTH, false)
	var shadow := _origin + Vector2(0, -_radius - 12.0)
	draw_arc(shadow, _radius * 0.32, 0.0, TAU, 32, edge, LINE_WIDTH, false)
	_dashed_line(shadow + Vector2(0, _radius * 0.32), _origin - Vector2(0, _radius), edge, 4.0, 5.0)
	for i in range(4):
		var angle := float(i) * TAU / 4.0 + PI * 0.25
		var direction := Vector2.from_angle(angle)
		draw_line(_origin + direction * _radius * 0.82, _origin + direction * _radius, edge, LINE_WIDTH, false)


func _draw_old_path(fill: Color, edge: Color) -> void:
	if _path.size() < 2:
		return
	for i in range(_path.size() - 1):
		var from := _path[i]
		var to := _path[i + 1]
		var direction := to - from
		if direction.length_squared() <= 0.001:
			continue
		direction = direction.normalized()
		var side := direction.orthogonal() * _width * 0.5
		_fill_closed(PackedVector2Array([from - side, to - side, to + side, from + side]), fill, edge)
		var middle := (from + to) * 0.5
		_arrow(middle - direction * 7.0, middle + direction * 7.0, edge, 7.0)
	_dashed_path(_path, edge, 8.0, 7.0)
