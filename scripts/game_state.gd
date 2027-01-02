extends Node
## 全局状态 autoload：跑局统计、信号总线、音效池、连杀与慢镜。

signal player_hp_changed(hp: int, max_hp: int)
signal bombs_changed(n: int, cap: int)
signal mag_changed(n: int, cap: int)
signal score_changed(score: int)
signal combo_changed(combo: int)
signal xp_changed(xp: int, need: int, level: int)
signal level_reached(level: int)
signal wave_changed(n: int, kind: String)
signal boss_hp_changed(hp: float, max_hp: float)
## SPR55：Boss 相位播报（每场恰 3 次：k=0 入场／k=1・2 在 `_enter_phase` 当场）。k=0 不迟于 ACTIVE 入场。
signal boss_phase_changed(boss_name: String, phase_k: int, phase_name: String)
signal combo_pop(n: int)
signal diamonds_changed(n: int)
signal toast(text: String)
signal bindings_changed()
## 局外 meta 变化（余额 / 已解锁数量）
signal meta_changed(diamonds: int, unlocked_count: int)

const COMBO_WINDOW := 3.0
## 固定步长：Game.time 与 combo 窗口按帧推进，与真实 delta / Engine.time_scale 解耦
const FIXED_DT := 1.0 / 60.0
## R106 WP2b：深度 1 覆盖式输入缓冲，TTL 8 拍；主动遗物键从 Data.ACTIVE_RELICS 派生。
const R106_BUFFER_TTL := 8
const R106_BUFFER_ACTIONS := ["bomb", "skill", "swap", "shoot", "melee_heavy"]
## 升级池（读档时恢复已选升级与套装计数）
const Upgrades := preload("res://scripts/upgrades.gd")
## 局外 meta 层（解锁树表 + 经济换算 + 规则函数）；autoload 里看不到全局类名，必须 preload
const Meta := preload("res://scripts/meta.gd")
## 遗物池（图鉴 relics 分类校验用）
const RelicsRef := preload("res://scripts/relics.gd")
## S47 器选页配装：起始武器核验要查 DEFS 存在性，同 :29 那道 autoload 看不到全局类名的坑
const WeaponsRef := preload("res://scripts/weapons.gd")
## 起始武器缺省值＝存档缺字段／非法值／未解锁三态的唯一回退目标（⛔ 在别处再写一遍字面量）
const START_WEAPON_FALLBACK := "zhushan"

## 局外存档路径：与 settings.cfg 分文件，回滚代码不会动玩家设置
const META_PATH := "user://meta.cfg"
const META_SMOKE_PATH := "user://_smoke_meta.cfg"

## 图鉴存档路径（Sprint 13 C：codex.cfg 双档，SMOKE_CODEX_PATH 可自定义隔离档）
const CODEX_PATH := "user://codex.cfg"
const CODEX_SMOKE_PATH := "user://_smoke_codex.cfg"

## SPR74 票3・征录落卷路径（独立文件・⛔ 入 meta/codex 存档字段）：SMOKE 下走隔离目录（照 _smoke_meta.cfg 先例）
const ZHENG_LU_DIR := "user://zheng_lu"
const ZHENG_LU_SMOKE_DIR := "user://_smoke_zheng_lu"


func zheng_lu_path(run_seed: int) -> String:
	var dir := ZHENG_LU_SMOKE_DIR if OS.get_environment("SMOKE") != "" else ZHENG_LU_DIR
	return dir + "/" + str(run_seed) + ".txt"

var main: Node2D = null
var rng := RandomNumberGenerator.new()
## 表现层独立随机流：相机抖动 / 音效音高 / 视觉相位专用，不参与玩法随机
var fx_rng := RandomNumberGenerator.new()

# 跑局统计（reset() 清空）
var time := 0.0
## SPR105 票1 D：非暂停玩家用时钟（秒）。`start_run()/reset()` 归零；仅 `playing && !get_tree().paused` 时按物理 delta 累加。
## ⛔ 与 `time`（物理钟/E1/探针仿真钟）分开：`time` 一字不动，本钟只喂玩家可见的 3 处用时文本。
var run_clock := 0.0
var kills := 0
var score := 0
var wave := 0
var level := 1
var xp := 0
var xp_need := 5
var combo := 0
var combo_t := 0.0
## [S41-R99-H] hitstop_t：近战命中全局微冻，FIXED_DT 计数（普 4 步／重 6 步／Boss 减半 3⇄5），递减原在画面墙 `_process` 的既有簇内，SPR44 裁-236 #6／单β 6-A 已把它**搬进 `_physics_process`**并改吃物理 `delta`（＝仿真秒，⛔ raw delta 禁令仍然生效・口径同裁-244）。⛔ Engine.time_scale（E6＋smoke 2.0 叠乘污染）⛔ create_timer 承载玩法窗⛔ 任何 rng。零新抽守恒：SMOKE_SEED 钉后 rng.seed/state 逐字不动。
const HITSTOP_STEPS := 4
const HITSTOP_STEPS_HEAVY := 6
const HITSTOP_STEPS_BOSS := 3
const HITSTOP_STEPS_BOSS_HEAVY := 5
var hitstop_t := 0.0
## SPR44 裁-300／单β §二：命中强度的**显式携带件**——`slug.take_damage` 收不到 heavy 形参，旧写法从刚置位的
## `hitstop_t` 除回步数反推（自证腿：判据建在除法凑对上）⇒ 改读本字段，⛔ 除法。
## 🔴 口径边界（裁-312）：本字段属**命中强度携带件**，⛔ 冻结状态位（冻结载体仍是 `entities.process_mode` 自身，
##    见 `game_main.gd` 的 [S41-R99-H] 函数头）；纯布尔・⛔ 接任何 rng・⛔ 参与种子派生 ⇒ `:56` 的零新抽守恒不变。
var hitstop_heavy := false
## R106 WP2b：唯一槽位；新输入覆盖旧输入。计数只作探针审计，reset 清零。
var _r106_input_buffer := {}
var _r106_buffer_beat := 0
static var buffer_injected := 0
static var buffer_consumed := 0
static var buffer_discarded_same_frame := 0
static var buffer_blocked_by_gates := 0
static var buffer_dropped_control_locked := 0
static var buffer_expired := 0
static var buffer_peak := 0
var _r106_buffer_probe_checked := 0
var _r106_buffer_probe_failed := 0
## 本局已播报的里程碑 id（每条只播一次）
var milestones := {}
## 玩家设置：master/bgm/sfx 音量、shake 震动强度、compact_hud 精简 HUD、
## resolution（"宽x高"，仅窗口模式生效）、window_mode（0 窗口 / 1 全屏 / 2 无边框）、
## ui_font（Sprint 13 E HUD 字号档："0" 小 / "1" 标准 / "2" 大——hud 构建时折算 _font_scale）
var settings := {"master": 1.0, "bgm": 0.8, "sfx": 0.9, "shake": 1.0, "compact_hud": false,
	"resolution": "1280x720", "window_mode": 0, "ui_font": "1"}
## 分辨率预设（16:9，与视口拉伸架构解耦——内容按 canvas_items 恒定 1280x720 逻辑分辨率缩放）
const RESOLUTION_PRESETS := ["1280x720", "1600x900", "1920x1080", "2560x1440"]
const WINDOW_MODES := ["窗口", "全屏", "无边框全屏"]
var enemy_speed_mult := 1.0
var playing := true
var diamonds := 0  # 可消费的残响（同时也是经验来源）
var floor_num := 1
## 本局到达过的最深层（结算用这个，不是死亡时的当前层）
var max_floor := 1
var run_mode := "abyss"
## 本局的地图种子（每层地图由它 + 层号派生，解锁内容不影响地图）
var run_seed := 0
## 本局累计获得的残响（只增不减，结算按它折算结晶，不受局内消费影响）
var run_diamonds_earned := 0
## 本局累计消费的残响（只作统计，不从局外余额扣）
var meta_spent := 0
## 残响共鸣核心（mx_resocore）：本局按残响计的共鸣计数（每 3 颗 +1 层）
var _reso_pickups := 0
## 局外 meta 状态：余额 / 已解锁集合 / 累计统计（持久化在 user://meta.cfg）
var meta := {
	"version": 1, "crystals": 0, "unlocked": [], "boost": {},
	"runs_played": 0, "best_floor": 0, "abyss_unlocked": false, "abyss_best_tier": 0,
	"total_time": 0.0, "total_earned": 0, "last_played": 0, "saved_at": 0,
	"start_weapon": "",
}
## meta 是否已在本次进程初始化过（SMOKE 隔离档只在首次读取前删一次）
var _meta_inited := false
var _meta_future_version := false

var _sfx_pool: Array[AudioStreamPlayer] = []
## SPR43 V-C10（单 §四）：未注册键的静默 return 必须可见。本进程内累计命中数与按键 census，
## 由 game_main 的 [SMOKE-S43-AUDIO] 探针末行印出——⛔ 让"没接上的声音"继续以零成本通过全部门。
var sfx_missing_hits := 0
var sfx_missing_keys: Dictionary = {}
var _slow_tween: Tween


func _ready() -> void:
	# 音效池：8 个轮流占用；不受暂停影响（升级界面也能出声）
	process_mode = Node.PROCESS_MODE_ALWAYS
	load_settings()
	apply_settings()
	load_meta()
	load_sigils()
	load_codex()
	if OS.get_environment("SMOKE_R106_BUFFER") != "":
		call_deferred("_smoke_r106_buffer_probe")
	if OS.get_environment("SMOKE_META_PERSIST") != "":
		_sigil_persist_selftest.call_deferred()
	for i in 8:
		var p := AudioStreamPlayer.new()
		p.bus = "Master"
		add_child(p)
		_sfx_pool.append(p)


func _process(_delta: float) -> void:
	if not playing:
		return
	## 每物理拍记一次按下沿（`beat` 幂等）；TTL 只走整型拍。🔴 本函数⛔ 读 `hitstop_t`（只读 `Engine.get_physics_frames()`），故 6-A 把 drain 搬进物理墙不改这里的数据依赖。
	_r106_tick_input_buffer()
	# SPR44 裁-237：`time` 的累加已**搬走**（不是复制）到下面的 `_physics_process`——此处⛔ 不留
	# 第二处累加，两处都加＝时间跑双倍速。本函数其余（输入缓冲／TTL）留画面墙；`combo_t`／`hitstop_t` 递减簇已
	# 由 裁-236 #6／单β 6-A **搬进** `_physics_process`（⛔ 两处都减＝计时跑双倍速，与上面 `time` 同一教训）。


## SPR44 裁-221 乙-3 ＋ 裁-237：`Game.time` 从**画面墙**（`_process`）搬到**物理墙**（本函数），
## 并把累加量从常数 `FIXED_DT` 改成物理回调给的 `delta`。
##
## 为什么这样写才帧率无关（实测存档：`_tmp/probe_clock/`，数字已落盘到切片方案 §十一）：
##   · `_physics_process` 恒 60.1 拍/真实秒（headless 且 `Engine.time_scale=2.0` 下仍不变），且每拍
##     `delta` = (1/60) × `time_scale` = 0.033333（min=max=avg）⇒ 累加 = 真实秒 × `time_scale`，
##     即**仿真秒**，与渲染帧率无关。
##   · 旧写法 `_process` 里 `time += FIXED_DT` ＝每帧 1/60，而 idle 率**随机器与负载漂**：本机盘上本批
##     前各车 `d_process/d_physics` = **3845～4346 ÷ 1800 = 2.136～2.414**（LING 车日志，见切片方案
##     §十一.2），裸探针 `_tmp/probe_clock/` 测 144.7 帧/真实秒 = 2.409 ⇒ 同一个 `time` 在不同机器
##     ／不同负载下走不同速度（60Hz 机器上≈1.0 倍）⇒ 喂在 `Game.time` 上的自动驾驶方向（player 的
##     `sin(Game.time * 2.2)`）、商店起跳门（main 的 `Game.time > 2.0`）跨机不同帧触发 ⇒ LING #12
##     坐标类断言的机间差。
##   · ⛔ 没取甲（`time += Game.FIXED_DT`）：甲与改前逐拍等价、零行为变化，也就没把「累加量」和
##     「物理墙」对齐，`delta` 携带的 `time_scale` 语义仍被丢掉。
##
## ⚠ 搬墙＝触发拍重排，属**裁-240 基线重建**：本批后的双跑／跨机对账⛔ 别拿旧基线判红。
## ⚠ `combo_t`／`hitstop_t` 那一簇（上面 `_process` 里）仍按既有正典「⛔ raw delta・⛔ 挪出
##    `_process`」保留原样：裁-236／257 判它属 #6 另单，本批不动、也不覆盖那条注释。
## ⚠ 本 Autoload 是 `process_mode = PROCESS_MODE_ALWAYS`（`:119`）⇒ 物理回调在暂停期同样跑，
##    与搬之前的 `_process` 一致；故保留 `if not playing: return` 守冻结语义。`playing`（`:85`
##    声明）的全量写点已 grep 核实＝本文件 `:353`（`reset()` 置 true）／`:429`（存档回填）＋
##    `game_main.gd:801/4988/6562`（置 false）；⛔ 本仓不存在 `pause_game()` 这类函数 ⇒ 搬墙
##    不改任何冻结语义，只是将同一条早退规则换到物理相位上评估。
## ── SPR44 单β 6-A（裁-236 #6／裁-257／裁-259／裁-312）──
## 🔴 本函数**覆盖 Sprint 10 那条 E6「固定步递减・⛔ 挪出 `_process`」裁定在「墙」的这一半**：`combo_t`／`hitstop_t`
##    递减簇已由 `_process` 搬进这里并改吃物理 `delta`。裁定原文保留在簇内注释里，⛔ 删——否则下一个人看不到历史理由。
## ✅ 为什么不算 raw delta：物理 `delta` 实测 = (1/60) × `Engine.time_scale`＝**仿真秒**（裁-241），与 `COMBO_WINDOW`、
##    `HITSTOP_STEPS × FIXED_DT` 同为游戏秒量纲 ⇒ 只换量化相位、不改量纲；本函数 `if not playing: return` 与旧 `_process`
##    同构，「结算帧不 drain、残留 ≤6 拍」照旧成立。
## ⚠ 上面 §⚠ 那句「`combo_t`／`hitstop_t` 那一簇…本批不动」是**当时的边界判断**（判给 #6 另单），现已被本单执行，
##    ⛔ 读成「现在还不动」；本批属裁-240 基线重建（落拍重排 ⇒ 依赖绝对拍数的计数类字段要重建基线）。
func _physics_process(delta: float) -> void:
	if not playing:
		return
	time += delta  # SPR44 裁-237：累加改吃物理 delta（= 仿真秒），⛔ 不再用 `FIXED_DT` 常数
	# SPR105 票1 D：非暂停玩家用钟（⛔ 动上一行 `time` 物理钟）——暂停/升级选卡/主菜单（paused=true）期不累加
	if not get_tree().paused:
		run_clock += delta
	# SPR44 单β 6-A（裁-236 #6／裁-257）：下面两簇从 `_process` **搬来**（⛔ 复制・两处都减＝计时跑双倍速），
	# 递减基准由常数 `FIXED_DT` 改吃本回调的 `delta`＝仿真秒（实测 (1/60) × `Engine.time_scale`・每拍 min=max，
	# 裁-241）⇒ 连击窗口／打击停顿不再随渲染帧率漂（旧写法每**渲染帧**扣一个 FIXED_DT，idle:phys ≈2.41 ⇒ 高刷快 2.4 倍）。
	# 🔴 赋值侧⛔ 动：`COMBO_WINDOW`（3.0 游戏秒）与 `HITSTOP_STEPS × FIXED_DT` 的**步数语义**不变，本单只换递减基准。
	if combo > 0:
		combo_t -= delta
		if combo_t <= 0.0:
			combo = 0
			combo_changed.emit(combo)
	# 递减与 combo_t 同簇（FIXED_DT 计数・⛔ raw delta・⛔ 挪出 _process）：排在 not playing 早退之后＝结算帧不 drain，残留 ≤6 拍
	# ↑ 上面那半句「⛔ 挪出 _process」是 Sprint 10 E6 裁定原文，本单**保留不删**（留住历史理由），只做显式覆盖：
	#   经 裁-236 #6／单β 6-A，本簇已搬进 `_physics_process`。raw delta 禁令**仍然有效**——本回调的 `delta` 是仿真秒、
	#   ⛔ 渲染帧率相关的 raw 帧时间；本簇只拿它减一个量纲为秒的计时器，⛔「拿物理 delta 当 1/60 用」（裁-241 逐处核过）。
	if hitstop_t > 0.0:
		hitstop_t = maxf(0.0, hitstop_t - delta)


## R106 WP2b：采样只在 hitstop 有效域发生；未冻结拍由 player 原生 just_pressed 消费。
func _r106_tick_input_buffer() -> void:
	var beat := Engine.get_physics_frames()
	if beat == _r106_buffer_beat:
		return
	_r106_buffer_beat = beat
	if not _r106_input_buffer.is_empty():
		var ttl_left := int(_r106_input_buffer.get("ttl_left", 0)) - 1
		if ttl_left <= 0:
			_r106_input_buffer = {}
			buffer_expired += 1
		else:
			_r106_input_buffer["ttl_left"] = ttl_left
	if main == null or not is_instance_valid(main):
		return
	var pl = main.player
	if pl == null or not is_instance_valid(pl) or pl.autopilot:
		return
	var actions: Array = R106_BUFFER_ACTIONS.duplicate()
	for id in Data.ACTIVE_RELICS:
		var key_action := String(Data.ACTIVE_RELICS[id]["key_action"])
		if not actions.has(key_action):
			actions.append(key_action)
	for action in actions:
		var action_name := String(action)
		if Input.is_action_just_pressed(action_name):
			_r106_store_input(action_name, pl._aim, pl.get_global_mouse_position(), false)
	if String(_r106_input_buffer.get("action", "")) == "melee_heavy" \
			and not Input.is_action_pressed("melee_heavy"):
		_r106_input_buffer["released_in_freeze"] = true


func _r106_store_input(action: String, aim: Vector2, target: Vector2, released: bool, beat := -1) -> void:
	var use_beat := _r106_buffer_beat if beat < 0 else beat
	if not _r106_input_buffer.is_empty():
		var old: Dictionary = _r106_input_buffer
		if int(old.get("beat", -1)) == use_beat and String(old.get("action", "")) == action:
			return
	_r106_input_buffer = {
		"action": action,
		"aim_snapshot": aim,
		"target_snapshot": target,
		"released_in_freeze": released,
		"ttl_left": R106_BUFFER_TTL,
		"beat": use_beat,
	}
	buffer_injected += 1
	buffer_peak = maxi(buffer_peak, 1)


func _r106_valid_buffer_action(action: String) -> bool:
	if R106_BUFFER_ACTIONS.has(action):
		return true
	for id in Data.ACTIVE_RELICS:
		if String(Data.ACTIVE_RELICS[id]["key_action"]) == action:
			return true
	return false


func _r106_is_relic_action(action: String) -> bool:
	for id in Data.ACTIVE_RELICS:
		if String(Data.ACTIVE_RELICS[id]["key_action"]) == action:
			return true
	return false


## 探针合成注入口；生产采样只调用 _r106_store_input。
func inject_r106_input(action: String, aim := Vector2.DOWN, target := Vector2.ZERO,
		released := false, beat := -1) -> bool:
	if not _r106_valid_buffer_action(action):
		return false
	_r106_store_input(action, aim, target, released, beat)
	return true


func peek_r106_input_action() -> String:
	if _r106_input_buffer.is_empty():
		return ""
	return String(_r106_input_buffer.get("action", ""))


func has_r106_buffer_entry() -> bool:
	return not _r106_input_buffer.is_empty()


## 同拍引擎沿存活即弃；control_locked 丢弃；relic_suppress 只保留遗物条目。
func consume_r106_input(action: String, engine_edge: bool, control_locked: bool,
		relic_suppressed: bool) -> Dictionary:
	if _r106_input_buffer.is_empty():
		return {}
	var entry: Dictionary = _r106_input_buffer
	if String(entry.get("action", "")) != action:
		return {}
	if control_locked:
		_r106_input_buffer = {}
		buffer_dropped_control_locked += 1
		return {}
	if engine_edge:
		_r106_input_buffer = {}
		buffer_discarded_same_frame += 1
		return {}
	if relic_suppressed and _r106_is_relic_action(action):
		return {}
	_r106_input_buffer = {}
	buffer_consumed += 1
	return entry.duplicate(true)


func clear_r106_input_buffer() -> bool:
	var had := not _r106_input_buffer.is_empty()
	_r106_input_buffer = {}
	return had


func r106_note_buffer_blocked() -> void:
	buffer_blocked_by_gates += 1


func _reset_r106_input_state() -> void:
	_r106_input_buffer = {}
	_r106_buffer_beat = 0
	buffer_injected = 0
	buffer_consumed = 0
	buffer_discarded_same_frame = 0
	buffer_blocked_by_gates = 0
	buffer_dropped_control_locked = 0
	buffer_expired = 0
	buffer_peak = 0


## SMOKE_R106_BUFFER 骨架：合成边沿只验队列语义，不直接触发任何动作。
func _r106_buffer_assert(condition: bool, label: String) -> void:
	_r106_buffer_probe_checked += 1
	if condition:
		print("[SMOKE-R106-BUFFER] OK %s" % label)
	else:
		_r106_buffer_probe_failed += 1
		Dev.err("r106-buffer", label)


func _smoke_r106_buffer_probe() -> void:
	_r106_buffer_probe_checked = 0
	_r106_buffer_probe_failed = 0
	_reset_r106_input_state()
	_r106_buffer_assert(R106_BUFFER_TTL == 8, "TTL=8 拍")
	inject_r106_input("bomb", Vector2.RIGHT, Vector2(10, 10), false, 1)
	inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)
	_r106_buffer_assert(peek_r106_input_action() == "skill", "深度 1 新键覆盖")
	var injected := buffer_injected
	inject_r106_input("skill", Vector2.RIGHT, Vector2(20, 20), false, 1)
	_r106_buffer_assert(buffer_injected == injected, "同拍同动作去重")
	_r106_buffer_assert(consume_r106_input("bomb", false, false, false).is_empty() \
			and peek_r106_input_action() == "skill", "错动作不消费")
	_r106_buffer_assert(consume_r106_input("skill", true, false, false).is_empty() \
			and buffer_discarded_same_frame == 1, "同拍引擎沿存活即弃")
	inject_r106_input("bomb", Vector2.RIGHT, Vector2.ZERO, false, 2)
	_r106_buffer_assert(consume_r106_input("bomb", false, true, false).is_empty() \
			and buffer_dropped_control_locked == 1, "control_locked 丢弃")
	inject_r106_input("relic_dash", Vector2.RIGHT, Vector2.ZERO, false, 3)
	_r106_buffer_assert(consume_r106_input("relic_dash", false, false, true).is_empty() \
			and peek_r106_input_action() == "relic_dash", "relic_suppress 保留")
	_r106_buffer_assert(not consume_r106_input("relic_dash", false, false, false).is_empty(), "抑制结束后补投")
	inject_r106_input("shoot", Vector2.RIGHT, Vector2.ZERO, false, 4)
	_r106_input_buffer["ttl_left"] = 1
	_r106_tick_input_buffer()
	_r106_buffer_assert(not has_r106_buffer_entry() and buffer_expired == 1, "TTL 到期丢弃")
	inject_r106_input("swap", Vector2.RIGHT, Vector2.ZERO, false, 5)
	_reset_r106_input_state()
	_r106_buffer_assert(not has_r106_buffer_entry() and buffer_injected == 0 and buffer_consumed == 0, "reset 清缓冲与计数")
	var source := FileAccess.get_file_as_string("res://scripts/game_state.gd")
	var sample_start := source.find("func _r106_tick_input_buffer()")
	var sample_end := source.find("func _r106_store_input(", sample_start)
	var sample_source := source.substr(sample_start, sample_end - sample_start) if sample_start >= 0 and sample_end > sample_start else ""
	_r106_buffer_assert(not sample_source.contains("Input.is_action_pressed(\"shoot\")"), "shoot 电平不入缓冲")
	_r106_buffer_assert(R106_BUFFER_ACTIONS.has("bomb") and R106_BUFFER_ACTIONS.has("skill") \
			and R106_BUFFER_ACTIONS.has("swap") and R106_BUFFER_ACTIONS.has("shoot") \
			and R106_BUFFER_ACTIONS.has("melee_heavy") and source.contains("for id in Data.ACTIVE_RELICS:"), \
			"五沿与四主动遗物键派生")
	var declared := 12
	print("[SMOKE-R106-BUFFER] done checked=%d declared=%d failed=%d depth=1 ttl=8 same_beat=dedupe runtime=UNEXECUTED" % [
		_r106_buffer_probe_checked, declared, _r106_buffer_probe_failed])

## 由 (run_seed + 独立前缀) 派生表现层种子；与 _floor_rng() 同型但前缀不同，避免撞种子
func reset_fx_rng() -> void:
	fx_rng.seed = int(hash("spr8_fx:%d" % run_seed))


func reset() -> void:
	_reset_r106_input_state()
	hitstop_t = 0.0
	hitstop_heavy = false  # SPR44 裁-300：携带件与 `hitstop_t` 同复位（漏一处＝脏态跨局）
	time = 0.0
	run_clock = 0.0
	kills = 0
	score = 0
	wave = 0
	level = 1
	xp = 0
	xp_need = 5
	combo = 0
	combo_t = 0.0
	milestones.clear()
	enemy_speed_mult = 1.0
	playing = true
	diamonds = 0
	floor_num = 1
	max_floor = 1
	run_diamonds_earned = 0
	meta_spent = 0
	_reso_pickups = 0
	_reset_r106_input_state()
	calamity_speed_mult = 1.0
	calamity_floors.clear()
	purified_run = false   # S28 批一：净化记账按局归零（跨局污染防线，C 组专抓）
	redeemed_floors.clear()   # S33：赎回账与净化账同组按局归零
	# 注意：这里绝不能碰 meta —— 局外进度跨局保留
	diamonds_changed.emit(diamonds)
	reset_fx_rng()


func add_diamonds(n: int) -> void:
	diamonds += n
	run_diamonds_earned += n
	# Sprint 16 A：誓约计数（满载而归）——只计获得，不因消费倒扣
	if n > 0 and main != null and is_instance_valid(main) and main.has_method("oath_count"):
		main.oath_count("diamonds_picked", n)
	# 残响共鸣核心（mx_resocore）：共鸣计数源改为「每拾取 3 颗残响 +1」
	# （与旧的「拾取升级/遗物 +1」互斥，不两条并存）
	if main != null and is_instance_valid(main) and is_instance_valid(main.player) \
			and main.player.has_resocore:
		_reso_pickups += n
		while _reso_pickups >= 3:
			_reso_pickups -= 3
			main.add_resonance(1)
	diamonds_changed.emit(diamonds)


## 商店消费：不够返回 false
func spend(n: int) -> bool:
	if diamonds < n:
		return false
	diamonds -= n
	meta_spent += n
	diamonds_changed.emit(diamonds)
	return true


## ---- 存档层地基：局内进度快照（只序列化元数据与清单，不含实体/世界状态）----
func to_dict() -> Dictionary:
	var relics: Array = []
	if main != null and is_instance_valid(main) and is_instance_valid(main.player):
		relics = main.player.relics.duplicate()
	return {
		"time": time, "kills": kills, "score": score, "wave": wave,
		"level": level, "xp": xp, "xp_need": xp_need, "combo": combo,
		"milestones": milestones.duplicate(true),
		"diamonds": diamonds, "floor_num": floor_num, "playing": playing,
		"run_diamonds_earned": run_diamonds_earned, "meta_spent": meta_spent,
		"modifier": (main.modifier if main != null else "none"),
		"resonance": (main.resonance if main != null else 0),
		"upgrades_taken": Upgrades.taken.duplicate(true),
		"relics": relics,
	}


## 读回局内进度；套装效果由 game_main.reapply_sets() 重新应用
func from_dict(d: Dictionary) -> void:
	time = float(d.get("time", 0.0))
	kills = int(d.get("kills", 0))
	score = int(d.get("score", 0))
	wave = int(d.get("wave", 0))
	level = int(d.get("level", 1))
	xp = int(d.get("xp", 0))
	xp_need = int(d.get("xp_need", 5))
	combo = int(d.get("combo", 0))
	var ms: Dictionary = d.get("milestones", {})
	milestones = ms.duplicate(true)
	diamonds = int(d.get("diamonds", 0))
	floor_num = int(d.get("floor_num", 1))
	playing = bool(d.get("playing", true))
	run_diamonds_earned = int(d.get("run_diamonds_earned", 0))
	meta_spent = int(d.get("meta_spent", 0))
	var taken: Dictionary = d.get("upgrades_taken", {})
	Upgrades.taken = taken.duplicate(true)
	var newly: Array = Upgrades.rebuild_tags()
	if main != null and is_instance_valid(main):
		main.modifier = String(d.get("modifier", "none"))
		main.resonance = int(d.get("resonance", 0))
		main.reapply_sets(newly)
		if is_instance_valid(main.player):
			main.player.relics.clear()
			for r in d.get("relics", []):
				main.player.relics.append(String(r))
	diamonds_changed.emit(diamonds)


func flash_toast(text: String) -> void:
	toast.emit(text)


# ---------------- 地窖印记（F2/Sprint 11 §四 契约层）----------------
## 独立存档（与 rng 流隔离）；shards 结算纯确定性（cleared × META_RATE，无 rng）。
## 印记在 run 开始前选定；注入走 game_main._apply_sigil_contract——必须在任何
## Game.rng 绘制之前调用（E1 零漂移契约：同 seed + 同印记 = 整局可复现）。
var sigils := {"shards": 0, "unlocked": [], "equipped": ""}
const SIGIL_PATH := "user://sigils.cfg"
const SIGIL_SMOKE_PATH := "user://_smoke_sigils.cfg"
## shards 结算汇率：floor(cleared_floors × META_RATE)，常数、无 rng（§四.2）
const META_RATE := 2.0


func sigil_path() -> String:
	var custom := OS.get_environment("SMOKE_SIGIL_PATH")
	if custom != "":
		return custom
	if OS.get_environment("SMOKE") != "":
		return SIGIL_SMOKE_PATH
	return SIGIL_PATH


func load_sigils() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(sigil_path()) != OK:
		return
	sigils["shards"] = maxi(int(cfg.get_value("sigils", "shards", 0)), 0)
	var unl = cfg.get_value("sigils", "unlocked", [])
	if unl is Array:
		var clean: Array = []
		for id in unl:
			if Data.SIGILS.has(String(id)):
				clean.append(String(id))
		sigils["unlocked"] = clean
	# 未知携带 id 回退为不携带（先归零再校验回填，防内存旧值穿透）
	sigils["equipped"] = ""
	var eq = cfg.get_value("sigils", "equipped", "")
	if String(eq) != "" and Data.SIGILS.has(String(eq)):
		sigils["equipped"] = String(eq)


func save_sigils() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("sigils", "shards", int(sigils["shards"]))
	cfg.set_value("sigils", "unlocked", sigils["unlocked"])
	cfg.set_value("sigils", "equipped", String(sigils["equipped"]))
	cfg.save(sigil_path())


## ---------------- Sprint 13 C：地窖图鉴（局外只读沉淀，codex.cfg 双档） ----------------
## 记录已遇敌人 / 遗物 / 词缀 / 主题 / 已击败 Boss / 已行圣所抉择 + 上局复盘摘要；纯登记零 rng（E1 零影响）。
## 不碰 meta.gd UNLOCKS（冻结规格 v2.10）——平行只读数据，只增不减。
const CODEX_KINDS := ["enemies", "relics", "suffixes", "themes", "bosses", "shrine"]
var codex := {"enemies": [], "relics": [], "suffixes": [], "themes": [], "bosses": [], "shrine": [], "last_run": {}}
var _flavor_pending: Array = []   # Sprint 22 D：同帧白名单首发现聚合缓冲（帧末 call_deferred 冲洗为一条 toast）


func codex_path() -> String:
	var custom := OS.get_environment("SMOKE_CODEX_PATH")
	if custom != "":
		return custom
	if OS.get_environment("SMOKE") != "":
		return CODEX_SMOKE_PATH
	return CODEX_PATH


## 图鉴 id 合法性（登记与读档同一张校验——未知 id 两头都忽略）
func _codex_id_valid(kind: String, id: String) -> bool:
	match kind:
		"enemies":
			return Data.ENEMIES.has(id)
		"bosses":
			# Sprint 14 A/B1：收窄为「真 Boss」——主题 Boss 专用 id + ENEMIES 内 ai=="boss"；
			# 旧档遗留的 "boss"（巨岩虫之王）仍是合法键，不做隐式迁移（§3.4）
			return Data.CODEX_BOSS_NAMES.has(id) \
				or (Data.ENEMIES.has(id) and String(Data.ENEMIES[id].get("ai", "")) == "boss")
		"relics":
			for r in RelicsRef.POOL:
				if String(r["id"]) == id:
					return true
			return false
		"suffixes":
			return Data.RELIC_SUFFIXES.has(id)
		"themes":
			for k in Data.FLOOR_THEMES:
				if String(Data.FLOOR_THEMES[k]["rule"]) == id:
					return true
			return false
		"shrine":
			# Sprint 19 A：第六类发现集——id 必须命中 SHRINE_OFFERS（与 suffixes:308 同型）
			return Data.SHRINE_OFFERS.has(id)
	return false


## 发现登记：未知 kind/id 忽略、重复幂等；新增即落盘（发现不因中途退出丢失）
func mark_codex(kind: String, id: String) -> void:
	if not codex.has(kind) or kind == "last_run" or id == "":
		return
	if not _codex_id_valid(kind, id):
		return
	var arr: Array = codex[kind]
	if arr.has(id):
		return
	arr.append(id)
	save_codex()
	# Sprint 16 D：地窖低语——首发现播报（重复登记在上方 return，天然只播一次；查表未命中则静默）。
	# Sprint 20 A：加播报白名单——enemies/relics/suffixes 首发现只入图鉴不播 toast（防开局刷屏），
	# themes/bosses/shrine 维持播报（S16 D 口径不变）
	# Sprint 22 D：同帧聚合——白名单类首发现入缓冲，帧末（call_deferred，非 delta 计时）合并为
	# 一条「图鉴新发现 ×N」；hud.flash_toast 通用语义不变（护盾/博学/挑战提示不合并）
	if main != null and is_instance_valid(main) and (Data.FLAVOR_BROADCAST_KINDS as Array).has(kind):
		var fv: String = String(Data.FLAVOR.get(kind + "/" + id, ""))
		if fv != "":
			_flavor_pending.append(fv)
			call_deferred("_flush_flavor_toast")


## Sprint 22 D：同帧首发现聚合冲洗（call_deferred 帧末执行，零 delta 计时、零 rng）。
## 单条（N=1）维持「见痕手记 ·」原格式（既有探针与玩家认知兼容）；多条合并为
## 「图鉴新发现 ×N」——细节在图鉴页可查。单例 2.2s tween 复用，不加队列状态。
## hud.flash_toast 通用语义不变：仅 mark_codex 白名单首发现走此聚合通道
func _flush_flavor_toast() -> void:
	if _flavor_pending.is_empty():
		return
	var n := _flavor_pending.size()
	if main != null and is_instance_valid(main) and is_instance_valid(main.hud):
		if n == 1:
			main.hud.flash_toast("见痕手记 · " + String(_flavor_pending[0]))
		else:
			main.hud.flash_toast("图鉴新发现 ×%d" % n)
	_flavor_pending.clear()


## 上局复盘摘要（_settle_meta 结算时快照 _run_stats——STATS_KEYS 内五项，不新增统计源；负数钳制）
func set_codex_last_run(stats: Dictionary) -> void:
	var clean := {}
	for k in Meta.STATS_KEYS:
		# Sprint 14 B3：键白名单——越界键直接忽略（_run_stats 的 SMOKE 覆盖键也进不来）
		if not stats.has(k):
			continue
		var v = stats[k]
		clean[String(k)] = maxi(int(v), 0) if (v is int or v is float) else v
	codex["last_run"] = clean
	save_codex()


func load_codex() -> void:
	codex = {"enemies": [], "relics": [], "suffixes": [], "themes": [], "bosses": [], "shrine": [], "last_run": {}}
	var cfg := ConfigFile.new()
	if cfg.load(codex_path()) != OK:
		return
	for kind in CODEX_KINDS:
		var arr = cfg.get_value("codex", kind, [])
		if arr is Array:
			# 未知 id 过滤（参照 load_sigils 防穿透写法）
			var clean: Array = []
			for id in arr:
				if _codex_id_valid(kind, String(id)):
					clean.append(String(id))
			codex[kind] = clean
	var lr = cfg.get_value("codex", "last_run", {})
	if lr is Dictionary:
		var clean_d := {}
		for k in lr:
			var v = lr[k]
			clean_d[String(k)] = maxi(int(v), 0) if (v is int or v is float) else v
		codex["last_run"] = clean_d


func save_codex() -> void:
	var cfg := ConfigFile.new()
	for kind in CODEX_KINDS:
		cfg.set_value("codex", kind, codex[kind])
	cfg.set_value("codex", "last_run", codex["last_run"])
	cfg.save(codex_path())


## Sprint 14 C：图鉴发现度 → 开局加成派生（纯只读零 rng——遍历 CODEX_BOONS 按阈值判定）。
## 图鉴档是局外输入：档不同 → 起始状态不同；同档 + 同 seed 双跑仍逐字一致（交付文档登记口径）
func codex_boons() -> Dictionary:
	var out := {}
	for id in Data.CODEX_BOONS:
		var b: Dictionary = Data.CODEX_BOONS[id]
		if (codex.get(String(b["kind"]), []) as Array).size() >= int(b["need"]):
			out[String(id)] = b
	return out


## 局末结算：shards += floor(cleared × META_RATE)，纯确定性（无 rng）；
## 本局灾祸 → ×1.5 风险回报（Sprint 12 §6.3），S33 起按未赎回份额计（作者 2026-11-17 裁决：部分赎回，U1=线性）
func settle_shards(cleared_floors: int) -> int:
	var n := int(maxi(cleared_floors, 0) * META_RATE)
	if calamity_floors.size() > 0 or redeemed_floors.size() > 0:
		var _d_total: int = calamity_floors.size() + redeemed_floors.size()
		n = int(n * (1.0 + 0.5 * float(calamity_floors.size()) / float(_d_total)))
	sigils["shards"] = int(sigils["shards"]) + n
	save_sigils()
	return n


## 运行期直接加 shards（博学印记层清奖励等），纯确定性
func add_shards(n: int) -> void:
	sigils["shards"] = int(sigils["shards"]) + maxi(n, 0)
	save_sigils()


# ---------------- D 每日挑战（Sprint 12 §6.2）----------------
## daily_seed = hash(YYYYMMDD) 派生，run 启动时在 rng 首抽前覆盖 seed（E1 零漂移）；
## 本地榜 user://daily.cfg 独立持久（同 sigils 范式）。
var daily_mode := false
var daily_seed := 0
const DAILY_PATH := "user://daily.cfg"
## Sprint 17 C：SMOKE 隔离档——原实现直接写 DAILY_PATH（会污染玩家档），此处补齐隔离范式。
const DAILY_SMOKE_PATH := "user://_smoke_daily.cfg"
## 仅 SMOKE_DAILY_SHARE 探针用的测试缝：指向独立路径，避免与 SMOKE_DAILY 结算写入互相污染。
var daily_path_override := ""


func daily_path() -> String:
	if daily_path_override != "":
		return daily_path_override
	var custom := OS.get_environment("SMOKE_DAILY_PATH")
	if custom != "":
		return custom
	if OS.get_environment("SMOKE") != "":
		return DAILY_SMOKE_PATH
	return DAILY_PATH


func daily_key() -> String:
	var d := Time.get_date_dict_from_system()
	return "%04d%02d%02d" % [d.year, d.month, d.day]


## Sprint 17 C：分享码 = 日期键 + stable_hash 校验位（纯文本、零 rng、零计时）。
## 格式 YYYYMMDD-XXXXXX（6 位大写十六进制）；不联网、不新增 action、不触 GEN_NAMES。
func daily_share_checksum(key: String) -> String:
	return "%06X" % (stable_hash("daily:" + key) & 0xFFFFFF)


func daily_share_code() -> String:
	var k := daily_key()
	return "%s-%s" % [k, daily_share_checksum(k)]


## 拆出日期键；格式非法返回空串（不抛错，供 UI 与坏档降级使用）
func daily_share_code_key(code: String) -> String:
	var parts := code.strip_edges().split("-")
	if parts.size() != 2:
		return ""
	return String(parts[0])


## 只验「格式 + 校验位」，不限定必须今日（是否今日由主菜单载入时另判）
func daily_share_code_valid(code: String) -> bool:
	var parts := code.strip_edges().split("-")
	if parts.size() != 2:
		return false
	var k := String(parts[0])
	if k.length() != 8 or not k.is_valid_int():
		return false
	return String(parts[1]) == daily_share_checksum(k)


## 稳定字符串哈希（FNV-1a，跨引擎版本确定性——核验 #6：内建 hash() 不保证跨版本一致）
func stable_hash(s: String) -> int:
	var h := 2166136261
	for b in s.to_utf8_buffer():
		# 每步 32 位掩码（标准 FNV-1a）：无掩码时多字节键连乘溢入 64 位回绕区，跨版本行为不保证
		h = ((h ^ b) * 16777619) & 0xFFFFFFFF
	return h & 0x7FFFFFFF


func daily_seed_for(key: String) -> int:
	return stable_hash(key)


## Sprint 17 C：本地榜读档规整（纯函数，坏档降级不崩）。只收 key 8 位数字、
## layers/time 非负的 Dictionary；非 Array 或坏条目直接丢弃；超出 7 天截尾留最近。
func sanitize_daily_history(raw) -> Array:
	var out: Array = []
	if not (raw is Array):
		return out
	for e in raw:
		if not (e is Dictionary):
			continue
		var k := String(e.get("key", ""))
		if k.length() != 8 or not k.is_valid_int():
			continue
		var layers := int(e.get("layers", 0))
		var t := float(e.get("time", 0.0))
		if layers < 0 or t < 0.0:
			continue
		out.append({"key": k, "layers": layers, "time": t})
	if out.size() > 7:
		out = out.slice(out.size() - 7)
	return out


## 最近 7 天本地榜（只读派生：每次从档重读并规整，返回全新 Array/Dictionary）
func daily_history() -> Array:
	var cfg := ConfigFile.new()
	cfg.load(daily_path())
	return sanitize_daily_history(cfg.get_value("daily", "history", []))


## 主菜单「近 7 日」显示文本（纯文本派生；validate 与 menu 同源，便于启动期校验显示内容）
func daily_history_text() -> String:
	var hist := daily_history()
	if hist.is_empty():
		return "近 7 日：暂无记录"
	var parts: Array = []
	for e in hist:
		var k := String(e.get("key", ""))
		var t := int(e.get("time", 0.0))
		parts.append("%s/%s %d层 %02d:%02d" % [k.substr(4, 2), k.substr(6, 2),
			int(e.get("layers", 0)), int(t / 60.0), t % 60])
	return "近 7 日：" + " · ".join(PackedStringArray(parts))


## 击败/通关时记录当日最佳（层数优先，同层比时间）+ Sprint 17 C 写入最近 7 天本地榜
func record_daily_best(layers: int, time_sec: float) -> void:
	var cfg := ConfigFile.new()
	cfg.load(daily_path())
	var k := daily_key()
	var prev_layers := int(cfg.get_value("daily", k + "_layers", 0))
	var prev_time := float(cfg.get_value("daily", k + "_time", 0.0))
	var better := layers > prev_layers or (layers == prev_layers and (prev_time <= 0.0 or time_sec < prev_time))
	var best_layers := layers if better else prev_layers
	var best_time := time_sec if better else prev_time
	if better:
		cfg.set_value("daily", k + "_layers", best_layers)
		cfg.set_value("daily", k + "_time", best_time)
	# 本地榜：同一天只留一条（用最优值）；新的一天追加；始终截到最近 7 条
	var hist := sanitize_daily_history(cfg.get_value("daily", "history", []))
	var found := false
	for e in hist:
		if String(e.get("key", "")) == k:
			found = true
			e["layers"] = best_layers
			e["time"] = best_time
			break
	if not found and best_layers > 0:
		hist.append({"key": k, "layers": best_layers, "time": best_time})
	if hist.size() > 7:
		hist = hist.slice(hist.size() - 7)
	cfg.set_value("daily", "history", hist)
	cfg.save(daily_path())


func daily_best_today() -> Dictionary:
	var cfg := ConfigFile.new()
	cfg.load(daily_path())
	var k := daily_key()
	return {"layers": int(cfg.get_value("daily", k + "_layers", 0)),
		"time": float(cfg.get_value("daily", k + "_time", 0.0))}


# ---------------- E 灾祸层（Sprint 12 §6.3）----------------
## 每层 15% 触发一个负面灾祸（走既有 Game.rng 流），换取 shards 结算 ×1.5。
## 效果以全局系数/标志落地（calamity_speed_mult 等），本层生效、换层清除。
var calamity_speed_mult := 1.0   # frenzy：敌人移速 ×1.25
var calamity_floors: Array = []  # 触发过灾祸的层号（结算 ×1.5 判定）
var purified_run := false   # S28 批一：本局是否净化过——S33 起语义降级为「本局至少赎回过一层」，仅供文案读取，不再参与结算判定
var redeemed_floors: Array = []   # S33：本局已净化赎回的灾祸层号（升序追加；赎回进度的单一来源）


## 解锁印记：余额足够则扣 shards 并永久解锁
func unlock_sigil(id: String) -> bool:
	if not Data.SIGILS.has(id) or sigils["unlocked"].has(id):
		return false
	var cost := int(Data.SIGILS[id]["cost"])
	if int(sigils["shards"]) < cost:
		return false
	sigils["shards"] = int(sigils["shards"]) - cost
	sigils["unlocked"].append(id)
	save_sigils()
	return true


## 携带印记（每局 1 枚；空串 = 不携带）
func equip_sigil(id: String) -> void:
	if id != "" and not Data.SIGILS.has(id):
		return
	sigils["equipped"] = id
	save_sigils()


func equipped_sigil() -> String:
	return String(sigils["equipped"])


## SMOKE_META_PERSIST=1：印记存档往返自测（写→读→越界钳制→未知 id 忽略），表外不进 E1
func _sigil_persist_selftest() -> void:
	await get_tree().process_frame
	var bak := {"shards": int(sigils["shards"]), "unlocked": (sigils["unlocked"] as Array).duplicate(),
		"equipped": String(sigils["equipped"])}
	# ① 写入测试值并落盘
	sigils["shards"] = 77
	sigils["unlocked"] = ["vigor", "purse"]
	sigils["equipped"] = "vigor"
	save_sigils()
	# ② 清内存态后读回
	sigils = {"shards": 0, "unlocked": [], "equipped": ""}
	load_sigils()
	Dev.check(int(sigils["shards"]) == 77, "sigil", "存档往返 shards=77")
	var unl: Array = sigils["unlocked"]
	Dev.check(unl.size() == 2 and unl.has("vigor") and unl.has("purse"), "sigil", "存档往返 unlocked=[vigor,purse]")
	Dev.check(String(sigils["equipped"]) == "vigor", "sigil", "存档往返 equipped=vigor")
	# ③ 越界钳制与未知 id 忽略
	sigils["shards"] = -5
	sigils["unlocked"] = ["vigor", "nonexistent"]
	sigils["equipped"] = "nonexistent"
	save_sigils()
	load_sigils()
	Dev.check(int(sigils["shards"]) == 0, "sigil", "负 shards 钳制为 0")
	Dev.check(not (sigils["unlocked"] as Array).has("nonexistent"), "sigil", "未知解锁 id 被忽略")
	Dev.check(String(sigils["equipped"]) == "", "sigil", "未知携带 id 被忽略")
	# ④ 恢复现场
	sigils = bak
	save_sigils()
	print("[SMOKE-SIGIL] persist selftest done")


func sfx(name: String, pitch := 1.0, volume_db := 0.0) -> void:
	if not Assets.SFX.has(name):
		# V-C10：这里原来是一条零成本静默 return（⛔ 日志／⛔ 计数／⛔ 报错）——玩家听到的是"没声音"，盘上⛔ 留痕。
		# 计数全量记；Dev.check 每个键只报第一次，免得同一只哑音把 [ERR] 刷成噪音。
		# ⛔ 为了让探针绿而删掉本行 has() 判断（那是把尺子砸了）；⛔ 在此碰 rng／物理。
		sfx_missing_hits += 1
		var seen: int = int(sfx_missing_keys.get(name, 0)) + 1
		sfx_missing_keys[name] = seen
		if seen == 1:
			Dev.check(false, "sfx_missing_key",
				"未注册音频键 \"%s\" 被调用（本进程第 %d 次命中）" % [name, sfx_missing_hits])
		return
	var vol: float = volume_db + _coef_db("sfx")
	for p in _sfx_pool:
		if not p.playing:
			p.stream = Assets.SFX[name]
			p.pitch_scale = pitch
			p.volume_db = vol
			p.play()
			return
	# 池满：抢占第一个
	_sfx_pool[0].stream = Assets.SFX[name]
	_sfx_pool[0].pitch_scale = pitch
	_sfx_pool[0].volume_db = vol
	_sfx_pool[0].play()


## ── SPR101 票5・腿一 C2 手感档位名册（**纯命名**・⛔ 调大调小）────────────────────────
## 令面＝`production/sprint-52/SPR101_主理人令_票5_手感打磨_C2名册与C4时基电文_编程侧_v1.md`：
##   震屏 7 枚裸浮点收进命名常数表・逐字保留现值・调用点改引名。立名册的理由不是好看——这 7 枚
##   散在 3 个文件里，调手感时没人知道总量级（`add_shake` 落 `_trauma` 是 `clampf(+,0,1)` 的**累加**，
##   所以"哪一档最响"要跨文件比大小才看得出来）。名字按**触发事件**取（⛔ 按幅度排序取 a1..a7）。
## 值一律与 `git show HEAD:` 的调用点逐字同（`0.4` 不写成 `0.40`、`0.9` 不写成 `0.90`）＝
##   账在 S101E 层一的「面值逐枚等值」闸里（改前调用点串 0 枚・改后引名串 1 枚・const 声明行 1 枚）。
## 🔴 击退两枚**不在这里定义**（不是偷懒・是 GDScript 编译期约束）：
##   ・`slug.gd` 的 `knock_in := 60.0` 是**默认参值**＝须编译期常数・`Game.KNOCK_*`（autoload 实例）进不了那个位置；
##   ・`weapons.gd` 的 `"knock": 55.0` 在 `const` 字典里＝同上；
##   ・而反向引用会成环：本件 `:35` 已 `preload(weapons.gd)`・`slug.gd` 又运行期反指 `Game`。
##   ⇒ 真源留在调用点所在文件（`slug.gd:KNOCK_DEFAULT`／`weapons.gd:KNOCK_FROSTBITE`）・本处只登记不双写字面量。
const SHAKE_PLAYER_HURT := 0.35		# player.gd:3218・掉血成功那一支（与 `_hurt_t`／红闪同段）
const SHAKE_PARRY := 0.45			# player.gd:1584・盾反反馈四拍（顿帧＋震屏＋音效＋闪白）
const SHAKE_SECRET_REVEAL := 0.4	# game_main.gd:5324・炸开暗门揭示秘密房
const SHAKE_BOSS_PRESSURE := 0.5	# boss.gd:791・boss「pressure」范围压迫脉冲
const SHAKE_EXPLODE := 0.55			# game_main.gd:7584・`explode()` 爆炸（炸弹／爆破弹共用）
const SHAKE_BOSS_KILL := 0.8		# game_main.gd:7347・boss 击杀掉宝箱那一支
const SHAKE_PLAYER_DIED := 0.9		# game_main.gd:8439・玩家阵亡结算


func shake(amount: float) -> void:
	if main and main.has_method("add_shake"):
		main.add_shake(amount * clampf(float(settings.get("shake", 1.0)), 0.0, 2.0))


## 音量系数 → 分贝（0 视为静音）
func _coef_db(key: String) -> float:
	return linear_to_db(clampf(float(settings.get(key, 1.0)), 0.001, 1.0))


## 读设置（user://settings.cfg）+ 按键绑定（"bindings" 段；Assets 先注册默认，此处覆盖）
func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load("user://settings.cfg") != OK:
		return
	for k in settings.keys():
		var v = cfg.get_value("settings", k, null)
		if v != null:
			settings[k] = v
	var bindings: Dictionary = cfg.get_value("bindings", "map", {})
	if bindings is Dictionary and not bindings.is_empty():
		Assets.apply_bindings(bindings)


func save_settings() -> void:
	var cfg := ConfigFile.new()
	for k in settings.keys():
		cfg.set_value("settings", k, settings[k])
	cfg.set_value("bindings", "map", Assets.bindings_codes())
	cfg.save("user://settings.cfg")
	bindings_changed.emit()


## 回调/延迟上下文的 main 有效性护栏：重开/换场景期间 main 可能已释放
func main_ok() -> bool:
	return main != null and is_instance_valid(main)


## 场景树级定时器跨 reload 仍会触发；凡回调触及场景节点的延迟调用一律走此入口，
## owner_node 失效时自动跳过（根治「previously freed instance」类报错）。
## process_always 放在 cb 之前：多行 lambda 作尾参时，后置逗号参数解析不可靠。
func safe_delay(sec: float, owner_node: Node, process_always: bool, cb: Callable) -> void:
	var owner_ref: WeakRef = weakref(owner_node)
	# SPR44 裁-239：改 helper 一行、12 处调用点自动生效（⛔ 不逐处传参——`cb` 是末位实参，GDScript
	# 尾随 lambda 要求回调必须是最后一个实参，中途插参会打断 12 处写法）。第 3 参 process_in_physics
	# =true ⇒ 延迟回调在**物理拍**上取时：跨 reload 仍触发、owner 失效自动跳过的语义不变，只把
	# 量化从随帧率漂的 idle 帧换成恒定 1/60 拍（`process_always` 仍由调用方决定暂停期是否照走）。
	get_tree().create_timer(sec, process_always, true).timeout.connect(_safe_delay_timeout.bind(owner_ref, cb))


func _safe_delay_timeout(owner_ref: WeakRef, cb: Callable) -> void:
	var owner: Object = owner_ref.get_ref()
	if is_instance_valid(owner) and owner.is_inside_tree() and cb.is_valid():
		cb.call()


# ---------------- 局外 meta 层：存档 / 余额 / 解锁 ----------------

## 存档路径：SMOKE 下走隔离档，绝不写玩家文件
func meta_path() -> String:
	var custom := OS.get_environment("SMOKE_META_PATH")
	if custom != "":
		return custom
	if OS.get_environment("SMOKE") != "":
		return META_SMOKE_PATH
	return META_PATH


## 默认 meta 状态
func _default_meta() -> Dictionary:
	return {
		"version": Meta.VERSION, "crystals": 0, "unlocked": [], "boost": {},
		"runs_played": 0, "best_floor": 0, "abyss_unlocked": false, "abyss_best_tier": 0,
		"total_time": 0.0, "total_earned": 0, "last_played": 0, "saved_at": 0,
		"start_weapon": "",
	}


## 读局外存档；损坏时回退 .bak，再坏就用默认值。
## SMOKE 隔离档在本次进程首次读取前删掉重建，保证每轮 SMOKE 从同一状态起步。
func load_meta() -> void:
	var path := meta_path()
	if OS.get_environment("SMOKE_META_PATH") != "":
		print("[SMOKE-META] path=%s" % path)
	var first := not _meta_inited
	_meta_inited = true
	if first and path == META_SMOKE_PATH:
		_remove_file(path)
		# .bak 也必须一起删：否则上一轮留下的备份会在主档缺失时被回退读出来，
		# 导致「跑前删除重建」失效、SMOKE 之间互相污染
		_remove_file(path + ".bak")
	_read_meta(path)
	_apply_meta_probes()


## 真正读档的部分（不含探针）
func _read_meta(path: String) -> void:
	_meta_future_version = false
	var cfg := ConfigFile.new()
	var err := cfg.load(path)
	if err != OK:
		var bak := ConfigFile.new()
		if bak.load(path + ".bak") == OK:
			cfg = bak
			Dev.warn("meta", "meta 主存档不可用，已回退 .bak")
		else:
			meta = _default_meta()
			if err != ERR_FILE_NOT_FOUND:
				Dev.warn("meta", "meta 存档读取失败（err=%d），使用默认值" % err)
			return
	var ver := int(cfg.get_value("meta", "version", 0))
	if ver > Meta.VERSION:
		Dev.warn("meta", "存档版本 %d 高于当前 %d，保留原文件并使用默认值" % [ver, Meta.VERSION])
		_meta_future_version = true
		meta = _default_meta()
		return
	meta["version"] = Meta.VERSION
	var missing: Array = []
	for f in ["crystals", "unlocked", "runs_played", "best_floor", "total_kills",
			"total_time", "total_earned", "last_played", "saved_at"]:
		if not cfg.has_section_key("meta", f):
			missing.append(f)
	if not missing.is_empty():
		Dev.warn("meta", "缺失字段已补默认：%s" % ", ".join(missing))
	meta["crystals"] = maxi(0, int(cfg.get_value("meta", "crystals", 0)))
	var raw: Variant = cfg.get_value("meta", "unlocked", [])
	var owned: Array = []
	var unknown := 0
	if raw is Array:
		for x in (raw as Array):
			var sid := String(x)
			if not sid.begins_with("u_"):
				continue
			if not Meta.UNLOCKS.has(sid):
				unknown += 1
				continue
			if not owned.has(sid):
				owned.append(sid)
	if unknown > 0:
		Dev.warn("meta", "丢弃未知解锁 id %d 个" % unknown)
	meta["unlocked"] = owned
	var boost_raw: Variant = cfg.get_value("meta", "boost", {})
	var boost := {}
	if boost_raw is Dictionary:
		for k in (boost_raw as Dictionary).keys():
			var b := int((boost_raw as Dictionary)[k])
			if b > 0 and Meta.UNLOCKS.has(String(k)):
				boost[String(k)] = b
	meta["boost"] = boost
	meta["runs_played"] = maxi(0, int(cfg.get_value("meta", "runs_played", 0)))
	meta["best_floor"] = maxi(0, int(cfg.get_value("meta", "best_floor", 0)))
	meta["total_kills"] = maxi(0, int(cfg.get_value("meta", "total_kills", 0)))
	meta["total_time"] = maxf(0.0, float(cfg.get_value("meta", "total_time", 0.0)))
	meta["total_earned"] = maxi(0, int(cfg.get_value("meta", "total_earned", 0)))
	meta["last_played"] = maxi(0, int(cfg.get_value("meta", "last_played", 0)))
	meta["saved_at"] = maxi(0, int(cfg.get_value("meta", "saved_at", 0)))
	meta["abyss_unlocked"] = bool(cfg.get_value("meta", "abyss_unlocked", false))
	meta["abyss_best_tier"] = maxi(0, int(cfg.get_value("meta", "abyss_best_tier", 0)))
	# S47：只把文件里的**原始值**搬进内存，⛔ 在这儿判合法／判解锁——
	# 核验一律推迟到 get_start_weapon()（单源），这样旧档缺字段、手写非法值、
	# 以及「选了件后来被收回的器」都走同一条回退逻辑，⛔ 两套账。
	# ⛔ 加进上面的 missing 清单：老档没这个键是正常缺省，不是损坏，⛔ 每次启动 warn 玩家。
	meta["start_weapon"] = String(cfg.get_value("meta", "start_weapon", ""))


## SMOKE 探针：清空 / 强制给残响 / 强制解锁（只改内存，绝不落盘）
func _apply_meta_probes() -> void:
	if OS.get_environment("SMOKE_META_RESET") != "":
		meta = _default_meta()
		print("[SMOKE-META-EXTRA] reset")
	var give := OS.get_environment("SMOKE_META_DIAMONDS")
	if give != "":
		meta["crystals"] = maxi(0, int(give))
		print("[SMOKE-META] crystals set to %d" % meta_crystals())
	var unlock_env := OS.get_environment("SMOKE_META_UNLOCK")
	if unlock_env != "":
		var owned := meta_unlocked_ids()
		if unlock_env == "all":
			for id in Meta.unlock_ids():
				if not owned.has(String(id)):
					owned.append(String(id))
		else:
			for x in unlock_env.split(","):
				var sid := String(x).strip_edges()
				if sid != "" and not owned.has(sid):
					owned.append(sid)
		meta["unlocked"] = owned
		print("[SMOKE-META] unlocked preset: %s" % unlock_env)
	if OS.get_environment("SMOKE_META") != "":
		print("[SMOKE-META] load ok crystals=%d unlocked=%d" % [
			meta_crystals(), meta_unlocked_ids().size()])


## SMOKE 探针：写一份坏档再读回，验证降级
## （missing_field / bad_type / unknown_id / bak_fallback）
func meta_corrupt_test(kind: String) -> bool:
	var path := meta_path()
	match kind:
		"missing_field":
			# 只写 version：其余字段缺失 → 读档时补默认
			var cfg := ConfigFile.new()
			cfg.set_value("meta", "version", Meta.VERSION)
			if cfg.save(path) != OK:
				return false
		"bad_type":
			# 必须是 cfg.load() 真的返回非 OK 的内容：纯垃圾行会被静默忽略（err=0），
			# 那样探针会假通过 —— fallback=OK 照打，但「读取失败」WARN 永不触发。
			var bad := FileAccess.open(path, FileAccess.WRITE)
			if bad == null:
				return false
			bad.store_line("[meta]")
			bad.store_line('crystals = "unterminated')
			bad.close()
		"unknown_id":
			var cfg2 := ConfigFile.new()
			cfg2.set_value("meta", "version", Meta.VERSION)
			cfg2.set_value("meta", "crystals", 12)
			cfg2.set_value("meta", "unlocked", ["u_根本不存在", "atk"])
			if cfg2.save(path) != OK:
				return false
		"bak_fallback":
			# 坏主档 + 好 .bak：读档必须回退 .bak
			var broken := FileAccess.open(path, FileAccess.WRITE)
			if broken == null:
				return false
			broken.store_line("[meta]")
			broken.store_line('crystals = "unterminated')
			broken.close()
			var good := ConfigFile.new()
			good.set_value("meta", "version", Meta.VERSION)
			good.set_value("meta", "crystals", 33)
			good.set_value("meta", "unlocked", [])
			if good.save(path + ".bak") != OK:
				return false
		_:
			return false
	_read_meta(path)
	print("[SMOKE-META] corrupt fallback=OK")
	return true


## 写局外存档；旧文件先另存 .bak（ConfigFile.save 非原子的兜底）
func save_meta() -> bool:
	if _meta_future_version:
		Dev.warn("meta", "存档版本高于当前，拒存以避免降写")
		return false
	var path := meta_path()
	if FileAccess.file_exists(path):
		var old := ConfigFile.new()
		if old.load(path) == OK:
			old.save(path + ".bak")
	var cfg := ConfigFile.new()
	meta["version"] = Meta.VERSION
	meta["saved_at"] = int(Time.get_unix_time_from_system())
	for k in meta.keys():
		cfg.set_value("meta", k, meta[k])
	var err := cfg.save(path)
	if err != OK:
		Dev.err("meta", "meta 存档写入失败：%s（err=%d）" % [path, err])
		return false
	return true


func _remove_file(path: String) -> void:
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path))


## 结晶（局外货币）余额
func meta_crystals() -> int:
	return int(meta.get("crystals", 0))


## 已解锁的节点 id 集合（副本）
func meta_unlocked_ids() -> Array:
	var a: Array = meta.get("unlocked", [])
	return a.duplicate()


## 新解锁引导加成：节点 id → 还剩几局享 ×6
func meta_boost() -> Dictionary:
	var b: Dictionary = meta.get("boost", {})
	return b


func meta_boost_rounds(node_id: String) -> int:
	return int(meta_boost().get(node_id, 0))


## 局末递减引导加成：减到 0 即删键（弃局也要递减）
func meta_boost_tick() -> void:
	var boost := meta_boost()
	var changed := false
	for k in boost.keys():
		changed = true
		var v := int(boost[k]) - 1
		if v <= 0:
			boost.erase(k)
			if OS.get_environment("SMOKE_META_BOOST") != "":
				print("[SMOKE-META] boost: id=%s remaining=0 → key removed (×1.5 only)" % String(k))
		else:
			boost[k] = v
	if not changed:
		return
	meta["boost"] = boost
	save_meta()
	if OS.get_environment("SMOKE_META_BOOST") != "":
		for k in meta_boost().keys():
			print("[SMOKE-META] boost: id=%s remaining=%d (×9 active)" % [
				String(k), int(meta_boost()[k])])


func meta_is_unlocked(node_id: String) -> bool:
	return Meta.is_unlocked(node_id, meta.get("unlocked", []))


func meta_can_unlock(node_id: String) -> bool:
	return Meta.can_unlock(node_id, meta_crystals(), meta.get("unlocked", []))


## 购买解锁：校验 → 扣费 → 入集 → 落盘；落盘失败则回滚内存变更
func meta_unlock(node_id: String) -> bool:
	if not Meta.can_unlock(node_id, meta_crystals(), meta.get("unlocked", [])):
		return false
	var prev_crystals := meta_crystals()
	var prev_unlocked := meta_unlocked_ids()
	var owned := meta_unlocked_ids()
	owned.append(node_id)
	meta["unlocked"] = owned
	meta["crystals"] = prev_crystals - int(Meta.node(node_id).get("cost", 0))
	# 新解锁的升级卡给 3 局引导加成（§10.3）：包含解锁后的第 1 局
	if String(Meta.node(node_id).get("kind", "")) == "upgrade":
		var boost := meta_boost()
		boost[node_id] = int(Meta.BOOST_RUNS)
		meta["boost"] = boost
		if OS.get_environment("SMOKE_META_BOOST") != "":
			print("[SMOKE-META] boost: id=%s remaining=%d (×9 active)" % [
				node_id, int(Meta.BOOST_RUNS)])
	if not save_meta():
		meta["crystals"] = prev_crystals
		meta["unlocked"] = prev_unlocked
		return false
	meta_changed.emit(meta_crystals(), owned.size())
	return true


## 某条池内容当前是否可用（未解锁则不进池）
func meta_content_unlocked(kind: String, entry: Dictionary) -> bool:
	return Meta.content_available(kind, String(entry.get("id", "")), meta.get("unlocked", []))


## S47 器选页配装・起始武器核验（唯一真源）。三条回退 START_WEAPON_FALLBACK＝空值／非 DEFS 成员／未解锁。
## 🔴 解锁判断只借 meta_content_unlocked（⛔ 自抄 gate 逻辑）；存在性另查 DEFS.has，原因＝
##   content_available 对「没有 gate 的 id」直接返 true，未登记的非法 id 恰好没 gate，
##   单靠它挡不住（会判成「已解锁」）。⇒ 两条腿缺一不可，⛔ 以后精简掉 DEFS.has 那条。
## 纯读（只读 meta["unlocked"]・⛔ 写任何状态）⇒ 机检可直调造非法态，⛔ 改存档做实验。
func verify_start_weapon(raw: String) -> String:
	var id := raw.strip_edges()
	if id == "" or not WeaponsRef.DEFS.has(id):
		return START_WEAPON_FALLBACK
	if not meta_content_unlocked("weapon", {"id": id}):
		return START_WEAPON_FALLBACK
	return id


## 起始武器读取入口（单源）：器选页与 start_run 共用这一个，⛔ 别处再读 meta["start_weapon"]。
func get_start_weapon() -> String:
	return verify_start_weapon(String(meta.get("start_weapon", "")))


## 「设为起手」的唯一写入入口。只接受核验通过的件：非法／未解锁⇒返回 false 且一个字节都不落盘
## （⛔ 把回退值当玩家意图存进去——那会抹掉「日后解锁即恢复原选择」这条）。
func set_start_weapon(id: String) -> bool:
	var want := id.strip_edges()
	var v := verify_start_weapon(want)
	if v != want and want != START_WEAPON_FALLBACK:
		Dev.info("meta", "起始武器请求被拒：%s（非 DEFS 成员或未解锁）" % id)
		return false
	var prev: Variant = meta.get("start_weapon", "")
	meta["start_weapon"] = v
	if not save_meta():
		meta["start_weapon"] = prev
		return false
	return true


## 局末结算：把本局累计拾取折算成结晶并落盘
## stats: {diamonds=本局累计拾取, kills, max_floor, time, score}
func meta_settle_run(stats: Dictionary) -> Dictionary:
	var pay := Meta.payout(stats)
	meta["crystals"] = meta_crystals() + pay
	meta["runs_played"] = int(meta.get("runs_played", 0)) + 1
	meta["best_floor"] = maxi(int(meta.get("best_floor", 0)), int(stats.get("max_floor", 0)))
	meta["total_kills"] = int(meta.get("total_kills", 0)) + int(stats.get("kills", 0))
	meta["total_time"] = float(meta.get("total_time", 0.0)) + float(stats.get("time", 0.0))
	meta["total_earned"] = int(meta.get("total_earned", 0)) + pay
	meta["last_played"] = int(Time.get_unix_time_from_system())
	save_meta()
	meta_boost_tick()
	meta_changed.emit(meta_crystals(), meta_unlocked_ids().size())
	return {"payout": pay, "crystals": meta_crystals()}


## 应用设置到主总线与表现层
func apply_settings() -> void:
	AudioServer.set_bus_volume_db(0, _coef_db("master"))
	_apply_window_settings()
	if main != null and is_instance_valid(main):
		if main.has_method("apply_audio_settings"):
			main.apply_audio_settings()
		if main.has_method("apply_ui_settings"):
			main.apply_ui_settings()


## 窗口模式与分辨率（Sprint 10 首批）。内容走 canvas_items 拉伸，逻辑分辨率恒 1280x720，
## 这里只改 OS 窗口尺寸/模式；headless 下 DisplayServer 为 dummy，直接跳过。
## 模式语义：0=窗口（分辨率预设生效） 1=全屏（独占） 2=无边框全屏（铺满屏幕）
func _apply_window_settings() -> void:
	if DisplayServer.get_name() == "headless":
		return
	var mode := clampi(int(settings.get("window_mode", 0)), 0, 2)
	var ds_mode := DisplayServer.WINDOW_MODE_WINDOWED
	match mode:
		1: ds_mode = DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
		2: ds_mode = DisplayServer.WINDOW_MODE_FULLSCREEN
	var cur := DisplayServer.window_get_mode()
	if cur != ds_mode:
		DisplayServer.window_set_mode(ds_mode)
	# 分辨率仅窗口模式生效；两种全屏由系统接管尺寸
	if ds_mode == DisplayServer.WINDOW_MODE_WINDOWED:
		var parts := String(settings.get("resolution", "1280x720")).split("x")
		if parts.size() == 2:
			var w := clampi(int(parts[0]), 640, 7680)
			var h := clampi(int(parts[1]), 360, 4320)
			var size := Vector2i(w, h)
			if DisplayServer.window_get_size() != size:
				DisplayServer.window_set_size(size)
				var screen := DisplayServer.window_get_current_screen()
				var screen_pos := DisplayServer.screen_get_position(screen)
				var screen_size := DisplayServer.screen_get_size(screen)
				DisplayServer.window_set_position(screen_pos + (screen_size - size) / 2)
	if OS.get_environment("SMOKE") != "":
		print("[SMOKE-WIN] mode=%d resolution=%s os_size=%s" % [mode,
			settings.get("resolution", "?"), str(DisplayServer.window_get_size())])


func damage_number(pos: Vector2, amount: float, crit := false) -> void:
	if main and main.has_method("spawn_damage_number"):
		main.spawn_damage_number(pos, str(int(amount)), crit)


func add_score(v: int) -> void:
	score += v
	score_changed.emit(score)


func register_kill(base_score: int) -> void:
	kills += 1
	combo += 1
	combo_t = COMBO_WINDOW
	combo_pop.emit(combo)
	add_score(int(base_score * (1.0 + (combo - 1) * 0.1)))


func add_xp(v: int) -> void:
	xp += v
	while xp >= xp_need:
		xp -= xp_need
		level += 1
		xp_need = 5 + (level - 1) * 4
		level_reached.emit(level)
	xp_changed.emit(xp, xp_need, level)


## 时钟道具：敌人减速 + 世界染蓝（main 里处理色调），BGM 变调由 main 做
func slowmo(duration: float, factor: float) -> void:
	if _slow_tween and _slow_tween.is_valid():
		_slow_tween.kill()
	enemy_speed_mult = factor
	# SPR44 裁-238：第 3 参 process_in_physics=true。原写法 `process_in_physics` 缺省＝false ⇒
	# 时钟道具的 `enemy_speed_mult` 复原拍挂在 idle 墙上，触发时刻随帧率漂（144Hz 机上比 60Hz
	# 机早约 2.4 倍的帧数落拍）。慢放的**时长语义**本来就是仿真秒，改物理拍后与 `slowmo_fx`
	# 的画面侧相差 ≤1 拍（裁-258 判 `slowmo_fx` 不跟搬，属表现层）。
	get_tree().create_timer(duration, false, true).timeout.connect(_slow_back)


func _slow_back() -> void:
	if _slow_tween and _slow_tween.is_valid():
		_slow_tween.kill()
	_slow_tween = create_tween()
	_slow_tween.tween_property(self, "enemy_speed_mult", 1.0, 0.6)


func fmt_time() -> String:
	var t := int(time)
	return "%02d:%02d" % [t / 60, t % 60]


## SPR105 票1 D：玩家用时钟格式化（与 `fmt_time()` 同形；⛔ 改动 `fmt_time()` 本体）
func fmt_run_clock() -> String:
	var t := int(run_clock)
	return "%02d:%02d" % [t / 60, t % 60]
