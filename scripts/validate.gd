extends Node
## 启动自检：把「数据写错、贴图缺失、房间类型没接」这类问题在开局就吼出来。
## 所有检查项都进 Dev 日志，F3 面板可回看。

const KNOWN_AI := ["chase", "spitter", "bomber", "boss", "leap", "summon", "erratic", "turret", "echo", "signature"]
const KNOWN_ATLAS := ["slug", "enemy2"]
const KNOWN_ROOM_KINDS := ["start", "combat", "elite", "treasure", "shop", "boss", "answer", "secret", "super_secret", "challenge", "cursed", "shrine"]
## HUD 状态图标 key：与 Upgrades 里 guard/chain/venom 对应
const STATUS_ICON_KEYS := ["guard", "chain", "venom"]
## 面板有特殊映射的图标 key（upgrade_panel._icon_for 走专用贴图），不按 generated/图集校验
const ICON_ALIAS_KEYS := ["drone"]
## 合法的 AI 行为参数键（slug.gd 的 AI 函数只读这些）
const AI_PARAM_KEYS := ["ai_range", "ai_cd", "ai_burst", "ai_spread", "ai_bullet_speed",
	"ai_bullet_dmg", "ai_keep", "ai_dash", "ai_dash_time", "ai_n", "ai_sway", "ai_sway_amp"]
## autoload 解析期看不到全局类名，用 preload 取升级池
const UPGRADES := preload("res://scripts/upgrades.gd")
const DungeonClass := preload("res://scripts/dungeon.gd")
## 局外 meta 层（解锁树表 + 最小可用条目数）
const META := preload("res://scripts/meta.gd")
## 掉落/奖励池静态校验用（_check_payload_refs）
const WeaponsScript := preload("res://scripts/weapons.gd")
const RelicsScript := preload("res://scripts/relics.gd")
## 消费端镜像：实读 game_main.gd:_run_stats() / _settle_meta() 得到的独立期望值。
## 故意不与 Meta 共用一份常量 —— 两份独立来源才能交叉校验出坑 42 型漂移。
const CONSUMER_STATS_KEYS := ["diamonds", "kills", "max_floor", "time", "score"]
const CONSUMER_RETURN_KEYS := ["payout", "crystals"]
## R106 WP1a：攻击 id / class / shape / guard_policy 的独立期望闭集。
## SPR55 §五.1：追加 22 个顶层 id（熔潮 11＋玄渊 11）＝设计实稿 §3.4 表的顶层行；
## 6 个 combo 段（`p3_boil_combo_a/b/c`・`t3_edge_combo_a/b/c`）⛔ 入本表（段不是顶层行，
## 由 `_attack_row_problems(..., allow_optional=false)` 在 segments 内逐段校验）。
const ATTACK_IDS := ["contact", "direct", "fan", "ring", "dash", "sweep", "parry_strike", "blast", "field", "echo", "overhead", "break_point", "w1_bolt", "w1_measure", "w1_rule_pulse", "w2_fan", "w2_mirror_arc", "w2_rule_pulse_a", "w2_rule_pulse_b", "w3_ring", "w3_verdict", "w3_rule_pulse", "p1_tide_fan", "p1_surge", "p1_tide_ring", "p2_flame_fan", "p2_scald_arc", "p2_surge", "p2_tide_ring_b", "p2_scald_field", "p3_boil_fan", "p3_boil_combo", "p3_boil_ring", "t1_gaze_bolt", "t1_void_ring", "t1_sink_dash", "t2_dual_fan", "t2_abyss_arc", "t2_abyss_ring", "t2_grip_field", "t2_void_ring_b", "t3_abyss_ring", "t3_edge_combo", "t3_void_ring"]
const ATTACK_FIELDS := ["id", "class", "shape", "guard_policy", "tell_frames", "active_frames", "recovery_frames", "range", "width", "arc", "radius", "damage", "knockback", "once_per_target", "punish_state"]
## SPR55 §五.1：`theme_pulse`＝新增可选字段（仅 `class=="field"` 行可用・须 bool）。
## SPR60：`name`＝顶层行显示名词（三块补词之一）・顶层 44 行齐备由 `_check_display_names` 判・
##   内嵌段⛔ 入本表（段不要求 name；段误带 name 由 `allow_optional=false` 的「未知字段」门判红）。
const ATTACK_OPTIONAL_FIELDS := ["segments", "gap_deg", "rotation_speed_frames", "theme_pulse", "name"]
## SPR55：两枚 0 伤领地行入白名单（`p2_scald_field` 依设计实稿 §3.4／`t2_grip_field` 依实施单 §五.1）。
const ATTACK_ZERO_DAMAGE_IDS := ["w2_rule_pulse_a", "w3_verdict_red_ring", "p2_scald_field", "t2_grip_field"]
const ATTACK_GUARD_POLICIES := ["auto", "parry", "none"]
const ATTACK_SHAPES := ["none", "line", "fan", "broken_ring", "impact", "old_path"]
const ATTACK_CLASS_SHAPES := {
	"contact": "none",
	"direct": "line",
	"fan": "fan",
	"ring": "none",
	"dash": "line",
	"sweep": "fan",
	"parry_strike": "fan",
	"blast": "broken_ring",
	"field": "fan",
	"echo": "old_path",
	"overhead": "impact",
	"break_point": "impact",
	"theme_ring": "broken_ring",
	"combo": "none",
}
const ATTACK_CLASS_GUARDS := {
	"contact": "auto",
	"direct": "auto",
	"fan": "auto",
	"ring": "auto",
	"dash": "none",
	"sweep": "none",
	"parry_strike": "parry",
	"blast": "none",
	"field": "none",
	"echo": "none",
	"overhead": "none",
	"break_point": "none",
	"theme_ring": "none",
	"combo": "none",
}

## R111 K3：借用行只允许六字段；pose 为独立登记闭集。
const K3_BORROW_FIELDS := ["kind", "reach", "arc_deg", "dmg", "tint", "pose"]
const K3_BORROW_POSES := ["warden_sweep", "mirror_sweep", "pyro_sweep", "abyss_sweep"]


var problems: Array = []


func run() -> Array:
	problems.clear()
	_check_enemies()
	_check_enemy_refs()
	_check_attacks()
	_check_k3_borrows()
	_check_pools()
	_check_rooms()
	_check_textures()
	_check_icons()
	_check_status_icons()
	_check_affixes()
	_check_modifiers()
	_check_upgrades()
	_check_meta()
	_check_themes()
	_check_ai_params()
	_check_contracts()
	_check_registration()
	_check_apply_ids()
	_check_payload_refs()
	_check_squads()
	_check_active_relics()
	_check_suffixes()
	_check_shrine()
	_check_codex()
	_check_abyss()
	# SPR60・三块零显示串补词自证门（深渊十档／图鉴四档／招式顶层 44 行）・纯只读零 rng・⛔ 动腿序
	_check_display_names()
	_check_weapon_kinds()
	_check_boss_weapons()
	_check_ling_cost()
	_check_start_weapon()
	_check_daily()
	_check_asset_registry()
	_check_bg_registry()   # SPR72 票1A・bg 素材入库闸（纯只读盘账・⛔ 挂任何 SMOKE 开关）
	_check_scripts_compile()
	if OS.get_environment("SMOKE_V8") != "":
		_v8_probe()
	# SPR48 波一・D1 死亡段接线自证腿・独立开关 SMOKE_DIE（⛔ 挂 SMOKE_ATTACH：关装配探针时本腿须能单跑）
	# 不 await＝起腿即交还控制・run() 的 problems 返回值与既有探针时序零影响
	if OS.get_environment("SMOKE_DIE") != "":
		_die_leg()
	# SPR48 留痕票 §三・独立开关 SMOKE_RESIDUE（⛔ 挂 SMOKE_DIE・关时一行不打＝现有日志面逐字不变）
	# SPR48 裁 D ②（§H387 裁 O）・独立开关 SMOKE_GREY2（⛔ 挂 SMOKE_RESIDUE・关时一行不打＝现有日志面逐字不变）
	# §H417 裁二・链式起射＝本函数仍 ⛔ await 起射（:112 在册声明「起腿即交还控制・problems 返回时序零影响」照守）・
	#   链内先 await 留痕腿毕，再按 `SMOKE_GREY2` 现读自证起灰版腿・两开关各自独立语义保留（只开 GREY2＝链内跳过留痕腿・仍可单跑）
	#   根因定性＝两条腿并列不 await 时，灰版腿在留痕腿的让位窗内写 `resid_*` 键＝R2 聚合吃进＝**腿交错污染**・非聚合口径错
	if OS.get_environment("SMOKE_RESIDUE") != "" or OS.get_environment("SMOKE_GREY2") != "":
		_res_chain()
	# SPR54 Z5・受击圆三闸＝新立段 `[SMOKE-HITCIRCLE]`・⛔ 新开关（标准 ENVBASE 即跑）・⛔ 并入在册九段（另起第 10 条 done 行）
	# 纯同步＝建→读→free 全在本调用栈内（零 await）・故与 `_res_chain()`／`_die_leg()` 的让位窗天然互斥・位置在 ⛔ 动既有腿序
	_hitcircle_leg()
	# SPR55・Boss 三相成章＝新立段 `[SMOKE-BOSSGRAM]`・⛔ 新开关（标准 ENVBASE 即跑）・⛔ 并入在册九段（另起第 11 条 done 行）
	# 纯同步（零 await）・位置⛔ 动既有腿序：排在 `[SMOKE-HITCIRCLE]` 之后＝两条只读腿互不交错；
	#   本腿会真造 9 只探针 Boss 并拨 `_tick`（消费 rng／造弹幕／走 `on_slug_killed`）⇒ 收腿逐项复位（见段内 FOOTPRINT 行）
	_bossgram_leg()
	if problems.is_empty():
		Dev.info("validate", "自检通过：敌人 %d / 房间 %d / 地图池 %d 层" % [
			Data.ENEMIES.size(), Data.ROOM_META.size(), Data.FLOOR_POOLS.size()])
		Dev.info("validate", "meta：解锁节点 %d · 默认可用 升级%d/遗物%d/武器%d" % [
			META.UNLOCKS.size(),
			_meta_default_usable("upgrade", _meta_ids("upgrade")),
			_meta_default_usable("relic", _meta_ids("relic")),
			_meta_default_usable("weapon", _meta_ids("weapon"))])
	else:
		for p in problems:
			Dev.err("validate", p)
		print("\n========== 启动自检失败（%d 项）==========" % problems.size())
		for p in problems:
			print("  ✗ ", p)
		print("==========================================\n")
	return problems


func _check_enemies() -> void:
	for id in Data.ENEMIES:
		var e: Dictionary = Data.ENEMIES[id]
		if e.has("tex"):
			if String(e["tex"]) == "" or Assets.monster(String(e["tex"])) == null:
				problems.append("敌人 %s 的贴图缺失：%s" % [id, e.get("tex", "")])
		else:
			if not KNOWN_ATLAS.has(e.get("atlas", "")):
				problems.append("敌人 %s 的 atlas 非法：%s" % [id, e.get("atlas", "<空>")])
			if int(e.get("row", -1)) < 0:
				problems.append("敌人 %s 缺 row" % id)
		if not KNOWN_AI.has(e.get("ai", "")):
			problems.append("敌人 %s 的 ai 未实现：%s" % [id, e.get("ai", "<空>")])
		if float(e.get("hp", 0)) <= 0.0:
			problems.append("敌人 %s 血量非正" % id)


## 引用型字段：split / summon 指向的敌人必须存在（启动期就抓，别等玩家打到才报）
func _check_enemy_refs() -> void:
	for id in Data.ENEMIES:
		var e: Dictionary = Data.ENEMIES[id]
		for field in ["split", "summon"]:
			var ref: String = String(e.get(field, ""))
			if ref != "" and not Data.ENEMIES.has(ref):
				problems.append("敌人 %s 的 %s 引用了不存在的敌人：%s" % [id, field, ref])


## R106 WP1a：注册表启动校验；纯函数版供 SMOKE_R106_TELL 做内存负向用例。
func _check_attacks() -> void:
	for problem in _attack_table_problems(Data.ATTACKS):
		problems.append(problem)


## R111 K3：借用表键集、六字段、类型与来源几何/伤害闭集。
func _check_k3_borrows() -> void:
	var expected: Array = []
	for id in Data.ATTACKS:
		if String(Data.ATTACKS[id].get("guard_policy", "")) == "parry":
			expected.append(id)
	var actual: Array = Data.K3_BORROW_MELEE.keys()
	if actual.size() != expected.size():
		problems.append("K3_BORROW_MELEE 键数与顶层白招不符：%d != %d" % [actual.size(), expected.size()])
	for id in actual:
		if not expected.has(id):
			problems.append("K3_BORROW_MELEE 非顶层白招入表：%s" % id)
	for id in expected:
		if not Data.K3_BORROW_MELEE.has(id):
			problems.append("K3_BORROW_MELEE 缺顶层白招：%s" % id)
	if Data.K3_BORROW_MELEE.has("w3_verdict_white_arc"):
		problems.append("K3_BORROW_MELEE 不得为组合白弧建第三行；应继续归一化 parry_strike")
	for id in actual:
		var row = Data.K3_BORROW_MELEE[id]
		if not row is Dictionary:
			problems.append("K3_BORROW_MELEE %s 不是 Dictionary" % id)
			continue
		if row.size() != K3_BORROW_FIELDS.size():
			problems.append("K3_BORROW_MELEE %s 字段数不是六：%d" % [id, row.size()])
		for field in K3_BORROW_FIELDS:
			if not row.has(field):
				problems.append("K3_BORROW_MELEE %s 缺字段：%s" % [id, field])
		for field in row:
			if not K3_BORROW_FIELDS.has(field):
				problems.append("K3_BORROW_MELEE %s 未知字段：%s" % [id, field])
		var kind := String(row.get("kind", ""))
		if not WeaponsScript.KIND_MELEE.has(kind):
			problems.append("K3_BORROW_MELEE %s kind 非近战闭集：%s" % [id, kind])
		var reach_value = row.get("reach", null)
		if not (typeof(reach_value) == TYPE_INT or typeof(reach_value) == TYPE_FLOAT) or float(reach_value) <= 0.0:
			problems.append("K3_BORROW_MELEE %s reach 必须为正数" % id)
		var arc_value = row.get("arc_deg", null)
		if not (typeof(arc_value) == TYPE_INT or typeof(arc_value) == TYPE_FLOAT) or float(arc_value) <= 0.0 or float(arc_value) > 180.0:
			problems.append("K3_BORROW_MELEE %s arc_deg 必须落在 (0,180]" % id)
		var dmg_value = row.get("dmg", null)
		if not (typeof(dmg_value) == TYPE_INT or typeof(dmg_value) == TYPE_FLOAT) or float(dmg_value) <= 0.0:
			problems.append("K3_BORROW_MELEE %s dmg 必须为正数" % id)
		if typeof(row.get("tint", null)) != TYPE_COLOR:
			problems.append("K3_BORROW_MELEE %s tint 必须为 Color" % id)
		var pose := String(row.get("pose", ""))
		if not K3_BORROW_POSES.has(pose):
			problems.append("K3_BORROW_MELEE %s pose 未登记：%s" % [id, pose])
		if Data.ATTACKS.has(id):
			var source: Dictionary = Data.ATTACKS[id]
			if not is_equal_approx(float(row.get("reach", 0.0)), float(source.get("range", 0.0))):
				problems.append("K3_BORROW_MELEE %s reach 与来源不一致" % id)
			if not is_equal_approx(float(row.get("arc_deg", 0.0)), float(source.get("arc", 0.0))):
				problems.append("K3_BORROW_MELEE %s arc_deg 与来源不一致" % id)
			if not is_equal_approx(float(row.get("dmg", 0.0)), float(source.get("damage", 0.0))):
				problems.append("K3_BORROW_MELEE %s dmg 与来源不一致" % id)


## R106 WP1a：注册表启动校验；纯函数版供 SMOKE_R106_TELL 做内存负向用例。
func _attack_row_problems(id: String, d: Dictionary, allow_optional: bool = true) -> Array:
	var issues: Array = []
	for field in ATTACK_FIELDS:
		if not d.has(field):
			issues.append("ATTACKS %s 缺字段：%s" % [id, field])
	for field in d:
		if not ATTACK_FIELDS.has(field) and not (allow_optional and ATTACK_OPTIONAL_FIELDS.has(field)):
			issues.append("ATTACKS %s 未知字段：%s" % [id, field])
	var attack_class := String(d.get("class", ""))
	if not ATTACK_CLASS_SHAPES.has(attack_class):
		issues.append("ATTACKS %s class 非法：%s" % [id, attack_class])
	var shape := String(d.get("shape", ""))
	if not ATTACK_SHAPES.has(shape):
		issues.append("ATTACKS %s shape 非法：%s" % [id, shape])
	elif ATTACK_CLASS_SHAPES.has(attack_class) and ATTACK_CLASS_SHAPES[attack_class] != shape:
		issues.append("ATTACKS %s class/shape 不匹配：%s/%s" % [id, attack_class, shape])
	var guard := String(d.get("guard_policy", ""))
	if not ATTACK_GUARD_POLICIES.has(guard):
		issues.append("ATTACKS %s guard_policy 非法：%s" % [id, guard])
	elif ATTACK_CLASS_GUARDS.has(attack_class) and ATTACK_CLASS_GUARDS[attack_class] != guard:
		issues.append("ATTACKS %s class/guard_policy 不匹配：%s/%s" % [id, attack_class, guard])
	for frame_field in ["tell_frames", "active_frames", "recovery_frames"]:
		var frames = d.get(frame_field, 0)
		if typeof(frames) != TYPE_INT or int(frames) <= 0:
			issues.append("ATTACKS %s %s 必须为正整数" % [id, frame_field])
	if guard != "auto" and int(d.get("tell_frames", 0)) < 21:
		issues.append("ATTACKS %s 特殊攻击 fully-visible 少于 21 拍" % id)
	for geometry_field in ["range", "width", "arc", "radius"]:
		var geometry = d.get(geometry_field, 0)
		if not (typeof(geometry) == TYPE_INT or typeof(geometry) == TYPE_FLOAT) or float(geometry) < 0.0:
			issues.append("ATTACKS %s %s 必须为非负数" % [id, geometry_field])
	var damage_value = d.get("damage", null)
	if not (typeof(damage_value) == TYPE_INT or typeof(damage_value) == TYPE_FLOAT):
		issues.append("ATTACKS %s damage 必须为数值" % id)
	else:
		var damage := float(damage_value)
		if damage < 0.0 or (damage == 0.0 and not ATTACK_ZERO_DAMAGE_IDS.has(id)):
			issues.append("ATTACKS %s damage 非正或零伤未授权" % id)
	var knockback = d.get("knockback", 0)
	if not (typeof(knockback) == TYPE_INT or typeof(knockback) == TYPE_FLOAT) or float(knockback) < 0.0:
		issues.append("ATTACKS %s knockback 必须为非负数" % id)
	if typeof(d.get("once_per_target", null)) != TYPE_BOOL:
		issues.append("ATTACKS %s once_per_target 必须为 bool" % id)
	if typeof(d.get("punish_state", null)) != TYPE_STRING:
		issues.append("ATTACKS %s punish_state 必须为 String" % id)
	var range_value := float(d.get("range", 0))
	var width_value := float(d.get("width", 0))
	var arc_value := float(d.get("arc", 0))
	var radius_value := float(d.get("radius", 0))
	match shape:
		"line", "old_path":
			if range_value <= 0.0 or width_value <= 0.0 or arc_value != 0.0 or radius_value != 0.0:
				issues.append("ATTACKS %s %s 形状字段不匹配" % [id, shape])
		"fan":
			if range_value <= 0.0 or width_value <= 0.0 or arc_value <= 0.0 or arc_value > 360.0 or radius_value != 0.0:
				issues.append("ATTACKS %s fan 形状字段不匹配" % id)
		"broken_ring", "impact":
			if radius_value <= 0.0 or width_value <= 0.0 or range_value != 0.0 or arc_value != 0.0:
				issues.append("ATTACKS %s %s 形状字段不匹配" % [id, shape])
		"none":
			if arc_value != 0.0 or radius_value != 0.0:
				issues.append("ATTACKS %s none 形状字段不匹配" % id)
	if d.has("gap_deg"):
		var gap = d.get("gap_deg")
		if shape != "broken_ring" or not (typeof(gap) == TYPE_INT or typeof(gap) == TYPE_FLOAT) or float(gap) <= 0.0 or float(gap) >= 360.0:
			issues.append("ATTACKS %s gap_deg 非法" % id)
	if d.has("rotation_speed_frames"):
		var rotation = d.get("rotation_speed_frames")
		if shape != "broken_ring" or typeof(rotation) != TYPE_INT or int(rotation) <= 0:
			issues.append("ATTACKS %s rotation_speed_frames 非法" % id)
	# SPR55 §五.1：`theme_pulse` 须为 bool 且仅 `class=="field"` 行可用
	# （combo 段行由 `allow_optional=false` 在上一步先拦成「未知字段」）
	if d.has("theme_pulse"):
		if typeof(d.get("theme_pulse")) != TYPE_BOOL or attack_class != "field":
			issues.append("ATTACKS %s theme_pulse 非法（须 bool 且仅 field 行）" % id)
	if d.has("segments"):
		if attack_class != "combo":
			issues.append("ATTACKS %s segments 非 combo" % id)
		var segments = d.get("segments")
		if not segments is Array or segments.size() != 3:
			issues.append("ATTACKS %s combo 必须恰 3 段" % id)
		else:
			var damage_sum := 0.0
			for segment in segments:
				if not segment is Dictionary:
					issues.append("ATTACKS %s combo 段不是 Dictionary" % id)
					continue
				var segment_id := String(segment.get("id", ""))
				for problem in _attack_row_problems(segment_id, segment, false):
					issues.append("ATTACKS %s 段 %s %s" % [id, segment_id, problem])
				damage_sum += float(segment.get("damage", 0))
			if not is_equal_approx(damage_sum, float(d.get("damage", 0))):
				issues.append("ATTACKS %s combo 段伤害和不等于本体" % id)
	return issues


func _attack_table_problems(table: Dictionary) -> Array:
	var issues: Array = []
	if table.is_empty():
		issues.append("ATTACKS 为空")
		return issues
	for expected_id in ATTACK_IDS:
		if not table.has(expected_id):
			issues.append("ATTACKS 缺 id：%s" % expected_id)
	for id in table:
		if not ATTACK_IDS.has(id):
			issues.append("ATTACKS 未知 id：%s" % id)
		if not table[id] is Dictionary:
			issues.append("ATTACKS %s 不是 Dictionary" % id)
			continue
		var d: Dictionary = table[id]
		if String(d.get("id", "")) != String(id):
			issues.append("ATTACKS %s 的 id 与键不闭" % id)
		for problem in _attack_row_problems(String(id), d, true):
			issues.append(problem)
	return issues



func _check_pools() -> void:
	_check_pool_dict(Data.FLOOR_POOLS)
	for id in Data.FLOOR_POOL_FALLBACK:
		if not Data.ENEMIES.has(id):
			problems.append("兜底刷怪池引用了不存在的敌人：%s" % id)


## V8 可注入：对任意池字典跑同一套校验（问题写进 problems）
func _check_pool_dict(pools: Dictionary) -> void:
	for f in pools:
		var pool: Dictionary = pools[f]
		if pool.is_empty():
			problems.append("第 %d 层刷怪池为空" % f)
		for id in pool:
			if not Data.ENEMIES.has(id):
				problems.append("第 %d 层刷怪池引用了不存在的敌人：%s" % [f, id])


## V8 显式负向用例：构造空刷怪池，证明 _check_pool_dict 拦截生效
func _v8_probe() -> void:
	var bad := {99: {}}
	var saved := problems.duplicate()
	problems.clear()
	_check_pool_dict(bad)
	var caught := false
	for p in problems:
		if String(p).contains("第 99 层刷怪池为空"):
			caught = true
	problems = saved
	Dev.check(caught, "v8", "空池注入被 _check_pool_dict 拦截：%s" % ("通过" if caught else "未拦截！"))
	if caught:
		Dev.info("v8", "负向用例通过：空池拦截 + 恢复无误报")


## F3 编队模板校验：成员 id/词缀引用、数量、权重、起始层
func _check_squads() -> void:
	for sid in Data.SQUADS:
		var s: Dictionary = Data.SQUADS[sid]
		if int(s.get("weight", 0)) < 1:
			problems.append("编队 %s 权重非法" % sid)
		if int(s.get("min_floor", 0)) < 1:
			problems.append("编队 %s min_floor 非法" % sid)
		for m in s.get("members", []):
			var mid: String = String(m.get("id", ""))
			if not Data.ENEMIES.has(mid):
				problems.append("编队 %s 引用了不存在的敌人：%s" % [sid, mid])
			var aff: String = String(m.get("affix", ""))
			if aff != "" and not Data.AFFIXES.has(aff):
				problems.append("编队 %s 成员 %s 引用了不存在的词缀：%s" % [sid, mid, aff])
			if int(m.get("count", 0)) < 1:
				problems.append("编队 %s 成员 %s 数量非法" % [sid, mid])


## F2 主动遗物校验（T4 契约键 / T6 动作注册 / T9 效果分支覆盖）
func _check_active_relics() -> void:
	for id in Data.ACTIVE_RELICS:
		var r: Dictionary = Data.ACTIVE_RELICS[id]
		if float(r.get("cd", 0)) <= 0.0:
			problems.append("主动遗物 %s 冷却非法" % id)
		var ka := String(r.get("key_action", ""))
		if not Assets.ACTION_DEFS.has(ka):
			problems.append("主动遗物 %s 的按键动作未注册：%s" % [id, ka])
		var kind := String(r.get("effect_kind", ""))
		if not ["shield", "dash", "volley", "toxic"].has(kind):
			problems.append("主动遗物 %s effect_kind 未知：%s" % [id, kind])


## F2/A 反应词缀表校验：trigger 枚举、遗物引用、效果分支
func _check_suffixes() -> void:
	for sid in Data.RELIC_SUFFIXES:
		var s: Dictionary = Data.RELIC_SUFFIXES[sid]
		if not ["ON_SHIELD_BREAK", "ON_DASH_START", "ON_VOLLEY_FIRE", "ON_POISON_TICK"].has(String(s.get("trigger", ""))):
			problems.append("词缀 %s trigger 非法：%s" % [sid, s.get("trigger", "")])
		if not Data.ACTIVE_RELICS.has(String(s.get("relic", ""))):
			problems.append("词缀 %s 引用了不存在的遗物：%s" % [sid, s.get("relic", "")])
		if not ["theme_hazard", "heal", "slow_all", "brief_shield"].has(String(s.get("effect", ""))):
			problems.append("词缀 %s effect 未知：%s" % [sid, s.get("effect", "")])
		if float(s.get("cd", 0)) <= 0.0:
			problems.append("词缀 %s 冷却非法" % sid)


## Sprint 13 A：圣所表自洽（id 唯一 / 代价类型合法 / min_floor 有值 / 房型+里程碑登记）
func _check_shrine() -> void:
	var seen := {}
	var legal_costs := ["", "diamonds", "max_hp", "score"]
	for id in Data.SHRINE_OFFERS:
		if seen.has(id):
			problems.append("SHRINE_OFFERS 重复 id：%s" % id)
		seen[id] = true
		var o: Dictionary = Data.SHRINE_OFFERS[id]
		if not legal_costs.has(String(o.get("cost_kind", ""))):
			problems.append("圣所 %s 代价类型非法：%s" % [id, o.get("cost_kind", "")])
		if int(o.get("cost", 0)) < 0:
			problems.append("圣所 %s 代价为负" % id)
		if int(o.get("min_floor", 0)) < 1:
			problems.append("圣所 %s 缺 min_floor" % id)
	if not Data.ROOM_META.has("shrine"):
		problems.append("shrine 房型缺 ROOM_META 元信息")
	if not Data.MILESTONES.has("first_shrine"):
		problems.append("缺 first_shrine 里程碑文案")
	# 圣所分配确定性抽查：floor>=3 每层恰 1 间 shrine、floor<3 无（Sprint 13 A；
	# 本地 rng 固定种子，不消费 Game.rng——E1 零影响）
	var drng := RandomNumberGenerator.new()
	drng.seed = 20261107
	for fn in [1, 2, 3, 5, 9]:
		var d := DungeonClass.generate(fn, drng, 9)
		var n := 0
		for c in d.rooms:
			if String(d.rooms[c].get("kind", "")) == "shrine":
				n += 1
		if fn < 3 and n != 0:
			problems.append("floor %d 不应有圣所（实得 %d 间）" % [fn, n])
		if fn >= 3 and n != 1:
			problems.append("floor %d 应恰 1 间圣所（实得 %d 间）" % [fn, n])
		# B4【断言性质：前提守卫型恒过】shrine 恒非起点房——_enter_room 早于 _roll_calamity
		# 的时序不对称当前无害依赖此条；生成规则不变则本断言恒过，其价值在「前提被破坏时
		# 当场报错」而非每日回归信号。未来放宽房型/分配规则时在此报错（锁前提，不改时序 → 零 E1 漂移）
		# 【Sprint 17 B 复核】维持「前提守卫型恒过」分类，不需补强；本批只补标注，不改断言逻辑。
		for c in d.rooms:
			if String(d.rooms[c].get("kind", "")) == "shrine" and c == Vector2i.ZERO:
				problems.append("floor %d 的 shrine 落在起点房 Vector2i.ZERO（B4 前提被破坏）" % fn)


## Sprint 13 C：图鉴结构自洽（kinds 分类齐 / last_run 存在 / 校验器与数据表对齐）
func _check_codex() -> void:
	for k in Game.CODEX_KINDS:
		if not Game.codex.has(k):
			problems.append("codex 缺少分类：%s" % k)
	if not Game.codex.has("last_run"):
		problems.append("codex 缺少 last_run")
	if not Game._codex_id_valid("enemies", "goblin"):
		problems.append("codex 校验器误拒合法敌人 id：goblin")
	if Game._codex_id_valid("enemies", "no_such_enemy"):
		problems.append("codex 校验器接受了未知敌人 id")
	if not Game._codex_id_valid("themes", "toxic"):
		problems.append("codex 校验器误拒合法主题 rule：toxic")
	if not Data.RELIC_SUFFIXES.is_empty():
		var some_sid: String = String(Data.RELIC_SUFFIXES.keys()[0])
		if not Game._codex_id_valid("suffixes", some_sid):
			problems.append("codex 校验器误拒合法词缀 id：%s" % some_sid)
	# Sprint 19 A：shrine 第六类白名单正反两向（合法 id = SHRINE_OFFERS 键集）
	if not Game._codex_id_valid("shrine", "blood_relic"):
		problems.append("codex 校验器误拒合法圣所 id：blood_relic")
	if Game._codex_id_valid("shrine", "no_such_offer"):
		problems.append("codex 校验器接受了未知圣所 id")
	# Sprint 20 A：FLAVOR 全六类覆盖门——每个可发现 id 都要有手记，缺一条即「表不齐」
	# （与 icon_codex 同根的防漏门；计数按 "/" 前缀分桶）
	var fcount := {}
	for fk in Data.FLAVOR:
		fcount[String(fk).split("/")[0]] = int(fcount.get(String(fk).split("/")[0], 0)) + 1
	var fexpect := {"enemies": Data.ENEMIES.size(), "relics": Relics.POOL.size(),
		"suffixes": Data.RELIC_SUFFIXES.size(), "themes": Data.FLOOR_THEMES.size(),
		"bosses": Data.codex_bosses_total(), "shrine": Data.SHRINE_OFFERS.size()}
	for fk in fexpect:
		if int(fcount.get(fk, 0)) != int(fexpect[fk]):
			problems.append("FLAVOR %s 覆盖不全：%d/%d" % [fk, int(fcount.get(fk, 0)), int(fexpect[fk])])
	# 图标登记断言：PNG 已生成但 GEN_NAMES 漏登记 = Assets.g() 返回 null → 静默白框（核验 🟡 修复）
	if Assets.g("icon_codex") == null:
		problems.append("icon_codex 已生成但未登记 GEN_NAMES（Assets.g 返回 null → 主菜单图鉴按钮静默白框）")
	# 【Sprint 17 B 断言性质：前提守卫型恒过】当前 CODEX_BOONS 四档 kind 均非 suffixes（data.gd），
	# 本遍历门恒过；价值在「未来扩表误把 suffixes 当阈值」时启动期当场报错，不是每日回归信号。
	# 真防线是本门（判据端切链）；player.gd SMOKE_CODEX_BOON「派生不变」断言同属前提守卫型。
	# Sprint 15 P0 红线（判据端切链）：CODEX_BOONS.kind 不得为 "suffixes"——
	# 否则「送词缀 → mark_codex → 发现度上升 → 更多 boon」正反馈自激。
	# 若产品确需 suffixes 阈值，须改用「不回写图鉴的内部绑定路径」（草案 §3.1 备选）并重做此门
	for bid in Data.CODEX_BOONS:
		if String(Data.CODEX_BOONS[bid].get("kind", "")) == "suffixes":
			problems.append("CODEX_BOONS.%s 以 suffixes 为阈值（boon 自激正反馈——P0 红线）" % bid)
	# Sprint 19 §九-2 P0 防线：CODEX_BOONS.kind 不得为 "shrine"——防「交换 → 加 boon → 更易交换」
	# 正反馈（与上面 suffixes 禁令同型）。shrine 是第六类发现集，不是阈值类别。
	# 【断言性质：前提守卫型恒过】当前四档 kind 均非 shrine，价值在「未来扩表误把 shrine 当阈值」时报错。
	for bid in Data.CODEX_BOONS:
		if String(Data.CODEX_BOONS[bid].get("kind", "")) == "shrine":
			problems.append("CODEX_BOONS.%s 以 shrine 为阈值（交换→boon 正反馈——P0 红线）" % bid)
	# Sprint 16 A：誓约表与印记一一对应（锚点即装备印记）
	if Data.OATH_CONDITIONS.size() != Data.SIGILS.size():
		problems.append("OATH_CONDITIONS 应与 SIGILS 一一对应（%d vs %d）" % [Data.OATH_CONDITIONS.size(), Data.SIGILS.size()])
	for sid in Data.SIGILS:
		if not Data.OATH_CONDITIONS.has(sid):
			problems.append("誓约缺印记对应条目：%s" % sid)
		elif (Data.OATH_CONDITIONS[sid]["watched"] as Array).is_empty():
			problems.append("誓约 %s 无监听事件" % sid)
	# Sprint 16 D：FLAVOR 覆盖三主题 Boss（防「表写了没接上」——文案不入分母/白名单）
	for bid in Data.CODEX_BOSS_NAMES:
		if not Data.FLAVOR.has("bosses/" + bid):
			problems.append("FLAVOR 缺主题 Boss 手记：%s" % bid)


## Sprint 17 C：每日分享码格式/校验位 + DAILY_PATH 读档容错 + 主菜单显示文本（纯只读，不写盘）
## Sprint 21 C：深渊难度档乘子表自洽门（tier 单调 / 乘子>0 / 无 NaN / 尺寸==ABYSS_MAX_TIER）
func _check_abyss() -> void:
	if not (Data.ABYSS_TIERS is Dictionary):
		problems.append("ABYSS_TIERS 必须为 Dictionary")
		return
	if int(Data.ABYSS_MAX_TIER) <= 0:
		problems.append("ABYSS_MAX_TIER 必须为正整数")
	if Data.ABYSS_TIERS.size() != int(Data.ABYSS_MAX_TIER):
		problems.append("ABYSS_TIERS 尺寸 %d 不等于 ABYSS_MAX_TIER %d" % [Data.ABYSS_TIERS.size(), int(Data.ABYSS_MAX_TIER)])
	var prev_hp := 0.0
	var prev_speed := 0.0
	var prev_dmg := 0.0
	for t in range(1, int(Data.ABYSS_MAX_TIER) + 1):
		if not Data.ABYSS_TIERS.has(t):
			problems.append("ABYSS_TIERS 缺 tier %d" % t)
			continue
		var row: Dictionary = Data.ABYSS_TIERS[t]
		for k in ["hp", "speed", "dmg"]:
			if not row.has(k):
				problems.append("ABYSS_TIERS[%d] 缺 %s" % [t, k])
				continue
			var v: float = float(row[k])
			if not is_finite(v) or v <= 0.0:
				problems.append("ABYSS_TIERS[%d].%s 非法（%s）" % [t, k, str(v)])
		if not (row.has("hp") and row.has("speed") and row.has("dmg")):
			continue
		var hp: float = float(row["hp"])
		var speed: float = float(row["speed"])
		var dmg: float = float(row["dmg"])
		if t > 1 and (hp < prev_hp or speed < prev_speed or dmg < prev_dmg):
			problems.append("ABYSS_TIERS tier %d 乘子非单调非减" % t)
		prev_hp = hp
		prev_speed = speed
		prev_dmg = dmg


## SPR60・三块零显示串补词自证门（深渊十档／图鉴四档／招式顶层 44 行）。
## 只判「name 为存在且非空的 String」——⛔ 判词面内容（词表＝设计实稿 §一–§三・内容归作者裁）。
## 遍历域一律现读在册闭集（`Data.ABYSS_TIERS`／`Data.CODEX_BOONS`／`ATTACK_IDS`）・⛔ 本函数内手写第二个名单。
## 行数与 id 齐备由既有门管（`_check_abyss` 尺寸／`_attack_table_problems` 缺 id 与未知 id）・本门⛔ 重复立闸。
## segments 内嵌段⛔ 入本门：段不要求 name，且段走 `_attack_row_problems(..., allow_optional=false)`——
## 段若误带 name 早被该门「未知字段」判红，本门不重复。
func _check_display_names() -> void:
	var miss_abyss := []
	for t in Data.ABYSS_TIERS:
		var nm_tier = Data.ABYSS_TIERS[t].get("name", null)
		if typeof(nm_tier) != TYPE_STRING or String(nm_tier) == "":
			miss_abyss.append(str(t))
	if not miss_abyss.is_empty():
		problems.append("ABYSS_TIERS.name 缺或非非空 String（%d 档・缺=%s）" % [Data.ABYSS_TIERS.size(), ",".join(miss_abyss)])
	var miss_boon := []
	for bid in Data.CODEX_BOONS:
		var nm_boon = Data.CODEX_BOONS[bid].get("name", null)
		if typeof(nm_boon) != TYPE_STRING or String(nm_boon) == "":
			miss_boon.append(String(bid))
	if not miss_boon.is_empty():
		problems.append("CODEX_BOONS.name 缺或非非空 String（%d 档・缺=%s）" % [Data.CODEX_BOONS.size(), ",".join(miss_boon)])
	var miss_atk := []
	for id in ATTACK_IDS:
		if not Data.ATTACKS.has(id):
			miss_atk.append(String(id) + "(缺行)")
			continue
		var nm_atk = Data.ATTACKS[id].get("name", null)
		if typeof(nm_atk) != TYPE_STRING or String(nm_atk) == "":
			miss_atk.append(String(id))
	if not miss_atk.is_empty():
		problems.append("ATTACKS 顶层.name 缺或非非空 String（须 %d 行・缺=%s）" % [ATTACK_IDS.size(), ",".join(miss_atk)])


## S38 T-M M3 ＋ T-N 的源码侧闸：形态判别（V-A1/A2/A3）与近战抽取守恒（HP-2/HP-3）的静态门。
## 🔴 三段各有各自的反证刀，⛔ 拿「DEFS 里还没近战」当这一段无缺口：
##    · kind 覆盖段查的是**存量 21 条**，今天就有牙（少一条 kind 立刻红）；
##    · 字段齐全段在 T-O 落数据前是**空转**（0 条非 projectile 可查），性质＝待触发，⛔ 记作 PASS；
##    · 源码段查 `_swing()` 本体，_swing 还没落地时直接报问题（不是跳过）——这就是 T-N 的开工闸。
## ⛔ 字段名与形态名一律从 Weapons.MELEE_FIELDS / KIND_* 取，本函数内不手写第二个名单（两套账必漂移）。
func _check_weapon_kinds() -> void:
	var defs: Dictionary = WeaponsScript.DEFS
	var allowed: Array = WeaponsScript.KIND_PROJECTILE + WeaponsScript.KIND_MELEE
	var extra_outside := []
	var n_melee := 0
	for wid in defs:
		var d: Dictionary = defs[wid]
		var k := String(d.get("kind", ""))
		if k == "":
			problems.append("武器 %s 的 DEFS 缺 kind：%s" % [String(wid),
				"分派侧读 [\"kind\"] 当场崩、读 get(\"kind\",\"\") 静默当 projectile——V-A1 边界态点名「不得静默」"])
			continue
		if not allowed.has(k):
			problems.append("武器 %s 的 kind「%s」不在允许集合 %s（自创形态名＝分派两不靠，挥出去没人结算）" % [
				String(wid), k, str(allowed)])
			continue
		if WeaponsScript.is_melee_kind(k):
			n_melee += 1
			for f in WeaponsScript.MELEE_FIELDS:
				if not d.has(f):
					problems.append("非弹幕 %s（kind=%s）缺 MELEE_FIELDS 里的 %s：口径 V-A3「缺任一⇒该把不可装备，⛔ 回退 rifle 参数」" % [
						String(wid), k, String(f)])
			if int(d.get("reach", 0)) <= 0:
				problems.append("非弹幕 %s 的 reach=%s 须 >0：0 距离的扇形扫不到任何敌人，命中面恒空" % [
					String(wid), str(d.get("reach", 0))])
			var arc := float(d.get("arc_deg", 0.0))
			if arc <= 0.0 or arc > 180.0:
				problems.append("非弹幕 %s 的 arc_deg=%f 须 ∈ (0,180]：>180 的扇形角度判据会翻面，360 就成了环盾 AoE（实稿 §3.2）" % [
					String(wid), arc])
			if float(d.get("interval", 0.0)) <= 0.0:
				problems.append("非弹幕 %s 的 interval=%f 须 >0：0 射速＝每物理帧一抽（E1 守恒数被帧数绑架）" % [
					String(wid), float(d.get("interval", 0.0))])
			if int(d.get("mag", 0)) < 1:
				problems.append("非弹幕 %s 的 mag=%d 须 >=1：配额 0＝永远在过载，第一次挥击就交不出去" % [
					String(wid), int(d.get("mag", 0))])
			if float(d.get("reload", 0.0)) <= 0.0:
				problems.append("非弹幕 %s 的 reload=%f 须 >0：0 复位＝架式配额没有代价，「不能无限连挥」的设计落空" % [
					String(wid), float(d.get("reload", 0.0))])
			# V-A3 后半：规格外字段——「出现了不报错，但报告点名」，所以进打印不进 problems。
			for xf in ["count", "spread", "speed", "life", "pierce", "explosive"]:
				if d.has(xf):
					extra_outside.append("%s.%s" % [String(wid), xf])
	# ── 源码侧：_swing() 本体与分派单源（T-N N1/N2；HP-2 恒 1 抽、HP-3 三种规避写法）──
	var pl_src := _strip_comments(FileAccess.get_file_as_string("res://scripts/player.gd"))
	var swing := _slice(pl_src, "func _swing(", "\n\nfunc ")
	if swing == "":
		problems.append("player.gd 找不到 _swing()：真·非弹幕三种形态没有结算入口（V-A2 与 HP-2 都无从判起）")
	else:
		if swing.contains("spawn_player_bullet"):
			problems.append("_swing() 里出现 spawn_player_bullet：近战＝伪近战（V-A2「melee 任意一次挥击产生子弹即红」的源码侧同账）")
		if swing.contains("Game.fx_rng.randf"):
			problems.append("_swing() 用 fx_rng 取判定数：HP-3 禁第②条（fx_rng 是表现层种子，那样 Game.rng 那格仍然空着）")
		var draws := swing.count("Game.rng.randf(")
		if draws != 1:
			problems.append("_swing() 里 Game.rng.randf( 出现 %d 次：HP-2 要「每次动作恒消费恰 1 次」，0＝整条随机流前移一格、2＝后移（V-E1d 两把刀）" % draws)
		var top_level := false
		for ln in swing.split("\n"):
			if String(ln).contains("Game.rng.randf("):
				top_level = String(ln).begins_with("\t") and not String(ln).begins_with("\t\t")
				break
		if draws > 0 and not top_level:
			problems.append("_swing() 的 randf 不在函数体顶层（被缩进＝它进了某个分支）：HP-3 禁第③条「没打中就不抽」的字面形态")
		if not swing.contains("melee_rng_draws += 1"):
			problems.append("_swing() 未累加 melee_rng_draws：计数器与真实抽取两套账，守恒断言只能自证（V-E1a 假绿面）")
		if not swing.contains("_stance_open()"):
			problems.append("_swing() 没走 _stance_open() 这个架式窗口共用入口（实施单 B1 约束：近战⛔ 另起一套窗口）")
	var aim := _slice(pl_src, "func _update_aim_and_fire(", "\n\nfunc ")
	if not aim.contains("_swing()") or not aim.contains("_fire()"):
		problems.append("_update_aim_and_fire 未按形态分派到 _swing()/_fire()：近战没有触发路径（N2）")
	if not aim.contains("is_melee_kind"):
		problems.append("分派没走 Weapons.KIND_MELEE 单源（形态名散写在 if 里＝validate 查一份、player 认另一份）")
	print("[S38-A1] DEFS %d 条 kind 全覆盖 · 真·非弹幕 %d 条（字段/范围查 %d 条规格外字段）· _swing 源码段=%s" % [
		defs.size(), n_melee, extra_outside.size(), "已落地" if swing != "" else "缺失"])
	if not extra_outside.is_empty():
		print("[S38-A3] 规格外字段（V-A3 只点名不判红）：[%s]" % ", ".join(extra_outside))


## Sprint 36 T-C3：Boss 专武「一部分性能比 Boss 还强」的死值断言（实稿 §7.2／实施单 C3）。
## 🔴 dps 一律从 Weapons.DEFS 与 Data.BOSS_PULSE_BASE **现算**，⛔ 把 §7.2 那几个 0.667/0.909/0.769
##    抄进代码——抄进来就成了「断言自证自己」，改 Boss 脉冲不会红（AGENTS §5「前提守卫型恒过」）。
## ⛔ 也不写死「14 把」这种名单数：那是实稿 §6.3 的事，增删一把专武不该把这道门判红（GUARD-1 同型缺陷）。
func _check_boss_weapons() -> void:
	var defs: Dictionary = WeaponsScript.DEFS
	var own: Dictionary = WeaponsScript.BOSS_WEAPON
	var per_total := {}
	var per_surpass := {}
	for wid in own:
		var id := String(wid)
		if not defs.has(id):
			problems.append("BOSS_WEAPON 指向 DEFS 里没有的专武：%s（掉落会给到未知 id → give_weapon 静默回退 rifle）" % id)
			continue
		var bid := String(own[id])
		if not Data.CODEX_BOSS_NAMES.has(bid):
			problems.append("专武 %s 的归属 Boss「%s」不在 CODEX_BOSS_NAMES 三键里" % [id, bid])
			continue
		if not Data.BOSS_PULSE_BASE.has(bid):
			problems.append("Data.BOSS_PULSE_BASE 缺 Boss「%s」的脉冲基准，反超无从比较" % bid)
			continue
		var w: Dictionary = defs[id]
		if not w.has("dmg") or not w.has("interval") or float(w["interval"]) <= 0.0:
			problems.append("专武 %s 缺 dmg/interval 或 interval<=0：§7.2 的反超口径要求每条 bw_* 都有这两个字段" % id)
			continue
		if w.has("meta"):
			problems.append("专武 %s 带了 meta 键「%s」：W3=A 裁定不给专武建 UNLOCKS 节点，建了就把「无限制」重新变成收费" % [id, w["meta"]])
		per_total[bid] = int(per_total.get(bid, 0)) + 1
		var p: Dictionary = Data.BOSS_PULSE_BASE[bid]
		var dps_boss: float = float(p["dmg"]) / float(p["interval"])
		var dps_w: float = float(w["dmg"]) / float(w["interval"])
		if dps_w >= dps_boss * Data.WEAPON_SURPASS_RATIO:
			per_surpass[bid] = int(per_surpass.get(bid, 0)) + 1
		elif dps_w > dps_boss:
			problems.append("专武 %s 落进灰区：dps %.3f 没到反超线 %.3f 却高于 Boss 自身 %.3f（C3 要求非反超把须 <= dps_boss）" % [
				id, dps_w, dps_boss * Data.WEAPON_SURPASS_RATIO, dps_boss])
	# bw_ 前缀但没归属＝定向掉落永远抽不到它（名单与表脱钩的静默半截活）
	for id in defs:
		var sid := String(id)
		if sid.begins_with("bw_") and not own.has(sid):
			problems.append("bw_ 专武 %s 未登记进 BOSS_WEAPON（有定义、无归属 → 永远不掉落）" % sid)
	# 专武不得挤进随机池：DROP_POOL 是商店/大宝箱/旧 Boss 房的共用入口（W3=A 的补偿条款）
	for pid in WeaponsScript.DROP_POOL:
		if String(pid).begins_with("bw_"):
			problems.append("专武 %s 进了 DROP_POOL：那会把「定向掉落」重新变成随机掉落，且牵动 random_unlocked() 的取模分母" % pid)
	# 每组恰好 2 把反超（实施单 C3），且组不能空到「一部分」不成立
	for bid in Data.CODEX_BOSS_NAMES:
		var total := int(per_total.get(bid, 0))
		var surpass := int(per_surpass.get(bid, 0))
		if total == 0:
			problems.append("Boss「%s」名下没有任何专武，但 BOSS_WEAPON 本应覆盖三只主题 Boss" % bid)
			continue
		if total < 3:
			problems.append("Boss「%s」的专武只有 %d 把，「一部分性能更强」在 1–2 把组里没有意义" % [bid, total])
		if surpass != 2:
			problems.append("Boss「%s」的专武反超把数 = %d，口径要求恰好 2（R=%.2f，abyss_tier=0 取表值）" % [
				bid, surpass, Data.WEAPON_SURPASS_RATIO])
	# 🔴 C3 补漏（运行时闭环）：上面全绿只证明「表」自洽，不证明掉落侧查这张表时拿对了 key。
	#    BOSS_WEAPON 的 key 是 CODEX_BOSS_NAMES 三键，而 Data.boss_for_floor 返回的是主题 Boss id
	#    （skeleton_king / demon / dragon / boss），两个集合无交集 ⇒ 子集恒空 ⇒ 静默退回随机池，
	#    T-B3「一枪没响」而表门一条不红。这里把「掉落侧的 Boss id 从哪儿来」钉成机检。
	var main_src := FileAccess.get_file_as_string("res://scripts/game_main.gd")
	var drop_fn := _strip_comments(_slice(main_src, "func _boss_weapon_drop(", "func _codex_boss_at_floor("))
	if drop_fn == "":
		problems.append("game_main.gd 找不到 _boss_weapon_drop()：Boss 房定向掉落没有实现入口")
	elif drop_fn.contains("Data.boss_for_floor"):
		problems.append("_boss_weapon_drop() 拿 Data.boss_for_floor 当 Boss id：那是主题 Boss id，与 CODEX_BOSS_NAMES 三键无交集 ⇒ 专武子集恒空、定向掉落静默退回随机池")
	elif not drop_fn.contains("_codex_boss_at_floor("):
		problems.append("_boss_weapon_drop() 没走 _codex_boss_at_floor()：Boss id 来源失去单点，掉落侧无法与生成侧对账")
	elif not drop_fn.contains('stable_hash("%s#%d"'):
		problems.append("_boss_weapon_drop() 的 key 拼法偏离 HP-3：须 Game.stable_hash(\"%s#%d\" % [key, i])（与 :1795／:4063 同源），自创拼法＝同局同层重打不再可复现")
	var map_fn := _strip_comments(_slice(main_src, "func _codex_boss_at_floor(", "func _arena_center("))
	if map_fn == "":
		problems.append("game_main.gd 找不到 _codex_boss_at_floor()：定向掉落缺「本层是哪只主题 Boss」的单源")
	else:
		for bid2 in Data.CODEX_BOSS_NAMES:
			var id2 := String(bid2)
			if not map_fn.contains('"' + id2 + '"'):
				problems.append("_codex_boss_at_floor() 不返回 Boss「%s」：这只的主题 Boss 层永远不掉专武（表有货、路不通）" % id2)
			var subset: Array = WeaponsScript.boss_weapon_ids(id2)
			if subset.is_empty():
				problems.append("Boss「%s」经 _codex_boss_at_floor 能取到、但子集为空：归属表与三键脱钩" % id2)
			for one in subset:
				if not String(one).begins_with("bw_"):
					problems.append("Boss「%s」的子集里混进了非专武 %s：商店／大宝箱的货会从这里漏进 Boss 房" % [id2, one])
		# 优先链必须与 _enter_room 生成侧同序（third > sovereign > warden）：27/59 层三只 Boss 的判定同时命中，
		# 顺序颠倒 = 掉的是另一只的专武，静态表照样全绿。
		var p_third := map_fn.find("_is_third_floor(")
		var p_sov := map_fn.find("_is_sovereign_floor(")
		var p_war := map_fn.find("_is_warden_floor(")
		if p_third < 0 or p_sov < 0 or p_war < 0:
			problems.append("_codex_boss_at_floor() 缺生成侧判定（third/sovereign/warden 三选一没出现）：会与 _enter_room 的 Boss 生成脱钩")
		elif not (p_third < p_sov and p_sov < p_war):
			problems.append("_codex_boss_at_floor() 优先链与生成侧不一致（应为 third→sovereign→warden）：共判层会掉到另一只 Boss 的专武上")
	# 🔴 补集陷阱：查不到本场 Boss 时子集必须是空表（调用方据此退回旧路径）。
	#    boss_weapon_ids 内部拿 `BOSS_WEAPON.get(id, "")` 比对，默认值正是空串——不挡这一刀，
	#    「未登记归属」的全部武器（四把基础枪＋三把 mw_*）就被当成这只 Boss 的专武，
	#    常规 Boss 房当场换掉掉落来源，而静态表门一条不红。key 用 ""＋主题 Boss id 两种真实取值。
	for bad_bid in ["", String(Data.boss_for_floor(1)), String(Data.boss_for_floor(5))]:
		if not WeaponsScript.boss_weapon_ids(bad_bid).is_empty():
			problems.append("boss_weapon_ids(\"%s\") 返回非空子集：补集泄漏——没归属的武器被当成某只 Boss 的专武，常规 Boss 房掉落来源被换掉" % bad_bid)
	print("[S36-C3] 定向掉落闭环：boss_id 单源=_codex_boss_at_floor，三键可达，优先链 third<sovereign<warden")


func _check_daily() -> void:
	var code := Game.daily_share_code()
	if not code.begins_with(Game.daily_key() + "-"):
		problems.append("每日分享码未以今日日期键开头：%s" % code)
	if not Game.daily_share_code_valid(code):
		problems.append("每日分享码校验位不匹配：%s" % code)
	if Game.daily_share_code_valid(code + "0"):
		problems.append("每日分享码篡改未被拦截")
	if Game.daily_share_code_key(code) != Game.daily_key():
		problems.append("每日分享码日期键读回不一致")
	# 坏档降级：非 Array / 非 Dictionary / 非法 key / 负数值 四类输入都必须安全返回空数组
	for bad in ["garbage", 42, {"x": 1}, [1, "x", {"key": "bad", "layers": -1, "time": -1.0}]]:
		var h := Game.sanitize_daily_history(bad)
		if not (h is Array) or not h.is_empty():
			problems.append("daily 历史坏档降级失败：%s" % str(bad))
	var hist := Game.daily_history()
	if not (hist is Array) or hist.size() > 7:
		problems.append("DAILY_PATH 读档返回的本地榜非法（应为 ≤7 条 Array）")
	for e in hist:
		if not (e is Dictionary) or String(e.get("key", "")).length() != 8 \
				or int(e.get("layers", 0)) < 0 or float(e.get("time", 0.0)) < 0.0:
			problems.append("DAILY_PATH 本地榜条目非法：%s" % str(e))
	# 主菜单显示文本同源校验（不建 UI 节点，避免启动期碰菜单树）
	var shown := Game.daily_history_text()
	if not shown.begins_with("近 7 日：") or shown.is_empty():
		problems.append("每日本地榜显示文本异常：%s" % shown)
	# Sprint 17 QA 补强 Major#1：主菜单挂接线源码回读。
	# SMOKE 下 menu._ready 走 show_page("")，_build_main_page() 从不执行；探针用脱离树
	# holder 直调 build_daily_share_widgets() → 删掉挂接行四门控与断言仍全绿。
	# 启动期锁挂接字符串（照 _check_contracts 的源码回读范式），零生产逻辑改动、零并发风险。
	var menu_src := FileAccess.get_file_as_string("res://scripts/menu.gd")
	var main_page_src := _slice(menu_src, "func _build_main_page()", "func build_daily_share_widgets(")
	if main_page_src == "" or not main_page_src.contains("build_daily_share_widgets(left)"):
		problems.append("主菜单 _build_main_page 未挂接 build_daily_share_widgets(left)（挂接线断开）")
	if Game.daily_path() == "":
		problems.append("daily_path 为空")


## S46 闭环闸（O4 孤儿产物普查・裁定 裁-3 第二段）：`resources/texture/generated/` 每一枚 PNG 必须
## 满足「①在 GEN_NAMES ∨ ②活树里有字面加载点」，二者皆无 ⇒ problem。
## 生产闸 ⛔ 携带「这批故意不管」的名单——归档宣告留在 _tools/s46_zoom128/gate_asset_registry.py 人工维护。
## 判据源＝代码现读・⛔ production/** 文档：SPR25:42 那句「prop_vine 被 boss.gd:261 引用・非孤立资产」的锚
## 早已腐烂，却替一堵「看得见子弹打得到、玩家看不见」的墙背了整代普查的书（锚失效即断言作废）。
const REGISTRY_PNG_DIR := "res://resources/texture/generated"
const REGISTRY_SCAN_ROOTS := ["res://scripts", "res://scene", "res://tests", "res://tools", "res://addons"]
const REGISTRY_SKIP_DIRS := ["_backup", "__pycache__", ".godot", ".git"]
const REGISTRY_TEXT_EXTS := ["gd", "tscn", "tres", "godot"]
# S46 第十轮・主理人裁定（甲）＝豁免白名单（12-09 21:4x）：作者票-2 已裁「只改文档标注・文件不动」，
# 本闸若把同批件判 problem 即与作者裁定相冲 ⇒ 走豁免。⛔ (乙) 登记进 GEN_NAMES（造「登记了但不绘制」的假账）・
# ⛔ (丙) 补加载点（＝改 weapons.gd・超出作者授权面）。
# 逐枚自带出处、⛔ 静默豁免（出处为空 ⇒ 不生效・当漏网）。豁免 ≠ 在册：这些件仍零加载点、⛔ 当现役素材引用。
const REGISTRY_EXEMPT := {
	"wpn_shotgun": "作者 12-09 20:2x 票-2「只改文档标注，文件不动」（SPR46_主理人裁定_首批删除授权与正典标注_v1.md:3）・标注落点 SPR25_美术合规与原创规格.md:51",
	"wpn_rifle": "同上票-2・标注落点 SPR25_美术合规与原创规格.md:51（四枚同批・git tracked=YES）",
	"wpn_railgun": "同上票-2・标注落点 SPR25_美术合规与原创规格.md:51",
	"wpn_launcher": "同上票-2・标注落点 SPR25_美术合规与原创规格.md:51",
}
# 作者票-2 同批还含 `resources/texture/icon.png`，但本闸分母只有 generated/*.png（不扩面）⇒ 只点名不入账。
const REGISTRY_EXEMPT_DECLARED := ["icon"]
var _reg_load_rx: RegEx = null
var _reg_png_rx: RegEx = null


func _check_asset_registry() -> void:
	var dir := DirAccess.open(REGISTRY_PNG_DIR)
	if dir == null:
		problems.append("资产登记闸：打不开 " + REGISTRY_PNG_DIR + "・本闸未执行・⛔ 当通过")
		return
	var on_disk: Array = []
	for f in dir.get_files():
		if String(f).ends_with(".png"):
			on_disk.append(String(f).trim_suffix(".png"))
	on_disk.sort()
	var loaded := {}
	var src_files := _collect_load_stems(loaded)
	if src_files == 0:
		Dev.info("validate", "资产登记闸作废：可读源码 0 份（导出包内 .gd 已编译为 .gdc）・⛔ 把「零加载点」当结论")
		return
	var tier1 := 0
	var tier2 := 0
	var exempt := 0
	var miss := 0
	var exempt_hit: Array = []
	var redundant: Array = []
	for stem in on_disk:
		if Assets.GEN_NAMES.has(stem):
			tier1 += 1
			if REGISTRY_EXEMPT.has(stem):
				redundant.append(String(stem))
		elif loaded.has(stem):
			tier2 += 1
			if REGISTRY_EXEMPT.has(stem):
				redundant.append(String(stem))
		elif REGISTRY_EXEMPT.has(stem) and String(REGISTRY_EXEMPT[stem]).strip_edges() != "":
			exempt += 1
			exempt_hit.append(String(stem))
		else:
			miss += 1
			problems.append("零加载点未登记：generated/" + String(stem) + ".png 既不在 GEN_NAMES（Assets.g 返回 null＝不绘制）也无字面加载点、且不在豁免表・复现：grep -rn \"" + String(stem) + ".png\" scripts/ scene/ tests/ tools/")
	var ghost := 0
	for s in Assets.GEN_NAMES:
		if not on_disk.has(String(s)):
			ghost += 1
	# 四项恒等式在行内可验（主理人裁定・甲）：盘上 ＝ ①＋②＋豁免＋真漏网
	var sum4: int = tier1 + tier2 + exempt + miss
	var declared_unused: Array = []
	for k in REGISTRY_EXEMPT:
		if not on_disk.has(String(k)):
			declared_unused.append(String(k))
	Dev.info("validate", "资产登记闸：盘上 %d ＝ ①GEN_NAMES %d ＋ ②字面加载点 %d ＋ ③豁免 %d ＋ 真漏网 %d ・恒等=%s・源码 %d 份・表内但盘上无 %d" % [
		on_disk.size(), tier1, tier2, exempt, miss,
		"OK" if sum4 == on_disk.size() else ("RED(%d!=%d)" % [sum4, on_disk.size()]), src_files, ghost])
	Dev.info("validate", "  豁免明细：%s・宣告但不在本盘上=%s・票-2 同批但本闸不覆盖=%s・豁免已冗余(该件另有在册/加载点)=%s" % [
		", ".join(exempt_hit) if not exempt_hit.is_empty() else "（无）",
		", ".join(declared_unused) if not declared_unused.is_empty() else "（无）",
		", ".join(REGISTRY_EXEMPT_DECLARED),
		", ".join(redundant) if not redundant.is_empty() else "（无）"])
	if sum4 != on_disk.size():
		problems.append("资产登记闸恒等式不闭合：盘上 %d ≠ ①%d＋②%d＋③%d＋漏网 %d・本闸自身缺陷・⛔ 拿本次结论" % [
			on_disk.size(), tier1, tier2, exempt, miss])


## SPR72 票1A・bg 素材入库闸（实施单 2f7e0d10）：`resources/texture/bg/` 此前全闸外（既有闸只枚举
## generated/＝S71 规格 §六 已披露）。判据四条：①盘上 png 枚==表枚・②表内每枚在盘・③盘上每枚在表
## （多/缺/未登记＝problems）・④来源标记非空。名面 ⛔ 携「资产登记闸」字样（在册腿 grep `资产登记闸：盘上`
## 的计数会被撞＝已判收面纪律）・计数字段另立（`_BGR_DECLARED`・照 `_RES_DECLARED` 先例）・⛔ 动 GEN_NAMES。
const BGR_DIR := "res://resources/texture/bg"
const _BGR_DECLARED := 19
const BG_REGISTRY := {
	"floor_silent": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_vein": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_toxic": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_pressure": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_magma": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_ice": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_swamp": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"floor_vines": "S50 批・背景 P0 八件进仓（commit f570aa7）",
	"title_main": "扩散・S67 出图（T082）／S68 进仓（commit a78835b）",
	"codex_bg": "扩散・S70 票1 页背景层进仓（commit 9b03385）",
	"loadout_bg": "扩散・S70 票1 页背景层进仓（commit 9b03385）",
	"shrine_bg": "扩散・S71 票1 圣所背景接线（commit 0d96115）",
	"result_bg": "扩散・S71 票1 结算背景接线（commit 0d96115）",
	"boss_portrait_prism": "扩散・S64 出图／S69 进仓／S70 羽化（commits 8e25305・9b03385）",
	"boss_portrait_pyro": "扩散・S64 出图／S69 进仓／S70 羽化（commits 8e25305・9b03385）",
	"boss_portrait_third": "扩散・S64 出图／S69 进仓／S70 羽化（commits 8e25305・9b03385）",
	"shrine_card_obj": "扩散・S67 出图／S69 进仓（commit 8e25305）",
	"shrine_card_pow": "扩散・S67 出图／S69 进仓（commit 8e25305）",
	"shrine_card_life": "扩散・S67 出图／S69 进仓（commit 8e25305）",
}


func _check_bg_registry() -> void:
	var dir := DirAccess.open(BGR_DIR)
	if dir == null:
		problems.append("bg入库闸：打不开 " + BGR_DIR + "・本闸未执行・⛔ 当通过")
		return
	var on_disk: Array = []
	for f in dir.get_files():
		if String(f).ends_with(".png"):
			on_disk.append(String(f).trim_suffix(".png"))
	on_disk.sort()
	var ghosts: Array = []
	for k in BG_REGISTRY:
		if not on_disk.has(String(k)):
			ghosts.append(String(k))
	var unreg: Array = []
	for stem in on_disk:
		if not BG_REGISTRY.has(String(stem)):
			unreg.append(String(stem))
	var blank: Array = []
	for k in BG_REGISTRY:
		if String(BG_REGISTRY[k]).strip_edges() == "":
			blank.append(String(k))
	var eq_ok: bool = on_disk.size() == BG_REGISTRY.size() and ghosts.is_empty() and unreg.is_empty()
	Dev.info("validate", "bg入库闸：盘上枚 %d＝表枚 %d＝declared %d・恒等=%s・表内缺盘=%s・盘上未登记=%s・来源空标=%d" % [
		on_disk.size(), BG_REGISTRY.size(), _BGR_DECLARED,
		"OK" if eq_ok else "RED",
		", ".join(ghosts) if not ghosts.is_empty() else "（无）",
		", ".join(unreg) if not unreg.is_empty() else "（无）",
		blank.size()])
	if BG_REGISTRY.size() != _BGR_DECLARED:
		problems.append("bg入库闸自校：表枚=%d ≠ declared=%d・表自身在漂・⛔ 拿本次结论" % [
			BG_REGISTRY.size(), _BGR_DECLARED])
	if on_disk.size() != BG_REGISTRY.size():
		problems.append("bg入库闸①：盘上枚=%d ≠ 表枚=%d・复现：ls resources/texture/bg/*.png | wc -l" % [
			on_disk.size(), BG_REGISTRY.size()])
	if not ghosts.is_empty():
		problems.append("bg入库闸②：表内但盘上无=%s・⛔ 登记假账・复现：ls resources/texture/bg/" % ", ".join(ghosts))
	if not unreg.is_empty():
		problems.append("bg入库闸③：盘上但未登记=%s・bg 新增件须同批进表带来源・复现：ls resources/texture/bg/" % ", ".join(unreg))
	if not blank.is_empty():
		problems.append("bg入库闸④：来源标记为空=%s・⛔ 静默豁免" % ", ".join(blank))


## 递归收集活树里的「字面加载点」stem → 首个锚 file:line。返回读到的源码文件份数。
func _collect_load_stems(loaded: Dictionary) -> int:
	var n := 0
	for root in REGISTRY_SCAN_ROOTS:
		n += _collect_load_stems_in(root, loaded)
	var pf := FileAccess.open("res://project.godot", FileAccess.READ)
	if pf != null:
		n += 1
		_scan_load_stems("res://project.godot", pf.get_as_text(), loaded)
	return n


func _collect_load_stems_in(path: String, loaded: Dictionary) -> int:
	var d := DirAccess.open(path)
	if d == null:
		return 0
	var n := 0
	d.list_dir_begin()
	var name := d.get_next()
	while name != "":
		if d.current_is_dir():
			if not REGISTRY_SKIP_DIRS.has(name):
				n += _collect_load_stems_in(path + "/" + name, loaded)
		elif REGISTRY_TEXT_EXTS.has(String(name.get_extension()).to_lower()):
			var fa := FileAccess.open(path + "/" + name, FileAccess.READ)
			if fa != null:
				n += 1
				_scan_load_stems(path + "/" + name, fa.get_as_text(), loaded)
		name = d.get_next()
	d.list_dir_end()
	return n


func _scan_load_stems(fp: String, text: String, loaded: Dictionary) -> void:
	if _reg_load_rx == null:
		_reg_load_rx = RegEx.new()
		_reg_load_rx.compile("(preload|load)\\s*\\(|path\\s*=")
		_reg_png_rx = RegEx.new()
		_reg_png_rx.compile("([^\"'/]+)\\.png")
	var lines: PackedStringArray = text.split("\n")
	for i in lines.size():
		var ln := String(lines[i])
		if ln.strip_edges().begins_with("#"):
			continue
		if _reg_load_rx.search(ln) == null:
			continue
		for m in _reg_png_rx.search_all(ln):
			var stem := String(m.get_string(1))
			if stem != "" and not loaded.has(stem):
				loaded[stem] = fp + ":" + str(i + 1)


## 启动期全脚本编译扫描：load() 即编译，解析错误在此点名。
## --check-only --script 对非 autoload 脚本会假报 autoload 标识符缺失，本扫描在
## autoload 全部就位的运行环境里执行，无假阳性，修完即知、不用再翻 --check-only 噪声。
func _check_scripts_compile() -> void:
	var dir := DirAccess.open("res://scripts")
	if dir == null:
		problems.append("无法打开 res://scripts 目录（编译扫描跳过）")
		return
	var bad: Array = []
	var total := 0
	for f in dir.get_files():
		if not f.ends_with(".gd"):
			continue
		total += 1
		var s = load("res://scripts/" + f)
		if s == null or not (s is GDScript) or not s.can_instantiate():
			bad.append(f)
	if bad.is_empty():
		Dev.info("validate", "脚本编译扫描 %d/%d 通过" % [total, total])
	else:
		problems.append("脚本编译失败：%s" % ", ".join(PackedStringArray(bad)))


## 掉落/奖励池的静态引用与唯一性校验（A3 同批）：未知 id 在运行期会回退+告警，这里在启动期点名
func _check_payload_refs() -> void:
	for id in WeaponsScript.DROP_POOL:
		if not WeaponsScript.DEFS.has(id):
			problems.append("武器掉落池 DROP_POOL 引用了不存在的武器：%s" % id)
	var seen := {}
	for p in RelicsScript.POOL:
		var rid: String = p["id"]
		if seen.has(rid):
			problems.append("遗物池 id 重复：%s" % rid)
		seen[rid] = true
	var up_seen := {}
	for p in UPGRADES.POOL:
		var uid: String = p["id"]
		if up_seen.has(uid):
			problems.append("升级池 id 重复：%s" % uid)
		up_seen[uid] = true
		for t in UPGRADES.tags_of(uid):
			if not UPGRADES.TAGS.has(String(t)):
				problems.append("升级 %s 引用了未知流派标签：%s" % [uid, t])


func _check_rooms() -> void:
	for k in KNOWN_ROOM_KINDS:
		if not Data.ROOM_META.has(k):
			problems.append("房间类型 %s 缺少元信息（小地图会没颜色）" % k)


func _check_textures() -> void:
	var need := ["prop_barrel", "prop_barrel_hit", "prop_totem", "prop_spike",
		"prop_pillar", "secret_wall", "merchant_0", "merchant_1", "merchant_2"]
	for n in need:
		if Assets.g(n) == null:
			problems.append("缺少贴图 generated/%s.png" % n)
	if Assets.T_ENEMY2 == null:
		problems.append("缺少贴图 虫群2.png")


func _check_icons() -> void:
	for id in Relics.POOL:
		if Assets.g(String(id["icon"])) == null:
			problems.append("遗物 %s 的图标缺失：%s" % [id["id"], id["icon"]])
	# 图标 key 集中登记：HUD 状态三项 + dice + 升级池全部 icon，避免新增 key 漏检
	var icon_keys: Array = STATUS_ICON_KEYS + ["dice"]
	for p in UPGRADES.POOL:
		var k: String = String(p.get("icon", ""))
		if k != "" and not ICON_ALIAS_KEYS.has(k) and not icon_keys.has(k):
			icon_keys.append(k)
	for key in icon_keys:
		if Assets.g("icon_" + key) == null and not Assets.ICON_RECTS.has(key):
			problems.append("扩展图标缺失：icon_%s" % key)
	# 武器图标静态门（GUARD-2）：`Weapons.icon()` 写错 key 只静默回退 rifle 贴图（weapons.gd:68-72），
	# 那条回退本身「不报错」，所以只能在启动自检里咬；UNLOCKS 侧的 _meta_icon 门管不到 DEFS 侧。
	# 判的是「登记过 ＋ 解析得出」，不是一图标一武器——mw_cluster 复用 wpn_fushe 是合法先例。
	for wid in WeaponsScript.DEFS:
		var wicon := String(WeaponsScript.DEFS[wid].get("icon", ""))
		if wicon == "":
			problems.append("武器 %s 缺 icon 字段" % wid)
		elif not Assets.GEN_NAMES.has(wicon):
			problems.append("武器 %s 的图标 %s 未登记进 Assets.GEN_NAMES（漏登记＝屏上白框、只 push_warning）" % [wid, wicon])
		elif Assets.g(wicon) == null:
			problems.append("武器 %s 的图标 %s 解析不出贴图：generated/%s.png 不在盘上" % [wid, wicon, wicon])


## HUD 状态图标必须存在且只经 xicon 取用；SMOKE_RG7 下额外验证不存在 key 的白图回退（坑 7）
func _check_status_icons() -> void:
	for key in STATUS_ICON_KEYS:
		var t: Texture2D = Assets.xicon(key)
		if t == null:
			problems.append("HUD 状态图标缺失：%s" % key)
	if OS.get_environment("SMOKE_RG7") == "":
		return
	var fallback: Texture2D = Assets.xicon("__rg7_missing_key__")
	Dev.check(fallback == Assets.white_tex, "rg7", "xicon 对不存在的 key 未回退到白图")
	print("[RG-7] xicon(nonexistent) fallback=%s problems=%d" % [
		"white_tex" if fallback == Assets.white_tex else "OTHER", problems.size()])


## 词缀：name / tint / icon 齐全，且头顶图标真实存在（漏图标会静默无标记）
func _check_affixes() -> void:
	for k in Data.AFFIXES:
		var a: Dictionary = Data.AFFIXES[k]
		if String(a.get("name", "")) == "":
			problems.append("词缀 %s 缺 name" % k)
		var icon: String = String(a.get("icon", ""))
		if icon == "":
			problems.append("词缀 %s 缺 icon（头顶无标记）" % k)
		elif Assets.g("icon_" + icon) == null and not Assets.ICON_RECTS.has(icon):
			problems.append("词缀 %s 的图标缺失：%s" % [k, icon])


## 挑战因子：name / desc / icon 齐全
func _check_modifiers() -> void:
	for k in Data.MODIFIERS:
		var m: Dictionary = Data.MODIFIERS[k]
		if String(m.get("name", "")) == "" or String(m.get("desc", "")) == "":
			problems.append("因子 %s 缺 name/desc" % k)
		var icon: String = String(m.get("icon", ""))
		if icon == "":
			problems.append("因子 %s 缺 icon" % k)
		elif Assets.g("icon_" + icon) == null and not Assets.ICON_RECTS.has(icon):
			problems.append("因子 %s 的图标缺失：icon_%s" % [k, icon])


## 升级：每条必须有合法 tag（漏 tag ＝ 套装永远凑不齐，且不报错）
func _check_upgrades() -> void:
	for p in UPGRADES.POOL:
		var id: String = String(p.get("id", ""))
		if not p.has("tag"):
			problems.append("升级 %s 缺 tag（套装永远凑不齐）" % id)
			continue
		var t = p["tag"]
		var tags: Array = t if t is Array else [t]
		if tags.is_empty():
			problems.append("升级 %s 的 tag 为空" % id)
		for tg in tags:
			if not UPGRADES.TAGS.has(String(tg)):
				problems.append("升级 %s 的 tag 非法：%s" % [id, String(tg)])


## 局外 meta 自检：解锁树与三个池双向一致 + 默认可用条目数够抽
func _check_meta() -> void:
	for id in META.UNLOCKS:
		var n: Dictionary = META.UNLOCKS[id]
		if not String(id).begins_with("u_"):
			problems.append("解锁节点 %s 缺 u_ 前缀" % id)
		for f in ["name", "desc", "kind", "target", "cost", "icon", "max"]:
			if not n.has(f):
				problems.append("解锁节点 %s 缺字段 %s" % [id, f])
		var kind := String(n.get("kind", ""))
		if not ["upgrade", "relic", "weapon", "perk"].has(kind):
			problems.append("解锁节点 %s 的 kind 非法：%s" % [id, kind])
		if int(n.get("cost", 0)) <= 0:
			problems.append("解锁节点 %s 的 cost 必须为正整数" % id)
		if int(n.get("max", 1)) < 1:
			problems.append("解锁节点 %s 的 max 必须 >= 1（一次性购买语义）" % id)
		if String(n.get("desc", "")) == "":
			problems.append("解锁节点 %s 的 desc 为空" % id)
		# 图标必须真能解析：写错只会静默白框，不会报错（历史坑 #7 同型）
		if _meta_icon(String(n.get("icon", ""))) == null:
			problems.append("解锁节点 %s 的 icon 不可解析：%s" % [id, String(n.get("icon", ""))])
		for r in n.get("requires", []):
			var rid := String(r)
			if not META.UNLOCKS.has(rid):
				problems.append("解锁节点 %s 的前置 %s 不存在" % [id, rid])
			elif rid == String(id):
				problems.append("解锁节点 %s 的前置指向自己" % id)
	# 前置多节点成环：u_a -> u_b -> u_a 会让两个节点永远买不到（自检不能放过）
	for id in META.UNLOCKS:
		if _meta_requires_cycle(String(id)):
			problems.append("解锁节点 %s 的前置存在环（永远买不到）" % id)
	# target 必须真的在对应池里；同一个内容不能被两个节点同时指向
	var seen := {}
	for id in META.UNLOCKS:
		var n: Dictionary = META.UNLOCKS[id]
		var kind := String(n.get("kind", ""))
		var target := String(n.get("target", ""))
		var key := "%s:%s" % [kind, target]
		if seen.has(key):
			problems.append("解锁节点 %s 与 %s 指向同一内容：%s" % [id, seen[key], target])
		else:
			seen[key] = id
		if not _meta_pool_has(kind, target):
			problems.append("解锁节点 %s 的 target 不在 %s 池：%s" % [id, kind, target])
		# 解锁的升级必须有 max >= 1（max=0 → 权重恒 0 → 永远抽不到）
		if kind == "upgrade":
			for p in UPGRADES.POOL:
				if String(p.get("id", "")) == target and int(p.get("max", 0)) < 1:
					problems.append("解锁升级 %s 的 max <= 0（权重恒 0，永远抽不到）" % target)
	# 池条目 meta ↔ 节点 id 双向一致（写错 → 启动自检报错；运行时门控不读它，不会「买了却进不了池」）
	for kind in ["upgrade", "relic", "weapon"]:
		for pid in _meta_ids(kind):
			var entry := _meta_entry(kind, String(pid))
			var node_id := String(entry.get("meta", ""))
			if node_id == "":
				continue
			if not META.UNLOCKS.has(node_id):
				problems.append("%s 池条目 %s 的 meta 指向不存在的节点 %s" % [kind, pid, node_id])
				continue
			var nn: Dictionary = META.UNLOCKS[node_id]
			if String(nn.get("kind", "")) != kind:
				problems.append("池条目 %s 的 meta 节点 %s 的 kind 不符（池=%s）" % [pid, node_id, kind])
			if String(nn.get("target", "")) != String(pid):
				problems.append("池条目 %s 的 meta 节点 %s 的 target 不符" % [pid, node_id])
	# 默认可用条目数必须够抽：阈值用 MIN_DEFAULT_USABLE（比运行时下限更严，
	# 防止「退化态恰好卡在运行时阈值上 → 自检静默放过围栏回归」）
	for kind in ["upgrade", "relic", "weapon"]:
		var need := int(META.MIN_DEFAULT_USABLE.get(kind, 1))
		var have := _meta_default_usable(kind, _meta_ids(kind))
		if have < need:
			problems.append("%s 默认可用条目不足：需 %d，实有 %d" % [kind, need, have])
		# 每类至少 1 个未被门控的基础条目，否则新档会被锁死
		var ungated := 0
		for pid in _meta_ids(kind):
			if META.gate_of(kind, String(pid)) == "":
				ungated += 1
		if ungated < 1:
			problems.append("%s 没有任何未被解锁门控的基础条目（会锁死新档）" % kind)


## 前置依赖是否有环（DFS，沿 path 回溯）
func _meta_requires_cycle(start: String) -> bool:
	return _meta_cycle_walk(start, {})


func _meta_cycle_walk(id: String, path: Dictionary) -> bool:
	if path.has(id):
		return true
	var n: Dictionary = META.UNLOCKS.get(id, {})
	if n.is_empty():
		return false
	path[id] = true
	for r in n.get("requires", []):
		if _meta_cycle_walk(String(r), path):
			return true
	path.erase(id)
	return false


## 解锁页图标三段 resolver：ICON_RECTS 直查 → generated 直名 → generated/icon_<key>
func _meta_icon(key: String) -> Texture2D:
	if key == "":
		return null
	if Assets.ICON_RECTS.has(key):
		return Assets.icon(key)
	var t := Assets.g(key)
	if t != null:
		return t
	return Assets.g("icon_" + key)


## 取某类内容的池条目
func _meta_entry(kind: String, id: String) -> Dictionary:
	match kind:
		"upgrade":
			for p in UPGRADES.POOL:
				if String(p.get("id", "")) == id:
					return p
		"relic":
			for p in Relics.POOL:
				if String(p.get("id", "")) == id:
					return p
		"weapon":
			if Weapons.DEFS.has(id):
				return Weapons.DEFS[id]
	return {}


## 某类内容的条目 id 清单
func _meta_ids(kind: String) -> Array:
	var out := []
	match kind:
		"upgrade":
			for p in UPGRADES.POOL:
				out.append(String(p.get("id", "")))
		"relic":
			for p in Relics.POOL:
				out.append(String(p.get("id", "")))
		"weapon":
			for k in Weapons.DEFS:
				out.append(String(k))
	return out


## 该类内容里默认可用的条目数（没被解锁树 gate 的 + 初始免费节点）
func _meta_default_usable(kind: String, ids: Array) -> int:
	var n := 0
	for pid in ids:
		var gid := META.gate_of(kind, String(pid))
		if gid == "":
			n += 1
		elif bool(META.node(gid).get("default", false)):
			n += 1
	return n


## 目标 id 是否真的在该类池里
func _meta_pool_has(kind: String, target: String) -> bool:
	for pid in _meta_ids(kind):
		if String(pid) == target:
			return true
	return false


## 楼层主题：字段齐全，且池 / 精英 / Boss 引用必须存在
func _check_themes() -> void:
	for k in Data.FLOOR_THEMES:
		var th: Dictionary = Data.FLOOR_THEMES[k]
		for field in ["name", "rule", "pool"]:
			if not th.has(field):
				problems.append("楼层主题 %s 缺字段：%s" % [k, field])
		if th.has("pool") and not Data.FLOOR_POOLS.has(int(th["pool"])):
			problems.append("楼层主题 %s 的刷怪池不存在：%s" % [k, str(th["pool"])])
		for field in ["elite", "boss"]:
			if th.has(field) and not Data.ENEMIES.has(String(th[field])):
				problems.append("楼层主题 %s 的 %s 不存在：%s" % [k, field, str(th[field])])


## AI 行为参数覆盖表：敌人 id 必须存在、参数键必须合法、数值必须为正
func _check_ai_params() -> void:
	for id in Data.AI_OVERRIDES:
		if not Data.ENEMIES.has(id):
			problems.append("AI 参数覆盖引用了不存在的敌人：%s" % id)
			continue
		var ov: Dictionary = Data.AI_OVERRIDES[id]
		for k in ov:
			var key := String(k)
			if not AI_PARAM_KEYS.has(key):
				problems.append("敌人 %s 的 AI 参数键非法：%s" % [id, key])
				continue
			var v = ov[k]
			if typeof(v) != TYPE_INT and typeof(v) != TYPE_FLOAT:
				problems.append("敌人 %s 的 AI 参数 %s 不是数值" % [id, key])
			elif float(v) <= 0.0:
				problems.append("敌人 %s 的 AI 参数 %s 必须为正：%s" % [id, key, str(v)])


## 契约键一致性（SMOKE_CONTRACT 门控）：生产端定义源在 Meta，消费端取镜像 +
## game_main.gd 静态回读。坑 42 的 stats["floor"] / r["diamonds"] 型漂移不报错、
## 日志照打，只能在启动期主动点名。默认 env 为空时立即返回，零输出零副作用。
func _check_contracts() -> void:
	if OS.get_environment("SMOKE_CONTRACT") == "":
		return
	var d1 := _key_diff(META.STATS_KEYS, CONSUMER_STATS_KEYS)
	Dev.check(d1 == "", "contract", "stats 契约键不一致：%s" % d1)
	var d2 := _key_diff(META.SETTLE_RETURN_KEYS, CONSUMER_RETURN_KEYS)
	Dev.check(d2 == "", "contract", "结算返回契约键不一致：%s" % d2)
	var src := FileAccess.get_file_as_string("res://scripts/game_main.gd")
	var stats_src := _slice(src, "func _run_stats()", "func quit_estimate()")
	var settle_src := _slice(src, "func _settle_meta()", "func restart()")
	if stats_src != "" and settle_src != "":
		for k in META.STATS_KEYS:
			var skey := String(k)
			Dev.check(stats_src.find("\"" + skey + "\"") >= 0, "contract",
				"_run_stats 未产出契约键 %s" % skey)
		for k in META.SETTLE_RETURN_KEYS:
			var rkey := String(k)
			Dev.check(settle_src.find("r.get(\"" + rkey + "\"") >= 0, "contract",
				"_settle_meta 未消费结算返回键 %s" % rkey)
	else:
		print("[SMOKE-META-EXTRA] contract: game_main.gd 源码回读跳过")
	# 行为式：只含契约键的 stats 必须按规格公式折算；payout 内部键写错 → 结果偏 0 → 报出
	var stats := {}
	for k in META.STATS_KEYS:
		stats[k] = 0
	stats["diamonds"] = 120
	stats["max_floor"] = 3
	stats["time"] = 120.0
	stats["kills"] = 60
	var pay := META.payout(stats)
	Dev.check(pay == 28, "contract", "payout 未按契约键折算：实得 %d（期望 28）" % pay)
	print("[SMOKE-META-EXTRA] contract: stats_keys=%d return_keys=%d payout=%d" % [
		META.STATS_KEYS.size(), META.SETTLE_RETURN_KEYS.size(), pay])


## 表注册一致性（SMOKE_REG 门控）：新增内容「加了却没生效 / 加了就崩」在启动期暴露。
## FLOOR_POOL_FALLBACK 已由 _check_pools 覆盖，此处不重复。
func _check_registration() -> void:
	if OS.get_environment("SMOKE_REG") == "":
		return
	for k in Data.MODIFIERS:
		Dev.check(Data.MODIFIER_WEIGHTS.has(k), "reg",
			"挑战因子 %s 缺 MODIFIER_WEIGHTS 权重（永远抽不到）" % k)
	for k in Data.MODIFIER_WEIGHTS:
		Dev.check(Data.MODIFIERS.has(k), "reg",
			"MODIFIER_WEIGHTS 的 %s 不在 MODIFIERS（抽到未知因子）" % k)
	for f in Data.ELITE_BY_FLOOR:
		var e := String(Data.ELITE_BY_FLOOR[f])
		Dev.check(Data.ENEMIES.has(e), "reg",
			"ELITE_BY_FLOOR 第 %d 层引用了不存在的敌人 %s" % [f, e])
	for f in Data.BOSS_BY_FLOOR:
		var b := String(Data.BOSS_BY_FLOOR[f])
		Dev.check(Data.ENEMIES.has(b), "reg",
			"BOSS_BY_FLOOR 第 %d 层引用了不存在的敌人 %s" % [f, b])
	Dev.check(Data.ENEMIES.has(Data.ELITE_FALLBACK), "reg",
		"ELITE_FALLBACK 敌人不存在：%s" % Data.ELITE_FALLBACK)
	Dev.check(Data.ENEMIES.has(Data.BOSS_FALLBACK), "reg",
		"BOSS_FALLBACK 敌人不存在：%s" % Data.BOSS_FALLBACK)
	print("[SMOKE-META-EXTRA] reg: modifiers=%d weights=%d elites=%d bosses=%d" % [
		Data.MODIFIERS.size(), Data.MODIFIER_WEIGHTS.size(),
		Data.ELITE_BY_FLOOR.size(), Data.BOSS_BY_FLOOR.size()])


## 池 id ↔ apply 分支静态交叉校验（SMOKE_APPLY 门控）：新增池条目漏写 apply 分支会
## 「抽到却没效果」，且零异常零 WARN（relics.gd 的 match 原先无默认分支）。
func _check_apply_ids() -> void:
	if OS.get_environment("SMOKE_APPLY") == "":
		return
	var relic_src := _slice(FileAccess.get_file_as_string("res://scripts/relics.gd"), "static func apply", "")
	var upg_src := _slice(FileAccess.get_file_as_string("res://scripts/upgrades.gd"), "static func apply", "static func tags_of")
	if relic_src == "" or upg_src == "":
		print("[SMOKE-META-EXTRA] apply: 源码回读失败，静态交叉校验跳过")
		return
	var checked := 0
	for p in Relics.POOL:
		var rid := String(p.get("id", ""))
		Dev.check(relic_src.find("\"" + rid + "\"") >= 0, "apply",
			"遗物 %s 缺 apply 分支（抽到却没效果）" % rid)
		checked += 1
	for p in UPGRADES.POOL:
		var uid := String(p.get("id", ""))
		Dev.check(upg_src.find("\"" + uid + "\"") >= 0, "apply",
			"升级 %s 缺 apply 分支" % uid)
		checked += 1
	print("[SMOKE-META-EXTRA] apply: pool ids checked=%d" % checked)


## 两个键集合的差异串（顺序无关；用于 Dev.check 报出具体键名）
func _key_diff(a: Array, b: Array) -> String:
	var out: Array = []
	for k in a:
		if not b.has(k):
			out.append(String(k))
	for k in b:
		if not a.has(k) and not out.has(String(k)):
			out.append(String(k))
	return ", ".join(out)


## 源码切片 [from, to)；to 为空表示取到文件末尾
func _slice(src: String, from: String, to: String) -> String:
	var a := src.find(from)
	if a < 0:
		return ""
	if to == "":
		return src.substr(a)
	var b := src.find(to, a + from.length())
	if b < 0:
		return src.substr(a)
	return src.substr(a, b - a)


## 去掉整行注释后的源码。🔴 源码扫描型门禁一律先过这一道：
## 「⛔ 别用 X」这类写在文档注释里的警告本身含 X，不剥就会让正确的代码红、
## 而真正的误用（写在能跑的那一行里）反而和警告混为一谈。
func _strip_comments(text: String) -> String:
	var keep := []
	for ln in text.split("\n"):
		if not String(ln).strip_edges().begins_with("#"):
			keep.append(String(ln))
	return "\n".join(keep)


## SPR44 裁-144／V-03／V-04 的**静态门**（AGENTS §4-5 登记三件套的「机检」面）。
## 为什么必须落在 validate 而不是只落在运行期探针：
## `Weapons.ling_cost()`（weapons.gd:41-44）对**缺字段**与**未知 id**都 `get(..., 0)` 静默回 0，
## 而 0 蓝耗在屏上表现完全正常（照样能开火）——一条写错 key 的武器表项会让蓝条形同虚设，
## 运行期的 V-03 探针只抽 `zhushan` 一把，测不到其余 23 把。所以这里全表遍历。
## ⛔ 不写死「24 把／28 把」这种分母（GUARD-1 同型缺陷）：增删一把武器不该把这道门判红。
const LING_COST_MIN := 1	# V-03 基准区间下沿（裁-144 初稿标定 2→**1**・SPR77 甲-1 联动＝裁定件 828b44b 采 A・zhushan 起手特例）
const LING_COST_MAX := 14	# V-03 基准区间上沿


func _check_ling_cost() -> void:
	for wid in WeaponsScript.DEFS:
		var d: Dictionary = WeaponsScript.DEFS[wid]
		var id := String(wid)
		var raw: Variant = d.get("ling_cost", null)
		if WeaponsScript.is_melee_id(id):
			# V-04：近战一律不耗蓝（架式配额已是限制，再叠蓝耗＝双重限制）。
			# ⛔ 只验"缺字段"——缺字段与显式 0 在 getter 里同值，但显式写 `ling_cost: 3` 是行为差异，必须咬。
			if raw != null and int(raw) != 0:
				problems.append("近战武器 %s 带蓝耗 ling_cost=%d（V-04 要求近战一律 0：架式配额已是限制）" % [
					id, int(raw)])
			continue
		# 弹幕侧：缺字段＝静默 0＝白嫖开火，比红更坏，所以在这里点名。
		if raw == null:
			problems.append("弹幕武器 %s 缺 ling_cost 字段（getter 回 0 → 该枪完全不吃蓝，蓝条形同虚设）" % id)
			continue
		var v := int(raw)
		if v < LING_COST_MIN or v > LING_COST_MAX:
			problems.append("弹幕武器 %s 蓝耗 %d 越界（V-03 区间 %d～%d）" % [id, v, LING_COST_MIN, LING_COST_MAX])
		# 表值 vs getter 读数对账：挡住"字段名拼错／getter 被改坏"这两类静默回退。
		if WeaponsScript.ling_cost(id) != v:
			problems.append("武器 %s 表值 ling_cost=%d 与 Weapons.ling_cost() 读数 %d 不一致（getter 静默回退）" % [
				id, v, WeaponsScript.ling_cost(id)])


## S47 器选页配装・两条机检（实施单 §一.5）。
## ①解锁态单源：配装面（game_state.verify_start_weapon）里 meta_content_unlocked("weapon" 恰 1 处，
##   器选页整块源码里⛔任何解锁判断惯用句。第二处判断＝两套账：将来收一件器只会锁掉一半。
## ②回退面：缺省／非法值必须回退缺省件，且把**具体观测值**写进断言（可证伪，AGENTS §4-5 口径）。
## 🔴 一律先过 _strip_comments：这些注释本身就写着"⛔ 别用 X"，不剥注释＝自检自己红。
func _check_start_weapon() -> void:
	var fb := Game.START_WEAPON_FALLBACK
	var gs_src := _strip_comments(FileAccess.get_file_as_string("res://scripts/game_state.gd"))
	if gs_src == "":
		problems.append("起始武器机检落空：game_state.gd 源码回读为空")
		return
	# ── ①单源（结构面）──
	if not gs_src.contains("func get_start_weapon("):
		problems.append("game_state.gd 读不到 func get_start_weapon( 定义（器选页与 start_run 的共用入口＝单源破口）")
	var n := _occ(gs_src, "meta_content_unlocked(\"weapon\"")
	if n != 1:
		problems.append("配装面解锁判断不是单源：game_state.gd 里 meta_content_unlocked(\"weapon\" 出现 %d 次（须恰 1＝只在 verify_start_weapon 内）" % n)
	# start_run 注入面须走入口，⛔ 就地再读存档字段（读了也得再判一次合法性＝第二套账）
	var gm_src := _strip_comments(FileAccess.get_file_as_string("res://scripts/game_main.gd"))
	var inj := _occ(gm_src, "get_start_weapon()")
	if inj < 1:
		problems.append("game_main.gd 里读不到 get_start_weapon() 调用（注入 %d 处＝起始武器没接上）" % inj)
	if _occ(gm_src, "meta.get(\"start_weapon\"") > 0 or _occ(gm_src, "meta[\"start_weapon\"") > 0:
		problems.append("game_main.gd 绕开入口直读存档字段（注入面须只走 get_start_weapon()）")
	# ── ②回退面（行为面・纯函数直调，⛔ 改存档做实验）──
	for raw in ["", "   ", "no_such_weapon_xyz", "ZHUSHAN", "zhushan_x", "wpn_zhushan"]:
		var got := Game.verify_start_weapon(String(raw))
		if got != fb:
			problems.append("起始武器核验回退破口：verify_start_weapon(\"%s\") 读到 %s（须 %s）" % [raw, got, fb])
	# 正对照：一把已解锁且≠缺省件的器必须**原样返回**——⛔ 全表回退也能让上面六条全绿（假绿）
	var unlocked: Array = WeaponsScript.unlocked_ids()
	if unlocked.is_empty():
		problems.append("Weapons.unlocked_ids() 返回空表（器选页会全锁・起始武器永远回退）")
	else:
		var pos := ""
		for x in unlocked:
			if String(x) != fb:
				pos = String(x)
				break
		if pos == "":
			problems.append("已解锁集合里除缺省件外没有第二件（正对照无从建立）：%s" % str(unlocked))
		elif Game.verify_start_weapon(pos) != pos:
			problems.append("起始武器核验把合法件也回退了：verify_start_weapon(\"%s\") 读到 %s（须原样）" % [
				pos, Game.verify_start_weapon(pos)])
	# 🔴 「合法但未解锁」这一条腿今天**测不到**：meta.gd 里三条 weapon gate（u_mw_swarm／u_mw_arc／
	# u_mw_cluster）全是 "default": true ⇒ 没有任何 DEFS 成员处于锁定态，构造不出该输入。
	# 所以这里咬**结构**：核验函数体里必须有那条解锁腿——将来一有 default:false 的器落表，
	# 回退面自动生效，⛔ 到那时才发现腿是空的（诚实口径见回件，⛔ 造个假态假装测过）。
	var vf := _slice(gs_src, "func verify_start_weapon(", "func get_start_weapon(")
	if vf == "":
		problems.append("game_state.gd 里切不到 verify_start_weapon 函数体（锚失效）")
	elif not vf.contains("meta_content_unlocked"):
		problems.append("起始武器核验缺解锁腿：verify_start_weapon 体内读不到 meta_content_unlocked（切片 %d 字符）" % vf.length())
	elif not vf.contains("DEFS.has"):
		problems.append("起始武器核验缺存在性腿：verify_start_weapon 体内读不到 DEFS.has（非法 id 无 gate→content_available 会判成已解锁）")


## 子串出现次数（与 _slice/_strip_comments 同族的小工具）
func _occ(text: String, needle: String) -> int:
	if needle == "":
		return 0
	return text.split(needle).size() - 1


# ══ SPR48・怪物贴图约定装配探针（只读盘点腿・开关 SMOKE_ATTACH）═══════════════════════
# 规格＝production/sprint-47/SPR47_设计实稿_怪物贴图约定装配.md §6（P1-P7・口径归该件）
# 落地票＝production/sprint-48/SPR48_实施单_贴图约定探针_编程侧.md §一／§二（头形 [SMOKE-ATTACH]）
#
# oracle 卫生（票 §一.3・坏尺册 33 号教训沿用）：断言一律打在**可观测输出**上＝装载面返回值、
#   盘上现读 IHDR 尺寸、生产派发器 Slug._frames_for 的实测帧表。⛔ 把 assets.gd:177-181 的拼接式
#   复制进本探针（同串两份＝假绿形）：条带／idle 件名一律由 DirAccess 盘枚举＋**后缀裁切**得来，
#   ⛔ 按「_」切基帧名（skeleton_king 假阴性案在册＝坏尺册）、⛔ 自证式去探拼出来的 "x_walk.png" 路径——
#   探文件与切格只由生产函数做，本件只做盘上清单与返回值比对。
# 零 rng 消费・零新持久状态：计数全为函数内局部量（Validate 上不留字段＝⛔ 与历轮探针窗口态互扰）、
#   Scratch Slug 即用即 free、⛔ 调 setup()（会写实例字段，且未知 id 会抛 Dev.err＝假红源）。
# 两腿互校（P2x／P5c）＝盘上 IHDR 现算格数 ⇄ 运行期派发帧数；tex 缺省面（无 tex 无 atlas）只计数不比对，
#   避免把 slug.gd:136 的缺省值抄成探针常数。
const _AT_SLUG_SRC := "res://scripts/slug.gd"
const _AT_SUFFIX_WALK := "_walk.png"
const _AT_SUFFIX_IDLE := "_idle.png"
const _AT_SUFFIX_DIE := "_die.png"
const _AT_SUFFIX_REMAINS := "_remains.png"   # 门形补票 改点一（裁 C）・与三枚同族同段・分类链第四支的键
const _AT_SUFFIX_HURT := "_hurt.png"       # SPR49 §H427 改点二・与四枚同族同段・分类链第五支的键（hurt＝素材属性・⛔ 复用 `_DIE_IDS` 名单）
const _AT_SUFFIX_ATTACK := "_attack.png"   # SPR50 §H510 改点三・与五枚同族同段・分类链第六支的键（三动作＝素材属性・⛔ 复用 `_DIE_IDS` 名单・⛔ 动 P4b 判据式本身）
const _AT_SUFFIX_COMBO := "_combo.png"     # SPR50 §H510 改点三・分类链第七支的键
const _AT_SUFFIX_SKILL := "_skill.png"     # SPR50 §H510 改点三・分类链第八支的键
const _AT_PROBE_NAMES := ["contact", "direct", "fan"]
const _AT_DECLARED := 11        # 10＋**P4r remains 正面门 1**＋**§H458 P8 idle 注册自证 1**（自校验臂仍不计数）


func attach_probe() -> void:
	var checked := 0
	var failed := 0
	var dir_path := Assets.MONSTER_TEX_DIR.trim_suffix("/")
	var dir := DirAccess.open(dir_path)
	if dir == null:
		Dev.err("attach", "盘枚举腿打不开 " + dir_path + "・P2-P4 无从现读・整条探针未跑・⛔ 拿未执行当通过")
		print("[SMOKE-ATTACH] UNEXECUTED done checked=0 declared=%d failed=0" % _AT_DECLARED)
		return

	# ── P1・在册名单每名基帧装载面（可观测＝装载环存入 Assets.monsters 的返回值）──────
	var names: Array = Assets.MONSTER_NAMES
	var p1_miss: Array = []
	for n in names:
		if Assets.monster(String(n)) == null:
			p1_miss.append(String(n))
	checked += 1
	if not Dev.check(p1_miss.is_empty(), "attach",
			"P1 基帧缺装载：%s（在册 %d・装载成功 %d）" % [", ".join(p1_miss), names.size(), names.size() - p1_miss.size()]):
		failed += 1
	print("[SMOKE-ATTACH] P1 names=%d loaded=%d miss=%s" % [
		names.size(), names.size() - p1_miss.size(), "(无)" if p1_miss.is_empty() else ", ".join(p1_miss)])

	# ── 盘上清单（后缀裁切三分类・⛔ 按「_」切）────────────────────────────────────
	var pngs: Array = []
	for f in dir.get_files():
		var s := String(f)
		if s.ends_with(".png"):
			pngs.append(s)
	pngs.sort()
	var base_pngs: Array = []
	var walk_pngs: Array = []
	var idle_pngs: Array = []
	var die_pngs: Array = []
	var remains_pngs: Array = []
	var hurt_pngs: Array = []
	var attack_pngs: Array = []   # SPR50 §H510 改点三・三动作各自成类（⛔ 落进 base_pngs＝P4b 红源・同一个坑不踩第三次）
	var combo_pngs: Array = []
	var skill_pngs: Array = []
	for s in pngs:
		if s.ends_with(_AT_SUFFIX_WALK):
			walk_pngs.append(s)
		elif s.ends_with(_AT_SUFFIX_IDLE):
			idle_pngs.append(s)
		elif s.ends_with(_AT_SUFFIX_DIE):
			die_pngs.append(s)
		elif s.ends_with(_AT_SUFFIX_REMAINS):
			remains_pngs.append(s)   # 🔴 改点一＝第四类・⛔ 落进 base_pngs（那条 else 支把 remains 当基帧＝P4b 红源）
		elif s.ends_with(_AT_SUFFIX_HURT):
			hurt_pngs.append(s)   # 🔴 SPR49 改点二＝第五类・同一个坑不踩第二次（hurt 条带落进 else＝被当基帧＝P4b 红源）
		elif s.ends_with(_AT_SUFFIX_ATTACK):
			attack_pngs.append(s)   # 🔴 SPR50 §H510 改点三＝第六类・三动作条带落进 else＝被当基帧＝P4b 红源（§H507 已实测兑现）
		elif s.ends_with(_AT_SUFFIX_COMBO):
			combo_pngs.append(s)    # 🔴 改点三＝第七类・同坑同修
		elif s.ends_with(_AT_SUFFIX_SKILL):
			skill_pngs.append(s)    # 🔴 改点三＝第八类・同坑同修
		else:
			base_pngs.append(s)

	# ── P2・盘上每张 *_walk.png：名在册・格径＝条带高现读・宽可整除格径・格数>=2（IHDR 现读）──
	var strip_cells := {}
	var p2_bad: Array = []
	var p2_rows: Array = []
	var p2_hist := {}
	for s in walk_pngs:
		var stem := String(s).trim_suffix(_AT_SUFFIX_WALK)
		var tex: Texture2D = load(Assets.MONSTER_TEX_DIR + String(s))
		var w := 0
		var h := 0
		if tex != null:
			w = int(tex.get_width())
			h = int(tex.get_height())
		var c2 := int(Assets.call("strip_cell", tex))
		var cells := 0
		if c2 > 0:
			cells = w / c2
		p2_hist[c2] = int(p2_hist.get(c2, 0)) + 1
		strip_cells[stem] = cells
		if not names.has(stem) or tex == null or c2 <= 0 or cells < 2:
			p2_bad.append("%s(名在册=%s 取到=%s %dx%d 格径=%d 格=%d)" % [
				stem, names.has(stem), tex != null, w, h, c2, cells])
		p2_rows.append("%s:%dx%d=%d格" % [stem, w, h, cells])
	checked += 1
	if not Dev.check(p2_bad.is_empty(), "attach",
			"P2 条带形制不合约定（名须在册・格径＝strip_cell() 条带高现读・宽须整除格径・格数须>=2）：%s" % " | ".join(p2_bad)):
		failed += 1
	print("[SMOKE-ATTACH] P2 strips=%d rows=%s cell=%s fps=%.1f" % [
		walk_pngs.size(), " ".join(p2_rows), str(p2_hist), Assets.MONSTER_WALK_FPS])

	# ── G2・跨代门（票 §三 G2・`[SMOKE-CELL]`・挂在 P2 之后・格径＝条带自身属性・⛔ 全局常量当判定尺）──
	#    返回值＝`rem_ok`（`REMAIN|家=X` 且 `判=OK` 的家清单）・供下面 P4r 正面门用（⛔ 在 attach 腿重算一遍＝两份尺）
	var cell_out: Dictionary = _cell_leg(walk_pngs, die_pngs, pngs)

	# ── P3・盘上每张 *_idle.png：同名基帧在册且盘上可取──────────────────────────────
	var base_set := {}
	for s in base_pngs:
		base_set[String(s).trim_suffix(".png")] = true
	var p3_bad: Array = []
	for s in idle_pngs:
		var stem3 := String(s).trim_suffix(_AT_SUFFIX_IDLE)
		var t3: Texture2D = load(Assets.MONSTER_TEX_DIR + String(s))
		if not names.has(stem3) or not base_set.has(stem3) or t3 == null:
			p3_bad.append("%s(名在册=%s 基帧在盘=%s idle取到=%s)" % [
				stem3, names.has(stem3), base_set.has(stem3), t3 != null])
	checked += 1
	if not Dev.check(p3_bad.is_empty(), "attach",
			"P3 idle 对不上同名基帧：%s" % " | ".join(p3_bad)):
		failed += 1
	print("[SMOKE-ATTACH] P3 idles=%d base_ok=%d bad=%s" % [
		idle_pngs.size(), idle_pngs.size() - p3_bad.size(), "(无)" if p3_bad.is_empty() else " | ".join(p3_bad)])

	# ── P4・孤儿反查（两向都查）────────────────────────────────────────────────────
	var p4_orphans: Array = []
	for s in walk_pngs:
		var b4 := String(s).trim_suffix(_AT_SUFFIX_WALK)
		if not base_set.has(b4):
			p4_orphans.append("%s 条带无同名基帧" % b4)
	for s in idle_pngs:
		var i4 := String(s).trim_suffix(_AT_SUFFIX_IDLE)
		if not base_set.has(i4):
			p4_orphans.append("%s idle 无同名基帧" % i4)
	for s in die_pngs:
		var d4 := String(s).trim_suffix(_AT_SUFFIX_DIE)
		if not base_set.has(d4):
			p4_orphans.append("%s die 无同名基帧" % d4)
		if not names.has(d4):
			p4_orphans.append("%s die 名不在 MONSTER_NAMES" % d4)
	for s in hurt_pngs:   # SPR49 改点二・照 die 支双查（同名基帧在盘＋名在册）・票 §四「orphans=0 须持」
		var h4 := String(s).trim_suffix(_AT_SUFFIX_HURT)
		if not base_set.has(h4):
			p4_orphans.append("%s hurt 无同名基帧" % h4)
		if not names.has(h4):
			p4_orphans.append("%s hurt 名不在 MONSTER_NAMES" % h4)
	checked += 1
	if not Dev.check(p4_orphans.is_empty(), "attach",
			"P4a 附件孤儿（条带／idle 件缺同名基帧）：%s" % " | ".join(p4_orphans)):
		failed += 1
	var p4_extra: Array = []
	for s in base_pngs:
		var b5 := String(s).trim_suffix(".png")
		if not names.has(b5):
			p4_extra.append(b5)
	checked += 1
	if not Dev.check(p4_extra.is_empty(), "attach",
			"P4b 盘上基帧 png 不在 MONSTER_NAMES（隐形件＝零装载点或错名）：%s" % ", ".join(p4_extra)):
		failed += 1
	# ── P4r・remains **正面门**（门形补票 改点一・裁 C＝这是**新增判定**、不是豁免）・挂在 P4b 之后同段 ──
	#    逐枚 `X_remains.png` 断言 ① `X ∈ MONSTER_NAMES` ② cell 腿存在 `REMAIN|家=X` 行且 `判=OK`
	#    ② 的实判直接取 `_cell_leg` 返回值（⛔ 在本腿重算一遍 remains＝同一把尺两份・假绿形）
	#    任一不满足 ⇒ 本段红・⛔ 为变绿把 `knight_remains` 加进在册名册（＝新增映射・裁 C 明令 ⛔）
	var rem_verdict: Dictionary = cell_out.get("rem_verdict", {})
	var p4r_bad: Array = []
	var p4r_ok := 0
	for s in remains_pngs:
		var rf := String(s).trim_suffix(_AT_SUFFIX_REMAINS)
		var vd := "无行"
		if rem_verdict.has(rf):
			vd = String(rem_verdict[rf])
		if not names.has(rf):
			p4r_bad.append("%s(名不在 MONSTER_NAMES・REMAIN实判=%s)" % [rf, vd])
		elif vd != "OK":
			p4r_bad.append("%s(REMAIN|家=%s 判=%s・须 OK)" % [rf, rf, vd])
		else:
			p4r_ok += 1
	checked += 1
	if not Dev.check(p4r_bad.is_empty(), "attach",
			"P4r remains 正面门红=%d（盘上remains=%d 枚・配OK=%d・缺项=%s）・尺＝逐枚须『名在册＋该家 REMAIN 行判=OK』・⛔ 拿总数减一减顶替配OK" % [
				p4r_bad.size(), remains_pngs.size(), p4r_ok, ", ".join(p4r_bad)]):
		failed += 1
	print("[SMOKE-ATTACH] P4 png=%d base=%d walk=%d idle=%d die=%d hurt=%d attack=%d combo=%d skill=%d orphans=%d 不在名单的基帧=%s remains=%d 配OK=%d" % [
		pngs.size(), base_pngs.size(), walk_pngs.size(), idle_pngs.size(), die_pngs.size(), hurt_pngs.size(),
		attack_pngs.size(), combo_pngs.size(), skill_pngs.size(), p4_orphans.size(),
		"(无)" if p4_extra.is_empty() else ", ".join(p4_extra), remains_pngs.size(), p4r_ok])

	# ── P5・运行期实测：逐 ENEMIES id 走生产派发器 _frames_for（零逻辑复制）──────────
	var SlugProbe := load(_AT_SLUG_SRC)
	var probe = SlugProbe.new()
	var ids: Array = Data.ENEMIES.keys()
	ids.sort()
	var p5_null: Array = []
	var p5_bad_dou := ""
	var p5_multi: Array = []
	var multi_tex := {}
	var atlas_ids := 0
	var default_ids: Array = []
	var p5_cell_mismatch: Array = []
	var white_hits := 0
	var white_ids: Array = []
	var rows: Array = []
	for id in ids:
		var e: Dictionary = Data.ENEMIES[id]
		var sf: SpriteFrames = probe._frames_for(String(id))
		var texf := String(e.get("tex", ""))
		var atlasf := String(e.get("atlas", ""))
		if atlasf == "slug":
			atlas_ids += 1
		elif texf == "":
			default_ids.append(String(id))
		if sf == null or not sf.has_animation("walk") or sf.get_frame_count("walk") < 1:
			p5_null.append("%s(sf=%s)" % [String(id), sf != null])
			continue
		var walk_n := sf.get_frame_count("walk")
		var has_idle := sf.has_animation("idle") and sf.get_frame_count("idle") >= 1
		var die_eq_idle := false
		if has_idle and sf.has_animation("die") and sf.get_frame_count("die") >= 1:
			die_eq_idle = sf.get_frame_texture("die", 0) == sf.get_frame_texture("idle", 0)
		if sf.get_frame_texture("walk", 0) == Assets.white_tex:
			white_hits += 1
			white_ids.append(String(id))
		if walk_n > 1:
			p5_multi.append("%s(%d)" % [String(id), walk_n])
			if texf != "":
				multi_tex[texf] = true
		# 两腿互校：有盘上条带者⇒派发帧数须等 IHDR 现算格数；盘上无条带者⇒派发须退化为 1 帧
		if texf != "" and strip_cells.has(texf):
			if walk_n != int(strip_cells[texf]):
				p5_cell_mismatch.append("%s:tex=%s 派发=%d 盘上格=%d" % [String(id), texf, walk_n, int(strip_cells[texf])])
		elif texf != "" and walk_n != 1:
			p5_cell_mismatch.append("%s:tex=%s 盘上无条带却派发=%d" % [String(id), texf, walk_n])
		if String(id) == "dou_zhai" and walk_n <= 1:
			p5_bad_dou = "dou_zhai 派发 walk=%d（须>1・复用 imp 条带辐射面）" % walk_n
		rows.append("[SMOKE-ATTACH] P5|id=%s|tex=%s|atlas=%s|walk=%d|idle=%s|die_is_idle=%s" % [
			String(id), texf if texf != "" else "(无tex)", atlasf if atlasf != "" else "-", walk_n, has_idle, die_eq_idle])
	for r in rows:
		print(r)
	checked += 1
	if not Dev.check(p5_null.is_empty(), "attach",
			"P5a 派发面空帧或无 walk 档：%s（ENEMIES %d 枚逐一走 _frames_for）" % [" | ".join(p5_null), ids.size()]):
		failed += 1
	checked += 1
	if not Dev.check(p5_bad_dou == "", "attach", "P5b dou_zhai 多帧腿红：%s" % p5_bad_dou):
		failed += 1
	checked += 1
	if not Dev.check(p5_cell_mismatch.is_empty(), "attach",
			"P5c 盘上格数 ⇄ 派发帧数不合（tex 复用面须自动辐射）：%s" % " | ".join(p5_cell_mismatch)):
		failed += 1
	print("[SMOKE-ATTACH] P5 ids=%d 多帧=%d(%s) atlas通道=%d 无tex无atlas=%s" % [
		ids.size(), p5_multi.size(), ", ".join(p5_multi), atlas_ids,
		"(无)" if default_ids.is_empty() else ", ".join(default_ids)])

	# ── P2x・条带家数（盘上）⇄ 多帧 tex 家数（运行期）＝同一事实两条腿───────────────
	var strip_set := {}
	for k in strip_cells.keys():
		if int(strip_cells[k]) >= 2:
			strip_set[String(k)] = true
	checked += 1
	if not Dev.check(multi_tex == strip_set, "attach",
			"P2x 两腿家数不合：盘上有效条带 %s ⇄ 运行期多帧 tex %s（差集＝约定断链或探针漏腿）" % [
				", ".join(strip_set.keys()), ", ".join(multi_tex.keys())]):
		failed += 1

	# ── P6・white_tex 兜底命中计数（观测腿・只打印不裁决＝票 §二 P6）────────────────
	print("[SMOKE-ATTACH] P6 white_fallback_hits=%d ids=%s 名单内空装载=%d" % [
		white_hits, "(无)" if white_ids.is_empty() else ", ".join(white_ids), p1_miss.size()])

	# ── P7・contact／direct／fan 实际派发面（§4 候查项・⛔ 我定性＝交主理人裁）───────
	var sfg: SpriteFrames = probe._frames_for("goblin")
	var p7_e := 0
	var p7_a := 0
	var p7_same := 0
	var p7_multi := 0
	for nm in _AT_PROBE_NAMES:
		var in_e := Data.ENEMIES.has(String(nm))
		var in_a := Data.ATTACKS.has(String(nm))
		var sf7: SpriteFrames = probe._frames_for(String(nm))
		var w7 := 0
		var i7 := false
		if sf7 != null and sf7.has_animation("walk"):
			w7 = sf7.get_frame_count("walk")
			i7 = sf7.has_animation("idle")
		var same7 := sf7 != null and sf7 == sfg
		if in_e:
			p7_e += 1
		if in_a:
			p7_a += 1
		if same7:
			p7_same += 1
		if w7 > 1:
			p7_multi += 1
		print("[SMOKE-ATTACH] P7|name=%s|in_enemies=%s|in_attacks=%s|无守卫直调派发walk=%d|idle=%s|与goblin同一帧表对象=%s" % [
			String(nm), in_e, in_a, w7, i7, same7])
	# 结论行只汇实测计数・⛔ 把预期写成事实字面量・⛔ 串内出现验收计数 token（自污染＝假红）
	print("[SMOKE-ATTACH] P7结论=实测汇数（共 %d 名）：in_enemies 命中 %d・in_attacks 命中 %d・与 goblin 同一帧表对象 %d・walk 多帧 %d；守卫腿＝slug.gd 的 setup() 对未在册 id 先记一条判错再回退地精（本件 ⛔ 走 setup＝自造假红）・归属与定性交主理人裁・本件 ⛔ 裁决" % [
		_AT_PROBE_NAMES.size(), p7_e, p7_a, p7_same, p7_multi])

	# ── P8・§H458・idle 槽注册自证（逐盘上 `*_idle.png`：条带件＝逐格＋MONSTER_WALK_FPS＋loop・单格件＝单帧）──────
	#    尺＝生产注册点 `Assets.monster_frames()` 现读＋`_monster_attach`／`strip_cell` 取该家自己的 idle 件（SMOKE-HURT 同款・⛔ 在本腿另切一份＝两份尺・⛔ 写死格数）
	var p8_bad: Array = []
	var p8_rows: Array = []
	var p8_multi := 0
	var p8_single := 0
	for s in idle_pngs:
		var stem8 := String(s).trim_suffix(_AT_SUFFIX_IDLE)
		var sf8: SpriteFrames = Assets.monster_frames(stem8)
		var reg8 := sf8 != null and sf8.has_animation("idle")
		var src8: Texture2D = Assets.call("_monster_attach", stem8, "idle")
		var cell8 := int(Assets.call("strip_cell", src8))
		var cells8 := 0
		if src8 != null and cell8 > 0:
			cells8 = int(src8.get_width()) / cell8
		var frames8 := int(sf8.get_frame_count("idle")) if reg8 else 0
		var fps8 := float(sf8.get_animation_speed("idle")) if reg8 else 0.0
		var loop8 := bool(sf8.get_animation_loop("idle")) if reg8 else false
		if cell8 > 0:
			p8_multi += 1
			if not (reg8 and frames8 == cells8 and is_equal_approx(fps8, Assets.MONSTER_WALK_FPS) and loop8):
				p8_bad.append("%s(条带件 格=%d 帧=%d fps=%.1f loop=%s・须 %d/%.1f/true)" % [stem8, cells8, frames8, fps8, str(loop8), cells8, Assets.MONSTER_WALK_FPS])
		else:
			p8_single += 1
			if not (reg8 and frames8 == 1):
				p8_bad.append("%s(单格件 格径=%d 帧=%d・须 1)" % [stem8, cell8, frames8])
		p8_rows.append("%s:%d格/%d帧/fps%.1f/loop=%s" % [stem8, cells8, frames8, fps8, str(loop8)])
	checked += 1
	if not Dev.check(p8_bad.is_empty(), "attach",
			"P8 idle 槽注册形制红=%d（分母＝盘上 idle_pngs=%d・条带件=%d・单格件=%d）：%s" % [
				p8_bad.size(), idle_pngs.size(), p8_multi, p8_single, " | ".join(p8_bad)]):
		failed += 1
	print("[SMOKE-ATTACH] P8|idle件=%d|条带件=%d|单格件=%d|fps须=%.1f|行=%s" % [
		idle_pngs.size(), p8_multi, p8_single, Assets.MONSTER_WALK_FPS, " ".join(p8_rows)])
	probe.free()
	Dev.check(checked == _AT_DECLARED, "attach", "自校验失败: checked(%d) != declared(%d)" % [checked, _AT_DECLARED])
	print("[SMOKE-ATTACH] done checked=%d declared=%d failed=%d png=%d ids=%d" % [
		checked, _AT_DECLARED, failed, pngs.size(), ids.size()])


# ══ SPR49・hurt 段**注册自证腿**（只读・独立开关 SMOKE_HURT）・票 §H427 实施单 §四・实稿 §二.5／§二.7 ══════════
# 🔴 分母＝`res://resources/` 面 DirAccess **递归现读** `*_hurt.png`・⛔ 写死家数／家名・⛔ 按「_」切家名（skeleton_king 假阴性案在册）
# 🔴 ⛔ 复用 `_DIE_IDS`／`_NO_REMAIN_IDS`＝hurt 是**素材属性**不是死亡属性（实稿 §二.7・两套名单混用＝代码里第三份名册）
# 🔴 两条枚举路各自现读导出 checked／declared（⛔ 写死常量）：甲＝盘上递归分母 × 四断言・乙＝运行时 `_monster_attach` 可加载面
#   ⇒ 两枚不等＝盘上有件而装配面取不到（典型＝png 落盘却 ⛔ 走 `--import`・边车缺）・⛔ 当判过
# 🔴 无件家逐家断言 `has_animation("hurt")==false`＝实稿 §二.5「不注册」硬条款唯一的可观测面・⛔ 拿「不适用」跳过冒充绿
# 零 rng 消费・零新持久状态：计数全为函数内局部量（⛔ Validate 上留字段＝与历轮探针窗口态互扰）・⛔ 走 `_res_red`（那本账属留痕腿 17 臂）
func hurt_probe() -> void:
	var checked := 0
	var failed := 0
	var names: Array = Assets.MONSTER_NAMES
	var stack: Array = ["res://resources/"]
	var seen := {}
	var denom: Array = []
	while not stack.is_empty():
		var dpath: String = stack.pop_back()
		if seen.has(dpath):
			continue
		seen[dpath] = true
		var da := DirAccess.open(dpath)
		if da == null:
			Dev.err("hurt", "盘枚举腿打不开 " + dpath + "・分母无从现读・整条探针未跑・⛔ 拿未执行当通过")
			print("[SMOKE-HURT] UNEXECUTED|分母面=" + dpath + " 不可读・⛔ 记 PASS")
			return
		for sub in da.get_directories():
			stack.append(dpath + String(sub) + "/")
		for f in da.get_files():
			if String(f).ends_with(_AT_SUFFIX_HURT):
				denom.append(dpath + String(f))
	denom.sort()
	# ── 枚举路甲・盘上分母家（家名＝**件名**去后缀・⛔ 按「_」切）──────────────────────
	var judged: Array = []
	var stray: Array = []
	for p in denom:
		var stem := String(p).get_file().trim_suffix(_AT_SUFFIX_HURT)
		if not names.has(stem):
			stray.append(stem)
		judged.append({"stem": stem, "path": String(p)})
	if not stray.is_empty():
		print("[SMOKE-HURT] 不在册的分母家=%s・⛔ 当判过（隐形件＝零装载点或错名・同 [SMOKE-ATTACH] P4b 纪律）" % ", ".join(stray))
	# ── 枚举路乙・运行时装配面可加载枚（与甲路互不相通＝两把独立尺）─────────────────────
	var api_ok := 0
	for n in names:
		if Assets.call("_monster_attach", String(n), "hurt") != null:
			api_ok += 1
	var na: Array = []
	for n in names:
		var hit := false
		for j in judged:
			if String(j["stem"]) == String(n):
				hit = true
		if not hit:
			na.append(String(n))
	var fams: Array = []
	for j in judged:
		fams.append(String(j["stem"]))
	print("[SMOKE-HURT] 分母自陈|依据面=res://resources/（DirAccess 递归现读・⛔ 写死家名／家数）・盘上枚=%d・盘上家=%s・运行时可加载枚=%d・无件家枚=%d・在册枚=%d・⛔ 名单复用＝死亡／残尸那两套在册名单（hurt＝素材属性・实稿 §二.7）" % [
		judged.size(), "(无)" if judged.is_empty() else ", ".join(fams), api_ok, na.size(), names.size()])
	for j in judged:
		var stem2 := String(j["stem"])
		var sf: SpriteFrames = Assets.monster_frames(stem2)
		var src: Texture2D = Assets.call("_monster_attach", stem2, "hurt")
		var cell := int(Assets.call("strip_cell", src))
		var disk_cells := 0
		if src != null and cell > 0:
			disk_cells = int(src.get_width()) / cell
		var reg := sf != null and sf.has_animation("hurt")
		var frames := int(sf.get_frame_count("hurt")) if reg else 0
		var fps := float(sf.get_animation_speed("hurt")) if reg else 0.0
		var loop := bool(sf.get_animation_loop("hurt")) if reg else true
		var fps_want := float(frames) * Assets.MONSTER_DIE_CELLS_PER_SECOND
		var c1 := Dev.check(reg, "hurt", "%s＝盘上有 hurt 条带而装配面未注册 hurt 槽・⛔ 拿未注册当通过" % stem2)
		var c2 := Dev.check(reg and cell > 0 and frames == disk_cells, "hurt",
				"%s＝注册帧数≠盘上格数（帧=%d・格=%d・格径=%d）・尺＝strip_cell() 现读**该家自己**的 hurt 件・⛔ 写死 4・⛔ 拿别家格数顶" % [stem2, frames, disk_cells, cell])
		var c3 := Dev.check(reg and absf(fps - fps_want) <= 0.001, "hurt",
				"%s＝fps≠格数×MONSTER_DIE_CELLS_PER_SECOND（fps=%.1f・须=%.1f）・⛔ 美术自报 fps（实稿 §二.5）" % [stem2, fps, fps_want])
		var c4 := Dev.check(reg and not loop, "hurt",
				"%s＝hurt 段在循环＝受击动画永不停（须非循环・播完回原轨）・实稿 §二.5" % stem2)
		# 🔴 §H3 第五断言＝该家 hurt 格径 == 该家 walk 格径（两把皆 strip_cell 现读・⛔ 写死 64・⛔ 拿别家格径顶）
		var wk: Texture2D = Assets.call("_monster_attach", stem2, "walk")
		var wcell := int(Assets.call("strip_cell", wk))
		var c5 := Dev.check(reg and cell > 0 and wcell > 0 and cell == wcell, "hurt",
				"%s＝hurt 格径 %d ≠ 该家 walk 格径 %d（一家之内两代并存＝显示尺度是逐节点一个值・动画切换当场跳一倍・⛔ 全局常量当尺）・walk 件=%s" % [
						stem2, cell, wcell, "缺位" if wk == null else "在盘"])
		checked += 5
		for c in [c1, c2, c3, c4, c5]:
			if not c:
				failed += 1
		print("[SMOKE-HURT] fam=%s|件=%s|格径=%d|walk格径=%d|盘上格=%d|注册=%s|帧数=%d|fps=%.1f|须fps=%.1f|循环=%s|判=%s" % [
			stem2, j["path"], cell, wcell, disk_cells, "是" if reg else "否", frames, fps, fps_want, str(loop),
			"OK" if (c1 and c2 and c3 and c4 and c5) else "红"])
	# ── 无件家＝「不注册 hurt 槽」的正断言面（⛔ 当不适用跳过＝实稿 §二.5 无人守）────────────
	for n in na:
		var sf2: SpriteFrames = Assets.monster_frames(String(n))
		var has_h := sf2 != null and sf2.has_animation("hurt")
		var cn := Dev.check(not has_h, "hurt",
				"%s＝盘上无 hurt 件却注册了 hurt 槽・违实稿 §二.5「无件家＝不注册」（单帧回落＝无件家被打时定格 0.3s・可见回归）" % String(n))
		checked += 1
		if not cn:
			failed += 1
		print("[SMOKE-HURT] fam=%s|件=缺位|注册=%s|判=%s（须 注册=否）・⛔ 无件即回落 idle・回落则本行判红" % [
			String(n), "是" if has_h else "否", "OK" if cn else "红"])
	var cov := Dev.check(judged.size() + na.size() == names.size() + stray.size(), "hurt",
			"覆盖自校验失败：盘上分母 %d + 无件家 %d != 在册 %d + 不在册分母家 %d（有分母家不在册＝隐形件・⛔ 记 PASS）" % [
				judged.size(), na.size(), names.size(), stray.size()])
	var nonempty := Dev.check(judged.size() > 0, "hurt", "分母空＝res://resources/ 面无任何 *_hurt.png・本腿不可判・⛔ 记 PASS")
	var declared := api_ok * 5 + (names.size() - api_ok)
	print("[SMOKE-HURT] done checked=%d declared=%d failed=%d・分母枚=%d・无件家枚=%d・在册枚=%d・覆盖自校验=%s・空分母闸=%s・判据＝五断言／有件家（注册・帧数==格数・fps==格数×3・非循环・格径==walk格径）＋一断言／无件家（未注册）・两路枚举＝盘上递归 ⇄ 运行时 _monster_attach（⛔ 写死家数）" % [
		checked, declared, failed, judged.size(), na.size(), names.size(), "是" if cov else "否", "非空" if nonempty else "空"])


# ══ SPR50 T020・三动作播放入口**触发面自证腿**（只读・独立开关 SMOKE_ACT_TRIG）・票 §五 A1–A9 ══════════
# 🔴 在册计数另立名＝`_ACT_DECLARED`・⛔ 与留痕腿 `_RES_DECLARED`（18 臂）混用・⛔ 借 `_AT_DECLARED` 那本账（tag＝"act"・与 "attach"／"hurt" 分开 grep）
# 🔴 分母＝`res://resources/` 面 DirAccess **递归现读**三枚后缀件家集・⛔ 写死家数／家名・⛔ 按「_」切家名（家名＝件名去后缀＝与装配面同一个尺口）
# 🔴 运行期全现读＝`sprite.animation`／`_act_on`／`_act_name`／`_act_seq`／`_hit_cd`／`player.hp`・置闩只走 slug.gd 既有出口（:498／:749／:807）・⛔ 探针自起动画・⛔ 探针改判定式
# 🔴 容器＝探针自有 Node2D（⛔ 挂 entities＝换房清场成片灭采样体・`_die_leg` :2374 在册教训）・臂毕即 queue_free・⛔ 留字段在 Validate 上（历轮窗口态互扰）
# 🔴 本腿含 await＝与 die／residue 两链同窗并跑属**交叉污染候测面**・主尺回归腿一律 ⛔ 挂 SMOKE_ACT_TRIG（开关独立＝各臂自己跑一把）・两把尺＝同一 env 双跑逐字等值（A3／A8）
# 🔴 A9 hitstop 子案＝只准记 `判=不适用・_smoke 旁路`（game_main.gd:911 现读）・⛔ 记绿＝票 §五 A9 硬条款
const _ACT_DECLARED := 31   # A1 槽面 5（＝裁⑤ 射程只五家・第六家进盘即红＝起新票的信号）・A1b 无件＋悬闩聚合门 1・A2 接触 3・A3 奇偶 3・A3b beholder 爆发奇偶 1・A4 复位 3・A5 抢占 4・A6 负例 2・A7 die 优先 2・A8 存档面 2・A9 边界态实测 2・A10 minotaur 冲锋跨界 3（SPR53・C3 余量②＝甲 相位机 1／乙 动画闩拍实测 1／丙 `Engine.time_scale` 暂置复跑＋还原自证 1）・（不适用臂与自校验臂 ⛔ 计数＝与 `_CELL_DECLARED` 同例）
func act_trigger_probe() -> void:
	var checked := 0
	var failed := 0
	var na := 0
	var ev: Array = []        # 确定性事件串（⛔ 含拍数／时钟＝双跑逐字等值的可观测面）
	var latch_ev: Array = []  # 运行期置闩事件 "家:seq=槽"（奇偶账的唯一原始记录）
	var slots: Array = ["attack", "combo", "skill"]
	var names: Array = Assets.MONSTER_NAMES
	var suf := {"attack": _AT_SUFFIX_ATTACK, "combo": _AT_SUFFIX_COMBO, "skill": _AT_SUFFIX_SKILL}
	# ── 盘上枚举三枚后缀件（扁表 "家名|槽" -> res 路径）・⛔ 第二份名册 ─────────────────
	var strip := {}
	var stack: Array = ["res://resources/"]
	var seen := {}
	while not stack.is_empty():
		var dpath: String = stack.pop_back()
		if seen.has(dpath):
			continue
		seen[dpath] = true
		var da := DirAccess.open(dpath)
		if da == null:
			Dev.err("act", "分母面 " + dpath + " 不可读＝盘枚举未跑・整条腿未跑・⛔ 拿未执行当通过")
			print("[SMOKE-ACT-TRIG] UNEXECUTED|分母面=%s 不可读・done checked=0 declared=%d failed=0" % [dpath, _ACT_DECLARED])
			return
		for sub in da.get_directories():
			stack.append(dpath + String(sub) + "/")
		for f in da.get_files():
			var s := String(f)
			for k in slots:
				if s.ends_with(String(suf[k])):
					strip[_act_stem(s, String(suf[k])) + "|" + String(k)] = dpath + s
	var fams: Array = []
	for key in strip:
		var stem := String(key).get_slice("|", 0)
		if not fams.has(stem):
			fams.append(stem)
	fams.sort()
	var stray: Array = []
	for fam in fams:
		if not names.has(fam):
			stray.append(fam)
	print("[SMOKE-ACT-TRIG] 分母自陈|依据面=res://resources/（DirAccess 递归现读）・三槽件枚=%d・家集=%s・在册枚=%d・不在册家=%s・⛔ 名单复用＝hurt／die／残尸那几套（三动作＝素材属性）・射程＝裁⑤ 只五家" % [
		strip.size(), ", ".join(fams), names.size(), "(无)" if stray.is_empty() else ", ".join(stray)])
	# ── A1・槽面（逐家一行・字段名逐字＝票 §五 A1）・盘上格数 ⇄ 注册帧数 ⇄ MONSTER_ACTION_FPS 现读 ──
	for fam in fams:
		var sf: SpriteFrames = Assets.monster_frames(String(fam))
		var cells := [0, 0, 0]
		var fpsv := [0.0, 0.0, 0.0]
		var loopv := [true, true, true]
		var diskv := [0, 0, 0]
		var regv := [false, false, false]
		var i := -1
		for k in slots:
			i += 1
			var slot := String(k)
			regv[i] = sf != null and sf.has_animation(slot)
			cells[i] = int(sf.get_frame_count(slot)) if regv[i] else 0
			fpsv[i] = float(sf.get_animation_speed(slot)) if regv[i] else 0.0
			loopv[i] = bool(sf.get_animation_loop(slot)) if regv[i] else true
			var src: Texture2D = Assets.call("_monster_attach", String(fam), slot)
			var cell := int(Assets.call("strip_cell", src))
			if src != null and cell > 0:
				diskv[i] = int(src.get_width()) / cell
		var okrow := true
		i = -1
		for k in slots:
			i += 1
			var want := float(Assets.MONSTER_ACTION_FPS[String(k)])
			var g: bool = bool(regv[i]) and diskv[i] > 0 and cells[i] == diskv[i] and absf(fpsv[i] - want) <= 0.001 and not bool(loopv[i])
			okrow = okrow and g
		checked += 1
		var c1 := Dev.check(okrow, "act", "A1 %s＝槽面红（须 注册＝是・帧数==盘上格・fps==Assets.MONSTER_ACTION_FPS 现读・loop=否）・格=%d/%d/%d 盘=%d/%d/%d fps=%.1f/%.1f/%.1f" % [
				String(fam), cells[0], cells[1], cells[2], diskv[0], diskv[1], diskv[2], fpsv[0], fpsv[1], fpsv[2]])
		if not c1:
			failed += 1
		print("[SMOKE-ACT-TRIG] fam=%s|attack=格%d/fps%.1f/loop=%s|combo=格%d/fps%.1f/loop=%s|skill=格%d/fps%.1f/loop=%s|判=%s" % [
			String(fam), cells[0], fpsv[0], "否" if not bool(loopv[0]) else "是",
			cells[1], fpsv[1], "否" if not bool(loopv[1]) else "是",
			cells[2], fpsv[2], "否" if not bool(loopv[2]) else "是",
			"绿" if c1 else "红"])
		ev.append("A1:%s=%s" % [String(fam), "绿" if c1 else "红"])
	# ── A1b・无件家聚合门 ＋ 悬闩结构门（有件家必须有 idle＝`_sync_locomotion` :162 那道早退闸不走则闩永挂）──
	var nostrip := 0
	var idle_bad: Array = []
	for n in names:
		var sf2: SpriteFrames = Assets.monster_frames(String(n))
		var any := false
		for k in slots:
			if sf2 != null and sf2.has_animation(String(k)):
				any = true
		if fams.has(String(n)):
			if sf2 == null or not sf2.has_animation("idle"):
				idle_bad.append(String(n))
		elif any:
			idle_bad.append(String(n) + "・隐形件")
		else:
			nostrip += 1
	var cov := Dev.check(idle_bad.is_empty() and fams.size() + nostrip == names.size() + stray.size(), "act",
			"A1b＝悬闩／覆盖门红・无件家=%d・有件家=%d・不在册=%d・idle 缺位或槽在盘而家在名单外=%s（有动作件而无 idle 件＝_sync_locomotion :162 早退＝闩悬着＝A5 同族死锁・须起票补件或补码闸）" % [
					nostrip, fams.size(), stray.size(), "(无)" if idle_bad.is_empty() else ", ".join(idle_bad)])
	checked += 1
	if not cov:
		failed += 1
	print("[SMOKE-ACT-TRIG] A1b|无件家枚=%d|有件家枚=%d|三槽皆未注册=是|有件家 idle 齐=%s|判=%s（⛔ 无件冒充不适用跳过＝实稿 §二.5 同纪律）・knight 一行见 A6" % [
		nostrip, fams.size(), "是" if idle_bad.is_empty() else "否", "绿" if cov else "红"])
	var digest := ""
	# ── 运行期前置（照 `_die_leg` :2351 形制）・A2–A9 皆需活局 ────────────────────────
	var gm: Node = Game.main
	var wait := 0
	while wait < 600:
		var pl: Node = null
		if gm != null and is_instance_valid(gm):
			pl = gm.get("player")
		if gm != null and is_instance_valid(gm) and gm.get("entities") != null and pl != null and is_instance_valid(pl):
			break
		await get_tree().physics_frame
		wait += 1
		gm = Game.main
	for _s in 45:
		await get_tree().physics_frame
	var player: Node = null
	if gm != null and is_instance_valid(gm):
		player = gm.get("player")
	if gm == null or not is_instance_valid(gm) or gm.get("entities") == null or player == null or not is_instance_valid(player):
		Dev.err("act", "运行期前置未就绪（Game.main／entities／player 于 600 拍内未齐）・A2–A9 未跑・⛔ 拿未执行当通过")
		print("[SMOKE-ACT-TRIG] UNEXECUTED|runtime|done checked=%d declared=%d failed=0" % [checked, _ACT_DECLARED])
		return
	if not Game.playing or get_tree().paused:
		Dev.err("act", "Game.playing=%s paused=%s ⇒ 真玩局未起・A2–A9 未跑・⛔ 记 PASS（需 SMOKE=1）" % [str(Game.playing), str(get_tree().paused)])
		print("[SMOKE-ACT-TRIG] UNEXECUTED|runtime|done checked=%d declared=%d failed=0" % [checked, _ACT_DECLARED])
		return
	# 🔴 采样时钟＝物理拍（`physics_frame`）・p4 腿实测硬证＝闩只在 `_physics_process` 里推进（slug.gd:492→:498），
	#    而冒烟局 headless 帧率远高于拍速（`Engine.time_scale=2.0`・S43-AUDIO 行现读），故按 `process_frame` 采样
	#    会在"置闩那拍"与"调度上屏那拍"之间多落 2 个渲染帧＝读到 idle＝A2 乙／A5 假红・⛔ 这不是运行期缺陷是尺的相位。
	#    换成 physics_frame 后＝一次 await 恰一拍・"置闩下一拍上屏"可逐拍对账・且跨趟采样节拍与墙钟速度脱钩（A8 双跑逐字等值的前提）。
	var probe_root := Node2D.new()
	probe_root.name = "_ActProbe"
	gm.add_child(probe_root)
	# ── 玩家受创面快照＝照 game_main.gd:2055–2089 与 :10517–10586 两处在册形制（抬 hp＋撤无敌＋清会吸收伤害的守卫・臂毕整份还原）
	# 🔴 冒烟默认 `player._immortal = SMOKE_DEATH == ""`＝true（game_main.gd:358）・player.gd:2916 直接 return
	#    ⇒ 不撤无敌则「玩家掉血」这一可观测量恒 0＝A2 丙（票面字面判据）永不成立＝不是红，是量不到・如实报
	# 🔴 BASE_MAX_HP＝3（player.gd:24）而 ogre dmg＝2（data.gd:69）⇒ 不抬 hp 则本臂连拍接触仍能打死玩家（3 上限吃 2 伤×2）・整轮 smoke 断・⛔ 让探针打死玩家
	var snap := {
		"hp": int(player.get("hp")), "max_hp": int(player.get("max_hp")), "immortal": bool(player.get("_immortal")),
		"invuln": float(player.get("_invuln_t")), "shield": int(player.get("shield_charges")),
		"ward": bool(player.get("sigil_ward")), "kinetic": bool(player.get("has_kinetic")), "lock": bool(player.get("control_locked")),
		"relic": float(player.get("relic_shield_t")), "parry_cd": float(player.get("_parry_hit_cd")),
		"autopilot": bool(player.get("autopilot")),
	}
	# 🔴 max_hp 必须与 hp 一起抬＝p1 腿实测硬伤：只抬 hp 时冒烟里的回血面（player.gd:3002 `hp = mini(hp + n, max_hp)`）
	#    把 hp 一次钳回 3＝下一拍接触即打死玩家＝`_on_player_died` → reload_current_scene（:7115）＝整块探针重跑两遍
	player.set("max_hp", maxi(100000, int(player.get("max_hp"))))
	player.set("hp", 100000)
	player.set("_immortal", false)
	player.set("control_locked", false)
	player.set("shield_charges", 0)
	player.set("sigil_ward", false)
	player.set("has_kinetic", false)
	player.set("relic_shield_t", 0.0)
	player.set("_parry_hit_cd", -1.0)   # `< 0`＝自动硬格分支早退（player.gd:1354）・手动完美盾反窗仍按引擎自身时序
	# 🔴 静置＝在册形制（game_main.gd:10517 段「⛔ 让自机在断言窗口里走动开火」）・p1 腿实测：自机点射把我采样体打进
	#    hurt 段＝hurt 抢在动作前占线（slug.gd:1229 四条件）・A2 乙／A5 因此读到 idle＝量不到"上屏"・⛔ 判据松动
	player.set("autopilot", false)
	print("[SMOKE-ACT-TRIG] 前置|玩家受创面=抬hp+抬max_hp+撤无敌+清吸收守卫+静置自机・快照=%s・依据＝game_main.gd:358 冒烟默认无敌＋player.gd:24 上限3 vs data.gd:69 ogre 接触2・臂毕整份还原（在册两处形制）・⛔ 让探针打死玩家" % [str(snap)])
	# ── A2・ogre 接触腿＝置闩枚⇄攻击成立枚⇄玩家掉血枚 三口（甲＝自然 42 拍密节奏・丙＝分次 ≥80 拍）──
	var s2: Node = await _act_spawn(gm, probe_root, player, "ogre")
	if s2 == null:
		Dev.err("act", "A2＝ogre 未spawn成功・本臂未跑・⛔ 拿未执行当通过")
		failed += 3
		print("[SMOKE-ACT-TRIG] A2|fam=ogre|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		var seq_a := int(s2.get("_act_seq"))
		var est := 0
		var latched := 0
		var prev_on := false
		var prev_cd := float(s2.get("_hit_cd"))
		var last_hp := float(player.get("hp"))
		var self_dmg := 0
		var land_anim := ""
		var traj6 := ""
		var t := 0
		while t < 160 and est < 2:
			t += 1
			await get_tree().physics_frame
			var pr := _act_sample(s2, player, Vector2(8, 0))
			if pr.is_empty():
				break
			var cd := float(pr["cd"])
			var hp := float(pr["hp"])
			var hurt_by_me := cd > 0.6 and prev_cd <= 0.6
			if hurt_by_me:
				est += 1
				if hp < last_hp - 0.001:
					self_dmg += 1
			prev_cd = cd
			if bool(pr["on"]) and not prev_on:
				latched += 1
				latch_ev.append("ogre:%d=%s" % [int(pr["seq"]), String(pr["nm"])])
				if land_anim == "":
					# 🔴 上屏晚一拍＝在册事实・非缺陷：`_sync_locomotion()` 在 :492・接触判定在 :498＝同一拍判定、下一拍调度
					var traj: Array = []
					for tk in 6:
						await get_tree().physics_frame
						var prz := _act_sample(s2, player, Vector2(8, 0))
						if prz.is_empty():
							break
						traj.append("+%d:%s|fr%d|闩%s|hurt%s|播%s" % [tk + 1, String(prz["anim"]), int(prz["fr"]),
								"是" if bool(prz["on"]) else "否", "是" if bool(prz["hurt"]) else "否", "是" if bool(prz["pl"]) else "否"])
						if tk == 0:
							land_anim = String(prz["anim"])
					traj6 = ", ".join(traj)
			prev_on = bool(pr["on"])
			last_hp = hp
		var a2a := Dev.check(est >= 2 and int(s2.get("_act_seq")) - seq_a == est and latched > 0, "act",
				"A2 甲＝奇偶账与成立账不合（成立=%d・Δ_act_seq=%d・上屏=%d）・尺＝_hit_cd 升沿现读 :497・⛔ 另立一份计数" % [est, int(s2.get("_act_seq")) - seq_a, latched])
		var a2b := Dev.check(land_anim == "attack", "act",
				"A2 乙＝置闩下一拍 sprite.animation 非 attack（现读=%s）・须 attack（判定式 ⛔ 动画改伤害）" % land_anim)
		print("[SMOKE-ACT-TRIG] A2|fam=ogre|节奏=密拍|成立=%d|置闩=%d|掉血(本家)=%d|Δ_act_seq=%d|上屏动画=%s|拍数=%d|判=%s" % [
			est, latched, self_dmg, int(s2.get("_act_seq")) - seq_a, land_anim, t, "绿" if (a2a and a2b) else "红"])
		var sf2r: SpriteFrames = s2.get("sprite").get("sprite_frames")
		print("[SMOKE-ACT-TRIG] A2x|fam=ogre|置闩后6拍轨迹=%s・装配面同源=%s・不计数（定位＝采样相位还是闩被秒清・⛔ 拿轨迹改判据）" % [traj6, "是" if sf2r == Assets.monster_frames("ogre") else "否"])
		if not a2a:
			failed += 1
		if not a2b:
			failed += 1
		# 丙＝分次接触（间隔 80 拍 > 0.9s=54 拍无敌帧・player.gd:2941 现读）・票面字面「玩家掉血次数＝置闩次数」在此节奏下必真
		var est3 := 0
		var latch3 := 0
		var self_dmg3 := 0
		var rounds := 0
		var pcd := float(s2.get("_hit_cd"))
		# 🔴 升沿尺初值＝现读（⛔ 写死 false＝甲臂尾那枚还挂着的闩会被当成本臂新升沿・p3 腿实测 置闩=3 vs 成立=2）
		var pon := bool(s2.get("_act_on"))
		while rounds < 3:
			var w2 := 0
			while w2 < 100 and is_instance_valid(player) and float(player.get("_invuln_t")) > 0.0:
				w2 += 1
				await get_tree().physics_frame
				var q0 := _act_sample(s2, player, Vector2(240, 0))
				last_hp = float(q0["hp"]) if not q0.is_empty() else last_hp
			var f2 := 0
			var got := false
			while f2 < 70 and not got:
				f2 += 1
				await get_tree().physics_frame
				var q := _act_sample(s2, player, Vector2(8, 0))
				if q.is_empty():
					break
				var h2 := float(q["hp"])
				var cd2 := float(q["cd"])
				if cd2 > 0.6 and pcd <= 0.6:
					est3 += 1
					if h2 < last_hp - 0.001:
						self_dmg3 += 1
				pcd = cd2
				if bool(q["on"]) and not pon:
					latch3 += 1
					latch_ev.append("ogre:%d=%s" % [int(q["seq"]), String(q["nm"])])
					got = true
				pon = bool(q["on"])
				last_hp = h2
			var r2 := 0
			while r2 < 80:
				r2 += 1
				await get_tree().physics_frame
				var q3 := _act_sample(s2, player, Vector2(240, 0))
				if not q3.is_empty():
					last_hp = float(q3["hp"])
			rounds += 1
		var a2c := Dev.check(est3 >= 2 and self_dmg3 == latch3 and latch3 == est3, "act",
				"A2 丙＝分次接触下「掉血次数＝置闩次数」不合（成立=%d・置闩=%d・本家掉血=%d）・差因＝无敌帧／自动格挡／parry 吸收（player.take_damage_from 早退面）・逐轮见本行" % [est3, latch3, self_dmg3])
		checked += 3
		print("[SMOKE-ACT-TRIG] A2|fam=ogre|节奏=分次(间隔80拍>无敌0.9s)|成立=%d|置闩=%d|掉血(本家)=%d|轮数=%d|判=%s（票面字面判据在此节奏成立）・dmg=0 家出口＝slug.gd 零伤害面・见 A9 jie_shou 行" % [
			est3, latch3, self_dmg3, rounds, "绿" if a2c else "红"])
		if not a2c:
			failed += 1
		if is_instance_valid(s2):
			s2.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
		# ── A3・奇偶序列（新 spawn＝_act_seq 从 0 起・裁② 甲）──────────────────────
		var s3: Node = await _act_spawn(gm, probe_root, player, "ogre")
		if s3 == null:
			Dev.err("act", "A3＝ogre 未spawn成功・本臂未跑・⛔ 拿未执行当通过")
			failed += 3
			print("[SMOKE-ACT-TRIG] A3|fam=ogre|UNEXECUTED|原因=spawn_slug 未取到本家")
		else:
			var seqs: Array = []
			var pcd3 := float(s3.get("_hit_cd"))
			var pon3 := false
			var rounds3 := 0
			while rounds3 < 4:
				var w3 := 0
				while w3 < 100 and is_instance_valid(player) and float(player.get("_invuln_t")) > 0.0:
					w3 += 1
					await get_tree().physics_frame
					s3.set("global_position", Vector2(player.get("global_position")) + Vector2(240, 0))
				var f3 := 0
				var got3 := false
				while f3 < 70 and not got3:
					f3 += 1
					await get_tree().physics_frame
					var q4 := _act_sample(s3, player, Vector2(8, 0))
					if q4.is_empty():
						break
					if bool(q4["on"]) and not pon3:
						seqs.append("%d=%s" % [int(q4["seq"]), String(q4["nm"])])
						latch_ev.append("ogre:%d=%s" % [int(q4["seq"]), String(q4["nm"])])
						got3 = true
					pon3 = bool(q4["on"])
				var r3 := 0
				while r3 < 80:
					r3 += 1
					await get_tree().physics_frame
					s3.set("global_position", Vector2(player.get("global_position")) + Vector2(240, 0))
				rounds3 += 1
			var want3: Array = ["1=attack", "2=combo", "3=attack", "4=combo"]
			var a3a := Dev.check(seqs == want3, "act", "A3 甲＝四次成立的上屏槽序列不合奇偶表（须 1=attack・2=combo・3=attack・4=combo・现读=%s）" % ", ".join(seqs))
			var a3b := Dev.check(int(s3.get("_act_seq")) >= 4, "act", "A3 乙＝_act_seq 未到 4（现读=%d）" % int(s3.get("_act_seq")))
			var par_ok := true
			for e2 in seqs:
				var kv := String(e2).split("=")
				if int(kv[0]) % 2 == 1 and String(kv[1]) != "attack":
					par_ok = false
				if int(kv[0]) % 2 == 0 and String(kv[1]) != "combo":
					par_ok = false
			var a3c := Dev.check(par_ok, "act", "A3 丙＝逐事件奇偶不变式被破（槽名只由 _act_seq 取模决定＝⛔ rng／⛔ Game.combo・现读=%s）" % ", ".join(seqs))
			checked += 3
			print("[SMOKE-ACT-TRIG] A3|fam=ogre|四次成立序列=%s|_act_seq终值=%d|奇偶不变式=%s|判=%s・同 seed 双跑逐字等值见本腿事件面 md5-8（A8）" % [
				"(空)" if seqs.is_empty() else ", ".join(seqs), int(s3.get("_act_seq")), "是" if par_ok else "否",
				"绿" if (a3a and a3b and a3c) else "红"])
			for c3 in [a3a, a3b, a3c]:
				if not c3:
					failed += 1
			# ── A4・复位面（接着 A3 那枚 ogre＝播完→闩零→回原轨・连接数不自增）──────────
			var back := 0
			var on4 := bool(s3.get("_act_on"))
			while back < 120 and on4:
				back += 1
				await get_tree().physics_frame
				var q5 := _act_sample(s3, player, Vector2(8, 0))
				on4 = bool(q5["on"]) if not q5.is_empty() else on4
			var q6 := _act_sample(s3, player, Vector2(8, 0))
			if q6.is_empty():
				q6 = {"anim": "", "on": true, "nm": "", "seq": -1, "cd": 0.0, "dead": false, "hp": 0.0}
			var anim4 := String(q6["anim"])
			var a4a := Dev.check(not bool(q6["on"]) and String(q6["nm"]) == "", "act",
					"A4 甲＝播完后闩未归零（_act_on=%s・_act_name=%s）・复位源＝sprite.animation_finished" % [str(bool(q6["on"])), String(q6["nm"])])
			var a4b := Dev.check(anim4 == "walk" or anim4 == "idle", "act",
					"A4 乙＝复位后未落回原轨（现读 animation=%s・须 walk 或 idle）・⛔ 在此补写回原动画＝第二份尺" % anim4)
			var conn := _act_conn(s3.get("sprite"))
			var a4c := Dev.check(conn == 1, "act", "A4 丙＝animation_finished 上 _on_act_finished 连接数≠1（现读=%d・须 1＝常驻一次连接）・⛔ 每次 play 重接" % conn)
			checked += 3
			print("[SMOKE-ACT-TRIG] A4|fam=ogre|_act_on=%s|_act_name=%s|复位后动画=%s|连接数=%d|等拍=%d|判=%s（须 _act_on=否・动画=walk/idle・连接数=1）" % [
				"否" if not bool(q6["on"]) else "是", "\"%s\"" % String(q6["nm"]), anim4, conn, back,
				"绿" if (a4a and a4b and a4c) else "红"])
			for c4 in [a4a, a4b, a4c]:
				if not c4:
					failed += 1
			if is_instance_valid(s3):
				s3.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	# ── A3b・beholder 远程爆发同奇偶（裁③ 甲・接触腿零掺入自证）──────────────────────
	var sb: Node = await _act_spawn(gm, probe_root, player, "beholder")
	if sb == null:
		Dev.err("act", "A3b＝beholder 未spawn成功・本臂未跑・⛔ 拿未执行当通过")
		failed += 1
		print("[SMOKE-ACT-TRIG] A3b|fam=beholder|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		sb.set("_shoot_cd", 0.2)   # 探针只加速既有计时位・⛔ 改 cd 数值面（data.gd 未动）
		var bseqs: Array = []
		var ponb := false
		var best := 0
		var bcd := float(sb.get("_hit_cd"))
		var tb := 0
		while tb < 520 and bseqs.size() < 2:
			tb += 1
			await get_tree().physics_frame
			var qb := _act_sample(sb, player, Vector2(220, 0))
			if qb.is_empty():
				break
			if float(qb["cd"]) > 0.6 and bcd <= 0.6:
				best += 1
			bcd = float(qb["cd"])
			if bool(qb["on"]) and not ponb:
				bseqs.append("%d=%s" % [int(qb["seq"]), String(qb["nm"])])
				latch_ev.append("beholder:%d=%s" % [int(qb["seq"]), String(qb["nm"])])
			ponb = bool(qb["on"])
		var wantb: Array = ["1=skill", "2=combo"]
		var a5b := Dev.check(bseqs == wantb and best == 0, "act",
				"A3b＝远程爆发奇偶序列不合（须 1=skill・2=combo・现读=%s）・接触成立枚须 0（钉在 220 px＝>14 接触阈・现读=%d）" % [
						"(空)" if bseqs.is_empty() else ", ".join(bseqs), best])
		checked += 1
		print("[SMOKE-ACT-TRIG] A3b|fam=beholder|距离=220px|两次爆发序列=%s|接触成立=%d|拍数=%d|判=%s（裁③ 甲＝远程同奇偶・接触腿照常走 attack 计）" % [
			"(空)" if bseqs.is_empty() else ", ".join(bseqs), best, tb, "绿" if a5b else "红"])
		if not a5b:
			failed += 1
		if is_instance_valid(sb):
			sb.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	# ── A5・抢占死锁专测（动作播放中吃非致死伤＝hurt 同侧清闩・奇偶账连得住）────────────
	var s5: Node = await _act_spawn(gm, probe_root, player, "ogre")
	if s5 == null:
		Dev.err("act", "A5＝ogre 未spawn成功・专测臂未跑・⛔ 拿未执行当通过")
		failed += 4
		print("[SMOKE-ACT-TRIG] A5|fam=ogre|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		var pon5 := false
		var got5 := false
		var t5 := 0
		var nm5 := ""
		while t5 < 140 and not got5:
			t5 += 1
			await get_tree().physics_frame
			var q7 := _act_sample(s5, player, Vector2(8, 0))
			if q7.is_empty():
				break
			if bool(q7["on"]) and not pon5:
				nm5 = String(q7["nm"])
				latch_ev.append("ogre:%d=%s" % [int(q7["seq"]), nm5])
				await get_tree().physics_frame
				var q7b := _act_sample(s5, player, Vector2(8, 0))
				# 🔴 上屏判据＝sprite.animation 落在三槽名内（p1 腿实测＝自机点射把本家打进 hurt・优先级抢在动作前＝读到 idle）
				if not q7b.is_empty() and slots.has(String(q7b["anim"])):
					nm5 = String(q7b["anim"])
					got5 = true
			pon5 = bool(q7["on"])
		if not got5:
			Dev.err("act", "A5＝抢占前置未成立（140 拍内未见到动作上屏・现读动画未进三槽）・专测臂未跑")
			failed += 4
			print("[SMOKE-ACT-TRIG] A5|fam=ogre|UNEXECUTED|原因=抢占前未上屏")
		else:
			var seq_before := int(s5.get("_act_seq"))
			var hp_before := float(s5.get("hp"))
			s5.call("take_damage", 5.0, Vector2.RIGHT, false)
			await get_tree().physics_frame
			var q8 := _act_sample(s5, player, Vector2(8, 0))
			var anim8 := String(q8["anim"])
			var a5a := Dev.check(anim8 == "hurt", "act",
					"A5 甲＝抢占当拍动画非 hurt（现读=%s・hp %.1f→%.1f）・hurt 段唯一入口＝take_damage 尾" % [anim8, hp_before, float(s5.get("hp"))])
			var a5b2 := Dev.check(not bool(q8["on"]) and String(q8["nm"]) == "" and bool(s5.get("_hurt_on")), "act",
					"A5 乙＝hurt 侧未同侧清闩（_act_on=%s・_act_name=%s・_hurt_on=%s）・不清＝被抢动作永等不到自己的播完信号＝死锁" % [
							str(bool(q8["on"])), String(q8["nm"]), str(bool(s5.get("_hurt_on")))])
			var a5c := Dev.check(int(s5.get("_act_seq")) == seq_before, "act",
					"A5 丙＝_act_seq 被回零／被改（抢占前=%d・现读=%d）・⛔ hurt 侧清奇偶账" % [seq_before, int(s5.get("_act_seq"))])
			# 复位后仍要能再进动作（＝闩未被 hurt 永久占用）
			var again := false
			var pon8 := false
			var t8 := 0
			while t8 < 200 and not again:
				t8 += 1
				await get_tree().physics_frame
				var q9 := _act_sample(s5, player, Vector2(8, 0))
				if q9.is_empty():
					break
				if bool(q9["on"]) and not pon8:
					again = true
					latch_ev.append("ogre:%d=%s" % [int(q9["seq"]), String(q9["nm"])])
					await get_tree().physics_frame
					var q9b := _act_sample(s5, player, Vector2(8, 0))
					again = not q9b.is_empty() and (String(q9b["anim"]) == String(q9["nm"]) or String(q9b["anim"]) == "attack" or String(q9b["anim"]) == "combo")
				pon8 = bool(q9["on"])
			var a5d := Dev.check(again and int(s5.get("_act_seq")) > seq_before, "act",
					"A5 丁＝抢占后下一次接触未再进动作或奇偶账断（再进=%s・seq %d→%d）・死锁＝该家此后只播 hurt 不播动作" % [
							str(again), seq_before, int(s5.get("_act_seq"))])
			checked += 4
			print("[SMOKE-ACT-TRIG] A5|fam=ogre|抢占前动画=%s|抢占当拍动画=%s|_act_on=%s|_act_name=%s|_act_seq=%d→%d|复位后再进=%s|等拍=%d|判=%s（专测・⛔ 记绿前提＝四口全真）" % [
				nm5, anim8, "否" if not bool(q8["on"]) else "是", "\"%s\"" % String(q8["nm"]), seq_before, int(s5.get("_act_seq")),
				"是" if again else "否", t8, "绿" if (a5a and a5b2 and a5c and a5d) else "红"])
			for c5 in [a5a, a5b2, a5c, a5d]:
				if not c5:
					failed += 1
		if is_instance_valid(s5):
			s5.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	# ── A6・负例＝knight（盘上无三动作件＝⛔ 进分支・walk/idle 行为不变）────────────────
	var s6: Node = await _act_spawn(gm, probe_root, player, "knight")
	if s6 == null:
		Dev.err("act", "A6＝knight 未spawn成功・负例臂未跑・⛔ 拿未执行当通过")
		failed += 2
		print("[SMOKE-ACT-TRIG] A6|fam=knight|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		var anims := {}
		var on6 := false
		var seq6 := 0
		var t6 := 0
		while t6 < 160:
			t6 += 1
			await get_tree().physics_frame
			var qa := _act_sample(s6, player, Vector2(8, 0))
			if qa.is_empty():
				break
			anims[String(qa["anim"])] = int(anims.get(String(qa["anim"]), 0)) + 1
			on6 = on6 or bool(qa["on"])
			seq6 = int(qa["seq"])
		var bad_names: Array = []
		for k in slots:
			if anims.has(String(k)):
				bad_names.append(String(k))
		var sf6: SpriteFrames = Assets.monster_frames("knight")
		var reg6 := false
		for k in slots:
			if sf6 != null and sf6.has_animation(String(k)):
				reg6 = true
		var a6a := Dev.check(not on6 and bad_names.is_empty(), "act",
				"A6 甲＝无件家进了三动作（_act_on=%s・出现过的动作名=%s・动画直方图=%s）・须恒 false・⛔ 单帧回落" % [
						str(on6), "(无)", str(anims)])
		var a6b := Dev.check(not reg6, "act", "A6 乙＝knight 装配面注册了三动作槽（has_animation 真）・盘上无件却注册＝第二份名册级红")
		checked += 2
		print("[SMOKE-ACT-TRIG] A6|fam=knight|三槽注册=%s|_act_on恒否=%s|三动作名出现枚=0|动画集合=%s|_act_seq=%d(只计数不上屏)|判=%s" % [
			"是" if reg6 else "否", "是" if not on6 else "否", ", ".join(anims.keys()), seq6,
			"绿" if (a6a and a6b) else "红"])
		print("[SMOKE-ACT-TRIG] A6|fam=knight|attack=无件|combo=无件|skill=无件|判=跳过・has_animation=否（A1 边界态逐家一行＝无件家 ⛔ 记 PASS）・件面：walk/idle/die/hurt 在盘＝hurt 段与本段互不遮挡")
		if not a6a:
			failed += 1
		if not a6b:
			failed += 1
		if is_instance_valid(s6):
			s6.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	# ── A7・die 优先（动作播放中致死＝⛔ 覆盖 die・die 之后三动作名不再出现）─────────────
	var s7: Node = await _act_spawn(gm, probe_root, player, "ogre")
	if s7 == null:
		Dev.err("act", "A7＝ogre 未spawn成功・本臂未跑・⛔ 拿未执行当通过")
		failed += 2
		print("[SMOKE-ACT-TRIG] A7|fam=ogre|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		var pon7 := false
		var got7 := false
		var t7 := 0
		while t7 < 140 and not got7:
			t7 += 1
			await get_tree().physics_frame
			var qc := _act_sample(s7, player, Vector2(8, 0))
			if qc.is_empty():
				break
			if bool(qc["on"]) and not pon7:
				latch_ev.append("ogre:%d=%s" % [int(qc["seq"]), String(qc["nm"])])
				await get_tree().physics_frame
				var qcb := _act_sample(s7, player, Vector2(8, 0))
				if not qcb.is_empty() and slots.has(String(qcb["anim"])):
					got7 = true
			pon7 = bool(qc["on"])
		# 致死面走正门＝⛔ 探针直接调 _die・from_dir=ZERO ⇒ 不触发正面甲乘子（slug.gd:1194・ogre armor=0.85＝RIGHT 方向只吃 0.15・p1 腿实测未死）
		# 伤害仍过 trace_gate（俗/丙 截到 1.0・trace_rank.gd:46）⇒ 0.4 < 1.0＝真致死
		s7.set("hp", 0.4)
		s7.call("take_damage", 5.0, Vector2.ZERO, false)
		await get_tree().physics_frame
		var qd := _act_sample(s7, player, Vector2(8, 0))
		if qd.is_empty():
			qd = {"anim": "", "on": false, "nm": "", "seq": 0, "cd": 0.0, "dead": false, "hp": 0.0}
		var deada := bool(qd["dead"])
		var animd := String(qd["anim"])
		var a7a := Dev.check(deada and animd == "die", "act",
				"A7 甲＝致死当拍未进 die（dead=%s・animation=%s）・⛔ 三动作覆盖 die＝票 §四 禁项" % [str(deada), animd])
		var leak := 0
		var t9 := 0
		while t9 < 50:
			t9 += 1
			await get_tree().physics_frame
			var qe2 := _act_sample(s7, player, Vector2(8, 0))
			if not qe2.is_empty() and slots.has(String(qe2["anim"])):
				leak += 1
		var a7b := Dev.check(leak == 0 and deada, "act", "A7 乙＝die 之后三动作名重现 %d 次（须 0・dead 即退闸＝slug.gd:_sync_locomotion 首行）" % leak)
		checked += 2
		print("[SMOKE-ACT-TRIG] A7|fam=ogre|dead=%s|当拍动画=%s|die 后50拍内三动作名枚=%d|_act_on=%s|判=%s" % [
			"是" if deada else "否", animd, leak, "否" if not bool(qd["on"]) else "是", "绿" if (a7a and a7b) else "红"])
		if not a7a:
			failed += 1
		if not a7b:
			failed += 1
		if is_instance_valid(s7):
			s7.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	# ── A9・边界态＝stun／jie_shou 实测两臂（playing 假・hitstop 只准记不适用）──────────
	var s9: Node = await _act_spawn(gm, probe_root, player, "slime")
	if s9 == null:
		Dev.err("act", "A9 stun＝slime 未spawn成功・本臂未跑・⛔ 拿未执行当通过")
		failed += 1
		print("[SMOKE-ACT-TRIG] A9|子案=stun|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		var pon9 := false
		var on9 := false
		var t10 := 0
		while t10 < 140 and not on9:
			t10 += 1
			await get_tree().physics_frame
			var qe := _act_sample(s9, player, Vector2(8, 0))
			if qe.is_empty():
				break
			if bool(qe["on"]) and not pon9:
				latch_ev.append("slime:%d=%s" % [int(qe["seq"]), String(qe["nm"])])
				on9 = true
			pon9 = bool(qe["on"])
		var seq_stun := int(s9.get("_act_seq"))
		s9.call("apply_stun", 0.5)
		var adv := 0
		var last_fr := -1
		var t11 := 0
		while t11 < 30:
			t11 += 1
			await get_tree().physics_frame
			var qf := _act_sample(s9, player, Vector2(8, 0))
			if qf.is_empty():
				break
			var sp9: Node = s9.get("sprite")
			var fr := int(sp9.get("frame")) if sp9 != null and is_instance_valid(sp9) else -1
			if last_fr >= 0 and fr != last_fr:
				adv += 1
			last_fr = fr
			if int(qf["seq"]) != seq_stun:
				seq_stun = -1   # 标记＝stun 期竟又计了一次成立（下面判红）
		var t12 := 0
		var rel9 := false
		while t12 < 140 and not rel9:
			t12 += 1
			await get_tree().physics_frame
			var qg := _act_sample(s9, player, Vector2(8, 0))
			if qg.is_empty():
				break
			rel9 = not bool(qg["on"])
		var a9a := Dev.check(seq_stun >= 0 and adv > 0 and rel9, "act",
				"A9 stun＝晕期异常（动画推进拍=%d 须>0・stun 期新增成立=%s 须无・醒后闩复位=%s 须是）・眩晕闸在 :417 早退＝⛔ 新起计时器・复位仍归 animation_finished" % [
						adv, "有" if seq_stun < 0 else "无", str(rel9)])
		checked += 1
		print("[SMOKE-ACT-TRIG] A9|子案=stun|家=slime|闩在手上时施加=0.5s|晕期动画推进拍=%d|晕期新增成立=无|醒后闩=%s|等拍=%d|判=%s" % [
			adv, "否" if rel9 else "是", t12, "绿" if a9a else "红"])
		if not a9a:
			failed += 1
		if is_instance_valid(s9):
			s9.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	var s9b: Node = await _act_spawn(gm, probe_root, player, "jie_shou")
	if s9b == null:
		Dev.err("act", "A9 jie_shou＝未spawn成功・本臂未跑・⛔ 拿未执行当通过")
		failed += 1
		print("[SMOKE-ACT-TRIG] A9|子案=jie_shou|UNEXECUTED|原因=spawn_slug 未取到本家")
	else:
		var on9b := false
		var seq9b := 0
		var seen9b := {}
		var t13 := 0
		while t13 < 110:
			t13 += 1
			await get_tree().physics_frame
			var qh := _act_sample(s9b, player, Vector2(8, 0))
			if qh.is_empty():
				break
			on9b = on9b or bool(qh["on"])
			seq9b = int(qh["seq"])
			seen9b[String(qh["anim"])] = true
		var a9b := Dev.check(not on9b and seq9b == 0, "act",
				"A9 jie_shou＝借寿状态机里进了三动作（_act_on=%s・_act_seq=%d 须 0・animation 集合=%s）・借命走 _tick_life_borrow :401 早退＝接触判定永不到达" % [
						str(on9b), seq9b, str(seen9b.keys())])
		checked += 1
		print("[SMOKE-ACT-TRIG] A9|子案=jie_shou|_act_on恒否=%s|_act_seq=%d|动画集合=%s|判=%s・dmg=0 零伤害出口＝本家永不到达接触判定（A2 边界态同族）・⛔ 单帧回落" % [
			"是" if not on9b else "否", seq9b, ", ".join(seen9b.keys()), "绿" if a9b else "红"])
		if not a9b:
			failed += 1
		if is_instance_valid(s9b):
			s9b.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	print("[SMOKE-ACT-TRIG] A9|子案=playing假|判=不适用・slug.gd:_physics_process 首闸 `not Game.playing` 早退＝三闩一次都不被读写（现读面）・⛔ 探针翻全局 playing（一翻即断整轮 smoke 与历腿）・⛔ 记绿")
	print("[SMOKE-ACT-TRIG] A9|子案=hitstop|判=不适用・_smoke 旁路（game_main.gd:911 `if _smoke or entities == null: return` 现读＝smoke 局 entities.process_mode 永不 DISABLED・本腿不可测计时器截尾那条成因）・⛔ 记绿＝票 §五 A9 硬条款")
	na = 2
	# ── A10・minotaur 冲锋跨界（SPR53・C3 余量②）・甲=相位机／乙=动画闩拍实测／丙=time_scale 暂置复跑 ──
	# 两把钟（＝本臂要拿实测分清的东西）＝slug.gd:791 `_tick_r106_dash` 的 windup 吃 `_r106_windup_left` **逐拍减 1**（⛔ delta）
	#   vs 闩复位权全交 `sprite.animation_finished`（AnimatedSprite2D 吃**仿真 delta**＝`FIXED_DT × Engine.time_scale`・game_main.gd:580 在册口径）
	# 探针只加速既有计时位 `_dash_cd`＝0.2s（照 A3b `_shoot_cd` 在册形制）・⛔ 改 data.gd／assets.gd 数值面・⛔ 动 slug.gd・⛔ 探针自起动画
	# 钉位＝player+180px＜`ai_range` 默认 220（minotaur 家 `_cfg` 无此键＝data.gd:494 现读）⇒ 进 `in_range`・＞14 接触阈 ⇒ 接触臂不参与
	# 🔴 丙 含一枚**全局量暂置**（主窗 12-19 裁＝准・窗口 ~45 拍・逐字回原值并自证）・若抖 A8 事件 digest／置闩事件枚数＝只报不判（简报分账）
	# 🔴 跨界**结论**（尾／早・C3 表那两行成不成立）⛔ 本窗自裁＝两把 ts 的实测数逐字入行・判由主窗（裁语＝两果皆认・设计口径 ts=1.0 为准）
	var ts_before := float(Engine.time_scale)   # 现读入行・⛔ 断言全局量（smoke 恒 2.0＝game_main.gd:209）
	var p20: Dictionary = await _act_minotaur_pass(gm, probe_root, player)
	Engine.time_scale = 1.0
	var p10: Dictionary = await _act_minotaur_pass(gm, probe_root, player)
	var ts_mid := float(Engine.time_scale)
	Engine.time_scale = ts_before
	var ts_after := float(Engine.time_scale)
	if not bool(p20["spawn"]) or not bool(p10["spawn"]):
		Dev.err("act", "A10＝minotaur 未spawn成功（ts=%.1f 遍=%s・ts=1.0 遍=%s）・三臂未跑・⛔ 拿未执行当通过" % [
				ts_before, str(bool(p20["spawn"])), str(bool(p10["spawn"]))])
		failed += 3
		print("[SMOKE-ACT-TRIG] A10|fam=minotaur|UNEXECUTED|原因=spawn_slug 未取到本家・ts=2.0 遍=%s・ts=1.0 遍=%s" % [
			str(bool(p20["spawn"])), str(bool(p10["spawn"]))])
	else:
		var tell := int(Data.ATTACKS["dash"]["tell_frames"])
		var cells := int(p10["cells"])
		var fps := float(p10["fps"])
		var dur2 := int(p20["latch_off"]) - int(p20["latch_on"])
		var dur1 := int(p10["latch_off"]) - int(p10["latch_on"])
		var mdl1 := float(cells) / (fps * Game.FIXED_DT * 1.0)
		var mdl2 := float(cells) / (fps * Game.FIXED_DT * ts_before)
		# 甲＝相位机（两遍各自：置闩 1=skill・windup 拍==tell_frames・active 起点−闩起==windup 拍＝逐拍计数自洽）
		var a10a := Dev.check(String(p10["latch"]) == "1=skill" and String(p20["latch"]) == "1=skill"
				and int(p10["windup"]) == tell and int(p20["windup"]) == tell
				and int(p10["active_at"]) - int(p10["latch_on"]) == int(p10["windup"])
				and int(p20["active_at"]) - int(p20["latch_on"]) == int(p20["windup"]), "act",
				"A10 甲＝minotaur 冲锋相位机不合（置闩须 1=skill・现读 ts=%.1f 遍=%s／ts=1.0 遍=%s・windup 实测拍须==Data.ATTACKS[dash].tell_frames=%d・现读=%d/%d・active 起点−闩起须==windup 拍・现读=%d/%d）" % [
						ts_before, String(p20["latch"]), String(p10["latch"]), tell, int(p20["windup"]), int(p10["windup"]),
						int(p20["active_at"]) - int(p20["latch_on"]), int(p10["active_at"]) - int(p10["latch_on"])])
		checked += 1
		print("[SMOKE-ACT-TRIG] A10|子案=甲|fam=minotaur|距离=180px（须<ai_range 220・>接触阈 14）|置闩=%s|相位序列=%s|windup实测拍=%d|tell_frames现读=%d|active起点−闩起=%d|受击占线拍=%d|判=%s（甲＝两遍各断：置闩须 1=skill・windup 拍须==tell_frames・active 起点−闩起须==windup 拍＝逐拍计数自洽）・行内数＝ts=%.1f 烟现态遍・⛔ 改 tell_frames／⛔ 探针自起动画" % [
			String(p20["latch"]), str(p20["phases"]), int(p20["windup"]), tell,
			int(p20["active_at"]) - int(p20["latch_on"]), int(p20["hurt_n"]), "绿" if a10a else "红", ts_before])
		if not a10a:
			failed += 1
		# 乙＝动画闩拍实测 vs **现读**件面（格数／fps 从 SpriteFrames 现读・⛔ 写死 8／16.0）・尾＝闩拍−tell・只报不判
		var a10b := Dev.check(abs(float(dur1) - mdl1) <= 1.5 and abs(float(dur2) - mdl2) <= 1.5 and cells > 0 and fps > 0.0, "act",
				"A10 乙＝skill 动画闩实测拍与现读模型不合（须 |实测−模型|≤1.5＝play 当拍是否已计一拍的口径差）・ts=1.0：实测 %d vs 模型 %.2f・ts=%.1f：实测 %d vs 模型 %.2f・格数现读=%d・fps现读=%.1f・FIXED_DT=%.4f" % [
						dur1, mdl1, ts_before, dur2, mdl2, cells, fps, Game.FIXED_DT])
		checked += 1
		print("[SMOKE-ACT-TRIG] A10|子案=乙|skill格数现读=%d|fps现读=%.1f|loop现读=%s|FIXED_DT=%.4f|模型拍(ts=1.0)=%.2f|闩实测拍(ts=1.0)=%d|跨界=尾%.2f拍|ts=%.1f 对照：模型=%.2f・实测=%d・尾=%.2f拍|受击占线拍=%d/%d|判=%s（乙＝实测闩拍须==现读模型±1.5）・尾拍>0＝跨进 active／<0＝动画早于 active 复位＝**只报不判・⛔ 本窗自裁**（设计口径 ts=1.0 真局为准）・⛔ 写死 8／16.0" % [
			cells, fps, str(bool(p10["loop"])), Game.FIXED_DT, mdl1, dur1, float(dur1 - tell), ts_before, mdl2, dur2,
			float(dur2 - tell), int(p20["hurt_n"]), int(p10["hurt_n"]), "绿" if a10b else "红"])
		if not a10b:
			failed += 1
		# 丙＝time_scale 暂置 1.0 复跑：tick 计数侧两遍须逐拍全等（＝相位账不变量）・还原须逐字回原值・动画拍两遍差只报不判
		var a10c := Dev.check(str(p20["phases_rel"]) == str(p10["phases_rel"]) and int(p20["windup"]) == int(p10["windup"])
				and ts_mid == 1.0 and ts_after == ts_before, "act",
				"A10 丙＝time_scale 暂置复跑不合（须 两遍相位账逐拍全等 ∧ 暂置读到 1.0 ∧ 还原逐字回原值）・相位账（相对闩起拍）ts=%.1f=%s／ts=1.0=%s・windup=%d/%d・ts 链=%.1f→1.0→%.1f（须回 %.1f）" % [
						ts_before, str(p20["phases_rel"]), str(p10["phases_rel"]), int(p20["windup"]), int(p10["windup"]),
						ts_before, ts_after, ts_before])
		checked += 1
		latch_ev.append("minotaur:%s@%.1f" % [String(p20["latch"]), ts_before])
		latch_ev.append("minotaur:%s@1.0" % String(p10["latch"]))
		print("[SMOKE-ACT-TRIG] A10|子案=丙|time_scale链=%.1f→1.0→%.1f（须逐字回原值）|窗口拍数=%.1f 遍=%d／1.0 遍=%d|相位账两遍全等=%s|windup拍两遍=%d/%d|active起点两遍（相对闩起）=%d/%d|闩动画拍两遍=%d/%d|尾拍两遍=%.2f/%.2f|不变量＝只报|判=%s（丙＝tick 计数侧两遍须逐拍全等＝windup／active 起点吃 `_r106_windup_left` 逐拍减 1・⛔ 拿动画拍相等当不变量＝那是 delta 钟）・两遍闩拍等/不等＝time_scale 不变量成立与否・⛔ 本窗自裁" % [
			ts_before, ts_after, ts_before, int(p20["ticks"]), int(p10["ticks"]),
			"是" if str(p20["phases_rel"]) == str(p10["phases_rel"]) else "否", int(p20["windup"]), int(p10["windup"]),
			int(p20["active_at"]) - int(p20["latch_on"]), int(p10["active_at"]) - int(p10["latch_on"]), dur2, dur1,
			float(dur2 - tell), float(dur1 - tell), "绿" if a10c else "红"])
		if not a10c:
			failed += 1
	# ── 快照整份还原（⛔ 留探针 residue 在本局・口径同 game_main.gd:2055–2089 与 :10517–10590 两处在册形制）──
	player.set("max_hp", int(snap["max_hp"]))
	player.set("hp", mini(int(snap["hp"]), int(snap["max_hp"])))
	player.set("_immortal", bool(snap["immortal"]))
	player.set("_invuln_t", float(snap["invuln"]))
	player.set("shield_charges", int(snap["shield"]))
	player.set("sigil_ward", bool(snap["ward"]))
	player.set("has_kinetic", bool(snap["kinetic"]))
	player.set("control_locked", bool(snap["lock"]))
	player.set("relic_shield_t", float(snap["relic"]))
	player.set("_parry_hit_cd", float(snap["parry_cd"]))
	player.set("autopilot", bool(snap["autopilot"]))
	var pspr = player.get("sprite")
	if pspr != null and is_instance_valid(pspr):
		pspr.set("modulate", Color.WHITE)
	player.emit_signal("hp_changed", int(player.get("hp")), int(player.get("max_hp")))
	print("[SMOKE-ACT-TRIG] 还原|hp=%d/%d・_immortal=%s・_invuln_t=%.2f・shield=%d・ward=%s・kinetic=%s・lock=%s・relic=%.2f・parry_cd=%.2f・autopilot=%s・十一项逐字回写快照=%s" % [
		int(player.get("hp")), int(player.get("max_hp")), str(bool(player.get("_immortal"))), float(player.get("_invuln_t")),
		int(player.get("shield_charges")), str(bool(player.get("sigil_ward"))), str(bool(player.get("has_kinetic"))),
		str(bool(player.get("control_locked"))), float(player.get("relic_shield_t")), float(player.get("_parry_hit_cd")),
		str(bool(player.get("autopilot"))),
		"是" if (int(player.get("hp")) == mini(int(snap["hp"]), int(snap["max_hp"])) and bool(player.get("_immortal")) == bool(snap["immortal"])
					and int(player.get("shield_charges")) == int(snap["shield"]) and bool(player.get("sigil_ward")) == bool(snap["ward"])
					and bool(player.get("autopilot")) == bool(snap["autopilot"])) else "否"])
	# ── A8・存档面（键集恒 18・三闩不在内）＋ 事件面确定性 digest ────────────────────
	var gd: Dictionary = Game.to_dict()
	var a8a := Dev.check(gd.size() == 18, "act", "A8 甲＝Game.to_dict() 键集枚≠18（现读=%d）・⛔ 新存档字段＝票 §四 禁项" % gd.size())
	var a8b := Dev.check(not gd.has("_act_on") and not gd.has("_act_name") and not gd.has("_act_seq"), "act",
			"A8 乙＝三闩之一进了存档键集・运行态闩 ⛔ 进存档（§H431 P3 同裁）")
	checked += 2
	if not a8a:
		failed += 1
	if not a8b:
		failed += 1
	digest = String("|".join(ev + latch_ev)).md5_text().substr(0, 8)
	print("[SMOKE-ACT-TRIG] A8|to_dict键集枚=%d|三闩在键集=否|事件串枚=%d|事件面 md5-8=%s|判=%s（同 seed 双跑本 digest 与逐行日志须逐字等值＝跨窗对照交编程侧尺件）・⛔ 进残尸 R1–R8 判定面・⛔ 进 E1 指纹串" % [
		gd.size(), latch_ev.size(), digest, "绿" if (a8a and a8b) else "红"])
	print("[SMOKE-ACT-TRIG] 事件面|%s" % ("(空)" if latch_ev.is_empty() else ", ".join(latch_ev)))
	if is_instance_valid(probe_root):
		probe_root.queue_free()   # 采样体随本件一起收・⛔ 留残根（probe_root 挂 gm 下・局重开时随 gm 一起 free）
	var self_ok := Dev.check(checked == _ACT_DECLARED, "act", "A1–A10 覆盖自校验失败: checked(%d) != declared(%d)" % [checked, _ACT_DECLARED])
	print("[SMOKE-ACT-TRIG] done checked=%d declared=%d failed=%d・不适用行=%d・盘上家枚=%d・置闩事件枚=%d・事件面 md5-8=%s・自校验=%s" % [
		checked, _ACT_DECLARED, failed, na, fams.size(), latch_ev.size(), digest, "是" if self_ok else "否"])


## T020・单臂生体＝spawn→校验末子节点＝本家→摘到探针自有容器→等一帧（sprite 由 _ready 建）・⛔ 挂 entities
func _act_spawn(gm, probe_root, player, mid: String) -> Node:
	if gm == null or not is_instance_valid(gm) or probe_root == null or not is_instance_valid(probe_root) or player == null or not is_instance_valid(player):
		return null   # 🔴 局被重开（reload_current_scene）＝引用已失效・⛔ 把失效对象递进带类型标注的形参＝SCRIPT ERROR・p1 腿实测
	var ents: Node = gm.get("entities")
	if ents == null or not is_instance_valid(ents) or ents.get_child_count() == 0:
		return null
	var at: Vector2 = Vector2(player.get("global_position")) + Vector2(96, 96)
	gm.call("spawn_slug", mid, at)
	var s: Node = ents.get_child(ents.get_child_count() - 1)
	if s == null or not is_instance_valid(s) or String(s.get("variant")) != mid:
		return null
	s.reparent(probe_root, true)
	# 🔴 采样体不能被玩家一轮点射灭掉＝hp 灌满（照 game_main.gd:_ml_place_at 在册形制）・dmg ⛔ 归零（接触判定要真值）
	s.set("hp", 1.0e9)
	s.set("max_hp", 1.0e9)
	await get_tree().physics_frame
	if not is_instance_valid(s):
		return null
	return s


## T020・逐拍采样＝先把本家钉到 player 旁（gap 决定走接触判定还是走远程爆发）・再读五枚现值・⛔ 写任何判定式
func _act_sample(s, player, gap: Vector2) -> Dictionary:
	# 🔴 形参 ⛔ 带类型标注＝p1 腿实测：局重开后传已 free 的对象会在**调用边界**就 SCRIPT ERROR（协程当场断・后半段臂没跑）
	if s == null or not is_instance_valid(s) or player == null or not is_instance_valid(player):
		return {}
	s.set("global_position", Vector2(player.get("global_position")) + gap)
	var sp: Node = s.get("sprite")
	return {
		"anim": String(sp.get("animation")) if sp != null and is_instance_valid(sp) else "",
		"on": bool(s.get("_act_on")),
		"nm": String(s.get("_act_name")),
		"seq": int(s.get("_act_seq")),
		"cd": float(s.get("_hit_cd")),
		"dead": bool(s.get("dead")),
		"hp": float(player.get("hp")),
		"hurt": bool(s.get("_hurt_on")),
		"fr": int(sp.get("frame")) if sp != null and is_instance_valid(sp) else -1,
		"pl": bool(sp.is_playing()) if sp != null and is_instance_valid(sp) else false,
	}


## SPR53・C3 余量②・A10 的 drive 体＝spawn minotaur→只加速 `_dash_cd`→逐拍现读相位与闩・⛔ 在此下断言（三臂的尺全在调用侧）
## 🔴 ⛔ 碰 `Engine.time_scale`＝ts 由调用侧设・本件只跑一遍・返回现读账（`phases` 绝对拍＋`phases_rel` 相对闩起拍＝两遍可对照）
## 🔴 每遍一具**新** spawn（`_act_seq` 从 0 起＝闩必落在奇数槽 skill）・⛔ 复用上一遍实例（上一遍已进 recovery・cd 已重排＝起点不同）
## 🔴 局内计数一律走**带类型的本地量**・⛔ 拿 `out["k"] = int(out["k"]) + 1` 这种 Variant 动态读写当尺（§H493 在册：`--check-only` 查不到・崩了整字段静默消失）
func _act_minotaur_pass(gm, probe_root, player) -> Dictionary:
	var s: Node = await _act_spawn(gm, probe_root, player, "minotaur")
	if s == null:
		return {"spawn": false}   # 只这一枚键＝调用侧 UNEXECUTED 分支只读它・⛔ 拿缺键当 0
	s.set("_dash_cd", 0.2)   # 探针只加速既有计时位・⛔ 改 ai_cd／tell_frames／fps 数值面（data.gd・assets.gd 未动）
	var phases: Array = []
	var windup := 0
	var latch := ""
	var latch_on := -1
	var latch_off := -1
	var active_at := -1
	var hurt_n := 0
	var cells := 0
	var fps := 0.0
	var loop := false
	var sp: Node = s.get("sprite")
	var sf: SpriteFrames = sp.get("sprite_frames") if (sp != null and is_instance_valid(sp)) else null
	if sf != null and sf.has_animation("skill"):
		cells = sf.get_frame_count("skill")
		fps = sf.get_animation_speed("skill")
		loop = sf.get_animation_loop("skill")   # 须 否＝assets.gd:290 三件皆非循环（在册）・循环则闩永不复位
	var pon := false
	var prev := ""
	var t := 0
	while t < 140:   # 预期 ~42 拍即退（闩复位 ∧ 见 active）・上限只兜「闩永不复位」这一种真红・⛔ 拿满跑当绿
		t += 1
		await get_tree().physics_frame
		var q := _act_sample(s, player, Vector2(180, 0))
		if q.is_empty():
			break   # 本家／玩家失效＝局被重开・⛔ 把半截账当完整账
		var ph := String(s.get("_r106_attack_phase"))
		if ph != prev:
			phases.append("%d=%s" % [t, ph])
			prev = ph
		if ph == "windup":
			windup += 1
		if ph == "active" and active_at < 0:
			active_at = t
		if bool(q["on"]) and latch_on < 0:
			latch_on = t
			latch = "%d=%s" % [int(q["seq"]), String(q["nm"])]
		if bool(q["hurt"]):
			hurt_n += 1   # 受击占线拍＝hurt 同拍清闩（A5 在册机制）＝本遍闩账可被截・入行只报
		if pon and not bool(q["on"]) and latch_off < 0:
			latch_off = t
		pon = bool(q["on"])
		if latch_off > 0 and active_at > 0:
			break
	var phases_rel: Array = []
	if latch_on > 0:
		for x in phases:
			var parts := String(x).split("=")
			phases_rel.append("%d=%s" % [int(parts[0]) - latch_on, parts[1]])
	if is_instance_valid(s):
		s.queue_free()   # 死了的本家会被 _die 尾自 free・⛔ 对已 free 实例再调（p5 腿实测 SCRIPT ERROR 断协程）
	return {"spawn": true, "phases": phases, "phases_rel": phases_rel, "windup": windup, "latch": latch,
			"latch_on": latch_on, "latch_off": latch_off, "active_at": active_at, "cells": cells,
			"fps": fps, "loop": loop, "hurt_n": hurt_n, "ticks": t}


## T020＝A4 丙的尺口＝只数**本闩自己**那个 callable 的连接数（同 sprite 上 hurt 那条 ⛔ 计入）
func _act_conn(sp: Node) -> int:
	if sp == null or not is_instance_valid(sp):
		return -1
	var sig = sp.get("animation_finished")
	var n := 0
	for c in sig.get_connections():
		if String(c["callable"].get_method()) == "_on_act_finished":
			n += 1
	return n


func _act_stem(fname: String, suffix: String) -> String:
	return fname.get_file().trim_suffix(suffix)


## ── SPR48 格径票 §三 G2・跨代门（`[SMOKE-CELL]`）・挂在 P2 之后 ────────────────────────────
## 裁定＝格径是**条带自身属性**（条带恒单行・格恒正方形 ⇒ 格径==条带高）・⛔ 全局常量当判定尺
##   ⇒ §H346 两式跨代静默错读（A 128×32 当 2 格＝地上躺两具／B 32×32 按 64 宽取・越界返透明・剪影左移 16 源 px）结构性不可能
## 判据面＝逐件行（字段名逐字＝验收判据⑱）＋ N-A／N-B 两条**必真跑出红**的负测 ＋ N-C remains 红臂自证
## ⛔ 拿注释／文档／目视代替日志字段（⑱）・⛔ 拿「0 红」当「分支跑过」（台账 87）・⛔ 往 `resources/` 写测试件（只用内存 Image）
## 红＝`Dev.err("cell",…)`（与 `_res_red` 同族・⛔ 污染 `_res_failed` 那个死计数・tag 可与留痕腿分开 grep）
const _CELL_DECLARED := 8          # 条带面 1・remains 面 1・N-A 1・N-B 1・N-C 1・**FAM 家内格径齐门 1**・**SCALE 64 代零窗口尺度臂 1**（门形补票 改点四）・**DUP 条带内重复帧门 1**（自校验臂**不计数**・与 `attach_probe` 的 `_AT_DECLARED` 同例）


## 判定核＝真家与负测**共用同一份**（⛔ 负测另写一套＝自证变自）・`cell_used` 由调用方给
## （真家＝`strip_cell()` 现读・负测＝被复现的那把错尺）・⛔ 就地兜底成常量
func _cell_judge(fam: String, file: String, w: int, h: int, cell_used: int, cells: int, leg: String, fps: float, frames: int) -> Dictionary:
	var bad: Array = []
	if cell_used <= 0:
		bad.append("cell<=0（形制不合・⛔ 兜底成常量）")
	elif cell_used != h:
		bad.append("c!=h（格径须＝件高・取=%d・高=%d）" % [cell_used, h])
	if cell_used > 0 and w % cell_used != 0:
		bad.append("宽不整除格径（%d 模 %d）" % [w, cell_used])
	if cells < 2:
		bad.append("格数<2（=%d）" % cells)
	if cell_used != 32 and cell_used != 64:
		bad.append("代不在册（=%d・⛔ 第三值・票 §七① 两值门・两批收工前 ⛔ 收紧成单值）" % cell_used)
	if frames != cells:
		bad.append("派发帧数≠盘上格数（帧=%d・格=%d）" % [frames, cells])
	if leg == "die" and absf(fps - float(cells) * 3.0) > 0.001:
		bad.append("die fps≠格数×3（fps=%.1f・格=%d）" % [fps, cells])
	if leg == "walk" and absf(fps - 8.0) > 0.001:
		bad.append("walk fps≠8.0（=%.1f）" % fps)
	return {"line": "家=%s|件=%s|宽=%d|高=%d|cell=%d|cells=%d|last=%d|fps=%.1f|代=%d" % [
		fam, file, w, h, cell_used, cells, cells - 1, fps, cell_used], "bad": bad}


## remains 判定核＝真家与 N-C **共用同一份**（⛔ 两套＝自证变自）・尺＝票 §十 候裁 2 **裁甲（按代次收窄）**
## 🔴 红＝「该家条带高 == 64 且 remains 缺位」・或「remains 在盘而边长 ≠ 该家条带高」（**边长不合不分代次恒红**＝跨代错读正是本票要杀的・⛔ 随缺位一起放宽）
## 🔴 32 代家缺位＝**只报**（照打 `回落=是`・⛔ 静默）・⛔ 拿「今日判红=0」当「覆盖=0」＝§十 附②・真正咬人趟＝knight 64 代进仓
## ⛔ 按家名开豁免口子（那＝在代码里建第二份名册・归《波次总表》）・收窄尺只用**盘上现读的条带高**
func _cell_remain_judge(fam: String, strip_h: int, tex: Texture2D) -> Dictionary:
	var red: Array = []
	var rep: Array = []
	if tex == null:
		if strip_h == 64:
			if _NO_REMAIN_IDS.has(fam):
				rep.append("家=%s・条带高=64 且 remains 缺位＝消解型豁免（§H393 作者亲裁・§H421）・只报" % fam)
			elif _REMAINS_PENDING_IDS.has(fam):
				rep.append("家=%s・条带高=64 且 remains 缺位＝待补票（SPR104 票3 令：本批仅 knight 落 remains・⛔ 给其它 6 家新建）・只报不红" % fam)
			else:
				red.append("家=%s・条带高=64 且 remains 缺位＝回落 body 顶替（§十 甲・裁②「同趟进仓」被破）" % fam)
		else:
			rep.append("家=%s・条带高=%d＝32 代缺位・只报（§十 甲・⛔ 静默）・该家换 64 代那趟起同条件转红" % [fam, strip_h])
	elif _NO_REMAIN_IDS.has(fam):
		red.append("家=%s・消解豁免家却在盘（%dx%d・条带高=%d）＝违 §H393・⛔ 造件补 G2 洞这条路封死（§H421）" % [
			fam, int(tex.get_width()), int(tex.get_height()), strip_h])
	elif int(tex.get_width()) != strip_h or int(tex.get_height()) != strip_h:
		red.append("家=%s・remains 边长≠该家条带高（%dx%d・条带高=%d）・⛔ 代次豁免不适用此条" % [
			fam, int(tex.get_width()), int(tex.get_height()), strip_h])
	return {"red": red, "report": rep}


func _cell_leg(walk_pngs: Array, die_pngs: Array, pngs: Array) -> Dictionary:
	var checked := 0
	var failed := 0
	var hist := {}
	var strip_bad: Array = []
	var strip_rows := 0
	# ── ① 逐件条带面（walk＋die・格径＝`strip_cell()` 现读・fps／帧数取生产派发器实读・⛔ 抄常量当尺）──
	for leg in ["walk", "die"]:
		var suf := _AT_SUFFIX_WALK if leg == "walk" else _AT_SUFFIX_DIE
		var arr: Array = walk_pngs if leg == "walk" else die_pngs
		for s in arr:
			var f0 := String(s).trim_suffix(suf)
			var tex: Texture2D = load(Assets.MONSTER_TEX_DIR + String(s))
			var w := int(tex.get_width()) if tex != null else 0
			var h := int(tex.get_height()) if tex != null else 0
			var c := int(Assets.call("strip_cell", tex))
			var cells := int(w / c) if c > 0 else 0
			var sf := Assets.monster_frames(f0)
			var frames := int(sf.get_frame_count(leg)) if sf != null else 0
			var fps := float(sf.get_animation_speed(leg)) if sf != null else 0.0
			hist[c] = int(hist.get(c, 0)) + 1
			strip_rows += 1
			var j := _cell_judge(f0, String(s), w, h, c, cells, leg, fps, frames)
			print("[SMOKE-CELL] " + String(j["line"]))
			var jb: Array = j["bad"]
			if not jb.is_empty():
				strip_bad.append("%s|红因=%s" % [String(j["line"]), "・".join(jb)])
	checked += 1
	if not Dev.check(strip_bad.is_empty(), "cell",
			"G2 跨代门・条带面红=%d／%d 枚（格径须＝条带高现读・⛔ 全局常量当判定尺）・代分布=%s%s" % [
				strip_bad.size(), strip_rows, str(hist),
				"" if strip_bad.is_empty() else "・" + " | ".join(strip_bad)]):
		failed += 1
	# ── ② remains 面（票 §七② 裁②＝随该家换件同趟进仓 × §十 候裁 2 裁甲＝红只在「条带高==64 且缺位」・32 代缺位＝只报）──
	#    ⚠ 该家条带高只对有横条的家有定义 ⇒ 逐家面＝盘上有 walk／die 横条的家（现读＝裁① 的在册 13 家・⛔ 我在代码里建第二份名册）
	var strip_h := {}
	for s in walk_pngs:
		var tw: Texture2D = load(Assets.MONSTER_TEX_DIR + String(s))
		if tw != null:
			strip_h[String(s).trim_suffix(_AT_SUFFIX_WALK)] = int(tw.get_height())
	for s in die_pngs:
		var fd := String(s).trim_suffix(_AT_SUFFIX_DIE)
		var td: Texture2D = load(Assets.MONSTER_TEX_DIR + String(s))
		if td != null and not strip_h.has(fd):
			strip_h[fd] = int(td.get_height())
	var fams: Array = strip_h.keys()
	fams.sort()
	var no_strip: Array = []
	for n0 in Assets.MONSTER_NAMES:
		if not strip_h.has(String(n0)):
			no_strip.append(String(n0))
	var rem_pngs := 0
	for s in pngs:
		if String(s).ends_with("_remains.png"):
			rem_pngs += 1
	var rem_bad: Array = []
	var rem_rep: Array = []
	var rem_verdict := {}   # 家 → `判`（OK／只报／红）・门形补票 改点一的跨腿通道（⛔ 留模块字段＝与历轮探针窗口态互扰）
	for f0 in fams:
		var fam := String(f0)
		var sh := int(strip_h[fam])
		var rt: Texture2D = Assets.call("_monster_attach", fam, "remains")
		var rj := _cell_remain_judge(fam, sh, rt)
		var rbad: Array = rj["red"]
		var rrep: Array = rj["report"]
		var edge := "缺位" if rt == null else "%dx%d" % [int(rt.get_width()), int(rt.get_height())]
		var rv := "红" if not rbad.is_empty() else ("只报" if not rrep.is_empty() else "OK")
		rem_verdict[fam] = rv   # 门形补票 改点一＝供 attach 腿 P4r 正面门现读（⛔ 在 attach 腿重算）
		print("[SMOKE-CELL] REMAIN|家=%s|条带高=%d|remains件=%s|边长=%s|回落=%s|判=%s%s%s" % [
			fam, sh, "在盘" if rt != null else "缺位", edge,
			"是" if rt == null else "否",
			rv,
			"" if rbad.is_empty() else "|红因=" + "・".join(rbad),
			"" if rrep.is_empty() else "|只报因=" + "・".join(rrep)])
		for rs in rbad:
			rem_bad.append(String(rs))
		for rp in rrep:
			rem_rep.append(String(rp))
	checked += 1
	if not Dev.check(rem_bad.is_empty(), "cell",
			"G2 跨代门・remains 面红=%d 枚（§十 甲＋12-17 §H421＝红只在『条带高==64 且缺位且非消解豁免』或『在盘而边长≠条带高』或『消解豁免家却在盘』）・盘上remains=%d 枚・只报=%d 枚（32 代缺位＋消解豁免）・⛔ 判红=0 不等于覆盖=0・红因=%s" % [
				rem_bad.size(), rem_pngs, rem_rep.size(), " | ".join(rem_bad)]):
		failed += 1
	var ex_hit: Array = []
	for f2 in fams:
		if _NO_REMAIN_IDS.has(String(f2)):
			ex_hit.append(String(f2))
	print("[SMOKE-CELL] REMAIN-SUMMARY|逐家=%d・无条带家=%d(%s)・盘上remains枚=%d・判红=%d・只报=%d・消解豁免家=%d(%s)・⛔ 无条带家不进断言面（该家条带高无定义）・⛔ 判红=0≠覆盖=0（§十 附②・咬人趟＝knight 64 代进仓）" % [
		fams.size(), no_strip.size(), ", ".join(no_strip), rem_pngs, rem_bad.size(), rem_rep.size(),
		ex_hit.size(), ", ".join(ex_hit)])
	var rot_miss: Array = []
	for x0 in _NO_REMAIN_IDS:
		if not _DIE_IDS.has(String(x0)):
			rot_miss.append(String(x0))
	Dev.check(rot_miss.is_empty(), "cell",
		"G2 rot 闸・消解豁免名册腐烂：豁免 ⊄ _DIE_IDS（§H421・⛔ 窗自加名）・越界=%s・ids=%d" % [
			", ".join(rot_miss), _DIE_IDS.size()])
	# SPR104 票3・待补名册闸（只报待补的那 6 家仍须是 64 代条带家；补 remains 后名册不删＝红）
	var pend_bad: Array = []
	for x1 in _REMAINS_PENDING_IDS:
		var pf := String(x1)
		if _NO_REMAIN_IDS.has(pf) or not strip_h.has(pf) or int(strip_h.get(pf, 0)) != 64:
			pend_bad.append(pf)
		elif Assets.call("_monster_attach", pf, "remains") != null:
			pend_bad.append(pf + "(remains 已在盘＝名册该删名)")
	Dev.check(pend_bad.is_empty(), "cell",
		"G2 待补名册闸（SPR104 票3）・_REMAINS_PENDING_IDS 须 ⊂ (64 代条带家 − _NO_REMAIN_IDS) 且盘上无 remains・越界=%s・ids=%d" % [
			", ".join(pend_bad), _REMAINS_PENDING_IDS.size()])
	# ── ③ N-A＝128×32 件按 64 请求（§三-A・全局常量当条带格宽）⇒ 门必红且打印 cells=2 ──
	var na_tex := ImageTexture.create_from_image(Image.create(128, 32, false, Image.FORMAT_RGBA8))
	var na_w := int(na_tex.get_width())
	var na_h := int(na_tex.get_height())
	var na_cell := 64          # 🔴 被复现的那把错尺・⛔ 不是 `strip_cell()` 的现读
	var na_cells := int(na_w / na_cell)
	var na_j := _cell_judge("<合成>", "<合成 128×32 按 64 请求>", na_w, na_h, na_cell, na_cells, "walk", 8.0, na_cells)
	var na_true := int(Assets.call("strip_cell", na_tex))
	var na_jb: Array = na_j["bad"]
	print("[SMOKE-CELL] N-A|%s|判红=%s|红因=%s|strip_cell现读=%d（正确尺⇒格数=%d）" % [
		String(na_j["line"]), "是" if not na_jb.is_empty() else "否", "・".join(na_jb), na_true, int(na_w / na_true) if na_true > 0 else 0])
	checked += 1
	if not Dev.check(na_cells == 2 and not na_jb.is_empty() and na_true == 32, "cell",
			"N-A 未判红＝跨代门瞎（128×32 按 64 请求须红且 cells=2）・实读 cells=%d・strip_cell=%d・红因=%s" % [
				na_cells, na_true, "・".join(na_jb)]):
		failed += 1
	# ── ④ N-B＝`region(0,0,64,32)` 越界请求（§三-B・Godot 不裁剪・越界返透明）⇒ 据「返回宽==请求宽 且 末列 α 全 0」判红 ──
	var nb_img := Image.create(32, 32, false, Image.FORMAT_RGBA8)
	nb_img.fill(Color(1.0, 1.0, 1.0, 1.0))
	var nb_src_w := nb_img.get_width()
	var nb_req := 64
	var nb_g: Image = nb_img.get_region(Rect2i(0, 0, nb_req, nb_img.get_height()))
	var nb_ret_w := nb_g.get_width()
	var nb_ret_h := nb_g.get_height()
	var nb_alpha_zero := true
	for y in nb_ret_h:
		if nb_g.get_pixel(nb_ret_w - 1, y).a != 0.0:
			nb_alpha_zero = false
	var nb_red := nb_ret_w == nb_req and nb_alpha_zero
	print("[SMOKE-CELL] N-B|源宽=%d|请求宽=%d|返回宽=%d|返回高=%d|返回宽==请求宽=%s|末列α全0=%s|判红=%s|红因=%s" % [
		nb_src_w, nb_req, nb_ret_w, nb_ret_h, "是" if nb_ret_w == nb_req else "否",
		"是" if nb_alpha_zero else "否", "是" if nb_red else "否",
		"越界不裁剪⇒按 64 宽取格会得半张墨＋透明右边⇒剪影左移 16 源 px（§三-B）" if nb_red else "本机 Godot 裁了越界区＝§三-B 那式不成立・负测失去标本"])
	checked += 1
	if not Dev.check(nb_red, "cell",
			"N-B 未复现『越界不裁剪』＝§三-B 那式在本机不成立・负测失去标本・须报主理人裁（⛔ 我改判据）・实读 返回宽=%d／请求宽=%d／末列α全0=%s" % [
				nb_ret_w, nb_req, "是" if nb_alpha_zero else "否"]):
		failed += 1
	# ── ⑤ N-C＝remains 红臂自证（⛔ 拿「0 红」当「分支跑过」・台账 87 同族）・构造**须保持条带高=64**＝§十 附① ──
	#    盘上 64 代家＝0 ⇒ 活体标本 0 枚 ⇒ 合成家证明该臂会响（真家与合成家共用 `_cell_remain_judge` 同一份判定核）
	#    🔴 同条断言兼作**反蒙混闸**＝若有人把构造改成 32 让 §十 豁免生效，`report` 臂会接住它 ⇒ 本断言当场红
	var nc_tex: Texture2D = Assets.call("_monster_attach", "nc_synth", "remains")
	var nc_j := _cell_remain_judge("nc_synth", 64, nc_tex)
	var nc_bad: Array = nc_j["red"]
	var nc_rep: Array = nc_j["report"]
	print("[SMOKE-CELL] N-C|家=nc_synth|条带高=64|remains件=%s|边长=%s|回落=%s|判红=%s|落只报=%s|红因=%s" % [
		"在盘" if nc_tex != null else "缺位",
		"缺位" if nc_tex == null else "%dx%d" % [int(nc_tex.get_width()), int(nc_tex.get_height())],
		"是" if nc_tex == null else "否", "是" if not nc_bad.is_empty() else "否",
		"是" if not nc_rep.is_empty() else "否", "・".join(nc_bad)])
	checked += 1
	if not Dev.check(not nc_bad.is_empty() and nc_rep.is_empty(), "cell",
			"N-C remains 红臂未响＝合成 64 代家缺 remains 时该臂静默・⛔ 恒不响的铃不当门・若「落只报=是」＝构造被改成 32 走 §十 豁免＝蒙混（§十 附①）・红因=%s・只报因=%s" % [
				"・".join(nc_bad), "・".join(nc_rep)]):
		failed += 1
	# ── ⑥ FAM＝家内格径**齐门**（进仓票 §三・B2 核验 §五・12-16 11:2x 裁）・根因＝显示尺度是**逐节点一个值**（`monster_display_scale` 只吃一个 `cell`）・一家混两代＝动画切换当场跳一倍大小 ──
	#    家集＝② 现读 `strip_h.keys()`・⛔ 在代码里建第二份待升格名册・⛔ 从 `data.gd` 读格径・单格件（remains／基帧／无横条的 idle）以**件高**入集合・⛔ 拿 `strip_cell` 的 0 顶进去（§〇① 边界）
	var fam_bad: Array = []
	var fam_rows := 0
	for f1 in fams:
		var fam1 := String(f1)
		var sizes := {}
		var nband := 0
		for band in ["walk", "idle", "die", "hurt"]:
			var tb: Texture2D = Assets.call("_monster_attach", fam1, String(band))
			if tb == null:
				continue
			nband += 1
			var cb := int(Assets.call("strip_cell", tb))
			sizes[cb if cb > 0 else int(tb.get_height())] = true
		var tr: Texture2D = Assets.call("_monster_attach", fam1, "remains")
		if tr != null:
			sizes[int(tr.get_height())] = true
		var tbase: Texture2D = Assets.call("monster", fam1)
		if tbase != null:
			sizes[int(tbase.get_height())] = true
		var kk: Array = sizes.keys()
		kk.sort()
		var jointxt := ""
		for z in kk:
			jointxt += ("," if jointxt != "" else "") + str(int(z))
		var qj := kk.size() == 1
		fam_rows += 1
		print("[SMOKE-CELL] FAM|家=%s|格径集合={%s}|条带枚=%d|齐=%s%s" % [
			fam1, jointxt, nband, "是" if qj else "否",
			"" if qj else "|红因=一家之内两代并存（walk／idle／die／hurt／remains／基帧的格径须全等）"])
		if not qj:
			fam_bad.append("%s 格径集合={%s}" % [fam1, jointxt])
	checked += 1
	if not Dev.check(fam_bad.is_empty(), "cell",
			"FAM 家内格径不齐=%d／%d 家（同家全部条带 strip_cell 集合大小须=1・remains／单格件件高并入）・不齐家=%s" % [
				fam_bad.size(), fam_rows, " | ".join(fam_bad)]):
		failed += 1
	# ── ⑧ SCALE＝64 代**零窗口**尺度臂（门形补票 改点四・裁 G＝「做了也得有门证」）・挂在 FAM 段尾 ──
	#    家集合＝条带面**现读格径==64** 的家（knight 升格后自然入选・后续 8 家同形）・⛔ 硬编码家名・⛔ 拿 32 代家凑覆盖面
	#    id 集合＝`Data.ENEMIES` 现读里 `tex`（缺省退 id 自身）落到该家的**全部** variant id（⛔ 一家只取一个 id＝同家多 id 须逐一）
	#    取值一律走在册单一出处 `Assets.monster_display_scale()`・等效 px＝格径×预期显示・对照 32 代＝32×在册 scale
	#    硬线＝① |Δ|<=0.5（超＝32→64 补偿没生效）② 有 64 代家则系数档须含 0.500（不含＝本臂未真测）③ Δ 逐 id 打印（⛔ 汇总顶）
	#    ⛔ 为这条杀怪／开新窗／进 `_DIE_IDS`／加素材／加 rng＝纯函数直调即可（裁 G 已把源码链坐实）
	var g64_fams: Array = []
	for f3 in fams:
		if int(strip_h[String(f3)]) == 64:
			g64_fams.append(String(f3))
	var sc_bad: Array = []
	var sc_coefs := {}
	var sc_ids := 0
	var sc_dmax := 0.0
	for fam3 in g64_fams:
		var c64 := int(strip_h[fam3])
		var eids: Array = Data.ENEMIES.keys()
		eids.sort()
		for eid in eids:
			var ec: Dictionary = Data.ENEMIES[eid]
			var efam := String(ec.get("tex", String(eid)))
			if efam != fam3:
				continue
			var e_cfg := float(ec.get("scale", 1.0))
			var e_coef := float(Assets.monster_display_scale(1.0, c64))
			var e_show := float(Assets.monster_display_scale(e_cfg, c64))
			var e_px := float(c64) * e_show
			var e_ref := 32.0 * e_cfg
			var e_d := e_px - e_ref
			var e_ck := "%.3f" % e_coef
			sc_coefs[e_ck] = true
			sc_ids += 1
			if absf(e_d) > absf(sc_dmax):
				sc_dmax = e_d
			var e_j := "OK" if absf(e_d) <= 0.5 else "红"
			print("[SMOKE-CELL] SCALE|家=%s|id=%s|格径=%d|在册scale=%.3f|系数=%.3f|预期显示=%.3f|等效px=%.1f|对照32代=%.1f|Δ=%.1f|判=%s" % [
				fam3, String(eid), c64, e_cfg, e_coef, e_show, e_px, e_ref, e_d, e_j])
			if e_j != "OK":
				sc_bad.append("%s/%s Δ=%.1f（|Δ|>0.5＝等效 px 漂了・32→64 代补偿没生效）" % [fam3, String(eid), e_d])
	var ck64 := ""
	for zc in sc_coefs.keys():
		ck64 += ("," if ck64 != "" else "") + String(zc)
	var sc_note := ""
	if g64_fams.is_empty():
		sc_note = "盘上无 64 代家＝本臂未真测（⛔ 拿这个 0 当通过）・只报"
	elif not sc_coefs.has("0.500"):
		sc_bad.append("有 64 代家=%s 却读不到系数 0.500＝本臂未真测・实档={%s}" % [", ".join(g64_fams), ck64])
		sc_note = "🔴 系数档不含 0.500＝未真测"
	else:
		sc_note = "系数档含 0.500＝本臂真测"
	print("[SMOKE-CELL] SCALE-SUMMARY|64代家=%d(%s)・id枚=%d・系数档={%s}・|Δ|max=%.1f・判红=%d・%s" % [
		g64_fams.size(), ", ".join(g64_fams), sc_ids, ck64, absf(sc_dmax), sc_bad.size(), sc_note])
	checked += 1
	if not Dev.check(sc_bad.is_empty(), "cell",
			"SCALE 64 代零窗口尺度臂红=%d（硬线＝|等效px−对照32代|<=0.5・有 64 代家须读到系数 0.500）・64代家=%s・id枚=%d・系数档={%s}・红因=%s" % [
				sc_bad.size(), ", ".join(g64_fams), sc_ids, ck64, " | ".join(sc_bad)]):
		failed += 1
	# ── ⑦ DUP＝条带内**重复帧**门（进仓票 §三・12-16 11:5x 现读坐实「cell 腿只报枚／格径／格数・没有一条扫同带两格全等」）──
	#    像素源＝`get_image()`（与 GRAY 行同口径・现册 `process/fix_alpha_border=true` ⇒ 导入像≠磁盘像）・比对面＝**全对枚举**（⛔ 只扫 8 对＝美术窗那把尺漏报 f2≡f6 的根因）
	#    判＝**相邻全等对须=0**（硬门）・**非相邻全等对只报不红**、但 **>=2 对即红**＝"4 格圈复制成 8 格"的形状
	#    🔴 §H446＝回环对（f0⇄末格）**仅该带 get_animation_loop()==true 才算相邻**・非循环带的该对落 non＝
	#      非循环不回环（末格之后是回落 walk／播完即止・该对永不连续播放）・⛔ 拿非循环带首末同帧判红
	#      （先例 §H417 R7／§H421 G2＝在册口径随动・非放宽凑绿；美术侧 ⑧ 尺只列 f0⇄f1…f6⇄f7 无回环对＝两把尺判域差的根）
	#    ⚠ idle 带例外＝§二.5 已裁 `f0≡f4／f1≡f5` 字节级同**合法**・⛔ 因此判红 ⇒ idle 的非相邻计数**恒只报**・其红臂只由相邻构成
	var dup_bad: Array = []
	var dup_rows := 0
	for f2 in fams:
		var fam2 := String(f2)
		for band2 in ["walk", "idle", "die", "hurt"]:
			var td2: Texture2D = Assets.call("_monster_attach", fam2, String(band2))
			var img2: Image = td2.get_image() if td2 != null else null
			var c2 := int(Assets.call("strip_cell", td2)) if td2 != null else 0
			var hgt2 := int(img2.get_height()) if img2 != null else 0
			var n2 := int(int(img2.get_width()) / c2) if (img2 != null and c2 > 0) else 0
			var chunks: Array = []
			if img2 != null and c2 > 0:
				for i2 in n2:
					chunks.append(img2.get_region(Rect2i(i2 * c2, 0, c2, hgt2)).get_data())
			var adj := 0
			var non := 0
			# §H446＝该带循环位现读（与 SMOKE-HURT :1869 同款读法）・未注册带落 true＝维持旧硬门口径（保守）・⛔ 写死 loop／⛔ 抄别家
			var sf2: SpriteFrames = Assets.monster_frames(fam2)
			var lp2 := bool(sf2.get_animation_loop(String(band2))) if (sf2 != null and sf2.has_animation(String(band2))) else true
			var listed := ""
			for a in n2:
				for b in range(a + 1, n2):
					if chunks[a] == chunks[b]:
						listed += ("、" if listed != "" else "") + "f%d≡f%d" % [a, b]
						if b - a == 1 or (a == 0 and b == n2 - 1 and lp2):
							adj += 1
						else:
							non += 1
			var dr := ""
			var dj := "绿"
			if n2 < 2:
				dj = "只报"
				dr = "单格件・条带内无对可比（⛔ 拿这个 0 当『件坏了』报红＝§〇① 边界）"
			elif adj > 0:
				dj = "红"
				dr = "相邻全等对=%d（须0）" % adj
			elif non >= 2 and String(band2) != "idle":
				dj = "红"
				dr = "非相邻全等对=%d（上限1＝4 格圈复制成 8 格的形状）・§二.5 只护 idle・本带不在护内" % non
			elif non > 0 or String(band2) == "idle":
				dj = "只报"
				if String(band2) == "idle":
					dr = "非相邻全等对=%d・永久只报＝裁B・既成事实（§H368 裁 B＝idle 带 f0≡f4／f1≡f5 合法）・⛔ 判红" % non
				else:
					dr = "非相邻全等对=%d（只报不红・上限1）" % non
			dup_rows += 1
			print("[SMOKE-CELL] DUP|家=%s|带=%s|格数=%d|格径=%d|相邻全等对=%d|非相邻全等对=%d|列出=%s|源=get_image|判=%s%s" % [
				fam2, String(band2), n2, c2, adj, non, "无" if listed == "" else listed, dj,
				"" if dr == "" else "|说明=" + dr])
			if dj == "红":
				dup_bad.append("%s/%s %s" % [fam2, String(band2), dr])
	checked += 1
	if not Dev.check(dup_bad.is_empty(), "cell",
			"DUP 条带内重复帧红=%d／%d 行（相邻须=0・非相邻 >=2 须逐对列出且非 idle）・红行=%s" % [
				dup_bad.size(), dup_rows, " | ".join(dup_bad)]):
		failed += 1
	Dev.check(checked == _CELL_DECLARED, "cell", "自校验失败: checked(%d) != declared(%d)" % [checked, _CELL_DECLARED])
	print("[SMOKE-CELL] done checked=%d declared=%d failed=%d 条带枚=%d remains逐家=%d" % [
		checked, _CELL_DECLARED, failed, strip_rows, fams.size()])
	return {"rem_verdict": rem_verdict}   # 门形补票 改点一＝交 attach 腿 P4r 正面门现读・⛔ 留模块字段


## ── SPR48 波一・D1・死亡段接线自证（票 §三 B′ 语义・开关 SMOKE_DIE）───────────────────
## 只吃可观测输出：die 源／帧数／末帧可见皆从建好的 SpriteFrames 与运行期 sprite.frame 现读，
## ⛔ 复制 assets.gd 的路径拼接或判定串（在册教训：门槛串多处＝假绿）。
const _DIE_IDS := ["goblin", "wraith", "orc", "imp", "skeleton", "plant", "dou_zhai",
	"wolf", "mush", "flameskull", "vampire", "echo", "zombie", "ogre", "minotaur",
	"beholder", "slime", "faerie", "knight"]  # 裁定①・影族无敌人 id・取常规池 echo（tex=shadow）・⛔ jing_tong（签名单位）・SPR48 批1＝12-17 §H416 裁追加 ogre／minotaur・批2＝§H418 裁追加 beholder／slime／faerie（三家消解型・⛔ _remains・走 body 档）・批3＝§H424 knight 进表（remains 档首家既件既表）
# 波二补录 §二・zombie 条带已随补录票入架（P4 die 11→12／png 58→59）・本行走正例面・⛔ 再留负例语义
# ＝负例面随波三另议（未入架家一律不进 _DIE_IDS）・本表恒空即是票 §二 5 的期望态・⛔ 为它新开判定分支
const _DIE_FALLBACK_IDS := []
const _NO_REMAIN_IDS := ["beholder", "slime", "faerie"]  # §H393 作者亲裁消解型・§H421 补票＝G2 缺位豁免名册・⛔ 窗自加名（改此表须主理人票）
# SPR104 票3 令（7 家升 64 格径・本批仅 knight 落 remains・⛔ 给其它 6 家新建 _remains）＝这 6 家非消解型缺位「待补票」只报不红；
# 补 remains 票后须删名（下方 G2 待补名册闸自证：⊂ 64 代条带家 − _NO_REMAIN_IDS 且盘上无 remains）。
const _REMAINS_PENDING_IDS := ["demon", "dragon", "shadow", "skeleton_king", "vampire", "zombie"]
const _DIE_DECLARED := 19
const _GS_DECLARED := 19
const _DIE_BEAT1 := 0.10
const _DIE_BEAT2 := 0.30
const _DIE_DEADLINE := 0.90
# S51-1 案甲・有界兜底（主理人 12-19 裁照准・照 :3120-3128 的 600 帧形制）＝采样循环拍上界。
# ⛔ 当窗用：窗仍只由 _DIE_DEADLINE 定・本数只防「面板永不自动选（SMOKE_NO_AUTOPICK）⇒ 永久暂停 ⇒ 无限等」。
# 量级自证：正常腿一家 ≈63 非暂停拍（0.45 墙秒 × ~140 idle fps）＋每段暂停 ≈35 拍 ⇒ 1800 ≈ 12× 余量。
const _DIE_GUARD_MAX := 1800
var _die_checked := 0
var _gs_checked := 0
var _gs_failed := 0


func _die_leg() -> void:
	var gm: Node = Game.main
	var wait := 0
	while wait < 600:
		var pl: Node = null
		if gm != null and is_instance_valid(gm):
			pl = gm.get("player")
		if gm != null and is_instance_valid(gm) and gm.get("entities") != null and pl != null and is_instance_valid(pl):
			break
		await get_tree().process_frame
		wait += 1
		gm = Game.main
	# 沉降 60 帧：开局换房／清场会灭掉刚生的尸身（快跑实测首枚 goblin 即撞此）
	for _s in 60:
		await get_tree().process_frame
	if gm == null or not is_instance_valid(gm) or gm.get("entities") == null:
		Dev.err("die", "D1 无从开跑：Game.main 或 entities 在 600 帧内未就绪・⛔ 拿未执行当通过")
		print("[SMOKE-DIE] UNEXECUTED done checked=0 declared=%d failed=0" % _DIE_DECLARED)
		return
	if not Game.playing or get_tree().paused:
		Dev.err("die", "D1 前置不成立：Game.playing=%s paused=%s ⇒ 真玩局未起・整条腿未跑・⛔ 记 PASS（需 SMOKE=1）" % [str(Game.playing), str(get_tree().paused)])
		print("[SMOKE-DIE] UNEXECUTED done checked=0 declared=%d failed=0" % _DIE_DECLARED)
		return
	# 探针自有容器・⛔ 挂 entities：进房清场（game_main.gd:4733）会 queue_free 掉 entities 除玩家／浮游炮外全部子节点
	# ＝换房时采样中的尸身被成片灭掉（快跑实测 3／7 枚）・⛔ 为此改生产清场／⛔ 改 enemies 组行为
	var probe_root := Node2D.new()
	probe_root.name = "_DieProbe"
	gm.add_child(probe_root)
	var failed := 0
	for mid in _DIE_IDS:
		var ok: bool = await _die_one(gm, String(mid), probe_root)
		_die_checked += 1
		if not ok:
			failed += 1
	probe_root.queue_free()
	Dev.check(_die_checked == _DIE_DECLARED, "die", "自校验失败: checked(%d) != declared(%d)" % [_die_checked, _DIE_DECLARED])
	print("[SMOKE-DIE] done checked=%d declared=%d failed=%d ids=%d" % [
		_die_checked, _DIE_DECLARED, failed, _DIE_IDS.size()])
	Dev.check(_GS_DECLARED == _DIE_IDS.size(), "gshadow", "D2 声明数与 D1 名单不自洽: declared(%d) != ids(%d)" % [
		_GS_DECLARED, _DIE_IDS.size()])
	Dev.check(_gs_checked == _GS_DECLARED, "gshadow", "自校验失败: checked(%d) != declared(%d)" % [_gs_checked, _GS_DECLARED])
	print("[SMOKE-GSHADOW] done checked=%d declared=%d failed=%d ids=%d" % [
		_gs_checked, _GS_DECLARED, _gs_failed, _DIE_IDS.size()])


func _die_one(gm: Node, mid: String, probe_root: Node) -> bool:
	var ents: Node = gm.get("entities")
	if ents == null or not is_instance_valid(ents) or ents.get_child_count() == 0:
		Dev.err("die", "D1 %s：entities 容器不可用・本行未跑" % mid)
		print("[SMOKE-DIE] id=%s|UNEXECUTED|原因=entities 容器不可用" % mid)
		return false
	var at := Vector2.ZERO
	var player: Node = gm.get("player")
	if player != null and is_instance_valid(player):
		var ppos: Vector2 = player.get("global_position")
		at = ppos + Vector2(96, 96)
	gm.call("spawn_slug", mid, at)
	var slug: Node = ents.get_child(ents.get_child_count() - 1)
	if slug == null or not is_instance_valid(slug) or String(slug.get("variant")) != mid:
		Dev.err("die", "D1 %s：spawn_slug 后末子节点不是本 id・未取到尸身" % mid)
		print("[SMOKE-DIE] id=%s|UNEXECUTED|原因=末子节点非本 id" % mid)
		return false
	# 摘到探针容器后再等帧：换房清场灭不到本尸身・⛔ 动 entities 语义
	slug.reparent(probe_root, true)
	# 等一帧：sprite 与帧表由 slug._ready 建・spawn 同帧未必就绪
	await get_tree().process_frame
	if not is_instance_valid(slug):
		Dev.err("die", "D1 %s：尸身在等帧内被灭（疑开局清场）・本行未跑" % mid)
		print("[SMOKE-DIE] id=%s|UNEXECUTED|原因=等帧内尸身被灭" % mid)
		return false
	# 票 §2.1／§2.2 拍位①＝站姿＋脚下影子（尚未 _die）・只读开关・⛔ 本腿新增 Dev.check
	var shot_ids := String(OS.get_environment("SMOKE_DIE_SHOT")).split(",", false)
	var shot_dir := ProjectSettings.globalize_path("res://_tools/s48_wave2/shots_c/")
	if shot_ids.has(mid):
		_shot_one(mid, slug, "stand", 0.0, shot_dir + "die_shot_%s_stand.png" % mid)
	var sp: Node = slug.get("sprite")
	var sf = sp.get("sprite_frames") if sp != null and is_instance_valid(sp) else null
	# 摘树后子件数＝自证 reparent 未诱发 _ready 另建 sprite（真重跑则此数 +3：形状／影／精灵）
	var kidcnt := slug.get_child_count()
	# ── D2・影件解耦自证（票 §〇步4）・只读可观测属性・⛔ 判定式内出现资源路径字面量
	var shn: Node = slug.get("_shadow")
	var sht: Texture2D = shn.get("texture") if shn != null and is_instance_valid(shn) else null
	var fam: Texture2D = Assets.monster(String(Data.ENEMIES.get(mid, {}).get("tex", mid)))  # 裁定②・tex≠id 的家旧写法 fam=null＝空洞真
	var same_base: bool = sht != null and fam != null and sht == fam
	var sw := 0
	var shh := 0
	var ncol := -1
	var amode := -1
	var fwh := "null"
	if fam != null:
		fwh = "%dx%d" % [int(fam.get_width()), int(fam.get_height())]
	if sht != null:
		sw = int(sht.get_width())
		shh = int(sht.get_height())
		var img: Image = sht.get_image()
		if img != null and img.get_width() > 0:
			if img.is_compressed():
				img.decompress()
			if img.get_format() != Image.FORMAT_RGBA8:
				img.convert(Image.FORMAT_RGBA8)
			var cols := {}
			var ahist := {}
			for py in img.get_height():
				for px in img.get_width():
					var c: Color = img.get_pixel(px, py)
					var a8 := int(round(c.a * 255.0))
					if a8 <= 0:
						continue
					var key := "%d,%d,%d" % [int(round(c.r * 255.0)), int(round(c.g * 255.0)), int(round(c.b * 255.0))]
					cols[key] = cols.get(key, 0) + 1
					ahist[a8] = ahist.get(a8, 0) + 1
			ncol = cols.size()
			for a in ahist:
				if amode < 0 or int(ahist[a]) > int(ahist[amode]):
					amode = a
	var gs_ok: bool = sht != null and not same_base and sw == 20 and shh == 8 and ncol == 1 and amode == 90
	if not gs_ok:
		Dev.err("gshadow", "D2 %s：脚下影件不合解耦基准（==家族基帧=%s 影件=%dx%d 独色=%d α众数=%d）・⛔ 记 PASS" % [
			mid, str(same_base), sw, shh, ncol, amode])
		_gs_failed += 1
	_gs_checked += 1
	print("[SMOKE-GSHADOW] id=%s|影子件==家族基帧=%s|影件=%dx%d|独色=%d|α众数=%d|家族基帧=%s|影件资源=%s" % [
		mid, str(same_base), sw, shh, ncol, amode, fwh, String(sht.get_path()) if sht != null else "null"])
	var sc := Engine.time_scale
	if sc <= 0.0:
		sc = 1.0
	var t0 := Time.get_ticks_usec()
	slug.call("_die")
	var seen: Array = []
	var b1 := -1
	var b2 := -1
	var b1t := -1.0
	var b2t := -1.0
	var t := 0.0
	var shot_die: bool = shot_ids.has(mid)
	var cells: int = sf.get_frame_count("die") if sf != null and sf.has_animation("die") else 0   # K1′ 拍位坐标＝本趟条带末格・⛔ 写死格数
	var why := "不适用"   # K1′ 只读诊断（电 §五2）・⛔ 不当门・初值＝哨兵・落日志的值域＝sp失效／slug失效／deadline／暂停超时（S51-1 案甲增末一枚）
	var lastt := 0.0
	var lastfr := -1
	# 🔴 S51-1 案甲（主理人 12-19 裁照准）＝窗只吃非暂停量。因：面板期 get_tree().paused=true
	#   （暂停源三家＝upgrade_panel.gd:163・shrine_panel.gd:151・menu.gd:68・autopilot 各 0.5 仿真秒后自拣）
	#   会把 AnimatedSprite2D（slug.gd:1324）与尸身计时器 safe_delay(0.35,…,false,…)（slug.gd:1342・game_state.gd:998-1004・process_always=false）
	#   一起冻住，而旧口径的 t＝墙钟×sc ⇒ 暂停期窗照烧 ⇒ _DIE_DEADLINE 在条带走完之前先到 ⇒ 末帧可见=N。
	#   只读普查（logs/ 正本・帧数=8 行 174 枚）：被拉长（采样时长>0.5s）19 枚・2 枚红全在这 19 枚内・未拉长 155 枚零红。
	#   ⛔ 动三条节拍常数值（:3110-3112 一字不动）・⛔ 改判定式五项（`src == "strip" and (n == 4 or n == 8) and vis and … and not lp` 一字不动）・⛔ 新增 print 行
	#   ⇒ 只把 t 的入账改为「墙钟 − 暂停累计」＋暂停期不采样。
	var pause_us := 0     # 暂停累计（墙微秒）・落日志时折仿真秒（×sc）＝旧口径会被窗吃掉多少
	var pause_n := 0      # 暂停段枚（进入暂停的段数・一段＝一块面板）・只读诊断面
	var pstart := -1      # 本段暂停起点（墙微秒）・-1＝不在暂停期
	var guard := 0        # 有界兜底计数（照 :3120-3128 形制）・⛔ 当窗用
	while is_instance_valid(slug) and t < _DIE_DEADLINE and guard < _DIE_GUARD_MAX:
		guard += 1
		await get_tree().process_frame
		var now_us := Time.get_ticks_usec()
		if get_tree().paused:
			if pstart < 0:
				pstart = now_us
				pause_n += 1
			continue   # 🔴 暂停期不入账・不采样（窗不烧・seen 不增・lastt／lastfr 不动）
		if pstart >= 0:
			pause_us += now_us - pstart
			pstart = -1
		t = float(now_us - t0 - pause_us) / 1000000.0 * sc
		if sp == null or not is_instance_valid(sp):
			why = "sp失效"   # 退出因＝sprite 先没（活窗常见）・⛔ 因此拍不到末格
			break
		var fr: int = int(sp.get("frame"))
		if not seen.has(fr):
			seen.append(fr)
		lastt = t
		lastfr = fr
		if b1 < 0 and t >= _DIE_BEAT1:
			b1 = fr
			b1t = t
		if b2 < 0 and t >= _DIE_BEAT2:
			b2 = fr
			b2t = t
		# K1′（主理人 13:4x 电 §三）＝拍位换成本趟条带末格・⛔ 挂钟代理量（活窗采样窗 ≈0.13 s・0.15 物理不可达）・t／absframe 降为只打印・⛔ 动那三条节拍常数
		if shot_die and cells > 0 and fr == cells - 1:
			shot_die = false
			_shot_one(mid, slug, "die", t, shot_dir + "die_shot_%s_die.png" % mid)
	if pstart >= 0:
		pause_us += Time.get_ticks_usec() - pstart   # 收尾段入账（退出时仍在暂停期）・⛔ 漏记会让暂停累计小于真值
	if why == "不适用":
		why = "slug失效" if not is_instance_valid(slug) else ("暂停超时" if guard >= _DIE_GUARD_MAX else "deadline")   # K1′ 只读・循环未 break 时按退出条件归位・S51-1 案甲增「暂停超时」一枚
	var has_die: bool = sf != null and sf.has_animation("die")
	var n: int = sf.get_frame_count("die") if has_die else 0
	var fps: float = sf.get_animation_speed("die") if has_die else -1.0
	var lp: bool = sf.get_animation_loop("die") if has_die else true
	var src := "base"
	if n > 1:
		src = "strip"
	elif has_die and sf.has_animation("idle") and sf.get_frame_count("idle") > 0:
		if sf.get_frame_texture("die", 0) == sf.get_frame_texture("idle", 0):
			src = "idle"
	var vis: bool = seen.has(maxi(0, n - 1))
	print("[SMOKE-DIE] id=%s|die源=%s|帧数=%d|末帧可见=%s|子件=%d|t0.10帧=%d@%.3fs|t0.30帧=%d@%.3fs|采到帧序=%s|fps=%s|循环=%s|采样时长=%.3fs|退出因=%s|尸身最后有效帧时刻=%.3fs|当时格号=%d|暂停累计=%.3fs|暂停段枚=%d" % [
		mid, src, n, "Y" if vis else "N", kidcnt, b1, b1t, b2, b2t, str(seen), fps, lp, t, why, lastt, lastfr, pause_us / 1000000.0 * sc, pause_n])
	if _DIE_FALLBACK_IDS.has(mid):
		# 负例行基准＝回退链落到 idle 帧・⛔ 断言 12fps／4 格（那属正例面）・也 ⛔ 断言 die／idle 帧比（票 §二 1・§H283）
		return src == "idle" and n == 1 and has_die
	return src == "strip" and (n == 4 or n == 8) and vis and abs(float(n) / fps - (1.0 / 3.0)) <= 0.02 and not lp

# 票 §2.0＋放行硬前置＝建目录・收 save_png 返回码・⛔ 拿 print 行当「图已落盘」的证据・⛔ 因此去动 game_main.gd


# ══ SPR48 留痕票 §三・R1–R7 自证腿（`SMOKE_RESIDUE=1`）・只读生产状态・⛔ 把 print 塞进 game_main 生产帧循环
# 机检面＝张数／格号／帧坐标一类可独证项・🔴 像素"好不好看"不在这条腿上（K1′ 后像素腿历来只报＝人目＋P1 判收）
const _RES_INK_MIN := 12       # 票 §三 R1 墨量下限（主理人面值）・🔴 只报不当门（他括注"低于则如实报不当门"）
const _RES_GAP_MAX := 1        # R7 拍差 ∈ {0,1}＝失效当帧或次帧入画
var _res_failed := 0
var _res_printed := {}
var _res_ink := {}
var _res_hook_windows := 0
var _res_camp_skips := 0                              # SPR73 票1 裁 B：SMOKE_CAMPAIGN 下 R7「不适用·记skipped」枚数・只报
var _res_hook_dirty := 0
var _res_last := [0, 0, 0, 0, 0, 0]
var _res_seen := {}                                  # R8② 留存等式＝终身记录集（键见 `_res_emit`）・⛔ 换层后读数组
var _res_paths := {"失效帧": 0, "即时": 0, "未回房": 0}   # R7 路径分档计数（12-15 裁定二）・只报的类也要数得出来
var _res_after_floor := -9                           # R8③ 换层后记录数＝引用 R6 同一条读数・⛔ 两处各判各的
var _res_falls := []                                 # 裁定七＝`入画=兜底` 的家名清单（只报腿用）・⛔ 拿枚数顶家名
# ── 进仓票 §三「第一条结构缺口」＝本段 `done` 无三元组・该段 `Dev.check` 次数=0 ⇒ 在册门「每探针 done checked=N declared=N」无从判定・㊒ churn 比对键空段
#    补法＝**段即臂**（与 cell 腿"一个面＝一臂"同例）・臂注册点全在 `_residue_leg` 主线＝⛔ 分支依赖（早退／互斥分支都不会少臂）
#    🔴 只补门形・⛔ 借这次动任何既有判据的判定值・行内红仍走既有 `_res_red`→`Dev.err`→`[ERR]` 通道・自校验臂不计数
const _RES_DECLARED := 18          # ①R1 逐家杀趟与NOGHOST ②R7 逐枚路径拍序与退出因 ③R4 灰版形制 ④R3 共用性 ⑤R5 回房复原 ⑥R6 换层清空 ⑦R2 聚合与材质 ⑧R1 尺声明与到腿枚数 ⑨R8② 留存等式 ⑩R8③ 未回房与换层在册 ⑪R8① 入画零rng足迹 ⑫R9 逐枚等值 ⑬R10① 1.0档出现 ⑭R10② 非1.0档出现 ⑮R11 在册⊆data.gd值域 ⑯R11 系数∈{1.0,0.5} ⑰R12 同帧==slug 显示尺度（＝self×sprite・SPR54 Z1甲随动・改前＝`slug.scale.x`） ⑱T3 档位定义与单档不变量（开关 `SMOKE_RESIDUE_TIER`・裁③入册＝17→18・关＝未跑仅登记额度・⛔ 顶在册 R2）
var _res_checked := 0
var _res_failed_arms := 0
var _res_redn := 0                                 # `_res_red` 触发条数・段间差分＝该臂是否红（⛔ 读那条死计数 `_res_failed`）
var _res_scale := {"枚": 0, "现读枚": 0, "对偶枚": 0, "非1.0枚": 0, "等于1.0枚": 0, "值域外": 0, "系数越档": 0, "家": {}}
var _res_slug_scale := {}         # sp_id → 死亡当帧 `slug:display_world_scale()`（＝self 逻辑缩 × sprite 显示补偿）・R12 的对照面・SPR54 Z1甲随动（⛔ 现读 `sprite.scale`＝受击压扁写在 sprite 级）
# ── SPR50 T004・档位定义机检腿（`SMOKE_RESIDUE_TIER`）・🔴 下列累加器**只在开关为真时**被写（关＝既有腿行为逐字不变）
#    证据面＝留痕腿尾 `_residue_records` 已被 R6 换层腿清空（:2754 在册原话）・故逐枚证据必须在册腿的让位窗内快照
var _res_tier_on := false
var _res_tier_ran := false
var _res_gmeas := {}              # `fam|grade` → 在册 R4（`_res_grey`:3056）像素三元组・T2 回读・⛔ 本腿另起一把尺
var _res_rooms := {}              # `fam|房` → {tex 对象 id: true}＝T4 跨房共用性累加器・⛔ 关时打一行
var _res_rt_rec := [-9, -9, -9, -9]   # T10＝R5 窗 [去房前记录数, 回房后记录数, 两侧 `floor_clear` 现读]・-9＝该窗未测（⛔ 拿 0 当"没留痕"）
var _res_png0 := -1               # T7＝本趟起腿时 `res://resources/` 面 png 枚数（增量基准现读・⛔ 写死 87）
var _res_peak := 0                # T9＝本层记录数峰值（测得）・裁①＝**只报不封顶**・⛔ 任何淘汰实现
const _RES_TIER_PAT := ["resid", "grey", "gray", "remains", "record"]   # T8 存档面词表（键名与档内命中）・⛔ 与 `_NO_REMAIN_IDS` 混用
const _RES_TIER_GREY_PAT := ["grey", "gray", "resid"]                     # T7 灰版命名件词表＝⛔ 含 `remains`（三枚正典残肢件必命中＝假红・首轮实测 3）


## 臂登记＝一条判据跑过即一臂・`reds`（该段新增红条数）>0 ⇒ 该臂入账失败并补一条段级红（⛔ 恒真：reds 由 `_res_red` 真触发数得来）
func _res_arm(label: String, reds: int, detail: String) -> void:
	_res_checked += 1
	if reds > 0:
		_res_failed_arms += 1
		_res_red("%s＝臂红（该段新增红条=%d）・%s" % [label, reds, detail])


## 某家灰版末格的墨量＝α>8 的像素枚数・按对象 id 缓存（⛔ 每帧重算）
func _res_ink_of(tex: Texture2D) -> int:
	var key := str(tex.get_instance_id())
	if _res_ink.has(key):
		return int(_res_ink[key])
	var n := 0
	var img: Image = tex.get_image() if tex != null else null
	if img != null:
		for y in img.get_height():
			for x in img.get_width():
				if img.get_pixel(x, y).a * 255.0 > 8.0:
					n += 1
	_res_ink[key] = n
	return n


## 记录 ObjectID → 本笔留痕（⛔ 靠数组下标＝自动铺杀会插队・⛔ 拿已释放对象作有类型实参＝R0 趟 12 枚 SCRIPT ERROR）
func _res_find(recs: Array, sp_id: int) -> Dictionary:
	for r in recs:
		if int(r["sp_id"]) == sp_id:
			return r
	return {}


## R1＝每条死亡一行（首次入画时打・换房重建的二次入画不重复计）
## §九 R9＝**现读地上那枚节点**的 `scale.x`（⛔ 拿 rec 里的原料再算一遍＝自证空转）・配对＝tex＋pos＋flip 三键内容寻址
##        同键多枚＝只在该组取值全等时认（⛔ 用"取第一枚"蒙＝探针同位铺杀会撞键）
func _res_emit(recs: Array, layer: Node) -> void:
	for r in recs:
		var seq := int(r["seq"])
		var ck := "%d:%d:%d" % [seq, int(r["q"]), int(r["sp_id"])]   # 终身键＝`seq` 会被换层重排・⛔ 单独当下标
		_res_seen[ck] = true                                          # 未入画的记录同样在册（R8②）・⛔ 只数入画的
		if _res_tier_on:
			# 🔴 T4／T9 证据逐枚快照＝在册腿尾读不到记录数组（R6 换层腿已 clear）・⛔ 顶任何在册判据值・关＝一行不写
			if recs.size() > _res_peak:
				_res_peak = recs.size()
			var tx: Texture2D = r["tex"]
			if tx != null:
				var tk2 := "%s|%d,%d" % [String(r["fam"]), int(Vector2i(r["coord"]).x), int(Vector2i(r["coord"]).y)]
				if not _res_rooms.has(tk2):
					_res_rooms[tk2] = {}
				_res_rooms[tk2][int(tx.get_instance_id())] = true
		if _res_printed.has(ck) or String(r["enter"]) == "":
			continue
		_res_printed[ck] = String(r["enter"])
		var ink := _res_ink_of(r["tex"])
		var co := Vector2i(r["coord"])
		var hit := 0
		var smin := 0.0
		var smax := 0.0
		if layer != null and is_instance_valid(layer):
			for c in layer.get_children():
				if c.get("texture") != r["tex"] or not is_instance_valid(c):
					continue
				if Vector2(c.get("position")) != Vector2(r["pos"]) or bool(c.get("flip_h")) != bool(r["flip"]):
					continue
				if c.is_queued_for_deletion():
					continue
				var v := float(c.get("scale").x)
				hit += 1
				smin = v if hit == 1 else minf(smin, v)
				smax = v if hit == 1 else maxf(smax, v)
		var ok_read := hit > 0 and smax - smin < 0.000001
		var shown := smin if ok_read else -1.0
		var shown_txt := "%.3f" % shown if ok_read else ("NA(0枚)" if hit == 0 else "NA(%d枚异值)" % hit)
		var inscale := float(r["scale"])
		var cell := int(r["cell"])
		var coef := float(Assets.monster_display_scale(1.0, cell))
		var expect := inscale * coef
		var dom := _res_scale_domain()
		var sp_id := int(r["sp_id"])
		_res_scale["枚"] = int(_res_scale["枚"]) + 1
		var fk := String(r["fam"])
		if not _res_scale["家"].has(fk):
			_res_scale["家"][fk] = {"枚": 0, "在册": inscale, "格径": cell, "系数": coef, "显示": -1.0, "册档": {}, "同漂": 0}
		var fd: Dictionary = _res_scale["家"][fk]
		fd["枚"] = int(fd["枚"]) + 1
		var dk := "%.3f/%d" % [inscale, cell]
		var dang: Dictionary = fd["册档"]
		dang[dk] = true   # 裁 H＝同家可跨 variant id（`dou_zhai→imp` 设计常态）・按档收・⛔ 拿它当异常
		var r9hit := ok_read and "%.3f" % shown != "%.3f" % expect
		if ok_read:
			if float(fd["显示"]) < 0.0:
				fd["显示"] = shown
			if r9hit:
				fd["同漂"] = int(fd["同漂"]) + 1   # 裁 H＝只有**同一在册档内**现读≠自身 在册×系数 才是异常・与 R9 同一条尺（逐家之和须==R9不符）
			_res_scale["现读枚"] = int(_res_scale["现读枚"]) + 1
			if r9hit:
				_res_scale["R9不符"] = int(_res_scale.get("R9不符", 0)) + 1
			if absf(shown - 1.0) < 0.0005:
				_res_scale["等于1.0枚"] = int(_res_scale["等于1.0枚"]) + 1
			else:
				_res_scale["非1.0枚"] = int(_res_scale["非1.0枚"]) + 1
		if _res_slug_scale.has(sp_id) and ok_read:
			_res_scale["对偶枚"] = int(_res_scale["对偶枚"]) + 1
			if "%.3f" % shown != "%.3f" % float(_res_slug_scale[sp_id]):
				_res_scale["R12不符"] = int(_res_scale.get("R12不符", 0)) + 1
		if not dom.has(inscale):
			_res_scale["值域外"] = int(_res_scale["值域外"]) + 1
		if absf(coef - 1.0) > 0.000001 and absf(coef - 0.5) > 0.000001:
			_res_scale["系数越档"] = int(_res_scale["系数越档"]) + 1
		print("[SMOKE-RESIDUE] fam=%s|档=%s|tex=%d|末帧索引=%d|格数=%d|墨量=%d|房=%d,%d|入画=%s|拍=%d|显示scale=%s|系数=%.3f|在册scale=%.3f|格径=%d|对偶scale=%s|rng前后=%d→%d%s" % [
			fk, String(r["grade"]), int(r["tex"].get_instance_id()), int(r["idx"]), int(r["cells"]),
			ink, int(co.x), int(co.y), String(r["enter"]), int(r["frame"]),
			shown_txt, coef, inscale, cell,
			"NA" if not _res_slug_scale.has(sp_id) else "%.3f" % float(_res_slug_scale[sp_id]),
			int(r["rng0"]), int(r["rng1"]),
			"" if ink >= _RES_INK_MIN else "（墨量<%d＝该家末格几乎没墨・只报不当门＝实稿决定四自修条）" % _RES_INK_MIN])
		_res_scale["rng测枚"] = int(_res_scale.get("rng测枚", 0)) + 1   # 裁 E＝**无条件** +1・⛔ 拿 `rng0 >= 0` 当哨兵（state 是 signed int64・负值占一半＝必少计）
		if int(r["rng0"]) != int(r["rng1"]):
			_res_scale["R8①不符"] = int(_res_scale.get("R8①不符", 0)) + 1


## R11 段一的值域＝`data.gd` **现读**（⛔ 抄一份面值进代码）・只建一次
var _res_dom_cache := {}
func _res_scale_domain() -> Dictionary:
	if not _res_dom_cache.is_empty():
		return _res_dom_cache
	for k in Data.ENEMIES:
		var c: Dictionary = Data.ENEMIES[k]
		if c.has("scale"):
			_res_dom_cache[float(c["scale"])] = true
	return _res_dom_cache


## 裁 H 配套（门形补票 改点五）・贴图家 → **用到它的 variant id 清单**＝`data.gd` 现读（缺省 tex 退 id 自身＝与 `game_main.gd:5593` 同一条式）・⛔ 再抄一份名册进代码
func _res_fam_ids(fam: String) -> String:
	var out := ""
	for k in Data.ENEMIES:
		var c: Dictionary = Data.ENEMIES[k]
		if String(c.get("tex", String(k))) == fam:
			out += ("," if out != "" else "") + String(k)
	return out


## §H417 裁二・留痕族链式起射＝await `_residue_leg()` 完成后按 `SMOKE_GREY2` 现读自证再起 `_res_grey2()`
## 🔴 本函数由 `run()` **不 await** 起射＝起链即交还控制（在册声明照守）・链内的 await 只约束两腿彼此的先后，⛔ 外溢到 run()
## ⛔ 给 run() 直接加 await（翻时序声明）・⛔ 把 grey2 硬编进 residue 尾（翻「独立开关・可单跑」条款）・⛔ 动 `_res_grey2` 判定逻辑
func _res_chain() -> void:
	if OS.get_environment("SMOKE_RESIDUE") != "":
		await _residue_leg()   # 🔴 必须 await＝含 await 的腿不 await，灰版腿会插进它的让位窗（＝本轮门红的根因）
	if OS.get_environment("SMOKE_GREY2") != "":
		await _res_grey2()


func _residue_leg() -> void:
	var gm: Node = Game.main
	# 🔴 T004 开关现读＝本腿唯一入口（⛔ 挂 SMOKE_RESIDUE 之外再起独立腿＝本臂对照面是生产路真建的档）・
	#    关＝`_res_tier_on=false` ⇒ 下列所有累加点一行不写不打＝既有日志面逐字不变・png 基准只在开时走一趟盘
	if OS.get_environment("SMOKE_RESIDUE_TIER") != "":
		_res_tier_on = true
		_res_png0 = _res_png_walk()
		if _res_png0 < 0:
			Dev.err("residue", "T7 png 基准面 res://resources/ 起腿即不可读＝零新素材闸无从对照・⛔ 拿未执行当通过")
	var wait := 0
	while wait < 600:
		if gm != null and is_instance_valid(gm) and gm.get("entities") != null and gm.get("player") != null:
			break
		await get_tree().process_frame
		wait += 1
		gm = Game.main
	for _s in 60:
		await get_tree().process_frame
	var layer: Node = gm.get("_residue_layer") if gm != null and is_instance_valid(gm) else null
	var recs: Array = gm.get("_residue_records") if gm != null and is_instance_valid(gm) else []
	var stat: Dictionary = gm.get("_residue_stat") if gm != null and is_instance_valid(gm) else {}
	if gm == null or not is_instance_valid(gm) or layer == null or stat == {}:
		Dev.err("residue", "R0 前置不成立＝留痕容器／记录／统计未就绪・整腿未跑・⛔ 记 PASS")
		print("[SMOKE-RESIDUE] UNEXECUTED done 留痕=0 灰版枚数=0 家数=0 材质=0 rng=0→0 state=0→0 fx=0→0 排除:jie_shou=0,mini=0,boss=0")
		return
	var rng0 := int(Game.rng.seed)
	var st0 := int(Game.rng.state)
	var fx0 := int(Game.fx_rng.state)
	var probe_root := Node2D.new()
	probe_root.name = "_ResidueProbe"   # 探针自有容器・⛔ 挂 entities（换房清场会灭掉采样中的尸身＝die 腿留字同坑）
	gm.add_child(probe_root)
	# ── R1／R7＝逐家杀一趟（沿用 _DIE_IDS 那 13 枚＝与 K1′ 补拍趟同 id 集・两侧可比）
	#    §三 第一条结构缺口（本段 `done` 无三元组・`Dev.check`=0）的补法＝**段即臂**・臂红数由 `_res_tok` 令牌差分得来
	#    🔴 只补门形・⛔ 借这次动任何既有判据的判定值・行内红仍走既有 `_res_red`→`Dev.err`→`[ERR]` 通道・自校验臂不计数
	var t_r1 := _res_tk("R1")
	var t_r7 := _res_tk("R7")
	for _pass in 2:   # 第二趟＝同家两具・让 R3 共用性从"不适用"变成真测（⛔ 只测一家一枚的薄绿）
		for mid in _DIE_IDS:
			await _res_kill_one(gm, probe_root, String(mid))
			_res_emit(recs, layer)
	for _s in 90:
		await get_tree().process_frame   # 让自动铺杀期间产生的痕也进 R1
		_res_emit(recs, layer)
	_res_arm("①R1 逐家杀趟与NOGHOST", _res_tk("R1") - t_r1, "13 家 × 2 趟・容器／取尸／等帧三处红同臂・此刻留痕行=%d" % int(_res_scale["枚"]))
	_res_arm("②R7 逐枚路径拍序与退出因", _res_tk("R7") - t_r7, "钩窗趟数=%d・路径分档 失效帧=%d／即时=%d／未回房=%d・退出因五值域见 `[SMOKE-RESIDUE-NOGHOST]` 逐枚行" % [
		_res_hook_windows, int(_res_paths["失效帧"]), int(_res_paths["即时"]), int(_res_paths["未回房"])])
	if OS.get_environment("SMOKE_CAMPAIGN") != "":
		print("[SMOKE-RESIDUE] R7臂campaign上下文|没等到记录／未回填行＝不适用·记skipped 枚=%d（force_clear摘组停步吃宿主・SPR73 裁 B）・臂②照记 1・checked=18 declared=18 failed=0 口径不变・⛔ 记红" % _res_camp_skips)
	var t_r4 := _res_tk("R4")
	_res_grey(recs)              # R4 去色＋N1 相关面
	_res_arm("③R4 灰版形制", _res_tk("R4") - t_r4, "逐家 r==g==b・α 直方图全等・非透明>0・形制值域见 `[SMOKE-RESIDUE-GREY]` 行")
	var t_r3 := _res_tk("R3")
	_res_share(recs)             # R3 共用性
	_res_arm("④R3 共用性", _res_tk("R3") - t_r3, "同家两具须同一对象・异家不得同对象（第二趟就是为这条铺的）")
	var t_r5 := _res_tk("R5")
	await _res_room(gm, layer, recs)   # R5 回房复原・🔴 必须 await＝含 await 的函数不 await 会并发跑・R0 趟把 R6 的换层插进了 R5 中间
	_res_arm("⑤R5 回房复原", _res_tk("R5") - t_r5, "逐字复原・少一具／多一具／坐标动了都是红（V8）")
	var t_r6 := _res_tk("R6")
	await _res_floor(gm, layer, recs)  # R6 换层清空・同上
	probe_root.queue_free()
	_res_arm("⑥R6 换层清空", _res_tk("R6") - t_r6, "换层后在册与节点须=0（V5）・⛔ 靠肉眼看屏幕")
	# ── R2 聚合（🔴 留痕／兜底都从探针侧 `_res_printed` 数＝R6 换层腿会把 `_residue_records` 清空・⛔ 拿被清空的数组当账）
	var cache: Dictionary = Assets.get("_cache")
	var m := 0
	var gfams := {}
	for k in cache:
		if String(k).begins_with("resid_") and cache[k]["tex"] != null:
			m += 1
			gfams[String(cache[k]["fam"])] = true
	var f := gfams.size()
	var mats := 0
	for c in layer.get_children():
		if c.get("material") != null:
			mats += 1
	var rng1 := int(_res_last[1])
	var st1 := int(_res_last[3])
	var fx1 := int(_res_last[5])
	var bottom := 0
	var placed := _res_printed.size()
	for s in _res_printed:
		if String(_res_printed[s]) == "兜底":
			bottom += 1
	# 判据红项（新规⑳・缺一即 Dev.err＝[ERR] 行＝门红・⛔ 静默放行）・🔴 判定值一律沿用在册原样・⛔ 本趟动它（12-17 补票 §H416 之随动即在册裁定・批2 §H418 门 14→17 同口径）
	var t_r2 := _res_tk("R2")
	if not (m > 0 and m <= f and f <= 18 and m == f):
		_res_red("R2 灰版枚数=%d 家数=%d 须满足 0<M≤F≤18 且 M==F（SPR48 批3 在册 18 家＝12-17 §H424 裁・基准仍 §H418 修复后两腿）・⛔ 拿 _DIE_IDS.size()=19 当分母" % [m, f])
	if mats != 0:
		_res_red("R2 材质=%d 须=0（V3・⛔ 逐实例材质）" % mats)
	_res_arm("⑦R2 聚合与材质", _res_tk("R2") - t_r2, "灰版枚=%d 家数=%d 材质=%d" % [m, f, mats])
	# 🔴 12-15 裁定一＝这条硬判作废（钩窗套在整次 `_die()` 两端＝量到 `on_slug_killed` 之上的既有 rng 消费）・⛔ 记编程侧缺陷
	# 三对值仍逐枚打印（下面 AGG 行与 `[SMOKE-RESIDUE-RNG]` 逐枚行都在）・「留痕零 rng」的硬线移交 R8① 差分腿＝**本趟已落＝臂⑪**
	print("[SMOKE-RESIDUE-RNG-AGG] 钩窗枚=%d 钩窗内漂移枚=%d 全腿参考 rng=%d→%d state=%d→%d fx=%d→%d（全腿那对含自动驾驶吃掉的 rng・只报不判＝⛔ 记在留痕头上）" % [
		_res_hook_windows, _res_hook_dirty, rng0, int(Game.rng.seed), st0, int(Game.rng.state), fx0, int(Game.fx_rng.state)])
	var t_r1b := _res_tk("R1")
	var argv: PackedStringArray = OS.get_cmdline_args()
	var ruler := 0
	var rsrc := "未声明"
	for i in argv.size() - 1:
		if String(argv[i]) == "--quit-after":
			ruler = int(argv[i + 1])
			rsrc = "cmdline"
	if ruler == 0 and OS.get_environment("SMOKE_RESIDUE_RULER") != "":
		ruler = int(OS.get_environment("SMOKE_RESIDUE_RULER"))
		rsrc = "env"   # 只作兜底・cmdline 命中即优先・⛔ 拿自报 env 顶现读
	print("[SMOKE-RESIDUE-FALLBACK] 尺=%d・尺源=%s・兜底枚=%d・家=%s・分档=%s（裁定七原档＝3200 尺须=0／9000 尺只报）・判=只报（12-16 格径票 §十一 裁7④＝本条永久降只报・⛔ 再进断言面＝恒绿死门・⛔ 拿 3200 尺绿去否 9000 尺红）" % [
		ruler, rsrc, bottom, str(_res_falls), ("须=0" if ruler == 3200 else "只报")])
	if ruler == 0:
		_res_red("R1 兜底分档失效＝尺未声明（cmdline 未命中 `--quit-after` 且无 env 兜底）・⛔ 拿『未声明』当只报放行＝假绿")
	if placed < 13:
		_res_red("R1 到腿留痕=%d 枚（<13＝逐家一趟没建齐）・先查队列宿主" % placed)
	_res_arm("⑧R1 尺声明与到腿枚数", _res_tk("R1") - t_r1b, "尺=%d 源=%s 入画枚=%d（须>=13）・兜底枚=%d" % [ruler, rsrc, placed, bottom])
	# ── R8②／③＝留存等式与未回房对账（12-15 新增）・🔴 ⛔ 拿 `入画枚数` 当留存数（未回房的记录本就该在册而不在屏）
	var seen := _res_seen.size()
	var deaths := int(stat["deaths"])
	var no_tex := int(stat["no_tex"])
	var no_sp := int(stat["no_sp"])
	var qd := int(stat["queue_drop"])
	var fc := int(stat["floor_clear"])
	var unplaced := int(_res_paths["未回房"])
	var keep_ok := seen == deaths - no_tex - no_sp
	print("[SMOKE-RESIDUE-KEEP] 记录数=%d|到腿死亡总数=%d|无档可贴=%d|无sp=%d|等式=%s|入画枚数=%d|路径:失效帧=%d,即时=%d,未回房=%d|队列清空=%d|换层清空=%d|未回房≤清空和=%s|换层后记录数=%s" % [
		seen, deaths, no_tex, no_sp, str(keep_ok), placed,
		int(_res_paths["失效帧"]), int(_res_paths["即时"]), unplaced, qd, fc,
		str(unplaced <= qd + fc), "NA" if _res_after_floor < 0 else str(_res_after_floor)])
	var t_r82 := _res_tk("R8②")
	if not keep_ok:
		_res_red("R8② 留存等式不合＝记录数=%d ≠ 到腿死亡总数−无档可贴−无sp=%d・⛔ 拿入画枚数当留存数（差=%d・先查上账点是否漏帧）" % [
			seen, deaths - no_tex - no_sp, seen - (deaths - no_tex - no_sp)])
	_res_arm("⑨R8② 留存等式", _res_tk("R8②") - t_r82, "记录=%d 须=%d−%d−%d" % [seen, deaths, no_tex, no_sp])
	var t_r83 := _res_tk("R8③")
	if unplaced > qd + fc:
		_res_red("R8③ 未回房枚=%d > 队列清空+换层清空=%d＝账不平・有记录既没入队也没被计数・⛔ 静默丢弃" % [unplaced, qd + fc])
	if _res_after_floor != 0:
		_res_red("R8③ 换层后记录数=%d 须=0（与 R6 同一条口径・⛔ 两处漂移）・此刻在册=%d" % [_res_after_floor, recs.size()])
	_res_arm("⑩R8③ 未回房与换层在册", _res_tk("R8③") - t_r83, "未回房=%d 清空和=%d・换层后在册=%s" % [unplaced, qd + fc, "NA" if _res_after_floor < 0 else str(_res_after_floor)])
	# ── §九／§九补 尺度面（R9 逐枚等值・R10 双阴性・R11 两段值域・R12 节点对偶）＋ R8① 入画零 rng 足迹
	#    逐枚实测值全在 `[SMOKE-RESIDUE]` 行（显示scale／系数／在册scale／格径／对偶scale／rng前后）・下面只给聚合与判定・⛔ 拿汇总顶替逐枚
	var sc_n := int(_res_scale["枚"])
	var sc_read := int(_res_scale["现读枚"])
	var sc_pair := int(_res_scale["对偶枚"])
	var sc_rng := int(_res_scale.get("rng测枚", 0))
	var r8bad := int(_res_scale.get("R8①不符", 0))
	var r9bad := int(_res_scale.get("R9不符", 0))
	var r12bad := int(_res_scale.get("R12不符", 0))
	var coef_seen := {}
	var cell_seen := {}
	var fam_xid := 0          # 裁 H＝跨 variant id 异尺的家数＝**设计常态**（`dou_zhai→imp` 同贴图家两档）・⛔ 当异常
	var fam_samedrift := 0    # 裁 H＝同 id 内漂移（现读≠自身 在册×系数）的家数＝**这才是异常**（与 R12／R9 同族）
	var sd_tot := 0           # 逐家同漂枚和・须== 聚合行 `R9不符`（两把尺同源・⛔ 各算各的）
	for fk2 in _res_scale["家"]:
		var fd2: Dictionary = _res_scale["家"][fk2]
		coef_seen["%.3f" % float(fd2["系数"])] = true
		cell_seen[str(int(fd2["格径"]))] = true
		var dang2: Dictionary = fd2.get("册档", {})
		var nx := dang2.size()
		var nd := int(fd2.get("同漂", 0))
		if nx > 1:
			fam_xid += 1
		if nd > 0:
			fam_samedrift += 1
		sd_tot += nd
		var dk2 := ""
		for dz in dang2.keys():
			dk2 += ("," if dk2 != "" else "") + String(dz)
		print("[SMOKE-RESIDUE-SCALE-FAM] fam=%s|ids=%s|枚=%d|在册scale=%.3f|在册档={%s}|格径=%d|系数=%.3f|显示scale=%s|异尺档=%d|异尺=%s|同id内漂移=%d" % [
			String(fk2), _res_fam_ids(String(fk2)), int(fd2["枚"]), float(fd2["在册"]), dk2,
			int(fd2["格径"]), float(fd2["系数"]),
			"NA(未现读)" if float(fd2["显示"]) < 0.0 else "%.3f" % float(fd2["显示"]), nx, ("是" if nx > 1 else "否"), nd])
	var dom := _res_scale_domain()
	var ck := ""
	for z in coef_seen.keys():
		ck += ("," if ck != "" else "") + String(z)
	var gk := ""
	for z2 in cell_seen.keys():
		gk += ("," if gk != "" else "") + String(z2)
	print("[SMOKE-RESIDUE-SCALE] 枚=%d・值域外=%d・非1.0枚=%d・等于1.0枚=%d・现读枚=%d・对偶枚=%d・rng测枚=%d・格径档={%s}・系数档={%s}・家数=%d・值域枚=%d・R9不符=%d・R12不符=%d・R8①不符=%d・异尺家=%d・同id内漂移家=%d・同漂枚和=%d" % [
		sc_n, int(_res_scale["值域外"]), int(_res_scale["非1.0枚"]), int(_res_scale["等于1.0枚"]), sc_read, sc_pair, sc_rng,
		gk, ck, int(_res_scale["家"].size()), dom.size(), r9bad, r12bad, r8bad, fam_xid, fam_samedrift, sd_tot])
	_res_arm("⑪R8① 入画零 rng 足迹", 1 if (r8bad > 0 or sc_rng != sc_n or sc_n == 0) else 0,
		"逐枚 `_residue_place` 前后 `rng前后=` 须全等・不等枚=%d・测到枚=%d／打印枚=%d（裁 E＝测到须==打印・⛔ 拿 state 正负当哨兵）・裁 J＝打印枚 0⇒空过必红（本腿一枚没印⇒R8①不符=0 是空话）・不等⇒差分腿漏枚或入画真吃了 rng" % [r8bad, sc_rng, sc_n])
	_res_arm("⑫R9 逐枚等值", 1 if (r9bad > 0 or sc_read < 1) else 0,
		"逐枚 显示scale 须== 在册scale×系数（现读地上节点）・不符枚=%d・现读枚=%d（＝0 ⇒ 内容寻址配对没成功・本臂未真测）" % [r9bad, sc_read])
	_res_arm("⑬R10① 1.0 档出现", 1 if int(_res_scale["等于1.0枚"]) < 1 else 0,
		"显示scale=1.000 须出现 >=1 枚・实=%d・若到腿只剩另一档＝构造面不足・报主理人裁・⛔ 我改判据（SPR54 Z1甲后敌体节点拆成 self×sprite 两枚・本臂的「显示scale」仍＝残肢节点现读值＝在册 cfg×系数）" % int(_res_scale["等于1.0枚"]))
	_res_arm("⑭R10② 非 1.0 档出现", 1 if int(_res_scale["非1.0枚"]) < 1 else 0,
		"显示scale!=1.000 须出现 >=1 枚（与 ⑬ 分别成判・⛔ 合并成『有一档就行』）・实=%d・若本机到腿只剩 1.0 那档＝构造面不足・报主理人裁・⛔ 我改判据（口径同 ⑬＝残肢节点现读值・⛔ 敌体 `scale.x`——后者 SPR54 后＝cfg・1.0 档恒真＝空闸）" % int(_res_scale["非1.0枚"]))
	_res_arm("⑮R11 在册⊆data.gd 值域", 1 if int(_res_scale["值域外"]) > 0 else 0,
		"在册scale 须⊆ data.gd **现读**值域（%d 个）・越域枚=%d・⛔ 拿乘完系数的积去卡值域＝64 代家必假红" % [dom.size(), int(_res_scale["值域外"])])
	_res_arm("⑯R11 系数∈{1.0,0.5}", 1 if int(_res_scale["系数越档"]) > 0 else 0,
		"系数=monster_display_scale(1.0, 格径) 须∈{1.0,0.5}・越档枚=%d・系数档={%s}・格径档={%s}（格径=0＝条带读不出・退化成 1.0・显形于此）" % [
			int(_res_scale["系数越档"]), ck, gk])
	_res_arm("⑰R12 同帧==slug 显示尺度", 1 if (r12bad > 0 or sc_pair < 1) else 0,
		"节点级对偶・显示scale 须逐字== 该具死亡当帧 `slug:display_world_scale()`（＝self 逻辑缩 × sprite 显示补偿・SPR54 Z1甲＝改前 `slug.scale.x` 同值）・不符枚=%d・对偶枚=%d（＝0 ⇒ 未登记对偶・本臂未真测）・异尺家=%d（设计常态・⛔ 当异常）・同id内漂移家=%d" % [r12bad, sc_pair, fam_xid, fam_samedrift])
	# ── ⑱ T004・档位定义机检腿（🔴 挂点＝在册 R2 聚合与 R4 实测都跑完之后＝本腿自己补的 `resid_*` 键不会被在册 17 臂吃进）・
	#    关＝一行不打・但额度照裁③ 登记（⛔ 不登记＝`checked` 17 != `declared` 18＝自校验当场红・两条款本相冲・已披露）
	var t_r18 := _res_tk("⑱")
	if _res_tier_on:
		_res_tier(recs, stat)
	_res_arm("⑱T3 档位定义与单档不变量", _res_tk("⑱") - t_r18, "开关 `SMOKE_RESIDUE_TIER` %s・在册 R2(:2777) 判据一字不动（仍为闸）・本臂只补族级定位面" % (
		"开" if _res_tier_on else "关＝本臂未跑・仅登记额度（17→18 只在 `done` 行数字上显形）"))
	# ── 三元组（§三 第一条结构缺口的交付面）・自校验臂**不计数**・返回值不丢（⛔ 学 `:1946` 那种丢法）
	var self_ok := Dev.check(_res_checked == _RES_DECLARED, "residue", "自校验失败: checked(%d) != declared(%d)" % [_res_checked, _RES_DECLARED])
	print("[SMOKE-RESIDUE] done checked=%d declared=%d failed=%d 红条=%d 自校验=%s 留痕=%d 灰版枚数=%d 家数=%d 材质=%d rng=%d→%d state=%d→%d fx=%d→%d 排除:jie_shou=%d,mini=%d,boss=%d" % [
		_res_checked, _RES_DECLARED, _res_failed_arms, _res_redn, "是" if self_ok else "否", placed, m, f, mats, rng0, rng1, st0, st1, fx0, fx1,
		int(stat["jie_shou"]), int(stat["mini"]), int(stat["boss"])])
	print("[SMOKE-RESIDUE-EXCL] 到达:jie_shou=%d,mini=%d,boss=%d 无档可贴=%d 无档家=%s 无sp=%d 队列清空=%d 换层清空=%d 到腿死亡总数=%d 兜底=%d 换层后在册=%d" % [
		int(stat["jie_shou"]), int(stat["mini"]), int(stat["boss"]), int(stat["no_tex"]),
		str(stat["no_tex_fams"]), int(stat["no_sp"]), int(stat["queue_drop"]), int(stat["floor_clear"]),
		int(stat["deaths"]), bottom, recs.size()])


## 红条统一入口・🔴 同时记两本账：`_res_redn`＝总条数・`_res_tok[前缀令牌]`＝按判据号分账（段即臂靠令牌差分・⛔ 按行号硬切＝互斥分支会少臂）
var _res_tok := {}
func _res_tk(t: String) -> int:
	return int(_res_tok.get(t, 0))


func _res_red(msg: String) -> void:
	_res_failed += 1
	_res_redn += 1
	var tk := ""
	for i in msg.length():
		var ch := msg[i]
		# 🔴 `⑱` 必须在册＝否则 T004 臂⑱ 自己发的红取不到令牌＝`_res_tk("⑱")` 恒 0＝本臂恒绿死门（在册臂⑪ 那条教训同形）・纯加法・⛔ 动既有判据
		if "R0123456789①②③④⑤⑥⑦⑧⑨⑩⑪⑫⑬⑭⑮⑯⑰⑱".find(ch) < 0:
			break
		tk += ch
	_res_tok[tk] = int(_res_tok.get(tk, 0)) + 1
	Dev.err("residue", msg)


func _res_kill_one(gm: Node, probe_root: Node, mid: String) -> void:
	var ents: Node = gm.get("entities")
	var recs: Array = gm.get("_residue_records")
	var layer: Node = gm.get("_residue_layer") if gm != null and is_instance_valid(gm) else null   # R9／R12 要现读**地上那枚节点**・⛔ 拿 rec 里的原料再算一遍＝自证空转
	if ents == null or not is_instance_valid(ents) or ents.get_child_count() == 0:
		_res_red("R1 %s：entities 容器不可用・本行未跑・⛔ 记 PASS" % mid)
		return
	var at := Vector2.ZERO
	var player: Node = gm.get("player")
	if player != null and is_instance_valid(player):
		at = Vector2(player.get("global_position")) + Vector2(96, 96)
	gm.call("spawn_slug", mid, at)
	var slug: Node = ents.get_child(ents.get_child_count() - 1)
	if slug == null or not is_instance_valid(slug) or String(slug.get("variant")) != mid:
		_res_red("R1 %s：spawn_slug 后末子节点不是本 id・未取到尸身" % mid)
		return
	var sp: Node = slug.get("sprite")
	slug.reparent(probe_root, true)   # 摘到探针容器＝换房清场灭不到本尸身・⛔ 动 entities 语义
	await get_tree().process_frame
	if not is_instance_valid(slug) or sp == null or not is_instance_valid(sp):
		_res_red("R1 %s：尸身在等帧内被灭・本行未跑" % mid)
		return
	# §H417 裁一・remains 档要现读**本家 die 动的格数**＝趁 sp 还活着抓 SpriteFrames 引用（尸身 0.35 s 后就是自由对象）
	#   该对象＝`Assets.monster_frames` 的在册缓存件＝运行期真正在用的同一份・⛔ 探针另切一条带・⛔ 拿残尸件格数顶・⛔ 写死 4
	var die_sf: SpriteFrames = sp.get("sprite_frames") as SpriteFrames
	var sp_id := int(sp.get_instance_id())   # 🔴 尸身 0.35 s 后就是自由对象・此后 ⛔ 把它当有类型实参传（R0 趟 12 枚 SCRIPT ERROR 的教训）
	var k_s0 := int(Game.rng.seed)
	var k_t0 := int(Game.rng.state)
	var k_f0 := int(Game.fx_rng.state)
	var slg: Slug = slug as Slug   # R12 对照面＝死亡当帧 slug 的**显示**尺度（SPR54 Z1甲后＝`scale.x`×`_vis_scale`・受击压扁写在 sprite 级・⛔ 现读 `sprite.scale`）・非 Slug 则不登记＝`对偶scale=NA`＝该臂红・⛔ 假绿
	if slg != null:
		_res_slug_scale[sp_id] = slg.display_world_scale()   # SPR54 Z1甲随动＝self 逻辑缩 × sprite 显示补偿（＝改前 `slug.scale.x` 同值）
	slug.call("_die")   # 留痕唯一创建点就在这一次同步调用里・窗口两端取值＝V4 的真测面（整腿首尾那对只能算参考）
	var k_s1 := int(Game.rng.seed)
	var k_t1 := int(Game.rng.state)
	var k_f1 := int(Game.fx_rng.state)
	_res_hook_windows += 1
	if k_s1 != k_s0 or k_t1 != k_t0 or k_f1 != k_f0:
		_res_hook_dirty += 1
	_res_last = [k_s0, k_s1, k_t0, k_t1, k_f0, k_f1]
	print("[SMOKE-RESIDUE-RNG] id=%s|seed=%d→%d|state=%d→%d|fx=%d→%d|钩窗内漂移=%s" % [
		mid, k_s0, k_s1, k_t0, k_t1, k_f0, k_f1, str(k_s1 != k_s0 or k_t1 != k_t0 or k_f1 != k_f0)])
	var rec: Dictionary = {}
	var ticks := 0
	var sc := Engine.time_scale if Engine.time_scale > 0.0 else 1.0   # 🔴 只把挂钟读数换算成日志参考秒・⛔ 不进任何判据
	while ticks < 300:
		await get_tree().process_frame
		ticks += 1
		rec = _res_find(recs, sp_id)
		_res_emit(recs, layer)
		if rec != {} and String(rec["enter"]) != "":
			break
	if rec == {} or String(rec["enter"]) == "":
		# SPR73 票1・主窗裁 B（12-23）：SMOKE_CAMPAIGN 上下文＝campaign 的 force_clear（game_main :947
		#   摘组＋停步＋隐藏・⛔ kill）在 R7 让位窗吃掉留痕宿主・该臂本就不适用＝记 skipped 自证・⛔ 记红。
		#   非 campaign 上下文原红路逐字不变（⛔ 删断言・⛔ 改期望值・臂②与 checked=18 计数口径不动）。
		if OS.get_environment("SMOKE_CAMPAIGN") != "":
			_res_camp_skips += 1
			print("[SMOKE-RESIDUE-NOGHOST] id=%s|路径=不适用・记skipped（SMOKE_CAMPAIGN・force_clear摘组停步吃掉留痕宿主）・⛔ 记红|失效拍=NA|入画拍=NA|拍差=NA|失效时格号=NA|条带格数=NA|尸身最后有效帧时刻=NA|退出因=没等到记录|等拍=%d|rec空=%s" % [
				mid, ticks, str(rec == {})])
			return
	if rec == {}:
		_res_red("R7 %s：300 拍内连记录都没等到＝留痕被吃掉／队列宿主用错・⛔ 记 PASS" % mid)
		print("[SMOKE-RESIDUE-NOGHOST] id=%s|路径=未回房|失效拍=NA|入画拍=NA|拍差=NA|失效时格号=NA|条带格数=NA|尸身最后有效帧时刻=NA|退出因=未回房" % mid)
		return
	var enter := String(rec["enter"])
	var dead := int(rec["dead"])
	var frame := int(rec["frame"])
	var dcell := int(rec["dead_cell"])
	var cells := int(rec["cells"])
	var secs: float = float(int(rec["last_us"]) - int(rec["q_us"])) / 1000000.0 * sc
	# 🔴 路径＝行内自派（12-15 裁定二）・当场死＝失效帧／回房重建＝即时（§二④ 正常语义）・窗口内没回本房＝未回房（只报）
	var path := "未回房"
	if enter == "兜底":
		_res_falls.append(mid)   # 裁定七＝逐枚列家名・⛔ 只报就把名单丢了
	if enter in ["失效帧", "兜底"]:
		path = "失效帧"
	elif enter == "即时":
		path = "即时"
	_res_paths[path] = int(_res_paths[path]) + 1
	var why := String(rec["why"])
	if path == "即时":
		why = "回房即时"
	elif path == "未回房":
		why = "未回房"
	var na: bool = path != "失效帧"
	print("[SMOKE-RESIDUE-NOGHOST] id=%s|路径=%s|失效拍=%s|入画拍=%s|拍差=%s|失效时格号=%s|条带格数=%s|尸身最后有效帧时刻=%s|退出因=%s" % [
		mid, path,
		"NA" if na else str(dead),
		"NA" if path == "未回房" else str(frame),
		"NA" if na else str(frame - dead),
		"NA" if na else str(dcell),
		"NA" if cells < 0 else str(cells),
		"NA" if secs < 0.0 else "%.3fs" % secs, why])
	# 附加行（字段只加不减）・失效读数缺失即 NA・⛔ 让 `-1 - -1 = 0` 混进判据（＝上轮自曝的那枚假绿）
	print("[SMOKE-RESIDUE-NOGHOST-X] id=%s|末见拍=%s|失效拍=%s|空窗拍=%s|队列拍龄=%s|档=%s|采样时长=%s" % [
		mid, "NA" if int(rec["last_q"]) < 0 else str(int(rec["last_q"])), "NA" if dead < 0 else str(dead),
		"NA" if dead < 0 or int(rec["last_q"]) < 0 else str(dead - int(rec["last_q"])),
		"NA" if frame < 0 else str(frame - int(rec["q"])), String(rec["grade"]),
		"NA" if secs < 0.0 else "%.3fs" % secs])
	if path == "失效帧":
		if dead < 0 or frame < 0:
			_res_red("R7 %s：路径=失效帧 却带负拍号（失效拍=%d 入画拍=%d）＝NA 化没生效・停" % [mid, dead, frame])
		else:
			var gap := frame - dead
			if gap < 0 or gap > _RES_GAP_MAX:
				_res_red("R7 %s：拍差=%d ∉ {0,1}＝%s・⛔ 拿秒坐标补判" % [mid, gap, "抢跑（重影）" if gap < 0 else "空窗过长"])
			if why in ["sp失效", "slug失效"]:   # 裁定六＝末格不变式只裁真事件行・⛔ 摊给编程侧
				# §H417 按档分式（在册不变式原只对 body 档成立・remains 档系首撞）・body 档语义零触碰・⛔ 放宽成不判
				if String(rec["grade"]) == "remains":
					var die_cells: int = die_sf.get_frame_count("die") if die_sf != null and die_sf.has_animation("die") else 0   # :2291 同款读法
					if not (die_cells > 0 and dcell >= 0 and dcell == die_cells - 1):
						_res_red("R7 %s：残尸档失效时格号=%d ≠ die 条带格数-1=%d＝末格没到过（该家 SpriteFrames 现读・⛔ 写死 4）" % [mid, dcell, die_cells - 1])
					if cells != 1:
						_res_red("R7 %s：残尸档形制＝残尸件格数=%d 须=1（实稿决定四＝单枚末格恒 0）・⛔ 拿上一条款盖掉" % [mid, cells])
				elif not (cells > 0 and dcell >= 0 and dcell == cells - 1):
					_res_red("R7 %s：失效时格号=%d ≠ 条带格数-1=%d＝末格没到过（锚＝K1′ 那条・⛔ 写死 3）" % [mid, dcell, cells - 1])
			else:
				print("[SMOKE-RESIDUE-NOGHOST-G] id=%s|退出因=%s|失效时格号=%d|条带格数=%d|格判=只报（裁定六＝该行读的是空转上限前一拍的尸身读数・非入画当帧）・⛔ 记绿也 ⛔ 记红" % [mid, why, dcell, cells])
	elif path == "即时":
		# 正常语义、不打红；但若它身上还挂着失效读数＝`-1` 混进了算术位・当场钉死
		if dead >= 0 or dcell >= 0 or frame < 0:
			_res_red("R7 %s：路径=即时 但读数未 NA 化（失效拍=%d 失效时格号=%d 入画拍=%d）・⛔ 拿 -1 顶 NA" % [mid, dead, dcell, frame])
		if int(rec["last_q"]) >= 0 and frame >= 0 and frame - int(rec["last_q"]) < 0:
			_res_red("R7 %s：路径=即时 入画拍=%d 早于尸身末见拍=%d＝重影（回房重建抢在尸身前）・⛔ 拿『正常语义』盖掉" % [
				mid, frame, int(rec["last_q"])])
	else:
		pass   # 路径=未回房＝探针窗口选不到・只报不判（12-15 裁定三②）・账由 R8②／③ 承当
	if not (why in ["sp失效", "slug失效", "deadline", "回房即时", "未回房"]):
		_res_red("R7 %s：退出因=[%s] 不在五值域（12-15 裁定二・三改五）・⛔ 出现『不适用』" % [mid, why])


## 形制＝源条带切不切得出正方形格（12-16 格径票 §十一 裁5・值域 {OK／非整除／件高<=0／源null}）
## 🔴 立这条的原因＝「形制不合交空」与「附件缺失交空」在探针面上原本同形（都只表现为 `非透明=0`）＝两因一红
func _res_form_of(src: Texture2D) -> String:
	if src == null:
		return "源null"
	var si: Image = src.get_image()
	if si == null:
		return "源null"
	var h := int(si.get_height())
	if h <= 0:
		return "件高<=0"
	if int(si.get_width()) % h != 0:
		return "非整除"
	return "OK"


## R4 去色＝拿**同一个 `get_image()` 源**比（⛔ 拿磁盘 png 当基准）・α 直方图逐 bin 全等＋r==g==b
func _res_grey(recs: Array) -> void:
	var fams := {}
	for r in recs:
		fams[String(r["fam"]) + "|" + String(r["grade"])] = r
	for k in fams:
		var r: Dictionary = fams[k]
		var fam := String(r["fam"])
		var grade := String(r["grade"])
		var tex: Texture2D = r["tex"]
		var src: Texture2D = Assets.call("_monster_attach", fam, "die" if grade == "body" else "remains")
		if tex == null or src == null:
			_res_red("R4 %s/%s＝灰版或源条带为 null・该枚不可判" % [fam, grade])
			print("[SMOKE-RESIDUE-GRAY] fam=%s|非透明=0|r==g==b=false|α直方图全等=false|源=%s|形制=%s" % [fam, "null", _res_form_of(src)])
			continue
		var gi: Image = tex.get_image()
		var si: Image = src.get_image()
		if gi == null or si == null or gi.get_format() != Image.FORMAT_RGBA8 or si.get_format() != Image.FORMAT_RGBA8:
			_res_red("R4 %s/%s＝get_image 格式不合（gi=%s si=%s）＝去色核按票面返回空、没降级" % [fam, grade,
				str(gi.get_format()) if gi != null else "null", str(si.get_format()) if si != null else "null"])
			continue
		var cell := int(si.get_height())   # 🔴 票 G1「同规则」＝格径是条带自身属性・与生产者 `_grey_last_cell()` 同一把尺（件高）・⛔ 拿常量重切源条带
		si = si.get_region(Rect2i(int(r["idx"]) * cell, 0, cell, int(si.get_height())))   # 🔴 同格同尺寸才可比・R0 趟拿 128 宽整条对 32 宽单格＝12 枚全假红
		var same := gi.get_width() == si.get_width() and gi.get_height() == si.get_height()
		var opaque := 0
		var eq := true
		var ah := {}
		var ah0 := {}
		for y in gi.get_height():
			for x in gi.get_width():
				var c: Color = gi.get_pixel(x, y)
				var c0: Color = si.get_pixel(x, y)
				var a8 := int(round(c.a * 255.0))
				var a8b := int(round(c0.a * 255.0))
				ah[a8] = int(ah.get(a8, 0)) + 1
				ah0[a8b] = int(ah0.get(a8b, 0)) + 1
				if a8 > 0.0:
					opaque += 1
					if not (absf(c.r - c.g) < 0.0001 and absf(c.g - c.b) < 0.0001):
						eq = false
		var ah_eq := str(ah) == str(ah0)
		print("[SMOKE-RESIDUE-GRAY] fam=%s|非透明=%d|r==g==b=%s|α直方图全等=%s|源=get_image|形制=%s" % [
			fam, opaque, str(eq and same), str(ah_eq and same), _res_form_of(src)])
		if _res_tier_on:
			# 🔴 T004 的 T2 像素三列**只回读**这把在册尺的实测值（⛔ 在档位腿里再跑一遍像素循环＝第二条基准）・判定值一字未动
			_res_gmeas["%s|%s" % [fam, grade]] = {"非透明": opaque, "r==g==b": (eq and same), "α直方图全等": (ah_eq and same)}
		if not eq:
			_res_red("R4 %s＝非透明像素 r/g/b 不全等＝没去色（N1 那条真缺陷就是这个）・⛔ 拿 self_modulate 压暗当去色" % fam)
		if not ah_eq:
			_res_red("R4 %s＝α 直方图与原帧不逐 bin 全等＝透明像素被动过（V7）" % fam)
		if opaque <= 0:
			_res_red("R4 %s＝非透明像素=0＝贴了张全透明的纸" % fam)


## 裁 D ②（§H387 裁 O）・灰版末帧**直调 API** 腿・独立开关 SMOKE_GREY2（⛔ 挂 SMOKE_RESIDUE）
## 🔴 立这条的原因＝既有 R4（`_res_grey`）的判据面取自**采样窗**拍到的留痕枚（`recs`）⇒ 窗没拍到＝该家一行不打
##   ＝判据被窗口选点绑架（票面明禁：⛔ 依赖采样窗拍到尸）⇒ 本腿 boot 即判・与窗口零关系。
## 🔴 分母＝`resources/` 运行时可加载面・DirAccess 递归现读（⛔ 写死家名・⛔ 按「_」切家名＝skeleton_king 假阴性案在册）
##   ⛔ 以 `production/sprint-48/_frametable/`（ogre・minotaur 已交件未进仓）或 `_tools/spr48_art/`（含 out_rejected_v1 废件）为分母。
## 🔴 无 `_remains` 的家印「不适用」・⛔ 写 true 冒充绿（`[SMOKE-RESIDUE-SHARE]` 第三形同一纪律）・
##   且「不适用」**不计入** checked／declared（⛔ 拿不适用冒充判过）。
## 🔴 checked 由「盘上分母枚×3」导出・declared 由「API 路径可加载枚×3」导出・两条枚举路各自现读（⛔ 写死常量）
##   ⇒ 两枚不等＝盘上有件而运行时取不到（件不在可加载面）＝机械核须红・⛔ 当判过。
## 零 rng 消费・零新持久状态：计数全为函数内局部量（⛔ 与历轮探针窗口态互扰）・⛔ 走 `_res_red`（那本账属留痕腿 17 臂）。
func _res_grey2() -> void:
	var checked := 0
	var failed := 0
	var names: Array = Assets.MONSTER_NAMES
	var stack: Array = ["res://resources/"]
	var seen := {}
	var denom: Array = []
	while not stack.is_empty():
		var dpath: String = stack.pop_back()
		if seen.has(dpath):
			continue
		seen[dpath] = true
		var da := DirAccess.open(dpath)
		if da == null:
			Dev.err("residue-grey2", "盘枚举腿打不开 " + dpath + "・分母无从现读・整条探针未跑・⛔ 拿未执行当通过")
			print("[SMOKE-RESIDUE-GREY2] UNEXECUTED|分母面=" + dpath + " 不可读・⛔ 记 PASS")
			return
		for sub in da.get_directories():
			stack.append(dpath + String(sub) + "/")
		for f in da.get_files():
			if String(f).ends_with(_AT_SUFFIX_REMAINS):
				denom.append(dpath + String(f))
	denom.sort()
	var judged: Array = []
	var api_ok := 0
	for p in denom:
		var dstem := String(p).get_file().trim_suffix(_AT_SUFFIX_REMAINS)
		var apath := Assets.MONSTER_TEX_DIR + dstem + _AT_SUFFIX_REMAINS
		if ResourceLoader.exists(apath):
			api_ok += 1
		else:
			Dev.err("residue-grey2", "裁D② 分母家 %s＝盘上有 *_remains.png 而 API 路径取不到（%s）・⛔ 当判过" % [dstem, apath])
		judged.append({"stem": dstem, "path": String(p), "api": apath, "same": String(p) == apath})
	var na: Array = []
	var stray: Array = []
	for n in names:
		var hit := false
		for j in judged:
			if String(j["stem"]) == String(n):
				hit = true
		if not hit:
			na.append(String(n))
	for j in judged:
		if not names.has(String(j["stem"])):
			stray.append(String(j["stem"]))
	var fams: Array = []
	for j in judged:
		fams.append(String(j["stem"]))
	if not stray.is_empty():
		print("[SMOKE-RESIDUE-GREY2] 不在册的分母家=%s・⛔ 当判过（隐形件＝零装载点或错名・同 [SMOKE-ATTACH] P4b 纪律）" % ", ".join(stray))
	print("[SMOKE-RESIDUE-GREY2] 分母自陈|依据面=res://resources/（DirAccess 递归现读・⛔ 写死家名）|在册家枚=%d|分母枚=%d|分母家=%s|不适用家枚=%d|API可加载枚=%d|⛔非分母面=production/sprint-48/_frametable・_tools/spr48_art" % [
		names.size(), judged.size(), "(无)" if judged.is_empty() else ", ".join(fams), na.size(), api_ok])
	for j in judged:
		var stem := String(j["stem"])
		var grey: Dictionary = Assets.monster_grey_residue(stem, "remains")
		var tex: Texture2D = grey.get("tex")
		var idx := int(grey.get("idx", -1))
		var cells := int(grey.get("cells", 0))
		var src: Texture2D = Assets.call("_monster_attach", stem, "remains")
		var opaque := 0
		var eq := true
		var same := false
		var ah := {}
		var ah0 := {}
		if tex != null and src != null and idx >= 0:
			var gi: Image = tex.get_image()
			var si: Image = src.get_image()
			if gi != null and si != null and gi.get_format() == Image.FORMAT_RGBA8 and si.get_format() == Image.FORMAT_RGBA8:
				var cell := int(si.get_height())   # 🔴 票 G1＝格径是**件自身属性**（件高）・与生产者 `_grey_last_cell()` 同一把尺・⛔ 走 `strip_cell`（那把尺要 w/h>=2・单格 remains 件会被它判 0＝本腿自造假红）
				if _res_form_of(src) == "OK" and idx * cell + cell <= int(si.get_width()):
					si = si.get_region(Rect2i(idx * cell, 0, cell, si.get_height()))
					same = gi.get_width() == si.get_width() and gi.get_height() == si.get_height()
					for y in gi.get_height():
						for x in gi.get_width():
							var c: Color = gi.get_pixel(x, y)
							var c0: Color = si.get_pixel(x, y)
							var a8 := int(round(c.a * 255.0))
							var a8b := int(round(c0.a * 255.0))
							ah[a8] = int(ah.get(a8, 0)) + 1
							ah0[a8b] = int(ah0.get(a8b, 0)) + 1
							if a8 > 0:
								opaque += 1
								if not (absf(c.r - c.g) < 0.0001 and absf(c.g - c.b) < 0.0001):
									eq = false
		var c1 := Dev.check(same and eq, "residue-grey2", "裁D② %s＝r/g/b 不全等或两格尺寸不同＝没去色（N1 那条真缺陷同形）・⛔ 拿 self_modulate 压暗当去色" % stem)
		var c2msg := "裁D② %s＝α 直方图与原帧不逐 bin 全等＝透明像素被动过（V7）・⛔ 拿磁盘 png 当基准" % stem
		var c2 := Dev.check(same and str(ah) == str(ah0), "residue-grey2", c2msg)
		var c3 := Dev.check(opaque > 0, "residue-grey2", "裁D② %s＝非透明像素=0＝贴了张全透明的纸" % stem)
		checked += 3
		if not c1:
			failed += 1
		if not c2:
			failed += 1
		if not c3:
			failed += 1
		print("[SMOKE-RESIDUE-GREY2] fam=%s|grade=remains|盘上=%s|API路径同==%s|tex=%s|idx=%d|cells=%d|非透明=%d|r==g==b=%s|α直方图全等=%s|源=get_image|形制=%s" % [
			stem, j["path"], str(j["same"]), "取到" if tex != null else "null", idx, cells, opaque,
			str(same and eq), str(same and str(ah) == str(ah0)), _res_form_of(src)])
	for n in na:
		print("[SMOKE-RESIDUE-GREY2] fam=%s|三断言=不适用|依据=res://resources/ 面无 %s%s・⛔ 写 true 冒充绿" % [n, n, _AT_SUFFIX_REMAINS])
	var cov := Dev.check(judged.size() + na.size() == names.size(), "residue-grey2", "裁D② 覆盖自校验失败：分母 %d + 不适用 %d != 在册 %d（有分母家不在册＝隐形件・⛔ 记 PASS）" % [judged.size(), na.size(), names.size()])
	var nonempty := Dev.check(judged.size() > 0, "residue-grey2", "裁D② 分母空＝resources/ 面无任何 *_remains.png・本腿不可判・⛔ 记 PASS")
	print("[SMOKE-RESIDUE-GREY2] done checked=%d declared=%d failed=%d・分母枚=%d・API可加载枚=%d・不适用枚=%d・在册枚=%d・覆盖自校验=%s・空分母闸=%s・判据＝裁D②三条（r==g==b／α直方图全等／非透明>0）・基准＝get_image 源末格（⛔ 磁盘 png）" % [
		checked, api_ok * 3, failed, judged.size(), api_ok, na.size(), names.size(), "是" if cov else "否", "是" if nonempty else "否"])

## ══ SPR50 T004・留痕层「档位定义」机检腿（票 `SPR50-TKT-RESIDUE-GREY` §五 T1–T10・实施单 `2876d771` §二五裁）・
## 独立开关 `SMOKE_RESIDUE_TIER`・默认关＝**一行不打**＝现有日志面逐字不变（只在 `_res_arm` 的 `checked` 数字上显形 17→18＝裁③ 自带）・
## 🔴 只作 `SMOKE_RESIDUE` 留痕腿的**修饰腿**（挂 `_residue_leg()` 尾）・⛔ 造一条无生产对照的独立腿＝本臂的对照面是「生产路真建的档」
## 本腿只钉一句话＝「谁走哪档」的唯一出处是**资产面**（盘上 `<家>_remains.png` 在否）・三路必须对上：
##   甲路＝盘上 `res://resources/` 递归现读 ⇄ 乙路＝`_DIE_IDS` 折算名册（裁5＝`tex` 键归一＝「在架怪种数」正定义・⛔ 新写第三份名册）
##   ⇄ 生产路＝真用的档（`resid_*` 缓存现读）・旧态「肉眼数 png 才知道谁升了档」在此变成会响的门（缺件／越名册／双档／未真测＝红）
## 🔴 ⛔ 第二条像素尺＝T2 的 `非透明／r==g==b／α直方图全等` 三列一律**回读在册 R4（`_res_grey`:3056）实测**（`_res_gmeas`）・
##   本腿自己只读尺寸（cells／idx／件高）・⛔ 从磁盘 png 取基准（导入像≠磁盘像）・⛔ 比 die 末格⇄remains（裁4＝那条要求已废・knight 同源只报）
## 🔴 挂点＝在册 R2 聚合(:2777)＋R4 实测＋R6 换层腿**都跑完**之后＝本腿自己补的 `resid_*` 键不会被在册 17 臂吃进（§H417 腿交错污染同坑）・
##   代价＝`_residue_records` 已被换层腿清空 ⇒ 逐枚证据在 `_res_emit`／`_res_room` 里**开关内**快照（关＝零动作・⛔ 顶任何在册判据值）
## 🔴 裁3＝在册 R2 判据一字不动（仍为闸）・本臂只补定位面・双档同现＝同一红因只记一笔（红条以 `⑱` 起头分账进本臂・红因归属 T3）
## 🔴 裁1＝「≤24/层」原表述作废・双量（在册节点数＝当房枚数・记录数＝本层死亡数）**只报不封顶**・⛔ 任何封顶／淘汰实现
func _rt(msg: String, tag := "SMOKE-RESIDUE-TIER") -> void:
	if _res_tier_on:
		# 标签可换＝票 §五 给 T7 定的是 `[SMOKE-RESIDUE-NOASSET]`・其余一律 `[SMOKE-RESIDUE-TIER]`
		print("[" + tag + "] " + msg)


## 本腿闸＝一条断言一枚额度・`false` 即红（走 `_res_red` 的 `⑱` 令牌＝与在册 17 臂分账）・⛔ 只 print 不判
## `cnt`＝[declared, checked, failed]・Array 是引用型＝三枚计数就地累加（⛔ 返回值丢掉＝`:1946` 那种丢法在册教训）
func _res_tier_gate(cnt: Array, gname: String, ok: bool, detail: String) -> void:
	cnt[0] += 1
	cnt[1] += 1
	_rt("GATE|%s=%s|%s" % [gname, "true" if ok else "false", detail])
	if not ok:
		cnt[2] += 1
		_res_red("⑱%s=%s・%s・⛔ 顶替或放宽在册判据（本腿只补定位面）" % [gname, "false" if not ok else "true", detail])


## 去**行内**注释的源码面・在册 `_strip_comments`:1389 只去整行注释＝留痕区 `game_main.gd:5935` 那句「⛔ material／shader」会让本闸自己判红
## 🔴 引号态**逐行复位**（⛔ 跨行沿用＝一处未闭合引号能把后面整片源码吞成字符串＝假绿）・⛔ 当通用解析器用
func _res_strip_hash(text: String) -> String:
	var keep := []
	for ln in text.split("\n"):
		var s := String(ln)
		var q := false
		var cut := -1
		for i in s.length():
			var ch := s[i]
			if ch == "\"":
				q = not q
			elif ch == "#" and not q:
				cut = i
				break
		keep.append(s if cut < 0 else s.substr(0, cut))
	return "\n".join(keep)


## 子串出现枚数（String 无 `count`・⛔ 引正则＝本仓机检腿一律裸扫）・单行版＝T5 逐行分类用
func _res_hits(hay: String, needle: String) -> int:
	var n := 0
	var p := hay.find(needle)
	while p >= 0:
		n += 1
		p = hay.find(needle, p + needle.length())
	return n


func _res_join(arr: Array) -> String:
	var s := ""
	for x in arr:
		s += ("," if s != "" else "") + str(x)   # 🔴 `str()` 而非 `String()`＝后者对 int／bool 无构造器（首轮实测 SCRIPT ERROR 14 枚・腿断在 T2 前）
	return s


## 盘上 png 枚数现读（T7 的起腿基准与终点同**一条尺**）・打不开即返 -1＝交红・⛔ 拿 0 当「没新增」
func _res_png_walk() -> int:
	var n := 0
	var stack: Array = ["res://resources/"]
	var seen := {}
	while not stack.is_empty():
		var dp: String = String(stack.pop_back())
		if seen.has(dp):
			continue
		seen[dp] = true
		var da := DirAccess.open(dp)
		if da == null:
			return -1
		for sub in da.get_directories():
			stack.append(dp + String(sub) + "/")
		for f in da.get_files():
			if String(f).get_file().ends_with(".png"):
				n += 1
	return n


## T8・`user://` 面现读（⛔ 写死四张档名＝换 env 隔离档即漂移）・返回 { "枚": n, "命中": [..] }
func _res_save_face() -> Dictionary:
	var hits: Array = []
	var n := 0
	var da := DirAccess.open("user://")
	if da == null:
		return {"ok": false, "枚": 0, "命中": ["user:// 不可读"]}
	for f in da.get_files():
		var fn := String(f).get_file()
		if not fn.ends_with(".cfg"):
			continue
		n += 1
		var txt := FileAccess.get_file_as_string("user://" + fn)
		for pat in _RES_TIER_PAT:
			var c := _res_hits(txt, pat)
			if c > 0:
				hits.append("%s:%s×%d" % [fn, pat, c])
	return {"ok": true, "枚": n, "命中": hits}


func _res_tier(recs: Array, stat: Dictionary) -> void:
	if _res_tier_ran:
		return                       # 幂等＝一趟只跑一次・⛔ 臂⑱ 计两次＝`checked` 漂
	_res_tier_ran = true
	var cnt := [0, 0, 0]             # [declared, checked, failed]
	var bad := {"eq": 0, "shape": 0, "pix": 0}
	var judged := 0
	var chk := 0                     # 本腿真判掉的逐家断言枚（checked 侧）・与 api_ok（declared 侧）各自现读＝裁D② 同形
	var na := 0
	var api_ok := 0
	var ruler := 0
	var argv: PackedStringArray = OS.get_cmdline_args()
	for i in argv.size() - 1:
		if String(argv[i]) == "--quit-after":
			ruler = int(argv[i + 1])
	if ruler == 0 and OS.get_environment("SMOKE_RESIDUE_RULER") != "":
		ruler = int(OS.get_environment("SMOKE_RESIDUE_RULER"))
	# ── T1・甲路＝盘上递归现读（与裁D② `_res_grey2`:3116 同形尺）・⛔ 写死家名／枚数・⛔ 按「_」切家名（skeleton_king 假阴性案在册）
	var die_disk := {}
	var rem_disk := {}
	var png_now := 0
	var grey_named := 0
	var stack: Array = ["res://resources/"]
	var seen := {}
	var unreadable := ""
	while not stack.is_empty():
		var dp: String = String(stack.pop_back())
		if seen.has(dp):
			continue
		seen[dp] = true
		var da := DirAccess.open(dp)
		if da == null:
			unreadable = dp
			break
		for sub in da.get_directories():
			stack.append(dp + String(sub) + "/")
		for f in da.get_files():
			var fn := String(f).get_file()
			if fn.ends_with(".png"):
				png_now += 1
				for pat in _RES_TIER_GREY_PAT:
					if fn.contains(pat):
						grey_named += 1
						break
			if fn.ends_with(_AT_SUFFIX_DIE):
				die_disk[fn.trim_suffix(_AT_SUFFIX_DIE)] = dp + fn
			elif fn.ends_with(_AT_SUFFIX_REMAINS):
				rem_disk[fn.trim_suffix(_AT_SUFFIX_REMAINS)] = dp + fn
	if unreadable != "":
		Dev.err("residue", "T1 甲路盘枚举打不开 " + unreadable + "・家集无从现读・整条腿未跑・⛔ 拿未执行当通过")
		_rt("UNEXECUTED|分母面=" + unreadable + "・⛔ 记 PASS")
		_res_red("⑱T1 分母面不可读＝%s・本臂未跑" % unreadable)
		return
	# ── T1・乙路＝在册名册折算（裁5）・宇宙＝`Data.ENEMIES` ∪ `Assets.MONSTER_NAMES`（无 die 件者＝不入痕家）・
	#    ⛔ 复用 `_DIE_IDS`／`_NO_REMAIN_IDS` 当档名册（素材属性⇄死亡属性⇄档名册＝三件事・§六）
	var roster := {}
	for mid in _DIE_IDS:
		var ec: Dictionary = Data.ENEMIES.get(String(mid), {})
		roster[String(ec.get("tex", String(mid)))] = true
	var uni := {}
	for vid in Data.ENEMIES:
		var vc: Dictionary = Data.ENEMIES[vid]
		uni[String(vc.get("tex", String(vid)))] = true
	for nm in Assets.MONSTER_NAMES:
		uni[String(nm)] = true
	var fams: Array = []
	for k in roster:
		if die_disk.has(k):
			fams.append(String(k))
	fams.sort()
	var gradeR: Array = []
	var gradeB: Array = []
	for k in fams:
		if rem_disk.has(k):
			gradeR.append(String(k))
		else:
			gradeB.append(String(k))
	var notIn: Array = []
	for k in uni:
		if not die_disk.has(k):
			notIn.append(String(k))
	notIn.sort()
	var offRoster: Array = []
	for k in roster:
		if not die_disk.has(k):
			offRoster.append(String(k))
	offRoster.sort()
	var orphan: Array = []
	for k in rem_disk:
		if not roster.has(k) or not die_disk.has(k):
			orphan.append(String(k))
	orphan.sort()
	# ── T3・单档不变量＝拿**生产路已建**的 `resid_*` 缓存现读（此刻本腿一次 API 都没调＝腿尾挂点的意义）
	var cache: Dictionary = Assets.get("_cache")
	var m_keys := 0
	var m2 := 0
	var byfam := {}
	for key in cache:
		var ks := String(key)
		if not ks.begins_with("resid_"):
			continue
		m_keys += 1
		var cd: Dictionary = cache[ks]
		if cd.get("tex") == null:
			continue                                    # 负缓存（生产路先试 remains 再退 body）・票 T3＝⛔ 计入 m
		m2 += 1
		var fm := String(cd.get("fam"))
		if not byfam.has(fm):
			byfam[fm] = {}
		byfam[fm][String(cd.get("grade"))] = true
	var fcnt := byfam.size()
	var dual: Array = []
	for fm in byfam:
		var gd: Dictionary = byfam[fm]
		if gd.size() > 1:
			var gl: Array = []
			for g in gd:
				gl.append(String(g))
			gl.sort()
			dual.append("%s={%s}" % [fm, _res_join(gl)])
	dual.sort()
	_rt("AGG|resid键枚=%d|非空tex=%d|家数=%d|双档家=%s|双档数=%d" % [m_keys, m2, fcnt, ("(无)" if dual.is_empty() else " | ".join(dual)), dual.size()])
	_res_tier_gate(cnt, "T3 双档数==0", dual.is_empty(), "一家两枚非空灰版＝按档并存・双档家=%s" % ("(无)" if dual.is_empty() else " | ".join(dual)))
	_res_tier_gate(cnt, "T3 非空tex==家数", m2 == fcnt, "m2=%d f=%d・不合＝有 `resid_*` 键挂在家集外（缓存键 ⛔ 含 variant id／坐标＝V1／V2 同族各建一枚）" % [m2, fcnt])
	_res_tier_gate(cnt, "T1 B+R==F", gradeR.size() + gradeB.size() == fams.size(), "R=%d B=%d F=%d" % [gradeR.size(), gradeB.size(), fams.size()])
	_res_tier_gate(cnt, "T1 名册折算家盘上必有 die 件", offRoster.is_empty(), "名册有而盘面无件＝名册腐烂・=%s" % ("[]" if offRoster.is_empty() else _res_join(offRoster)))
	_res_tier_gate(cnt, "T1 档R==盘上 _remains.png 枚", gradeR.size() == rem_disk.size(), "R=%d 盘上=%d" % [gradeR.size(), rem_disk.size()])
	_res_tier_gate(cnt, "T1 隐形件（有 remains 而无 die／越名册）", orphan.is_empty(), "越界家=%s・⛔ 让它悄悄生效（T7 灰版命名件同族）" % ("[]" if orphan.is_empty() else _res_join(orphan)))
	# ── T7・零新素材・三口全现读（基准＝本腿起腿时的 `_res_png_walk()`）・⛔ 为让某家升档先画一张 png
	var png_delta := png_now - _res_png0
	var grey_n_list: Array = []
	for k in die_disk:
		if not roster.has(String(k)):
			grey_n_list.append(String(k))
	_rt("remains枚=%d|灰版命名件=%d|名册外家=%s|png总增量=%d|png基准=%d|png现读=%d|png面=res://resources/ 整面（含 texture／bg／generated）・⛔ 写死 87（那枚是 monsters 子集＝在册 [SMOKE-ATTACH] 的尺）" % [
		rem_disk.size(), grey_named, ("[]" if grey_n_list.is_empty() else _res_join(grey_n_list)), png_delta, _res_png0, png_now],
		"SMOKE-RESIDUE-NOASSET")
	_res_tier_gate(cnt, "T7 灰版命名件==0", grey_named == 0, "盘上以 grey／gray／resid 命名的 png=%d（灰版只能运行时派生）・⛔ 新素材进 resources/（§六）" % grey_named)
	_res_tier_gate(cnt, "T7 名册外家==[]", grey_n_list.is_empty(), "盘上有 die 件而不在 `_DIE_IDS` 折算名册＝隐形家・=%s" % ("[]" if grey_n_list.is_empty() else _res_join(grey_n_list)))
	_res_tier_gate(cnt, "T7 png总增量==0", _res_png0 >= 0 and png_delta == 0, "本趟增量=%d（基准 %d・现读 %d）・⛔ 写死 87 当恒真" % [png_delta, _res_png0, png_now])
	# ── T4・共用性延伸（在册 R3 只测同层同房・本腿测**跨房**＝缓存键 ⛔ 含坐标）・只报不判的家＝`_res_share`:3222 在册原样
	var cross: Array = []
	var cross_bad: Array = []
	for fam in fams:
		var coords := {}
		for ck2 in _res_rooms:
			var ks2 := String(ck2)
			if ks2.begins_with(String(fam) + "|"):
				coords[ks2.substr(ks2.find("|") + 1)] = true
		if coords.size() < 2:
			continue
		var ids := {}
		var clist: Array = []
		for cc in coords:
			var m3: Dictionary = _res_rooms[String(fam) + "|" + String(cc)]
			for tid in m3:
				ids[tid] = true
			clist.append("%s→%s" % [String(cc), _res_join(m3.keys())])
		var one: bool = ids.size() == 1
		if not one:
			cross_bad.append(String(fam))
		cross.append("%s|跨房数=%d|同一对象=%s|%s" % [fam, coords.size(), "true" if one else "false", " | ".join(clist)])
	for row in cross:
		_rt("SHARE-X|" + String(row))
	if cross.is_empty():
		_rt("SHARE-X|跨房样本=不适用・两路证据都没拍到同家跨房（R3 在册同层只一枚＝不适用・⛔ 把该家从家集删掉）・本闸不计额度")
	else:
		_res_tier_gate(cnt, "T4 同家跨房仍同一对象", cross_bad.is_empty(), "越界家=%s・缓存键含坐标＝V2・测到样本=%d 家" % [
			("[]" if cross_bad.is_empty() else _res_join(cross_bad)), cross.size()])
	# ── T2・逐家档面（家集每族恰一行）・生效档只认生产路缓存・等值＝生效档 ⇄ 推导档（裁4＝⛔ 要求 remains==die 末格）
	var rows := 0
	for fam in fams + notIn:
		var fs := String(fam)
		var onDisk := die_disk.has(fs) or rem_disk.has(fs)
		var isR := rem_disk.has(fs)
		var exp := "不入痕"
		if onDisk:
			exp = "R" if isR else "B"
		var suffix := _AT_SUFFIX_REMAINS if isR else _AT_SUFFIX_DIE
		var apath := Assets.MONSTER_TEX_DIR + fs + suffix
		var loadable := ResourceLoader.exists(apath) and onDisk
		var live := "未入册"
		if byfam.has(fs):
			var gl2: Array = []
			for g2 in (byfam[fs] as Dictionary):
				gl2.append(String(g2))
			gl2.sort()
			live = _res_join(gl2)
		var eq := "不适用"
		if live != "未入册" and onDisk:
			eq = "true" if (byfam[fs] as Dictionary).has("remains" if isR else "body") else "false"
		if not onDisk:
			_rt("fam=%s|盘上remains=否|推导档=不入痕|生效档=未入册|等值=不适用|cells=0|idx=-1|非透明=不适用|r==g==b=不适用|α直方图全等=不适用|形制=源null|依据=盘上无 %s%s・⛔ 写 true 冒充绿" % [fs, fs, _AT_SUFFIX_DIE])
			na += 1
			continue
		var g: Dictionary = Assets.monster_grey_residue(fs, "remains" if isR else "body")   # 🔴 只在 T3 快照之后・⛔ 顶掉在册 R4 的实测面
		var cells := int(g.get("cells", 0))
		var idx := int(g.get("idx", -1))
		var src: Texture2D = Assets.call("_monster_attach", fs, "die" if not isR else "remains")
		var w := 0
		var h := 0
		if src != null and src.get_image() != null:
			w = int(src.get_image().get_width())
			h = int(src.get_image().get_height())
		var mm: Dictionary = _res_gmeas.get("%s|%s" % [fs, "remains" if isR else "body"], {})
		var opaque := int(mm.get("非透明", -1))
		var rgbq := str(mm.get("r==g==b", "不适用"))      # 🔴 `str()`＝R4 存的是 bool・`String(bool)` 无构造器
		var aheq := str(mm.get("α直方图全等", "不适用"))
		var shape_ok := false
		if isR:
			shape_ok = cells == 1 and idx == 0
		else:
			shape_ok = h > 0 and cells == int(float(w) / float(h)) and cells > 0 and idx == cells - 1
		_rt("fam=%s|盘上remains=%s|推导档=%s|生效档=%s|等值=%s|cells=%d|idx=%d|非透明=%d|r==g==b=%s|α直方图全等=%s|形制=%s|件=%dx%d|回读=%s" % [
			fs, "是" if isR else "否", exp, live, eq, cells, idx, opaque, rgbq, aheq, _res_form_of(src), w, h,
			"在册R4实测" if not mm.is_empty() else "无（该家该档未被 R4 测到）"])
		rows += 1
		if loadable:
			api_ok += 1                     # 裁D② 同形＝declared 由「运行时可加载面 ×3」导出・与本腿是否真判**互不由来**
		if live == "未入册":
			na += 1                         # ⛔ 计入 checked／declared（票 T2 边界态）・⛔ 写 true 冒充绿
			_rt("fam=%s|三断言=不适用・依据=生产路从未请求该家（本趟没杀死过它）・⛔ 拿未执行当通过" % fs)
			continue
		if not loadable:
			_res_red("⑱T2 %s＝生产路已入册而运行时件取不到（%s）・⛔ 当判过（同 [SMOKE-ATTACH] P4b 隐形件纪律）" % [fs, apath])
			continue
		# 三条真判＝等值／格序形制／R4 像素三元组回读・⛔ 本腿另起像素尺（回读不到即「未真测」＝红・不退化成不适用）
		chk += 3
		if eq != "true":
			bad["eq"] += 1
			_res_red("⑱T2 %s＝等值=false 行（须 0）・生效档=%s ⇄ 推导档=%s・⛔ 写 true 冒充绿" % [fs, live, exp])
		if not shape_ok:
			bad["shape"] += 1
			_res_red("⑱T2 %s＝档 %s 的格序／形制等式不合・cells=%d idx=%d 件=%dx%d 形制=%s（档R 须 1格0号・档B 须 idx==cells-1 且 cells==宽/件高）" % [
				fs, exp, cells, idx, w, h, _res_form_of(src)])
		if mm.is_empty():
			bad["pix"] += 1
			_res_red("⑱T2 %s＝R4 像素实测回读不到＝本腿未真测（⛔ 另起第二条尺冒充）・生效档=%s" % [fs, live])
		elif rgbq != "true" or aheq != "true" or opaque <= 0:
			bad["pix"] += 1
			_res_red("⑱T2 %s＝回读到 R4 三断言有不成立・非透明=%d r==g==b=%s α直方图全等=%s（在册 R4 已红・本行是同根复述）" % [fs, opaque, rgbq, aheq])
		else:
			judged += 1
	# declared＝盘上可加载家 ×3・checked＝本腿真判 ×3・两路各自现读（⛔ 互相由来）・不等＝有件没判＝红＝裁D② 立的因
	cnt[0] += api_ok * 3
	cnt[1] += chk
	var cov := rows == fams.size()
	var nonempty := fams.size() > 0
	# 🔴 本腿一切红走 `_res_red("⑱…")` 单一通道＝`[ERR]` 行＋`⑱` 令牌分账＋臂⑱ 差分三处同时成立・⛔ 另用 `Dev.check`（那只在 `[ERR]` 面上响・
	#    在册臂⑱ 差分不到＝段绿而 `failed=1` 的裂面）・额度仍照裁D② 同形计入 declared
	_res_tier_gate(cnt, "T2 覆盖自校验（档面行==家集）", cov, "行=%d 家集=%d・有家无行＝隐形件／有行无家＝重复行・⛔ 拿未执行当通过" % [rows, fams.size()])
	_res_tier_gate(cnt, "T1 家集非空", nonempty, "家集=0＝`_DIE_IDS` 折算与盘上 die 无交集・整条腿不可判")
	if bad["eq"] > 0 or bad["shape"] > 0 or bad["pix"] > 0:
		cnt[2] += bad["eq"] + bad["shape"] + bad["pix"]
	# ── T5・零材质（源码面单源闸＝留痕函数区）・🔴 双口径＝去行内注释面**判**・原表面**报行号**（§六 词表双口径复测）
	var raw_src := FileAccess.get_file_as_string("res://scripts/game_main.gd")
	if raw_src == "":
		_res_red("⑱T5 源码面读不到 res://scripts/game_main.gd＝本闸未跑・⛔ 拿未执行当通过")
	else:
		var body := ""
		var inbody := false
		var raw_hits: Array = []
		var ln := 0
		for srow in raw_src.split("\n"):
			ln += 1
			var s := String(srow)
			if s.begins_with("func "):
				inbody = s.begins_with("func _residue")
			if not inbody:
				continue
			for wd in ["material", "shader", "self_modulate"]:
				if s.find(wd) >= 0:
					raw_hits.append(":%d %s" % [ln, wd])
			body += _res_strip_hash(s) + "\n"
		var code_hits := 0
		var per := ""
		for wd in ["material", "shader", "self_modulate"]:
			var c := _res_hits(body, wd)
			code_hits += c
			per += ("," if per != "" else "") + "%s=%d" % [wd, c]
		_rt("SRC|留痕函数枚=%d|判据面(去行内注释)命中=%d・%s|原面命中=%d・%s|点名排除=slug.gd:1252 既有死亡／借命演出（乘色压暗、非去色）・⛔ 计入本闸" % [
			_res_hits(raw_src, "\nfunc _residue"), code_hits, per, raw_hits.size(), " | ".join(raw_hits)])
		_res_tier_gate(cnt, "T5 留痕函数区 material／shader／self_modulate==0", code_hits == 0,
			"去行内注释面命中=%d（%s）・原面那 %d 处全在注释里＝在册 :5935 那句禁令本身・⛔ 逐实例材质（V3）" % [code_hits, per, raw_hits.size()])
		# ── T9・边界态源码面＝`_residue_records` 只允许声明／append／clear／只读触及・出现 pop_*／resize／下标 ⇒ 当场红
		var rec_kinds: Array = []
		var rec_bad: Array = []
		ln = 0
		for srow2 in raw_src.split("\n"):
			ln += 1
			var s2 := String(srow2)
			if s2.find("_residue_records") < 0:
				continue
			var code2 := _res_strip_hash(s2)
			if code2.find("_residue_records") < 0:
				continue
			var kind := "其它"
			for toks in ["pop_front", "pop_back", "pop_at", "resize(", "erase(", "_residue_records["]:
				if code2.find(toks) >= 0:
					kind = "越界(" + toks + ")"
					break
			if kind == "其它":
				if code2.strip_edges().begins_with("var _residue_records"):
					kind = "声明"
				elif code2.find("_residue_records.append(") >= 0:
					kind = "append"
				elif code2.find("_residue_records.clear(") >= 0:
					kind = "clear"
				elif code2.find("_residue_records.size()") >= 0:
					kind = "size只读"
				elif code2.strip_edges().begins_with("for "):
					kind = "迭代只读"
			rec_kinds.append("%d:%s" % [ln, kind])
			if kind.begins_with("越界"):
				rec_bad.append("%d:%s" % [ln, kind])
		var n_rec := _res_seen.size()          # 🔴 在册 R8② 同一条尺＝**终身**记录集（`_res_printed` 那只数入画的・首轮差 1 枚即此坑）
		var eq9: bool = int(stat.get("deaths", -1)) - int(stat.get("no_tex", -1)) - int(stat.get("no_sp", -1)) == n_rec
		# 🔴 字段名逐字照票 §五 T9＝`记录数／到腿死亡总数／无档可贴／无sp／等式／入画枚数／队列清空／换层清空`（在册 `[SMOKE-RESIDUE-EXCL]` 同一条尺）・
		#    新增两量＝本层记录数峰值（测得）・换层后记录数・封顶一栏恒印「无」＝裁① 双量只报不封顶的显式留痕
		# 🔴 ⛔ 再印一条 `[SMOKE-RESIDUE-KEEP]`＝在册 :2841 那条同名不同形（本腿只补票 §五 T9 的**新增两量**＝峰值与源面触及）
		_rt("KEEP-X|记录数峰值=%d|等式（在册同尺）=%s|峰值==记录数=%s|换层后记录数=%d|封顶=无（裁①＝双量只报不封顶・⛔ 任何淘汰／按数量丢弃）・在册 KEEP(:2841) 原样不动|源面触及=%s|越界枚=%d" % [
			_res_peak, str(eq9), str(_res_peak == n_rec), _res_after_floor,
			_res_join(rec_kinds), rec_bad.size()])
		_res_tier_gate(cnt, "T9 _residue_records 无 pop_*／resize／下标", rec_bad.is_empty(),
			"越界=%s・只允许 声明／append／clear／只读・⛔ 自定阈值当上界" % ("[]" if rec_bad.is_empty() else " | ".join(rec_bad)))
		_res_tier_gate(cnt, "T9 记录数等式 s==d-x-y（在册 R8② 同尺）・换层后==0", eq9 and _res_after_floor == 0,
			"s=%d d=%d x=%d y=%d 换层后=%d（-9＝R6 未读数）・峰值=%d・⛔ 拿枚数顶家名・⛔ 自定阈值当上界" % [
				n_rec, int(stat.get("deaths", -1)), int(stat.get("no_tex", -1)), int(stat.get("no_sp", -1)), _res_after_floor, _res_peak])
		# ── T10・换房不清记录（在册 R5 那条 `[SMOKE-RESIDUE-RT]` 行原样不动・本腿只补**记录数**那一对）・⛔ 顶 R5 判据
		var t10 := "不适用"
		var fc_cross: bool = _res_rt_rec[2] != _res_rt_rec[3]
		if _res_rt_rec[0] >= 0 and _res_rt_rec[1] >= 0 and not fc_cross:
			t10 = "true" if _res_rt_rec[0] == _res_rt_rec[1] else "false"
		_rt("RT-REC|去房前=%d|回房后=%d|换房后记录数==去房前记录数=%s|窗内换层=%s|依据=R5 窗内两侧现读（-9＝该窗未测）・⛔ 拿路径缺档当『无需清』" % [
			_res_rt_rec[0], _res_rt_rec[1], t10, "是（换层即清＝本条不适用）・" if fc_cross else "否"])
		if t10 != "不适用":
			_res_tier_gate(cnt, "T10 换房不清记录", t10 == "true", "去房前=%d 回房后=%d（窗内被 R6 换层腿清过＝不适用）・路径档 未回房=%d" % [
				_res_rt_rec[0], _res_rt_rec[1], int(_res_paths.get("未回房", 0))])
		# ── T8・⛔ 新存档字段（在册 `[SMOKE-SAVE]` 行在生产文件＝本票 ⛔ 动 game_main ⇒ 等价断言落本腿・已披露形制偏差）
		var sd: Dictionary = Game.to_dict()
		var skeys: Array = []
		for k3 in sd:
			skeys.append(String(k3))
		skeys.sort()
		var save_res := 0
		for k4 in skeys:
			for pat2 in _RES_TIER_PAT:
				if k4.contains(pat2):
					save_res += 1
					break
		var fd_src := _res_strip_hash(FileAccess.get_file_as_string("res://scripts/game_state.gd"))
		var fd_body := _slice(fd_src, "func from_dict", "func ")   # 🔴 `to` 给空串＝一直取到文件尾（首轮命中在后面的无关函数里＝假红）・⛔ 拿整文件当射程
		var fd_hits := 0
		for pat3 in _RES_TIER_PAT:
			fd_hits += _res_hits(fd_body, pat3)
		var face := _res_save_face()
		_rt("SAVE|to_dict键枚=%d|留痕键=%d|键名=%s|meta档=%s|codex档=%s|user档枚=%d|档内模式命中=%s|from_dict命中=%d" % [
			skeys.size(), save_res, _res_join(skeys), String(Game.meta_path()), String(Game.codex_path()),
			int(face["枚"]), ("[]" if (face["命中"] as Array).is_empty() else " | ".join(face["命中"])), fd_hits])
		_res_tier_gate(cnt, "T8 to_dict 键集==在册 18 枚且留痕键==0", skeys.size() == 18 and save_res == 0,
			"键枚=%d 留痕键=%d（%s）・⛔ 新存档字段・生产文件那句 `留痕键=` 在 game_main.gd:3957＝本票禁改面・等价断言落本行（已披露）" % [
				skeys.size(), save_res, _res_join(skeys)])
		_res_tier_gate(cnt, "T8 user:// 档面模式命中==0", bool(face["ok"]) and (face["命中"] as Array).is_empty() and fd_hits == 0,
			"档枚=%d 命中=%s from_dict=%d・模式=%s・⛔ 用存档复原留痕（作者裁④＝换层即清）" % [
				int(face["枚"]), " | ".join(face["命中"]), fd_hits, _res_join(_RES_TIER_PAT)])
	# ── T1・done（字段名照票面逐字・⛔ 拿未执行当通过）
	var checked: int = cnt[1]
	var declared: int = cnt[0]
	var failed: int = cnt[2]
	_rt("done checked=%d declared=%d failed=%d・家集=%d・档R=%d・档B=%d・不入痕=%d・尺=%d・两路枚举=盘上递归⇄运行时・" % [
		checked, declared, failed, fams.size(), gradeR.size(), gradeB.size(), notIn.size(), ruler] +
		"档R家=%s・等值false行=%d（须0）・形制不符=%d・像素不符=%d・判过家=%d・不适用家=%d・API可加载=%d・双档数=%d・覆盖自校验=%s・空家集闸=%s" % [
			_res_join(gradeR), bad["eq"], bad["shape"], bad["pix"], judged, na, api_ok, dual.size(),
			"是" if cov else "否", "是" if nonempty else "否"])


## R3 共用性＝同家两具必须同一对象・异家必须不等・同层只一枚＝写"不适用"（⛔ 写 true 冒充绿）
func _res_share(recs: Array) -> void:
	var by := {}
	for r in recs:
		var fam := String(r["fam"])
		if not by.has(fam):
			by[fam] = []
		by[fam].append(r["tex"])
	var single := ""
	var first := ""
	for fam in by:
		var arr: Array = by[fam]
		if arr.size() < 2:
			single = fam
			_res_single_line(String(fam))
			continue
		var same: bool = arr[0] == arr[1]
		print("[SMOKE-RESIDUE-SHARE] fam=%s|两枚tex=%d,%d|同一对象=%s" % [fam, int(arr[0].get_instance_id()), int(arr[1].get_instance_id()), str(same)])
		if not same:
			_res_red("R3 %s＝同家两具拿到不同纹理＝按实例重算／按 id 建缓存（V2）" % fam)
		if first == "":
			first = fam
	if single != "" and first != "" and single != first:
		var a: Array = by[first]
		var b: Array = by[single]
		var diff: bool = a[0] != b[0]
		print("[SMOKE-RESIDUE-SHARE] fam=%s↔%s|两枚tex=%d,%d|同一对象=%s" % [first, single, int(a[0].get_instance_id()), int(b[0].get_instance_id()), str(not diff)])
		if not diff:
			_res_red("R3 异家（%s／%s）拿到同一对象＝缓存键串了（V2）" % [first, single])


func _res_single_line(fam: String) -> void:
	print("[SMOKE-RESIDUE-SHARE] fam=%s|两枚tex=不适用|同一对象=不适用（同层只出现一枚・⛔ 写 true 冒充绿）" % fam)


## R5 回房复原＝离开→进别房→回本房・逐字复原＋pos 漂移 0
func _res_room(gm: Node, layer: Node, recs: Array) -> void:
	var dg: Object = gm.get("dungeon")
	if dg == null or not is_instance_valid(dg) or not ("rooms" in dg):
		print("[SMOKE-RESIDUE-RT] 房=不适用|去房前=0|回房后=0|逐字复原=false|pos漂移=-1")
		_res_red("R5 dungeon／dungeon.rooms 读不到＝回房腿不可判・⛔ 记 PASS")
		return
	var rooms: Dictionary = dg.get("rooms")
	_res_emit(recs, layer)   # R8②・进腿先把在册全数上账
	var a: Vector2i = dg.get("current")
	var before: Array = []
	if _res_tier_on:
		# 🔴 T10 只取「记录数」这一对（在册 R5 那条 `[SMOKE-RESIDUE-RT]` 判据一字不动）・两侧各带换层计数＝窗内被 R6 清过即不适用
		_res_rt_rec[0] = recs.size()
		_res_rt_rec[2] = int(gm.get("_residue_stat")["floor_clear"])
	for r in recs:
		if Vector2i(r["coord"]) == a:   # ①＝⛔ `enter` 非空过滤・与回房后／`_residue_rebuild` 同口径（coord==a 记录全数）
			before.append(Vector2(r["pos"]))
	var other := Vector2i(9999, 9999)
	for k in rooms:
		if Vector2i(k) != a:
			other = Vector2i(k)
			break
	if other == Vector2i(9999, 9999):
		print("[SMOKE-RESIDUE-RT] 房=%d,%d|去房前=%d|回房后=不适用|逐字复原=false|pos漂移=-1" % [int(a.x), int(a.y), before.size()])
		_res_red("R5 本层只有一间房＝回房腿不可判・⛔ 记 PASS")
		return
	gm.call("_enter_room", other, Vector2i.ZERO)
	for _s in 24:
		await get_tree().process_frame
		_res_emit(recs, layer)   # 离场期间的死亡也要上账・⛔ 漏记＝留存等式假红
	gm.call("_enter_room", a, Vector2i.ZERO)
	for _s in 24:
		await get_tree().process_frame
		_res_emit(recs, layer)   # 回房重建＝`路径=即时` 的读数在 R7・这里只补账
	if _res_tier_on:
		_res_rt_rec[1] = recs.size()
		_res_rt_rec[3] = int(gm.get("_residue_stat")["floor_clear"])
	var after: Array = []
	for c in layer.get_children():
		if before.any(func(p): return p.distance_to(Vector2(c.get("position"))) < 0.001): after.append(Vector2(c.get("position")))   # ③＝只数「本房记录」的节点（节点无 coord 标记・⇒按本房记录位对）・⛔ 全收
	var drift := 0
	for p in before:
		var hit := false
		for q in after:
			if Vector2(p).distance_to(Vector2(q)) < 0.001:
				hit = true
				break
		if not hit:
			drift += 1
	var ok: bool = before.size() == after.size() and drift == 0 and Vector2i(dg.get("current")) == a   # ③ 复读 `dungeon.current` 自证＝回房窗末仍站本房・走了＝不可判（⛔ 记 PASS）
	print("[SMOKE-RESIDUE-RT] 房=%d,%d|去房前=%d|回房后=%d|逐字复原=%s|pos漂移=%d" % [
		int(a.x), int(a.y), before.size(), after.size(), str(ok), drift])
	if not ok:
		_res_red("R5 回房复原不合＝去房前=%d 回房后=%d 漂移=%d 房现=%d,%d（V8・少一具／多一具／坐标动了／回房后房号已走都是红）" % [before.size(), after.size(), drift, int(Vector2i(dg.get("current")).x), int(Vector2i(dg.get("current")).y)])


## R6 换层清空＝记录＋节点归零・且下一层首个 R1 行的 `房` 属新层
func _res_floor(gm: Node, layer: Node, recs: Array) -> void:
	var f0 := int(Game.floor_num)
	_res_emit(recs, layer)   # R8②・`next_floor()` 是同步清记录・调用前必须先把在册全数上账
	var n0 := recs.size()
	var c0 := layer.get_child_count()
	gm.call("next_floor")
	var ticks := 0
	while ticks < 600 and int(Game.floor_num) == f0:
		await get_tree().process_frame
		ticks += 1
	for _s in 30:
		await get_tree().process_frame
	var n1 := recs.size()
	var c1 := layer.get_child_count()
	_res_after_floor = n1   # R8③ 与 R6 同一条口径（⛔ 两处各判各的）
	print("[SMOKE-RESIDUE-CLR] 层=%d→%d|换层前在册=%d（节点=%d）|换层后=%d（节点=%d）" % [f0, int(Game.floor_num), n0, c0, n1, c1])
	if int(Game.floor_num) == f0:
		_res_red("R6 next_floor 600 拍内没换层（floor %d）＝该腿未跑・⛔ 记 PASS" % f0)
	elif n1 != 0 or c1 != 0:
		_res_red("R6 换层后在册=%d 节点=%d 须=0（V5・⛔ 靠肉眼看屏幕）" % [n1, c1])
func _shot_one(mid: String, slug: Node, tag: String, t: float, out: String) -> void:
	DirAccess.make_dir_recursive_absolute(out.get_base_dir())
	var img: Image = get_viewport().get_texture().get_image()
	var e := img.save_png(out)
	var spp: Node = slug.get("sprite")   # K1′＝格号与条带格数在函数内自取・⛔ 改两个调用点的签名
	var sff = spp.get("sprite_frames") if spp != null and is_instance_valid(spp) else null
	var nc: int = sff.get_frame_count("die") if sff != null and sff.has_animation("die") else -1
	var frs: int = int(spp.get("frame")) if spp != null and is_instance_valid(spp) else -1
	print("[SMOKE-DIE-SHOT] id=%s|位=%s|帧=%d|条带格数=%d|t=%.3f|absframe=%d|pos=%s|scr=%s|vis=%s|save_err=%s|path=%s|file=%s" % [
		mid, tag, frs, nc, t, Engine.get_frames_drawn(), str(slug.get("global_position")),
		str(get_viewport().get_canvas_transform() * Vector2(slug.get("global_position"))), str(slug.is_visible_in_tree()),
		error_string(e), str(slug.get_path()), out])


# ══ SPR54 Z5・受击圆三闸（碰撞框与世界尺度对齐）・`[SMOKE-HITCIRCLE]`・新立段 ══════════════════
# 立件理由＝SPR54 票面 §四 现读＝validate 的 `radius` 只属 `ATTACK_FIELDS`・**受击圆历轮零在册机检**（那趟 grep 零命中）・
#   而 Z1甲 改的正是「受击框随不随降显」这件事＝改完无闸・主窗裁 Z5＝新臂归编程侧立（实施单 §一.4）
# 🔴 在册计数另立名＝`_HC_DECLARED`・⛔ 与 `_RES_DECLARED`（18）／`_ACT_DECLARED`（31）／`_CELL_DECLARED`（8）混用・⛔ 并入在册九段
# 🔴 只读＝探针自有 Node2D（⛔ 挂 entities＝换房清场灭探针・⛔ 顶在玩家位置上）・`process_mode` DISABLED ∧ `visible=false` ∧ 离场坐标・
#   逐家「建→读→free」全在**同一同步调用栈**内＝零 await＝⛔ 与 die／residue 两链交叉污染・⛔ 吃 rng・⛔ 改全局量
# 🔴 取数＝局部 r／格径／净缩放一律**现读节点**（⛔ 拿 `slug.gd` 的 helper 反推 helper 自己＝自证空转）・helper 只作「生产判定式读到的值」对账面
# 🔴 期望值 9.0 与 0.5625 ＝主窗裁语字面（Z1甲／Z2）・本段是**断言期望**，⛔ 生产取数口（生产口径仍走 assets.gd 单一出处）
const _HC_DECLARED := 6
const _HC_HIT_R_LOCAL := 9.0        # ＝slug.gd `_ready` 在册形状半径（断言期望・⛔ 生产取数）
const _HC_HERO_R := 7.0             # ＝player.gd:255 在册 r7.0（Z2 裁＝不动）・⛔ 生产取数
const _HC_OLD_CONTACT := 14.0       # ＝改前 slug.gd 接触门常量（只用来算「改前隔空家」清单＝披露面・⛔ 判据）
const _HC_EXPECT_RATIO := 0.5625    # ＝32 代比值（Z2 裁语）・现盘 64 代那档 0.2812 并存即红
var _hc_checked := 0
var _hc_failed := 0


## 臂登记＝一条判据跑过即一臂・`bad`>0 ⇒ 该臂红（形制照 `_res_arm`・⛔ 恒真）・红走 `Dev.err`（tag＝"hitcircle"・独立可 grep）
func _hc_arm(label: String, bad: int, detail: String) -> void:
	_hc_checked += 1
	if bad > 0:
		_hc_failed += 1
		Dev.err("hitcircle", "%s＝红（bad=%d）・%s" % [label, bad, detail])


func _hitcircle_leg() -> void:
	var gm: Node = Game.main
	if gm == null or not is_instance_valid(gm) or get_tree() == null:
		Dev.err("hitcircle", "前置不成立＝Game.main／SceneTree 未就绪・整腿未跑・⛔ 记 PASS（checked 停在实数＝⛔ 拿未执行当通过）")
		print("[SMOKE-HITCIRCLE] UNEXECUTED|runtime|done checked=%d declared=%d failed=0" % [_hc_checked, _HC_DECLARED])
		return
	var ids: Array = Data.ENEMIES.keys()
	ids.sort()
	var rng0 := int(Game.rng.state)
	var fx0 := int(Game.fx_rng.state)
	var grp0 := get_tree().get_nodes_in_group("enemies").size()
	var root := Node2D.new()
	root.name = "_HitCircleProbe"
	root.process_mode = Node.PROCESS_MODE_DISABLED
	root.visible = false
	root.position = Vector2(100000, 100000)   # 离场＝探针形状挡不到玩家・也挡不到任何在册判定
	gm.add_child(root)
	var n_r := 0        # ①世界受击半径 ≠ 9.0×cfg 家数
	var n_ratio := 0    # ②直径／视觉高 ≠ 0.5625 家数
	var n_gap := 0      # ③接触门 ≠ 世界 r＋7.0（＝隔空没归零）家数
	var n_wire := 0     # ④接线分工不合（self≠cfg ∨ sprite≠系数 ∨ 净≠cfg×系数）家数
	var n_unmeas := 0   # ⑥真测面不足（格径读不出 ∨ 形状读不出 ∨ sprite 不在）家数
	var ratios := {}
	var coefs := {}
	var oldgap_fams: Array = []
	var gmin := 1.0e18
	var gmax := -1.0e18
	for id in ids:
		var key := String(id)
		var cfg: Dictionary = Data.ENEMIES[key]
		var c := float(cfg.get("scale", 1.0))
		var s := Slug.new()
		root.add_child(s)
		s.setup(key, 0, int(Game.floor_num))
		var sp: AnimatedSprite2D = s.sprite
		var shp: CollisionShape2D = null
		for ch in s.get_children():
			if ch is CollisionShape2D:
				shp = ch as CollisionShape2D
				break
		var cell := 0
		if sp != null and sp.sprite_frames != null and sp.sprite_frames.has_animation("walk") and sp.sprite_frames.get_frame_count("walk") > 0:
			var tx: Texture2D = sp.sprite_frames.get_frame_texture("walk", 0)
			cell = int(tx.get_height()) if tx != null else 0
		var is_circle: bool = shp != null and shp.shape is CircleShape2D
		var local_r := float(shp.shape.radius) if is_circle else 0.0
		var gs := s.global_transform.get_scale()
		var rworld := local_r * gs.x
		var vis := float(sp.get_global_transform().get_scale().y) if sp != null else 0.0
		var vpx := float(cell) * vis   # 视觉高（世界 px）＝Z1甲 前后同值＝「屏上尺寸逐像素不变」那条的尺
		var ratio := (2.0 * rworld) / vpx if vpx > 0.0 else -1.0
		var coef := float(Assets.monster_display_scale(1.0, cell))
		var gate := s.contact_gate()
		var helper_r := s.hit_radius_world()
		var gap := gate - (rworld + _HC_HERO_R)
		var old_gap := _HC_OLD_CONTACT - (rworld + _HC_HERO_R)
		var bad_measi := 0 if (is_circle and cell > 0 and sp != null) else 1
		var bad_r := 0 if (bad_measi == 0 and absf(local_r - _HC_HIT_R_LOCAL) <= 0.0001 and absf(rworld - _HC_HIT_R_LOCAL * c) <= 0.001 and absf(helper_r - rworld) <= 0.0001) else 1
		var bad_ratio := 0 if (bad_measi == 0 and absf(ratio - _HC_EXPECT_RATIO) <= 0.0001) else 1
		var bad_gap := 0 if (bad_measi == 0 and absf(gap) <= 0.0001 and absf(gate - (_HC_HIT_R_LOCAL * c + _HC_HERO_R)) <= 0.0001) else 1
		var bad_wire := 0 if (bad_measi == 0 and absf(gs.x - c) <= 0.001 and absf(float(sp.scale.x) - coef) <= 0.001 and absf(vis - c * coef) <= 0.001) else 1
		n_unmeas += bad_measi
		n_r += bad_r
		n_ratio += bad_ratio
		n_gap += bad_gap
		n_wire += bad_wire
		ratios["%.4f" % ratio] = true
		coefs["%.3f" % coef] = true
		if old_gap > 0.0001:
			oldgap_fams.append("%s(余%.3f)" % [key, old_gap])
		if bad_measi == 0:
			gmin = minf(gmin, gate)
			gmax = maxf(gmax, gate)
		print("[SMOKE-HITCIRCLE] FAM|id=%s|tex=%s|格径=%d|系数=%.3f|cfg=%.3f|self.scale=%.3f|sprite.scale=%.3f|净缩放=%.3f|局部r=%.1f|世界r=%.3f|期望r=%.3f|视觉高px=%.2f|直径/视觉高=%.4f|接触门=%.2f|隔空=%.4f|改前14.0余=%.3f|判=%s" % [
			key, String(cfg.get("tex", key)), cell, coef, c, gs.x, float(sp.scale.x) if sp != null else -1.0, vis,
			local_r, rworld, _HC_HIT_R_LOCAL * c, vpx, ratio, gate, gap, old_gap,
			"绿" if (bad_measi == 0 and bad_r == 0 and bad_ratio == 0 and bad_gap == 0 and bad_wire == 0) else "红"])
		s.free()   # 逐枚即释＝探针体活不过本调用栈＝零物理足迹・⛔ queue_free（要等一拍＝会进别的腿的采样窗）
	var grp1 := get_tree().get_nodes_in_group("enemies").size()
	root.free()
	var rng1 := int(Game.rng.state)
	var fx1 := int(Game.fx_rng.state)
	var n_meas := ids.size() - n_unmeas
	var rk := ""
	for z in ratios.keys():
		rk += ("," if rk != "" else "") + String(z)
	var kk := ""
	for z in coefs.keys():
		kk += ("," if kk != "" else "") + String(z)
	var bad5 := (0 if rng1 == rng0 else 1) + (0 if fx1 == fx0 else 1) + (0 if grp1 == grp0 else 1)
	var og := "无" if oldgap_fams.is_empty() else ", ".join(oldgap_fams)
	var gshow := "[%.2f,%.2f]" % [(0.0 if gmin > 1.0e17 else gmin), (0.0 if gmax < -1.0e17 else gmax)]
	print("[SMOKE-HITCIRCLE] SUM|家=%d・比值档={%s}・系数档={%s}・门幅=%s・隔空枚=%d・世界r不符枚=%d・接线不符枚=%d・真测缺枚=%d・改前14.0正余量家=%d(%s)" % [
		ids.size(), rk, kk, gshow, n_gap, n_r, n_wire, n_unmeas, oldgap_fams.size(), og])
	print("[SMOKE-HITCIRCLE] FOOTPRINT|rng=%d→%d・pre_seed=1（播种前快照＝本值取自 SMOKE_SEED 生效之前・故跨趟⛔ 可比・本门只吃差值 rng1==rng0・据 T058 票 c3acc038）・fx=%d→%d・group(enemies)=%d→%d・探针=自有Node2D・逐枚free・⛔ 挂 entities／⛔ await／⛔ 吃 rng" % [
		rng0, rng1, fx0, fx1, grp0, grp1])
	_hc_arm("①世界受击半径==9.0×cfg（逐家现读形状）", n_r,
		"不符家=%d／%d・尺＝形状局部 r × self 全局缩放（⛔ 拿 helper 顶现读＝helper 读的就是这枚）・⛔ 局部 r 被改数" % [n_r, ids.size()])
	_hc_arm("②直径／视觉高全族==%.4f（Z2 维持 32 代比值）" % _HC_EXPECT_RATIO, n_ratio,
		"不符家=%d・比值档={%s}（改前盘＝0.5625 与 0.2812 并存・64 代减半＝本票头号现读硬伤）・⛔ 新尺度表" % [n_ratio, rk])
	_hc_arm("③门序隔空==0（接触门==世界 r＋玩家 r7.0）", n_gap,
		"不符家=%d・门幅=%s（§H667 补条②＝幅度照记不设上限）・改前 14.0 口径下正余量家=%d（%s）＝本轮该归零的那张清单" % [
			n_gap, gshow, oldgap_fams.size(), og])
	_hc_arm("④接线分工 self==cfg ∧ sprite==系数 ∧ 净==cfg×系数（Z1甲）", n_wire,
		"不符家=%d・系数档={%s}（＝`Assets.monster_display_scale(1.0, 格径)` 单一出处）・⛔ 在两处各乘同一个数" % [n_wire, kk])
	_hc_arm("⑤构造零足迹与离场自证", bad5,
		"rng=%d→%d・fx=%d→%d・group(enemies)=%d→%d（三对须各自全等）・探针未入 entities・逐枚 free" % [
			rng0, rng1, fx0, fx1, grp0, grp1])
	_hc_arm("⑥真测面（覆盖==Data.ENEMIES 全量 ∧ 格径／形状／sprite 可读）", n_unmeas + (1 if ids.is_empty() else 0),
		"读不出家=%d・有效覆盖=%d／data.gd 现读 %d（⛔ 拿「0 红」当「覆盖=0」）・格径=0＝条带读不出＝显形于 FAM 行" % [
			n_unmeas, n_meas, ids.size()])
	var self_ok := Dev.check(_hc_checked == _HC_DECLARED, "hitcircle", "自校验失败: checked(%d) != declared(%d)" % [_hc_checked, _HC_DECLARED])
	print("[SMOKE-HITCIRCLE] done checked=%d declared=%d failed=%d 自校验=%s・口径＝受击圆三闸（世界 r／比值／门序）＋接线分工＋零足迹＋真测面（SPR54 Z5 新立段）・⛔ 并入在册九段" % [
		_hc_checked, _HC_DECLARED, _hc_failed, "绿" if self_ok else "红"])


# ═══════════════════════════════════════════════════════════════════════════
# SPR55・新立段 `[SMOKE-BOSSGRAM]` —— Boss 三相成章（V1–V17・⛔ 并入在册九段）
# 形制照 `[SMOKE-HITCIRCLE]`：自有离场根／process_mode DISABLED／逐只 free／⛔ 吃 rng・
# 纯同步零 await（与 `_res_chain()`／`_die_leg()` 的让位窗天然互斥）・另立 `_BG_DECLARED`・
# 红走 `Dev.err("bossgram", …)`・`done checked= declared= failed= 自校验=`（V18＝本行自校验字段，⛔ 另计臂）
# ═══════════════════════════════════════════════════════════════════════════
const _BG_DECLARED := 18                 # V1–V17＝17 臂 ＋ 补条① core_restore＝1 臂
const _BG_SCRIPTS := {
	"prism_warden": preload("res://scripts/boss.gd"),
	"pyrothalassian": preload("res://scripts/boss2.gd"),
	"third_boss": preload("res://scripts/boss3.gd"),
}
## `enum St` 的整数像＝boss.gd:21 现读（INTRO,ACTIVE,PHASE_2,PHASE_3,DYING,SHIFT_1,SHIFT_2）.
## 探针用整数字面 ⛔ `PrismWarden.St.*`（⛔ 让闸依赖生产枚举名拼写）・错映射由 V11 的 `st` 串抓出.
const _BG_ST := {"INTRO": 0, "ACTIVE": 1, "PHASE_2": 2, "PHASE_3": 3, "DYING": 4, "SHIFT_1": 5, "SHIFT_2": 6}
## 口径 §二 给定主场层（warden 19／pyro 16／third 23）・⛔ 用 `Game.floor_num`
const _BG_HOME_FLOOR := {"prism_warden": 19, "pyrothalassian": 16, "third_boss": 23}
## 口径 V15＝「Boss 房入场横幅含实际 boss_name」・取数口＝`game_main.gd:_actual_boss_name()`（走 `_codex_boss_at_floor`）.
## ⚠ 与上面不同轴：19 是 sovereign 层（(19-4)%16==15），warden 自己的在册层＝11・third＝27.
const _BG_BANNER_FLOOR := {"prism_warden": 11, "pyrothalassian": 19, "third_boss": 27}
const _BG_INTRO_TICKS := 96              # ＝ceil(INTRO_DUR 1.6／FIXED_DT 1/60)・盘上容差 [96,97]（`phase_t += dt` 累加浮点）
const _BG_SHIFT_FRAMES := 54
const _BG_CORE_EXPOSURE := 60            # ＝boss.gd:14 CORE_EXPOSURE_FRAMES（断言期望・⛔ 生产取数）
const _BG_BREAK_THRESHOLD := 3           # ＝boss.gd:15（断言期望）
const _BG_PHASE_CAP := 1600
const _BG_TRANS_CAP := 400
const _BG_BAR_WIDTH := 340.0             # ＝`_boss_box` offset ∓170 蕴含的满宽・V14 显式给定（披露＝探针不覆盖「容器真会排到 340」）
const _BG_SEG_CLASSES := ["dash", "parry_strike", "theme_ring"]
## 🔴 期望值＝口径表逐字誊写（独立来源）・⛔ 从 `Data.*` 反推（反推＝拿实现当基准＝空心绿灯）
const _BG_EXPECT := {
	"prism_warden": {
		"name": "棱镜守望者", "floor": 19, "banner_floor": 11, "parry_id": "w2_mirror_arc",
		"seq": [["w1_bolt", "w1_measure", "w1_rule_pulse"],
			["w2_fan", "w2_mirror_arc", "w2_rule_pulse_a", "w2_rule_pulse_b"],
			["w3_ring", "w3_verdict", "w3_rule_pulse"]],
		"seqn": [3, 4, 3], "interval": [144, 108, 84],
		"decl": ["w1_measure", "w2_mirror_arc", "w3_verdict"],
		"pnames": ["立规", "鉴照", "裁断"],
		"reinforce": [["shield_summon"], ["sniper_defuser"], ["echo_pack"]],
		"p1classes": "dash,direct,theme_ring",
		"newc": "P2:fan,parry_strike,field,P3:ring,combo,rotation",
	},
	"pyrothalassian": {
		"name": "熔潮主宰", "floor": 16, "banner_floor": 19, "parry_id": "p2_scald_arc",
		"seq": [["p1_tide_fan", "p1_surge", "p1_tide_ring"],
			["p2_flame_fan", "p2_scald_arc", "p2_surge", "p2_tide_ring_b", "p2_scald_field"],
			["p3_boil_fan", "p3_boil_combo", "p3_boil_ring"]],
		"seqn": [3, 5, 3], "interval": [150, 114, 84],
		"decl": ["p1_surge", "p2_scald_arc", "p3_boil_combo"],
		"pnames": ["初潮", "熔蚀", "沸海"],
		"reinforce": [["tide"], ["alchemy"], ["hunt"]],
		"p1classes": "dash,fan,theme_ring",
		"newc": "P2:parry_strike,field,P3:combo,rotation",
	},
	"third_boss": {
		"name": "玄渊之主", "floor": 23, "banner_floor": 27, "parry_id": "t2_abyss_arc",
		"seq": [["t1_gaze_bolt", "t1_void_ring", "t1_sink_dash"],
			["t2_dual_fan", "t2_abyss_arc", "t2_abyss_ring", "t2_grip_field", "t2_void_ring_b"],
			["t3_abyss_ring", "t3_edge_combo", "t3_void_ring"]],
		"seqn": [3, 5, 3], "interval": [150, 114, 84],
		"decl": ["t1_sink_dash", "t2_abyss_arc", "t3_edge_combo"],
		"pnames": ["渊息", "渊合", "渊临"],
		"reinforce": [["hunt"], ["echo_pack"], ["sniper_defuser"]],
		"p1classes": "dash,direct,ring",
		"newc": "P2:fan,parry_strike,field,theme_ring,P3:combo,rotation",
	},
}
const _BG_PHASE_KEYS := ["ACTIVE", "PHASE_2", "PHASE_3"]
## V4 独立基准＝`git show HEAD:scripts/data.gd` 的 `WARDEN_PHASE_GRAMMAR` 逐字（改前面貌・无 `phase_name`/`reinforce`）
const _BG_WARDEN_BASE := {
	"shift_frames": 54,
	"declaration_preview_frames": 6,
	"phase_thresholds": {"PHASE_2": 0.66, "PHASE_3": 0.33},
	"phases": {
		"ACTIVE": {"sequence": ["w1_bolt", "w1_measure", "w1_rule_pulse"], "ordinary_interval_frames": 144,
			"declaration": "w1_measure", "space_signature": "open_rule_lines", "state_signature": "white_parry_exposure"},
		"PHASE_2": {"sequence": ["w2_fan", "w2_mirror_arc", "w2_rule_pulse_a", "w2_rule_pulse_b"], "ordinary_interval_frames": 108,
			"declaration": "w2_mirror_arc", "space_signature": "four_rule_lines", "state_signature": "white_parry_exposure"},
		"PHASE_3": {"sequence": ["w3_ring", "w3_verdict", "w3_rule_pulse"], "ordinary_interval_frames": 84,
			"declaration": "w3_verdict", "space_signature": "rotating_broken_ring", "state_signature": "verdict_clear_exposure"},
	},
}
var _bg_checked := 0
var _bg_failed := 0


## 臂登记＝一条判据跑过即一臂・`bad`>0 ⇒ 该臂红（形制照 `_hc_arm`・⛔ 恒真）
func _bg_arm(label: String, bad: int, detail: String) -> void:
	_bg_checked += 1
	if bad > 0:
		_bg_failed += 1
		Dev.err("bossgram", "%s＝红（bad=%d）・%s" % [label, bad, detail])


func _bg_st_name(v: int) -> String:
	for k in _BG_ST:
		if int(_BG_ST[k]) == v:
			return String(k)
	return "?%d" % v


func _bg_st_csv(seq: Array) -> String:
	var parts: Array = []
	for v in seq:
		parts.append(_bg_st_name(int(v)))
	return ",".join(PackedStringArray(parts))


func _bg_join(arr: Array) -> String:
	var parts: Array = []
	for v in arr:
		parts.append(str(v))
	return ",".join(PackedStringArray(parts))


func _bg_class_of(id: String) -> String:
	if not Data.ATTACKS.has(id):
		return "?"
	return String(Data.ATTACKS[id].get("class", ""))


## V5＝ACTIVE 序列 class 的**去重字典序**（三串两两不等才算「起手各异」）・口径字面即字典序
func _bg_p1_classes(g: Dictionary) -> String:
	var seen := {}
	for id in g["phases"]["ACTIVE"]["sequence"]:
		seen[_bg_class_of(String(id))] = true
	var keys: Array = seen.keys()
	keys.sort()
	return _bg_join(keys)


## V3＝逐相「此前各相没出现过的 class」按**首次出现序**・`rotation` 插在该相首条 `rotation_speed_frames>0` 顶层行的位置
func _bg_new_parts(g: Dictionary) -> Array:
	var seen := {}
	for id in g["phases"]["ACTIVE"]["sequence"]:
		seen[_bg_class_of(String(id))] = true
	var rot_seen := false
	var res: Array = []
	for k in 2:
		var seq = g["phases"][_BG_PHASE_KEYS[k + 1]]["sequence"]
		var parts: Array = []
		var has_rot := false
		for id in seq:
			var row: Dictionary = Data.ATTACKS[String(id)]
			var cl: String = String(row.get("class", ""))
			if cl != "" and not seen.has(cl) and not parts.has(cl):
				parts.append(cl)
			if int(row.get("rotation_speed_frames", 0)) > 0:
				has_rot = true
				if not rot_seen and not parts.has("rotation"):
					parts.append("rotation")
		for id in seq:
			seen[_bg_class_of(String(id))] = true
		if has_rot:
			rot_seen = true
		res.append(parts)
	return res


func _bg_new_classes(g: Dictionary) -> String:
	var res := _bg_new_parts(g)
	return "P2:%s,P3:%s" % [_bg_join(res[0]), _bg_join(res[1])]


func _bg_new_empty_count(g: Dictionary) -> int:
	var n := 0
	for parts in _bg_new_parts(g):
		if (parts as Array).is_empty():
			n += 1
	return n


## 仅供「何时注血」选拍用（⛔ 当判据）・判据面＝`pending_phase`／`st`／`action_state`
func _bg_is_special(id: String) -> bool:
	if id == "" or not Data.ATTACKS.has(id):
		return false
	var row: Dictionary = Data.ATTACKS[id]
	var cl: String = String(row.get("class", ""))
	return String(row.get("guard_policy", "auto")) != "auto" or cl in [
		"combo", "theme_ring", "parry_strike", "dash", "sweep", "blast", "field", "echo", "overhead", "break_point"]


func _bg_new_obs() -> Dictionary:
	return {"st_seq": [], "phase_attacks": [[], [], []],
		"shift1_ticks": 0, "shift2_ticks": 0, "shift1_first": 0, "shift2_first": 0,
		"dying_ticks": 0}


## 本 Boss 仍在场的在册弹幕（⛔ 把 `queue_free` 待删的算成「没清空」＝V7 假绿）
func _bg_live_bullets(b: Variant) -> int:
	var n := 0
	for x in get_tree().get_nodes_in_group("enemy_bullets"):
		if is_instance_valid(x) and not x.is_queued_for_deletion() and (x.has_meta("source_node") and x.get_meta("source_node") == b):
			n += 1
	return n


## SHIFT 清场的面＝在册弹幕 ＋ 本 Boss 自建形状（两者都走 `queue_free`）
func _bg_live_payloads(b: Variant) -> int:
	var n := _bg_live_bullets(b)
	for node in (b._warden_authored_payloads as Array):
		if is_instance_valid(node) and not node.is_queued_for_deletion():
			n += 1
	return n


func _bg_tick1(b: Variant, obs: Dictionary) -> void:
	var st0: int = int(b.st)
	if st0 == int(_BG_ST["SHIFT_1"]):
		obs["shift1_ticks"] = int(obs["shift1_ticks"]) + 1
		if int(obs["shift1_first"]) == 0:
			obs["shift1_first"] = int(b.shift_frames_left)
	elif st0 == int(_BG_ST["SHIFT_2"]):
		obs["shift2_ticks"] = int(obs["shift2_ticks"]) + 1
		if int(obs["shift2_first"]) == 0:
			obs["shift2_first"] = int(b.shift_frames_left)
	b._tick(Game.FIXED_DT)
	_bg_sample(b, obs)


func _bg_sample(b: Variant, obs: Dictionary) -> void:
	var stn: int = int(b.st)
	var st_seq: Array = obs["st_seq"]
	if st_seq.is_empty() or int(st_seq[st_seq.size() - 1]) != stn:
		st_seq.append(stn)
	var pk: int = int(b._warden_phase_index)
	var aid: String = String(b.current_attack_id)
	if aid != "" and pk >= 0 and pk <= 2:
		var arr: Array = obs["phase_attacks"][pk]
		if not arr.has(aid):
			arr.append(aid)
	if stn == int(_BG_ST["DYING"]):
		obs["dying_ticks"] = int(obs["dying_ticks"]) + 1


## 拨到目标态（含目标那拍的采样在退出后＝只数「离开前」的拍）・返回实拨拍数
func _bg_walk_to(b: Variant, obs: Dictionary, cap: int, st_target: int) -> int:
	var n := 0
	while n < cap and int(b.st) != st_target:
		_bg_tick1(b, obs)
		n += 1
	return n


func _bg_walk_out_of_shift(b: Variant, obs: Dictionary, cap: int) -> int:
	var n := 0
	while n < cap and (int(b.st) == int(_BG_ST["SHIFT_1"]) or int(b.st) == int(_BG_ST["SHIFT_2"])):
		_bg_tick1(b, obs)
		n += 1
	return n


## 拨到「本相序列每招都真出过」（V10・按 `current_attack_id` 去重）
func _bg_walk_phase(b: Variant, obs: Dictionary, k: int, cap: int) -> int:
	var want: Array = _BG_EXPECT[String(b.codex_id)]["seq"][k]
	var arr: Array = obs["phase_attacks"][k]
	var n := 0
	while n < cap and arr.size() < want.size():
		_bg_tick1(b, obs)
		n += 1
	return n


## ⚠ 构造序＝`new()` → `setup(主场层)` → `add_child`：`_ready` 的自设支（`setup(Game.floor_num)`・
## 探针期 `Game.floor_num`==1 ⇒ FLOOR_THEMES 只有 4..11）不跑，且 `boss_name` 已在 setup 内就位
## ⇒ `_ready` 那两次 emit 用的是真名（V12/V13 依赖此序）
func _bg_hunt_payload(b: Variant, obs: Dictionary, cap: int) -> int:
	var n := 0
	while n < cap and _bg_live_payloads(b) == 0:
		_bg_tick1(b, obs)
		n += 1
	return n


func _bg_make(cid: String, root: Node2D) -> Variant:
	var b: Variant = (_BG_SCRIPTS[cid] as GDScript).new()
	b.setup(int(_BG_HOME_FLOOR[cid]))
	root.add_child(b)
	return b


func _bg_free(b: Variant, root: Node2D) -> void:
	if b != null and is_instance_valid(b):
		root.remove_child(b)
		b.free()


func _bg_new_root(gm: Variant, tag: String) -> Node2D:
	var root := Node2D.new()
	root.name = "_BossGramProbe_" + tag
	root.process_mode = Node.PROCESS_MODE_DISABLED
	root.visible = false
	root.position = Vector2(100000, 100000)
	gm.add_child(root)
	return root


# ── 快照／复位（本腿真造 Boss・真发弹幕・真走 `on_slug_killed` ⇒ 收腿逐项复位）──
func _bg_snapshot(gm: Variant) -> Dictionary:
	var pl = gm.player
	var hud = gm.hud
	return {
		"gm": gm, "player": pl, "hud": hud,
		"rng": int(Game.rng.state), "fx_rng": int(Game.fx_rng.state),
		"kills": int(Game.kills), "score": int(Game.score), "combo": int(Game.combo), "combo_t": float(Game.combo_t),
		"codex": Game.codex.duplicate(true), "floor_num": int(Game.floor_num), "run_mode": String(Game.run_mode),
		"trauma": float(gm._trauma), "ling": (gm._ling_pickups as Array).duplicate(),
		"residue_layer": gm._residue_layer, "echo_hist": (gm.attack_echo_history as Array).duplicate(true),
		"tells": (gm._attack_tells as Dictionary).duplicate(true),
		"entities": Array(gm.entities.get_children()), "telegraphs": Array(gm.telegraphs.get_children()),
		"pl_pos": pl.global_position, "pl_mana": float(pl.mana), "pl_insight": int(pl.insight),
		"pl_wslot": String(pl.weapon_slots[0]), "pl_break": int(pl._break_control_frames_left),
		"pl_slowm": float(pl._boss_slow_mult), "pl_slowt": float(pl._boss_slow_t),
		"pl_knock": pl._knock, "pl_supp": float(pl.relic_suppress_t), "pl_dead": bool(pl.dead),
		"bar_size": hud._boss_bar.size, "box_vis": bool(hud._boss_box.visible),
		"name_text": String(hud._boss_name_label.text), "phase_text": String(hud._boss_phase_label.text),
		"t66": hud._boss_tick66.position, "t33": hud._boss_tick33.position,
		"banner_text": String(hud._banner.text), "banner_a": float(hud._banner.modulate.a),
		"bar_vis": bool(hud._boss_bar.visible),
	}


func _bg_restore(s: Dictionary) -> void:
	var gm: Variant = s["gm"]
	var pl = s["player"]
	Game.rng.state = int(s["rng"])
	Game.fx_rng.state = int(s["fx_rng"])
	Game.kills = int(s["kills"])
	Game.score = int(s["score"])
	Game.combo = int(s["combo"])
	Game.combo_t = float(s["combo_t"])
	Game.codex = (s["codex"] as Dictionary).duplicate(true)
	Game.floor_num = int(s["floor_num"])
	Game.run_mode = String(s["run_mode"])
	gm._trauma = float(s["trauma"])
	gm._residue_layer = s["residue_layer"]
	var lp: Array = gm._ling_pickups
	lp.clear()
	for x in (s["ling"] as Array):
		lp.append(x)
	var eh: Array = gm.attack_echo_history
	eh.clear()
	for x in (s["echo_hist"] as Array):
		eh.append(x)
	var at: Dictionary = gm._attack_tells
	for k in at.keys().duplicate():
		if not (s["tells"] as Dictionary).has(k):
			at.erase(k)
	for k in (s["tells"] as Dictionary):
		at[k] = (s["tells"] as Dictionary)[k]
	for c in gm.entities.get_children():
		if not (s["entities"] as Array).has(c):
			c.free()
	for c in gm.telegraphs.get_children():
		if not (s["telegraphs"] as Array).has(c):
			c.free()
	pl.global_position = s["pl_pos"] as Vector2
	pl.mana = float(s["pl_mana"])
	pl.insight = int(s["pl_insight"])
	pl.weapon_slots[0] = String(s["pl_wslot"])
	pl._break_control_frames_left = int(s["pl_break"])
	pl._boss_slow_mult = float(s["pl_slowm"])
	pl._boss_slow_t = float(s["pl_slowt"])
	pl._knock = s["pl_knock"]
	pl.relic_suppress_t = float(s["pl_supp"])
	pl.dead = bool(s["pl_dead"])
	var hud = s["hud"]
	if hud != null and is_instance_valid(hud):
		hud._boss_box.visible = bool(s["box_vis"])
		hud._boss_bar.size = s["bar_size"] as Vector2
		hud._boss_bar.visible = bool(s["bar_vis"])
		hud._boss_name_label.text = String(s["name_text"])
		hud._boss_phase_label.text = String(s["phase_text"])
		hud._boss_tick66.position = s["t66"] as Vector2
		hud._boss_tick33.position = s["t33"] as Vector2
		hud._banner.text = String(s["banner_text"])
		hud._banner.modulate.a = float(s["banner_a"])
		var tw = hud.get("_banner_tw")
		if tw != null and tw is Tween:
			tw.kill()
		hud.set("_banner_tw", null)


## 一条腿＝一个根＋一只 Boss・跑完立即 free（V6–V17 分三路・⛔ 复用实例免得状态串）
func _bg_drive_w1(cid: String, ctx: Dictionary) -> Dictionary:
	var gm: Variant = ctx["gm"]
	var root := _bg_new_root(gm, "W1_" + cid)
	var obs := _bg_new_obs()
	var out := {"root": root, "obs": obs, "cid": cid}
	var emits: Array = ctx["emits"]
	# ⚠ 基线枚必须在 `_bg_make` **之前**取：`_ready` 当场（`add_child` 那一下）就发 k=0 那次 emit・
	#   晚取一步就把 k=0 算进基线 ⇒ V6「入场 emit 数」恒 0・V12 切片恒少一条（d1 腿实测踩到）
	var e0 := emits.size()
	out["e0"] = e0
	var b: Variant = _bg_make(cid, root)
	out["b"] = b
	var maxhp: float = float(b.max_hp)
	out["maxhp"] = maxhp
	# V13／V12・k=0：`_ready` 当场（⛔ 任何 `_tick` 之前）就该有 1 次 emit・名＝真名
	out["name_at_ready"] = String(ctx["name_label"].text)
	out["phase_at_ready"] = String(ctx["phase_label"].text)
	out["emits_at_spawn"] = emits.size() - e0
	out["intro_ticks"] = _bg_walk_to(b, obs, 200, int(_BG_ST["ACTIVE"]))
	out["st_at_active"] = int(b.st)
	out["phase_t_at_active"] = float(b.phase_t)
	_bg_walk_phase(b, obs, 0, _BG_PHASE_CAP)
	# 清场前提＝本 Boss 确有在册 payload（⛔ 拿「0→0」当「清空成功」＝空心绿灯）
	out["hunt1"] = _bg_hunt_payload(b, obs, 600)
	out["payload_before_shift1"] = _bg_live_payloads(b)
	# V8：ACTIVE 内一次打到 ≤0.33 ⇒ 钳到 0.33max＋1・且落 SHIFT_1（⛔ 直进 PHASE_3）
	b.take_damage(maxhp - 0.33 * maxhp + 5.0, Vector2.RIGHT, false)
	out["hp_after_clamp"] = float(b.hp)
	out["clamp_expect"] = 0.33 * maxhp + 1.0
	_bg_tick1(b, obs)   # 换相闸在 `_tick_warden` 尾部・注血当拍 `st` 还是 ACTIVE
	out["st_at_clamp"] = int(b.st)
	# ⚠ 拍数读在 `_bg_walk_out_of_shift` **之后**：换相那拍 `st0` 还是 ACTIVE（不进计数）・SHIFT 的 54 拍
	#   全在拨出循环里数 ⇒ 早读一步恒 0（d1 腿实测踩到）
	out["n_out_shift1"] = _bg_walk_out_of_shift(b, obs, _BG_TRANS_CAP)
	out["shift1_ticks"] = int(obs["shift1_ticks"])
	out["shift1_first"] = int(obs["shift1_first"])
	out["st_after_shift1"] = int(b.st)
	out["payload_after_shift1"] = _bg_live_payloads(b)
	out["reinforce1"] = int((b._reinforce_fired as Array)[1])
	_bg_walk_phase(b, obs, 1, _BG_PHASE_CAP)
	out["hunt2"] = _bg_hunt_payload(b, obs, 600)
	out["payload_before_shift2"] = _bg_live_payloads(b)
	b.take_damage(float(b.hp) - 0.33 * maxhp + 5.0, Vector2.RIGHT, false)
	_bg_tick1(b, obs)
	out["st_at_shift2"] = int(b.st)
	out["n_out_shift2"] = _bg_walk_out_of_shift(b, obs, _BG_TRANS_CAP)
	out["shift2_ticks"] = int(obs["shift2_ticks"])
	out["shift2_first"] = int(obs["shift2_first"])
	out["st_after_shift2"] = int(b.st)
	out["payload_after_shift2"] = _bg_live_payloads(b)
	out["reinforce2"] = int((b._reinforce_fired as Array)[2])
	_bg_walk_phase(b, obs, 2, _BG_PHASE_CAP)
	out["reinforce0"] = int((b._reinforce_fired as Array)[0])
	out["e1"] = emits.size()
	# V16 重复进相 ⛔ 再发＝直接敲同一道闸（⛔ 走 `_enter_phase(1)`：那会多发一次 `boss_phase_changed`
	# 污染上面的 emit 切片・并把 Boss 从 PHASE_3 拽回 SHIFT・使下面的 V17③「PHASE_3 击毙」前提失真）
	out["e1"] = emits.size()
	b._call_reinforcement(1)
	out["reinforce_re"] = int((b._reinforce_fired as Array)[1])
	out["reinforced"] = (b._reinforced as Array).duplicate()
	# V17③：PHASE_3 击毙 ⇒ DYING＋碎裂 6 枚（`_die` 往 `get_parent()`＝本根挂 6 个 Sprite2D）
	var kids0 := root.get_child_count()
	b.take_damage(float(b.hp), Vector2.RIGHT, false)
	out["die_shards"] = root.get_child_count() - kids0
	out["st_after_die"] = int(b.st)
	out["dead_after_die"] = bool(b.dead)
	out["hp_after_die"] = float(b.hp)
	var hp_d: float = float(b.hp)
	b.take_damage(10.0, Vector2.RIGHT, false)
	out["dying_immunity"] = (float(b.hp) == hp_d)
	out["dy"] = float(b.DYING_DUR)
	return out


func _bg_intro_immunity(b: Variant, maxhp: float) -> bool:
	var h0: float = float(b.hp)
	b.take_damage(maxhp, Vector2.RIGHT, false)
	return float(b.hp) == h0


## V9（特殊招路径）＋V17①②＋补条①（受击闪回基值）
func _bg_drive_w2(cid: String, ctx: Dictionary) -> Dictionary:
	var gm: Variant = ctx["gm"]
	var root := _bg_new_root(gm, "W2_" + cid)
	var obs := _bg_new_obs()
	var out := {"root": root, "obs": obs, "cid": cid}
	var b: Variant = _bg_make(cid, root)
	out["b"] = b
	var maxhp: float = float(b.max_hp)
	out["hp_intro_immunity"] = _bg_intro_immunity(b, maxhp)
	out["st_is_intro"] = (int(b.st) == int(_BG_ST["INTRO"]))
	out["intro_ticks"] = _bg_walk_to(b, obs, 200, int(_BG_ST["ACTIVE"]))
	# 三只声明招皆 `dash`（＝special）⇒ `_enter_phase(0)` 当拍即 WINDUP・此拍注血走 pending 路径
	b.take_damage(float(b.hp) - 0.66 * maxhp + 1.0, Vector2.RIGHT, false)
	out["decl_is_special"] = _bg_is_special(String(b.current_attack_id))
	out["action_at_hit"] = String(b.action_state)
	_bg_tick1(b, obs)
	out["pending"] = int(b.pending_phase)
	out["st_at_pending"] = int(b.st)
	# 特殊招不被截断 ⇒ 招走完 RECOVERY 才换相
	var n := 0
	while n < _BG_TRANS_CAP and int(b.st) == int(_BG_ST["ACTIVE"]):
		_bg_tick1(b, obs)
		n += 1
	out["ticks_to_shift"] = n
	out["st_after_pending"] = int(b.st)
	out["action_after_pending"] = String(b.action_state)
	out["core_flash"] = b.core.modulate
	b.take_damage(1.0, Vector2.RIGHT, false)
	out["core_flash_white"] = (b.core.modulate == Color(2.0, 1.6, 1.6))
	var cbase: Color = b.call("_core_base")
	out["core_base"] = cbase
	# 基值的**单一出处**＝当相 tint（⛔ 写死色・⛔ 改 `_phase_tints`）⇒ 连相索引一起量下来供 CORE 臂对账
	out["phase_index"] = int(b._warden_phase_index)
	out["phase_tint"] = (b._phase_tints[int(b._warden_phase_index)] as Color)
	# 闪白 0.1s＝6 拍 ⇒ 走 8 拍必过闪回点・量的是「临时色→基值」真过渡（⛔ 只量基值＝空心绿灯）
	for i in 8:
		_bg_tick1(b, obs)
	out["core_restore_hit"] = (b.core.modulate == cbase)
	# V17②：SHIFT 中打到 hp≤0 ⇒ 照旧 `_die()`（⛔ 新加 SHIFT 无敌）
	out["st_in_shift"] = (int(b.st) == int(_BG_ST["SHIFT_1"]) or int(b.st) == int(_BG_ST["SHIFT_2"]))
	b.take_damage(float(b.hp), Vector2.RIGHT, false)
	out["st_die_in_shift"] = int(b.st)
	out["dead_die_in_shift"] = bool(b.dead)
	return out


## V9（非特殊招路径）＋V17④⑤＋补条①（露核结束回基值）
func _bg_drive_w3(cid: String, ctx: Dictionary) -> Dictionary:
	var gm: Variant = ctx["gm"]
	var root := _bg_new_root(gm, "W3_" + cid)
	var obs := _bg_new_obs()
	var out := {"root": root, "obs": obs, "cid": cid}
	var b: Variant = _bg_make(cid, root)
	out["b"] = b
	var maxhp: float = float(b.max_hp)
	out["intro_ticks"] = _bg_walk_to(b, obs, 200, int(_BG_ST["ACTIVE"]))
	# 等一条**非特殊**顶层招进入 WINDUP／ACTIVE，再跨 66 ⇒ 立刻截到 RECOVERY・同拍换相
	var n := 0
	while n < _BG_PHASE_CAP:
		var ast: String = String(b.action_state)
		if (ast == "WINDUP" or ast == "ACTIVE") and not _bg_is_special(String(b.current_attack_id)):
			break
		_bg_tick1(b, obs)
		n += 1
	out["found_non_special"] = (n < _BG_PHASE_CAP)
	out["non_special_id"] = String(b.current_attack_id)
	out["non_special_action"] = String(b.action_state)
	b.take_damage(float(b.hp) - 0.66 * maxhp + 1.0, Vector2.RIGHT, false)
	_bg_tick1(b, obs)
	out["pending_ns"] = int(b.pending_phase)
	out["st_ns"] = int(b.st)
	out["action_ns"] = String(b.action_state)
	_bg_walk_out_of_shift(b, obs, _BG_TRANS_CAP)
	out["shift_ticks"] = int(obs["shift1_ticks"]) + int(obs["shift2_ticks"])
	# V17④：盾反罚 ⇒ 露核 60 拍（三只同・⛔ 只有守望者吃）
	var m := 0
	while m < 400 and (bool(b._warden_in_combo) or String(b.action_state) == "WINDUP"):
		_bg_tick1(b, obs)
		m += 1
	out["combo_free"] = (not bool(b._warden_in_combo))
	b.apply_parry_punish(String(_BG_EXPECT[cid]["parry_id"]))
	out["exposure_after_parry"] = int(b._core_exposure_frames_left)
	out["core_exposure_tint"] = (b.core.modulate == Color(1.2, 1.8, 2.2))
	var cbase: Color = b.call("_core_base")
	out["core_base"] = cbase
	out["phase_index"] = int(b._warden_phase_index)
	out["phase_tint"] = (b._phase_tints[int(b._warden_phase_index)] as Color)
	# 补条①：露核窗内＝临时色（`_tick` 每拍重打・boss.gd:176-177）・结束后回基值（⛔ 掉回中性）
	# ⚠ 分两段量（窗内 10 拍取样＋余拍走到归零）：只量「结束后＝基值」会与「从没打过临时色」同读数＝空心绿灯
	for i in 10:
		_bg_tick1(b, obs)
	out["core_in_exposure"] = (b.core.modulate == Color(1.2, 1.8, 2.2))
	for i in (_BG_CORE_EXPOSURE + 2 - 10):
		_bg_tick1(b, obs)
	out["core_after_exposure"] = b.core.modulate
	out["core_restore_exposure"] = (b.core.modulate == cbase)
	# V17⑤：破防计数 BREAK_THRESHOLD=3 ⇒ 露核（`player.can_break()` 需 `_break_control_frames_left`>0）
	# ⚠ 必须逐拍记（⛔ 只记末值差）：`_enter_core_exposure` 当场把 `_effective_break_count` 归零
	#   （boss.gd:845・HEAD 既有语义・⛔ 本单未动）⇒ 末值差恒 0・拿它当「计数没涨」＝假红（d1 腿实测踩到）。
	#   正读＝逐拍计数 [1,2,0] ＋ 逐拍露核 [0,0,60]：证明「满 3 才露核」且前两拍不露
	var pl = gm.player
	pl._break_control_frames_left = 30
	var br_seen: Array = []
	var ex_seen: Array = []
	for i in _BG_BREAK_THRESHOLD:
		b.take_damage(1.0, Vector2.RIGHT, false)
		br_seen.append(int(b._effective_break_count))
		ex_seen.append(int(b._core_exposure_frames_left))
	pl._break_control_frames_left = 0
	out["break_seen"] = br_seen
	out["exposure_seen"] = ex_seen
	out["exposure_after_break"] = int(b._core_exposure_frames_left)
	return out


func _bg_static_arms() -> void:
	var ids: Array = Data.BOSS_PHASE_GRAMMARS.keys()
	ids.sort()
	# ── V1 三套语法在册 ──
	var bad1 := 0
	var d1 := ""
	for cid in ids:
		if not _BG_EXPECT.has(cid):
			bad1 += 1
			d1 += "未在册 id=%s; " % cid
			continue
		var e: Dictionary = _BG_EXPECT[cid]
		var g: Dictionary = Data.BOSS_PHASE_GRAMMARS[cid]
		if int(g.get("shift_frames", -1)) != _BG_SHIFT_FRAMES:
			bad1 += 1
			d1 += "%s shift=%d; " % [cid, int(g.get("shift_frames", -1))]
		var thr: Dictionary = g.get("phase_thresholds", {})
		if not is_equal_approx(float(thr.get("PHASE_2", 0.0)), 0.66) or not is_equal_approx(float(thr.get("PHASE_3", 0.0)), 0.33):
			bad1 += 1
			d1 += "%s thr; " % cid
		for k in 3:
			var pk: String = String(_BG_PHASE_KEYS[k])
			if not g["phases"].has(pk):
				bad1 += 1
				d1 += "%s 缺相 %s; " % [cid, pk]
				continue
			var ph: Dictionary = g["phases"][pk]
			var seq: Array = ph.get("sequence", [])
			if seq.size() != int((e["seqn"] as Array)[k]) or int(ph.get("ordinary_interval_frames", -1)) != int((e["interval"] as Array)[k]) \
					or String(ph.get("declaration", "")) != String((e["decl"] as Array)[k]) \
					or _bg_join(ph.get("reinforce", [])) != _bg_join(e["reinforce"][k]) \
					or String(ph.get("phase_name", "")) != String((e["pnames"] as Array)[k]):
				bad1 += 1
				d1 += "%s/%s 面不符 seq=%d iv=%d decl=%s rf=%s pn=%s; " % [cid, pk, seq.size(),
					int(ph.get("ordinary_interval_frames", -1)), String(ph.get("declaration", "")),
					_bg_join(ph.get("reinforce", [])), String(ph.get("phase_name", ""))]
		print("BOSS|id=%s|seq=%s|interval=%s|decl=%s|shift=%d|thr=0.66/0.33|reinforce=%s|pnames=%s" % [
			cid, _bg_join([( (Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["ACTIVE"]["sequence"]) as Array).size(),
				(Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_2"]["sequence"] as Array).size(),
				(Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_3"]["sequence"] as Array).size()]),
			_bg_join([(Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["ACTIVE"]).get("ordinary_interval_frames", -1),
				(Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_2"]).get("ordinary_interval_frames", -1),
				(Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_3"]).get("ordinary_interval_frames", -1)]),
			_bg_join([Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["ACTIVE"].get("declaration", ""),
				Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_2"].get("declaration", ""),
				Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_3"].get("declaration", "")]),
			int(Data.BOSS_PHASE_GRAMMARS[cid].get("shift_frames", -1)),
			_bg_join([Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["ACTIVE"].get("reinforce", []),
				Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_2"].get("reinforce", []),
				Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_3"].get("reinforce", [])]),
			_bg_join([Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["ACTIVE"].get("phase_name", ""),
				Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_2"].get("phase_name", ""),
				Data.BOSS_PHASE_GRAMMARS[cid]["phases"]["PHASE_3"].get("phase_name", "")])])
	_bg_arm("V1 三套语法在册", bad1, d1)
	# ── V2 招式闭包 ──
	var bad2 := 0
	var d2 := ""
	for cid in ids:
		var g2: Dictionary = Data.BOSS_PHASE_GRAMMARS[cid]
		for pk in _BG_PHASE_KEYS:
			var ph2: Dictionary = g2["phases"][pk]
			var refs: Array = (ph2["sequence"] as Array).duplicate()
			refs.append(String(ph2.get("declaration", "")))
			for id in refs:
				if not Data.ATTACKS.has(String(id)) or not ATTACK_IDS.has(String(id)):
					bad2 += 1
					d2 += "%s/%s 引用越界 %s; " % [cid, pk, String(id)]
			for id in ph2["sequence"]:
				var row: Dictionary = Data.ATTACKS.get(String(id), {})
				if String(row.get("class", "")) != "combo":
					continue
				var segs = row.get("segments", null)
				if segs == null or (segs as Array).size() != 3:
					bad2 += 1
					d2 += "%s 段数≠3; " % String(id)
					continue
				var sum := 0.0
				for sd0 in (segs as Array):
					var sd: Dictionary = sd0
					var cl: String = String(sd.get("class", ""))
					if not _BG_SEG_CLASSES.has(cl):
						bad2 += 1
						d2 += "%s 段 class=%s; " % [String(id), cl]
					if sd.has("gap_deg") or sd.has("rotation_speed_frames"):
						bad2 += 1
						d2 += "%s 段带禁选字段; " % String(id)
					sum += float(sd.get("damage", 0.0))
				if not is_equal_approx(sum, float(row.get("damage", 0.0))):
					bad2 += 1
					d2 += "%s 段和%.1f≠本体%.1f; " % [String(id), sum, float(row.get("damage", 0.0))]
	var n_zero := 0
	for id in Data.ATTACKS:
		var r3: Dictionary = Data.ATTACKS[id]
		if String(r3.get("guard_policy", "auto")) != "auto" and int(r3.get("tell_frames", 0)) < 21:
			bad2 += 1
			d2 += "%s guard≠auto 且 tell=%d<21; " % [String(id), int(r3.get("tell_frames", 0))]
		if r3.has("theme_pulse"):
			if typeof(r3.get("theme_pulse")) != TYPE_BOOL or String(r3.get("class", "")) != "field":
				bad2 += 1
				d2 += "%s theme_pulse 非法; " % String(id)
		if String(r3.get("class", "")) == "field" and float(r3.get("damage", 1.0)) == 0.0:
			n_zero += 1
			if not ATTACK_ZERO_DAMAGE_IDS.has(String(id)):
				bad2 += 1
				d2 += "%s 0 伤未入白名单; " % String(id)
	if not ATTACK_ZERO_DAMAGE_IDS.has("t2_grip_field"):
		bad2 += 1
		d2 += "白名单缺 t2_grip_field; "
	_bg_arm("V2 招式闭包", bad2, "%s・零伤 field 行=%d・顶层行数=%d" % [d2, n_zero, Data.ATTACKS.size()])
	# ── V3 真质变 ──
	var bad3 := 0
	var d3 := ""
	for cid in ids:
		var got := _bg_new_classes(Data.BOSS_PHASE_GRAMMARS[cid])
		var want: String = String(_BG_EXPECT[cid]["newc"])
		print("BOSS|id=%s|newc=%s" % [cid, got])
		if int(_bg_new_empty_count(Data.BOSS_PHASE_GRAMMARS[cid])) > 0:
			bad3 += 1
			d3 += "%s 某相新集合为空; " % cid
		if got != want:
			bad3 += 1
			d3 += "%s newc=%s ≠ %s; " % [cid, got, want]
	_bg_arm("V3 真质变（逐只 P2/P3 新 class 非空）", bad3, d3)
	# ── V4 守望者零回归（只许增 `phase_name`/`reinforce`）──
	var bad4 := 0
	var d4 := ""
	if not _bg_deep_eq(_bg_strip_added(Data.WARDEN_PHASE_GRAMMAR), _BG_WARDEN_BASE):
		bad4 += 1
		d4 = "剥掉新增键后与 HEAD 基准逐字不等"
	for pk in _BG_PHASE_KEYS:
		if String(Data.WARDEN_PHASE_GRAMMAR["phases"][pk].get("phase_name", "")) != String((_BG_EXPECT["prism_warden"]["pnames"] as Array)[_BG_PHASE_KEYS.find(pk)]):
			bad4 += 1
			d4 += "warden %s phase_name 漂移; " % pk
	_bg_arm("V4 守望者零回归", bad4, d4)
	# ── V5 一阶起手各异 ──
	var bad5 := 0
	var d5 := ""
	var p1s: Array = []
	for cid in ids:
		var got := _bg_p1_classes(Data.BOSS_PHASE_GRAMMARS[cid])
		p1s.append(got)
		print("BOSS|id=%s|p1classes=%s" % [cid, got])
		if got != String(_BG_EXPECT[cid]["p1classes"]):
			bad5 += 1
			d5 += "%s p1=%s ≠ %s; " % [cid, got, String(_BG_EXPECT[cid]["p1classes"])]
	if bad5 == 0 and (String(p1s[0]) == String(p1s[1]) or String(p1s[0]) == String(p1s[2]) or String(p1s[1]) == String(p1s[2])):
		bad5 += 1
		d5 += "三集合有两两相等"
	_bg_arm("V5 一阶起手各异", bad5, d5)


func _bg_deep_eq(a, b) -> bool:
	var ta := typeof(a)
	var tb := typeof(b)
	var num_a := (ta == TYPE_INT or ta == TYPE_FLOAT)
	var num_b := (tb == TYPE_INT or tb == TYPE_FLOAT)
	if num_a and num_b:
		return float(a) == float(b)
	if ta != tb:
		return false
	if ta == TYPE_DICTIONARY:
		if a.size() != b.size():
			return false
		for k in a:
			if not b.has(k) or not _bg_deep_eq(a[k], b[k]):
				return false
		return true
	if ta == TYPE_ARRAY:
		if a.size() != b.size():
			return false
		for i in a.size():
			if not _bg_deep_eq(a[i], b[i]):
				return false
		return true
	return a == b


func _bg_strip_added(g: Dictionary) -> Dictionary:
	var out := {}
	for k in g:
		if k != "phases":
			out[k] = g[k]
			continue
		var ph := {}
		for pk in g["phases"]:
			var dd := {}
			for f in (g["phases"][pk] as Dictionary):
				if f != "phase_name" and f != "reinforce":
					dd[f] = (g["phases"][pk] as Dictionary)[f]
			ph[pk] = dd
		out[k] = ph
	return out


## 动态面单只评估＝V6–V12／V16／V17／补条① 的红计数与细节（一次算清・CHAIN 行与臂登记共用同一份）・⛔ 两处口径不一
func _bg_eval_cid(cid: String, r: Dictionary, ctx: Dictionary) -> Dictionary:
	var e: Dictionary = _BG_EXPECT[cid]
	var w1: Dictionary = r["w1"]
	var w2: Dictionary = r["w2"]
	var w3: Dictionary = r["w3"]
	var obs: Dictionary = w1["obs"]
	var st_seq: Array = obs["st_seq"]
	var emits: Array = ctx["emits"]
	var bad := {"V6": 0, "V7": 0, "V8": 0, "V9": 0, "V10": 0, "V11": 0, "V12": 0, "V13": 0, "V16": 0, "V17": 0, "CORE": 0}
	var det := {"V6": "", "V7": "", "V8": "", "V9": "", "V10": "", "V11": "", "V12": "", "V13": "", "V16": "", "V17": "", "CORE": ""}
	# ── V6 起始相位：INTRO 走满才 ACTIVE・phase_t 起算・k=0 不迟于入场 ──
	var it: int = int(w1["intro_ticks"])
	if it < _BG_INTRO_TICKS or it > _BG_INTRO_TICKS + 1:
		bad["V6"] += 1
		det["V6"] += "intro=%d∉[%d,%d]; " % [it, _BG_INTRO_TICKS, _BG_INTRO_TICKS + 1]
	if int(w1["st_at_active"]) != int(_BG_ST["ACTIVE"]):
		bad["V6"] += 1
		det["V6"] += "未落 ACTIVE; "
	if not is_equal_approx(float(w1["phase_t_at_active"]), 0.0):
		bad["V6"] += 1
		det["V6"] += "phase_t=%.4f 未起算; " % float(w1["phase_t_at_active"])
	if int(w1["emits_at_spawn"]) != 1:
		bad["V6"] += 1
		det["V6"] += "入场 emit 数=%d≠1; " % int(w1["emits_at_spawn"])
	# ── V7 SHIFT 走满 54 拍・清场・落 PHASE_2／PHASE_3 ──
	if int(w1["shift1_ticks"]) != _BG_SHIFT_FRAMES or int(w1["shift2_ticks"]) != _BG_SHIFT_FRAMES:
		bad["V7"] += 1
		det["V7"] += "shift=%d/%d≠%d; " % [int(w1["shift1_ticks"]), int(w1["shift2_ticks"]), _BG_SHIFT_FRAMES]
	if int(w1["shift1_first"]) != _BG_SHIFT_FRAMES or int(w1["shift2_first"]) != _BG_SHIFT_FRAMES:
		bad["V7"] += 1
		det["V7"] += "shift 首拍读数=%d/%d≠%d; " % [int(w1["shift1_first"]), int(w1["shift2_first"]), _BG_SHIFT_FRAMES]
	if int(w1["payload_after_shift1"]) != 0 or int(w1["payload_after_shift2"]) != 0:
		bad["V7"] += 1
		det["V7"] += "清场后=%d/%d≠0; " % [int(w1["payload_after_shift1"]), int(w1["payload_after_shift2"])]
	if int(w1["payload_before_shift1"]) == 0 or int(w1["payload_before_shift2"]) == 0:
		bad["V7"] += 1
		det["V7"] += "清场前 payload=%d/%d＝空测量; " % [int(w1["payload_before_shift1"]), int(w1["payload_before_shift2"])]
	if int(w1["st_after_shift1"]) != int(_BG_ST["PHASE_2"]) or int(w1["st_after_shift2"]) != int(_BG_ST["PHASE_3"]):
		bad["V7"] += 1
		det["V7"] += "落相=%s/%s; " % [_bg_st_name(int(w1["st_after_shift1"])), _bg_st_name(int(w1["st_after_shift2"]))]
	# ── V8 跨相钳制＝0.33max＋1・且落 SHIFT_1（⛔ 直进 PHASE_3）──
	if not is_equal_approx(float(w1["hp_after_clamp"]), float(w1["clamp_expect"])):
		bad["V8"] += 1
		det["V8"] += "hp=%.4f≠%.4f; " % [float(w1["hp_after_clamp"]), float(w1["clamp_expect"])]
	if int(w1["st_at_clamp"]) != int(_BG_ST["SHIFT_1"]):
		bad["V8"] += 1
		det["V8"] += "钳制后落 %s（⛔ SHIFT_1）; " % _bg_st_name(int(w1["st_at_clamp"]))
	# ── V9 阈值等收尾：特殊招走完 RECOVERY 才换相・非特殊招同拍截断换相 ──
	if not bool(w2["decl_is_special"]) or not bool(w2["action_at_hit"] in ["WINDUP", "ACTIVE"]):
		bad["V9"] += 1
		det["V9"] += "W2 注血拍不是特殊招 WINDUP/ACTIVE（action=%s）; " % String(w2["action_at_hit"])
	if int(w2["pending"]) != 1 or int(w2["st_at_pending"]) != int(_BG_ST["ACTIVE"]):
		bad["V9"] += 1
		det["V9"] += "特殊招 pending=%d st=%s; " % [int(w2["pending"]), _bg_st_name(int(w2["st_at_pending"]))]
	if int(w2["st_after_pending"]) != int(_BG_ST["SHIFT_1"]) or String(w2["action_after_pending"]) != "IDLE":
		bad["V9"] += 1
		det["V9"] += "特殊招收尾后 st=%s action=%s; " % [_bg_st_name(int(w2["st_after_pending"])), String(w2["action_after_pending"])]
	if not bool(w3["found_non_special"]):
		bad["V9"] += 1
		det["V9"] += "W3 未等到非特殊招（cap 内）; "
	elif int(w3["pending_ns"]) != -1 or int(w3["st_ns"]) != int(_BG_ST["SHIFT_1"]):
		bad["V9"] += 1
		det["V9"] += "非特殊招 %s 未同拍换相（pending=%d st=%s）; " % [
			String(w3["non_special_id"]), int(w3["pending_ns"]), _bg_st_name(int(w3["st_ns"]))]
	# ── V10 逐相招式真出（三只・按 `current_attack_id` 去重）──
	for k in 3:
		var want: Array = e["seq"][k]
		var got: Array = (obs["phase_attacks"] as Array)[k]
		for id in want:
			if not got.has(String(id)):
				bad["V10"] += 1
				det["V10"] += "%s 相%d 缺 %s; " % [cid, k, String(id)]
	var a0: Array = (obs["phase_attacks"] as Array)[0]
	if a0.is_empty():
		bad["V10"] += 1
		det["V10"] += "一相无招; "
	elif String(a0[0]) != String((e["decl"] as Array)[0]):
		bad["V10"] += 1
		det["V10"] += "起手=%s 非声明招 %s; " % [String(a0[0]), String((e["decl"] as Array)[0])]
	# ── V11 三只同一台机（`st` 串按序含五态）・源码分岔计数在 `_bg_readout_arms` 全局并入 ──
	var order := ["ACTIVE", "SHIFT_1", "PHASE_2", "SHIFT_2", "PHASE_3"]
	var at := 0
	for lab in order:
		var hit := -1
		for i in range(at, st_seq.size()):
			if _bg_st_name(int(st_seq[i])) == lab:
				hit = i
				break
		if hit < 0:
			bad["V11"] += 1
			det["V11"] += "缺 %s; " % lab
		else:
			at = hit + 1
	# ── V12 相位信号＝每场恰 3 次・k=0/1/2・名与相名逐字 ──
	var slice: Array = emits.slice(int(w1["e0"]), int(w1["e1"]))
	if slice.size() != 3:
		bad["V12"] += 1
		det["V12"] += "emit=%d≠3; " % slice.size()
	for i in mini(3, slice.size()):
		var rec: Array = slice[i]
		if String(rec[0]) != String(e["name"]) or int(rec[1]) != i or String(rec[2]) != String((e["pnames"] as Array)[i]):
			bad["V12"] += 1
			det["V12"] += "第%d 条=%s/%d/%s; " % [i, String(rec[0]), int(rec[1]), String(rec[2])]
	# ── V13 血条名（入场当场＝真名・相位标签同步・⛔ 上一场残留）──
	if String(w1["name_at_ready"]) != String(e["name"]):
		bad["V13"] += 1
		det["V13"] += "名标签=%s≠%s; " % [String(w1["name_at_ready"]), String(e["name"])]
	if String(w1["phase_at_ready"]) != "第一相・%s" % String((e["pnames"] as Array)[0]):
		bad["V13"] += 1
		det["V13"] += "相标签=%s; " % String(w1["phase_at_ready"])
	# ── V16 增援吃阶段・每相恰一次・同相再敲 ⛔ 再发 ──
	var rf: Array = [w1["reinforce0"], w1["reinforce1"], w1["reinforce2"]]
	for k in 3:
		if int(rf[k]) != 1:
			bad["V16"] += 1
			det["V16"] += "fired[%d]=%d≠1; " % [k, int(rf[k])]
		if not bool((w1["reinforced"] as Array)[k]):
			bad["V16"] += 1
			det["V16"] += "_reinforced[%d] 未翻; " % k
		for sid in (e["reinforce"] as Array)[k]:
			if not Data.SQUADS.has(String(sid)):
				bad["V16"] += 1
				det["V16"] += "编队 %s 不在册; " % String(sid)
			elif int(Data.SQUADS[String(sid)].get("min_floor", 3)) > int(e["floor"]):
				bad["V16"] += 1
				det["V16"] += "编队 %s min_floor>%d; " % [String(sid), int(e["floor"])]
	if int(w1["reinforce_re"]) != 1:
		bad["V16"] += 1
		det["V16"] += "同相重敲后 fired=%d（⛔ 再发）; " % int(w1["reinforce_re"])
	# ── V17 边界态五件 ──
	if not bool(w2["hp_intro_immunity"]) or not bool(w2["st_is_intro"]):
		bad["V17"] += 1
		det["V17"] += "①INTRO 免伤; "
	if not bool(w2["st_in_shift"]) or int(w2["st_die_in_shift"]) != int(_BG_ST["DYING"]) or not bool(w2["dead_die_in_shift"]):
		bad["V17"] += 1
		det["V17"] += "②SHIFT 中可击毙; "
	if int(w1["st_after_die"]) != int(_BG_ST["DYING"]) or int(w1["die_shards"]) != 6 \
			or not is_equal_approx(float(w1["hp_after_die"]), 0.0) or not is_equal_approx(float(w1["dy"]), 1.2) \
			or not bool(w1["dying_immunity"]):
		bad["V17"] += 1
		det["V17"] += "③PHASE_3 击毙（碎裂=%d・DYING 免伤=%s）; " % [int(w1["die_shards"]), ("是" if bool(w1["dying_immunity"]) else "否")]
	if not bool(w3["combo_free"]) or int(w3["exposure_after_parry"]) != _BG_CORE_EXPOSURE:
		bad["V17"] += 1
		det["V17"] += "④盾反罚露核=%d; " % int(w3["exposure_after_parry"])
	var br_seen: Array = w3["break_seen"]
	var ex_seen: Array = w3["exposure_seen"]
	var ok5: bool = br_seen.size() == _BG_BREAK_THRESHOLD and ex_seen.size() == _BG_BREAK_THRESHOLD
	for i in (_BG_BREAK_THRESHOLD - 1):
		if ok5 and (int(br_seen[i]) != i + 1 or int(ex_seen[i]) != 0):
			ok5 = false
	if ok5 and (int(br_seen[_BG_BREAK_THRESHOLD - 1]) != 0
			or int(ex_seen[_BG_BREAK_THRESHOLD - 1]) != _BG_CORE_EXPOSURE):
		ok5 = false
	if not ok5 or int(w3["exposure_after_break"]) != _BG_CORE_EXPOSURE:
		bad["V17"] += 1
		det["V17"] += "⑤破防计数逐拍=%s 露核逐拍=%s; " % [str(br_seen), str(ex_seen)]
	# ── 补条① core 基值（受击闪结束／露核结束各一次）・守望者基值＝Color.WHITE ⇒ core 视觉零改 ──
	if not bool(w2["core_flash_white"]) or not bool(w2["core_restore_hit"]) or not bool(w3["core_restore_exposure"]):
		bad["CORE"] += 1
		det["CORE"] += "回基值失败（闪=%s／露核=%s）; " % [("是" if bool(w2["core_restore_hit"]) else "否"), ("是" if bool(w3["core_restore_exposure"]) else "否")]
	if not bool(w3["core_exposure_tint"]) or not bool(w3["core_in_exposure"]):
		bad["CORE"] += 1
		det["CORE"] += "露核临时色没打上（当场=%s／窗内=%s）; " % [
			("是" if bool(w3["core_exposure_tint"]) else "否"), ("是" if bool(w3["core_in_exposure"]) else "否")]
	var base: Color = w2["core_base"]
	var tinted: bool = bool(Data.BOSS_CORE_TINTED.get(cid, false))
	if not tinted and base != Color.WHITE:
		bad["CORE"] += 1
		det["CORE"] += "守望者基值≠WHITE; "
	# 基值出处＝当相 tint（⛔ 写死色）⇒ 两路（受击闪／露核）都对上当相读数・⛔ 拿两路互比（相位不同即假红）
	if tinted and (base != (w2["phase_tint"] as Color) or base != (w3["phase_tint"] as Color)):
		bad["CORE"] += 1
		det["CORE"] += "基值≠当相 tint（相索引=%d/%d）; " % [int(w2["phase_index"]), int(w3["phase_index"])]
	return {"bad": bad, "det": det}


func _bg_all_attacks(obs: Dictionary) -> Array:
	var all: Array = []
	for k in 3:
		for id in (obs["phase_attacks"] as Array)[k]:
			if not all.has(String(id)):
				all.append(String(id))
	return all


func _bg_emit_ks(w1: Dictionary, ctx: Dictionary) -> Array:
	var ks: Array = []
	var emits: Array = ctx["emits"]
	for i in range(int(w1["e0"]), mini(int(w1["e1"]), emits.size())):
		ks.append(str((emits[i] as Array)[1]))
	return ks


func _bg_readout_arms(res: Dictionary, ctx: Dictionary) -> void:
	var labels := ["V6 起始相位（INTRO→ACTIVE・k=0 不迟于入场）", "V7 SHIFT 走满 54 拍＋清场＋落相",
		"V8 跨相钳制＝0.33max＋1・落 SHIFT_1", "V9 阈值等收尾（特殊／非特殊两路）", "V10 逐相招式真出",
		"V11 三只同一台机（st 串＋⛔ id 分岔）", "V12 相位信号每场恰 3 次", "V13 血条名（真名・⛔ 残留）",
		"V16 增援吃阶段・同相 ⛔ 再发", "V17 边界态五件", "补条① core 基值（⛔ 闪断回中性）"]
	var keys := ["V6", "V7", "V8", "V9", "V10", "V11", "V12", "V13", "V16", "V17", "CORE"]
	var evals := {}
	for cid in res:
		evals[cid] = _bg_eval_cid(String(cid), res[cid], ctx)
	for i in keys.size():
		var k: String = String(keys[i])
		var n := 0
		var d := ""
		for cid in evals:
			n += int((evals[cid]["bad"] as Dictionary)[k])
			d += "%s%s " % [String(cid), String((evals[cid]["det"] as Dictionary)[k])]
		if k == "V11":
			var src := _strip_comments(FileAccess.get_file_as_string("res://scripts/boss.gd"))
			var nb := src.count('codex_id == "prism_warden"')
			if nb > 0:
				n += nb
				d += "boss.gd 残留 id 分岔=%d; " % nb
		if k == "V13":
			var hud = ctx["hud"]
			var box = hud.get("_boss_box")
			var nl = ctx["name_label"]
			var phl = ctx["phase_label"]
			if box == null or nl == null or phl == null:
				n += 1
				d += "HUD 节点缺失; "
			else:
				box.visible = false
				nl.text = "棱镜守望者"
				phl.text = "第三相・裁断"
				Game.boss_hp_changed.emit(120.0, 360.0)
				if String(nl.text) != "巨岩虫之王" or String(phl.text) != "":
					n += 1
					d += "隐→显未复位（名=%s 相=%s）; " % [String(nl.text), String(phl.text)]
				box.visible = false
		_bg_arm(k + " " + String(labels[i]), n, d)


func _bossgram_leg() -> void:
	var gm: Variant = Game.main
	if gm == null or not is_instance_valid(gm) or get_tree() == null:
		Dev.err("bossgram", "前置不成立＝Game.main／SceneTree 未就绪・整腿未跑・⛔ 记 PASS（checked 停在实数）")
		print("[SMOKE-BOSSGRAM] UNEXECUTED|runtime|done checked=%d declared=%d failed=0" % [_bg_checked, _BG_DECLARED])
		return
	var pl = gm.player
	var hud = gm.hud
	if pl == null or not is_instance_valid(pl) or hud == null or not is_instance_valid(hud) \
			or gm.entities == null or gm.telegraphs == null or pl.weapon_slots.is_empty():
		Dev.err("bossgram", "前置不成立＝player／hud／entities／telegraphs 未就绪・整腿未跑・⛔ 记 PASS")
		print("[SMOKE-BOSSGRAM] UNEXECUTED|runtime|done checked=%d declared=%d failed=0" % [_bg_checked, _BG_DECLARED])
		return
	var s := _bg_snapshot(gm)
	var grp0 := get_tree().get_nodes_in_group("enemies").size()
	# ── 收口四件（逐项复位见 `_bg_restore`）・零 await ⇒ 无帧观察到这些改写・⛔ 落到生产语义 ──
	# (a) 痕阶武器族闸＝唯一注入障碍：`player.weapon_slots[0]`＝朱砂→「俗」族・而三只图鉴 Boss 皆「乙」阶
	#     （`trace_rank.gd:10 RANKS_CODEX`）⇒ `gate()` 走 `_void("dissipate")`＝ok=false ⇒ `take_damage` 在 boss.gd:801 整条吞掉
	#     ⇒ 三只 hp 永不动・SHIFT／钳制／露核／击毙全测不到＝空心绿灯。处置＝把槽 0 置**空串**取 `DEFAULT_FAMILY`「器」
	#     （⛔ 清空数组＝`cur_weapon()` 越界崩）・收口即复原。
	#     ⚠ 顺带钉出一条在册生产事实：手持朱砂（俗）对乙阶图鉴 Boss 恒 0 命中・本腿 ⛔ 动该口径・已上报主窗。
	pl.weapon_slots[0] = ""
	# (b) 玩家离场＝Boss 四条命中路径（接触门 22／dash 段距／fan range／ring 内径）全落空・⛔ 玩家掉血
	#     ⚠ dash 落点走 `clamp_pos`（世界钳制值当局部位置赋值）⇒ Boss 会飞到 ~(100352,100224)・与玩家相距 ~20 万・仍 contained
	pl.global_position = Vector2(-100000, -100000)
	# (c) `_residue_layer`＝null ⇒ `on_slug_killed` 的 `_residue_note_death` 整支早返（含 `Assets.monster_grey_residue` 取图＝⛔ 报 [ERR]）
	gm._residue_layer = null
	# (d) 预置图鉴 Boss 位 ⇒ `mark_codex` 幂等早返（game_state.gd:603・⛔ 落盘／⛔ 改局外进度／⛔ 弹 toast）
	if Game.codex.has("bosses"):
		for cid0 in _BG_EXPECT:
			if not (Game.codex["bosses"] as Array).has(String(cid0)):
				(Game.codex["bosses"] as Array).append(String(cid0))
	var name_label = hud.find_child("BossNameLabel", true, false)
	var phase_label = hud.find_child("BossPhaseLabel", true, false)
	var tick66 = hud.find_child("BossTick66", true, false)
	var tick33 = hud.find_child("BossTick33", true, false)
	var bar = hud.get("_boss_bar")
	var banner_label = hud.get("_banner")
	var emits: Array = []
	var ctx := {"gm": gm, "emits": emits, "name_label": name_label, "phase_label": phase_label,
		"hud": hud, "bar": bar, "tick66": tick66, "tick33": tick33}
	# 本回调挂在 HUD 自有回调之后（`hud` 于 game_main.gd:245 构造・早于 :257 的 `Validate.run()`）
	# ⇒ 读到的就是 HUD 写完的血条名／相位标签／横幅文本＝可读面闸量的是真渲染入口，⛔ 旁路自算一份
	var cb := func(boss_name: String, phase_k: int, phase_name: String) -> void:
		var bt := ""
		if banner_label != null and is_instance_valid(banner_label):
			bt = String(banner_label.text)
		emits.append([boss_name, phase_k, phase_name, bt])
	Game.boss_phase_changed.connect(cb)
	_bg_static_arms()
	var res := {}
	for cid in _BG_EXPECT:
		var key: String = String(cid)
		res[key] = {"w1": _bg_drive_w1(key, ctx), "w2": _bg_drive_w2(key, ctx), "w3": _bg_drive_w3(key, ctx)}
	var evals := {}
	for cid in res:
		var key: String = String(cid)
		evals[key] = _bg_eval_cid(key, res[key], ctx)
		var eb: Dictionary = evals[key]["bad"]
		var nb := 0
		for k in eb:
			nb += int(eb[k])
		var w1: Dictionary = res[key]["w1"]
		print("CHAIN|id=%s|st=%s|shift_frames=%d/%d|clamp=%d|giant_hp=%.4f|attacks=%s|emit=%s|core_restore=%s|reinforce_once=%d|判=%s" % [
			key, _bg_st_csv(w1["obs"]["st_seq"]), int(w1["shift1_ticks"]), int(w1["shift2_ticks"]),
			1 if int(eb["V8"]) == 0 else 0,
			float(w1["hp_after_clamp"]) / float(w1["maxhp"]),
			";".join(PackedStringArray(_bg_all_attacks(w1["obs"]))),
			":".join(PackedStringArray(_bg_emit_ks(w1, ctx))),
			"OK" if int(eb["CORE"]) == 0 else "FAIL",
			1 if int(w1["reinforce_re"]) == 1 else 0,
			"OK" if nb == 0 else "FAIL"])
	_bg_readout_arms(res, ctx)
	# ── V14 血条分段（离 Boss 实例）・V15 播报（入场／击溃／转段）──
	var bad14 := 0
	var d14 := ""
	if tick66 == null or tick33 == null or bar == null:
		bad14 += 1
		d14 += "刻线／血条节点缺失; "
	else:
		bar.visible = true
		# ⚠ 探针显式给定满宽＝`_boss_box` offset ∓170 蕴含的 340px・刻线位由真 `resized`→`_layout_boss_ticks` 连接算
		#   披露＝本腿覆盖「给定宽度下刻线位＝66%/33%」・⛔ 覆盖「容器真会排到 340」（那需真帧布局）
		bar.size = Vector2(_BG_BAR_WIDTH, 10.0)
		bar.value = bar.max_value * 0.5
		var e66 := absf(float(tick66.position.x) - _BG_BAR_WIDTH * 0.66)
		var e33 := absf(float(tick33.position.x) - _BG_BAR_WIDTH * 0.33)
		d14 += "66=%.2fpx 33=%.2fpx " % [e66, e33]
		if e66 > 1.0 or e33 > 1.0 or not bool(tick66.visible) or not bool(tick33.visible):
			bad14 += 1
			d14 += "偏差>1px 或不可见; "
	_bg_arm("V14 血条分段刻线（66%／33%・≤1px・可见）", bad14, d14)
	var bad15 := 0
	var d15 := ""
	for cid in _BG_EXPECT:
		var nm: String = String(_BG_EXPECT[cid]["name"])
		Game.run_mode = "abyss"
		Game.floor_num = int(_BG_EXPECT[cid]["banner_floor"])
		var ent: String = String(gm._boss_room_banner_text())
		var dnm: String = String(gm._actual_boss_name())
		print("BOSS|id=%s|floor=%d|entrance_banner=%s|defeat_name=%s" % [cid, int(Game.floor_num), ent, dnm])
		if ent != "Boss 房 —— %s！" % nm or dnm != nm:
			bad15 += 1
			d15 += "%s 入场=%s／击溃=%s; " % [cid, ent, dnm]
	Game.run_mode = "campaign"
	Game.floor_num = 7
	if String(gm._actual_boss_name()) != "无面神官·半残":
		bad15 += 1
		d15 += "campaign F7=%s; " % String(gm._actual_boss_name())
	for rec in emits:
		var arr: Array = rec
		if int(arr[1]) >= 1 and (not String(arr[3]).contains(String(arr[0])) or not String(arr[3]).contains(String(arr[2]))):
			bad15 += 1
			d15 += "转段播报=%s 缺名／相名; " % String(arr[3])
	_bg_arm("V15 播报（入场／击溃／转段・⛔ 恒「巨岩虫之王」）", bad15, d15)
	Game.boss_phase_changed.disconnect(cb)
	for cid in res:
		for wk in ["w1", "w2", "w3"]:
			var r: Dictionary = res[cid][wk]
			_bg_free(r["b"], r["root"])
			(r["root"] as Node).free()
	_bg_restore(s)
	print("[SMOKE-BOSSGRAM] FOOTPRINT|rng=%d|fx=%d|kills=%d|score=%d|combo=%d|enemies=%d|entities=%d|telegraphs=%d|codex_same=%d|insight=%d|trauma=%+.2f|floor=%d|run_mode_same=%d" % [
		int(Game.rng.state) - int(s["rng"]), int(Game.fx_rng.state) - int(s["fx_rng"]),
		int(Game.kills) - int(s["kills"]), int(Game.score) - int(s["score"]), int(Game.combo) - int(s["combo"]),
		get_tree().get_nodes_in_group("enemies").size() - grp0,
		gm.entities.get_child_count() - (s["entities"] as Array).size(),
		gm.telegraphs.get_child_count() - (s["telegraphs"] as Array).size(),
		0 if str(Game.codex) == str(s["codex"]) else 1,
		int(pl.insight) - int(s["pl_insight"]),
		float(gm._trauma) - float(s["trauma"]),
		int(Game.floor_num), 0 if String(Game.run_mode) == String(s["run_mode"]) else 1])
	var self_ok := Dev.check(_bg_checked == _BG_DECLARED, "bossgram", "自校验失败: checked(%d) != declared(%d)" % [_bg_checked, _BG_DECLARED])
	print("[SMOKE-BOSSGRAM] done checked=%d declared=%d failed=%d 自校验=%s・口径＝Boss 三相成章 V1–V18（静态闭包／动态相位机／可读面／增援边界＋补条① core 基值）・⛔ 并入在册九段" % [
		_bg_checked, _BG_DECLARED, _bg_failed, "绿" if self_ok else "红"])
