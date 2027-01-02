class_name Slug
extends CharacterBody2D
## 敌人：数值与行为由 Data.ENEMIES 驱动。
## ai: chase 追击 / erratic 飘忽 / spitter 风筝 / turret 定点 / bomber 自爆 /
##     leap 蓄力突进 / summon 召唤 / boss 冲锋+弹幕+召唤

## R112 s407 借寿鬼：固定拍状态机；白弧复用 parry_strike，零新增随机。
const CONTRACT := 36
const POSSESSED := 360
const RELEASE := 18
const STAGGER := 48
const SHORTEN := 60
const MAX_SHORTEN := 3
## 停走切档阈值（世界像素/秒）：move_and_slide 之后现读 velocity，撞墙顶死即归零。
const LOCOMOTION_STOP_EPS := 0.5
## SPR101 票5・腿一 C2 名册登记的击退缺省档（**纯命名**・⛔ 调大调小）：`take_damage()` 的默认参值
## ＝编译期常数・进不了 `game_state.gd` 那张表（autoload 实例名不是常数・反向引用又成环），
## 故真源留在本件、名册只登记名与落点。面值＝HEAD 那行默认参的 `60.0` 逐字照抄（⛔ 改数）。
const KNOCK_DEFAULT := 60.0

signal life_borrow_started(source, frames)
signal life_borrow_shortened(source, frames, count)
signal life_borrow_ended(source)

var life_borrow_state := "DORMANT"
var life_borrow_frames_left := 0
var life_borrow_shorten_count := 0
var life_borrow_locked_dir := Vector2.ZERO
var _life_borrow_tell_token := ""

var signature_mode := ""
var signature_attack_id := "parry_strike"
var signature_break_id := "break_point"
var _signature_cycle := 0
var _signature_age_frames := 0
var _signature_echo_ready := false
var _signature_echo_active := false
var _signature_echo_dir := Vector2.ZERO
var _signature_echo_amount := 0.0
var _signature_echo_crit := false
var _signature_repair_left := 0
var _signature_repair_done := 0
var _signature_mirror_broken := false
var _signature_bag_broken := false
var _signature_vines_left := 0
var _signature_phase := "idle"
var _signature_windup_left := 0
var _signature_recovery_left := 0
var _signature_cd := 30
var _signature_effect_left := 0
var _signature_current_attack := ""
var _signature_locked_dir := Vector2.RIGHT
var _signature_hit_done := false
var _signature_tell_token := ""


var variant := "rusher"
var hp := 3.0
var max_hp := 3.0
var speed := 50.0
var dmg := 1
var xp_value := 1
var score_value := 10
var dead := false
var affix := ""
var shield_hits := 0
var defuser := false            # F3 拆弹单位：优先追近并拆除玩家炸弹
var _mender_cfg := {}           # F3 治疗词缀配置（空 = 非治疗者）
var _heal_t := 0.0

var _cfg: Dictionary = {}
var _knock := Vector2.ZERO
var _hurt_on := false   # SPR49 §H427・hurt 段占线闩（运行态・⛔ 进存档・⛔ 进残尸 R1-R8 判定面・⛔ 新 rng 消费）
var _act_on := false    # SPR50 T020・三动作段占线闩（运行态・⛔ 进存档・⛔ 进残尸 R1-R8 判定面・⛔ 进 E1 指纹串・⛔ 新 rng 消费）
var _act_name := ""     # 当前占线槽名・唯一尺口＝置闩时写入的动画名（复位现读 sprite.animation・⛔ 另立名册／另起一份尺）
var _act_seq := 0       # 敌体「攻击成立」奇偶计数（裁② 甲＝照 :874 先例形制・⛔ 引 Game.combo・⛔ 进存档・⛔ hurt 侧清）
var _hit_cd := 0.0
var _shoot_cd := 2.0
var _summon_cd := 6.0
var _primed := false
var _prime_t := 0
var _dash_cd := 4.5
var _dash_t := 0.0
var _dash_dir := Vector2.ZERO
## R106 WP3a：特殊攻击只走固定拍；旧 _dash_cd/_dash_t 保留作兼容投影。
var _r106_attack_phase := "idle"
var _r106_attack_token := ""
var _r106_windup_left := 0
var _r106_active_left := 0
var _r106_recovery_left := 0
var _r106_locked_dir := Vector2.ZERO
var _r106_hit_targets := {}
var _r106_prev_position := Vector2.ZERO
var _r106_dash_moved := false
var _r106_blast_token := ""
var _r106_ai_checked := 0
var _r106_ai_failed := 0
var _slow_mult := 1.0
var _slow_t := 0.0
var _stun_t := 0.0     # S40-c／C1：眩晕剩余（秒，FIXED_DT 递减）。⛔ 进存档、⛔ 进 E1 指纹串
var _phase := 0.0
var _bob := 0.0
var _face := Vector2.RIGHT
var _echo_t := 0.0   # F3/B 回响：镜像/突进周期计时（E6 固定步）
var _poison_t := 0.0
var _poison_dps := 0.0
var _poison_acc := 0.0
var sprite: AnimatedSprite2D
var _shadow: Sprite2D
var _life_borrow_overlay: Sprite2D
## SPR54 Z1甲・尺度接线分工＝**self 只承担逻辑缩**（`data.gd` 在册 cfg）・**sprite 承担显示补偿**（32／格径）＝与主角 `player.gd:267` 同构。
## 单一出处＝`Assets.monster_display_scale(1.0, 格径)`（＝系数）・⛔ 新增第二份尺度表／常量・⛔ 就地猜代次・⛔ 在两处各乘同一个数
var _vis_scale := 1.0
var _hit_shape: CollisionShape2D


func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	collision_layer = 4
	collision_mask = 1 | 4
	add_to_group("enemies")

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 9.0
	shape.shape = circle
	add_child(shape)
	_hit_shape = shape

	_shadow = Sprite2D.new()
	_shadow.texture = Assets.T_GROUND_SHADOW
	_shadow.position = Vector2(0, 12 * _vis_scale)
	_shadow.z_index = -1
	add_child(_shadow)

	sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = _frames_for(variant)
	sprite.play("walk")
	add_child(sprite)
	_ensure_life_borrow_overlay()
	if OS.get_environment("SMOKE_R106_AI") != "":
		call_deferred("_smoke_r106_ai_probe")


func _frames_for(id: String) -> SpriteFrames:
	var c: Dictionary = Data.ENEMIES.get(id, {})
	if c.get("atlas", "") == "slug":
		return Assets.slug_frames(int(c.get("row", 0)))
	return Assets.monster_frames(String(c.get("tex", "goblin")))


## SPR48 §九补 改点四・显示尺度格径的**现读**入口（⛔ 新增尺度常量／尺度表・⛔ 读 MONSTER_WALK_CELL）
## 依据＝本仓不变量「怪物条带恒单行・格恒正方形」⇒ 帧贴图（AtlasTexture 区域）的高 == 格径；walk 档恒由 _frames_for 产出
## ⛔ 按文件名猜代次・⛔ 就地兜底；拿不到帧即返回 0 ⇒ Assets.monster_display_scale 原样退回在册值（显形于 [SMOKE-RESIDUE-SCALE] 的 格径=0）
func _display_cell(sf: SpriteFrames) -> int:
	if sf == null or not sf.has_animation("walk") or sf.get_frame_count("walk") <= 0:
		return 0
	var t: Texture2D = sf.get_frame_texture("walk", 0)
	if t == null:
		return 0
	return int(t.get_height())


## SPR54 Z1甲・尺度接线**唯一入口**（setup 三处共用＝原 :259／:282／:331 同一条式）・改后世界受击半径＝9.0×cfg（与 32 代同值）
## 净显示缩放仍＝cfg×32/格径（＝改前 `slug.scale` 一字不差）・故屏上尺寸逐像素不变；差异只在**受击框不再随降显减半**
## ⛔ 在别处再乘一次 `_vis_scale`（＝双补偿硬伤）・⛔ 把 32／格径写成本文件常量
func _apply_display_scale(id: String) -> void:
	_vis_scale = Assets.monster_display_scale(1.0, _display_cell(_frames_for(id)))
	scale = Vector2.ONE * float(_cfg["scale"])
	if is_instance_valid(sprite):
		sprite.scale = Vector2.ONE * _vis_scale
	if is_instance_valid(_shadow):
		_shadow.position = Vector2(0, 12 * _vis_scale)
		_shadow.scale = Vector2.ONE * _vis_scale


## SPR54 Z1甲／Z5・世界受击半径＝**现读**在册形状半径 × self 缩放（＝9.0×cfg）・⛔ 另立第二份 9.0・⛔ 拿 cfg 反算
func hit_radius_world() -> float:
	if _hit_shape == null or not is_instance_valid(_hit_shape):
		return 0.0
	var sh := _hit_shape.shape as CircleShape2D
	if sh == null:
		return 0.0
	return float(sh.radius) * global_transform.get_scale().x


## SPR54 Z3・接触伤害门＝半径和（世界受击圆 + 玩家 r7.0）・主窗裁语字面值＝9.0×cfg+7.0
## 🔴 门序幅度按家 12.4（mini cfg0.6）→28.6（cfg2.4）＝「形状相触即伤」是本意・⛔ 另加 cap／分档（§H667 补条②）
## ⛔ 动 boss.gd:218 的 22.0・⛔ 动 :860 冲锋胶囊那条 `+ 7.0` 镜像（裁-226 作废＝照旧）
func contact_gate() -> float:
	return hit_radius_world() + 7.0


## SPR54 Z5・本具的**显示**尺度＝self 逻辑缩 × sprite 显示补偿（＝改前 `slug.scale.x` 的取值）・给 R12 对偶口用
## 🔴 ⛔ 现读 `sprite.scale.x`（受击压扁 0.8／1.0 写在 sprite 级＝瞬时态）・本口只读 `_vis_scale` 底值
func display_world_scale() -> float:
	return scale.x * _vis_scale


## 停走切档：挂了 `<名>_idle.png` 的怪才有 idle 这一拍，站定播 idle、走动播 walk。
## ⛔ 无 idle 档的怪（含游魂图集单位）在此早退＝维持今日「永远播 walk」的行为；
## ⛔ 不碰 flip_h／bob；⛔ 覆盖 die——死亡在 _die 里 play("die") 且 dead=true，本函数见 dead 即退。
func _sync_locomotion() -> void:
	if sprite == null or dead:
		return
	var sf: SpriteFrames = sprite.sprite_frames
	if sf == null or not sf.has_animation("idle"):
		return
	# SPR49 §H427・受击段首查（实稿 §二.3＝调度只在这函数增一态・⛔ 新计时体系・⛔ _process 轮询补帧）
	# 🔴 上面「见 dead 即退」原行不动＝hurt 永不被死覆盖、也永不掩盖死亡的硬条款；信号到期置闩归零后
	#    sprite.animation=="hurt" 既非 idle 也非 walk ⇒ 下面按速度自然回原轨（⛔ 在此补写回原动画＝第二份尺）
	# 🔴 首次 play 时接一次 sprite.animation_finished（⛔ 重复连接＝is_connected 现读）・播完信号置闩＝整段播完
	# 🔴 该信号 0 参（§H431 P2′ 实测）・回调只接一次且常驻（⛔ 每次 play 重接＝重复连接噪声）・非 hurt 播完在回调内现读挡掉
	if _hurt_on and sf.has_animation("hurt"):
		if sprite.animation != "hurt":
			if not sprite.animation_finished.is_connected(_on_hurt_finished):
				sprite.animation_finished.connect(_on_hurt_finished)
			sprite.play("hurt")
		return
	# SPR50 T020・三动作段（实稿 §四 排序＝死＞受击＞**三动作**＞走／立・⛔ 另起调度点・⛔ _process 轮询补帧）
	# 🔴 无件家＝has_animation 假即自然落回走／立原轨＝⛔ 单帧回落（同 hurt 现例）・闩的复位权全交给 _on_act_finished
	if _act_on and _act_name != "" and sf.has_animation(_act_name):
		if sprite.animation != _act_name:
			if not sprite.animation_finished.is_connected(_on_act_finished):
				sprite.animation_finished.connect(_on_act_finished)
			sprite.play(_act_name)
		return
	var target := "idle" if velocity.length() < LOCOMOTION_STOP_EPS else "walk"
	if sprite.animation != target:
		sprite.play(target)


## SPR49 §H431・C1 终裁＝hurt 段唯一复位源＝sprite.animation_finished（⛔ SceneTree 计时器）・
## 非 hurt 的播完信号（die／借命等）一律忽略＝闩不会被别的动画抢着复位；只置闩・⛔ 回调内写 sprite 状态（读现值不算）。
## 🔴 §H431 P2′ 实测补丁＝本引擎 AnimatedSprite2D.animation_finished 是 0 参信号（先例 explosion.gd:25 接 queue_free）・
## 带形参的 callable＝引擎报「Method expected 1 argument(s), but called with 0」且回调不执行＝闩永不复位・
## 故判据改现读 sprite.animation（非循环播完时该值仍是 "hurt"＝与 anim_name 同一事实・⛔ 另立一份尺）。
func _on_hurt_finished() -> void:
	if String(sprite.animation) == "hurt":
		_hurt_on = false


## SPR50 T020・三动作段唯一复位源＝同一个 sprite.animation_finished（⛔ SceneTree 计时器／create_timer／Game.safe_delay：
## hitstop 期 entities.process_mode=DISABLED＝动画不推进而计时器照走＝截尾・与 hurt §H431 C1 同一裁）。
## 🔴 各槽自名匹配才清＝以 sprite.animation 现读值比对**本闩自己写入的那一名**（⛔ 第二份名册）・非本槽播完一律忽略；
## 三件皆 loop=false（assets.gd:290 注册）・非循环播完时 sprite.animation 仍是该名＝与 _act_name 同一事实・⛔ 回调内写 sprite 状态。
func _on_act_finished() -> void:
	if _act_name != "" and String(sprite.animation) == _act_name:
		_act_on = false
		_act_name = ""


## SPR50 T020・置闩唯一入口（三处调用＝接触 :446／冲锋 windup／远程爆发・⛔ 判定式逐字不动・只在既有出口之后追加一行）。
## 裁② 甲＝奇偶计数在本家运行态 _act_seq 自计（照 :874 先例形制・⛔ 引 Game.combo・⛔ 进存档）：
##   第 1/3/5 次「攻击成立」播该时刻的原生槽（attack／skill）、第 2/4/6 次改播 combo（裁③ 甲＝远程爆发同奇偶）。
## 重入不重启＝照 hurt :1176「not _hurt_on」形制（密集溅射下动画不抽搐）・无件家不置闩＝⛔ 让闩悬着（A6 负例）。
func _set_act(primary: String) -> void:
	_act_seq += 1
	if _act_on or dead:
		return
	var pick := primary if _act_seq % 2 == 1 else "combo"
	if sprite == null or not is_instance_valid(sprite):
		return
	var sf: SpriteFrames = sprite.sprite_frames
	if sf == null or not sf.has_animation(pick):
		return
	_act_on = true
	_act_name = pick


## SPR50 T020・复位面四处（setup 头／借命重绑／签名重绑／setup 尾＝与 _hurt_on 同侧・§H431 P3 形制）。
func _reset_act_state() -> void:
	_act_on = false
	_act_name = ""
	_act_seq = 0


func _ensure_life_borrow_overlay() -> void:
	if variant != "jie_shou" or sprite == null:
		return
	if is_instance_valid(_life_borrow_overlay):
		return
	_life_borrow_overlay = Sprite2D.new()
	_life_borrow_overlay.texture = Assets.T_JIE_SHOU_OVERLAY
	_life_borrow_overlay.z_index = 1
	sprite.add_child(_life_borrow_overlay)


func setup(id: String, wave: int, floor_num := 1, affix_id := "") -> void:
	if not Data.ENEMIES.has(id):
		Dev.err("slug", "未知敌人：%s（已回退地精）" % id)
		id = "goblin"
	variant = id
	_hurt_on = false   # §H431 P3・H5 复位面（setup 头＝含探针构造的未入树实例）・⛔ 进存档
	_reset_act_state()   # T020・三动作复位面①（与 _hurt_on 同侧）
	if id == "jie_shou":
		_cfg = Data.ENEMIES[id].duplicate()
		max_hp = 4.0
		hp = 4.0
		speed = 36.0
		dmg = 0
		xp_value = 0
		score_value = 0
		_apply_display_scale(id)   # SPR54 Z1甲（原 `scale = Vector2.ONE`＝本家 cfg 现读 1.0・格径 32 ⇒ 取值逐字不变）
		affix = ""
		shield_hits = 0
		life_borrow_state = "DORMANT"
		life_borrow_frames_left = 0
		life_borrow_shorten_count = 0
		life_borrow_locked_dir = Vector2.ZERO
		if is_inside_tree() and sprite:
			sprite.sprite_frames = _frames_for(id)
			sprite.play("walk")
			_hurt_on = false   # §H431 P3・借命重绑面复位
			_reset_act_state()   # T020・三动作复位面②（与 _hurt_on 同侧）
			_ensure_life_borrow_overlay()
		return
	affix = affix_id
	_cfg = Data.ENEMIES[id].duplicate()
	if bool(_cfg.get("signature", false)):
		max_hp = float(_cfg["hp"])
		hp = max_hp
		speed = float(_cfg["speed"])
		dmg = int(_cfg["dmg"])
		xp_value = int(_cfg["xp"])
		score_value = int(_cfg["score"])
		_apply_display_scale(id)   # SPR54 Z1甲・原＝`scale = Vector2.ONE * Assets.monster_display_scale(cfg, 格径)`（＝cfg×32/格径・现挪到 sprite 级）
		affix = ""
		shield_hits = 0
		signature_mode = String(_cfg.get("mode", ""))
		signature_attack_id = String(_cfg.get("attack", "parry_strike"))
		signature_break_id = String(_cfg.get("break_attack", "break_point"))
		_signature_cycle = 0
		_signature_age_frames = 0
		_signature_echo_ready = false
		_signature_echo_active = false
		_signature_echo_dir = Vector2.ZERO
		_signature_echo_amount = 0.0
		_signature_echo_crit = false
		_signature_repair_left = 0
		_signature_repair_done = 0
		_signature_mirror_broken = false
		_signature_bag_broken = false
		_signature_vines_left = int(_cfg.get("vine_count", 0))
		_signature_phase = "idle"
		_signature_windup_left = 0
		_signature_recovery_left = 0
		_signature_cd = 30
		_signature_effect_left = 0
		_signature_current_attack = ""
		_signature_hit_done = false
		_signature_tell_token = ""
		if is_inside_tree() and sprite:
			sprite.sprite_frames = _frames_for(id)
			sprite.play("walk")
			_hurt_on = false   # §H431 P3・签名重绑面复位
			_reset_act_state()   # T020・三动作复位面③（与 _hurt_on 同侧）
			sprite.self_modulate = Color(_cfg.get("tint", Color.WHITE))
		return
	# 叠加 AI 手感参数覆盖（见 Data.AI_OVERRIDES）；缺省值仍由各 AI 函数自己兜
	var ov: Dictionary = Data.AI_OVERRIDES.get(id, {})
	for k in ov:
		_cfg[k] = ov[k]
	max_hp = float(_cfg["hp"]) * (1.0 + wave * 0.12) * (1.0 + floor_num * 0.55) * Game.main.enemy_hp_mult * Game.main.abyss_hp_mult
	if affix_id == "armored":
		max_hp *= 1.15
	hp = max_hp
	speed = float(_cfg["speed"]) * (1.0 + floor_num * 0.05) * Game.main.enemy_speed_mult * Game.main.abyss_speed_mult
	if affix_id == "swift":
		speed *= float(Data.AFFIXES["swift"]["speed"])
	# 敌人伤害属性保持基准值。abyss_dmg_mult 仅在 player.take_damage 单一入口生效，
	# 避免与接触伤害路径（take_damage_from → take_damage）双重计数（base × abyss_t² 违例）。
	dmg = int(_cfg["dmg"])
	xp_value = int(_cfg["xp"])
	score_value = int(_cfg["score"])
	_apply_display_scale(id)   # SPR54 Z1甲・原＝`scale = Vector2.ONE * Assets.monster_display_scale(cfg, 格径)`（＝cfg×32/格径・现挪到 sprite 级）
	if is_inside_tree() and sprite:
		sprite.sprite_frames = _frames_for(id)
		sprite.play("walk")
		_hurt_on = false   # §H431 P3・setup 尾重绑面复位
		_reset_act_state()   # T020・三动作复位面④（与 _hurt_on 同侧）
	# 词缀染色 + 头顶标记（SMOKE_ABYSS 探针会构造未入树的 Slug 实例，sprite 为 null，故染色需空守卫）
	if sprite:
		sprite.self_modulate = Color.WHITE
	if affix_id != "":
		if sprite:
			sprite.self_modulate = Data.AFFIXES[affix_id]["tint"]
		if affix_id == "shielded":
			shield_hits = int(Data.AFFIXES["shielded"]["shield"])
		if affix_id == "ranged":
			_shoot_cd = Game.rng.randf_range(0.4, 1.6)
		if affix_id == "mender":
			# F3 治疗+冲锋编队：周期治疗范围内友军（E6 固定步计时）
			_mender_cfg = Data.AFFIXES["mender"]
		var ic := Sprite2D.new()
		ic.texture = Assets.xicon(String(Data.AFFIXES[affix_id].get("icon", "")))
		ic.position = Vector2(0, -20 * _vis_scale)
		ic.scale = Vector2(0.7, 0.7) * _vis_scale
		ic.z_index = 6
		add_child(ic)
	# SPR105 票1 A：slug 系 Boss（Data.ENEMIES[id].ai == "boss"：旧 boss＋新 skeleton_king/demon/dragon）出生即发血条信号
	if String(_cfg.get("ai", "")) == "boss":
		Game.boss_hp_changed.emit(hp, max_hp)


func apply_poison(dps: float, dur: float) -> void:
	_poison_dps = maxf(_poison_dps, dps)
	_poison_t = maxf(_poison_t, dur)


func apply_slow(mult: float, dur: float) -> void:
	_slow_mult = mult
	_slow_t = dur


## S40-c／§3.3 眩晕：取「更长者」而非累加（同 `apply_poison` 的时长口径，防同族连击叠出无上限控制）。
## 🔴 Boss（Slug 的 boss 变体）免疫：三只主题 Boss 的伤害出口是脉冲弹幕，若能被无限眩晕打断
##    ＝ S36/S38 的 Boss 设计整体作废（实稿 §3.3 硬约束，探针侧写成断言）。
## ⛔ 影响受伤公式、⛔ 增伤、⛔ 改 take_damage 签名（本函数只置一个计时位）。
func apply_stun(dur: float) -> void:
	if variant == "boss":
		return
	_stun_t = maxf(_stun_t, dur)


func _physics_process(delta: float) -> void:
	if dead:
		return
	var player: Node2D = Game.main.player
	if player == null or not is_instance_valid(player) or not Game.playing:
		velocity = _knock
		_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)
		move_and_slide()
		return
	var to_player := player.global_position - global_position
	var dist := to_player.length()
	var dir := to_player.normalized()
	_face = dir

	# 场外兜底
	if global_position.x < 20.0 or global_position.y < 20.0 \
			or global_position.x > Game.main.ARENA_W * 16.0 - 20.0 \
			or global_position.y > Game.main.ARENA_H * 16.0 - 20.0:
		global_position = Game.main.clamp_to_arena(global_position)

	_r106_prev_position = global_position
	if variant == "jie_shou":
		_tick_life_borrow(player, dist, dir)
		return
	_hit_cd = maxf(0.0, _hit_cd - delta)
	_phase = fmod(_phase + delta, TAU)
	_bob += delta
	# 🔴 S40-c／C1 眩晕闸，位置即口径：必须排在 `_slow_t` 递减**之前**——实稿 §3.3「stun 期间 slow
	#    计时不走」（否则会出现「晕结束瞬间 slow 已偷偷走完」的静默差异）。副作用如实报：同一条 return
	#    也冻结了 `_poison_t`/`_poison_acc`（中毒是同类计时推进，「人都停了」对两者只能同一个答案）。
	#    位移侧沿用 :140-142 的场外兜底写法：`velocity = _knock` ＝ **只归零主动位移**，
	#    ⛔ 冻结 `_knock` 本身（与 dash 位移区间纠缠那条禁令同源）。
	if _stun_t > 0.0:
		_stun_t = maxf(0.0, _stun_t - Game.FIXED_DT)
		velocity = _knock
		_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)
		move_and_slide()
		return
	_slow_t = maxf(0.0, _slow_t - delta)
	# 中毒：每 0.5 秒结算一次
	if _poison_t > 0.0:
		_poison_t -= delta
		_poison_acc += delta
		sprite.self_modulate = sprite.self_modulate.lerp(Color(0.6, 1.3, 0.6), 0.5)
		if _poison_acc >= 0.5:
			_poison_acc = 0.0
			# M2 痕阶·持续伤害腿（术族）：恒 0 跳＝这一跳根本不产生事件，但 :327 的收尾清理照走
			var burn: Dictionary = Game.main.trace_dot(self, _poison_dps * 0.5)
			if bool(burn["ok"]):
				hp -= float(burn["amount"])
				Game.damage_number(global_position, float(burn["amount"]), false)
				if hp <= 0.0:
					_die()
					return
		if _poison_t <= 0.0:
			_poison_dps = 0.0
			sprite.self_modulate = Color.WHITE if affix == "" else Data.AFFIXES[affix]["tint"]
	if _slow_t <= 0.0:
		_slow_mult = 1.0
	if affix == "ranged":
		_shoot_cd -= delta
		if _shoot_cd <= 0.0 and dist < 560.0:
			_shoot_cd = float(Data.AFFIXES["ranged"]["shoot_cd"])
			Game.main.spawn_enemy_bullet(global_position, dir, 130.0, 1, Color(1.0, 0.85, 0.5))
			Game.sfx("shoot", 0.6, -9.0)

	match String(_cfg.get("ai", "chase")):
		"spitter":
			_ai_spitter(dist, dir, delta)
		"turret":
			_ai_turret(dist, dir, delta)
		"bomber":
			_ai_bomber(dist, dir, delta)
		"leap":
			_ai_leap(dist, dir, delta)
		"summon":
			_ai_summon(dist, dir, delta)
		"boss":
			_ai_boss(dist, dir, delta)
		"erratic":
			_ai_erratic(dist, dir, delta)
		"echo":
			_ai_echo(dist, dir, delta)
		"signature":
			_ai_signature(dist, dir, delta)
		_:
			_ai_chase(dist, dir, delta)

	if dist < 14.0 and _dash_t <= 0.0:
		velocity = _knock

	# F3 编队行为：治疗脉冲（E6 固定步计时）/ 拆弹优先（覆盖贴身停顿与追击）
	if not _mender_cfg.is_empty():
		_heal_t += Game.FIXED_DT
		if _heal_t >= float(_mender_cfg.get("heal_cd", 4.0)):
			_heal_t = 0.0
			_heal_allies(float(_mender_cfg.get("heal", 2.0)), float(_mender_cfg.get("heal_range", 90.0)))
	if defuser:
		var bomb: Node2D = _nearest_bomb(240.0)
		if bomb != null:
			velocity = (bomb.global_position - global_position).normalized() * speed * 1.25 \
				* Game.enemy_speed_mult * Game.calamity_speed_mult * _slow_mult + _knock
			if global_position.distance_to(bomb.global_position) < 18.0:
				bomb.defuse()

	_knock = _knock.move_toward(Vector2.ZERO, 400.0 * delta)
	move_and_slide()
	_r106_collect_dash_hit(_r106_prev_position, player)
	sprite.flip_h = dir.x < 0.0
	# 呼吸/浮动：静态贴图也能看出「活着」
	sprite.position.y = (sin(_bob * 6.0 + _phase) * 1.2 - 1.0) * _vis_scale
	_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04) * _vis_scale
	_sync_locomotion()

	if not _primed and _r106_attack_phase == "idle" \
			and _hit_cd <= 0.0 and dmg > 0 and dist < contact_gate() and not player.dead:
		player.take_damage_from(dmg, self, "contact")
		_hit_cd = 0.7
		_set_act("attack")   # T020・置闩①＝接触成立（判定式逐字未动・只在既有出口之后追加・⛔ 动画改伤害）
		if _cfg.get("drain", false):
			hp = minf(hp + 1.0, max_hp)
			Game.damage_number(global_position, 1, false)


## R112 s407：借寿鬼独立状态机。所有状态推进只走固定拍，不消费 rng/timer/raw delta。
func _tick_life_borrow(player: Node2D, dist: float, dir: Vector2) -> void:
	_bob += Game.FIXED_DT
	_phase = fmod(_phase + Game.FIXED_DT, TAU)
	_knock = _knock.move_toward(Vector2.ZERO, 400.0 * Game.FIXED_DT)
	match life_borrow_state:
		"DORMANT":
			_life_borrow_move(dir)
			if _life_borrow_has_other_living_enemy():
				life_borrow_state = "TRACE"
		"TRACE":
			_life_borrow_move(dir)
			if dist <= float(_cfg.get("contract_range", 42.0)) and _life_borrow_has_other_living_enemy():
				life_borrow_state = "CONTRACT"
				life_borrow_frames_left = CONTRACT
				life_borrow_locked_dir = Vector2.ZERO
				_life_borrow_tell_token = Game.main._begin_attack_tell(self, "parry_strike", dir)
				velocity = Vector2.ZERO
		"CONTRACT":
			_tick_life_borrow_contract(player, dir)
		"STAGGER":
			velocity = Vector2.ZERO
			life_borrow_frames_left -= 1
			if life_borrow_frames_left <= 0:
				_enter_life_borrow_possessed()
		"POSSESSED":
			life_borrow_frames_left -= 1
			if life_borrow_frames_left <= 0:
				life_borrow_state = "RELEASE"
				life_borrow_frames_left = RELEASE
		"RELEASE":
			life_borrow_frames_left -= 1
			if life_borrow_frames_left <= 0:
				life_borrow_state = "DISSIPATE"
				life_borrow_ended.emit(self)
				queue_free()
				return
		_:
			velocity = Vector2.ZERO
	move_and_slide()
	if sprite:
		sprite.flip_h = dir.x < 0.0
		sprite.position.y = (sin(_bob * 6.0 + _phase) * 1.2 - 1.0) * _vis_scale
	if _shadow:
		_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04) * _vis_scale


func _tick_life_borrow_contract(player: Node2D, dir: Vector2) -> void:
	velocity = Vector2.ZERO
	life_borrow_frames_left -= 1
	Game.main._advance_attack_tell_from_windup(_life_borrow_tell_token, 1)
	var tell = Game.main._attack_tells.get(_life_borrow_tell_token, null)
	if tell != null:
		tell._origin = global_position
		tell._direction = dir.normalized()
		tell.queue_redraw()
	if life_borrow_frames_left > 0:
		return
	life_borrow_locked_dir = dir.normalized()
	if life_borrow_locked_dir == Vector2.ZERO:
		life_borrow_locked_dir = _face
	Game.main._lock_attack_tell_direction(_life_borrow_tell_token, life_borrow_locked_dir)
	_end_life_borrow_tell()
	player.take_damage_from(0, self, "parry_strike")
	if life_borrow_state == "CONTRACT":
		_enter_life_borrow_possessed()


func _enter_life_borrow_possessed() -> void:
	if life_borrow_state in ["POSSESSED", "RELEASE", "CLEANUP", "DISSIPATE"]:
		return
	_end_life_borrow_tell()
	remove_from_group("enemies")
	collision_layer = 0
	collision_mask = 0
	visible = false
	velocity = Vector2.ZERO
	life_borrow_locked_dir = Vector2.ZERO
	life_borrow_frames_left = maxi(1, POSSESSED - life_borrow_shorten_count * SHORTEN)
	life_borrow_state = "POSSESSED"
	life_borrow_started.emit(self, life_borrow_frames_left)


func _life_borrow_move(dir: Vector2) -> void:
	velocity = dir * speed + _knock


func _life_borrow_has_other_living_enemy() -> bool:
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(enemy) or enemy == self or enemy.is_queued_for_deletion():
			continue
		var dead_value = enemy.get("dead")
		if dead_value != null and dead_value == true:
			continue
		return true
	return false


func apply_parry_punish(attack_id: String) -> void:
	if bool(_cfg.get("signature", false)):
		if attack_id != signature_attack_id:
			return
		if signature_mode == "mirror":
			_break_signature_mirror()
		_end_signature_tell()
		_signature_phase = "recovery"
		_signature_recovery_left = 48
		_signature_effect_left = 48
		_signature_cd = 48
		velocity = Vector2.ZERO
		queue_redraw()
		return
	if variant != "jie_shou" or life_borrow_state != "CONTRACT" or attack_id != "parry_strike":
		return
	_end_life_borrow_tell()
	life_borrow_shorten_count = mini(MAX_SHORTEN, life_borrow_shorten_count + 1)
	life_borrow_state = "STAGGER"
	life_borrow_frames_left = STAGGER
	velocity = Vector2.ZERO
	life_borrow_shortened.emit(self, maxi(1, POSSESSED - life_borrow_shorten_count * SHORTEN), life_borrow_shorten_count)


func shorten_life_borrow() -> bool:
	if life_borrow_state not in ["STAGGER", "POSSESSED"] or life_borrow_shorten_count >= MAX_SHORTEN:
		return false
	life_borrow_shorten_count += 1
	var frames := maxi(1, POSSESSED - life_borrow_shorten_count * SHORTEN)
	if life_borrow_state == "POSSESSED":
		frames = maxi(1, life_borrow_frames_left - SHORTEN)
		life_borrow_frames_left = frames
	life_borrow_shortened.emit(self, frames, life_borrow_shorten_count)
	return true


func _end_life_borrow_tell() -> void:
	if _life_borrow_tell_token != "":
		Game.main._end_attack_tell(_life_borrow_tell_token)
		_life_borrow_tell_token = ""


func cleanup_life_borrow() -> void:
	_end_life_borrow_tell()
	life_borrow_state = "CLEANUP"
	life_borrow_frames_left = 0
	dead = true
	life_borrow_ended.emit(self)
	remove_from_group("enemies")
	collision_layer = 0
	collision_mask = 0
	visible = false
	queue_free()


func _move_with(dir: Vector2, mult: float) -> void:
	velocity = dir * speed * Game.enemy_speed_mult * Game.calamity_speed_mult * _slow_mult * mult + _knock


## F3 拆弹：范围内最近的玩家炸弹
func _nearest_bomb(range_v: float) -> Node2D:
	var best: Node2D = null
	var best_d := range_v * range_v
	for b in get_tree().get_nodes_in_group("bombs"):
		if not is_instance_valid(b):
			continue
		var d: float = b.global_position.distance_squared_to(global_position)
		if d < best_d:
			best_d = d
			best = b
	return best


## F3 治疗脉冲：范围内存活的友军回血（含自身），有实际治疗才闪绿与出声
func _heal_allies(amount: float, range_v: float) -> void:
	var healed := 0
	for a in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(a) or a.dead:
			continue
		if a.global_position.distance_to(global_position) > range_v:
			continue
		if a.hp < a.max_hp:
			a.hp = minf(a.hp + amount, a.max_hp)
			healed += 1
	if healed > 0:
		Game.sfx("powerup", 1.6, -12.0)
		sprite.modulate = Color(0.65, 1.5, 0.75)
		get_tree().create_timer(0.12, false, true).timeout.connect(func() -> void:
			if is_instance_valid(sprite) and not dead:
				sprite.modulate = Color.WHITE if affix == "" else Data.AFFIXES[affix]["tint"])


## 统一弹幕发射：n 发、夹角 spread；弹速与伤害取 ai_* 字段
func _fire_burst(dir: Vector2, n: int, spread: float, color := Color(0.85, 0.85, 1.0)) -> void:
	var cnt: int = maxi(n, 1)
	for i in cnt:
		var off: float = (float(i) - float(cnt - 1) * 0.5) * spread
		Game.main.spawn_enemy_bullet(global_position, dir.rotated(off),
			float(_cfg.get("ai_bullet_speed", 95.0)), float(_cfg.get("ai_bullet_dmg", 1.0)), color)


func _ai_chase(_dist: float, dir: Vector2, _delta: float) -> void:
	_move_with(dir, 1.0)


## F3/B 回响（Sprint 12）：前 2.5 秒沿玩家轨迹缓冲倒放镜像玩家走位，
## 之后 3 秒周期游走、末 0.5 秒突进。全部计时走 Game.FIXED_DT（E6）。
## 数值 Sprint 13 E 提为 Data.ECHO_TUNING（零逻辑改动，调数值只改 data.gd）
func _ai_echo(dist: float, dir: Vector2, _delta: float) -> void:
	_echo_t += Game.FIXED_DT
	var pl: Node2D = Game.main.player
	var mirror: float = float(Data.ECHO_TUNING["mirror_time"])
	if _echo_t < mirror and is_instance_valid(pl) and not pl.trail.is_empty():
		var trail: Array[Vector2] = pl.trail
		var idx := clampi(int((_echo_t / mirror) * float(trail.size())), 0, trail.size() - 1)
		var target: Vector2 = trail[trail.size() - 1 - idx]
		var to_target := target - global_position
		velocity = to_target.limit_length(speed * float(Data.ECHO_TUNING["chase_mult"])
			* Game.enemy_speed_mult * Game.calamity_speed_mult * _slow_mult) + _knock
		return
	# 镜像结束：游走 + 周期突进（压制玩家走位节奏）
	var cycle := fmod(_echo_t, float(Data.ECHO_TUNING["cycle"]))
	var mult := float(Data.ECHO_TUNING["dash_mult"]) if cycle > float(Data.ECHO_TUNING["cycle"]) - 0.5 \
		else float(Data.ECHO_TUNING["creep_mult"])
	velocity = dir * speed * mult * Game.enemy_speed_mult * Game.calamity_speed_mult * _slow_mult + _knock


func _ai_erratic(_dist: float, dir: Vector2, _delta: float) -> void:
	var sway := dir.rotated(sin(_bob * float(_cfg.get("ai_sway", 3.2)) + _phase) * float(_cfg.get("ai_sway_amp", 0.8)))
	_move_with(sway, 1.0)


func _ai_spitter(dist: float, dir: Vector2, delta: float) -> void:
	# 行为参数全部来自 Data.ENEMIES 的 ai_* 字段，缺省值即原硬编码
	var keep: float = float(_cfg.get("ai_keep", 100.0))
	if dist > keep + 30.0:
		_move_with(dir.rotated(sin(_bob * 1.7 + _phase) * 0.5), 1.0)
	elif dist < keep - 20.0:
		_move_with(-dir, 0.7)
	else:
		velocity = _knock
	_shoot_cd -= delta
	if _shoot_cd <= 0.0 and dist < float(_cfg.get("ai_range", 220.0)):
		var cd: float = float(_cfg.get("ai_cd", 1.8))
		_shoot_cd = Game.rng.randf_range(cd, cd + 0.8)
		_fire_burst(dir, int(_cfg.get("ai_burst", 1)), float(_cfg.get("ai_spread", 0.25)))
		Game.sfx("shoot", 0.6, -10.0)
		_set_act("skill")   # T020・置闩②＝远程爆发那一拍（beholder・裁③ 甲＝同走奇偶・⛔ 改 _shoot_cd／ai_cd）


func _ai_turret(dist: float, dir: Vector2, delta: float) -> void:
	velocity = _knock
	_shoot_cd -= delta
	if _shoot_cd <= 0.0 and dist < float(_cfg.get("ai_range", 260.0)):
		var cd: float = float(_cfg.get("ai_cd", 1.6))
		_shoot_cd = Game.rng.randf_range(cd, cd + 0.8)
		_fire_burst(dir, int(_cfg.get("ai_burst", 3)), float(_cfg.get("ai_spread", 0.16)))
		Game.sfx("shoot", 0.55, -12.0)


func _ai_bomber(dist: float, dir: Vector2, _delta: float) -> void:
	if _primed:
		_prime_t = maxi(0, _prime_t - 1)
		velocity = Vector2.ZERO
		sprite.modulate = Color(1, 1, 1) if _prime_t % 8 > 4 else Color(2.0, 1.2, 0.6)
		Game.main._advance_attack_tell_from_windup(_r106_blast_token, 1)
		if _prime_t <= 0:
			Game.main._end_attack_tell(_r106_blast_token)
			_r106_blast_token = ""
			_primed = false
			dead = true
			## s384 为 explode 增加可选 attack id；本调用是跨刀契约，旧四参调用不变。
			Game.main.explode(global_position, 52.0, 3.0, true, "blast")
			queue_free()
		return
	_move_with(dir, 1.0)
	if dist < float(_cfg.get("ai_range", 40.0)):
		_primed = true
		var row: Dictionary = Data.ATTACKS["blast"]
		_prime_t = int(row["tell_frames"])
		_r106_blast_token = Game.main._begin_attack_tell(self, "blast", dir)
		Game.sfx("pickup", 1.6, -8.0)


func _ai_leap(dist: float, dir: Vector2, _delta: float) -> void:
	_tick_r106_dash(dist, dir, false)


## R106 WP3a：dash 共用状态机。方向只在 windup 最后一拍锁定；recovery 不被普通输入改写。
func _tick_r106_dash(dist: float, dir: Vector2, boss_variant: bool) -> void:
	if _r106_attack_phase == "idle":
		_dash_cd = maxf(0.0, _dash_cd - Game.FIXED_DT)
		var in_range := boss_variant or dist < float(_cfg.get("ai_range", 220.0))
		if _dash_cd <= 0.0 and in_range:
			var row: Dictionary = Data.ATTACKS["dash"]
			_r106_attack_phase = "windup"
			_r106_windup_left = int(row["tell_frames"])
			_r106_active_left = int(row["active_frames"])
			_r106_recovery_left = int(row["recovery_frames"])
			_r106_locked_dir = Vector2.ZERO
			_r106_hit_targets.clear()
			_r106_attack_token = Game.main._begin_attack_tell(self, "dash", dir)
			velocity = Vector2.ZERO
			sprite.modulate = Color(2.0, 1.4, 1.4) if boss_variant else Color(1.8, 1.3, 1.3)
			Game.sfx("reload", 0.8, -6.0)
			_set_act("skill")   # T020・置闩③＝冲锋 windup 起点（裁① 甲・尾 3 拍跨进 active＝披露容忍・⛔ 改 tell_frames／fps）
		else:
			_move_with(dir, 1.0)
		return
	if _r106_attack_phase == "windup":
		velocity = Vector2.ZERO
		_r106_windup_left -= 1
		Game.main._advance_attack_tell_from_windup(_r106_attack_token, 1)
		var tell = Game.main._attack_tells.get(_r106_attack_token, null)
		if tell != null:
			tell._origin = global_position
			tell._direction = dir.normalized()
			tell.queue_redraw()
		if _r106_windup_left <= 0:
			_r106_locked_dir = dir.normalized()
			if _r106_locked_dir == Vector2.ZERO:
				_r106_locked_dir = _face
			_dash_dir = _r106_locked_dir
			_dash_t = float(_r106_active_left) * Game.FIXED_DT
			_r106_attack_phase = "active"
			Game.main._end_attack_tell(_r106_attack_token)
			_r106_attack_token = ""
			sprite.modulate = Color.WHITE
		return
	if _r106_attack_phase == "active":
		_r106_dash_moved = true
		_r106_active_left = maxi(0, _r106_active_left - 1)
		_dash_t = float(_r106_active_left) * Game.FIXED_DT
		velocity = _dash_dir * float(_cfg.get("ai_dash", 250.0)) + _knock
		if _r106_active_left <= 0:
			_r106_attack_phase = "recovery"
			_dash_t = 0.0
			velocity = Vector2.ZERO
		return
	if _r106_attack_phase == "recovery":
		velocity = Vector2.ZERO
		_r106_recovery_left = maxi(0, _r106_recovery_left - 1)
		if _r106_recovery_left <= 0:
			_r106_attack_phase = "idle"
			_dash_cd = float(_cfg.get("ai_cd", 3.4))


## 上一位置到当前位置的胶囊命中；不新建 Area2D、不改碰撞层、不抽 rng。
func _r106_collect_dash_hit(from_pos: Vector2, player: Node2D) -> void:
	if not _r106_dash_moved:
		return
	_r106_dash_moved = false
	if player == null or not is_instance_valid(player) or player.dead:
		return
	var row: Dictionary = Data.ATTACKS["dash"]
	var target_id := player.get_instance_id()
	if bool(row.get("once_per_target", true)) and _r106_hit_targets.has(target_id):
		return
	var capsule_radius := float(row["width"]) * 0.5 + 7.0
	var closest := Geometry2D.get_closest_point_to_segment(player.global_position, from_pos, global_position)
	if closest.distance_squared_to(player.global_position) > capsule_radius * capsule_radius:
		return
	_r106_hit_targets[target_id] = true
	_hit_cd = 0.7
	## s384 为 take_damage_from 增加可选 attack id；本调用是跨刀契约。
	player.take_damage_from(dmg, self, "dash")


func _ai_signature(dist: float, dir: Vector2, _delta: float) -> void:
	_signature_age_frames += 1
	_signature_cd -= 1
	if _signature_effect_left > 0:
		_signature_effect_left -= 1
	if signature_mode == "burden" and not _signature_bag_broken \
			and dist <= float(_cfg.get("burden_range", 120.0)):
		Game.main.player.apply_slow(float(_cfg.get("burden_slow", 0.85)), 0.1)
	if signature_mode == "mirror" and not _signature_mirror_broken:
		if is_on_wall():
			_break_signature_mirror()
		elif _signature_age_frames <= int(_cfg.get("mirror_entry_frames", 48)):
			var horizontal: float = Game.main.player.velocity.x
			if absf(horizontal) < 0.01:
				horizontal = dir.x
			if absf(horizontal) < 0.01:
				horizontal = 1.0
			velocity = Vector2(signf(horizontal), 0.0) * speed + _knock
			queue_redraw()
			return
	if signature_mode == "smith" and _tick_signature_smith():
		return
	if sprite:
		var tint := Color(_cfg.get("tint", Color.WHITE))
		sprite.self_modulate = tint.lightened(0.35) if _signature_effect_left > 0 else tint
	queue_redraw()
	match _signature_phase:
		"windup":
			velocity = Vector2.ZERO
			_signature_windup_left -= 1
			Game.main._advance_attack_tell_from_windup(_signature_tell_token, 1)
			if _signature_windup_left <= 0:
				_resolve_signature_attack(dist)
		"recovery":
			velocity = Vector2.ZERO
			_signature_recovery_left -= 1
			if _signature_recovery_left <= 0:
				_signature_phase = "idle"
		_:
			var keep := 82.0
			if dist > keep:
				_move_with(dir, 1.0)
			elif dist < 52.0:
				_move_with(-dir, 0.6)
			elif signature_mode == "mirror" and not _signature_mirror_broken:
				velocity = Vector2(dir.y, -dir.x) * speed * 0.7 + _knock
			elif signature_mode in ["smith", "vine"]:
				velocity = _knock
			else:
				velocity = _knock
			if dist <= 130.0 and _signature_cd <= 0:
				_begin_signature_attack(dir)


func _begin_signature_attack(dir: Vector2) -> void:
	_signature_cycle += 1
	_signature_current_attack = signature_attack_id
	if signature_mode in ["debt", "smith", "burden", "vine"] and _signature_cycle % 2 == 0:
		_signature_current_attack = signature_break_id
	_signature_phase = "windup"
	_signature_hit_done = false
	var row: Dictionary = Data.ATTACKS[_signature_current_attack]
	var row_override: Dictionary = {}
	if signature_mode == "debt" and _signature_echo_ready:
		_signature_echo_active = true
		row_override = row.duplicate(true)
		row_override["edge_tint"] = Color(0.8, 0.45, 1.0)
		row_override["echo_copy"] = true
	if signature_mode == "hush":
		var audio_dist := 0.0
		if is_instance_valid(Game.main.player):
			audio_dist = Game.main.player.global_position.distance_to(global_position)
		if _signature_audio_allowed(audio_dist):
			Game.sfx("melee_sw", 1.15, -10.0)
	if signature_mode == "ash" and _signature_current_attack == signature_attack_id:
		Game.sfx("melee_sw", 1.3, -10.0)
		if _signature_age_frames >= int(_cfg.get("veil_after", 48)) and _signature_effect_left <= 0:
			row_override = row.duplicate(true)
			row_override["edge_alpha"] = float(_cfg.get("veil_edge_alpha", 0.15))
	_signature_windup_left = int(row["tell_frames"])
	_signature_recovery_left = 48
	_signature_cd = 96
	var locked := dir.normalized()
	if signature_mode == "debt" and _signature_echo_active:
		locked = _signature_echo_dir.normalized()
	if locked == Vector2.ZERO:
		locked = _face
	_signature_locked_dir = locked
	_signature_tell_token = Game.main._begin_attack_tell(self, _signature_current_attack, locked,
		PackedVector2Array(), row_override)
	Game.main._lock_attack_tell_direction(_signature_tell_token, locked)


func _resolve_signature_attack(dist: float) -> void:
	var attack_id := _signature_current_attack
	var row: Dictionary = Data.ATTACKS[attack_id]
	var attack_damage := int(row["damage"])
	if signature_mode == "debt" and _signature_echo_active:
		attack_damage = mini(int(_cfg.get("echo_max_dmg", 3.0)), maxi(1, int(round(_signature_echo_amount))))
		_signature_echo_ready = false
		_signature_echo_active = false
	_end_signature_tell()
	var reach := float(row.get("range", 0.0))
	if attack_id == "break_point":
		reach = float(row.get("radius", 24.0)) + 8.0
	var player: Node2D = Game.main.player
	var in_white_arc := true
	if attack_id == "parry_strike" and is_instance_valid(player):
		var to_player := player.global_position - global_position
		in_white_arc = absf(angle_difference(_signature_locked_dir.angle(), to_player.angle())) <= deg_to_rad(float(row.get("arc", 120.0)) * 0.5)
	if not _signature_hit_done and is_instance_valid(player) and dist <= reach and in_white_arc:
		_signature_hit_done = true
		player.take_damage_from(attack_damage, self, attack_id)
		if signature_mode == "smith" and attack_id == "break_point" and player.can_break():
			_signature_repair_left = 0
			_signature_effect_left = int(_cfg.get("core_frames", 48))
		if signature_mode == "burden" and attack_id == "break_point" and player.can_break():
			_signature_bag_broken = true
			_signature_effect_left = int(_cfg.get("core_frames", 48))
		if signature_mode == "vine" and attack_id == "break_point" and player.can_break():
			_signature_vines_left = maxi(0, _signature_vines_left - 1)
			if _signature_vines_left == 0:
				_signature_effect_left = int(_cfg.get("core_frames", 48))
		if signature_mode == "hush" and _signature_phase == "windup" and _signature_audio_allowed(dist):
			Game.sfx("melee_hit", 1.0, -8.0)
		if _signature_phase != "windup":
			return
	_signature_phase = "recovery"
	_signature_recovery_left = 48
	_signature_cd = 72
	velocity = Vector2.ZERO


func _break_signature_mirror() -> void:
	if signature_mode != "mirror" or _signature_mirror_broken:
		return
	_signature_mirror_broken = true
	hp = minf(hp, float(_cfg.get("mirror_focus_hp", 6.0)))
	_signature_effect_left = int(_cfg.get("core_frames", 48))
	velocity = Vector2.ZERO
	queue_redraw()


func _signature_fire_pool() -> Node2D:
	if Game.main == null or not is_instance_valid(Game.main):
		return null
	for child in Game.main.entities.get_children():
		if is_instance_valid(child) and child.get_meta("signature_fire_pool", false):
			return child
	return null


func _tick_signature_smith() -> bool:
	if _signature_effect_left > 0:
		return false
	var pool := _signature_fire_pool()
	if pool == null:
		return false
	if _signature_repair_left > 0:
		_signature_repair_left -= 1
		velocity = Vector2.ZERO
		queue_redraw()
		if _signature_repair_left <= 0:
			_signature_repair_done += 1
			var healed := minf(float(_cfg.get("repair_heal", 3.0)), maxf(0.0, max_hp - hp))
			hp += healed
			if healed > 0.0:
				Game.damage_number(global_position, healed, false)
		return true
	if _signature_repair_done == 0:
		var to_pool := pool.global_position - global_position
		if to_pool.length() <= float(_cfg.get("repair_range", 56.0)):
			_signature_repair_left = int(_cfg.get("repair_frames", 42))
			velocity = Vector2.ZERO
			return true
		_move_with(to_pool.normalized(), 0.8)
		return true
	return false


func _signature_audio_allowed(dist: float) -> bool:
	if signature_mode != "hush":
		return true
	return dist > float(_cfg.get("hush_range", 120.0))


func _end_signature_tell() -> void:
	if _signature_tell_token != "":
		Game.main._end_attack_tell(_signature_tell_token)
		_signature_tell_token = ""


func _draw() -> void:
	if signature_mode == "":
		return
	if signature_mode == "ash" and _signature_age_frames >= int(_cfg.get("veil_after", 48)) \
			and _signature_effect_left <= 0:
		for i in 6:
			var angle := float(i) * TAU / 6.0 + float(_signature_age_frames % 12) * 0.03
			var ash_pos := Vector2.from_angle(angle) * 18.0 + Vector2(0, -4)
			draw_circle(ash_pos, 1.2 + float(i % 2) * 0.6, Color(0.75, 0.7, 0.6, 0.55))
	if signature_mode == "burden":
		if _signature_bag_broken:
			draw_line(Vector2(-10, -28), Vector2(10, -16), Color(0.78, 0.95, 0.62), 2.0)
			draw_line(Vector2(10, -28), Vector2(-10, -16), Color(0.78, 0.95, 0.62), 2.0)
		else:
			draw_rect(Rect2(Vector2(-8, -30), Vector2(16, 14)), Color(0.78, 0.95, 0.62), false, 2.0)
	if signature_mode == "vine":
		for i in _signature_vines_left:
			draw_line(Vector2(-10 + i * 10, -30), Vector2(-6 + i * 10, -14), Color(0.55, 1.05, 0.55), 2.0)
	if signature_mode == "mirror":
		if not _signature_mirror_broken:
			draw_line(Vector2(-10, -22), Vector2(10, -22), Color(0.72, 0.9, 1.25), 2.0)
			draw_line(Vector2(0, -32), Vector2(0, -12), Color(0.72, 0.9, 1.25), 2.0)
		else:
			for i in 3:
				draw_line(Vector2(-10 + i * 8, -28 + i * 5), Vector2(-6 + i * 8, -20 + i * 5), Color(0.72, 0.9, 1.25), 1.5)
	if signature_mode == "smith":
		if _signature_repair_left > 0:
			var progress := 1.0 - float(_signature_repair_left) / float(_cfg.get("repair_frames", 42))
			draw_arc(Vector2(0, -22), 10.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 16, Color(1.0, 0.55, 0.2), 2.0)
		if _signature_effect_left > 0:
			draw_circle(Vector2(0, -22), 4.0, Color(1.0, 0.85, 0.25))
	var mark := Color(0.95, 0.8, 0.95)
	match signature_mode:
		"ash":
			draw_arc(Vector2(0, -22), 6.0, 0.0, TAU, 12, mark, 1.5)
		"debt":
			draw_polyline(PackedVector2Array([Vector2(0, -28), Vector2(6, -22), Vector2(0, -16), Vector2(-6, -22), Vector2(0, -28)]), mark, 1.5)
		"hush":
			draw_arc(Vector2(0, -22), 6.0, 0.4, PI - 0.4, 8, mark, 1.5)
		"smith":
			draw_line(Vector2(-6, -28), Vector2(6, -16), mark, 1.5)
			draw_line(Vector2(6, -28), Vector2(-6, -16), mark, 1.5)
		"mirror":
			draw_line(Vector2(-7, -22), Vector2(7, -22), mark, 1.5)
			draw_line(Vector2(0, -29), Vector2(0, -15), mark, 1.5)
		"burden":
			draw_rect(Rect2(Vector2(-6, -28), Vector2(12, 12)), mark, false, 1.5)
		"vine":
			draw_polyline(PackedVector2Array([Vector2(0, -29), Vector2(6, -22), Vector2(0, -15), Vector2(-6, -22), Vector2(0, -29)]), mark, 1.5)


func _ai_summon(dist: float, dir: Vector2, delta: float) -> void:
	var keep: float = float(_cfg.get("ai_keep", 200.0))
	if dist > keep:
		_move_with(dir, 1.0)
	else:
		_move_with(-dir, 0.45)
	_summon_cd -= delta
	if _summon_cd <= 0.0:
		_summon_cd = float(_cfg.get("ai_cd", 6.5))
		var kid := String(_cfg.get("summon", "mini"))
		var cnt: int = int(_cfg.get("ai_n", 2))
		for i in cnt:
			Game.main.spawn_slug(kid, global_position + Vector2.from_angle(Game.rng.randf() * TAU) * 26.0)
		Game.sfx("powerup", 0.6, -12.0)


func _ai_boss(dist: float, dir: Vector2, delta: float) -> void:
	_tick_r106_dash(dist, dir, true)
	# 弹幕（普通压力可与特殊攻击并存；既有随机流保持原样）
	_shoot_cd -= delta
	if _shoot_cd <= 0.0:
		_shoot_cd = 3.2
		_boss_volley(dir)
	# 召唤
	_summon_cd -= delta
	if _summon_cd <= 0.0:
		_summon_cd = 8.0
		var kid := String(_cfg.get("summon", "mini"))
		for i in 2:
			Game.main.spawn_slug(kid, global_position + Vector2.from_angle(Game.rng.randf() * TAU) * 42.0)


func _boss_volley(dir: Vector2) -> void:
	match variant:
		"demon":
			for i in 8:
				Game.main.spawn_enemy_bullet(global_position, dir.rotated(TAU * i / 8.0), 110.0, 2, Color(1.0, 0.45, 0.2))
		"dragon":
			_fire_burst(dir, int(_cfg.get("ai_burst", 4)), float(_cfg.get("ai_spread", 0.19)),
				Color(0.55, 0.7, 1.0))
		_:
			_fire_burst(dir, int(_cfg.get("ai_burst", 3)), float(_cfg.get("ai_spread", 0.2)))
	Game.sfx("shoot", 0.5, -8.0)
	_set_act("skill")   # SPR105 票2 §三D 可选：齐射也走一次动作置闩（只播动画・⛔ 改 ai_cd／抽数・E1 漂即剥）


func take_damage(amount: float, from_dir: Vector2, crit: bool, knock_in := KNOCK_DEFAULT) -> void:
	if dead:
		return
	# M2 痕阶：不过 gate 视同「不产生命中事件」（实稿 §1.4）——无掉血／无数字／无受击闪／无音效
	var gated: Dictionary = Game.main.trace_gate(self, amount)
	if not bool(gated["ok"]):
		return
	amount = float(gated["amount"])
	if variant == "jie_shou" and life_borrow_state in ["POSSESSED", "RELEASE", "CLEANUP"]:
		return
	if shield_hits > 0:
		shield_hits -= 1
		Game.sfx("hit", 1.4, -6.0)
		sprite.modulate = Color(0.7, 1.3, 1.5)
		get_tree().create_timer(0.12, false, true).timeout.connect(func() -> void:
			if is_instance_valid(sprite) and not dead:
				sprite.modulate = Color.WHITE)
		return
	if signature_mode == "debt" and not _signature_echo_ready:
		_signature_echo_dir = from_dir.normalized()
		_signature_echo_amount = amount
		_signature_echo_crit = crit
		_signature_echo_ready = true
	var final := amount
	if signature_mode == "vine" and _signature_vines_left > 0:
		final *= float(_cfg.get("vine_damage_mult", 0.3))
	if signature_mode == "mirror" and not _signature_mirror_broken:
		final *= float(_cfg.get("mirror_damage_mult", 0.5))
	if bool(_cfg.get("signature", false)) and _signature_effect_left > 0:
		final *= 1.5
	# 正面甲：子弹逆着朝向打来
	var armor := float(_cfg.get("armor", 0.0))
	# S38 T-N N9：spear 的「刺击无视护甲」走 `Game.main._melee_pierce_armor` 这个**本帧旁路标志**
	# （实稿 §3.4 唯一指定形态）。🔴 R99 §C-3 起本入口多了一枚缺省 60.0 的 knock_in 默认参——这条仍是全仓
	# 敌人受伤唯一入口（老调用方三参形逐字不变）；这里只读一个由近战结算在同一同步调用栈内置位、返回前清零的布尔。子弹路径永远读到 false。
	var pierce_armor: bool = Game.main != null and Game.main._melee_pierce_armor
	if armor > 0.0 and from_dir.dot(_face) < -0.35 and not pierce_armor:
		final *= (1.0 - armor)
	if affix == "armored":
		final *= float(Data.AFFIXES["armored"]["taken"])
	hp -= final
	Game.damage_number(global_position, final, crit)
	Game.sfx("hit", Game.fx_rng.randf_range(1.1, 1.3), -10.0)
	_knock += from_dir * knock_in
	if String(_cfg.get("ai", "")) == "boss":
		# SPR105 票1 A：slug 系 Boss（ai=="boss"）受击均发血条信号；下方顿帧仍只给旧 boss 变体（⛔ 本票不改新 Boss 手感）
		# R99 §C-1／补裁 §J4·I-2：Boss 命中同样触发但减半（普 4 步→3 步・重 6 步→5 步）——正形判据＝variant == "boss"
		# （裁件原句所指旧判据盘面零枚・已由补裁 §I-2 作废）。slug 收不到 heavy 形参，旧写法是从刚置位的 `Game.hitstop_t` 除回步数再换档——SPR44 裁-300 判那是**自证腿**（正确性建在「除法刚好凑对」上：6-A 把 drain 搬进物理墙后，同拍先后序一变就拿到 3／5，而 3／5 正是 BOSS 档合法值・值域撞档不可区分）⇒ 改读调用侧显式携带的 `Game.hitstop_heavy`，⛔ 除法。
		# 🔴 守卫＝**空档才置位**闩（裁-432）：`hitstop_t <= 0.0` 才进置位分支。顿帧只由 player 的近战首击**新建**，
		#    已有空档外的命中（子弹／链击／溅射／毒打进 boss）⛔ 改档也⛔ 把耗尽中的档回满——β 旧写法用 `hitstop_t > 0.0`
		#    顶替 α 的 `steps ∈ {4,6}`，那条件同时放行「新建」与「耗尽中回满」两条路（可达性见 裁-432 表），故判补。
		#    ⚠ 与 α 有一处**已知语义差**・⛔ 当等价：同一物理帧内两次命中，α 是**最后一次**定档（steps 仍为整档），
		#    本闩是**第一次**定档（首击定档）。档位改读调用侧携带件 `Game.hitstop_heavy`・⛔ 除法（裁-300）。
		if variant == "boss" and Game.hitstop_t <= 0.0:
			Game.hitstop_t = (Game.HITSTOP_STEPS_BOSS_HEAVY if Game.hitstop_heavy else Game.HITSTOP_STEPS_BOSS) * Game.FIXED_DT
		Game.boss_hp_changed.emit(maxf(hp, 0.0), max_hp)
	# [S41-R99-V] 受击方向＝from_dir 入参既有面复用：sprite.scale 沿打击轴压扁 0.8、0.08s 与闪白同回调还原；⛔ 动 collision_shape；boss 只闪不扁。击退＝_knock += from_dir * knock_in（缺省 60.0＝老装备轨迹逐字不变）；⛔ apply_blast_push（player.gd:770 dash 196—210px 纠缠禁令）。
	# SPR54 Z1甲＝sprite.scale 的底值不再是 `Vector2.ONE` 而是 `_vis_scale`（＝32/格径）⇒ 压扁与还原皆**乘底**・还原基值＝`Vector2.ONE * _vis_scale`（⛔ 还原成 ONE＝64 代会在压扁后放大一倍）
	if variant != "boss":
		if absf(from_dir.x) >= absf(from_dir.y):
			sprite.scale = Vector2(0.8, 1.0) * _vis_scale
		else:
			sprite.scale = Vector2(1.0, 0.8) * _vis_scale
	sprite.modulate = Color(1.9, 1.25, 1.25)
	get_tree().create_timer(0.08, false, true).timeout.connect(func() -> void:
		if is_instance_valid(sprite) and not dead:
			sprite.modulate = Color.WHITE
			sprite.scale = Vector2.ONE * _vis_scale)
	# ── SPR49 §H427・hurt 段触发（唯一入口＝本面・实稿 §二.1）・四条件同真 ──────────────────
	# 非致死（hp>0.0・致死伤直进下面 _die・⛔ 出现「die 前最后一拍 hurt」）・非 boss（§二.2「只闪不扁」的延伸）・
	# 未占线（重入不重启不回摆＝密集溅射下动画不抽搐）・该家注册了 hurt 槽（无件家＝false・⛔ 单帧回落）
	# 🔴 §H431 C1 终裁＝复位源＝sprite.animation_finished・⛔ 此处起 SceneTree 计时器（hitstop 冻结期计时器照走＝动画没播完闩先开＝截尾）
	#    形制闸仍留（§三.2・speed<=0 或帧数<=1＝不触发）＝防止永不播完的单格件把闩卡死・⛔ 代码不再算时长（无 hdur・无 fps 换算）
	if hp > 0.0 and variant != "boss" and not _hurt_on:
		var hsf: SpriteFrames = sprite.sprite_frames
		if hsf != null and hsf.has_animation("hurt"):
			var hframes := int(hsf.get_frame_count("hurt"))
			var hspeed := float(hsf.get_animation_speed("hurt"))
			if hspeed > 0.0 and hframes > 1:
				_hurt_on = true   # 置位即走・闩的复位权全交给 _on_hurt_finished（§H431 C1）
				# 🔴 T020・A5 抢占即清闩＝hurt 占线那一拍同侧清 _act_on／_act_name（⛔ 连 _act_seq 一起清＝奇偶账要连得住）。
				#    成因＝被抢的动作永远等不到自己的播完信号・不清则该家此后只播 hurt 不播动作（＝死锁・票 §四）。
				_act_on = false
				_act_name = ""
	if hp <= 0.0:
		_die()


## SMOKE_R106_AI 骨架：只读注册表与纯几何反例，不生成生产实体、不运行 Godot。
func _r106_ai_assert(condition: bool, label: String) -> void:
	_r106_ai_checked += 1
	if condition:
		print("[SMOKE-R106-AI] OK %s" % label)
	else:
		_r106_ai_failed += 1
		Dev.err("r106-ai", label)


func _smoke_r106_ai_probe() -> void:
	_r106_ai_checked = 0
	_r106_ai_failed = 0
	var dash_row: Dictionary = Data.ATTACKS["dash"]
	var blast_row: Dictionary = Data.ATTACKS["blast"]
	_r106_ai_assert(String(dash_row["shape"]) == "line" and bool(dash_row["once_per_target"]), "dash 注册表单次锁")
	_r106_ai_assert(int(dash_row["active_frames"]) > 0 and int(dash_row["recovery_frames"]) > 0, "dash 生效与收招拍数为正")
	_r106_ai_assert(String(blast_row["shape"]) == "broken_ring" and String(blast_row["guard_policy"]) == "none", "blast 断环且不自动防")
	_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(50, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "线段中心命中")
	_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 20), Vector2.ZERO, Vector2(100, 0), 7.0), "线段外侧不命中")
	_r106_ai_assert(_r106_segment_hits_for_probe(Vector2(100, 0), Vector2.ZERO, Vector2(100, 0), 7.0), "零长段端点命中")
	_r106_ai_assert(not _r106_segment_hits_for_probe(Vector2(50, 8), Vector2.ZERO, Vector2(100, 0), 7.0), "胶囊边界外侧不命中")
	var source := FileAccess.get_file_as_string("res://scripts/slug.gd")
	var production_source := source.substr(0, source.find("## SMOKE_R106_AI"))
	_r106_ai_assert(not production_source.contains("Area2D.new()"), "零新 Area2D")
	var dash_slice := _r106_source_slice(source, "func _tick_r106_dash(", "func _r106_collect_dash_hit(")
	_r106_ai_assert(not dash_slice.contains("Game.rng") and not dash_slice.contains("create_timer") \
			and not re_search_raw_delta(dash_slice), "dash 零 rng/raw delta/timer")
	_r106_ai_assert(dash_slice.find("_r106_windup_left -= 1") < dash_slice.find("_r106_locked_dir = dir.normalized()"), \
			"windup 末锁方向")
	_r106_ai_assert(dash_slice.contains("_r106_recovery_left = maxi(0, _r106_recovery_left - 1)") \
			and not dash_slice.contains("Input."), "recovery 不被普通输入取消")
	_r106_ai_assert(source.contains("if _primed:") and source.contains("_r106_blast_token = \"\"") \
			and source.contains("Game.main.explode(global_position, 52.0, 3.0, true, \"blast\")"), "bomber 死亡取消并带 blast id")
	var declared := 12
	print("[SMOKE-R106-AI] done checked=%d declared=%d failed=%d geometry=segment-capsule once_per_target=yes runtime=UNEXECUTED" % [
		_r106_ai_checked, declared, _r106_ai_failed])


func _r106_segment_hits_for_probe(point: Vector2, from_pos: Vector2, to_pos: Vector2, radius: float) -> bool:
	var closest := Geometry2D.get_closest_point_to_segment(point, from_pos, to_pos)
	return closest.distance_squared_to(point) <= radius * radius


func _r106_source_slice(source: String, head: String, next_head: String) -> String:
	var start := source.find(head)
	var end := source.find(next_head, start + head.length())
	return source.substr(start, end - start) if start >= 0 and end > start else ""


func re_search_raw_delta(value: String) -> bool:
	## GDScript 无正则字面量；骨架用词法形识别 raw delta 的减法/乘法运算。
	return value.contains("-= delta") or value.contains("+= delta") or value.contains("* delta")
func _die() -> void:
	_end_signature_tell()
	if variant == "jie_shou":
		_end_life_borrow_tell()
		life_borrow_state = "DISSIPATE"
		life_borrow_frames_left = 0
		dead = true
		remove_from_group("enemies")
		collision_layer = 0
		collision_mask = 0
		life_borrow_ended.emit(self)
		sprite.play("die")
		sprite.self_modulate = Color(0.6, 0.55, 0.55)
		Game.safe_delay(0.35, self, false, queue_free)
		return
	## 起手期间死亡必须取消 bomber 爆炸；Dash 死亡同时撤提示。
	if _primed:
		_primed = false
		_prime_t = 0
		Game.main._end_attack_tell(_r106_blast_token)
		_r106_blast_token = ""
	if _r106_attack_token != "":
		Game.main._end_attack_tell(_r106_attack_token)
		_r106_attack_token = ""
	# SPR105 票1 微修：毒 dot 等绕过 take_damage 的死法在此收口血条（普通击杀已发 0＝hud 隐盒幂等）
	if String(_cfg.get("ai", "")) == "boss":
		Game.boss_hp_changed.emit(0.0, max_hp)
	dead = true
	collision_layer = 0
	collision_mask = 0
	sprite.play("die")
	sprite.self_modulate = Color(0.6, 0.55, 0.55)
	if affix == "volatile":
		Game.main.explode(global_position, float(Data.AFFIXES["volatile"]["death_boom"]), 2.0, false)
	if affix == "death":
		var n := int(Data.AFFIXES["death"]["split"])
		for i in n:
			Game.main.spawn_slug("mini", global_position + Vector2(-10 + i * 20, 0))
	# 元素套装：中毒的敌人死亡时爆炸
	if is_instance_valid(Game.main.player) and Game.main.player.set_elem and _poison_t > 0.0:
		Game.main.explode(global_position, 34.0, 2.0, false)
	if _cfg.has("death_cloud"):
		Game.main.spawn_toxic_cloud(global_position)
	Game.main.on_slug_killed(self)
	var kid := String(_cfg.get("split", ""))
	if kid != "":
		for off in [Vector2(-10, 0), Vector2(10, 0)]:
			Game.main.spawn_slug(kid, global_position + off)
	Game.safe_delay(0.35, self, false, queue_free)
