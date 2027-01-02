extends StaticBody2D
## 秘密房裂纹墙：只有炸弹能炸开（子弹无效），炸开后重建成正常门。

var dir := Vector2i.ZERO
var hp := 1  # 一颗炸弹就能开

var _sprite: Sprite2D

# SPR105 票2 判收尾微修③：墙行齐平贴图条（横 48×16／竖 16×48）・static 缓存跨实例复用
static var _strip_h_tex: ImageTexture = null
static var _strip_v_tex: ImageTexture = null


func _ready() -> void:
	collision_layer = 64
	collision_mask = 0
	add_to_group("secret_walls")

	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(46, 30)
	shape.shape = rect
	add_child(shape)

	_sprite = Sprite2D.new()
	# 纯表现替换・⛔ rng・dir==ZERO（B9 探针裸建）走横条分支安全走完
	var strips: Array = _secret_strips()
	if strips[0] == null:
		_sprite.texture = Assets.g("secret_wall")
		_sprite.scale = Vector2(1.5, 1.0)
	else:
		_sprite.texture = strips[1] if dir.x != 0 else strips[0]
		_sprite.scale = Vector2.ONE
		_sprite.position = Vector2(4.0 * dir.x, 4.0 * dir.y)
	add_child(_sprite)


## 用瓦片图 (3,2) 墙砖拼 48×16 横条与 16×48 竖条（3 连砖与墙行无缝齐平）＋硬编码细裂纹。
## 裂纹坐标全硬编码（⛔ 任何随机源）；取不到源图返回 [null, null] 由调用方回退旧贴图。
static func _secret_strips() -> Array:
	if _strip_h_tex != null:
		return [_strip_h_tex, _strip_v_tex]
	var src := Assets.T_TILES.get_image()
	if src == null or src.is_empty():
		return [null, null]
	var cell: Image = src.get_region(Rect2i(48, 32, 16, 16))
	var h := Image.create(48, 16, false, Image.FORMAT_RGBA8)
	var v := Image.create(16, 48, false, Image.FORMAT_RGBA8)
	for i in 3:
		h.blit_rect(cell, Rect2i(0, 0, 16, 16), Vector2i(i * 16, 0))
		v.blit_rect(cell, Rect2i(0, 0, 16, 16), Vector2i(0, i * 16))
	var crack := Color8(52, 47, 42, 255)
	# 横条＝沿 x=23..25 之字形 y=2→13 共 8 点・竖条＝转置（x∈2..13, y∈23..25）
	var pts_h: Array = [Vector2i(23, 2), Vector2i(24, 3), Vector2i(25, 5), Vector2i(24, 6),
		Vector2i(23, 8), Vector2i(24, 10), Vector2i(25, 12), Vector2i(24, 13)]
	for p in pts_h:
		h.set_pixel(p.x, p.y, crack)
		v.set_pixel(p.y, p.x, crack)
	_strip_h_tex = ImageTexture.create_from_image(h)
	_strip_v_tex = ImageTexture.create_from_image(v)
	return [_strip_h_tex, _strip_v_tex]


## 只有爆炸会调用这里
func bomb_hit() -> void:
	hp -= 1
	_sprite.modulate = Color(2.2, 1.7, 1.4)
	get_tree().create_timer(0.08, false, true).timeout.connect(func() -> void:
		if is_instance_valid(_sprite):
			_sprite.modulate = Color.WHITE)
	if hp <= 0:
		Game.main.reveal_secret(dir)
		queue_free()
