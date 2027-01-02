class_name Bullet
extends Area2D
## 双向子弹：friendly=true 打虫，false 打玩家。
## 支持武器参数：射程(life)、爆炸弹(explosive)、弹墙(bounce)、冰冻(frost)。
## SPR7 局外解锁武器行为：追踪(homing)、电弧(arc)、集束分裂(cluster)。

const ExplosionScript := preload("res://scripts/explosion.gd")

var vel := Vector2.ZERO
var dmg := 1.0
var friendly := true
var pierce := 0
var explosive := 0.0
var bounce := 0
var frost := 0.0
var crit := false          # 这一发是否暴击（致命共振 mx_critboom 用）
var crit_boom := false     # 玩家是否持有「致命共振」→ 暴击时在命中点引爆
var homing := false         # 蜂群导弹 mw_swarm：自动追踪最近敌人
var arc := 0               # 电弧发射器 mw_arc：命中后连锁跳数
var cluster := 0           # 集束榴弹 mw_cluster：爆炸时分裂的小弹数
var attack_id := ""       # R106 攻击语义；不进入 setup 的 17 个行为参位
var _life := 1.4
var _prev_pos := Vector2.ZERO
## SPR105 票1 B：弹体视觉参数（setup 入参真正生效；⛔ 不动速度/伤害/碰撞半径/寿命任何数值）
var _tint := Color.WHITE
var _scale_f := 1.0
## SPR105 票1 B：确定性小像素弹体纹理缓存（键＝敌我＋tint 8bit 色；同色同向仅几档，跨子弹跨场景复用 ImageTexture）
static var _tex_cache: Dictionary = {}
## 敌弹统一识别色：深紫描边＋品红环＋亮芯（芯色随 tint 微调；朱砂笔橘红 (1.0,0.62,0.25) 同屏一眼可分）
const _ENEMY_RIM := Color(0.92, 0.28, 0.88)
const _ENEMY_OUTLINE := Color(0.16, 0.06, 0.19)


func setup(pos: Vector2, dir: Vector2, speed: float, dmg_v: float, friendly_v: bool,
		tint: Color, scale_f: float, pierce_v: int, explosive_v := 0.0, life_v := 1.4,
		bounce_v := 0, frost_v := 0.0, crit_v := false, crit_boom_v := false,
		homing_v := false, arc_v := 0, cluster_v := 0) -> void:
	position = pos
	_prev_pos = pos
	vel = dir * speed
	dmg = dmg_v
	friendly = friendly_v
	pierce = pierce_v
	explosive = explosive_v
	bounce = bounce_v
	frost = frost_v
	crit = crit_v
	crit_boom = crit_boom_v
	homing = homing_v
	arc = arc_v
	cluster = cluster_v
	_tint = tint
	_scale_f = scale_f if scale_f > 0.0 else 1.0
	rotation = dir.angle()
	_life = life_v if life_v > 0.0 else 1.4


## S40-a／V-S1｜「这发敌弹是不是刃风扫得掉的漂浮死物」的**单一真源**（实稿 §2.1）。
## 🔴 纯 getter：零副作用、⛔ 读私有 `_life`（上面那句 `life_v if life_v > 0.0 else 1.4` 的兜底
##    没回填进 `life_v`，读它等于读一个未定义的口径）、⛔ 在生产侧与探针 oracle 之外另写内联条件
##    （M-5 唯一豁免的就是本函数；散写＝S33「净化门槛那行复制 3 份」那类假绿）。
## 七个行为位任一非零＝这发弹携带机制（穿甲/爆炸/弹墙/冰冻/追踪/连锁/裂变），不属于"死物"。
func is_sweepable() -> bool:
	return (not friendly and pierce == 0 and explosive == 0.0 and bounce == 0
		and frost == 0.0 and not homing and arc == 0 and cluster == 0)


func _ready() -> void:
	if friendly:
		collision_layer = 8
		collision_mask = 1 | 4 | 64
	else:
		collision_layer = 16
		collision_mask = 1 | 2
		add_to_group("enemy_bullets")  # 环绕护盾（主动遗物）的摧毁目标
	monitoring = true

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 3.0
	shape.shape = circle
	add_child(shape)

	var s := Sprite2D.new()
	s.texture = _bullet_texture(friendly, _tint)
	s.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	s.scale = Vector2.ONE * _scale_f
	# 敌弹＝正菱形珠：sprite 反向抵消节点 rotation（⛔ 旋转成方块/斜相框）；我方圆形珠旋转无碍
	s.rotation = -rotation
	add_child(s)
	body_entered.connect(_on_body_entered)


## SPR105 票1 B：确定性逐像素弹体（缓存复用）。
## 尺寸以碰撞圆（radius 3.0 世界 px ⇒ D=6 世界 px）为准：我方 8×8 圆珠（描边外径 8px=1.333D・主色体径 6px=1.00D・2×2 亮芯），
## 敌方 9×9 同心菱形（scale_f 0.85 ⇒ 描边外径 7.65px=1.275D・品红环+亮芯对径 5.95px≈0.99D）。
static func _bullet_texture(friendly_v: bool, tint: Color) -> ImageTexture:
	var key := ("F" if friendly_v else "E") + tint.to_html(false)
	if _tex_cache.has(key):
		return _tex_cache[key]
	var img: Image
	if friendly_v:
		img = Image.create(8, 8, false, Image.FORMAT_RGBA8)
		img.fill(Color(0, 0, 0, 0))
		var body := Color(tint.r, tint.g, tint.b, 1.0)
		var core := tint.lerp(Color(1, 1, 1), 0.72)
		core.a = 1.0
		var edge := Color(tint.r * 0.30, tint.g * 0.22, tint.b * 0.20, 1.0)
		for y in 8:
			for x in 8:
				var dx := float(x) - 3.5
				var dy := float(y) - 3.5
				var r := sqrt(dx * dx + dy * dy)
				if r <= 1.5:
					img.set_pixel(x, y, core)
				elif r <= 3.2:
					img.set_pixel(x, y, body)
				elif r <= 4.1:
					img.set_pixel(x, y, edge)
	else:
		img = Image.create(9, 9, false, Image.FORMAT_RGBA8)
		img.fill(Color(0, 0, 0, 0))
		var ecore := tint.lerp(Color(1, 1, 1), 0.55)
		ecore.a = 1.0
		var rim := Color(_ENEMY_RIM.r, _ENEMY_RIM.g, _ENEMY_RIM.b, 1.0)
		var outl := Color(_ENEMY_OUTLINE.r, _ENEMY_OUTLINE.g, _ENEMY_OUTLINE.b, 1.0)
		for y in 9:
			for x in 9:
				var md := absi(x - 4) + absi(y - 4)
				if md <= 1:
					img.set_pixel(x, y, ecore)
				elif md <= 3:
					img.set_pixel(x, y, rim)
				elif md <= 4:
					img.set_pixel(x, y, outl)
	var tex := ImageTexture.create_from_image(img)
	_tex_cache[key] = tex
	return tex


func _physics_process(delta: float) -> void:
	_prev_pos = position
	# 蜂群导弹（mw_swarm）：朝最近的敌人缓慢转向
	if homing and friendly:
		var t := _nearest_enemy()
		if t != null:
			var want := (t.global_position - position).normalized()
			vel = vel.lerp(want * vel.length(), clampf(delta * 6.0, 0.0, 1.0))
			rotation = vel.angle()
	position += vel * delta
	_life -= delta
	if _life <= 0.0:
		queue_free()


func _on_body_entered(body: Node) -> void:
	_handle_hit.call_deferred(body)


func _handle_hit(body: Node) -> void:
	if not is_inside_tree():
		return
	# 弹墙（遗物弹射弹壳）：用射线取法线反射
	if body is TileMapLayer and bounce > 0 and friendly:
		var space := get_world_2d().direct_space_state
		var q := PhysicsRayQueryParameters2D.create(_prev_pos, position)
		q.collision_mask = 1
		var hit := space.intersect_ray(q)
		var n := Vector2.UP
		if hit.has("normal"):
			n = hit["normal"]
		vel = vel.bounce(n)
		position = _prev_pos
		bounce -= 1
		return
	if friendly:
		if body.is_in_group("enemies"):
			body.take_damage(dmg, vel.normalized(), false)
			if is_instance_valid(Game.main.player):
				var pl = Game.main.player
				if pl.chain_chance > 0.0 and Game.rng.randf() < pl.chain_chance:
					_chain(global_position, dmg * 0.45, body)
				if pl.poison_chance > 0.0 and Game.rng.randf() < pl.poison_chance and body.has_method("apply_poison"):
					body.apply_poison(2.0, 3.0)
				# 火力套装：命中处小范围溅射
				if pl.set_fire:
					_splash(global_position, dmg * 0.35)
			# 致命共振（mx_critboom）：暴击时在命中点引爆，爆炸 = 子弹伤害 60%
			if crit and crit_boom:
				Game.main.explode(global_position, 42.0, dmg * 0.6, false)
			# 电弧发射器（mw_arc）：命中时向附近敌人放电，连锁 3 次、每跳衰减 30%
			if arc > 0:
				_arc_chain(global_position, dmg, body, arc)
			if frost > 0.0 and Game.rng.randf() < frost:
				body.apply_slow(0.6, 2.0)
			if explosive > 0.0:
				# 集束榴弹（mw_cluster）：爆炸前分裂出 3 枚小弹
				if cluster > 0:
					_split_cluster(dmg)
				Game.main.explode(global_position, 34.0 + 10.0 * explosive, dmg * 0.8, false)
				queue_free()
				return
			if pierce > 0:
				pierce -= 1
				return
		elif body.is_in_group("crates"):
			body.crate_take_damage(dmg)
			if explosive > 0.0:
				if cluster > 0:
					_split_cluster(dmg)
				Game.main.explode(global_position, 34.0 + 10.0 * explosive, dmg * 0.8, false)
	else:
		if body.is_in_group("player"):
			body.take_damage(int(dmg), global_position - vel.normalized() * 4.0, null, attack_id)
	_impact()


## 最近的活着的敌人（追踪用）
func _nearest_enemy() -> Node2D:
	var best: Node2D = null
	var best_d := 260.0
	for e in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(e) or e.dead:
			continue
		var d: float = e.global_position.distance_to(global_position)
		if d < best_d:
			best_d = d
			best = e
	return best


## 火力套装：命中处小范围溅射
func _splash(from: Vector2, dmg_v: float) -> void:
	for e in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(e) or e.dead:
			continue
		if e.global_position.distance_to(from) > 44.0:
			continue
		e.take_damage(dmg_v, (e.global_position - from).normalized(), false)


## 连锁闪电：命中后找最近的另一个敌人补一段伤害
func _chain(from: Vector2, dmg_v: float, exclude: Node) -> void:
	var best: Node2D = null
	var best_d := 130.0
	for e in get_tree().get_nodes_in_group("enemies"):
		if e == exclude or not is_instance_valid(e) or e.dead:
			continue
		var d: float = e.global_position.distance_to(from)
		if d < best_d:
			best_d = d
			best = e
	if best == null:
		return
	best.take_damage(dmg_v, (best.global_position - from).normalized(), false)
	var ex := ExplosionScript.new()
	ex.setup("spark", 0.5, false)
	ex.position = best.global_position
	ex.modulate = Color(0.6, 0.95, 1.0)
	get_parent().add_child(ex)


## 电弧发射器（mw_arc）：命中后向附近敌人放电，连锁 jumps 次、每跳衰减 30%
func _arc_chain(from: Vector2, dmg_v: float, exclude: Node, jumps: int) -> void:
	var cur := from
	var src := exclude
	var d := dmg_v
	for _j in jumps:
		var best: Node2D = null
		var best_d := 150.0
		for e in get_tree().get_nodes_in_group("enemies"):
			if e == src or not is_instance_valid(e) or e.dead:
				continue
			var dd: float = e.global_position.distance_to(cur)
			if dd < best_d:
				best_d = dd
				best = e
		if best == null:
			return
		best.take_damage(d, (best.global_position - cur).normalized(), false)
		var ex := ExplosionScript.new()
		ex.setup("spark", 0.5, false)
		ex.position = best.global_position
		ex.modulate = Color(0.5, 0.8, 1.0)
		get_parent().add_child(ex)
		cur = best.global_position
		src = best
		d *= 0.7


## 集束榴弹（mw_cluster）：命中爆炸后分裂出 3 枚小弹（伤害 40%、速度 220）
func _split_cluster(dmg_v: float) -> void:
	for i in 3:
		var ang := TAU * float(i) / 3.0 + Game.rng.randf() * 0.4
		var b := Bullet.new()
		b.setup(global_position, Vector2.from_angle(ang), 220.0, dmg_v * 0.4, true,
			Color(1.0, 0.75, 0.35), 0.7, 0, 0.0, 0.5, 0, 0.0)
		get_parent().add_child(b)


func _impact() -> void:
	var ex := ExplosionScript.new()
	ex.setup("spark", 0.35, vel.x < 0.0)
	ex.position = global_position
	ex.z_index = 45
	get_parent().add_child(ex)
	queue_free()
