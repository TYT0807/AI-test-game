extends Node2D
## 主场景：地牢流转（房间/门/楼层）+ 竞技场搭建 + 相机 + BGM + 爆炸结算。

const PlayerScript := preload("res://scripts/player.gd")
const SlugScript := preload("res://scripts/slug.gd")
const BulletScript := preload("res://scripts/bullet.gd")
const TurretScript := preload("res://scripts/turret.gd")
const BombScript := preload("res://scripts/bomb.gd")
const ExplosionScript := preload("res://scripts/explosion.gd")
const PickupScript := preload("res://scripts/pickup.gd")
const ToxicCloudScript := preload("res://scripts/toxic_cloud.gd")
const PropScript := preload("res://scripts/prop.gd")
const SecretWallScript := preload("res://scripts/secret_wall.gd")
const MerchantScript := preload("res://scripts/merchant.gd")
const CrateScript := preload("res://scripts/crate.gd")
const DoorScript := preload("res://scripts/door.gd")
const ShopStandScript := preload("res://scripts/shop_stand.gd")
const HudScript := preload("res://scripts/hud.gd")
const DevOverlayScript := preload("res://scripts/dev_overlay.gd")
const UpgradePanelScript := preload("res://scripts/upgrade_panel.gd")
const ShrinePanelScript := preload("res://scripts/shrine_panel.gd")
const PrismWardenScript := preload("res://scripts/boss.gd")
const Boss2Script := preload("res://scripts/boss2.gd")
const Boss3Script := preload("res://scripts/boss3.gd")
const AllyScript := preload("res://scripts/ally.gd")
const AttackTellScript := preload("res://scripts/attack_tell.gd")
const FacelessScript := preload("res://scripts/faceless.gd")
const AnswerDirectorScript := preload("res://scripts/answer_director.gd")
const MerchantLedgerScript := preload("res://scripts/merchant_ledger.gd")

var _ally: Node2D = null  # kindred 印记的协战水晶（每局重生成）
const PCamHost := preload("res://addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd")
const PCam2D := preload("res://addons/phantom_camera/scripts/phantom_camera/phantom_camera_2d.gd")
const Upgrades := preload("res://scripts/upgrades.gd")
const Meta := preload("res://scripts/meta.gd")
const MenuScript := preload("res://scripts/menu.gd")
const Relics := preload("res://scripts/relics.gd")
const DungeonClass := preload("res://scripts/dungeon.gd")
## MG-PW1（GUARD-3）武器可用集基线：主理人 2026-11-17 在**干净工作树**实测给定
## （`production/sprint-36/SPR36_主理人裁定_G2与GUARD3基线与TA显示态.md` §2），⛔ 编程侧不自定基线。
## 本串已按 **T-A 之后**（u_mw_* 三节点 default:true）登记；T-A 当天实测 print 必须逐字含这七把。
## T-B1（14 把 bw_* 进 DEFS）与本批 S38 B1（6 把非弹幕族）确实让「无节点＝默认可用」的条目涌进这一路：
## **2026-11-18 主理人已按 S36 R-2 §2 ＋ S38 B1 核验 §三 重登为 35 条中的武器段 27 条**（`SPR38_主理人核验_B1.md`）。
## 🔴 本串记的是 **DEFS 成员资格**，⛔ 不得当作获取途径的证据——获取途径看 `Weapons.DROP_POOL` 与 V-E7 六条断言。
## 断言判的是**集合相等**，不依赖 DEFS 迭代序。
const META_WEAPON_POOL_BASELINE := [
	# S36 T-B1 的 14 把 Boss 专武（无 gate 节点＝默认可用，W3=A 的本意）
	"bw_prism_latch", "bw_seam_light", "bw_core_hammer", "bw_sixfold_ring", "bw_quiet_gauge",
	"bw_tide_gauge", "bw_clinkant_fang", "bw_slack_half", "bw_cinder_rake", "bw_red_dial",
	"bw_abyss_ledger", "bw_half_beat", "bw_black_silt", "bw_third_key",
	# S38 B1 的 6 把非弹幕族（DEFS 有条目、零获取途径：HP-6 靠 DROP_POOL 守，不靠这一路）
	"ml_cleaver", "ml_needler", "sp_thorn", "sh_bulwark", "th_kunai", "wd_whisper",
	# 基础法器四件套（S40-B 去火药枪化：rifle→zhushan / shotgun→liechi / railgun→guanglei / launcher→fushe）＋弹道三连＋mw_*（T-A 之后 default:true）
	"zhushan", "liechi", "guanglei", "fushe", "mw_swarm", "mw_arc", "mw_cluster",
	# S41 R99a §M-2 主理人重登 +2（ml_frostbite⇄wd_cinnifuse・DEFS 成员资格≠获取途径，下行红字口径不变）
	"ml_frostbite", "wd_cinnifuse",
]

const ARENA_W := 44
const ARENA_H := 28
const TILE := 16
const CAMPAIGN_FLOORS := 12
const WALL_COORD := Vector2i(3, 2)
const VOID_COORD := Vector2i(3, 0)
const HAZARD_COORD := Vector2i(2, 1)
const CABLE_COORD := Vector2i(2, 2)
const ZOOM := 3.0
const FLOOR_TINTS := [
	Color(1, 1, 1),
	Color(0.98, 0.99, 1.0),   # SPR105 票2 §三A：2 层蓝强偏色→中性微冷（主窗令面定值）
	Color(1.0, 0.97, 0.94),   # SPR105 票2 §三A：3 层红强偏色→中性微暖（1 层与 4/5 层不动）
	Color(1.04, 1.04, 1.06),
	Color(1.12, 1.05, 0.8),
]

var player: CharacterBody2D
var turret: Node2D
var entities: Node2D
var telegraphs: Node2D
# ── SPR48 留痕层（residue）・票 §二・⛔ 挂 entities（换房清场会成片灭掉）・⛔ 进存档・零 rng
const _RESIDUE_FRAMES_MAX := 60   # 兜底上界＝在册 `_DIE_DEADLINE 0.90 s` 的帧数换算・⛔ 新秒数常数（票 §二③）
var _residue_layer: Node2D = null      # z_index=-8・地板(-10)／墙(-9) 之上、entities(0) 之下
var _residue_records: Array = []       # 记录常在、节点随房（实稿决定三）
var _residue_pending: Array = []       # 待入画队列・只存 sp 引用・⛔ 保存 slug 引用（它 0.35 s 后就是自由对象）
var _residue_stat := {"deaths": 0, "jie_shou": 0, "mini": 0, "boss": 0, "no_tex": 0, "no_tex_fams": [], "no_sp": 0, "queue_drop": 0, "floor_clear": 0}
var _attack_tells: Dictionary = {}
var _r106_tell_checked := 0
var _r106_tell_failed := 0
var _r106_guard_checked := 0
var _r106_guard_failed := 0
var _r106_boss_checked := 0
var _r106_boss_failed := 0
# s512 T7：M2 痕阶／M1 掌讳／M4 香 三条探针的计数位（口径同 _r106_*：checked 入口复位、failed 只累加）
var _tr_checked := 0
var _tr_failed := 0
var _tb_checked := 0
var _tb_failed := 0
var _ic_checked := 0
var _ic_failed := 0
var hud: CanvasLayer
var upgrade_panel: CanvasLayer
var shrine_panel: CanvasLayer
var camera: Camera2D
var world_mod: CanvasModulate = null  # 弃用：兼容渲染器下会把世界压暗，改用 fx_rect
var _pcam: Node2D
var _fx_rect: ColorRect
var _fade_rect: ColorRect

var _floor_layer: TileMapLayer
var _wall_layer: TileMapLayer
# ── SPR105 票2 §三B：门洞门槛垫容器（z=-9・墙同层但豁口格无墙格）＋场外压暗收边容器（z=-10・
#    在 _bg_layer(-11) 之上・中心 704×448 严格透明不遮场内）＝固定 Node2D・跨房复用・⛔ 进 _room_nodes／entities ──
var _arena_trim_layer: Node2D = null
var _offmap_veil_layer: Node2D = null
var _offmap_veil_tex: ImageTexture = null
var _bgm: Array[AudioStreamPlayer] = []
var menu: CanvasLayer
var _bgm_track := -1
var _bgm_cur := 0
var _bgm_tw: Tween = null   # SPR105 票1 C：在飞的 BGM 淡出 tween（连切先 kill，防旧链尾 cur.stop 停掉新路）

var _trauma := 0.0
var _shake_clip_n := 0		# SPR101 票5 追加腿・震屏 offset 被界余量夹过的**拍数**（纯观测・⛔ 参与任何判据）
var _shake_clip_max := 0.0	# 被夹掉的最大一截（world px・同上）
var _shake_lo := Vector2.ZERO	# 本拍夹 offset 用的界盒下沿（现读・喂 `[SMOKE-SHOT-CAM]`・⛔ 手抄 160×90）
var _shake_hi := Vector2.ZERO	# 同上・上沿
var _off_live_n := 0		# 票5 追加腿・机理观测：`_process` 侧读到 `camera.offset` 非零的**帧数**（0 窗判"夹子写进去的值有没有活到渲染相"・纯观测）
var _off_live_max := 0.0	# 同上・非零 offset 的最大 L1（world px）
var _game_over := false
var _run_settled := false   # 本局是否已结算（防止死亡→重开交错导致重复入账）
var _boost_ticked := false  # 本局引导加成是否已递减（防止结算 + 回主菜单双减）
var _telegraphs := 0
var _smoke := false
var _smoke_frame := 0
var _bg_mip_probe := 0	# SPR99 票1b・`[SMOKE-BG-MIPS]` 的交卷帧号（0＝未交卷）・⛔ 每帧重打
var _s43_audio_done := false	# SPR43 音频接线探针只跑一次（单 §三 P0 判据），⛔ 每报一次染一行日志形状
var _smoke_door_repeat: Dictionary = {}   # BUG-001：按层记录同一过门重复次数
# ── SPR58 T051・headless 物理拍预算（甲）＋收口收据（乙）・依据＝票面 `7ca057ee` §三＋实施单 `93ecbdc7` §二 ──
# 🔴 四量皆情报面：⛔ 进任何在册硬门（实施单 §二.2／§三）・⛔ 当判据凑绿・⛔ 把 R 写成阈值门（裁①「丙 ⛔ 入主尺」）
var _smoke_tick_budget := 0     # 甲闸＝`SMOKE_TICK_BUDGET`・未设／空／非整数／≤0 ⇒ 不挂＝行为逐字照旧（既有腿零影响）
var _smoke_idle_cap := 0        # 外层保险申报值（照 `validate.gd:3761-3767` 同序现读）・⛔ 代引擎退出
var _smoke_pf_false := 0        # `Game.playing==false` 的物理拍＝`game_state.gd:191-192` 上 `Game.time` 不累加的那些拍
var _smoke_budget_done := false # 收据一车只印一行（⛔ 每拍重复印染日志形状・与 :123 `_s43_audio_done` 同理）
var _smoke_stall_pos: Vector2 = Vector2.ZERO
var _smoke_stall_t: float = 0.0
var _shop_bought := false
var _room_damaged := false  # 当前房间是否掉过血（无伤挑战用）
var _secret_bombed_dirs: Dictionary = {}  # SMOKE：本房间已炸过的秘密墙方向；逐帧逐个处理，避免同帧多次重建

# 地牢流转
var dungeon: Dungeon
var room_state := "cleared"  # enter / combat / cleared
var _transitioning := false
var _room_budget := 0
# ---- Sprint 4：挑战因子 / 残响共鸣 ----
var modifier := "none"
var enemy_hp_mult := 1.0
var enemy_speed_mult := 1.0
var abyss_hp_mult := 1.0
var abyss_speed_mult := 1.0
var abyss_dmg_mult := 1.0
var abyss_tier := 0
var campaign_complete := false
var _smoke_controller_mode := ""
var _smoke_controller_phase := ""
var _smoke_controller_floor := 0
var _smoke_controller_frames := 0
var _smoke_controller_gates := 0
var _smoke_controller_parries := 0
var _smoke_controller_wait := 0
var _smoke_controller_last_floor := -1
var _smoke_controller_last_room := Vector2i(999, 999)
var _smoke_controller_done := false
var _scr_prev_floor := 0                    # SPR74 票1・实战逐层账（campaign_real）
var _scr_prev_room := Vector2i(999, 999)    # SPR74 票1・实战换房卡点账（campaign_real）
const _SCR_STALL_FRAMES := 3600             # SPR74 票1・房间驻留 dump 位（≈27s 物理帧・只报不清）
var attack_echo_history: Array[Dictionary] = []
var diamond_mult := 1.0
var resonance := 0
var _resonance_step := 5
var _theme_rule := ""
var _bfs_warned := false
var _theme_t := 0.0
# S38 T-N N9（实稿 §3.4）：spear「无视正面甲」的**本帧旁路标志**，由 `player._swing()` 置位/清零。
# 🔴 它不是状态：近战结算是同步的一次函数调用，标志只在那次调用的栈内为真，函数返回前必被清掉。
#    ⛔ 持久化、⛔ 存进存档、⛔ 跨帧留活——V-B7 的边界态专门抓「紧接下一发普通子弹又按 armor 减伤」。
var _melee_pierce_armor := false
var _life_borrow_spawned := false
var _life_borrow_ghost: Node = null
var _room_spawned := 0
var _spawn_cd := 0.0
var _doors: Array = []
var auto_door_dir := Vector2i.ZERO  # 自动驾驶当前选定的过门方向（贴身卡住时兜底直触）
var _yi5_key := ""      # SPR79 乙5・绕未清精英房行为账边沿去重键（层+被绕格）
var _yi5_n := 0         # SPR79 乙5・绕行走廊次数（[SMOKE-AP] elite bypass 账）
var _yi5_forced_n := 0  # SPR79 乙5・必经还原进房次数（[SMOKE-AP] elite forced 账）
var _room_nodes: Array = []  # 门/装饰等房间级节点，换房时统一回收
var _squad_queue: Array = []  # F3 当前房的编队成员队列（空 = 走随机池）
var _squad_id := ""
var _shot_frames: Array = []
var _shot_idx := 0
# SPR98 票1 令③＝盾反瞬间钩子的三个私有计数（⛔ 进存档／E1 指纹・纯观测面）・形制逐字承 `_shot_frames`
var _ps_hot: Array = []		# 待拍队列・元素 = [due_physics_frame, parry_n, offset]
var _ps_last := 0			# 上一次看到的 `Player.parry_count`（沿变＝一次盾反）
var _ps_seq := 0			# 落盘序号（⛔ 靠它认"这张对应哪一拍"）
# 🔴 档位单位＝**物理拍**・⛔ 画面帧：闪白在 `_update_anim()`（物理路径）里每拍减 `FIXED_DT`，
#    而 headless 实测 `_smoke_frame`（画面帧）跑在物理拍的**两倍速**（edge proc=12/phys=14・
#    末档 proc=86/phys=44・S98B 现读）⇒ 拿画面帧排档会拍在一把别的尺上（v1 实测 off=8 那一拍
#    `flash` 还剩 0.01667＝档没走完）。`PARRY_FLASH_STEPS=5` ⇒ 可见 4 拍，取到 6 覆盖"亮→收"。
var _parry_shot_hook := ""	# 空＝钩子醒着（⛔ 删）・非空＝本件被谁接管
# 🔴 采样点＝game_main 自己的物理拍・**冲刷晚一拍**（`phys = due + 1`・见 `_parry_shot_tick()` 头注）：
#    本函数跑在 `player._physics_process` →`_update_anim()` **之前**（父先于子）・到点即读会拿到
#    "计时器已变、像素还停在上一拍"的早读态（v2 实测两种假象都有）・晚一拍才读到画完的呈现场。
#    ⛔ 拿本档表当"第几帧"读・档值是**排程拍**・落盘拍在行里的 `phys=`。
var _ps_offs := [0, 1, 2, 3, 4, 6]	# 沿变后第几**物理拍**取一张（末档须已过收拍点）
# SPR100 票3・hurt／dash **事件驱动**抓帧的私有计数（纯观测・⛔ 进存档／E1 指纹）・形制逐字承 `_ps_*`。
# 🔴 排程单位＝**物理拍**（同 `_ps_offs` 的理由）・档位沿变自 `player._anim_shot_edge.phys`（＝印
#    `[SMOKE-ANIM-PLAY]` 那一拍）・冲刷同样**晚一拍**（`phys = due + 1`）。
var _as_hot: Array = []		# 待拍队列・元素 = [due, seq, fam, anim, n, swing, t, off]
var _as_edge_phys := -1		# 上一次看到的沿戳 phys（沿变＝一次抢占）
var _as_seq := 0			# 事件序号（一张图对应哪一次抢占）・⛔ 拿文件名下标反推
var _as_saved := 0			# 落盘枚（⛔ 靠它认"这张是第几张"）
var _as_fams: Array = []		# 由 `SMOKE_SHOT_ON_ANIM=hurt,dash` 现读・空＝本件不醒
var _as_taken := {}			# 每族已排枚数（⛔ 无上限＝33 枚事件 ×3 档＝99 张图）
var _as_max := -1			# 每族上限・首拍现读 `SMOKE_SHOT_ON_ANIM_MAX`（缺省 2）
var _as_dir := ""			# SPR100 票4 件①・`SMOKE_SHOT_ON_ANIM_DIR` 的**首拍缓存**（⛔ 每拍查表）
var _as_dir_read := false	# 上条已读标志・false＝还没真要冲过一条
var _stall_last_kills := 0
var _stall_t := 0.0
var _scholar_floor_done := -1  # 博学印记：本层已发过首次清场奖励
# E 灾祸层（Sprint 12 §6.3）：每层 15% 触发一个负面灾祸，本层生效、换层清除
var _calamity := ""
var _calamity_floor := -1
var _calamity_frail_cut := 0
var _calamity_saved_diamond_mult := 1.0
## SPR44 裁-163：原 `_calamity_saved_ling_mult`（弹匣系数）→ 灵光回复系数。
var _calamity_saved_ling_mult := 1.0
var _calamity_theme_rule := ""     # S27 复合变体身份：施加瞬间快照主题派生结果，clear 只读它（禁现查 floor_num——陷阱 1：换层时 floor_num 已先自增）
const _OG_TOAST_TAG := "誓约遗赠"   # S27 批二：遗赠 toast 首词（D01 锚点；探针侧 _OG_TAG 须与本值逐字一致）
var _calamity_frail_ratio := 0.2   # S27：本层实际虚弱比例（文案按实值显示，见 _calamity_name / _frail_ratio）
var _calamity_speed_mult_applied := 1.0   # S31：frenzy 施加时实际倍率（文案只读快照，不读 live）
## SPR44 裁-163：原 `_calamity_ling_mult_applied`（弹匣系数）→ 改记**灵光回复系数**。
## 裁-112 把灾祸改绑到灵光回复量，弹匣/配额不再受灾祸影响。
var _calamity_ling_mult_applied := 1.0
## SPR44：灵光回复系数（灾祸 `scarce_ling` 生效时 = 0.7）。pickup.gd 拾取灵光时读它。
## 🔴 V-14／A-07 钉死「生效时回蓝 = LING_GAIN × 0.7」（SPR86 再档后 11.2＝16×0.7・原 8.4＝12×0.7・更早 5.6＝8×0.7）⇒ 系数取**平 0.7**，
##    原弹匣时代的岩浆 0.7 / 藤 0.65 / 默认 0.5 三档主题变体**不再保留**（见交付报告）。
var ling_mult := 1.0
var _calamity_forced := false  # SMOKE_CALAMITY：跳过 15% 概率强制触发
var _mod_enemy_speed_mult := 1.0   # S27 批三：modifier 贡献的敌速倍率（与主题贡献分离）
var _mod_diamond_mult := 1.0       # S27 批三：modifier 贡献的残响倍率（同上——live 值 = _mod_* + 主题 maxf）


func _ready() -> void:
	Game.main = self
	Game.reset()
	Upgrades.reset()
	_smoke = OS.get_environment("SMOKE") != "" or OS.get_environment("SMOKE_CAMPAIGN") != "" \
		or OS.get_environment("SMOKE_SIGNATURE") != "" or OS.get_environment("SMOKE_ENDING") != "" \
		or OS.get_environment("SMOKE_CAMPAIGN_REAL") != ""   # SPR74 票1・实战路（实施单 c814e346・⛔ 改 SMOKE_CAMPAIGN 原语义）
	Engine.time_scale = 2.0 if _smoke else 1.0
	# SPR58 T051・甲开关与外层保险申报值现读（⛔ 手抄＝G8・⛔ 写死 9000）。
	# 甲闸只在 `_smoke` 且预算 >0 时挂；其余一切取值（未设／空／非整数／≤0）⇒ 四量留零值＝既有腿零影响。
	# 🔴 外层保险申报照 `validate.gd:3761-3767` **同序**现读（cmdline `--quit-after` 优先・`SMOKE_RESIDUE_RULER` 兜底）
	#   ⇒ 收据里的 `idle_cap` 与留痕探针自报的「尺」永远同值同源，⛔ 两处各读一套。
	#   ⚠ 在册实证：三车 log 一致报 `尺源=env`（T46 `65d1f926`:663／w1 `3ef2ffb6`:602／w15 `a4a40977`:621）
	#   ⇒ cmdline 那路在本工程实际取不到 `--quit-after`，本量现实由 env 供值；两条路都留着＝与探针同因同治。
	if _smoke:
		var t51_tb := OS.get_environment("SMOKE_TICK_BUDGET")
		if t51_tb != "" and t51_tb.is_valid_int() and int(t51_tb) > 0:
			_smoke_tick_budget = int(t51_tb)
		var t51_cap := 0
		var t51_argv: PackedStringArray = OS.get_cmdline_args()
		for i in t51_argv.size() - 1:
			if String(t51_argv[i]) == "--quit-after":
				t51_cap = int(t51_argv[i + 1])
		if t51_cap == 0 and OS.get_environment("SMOKE_RESIDUE_RULER") != "":
			t51_cap = int(OS.get_environment("SMOKE_RESIDUE_RULER"))
		_smoke_idle_cap = t51_cap

	entities = Node2D.new()
	entities.y_sort_enabled = true
	add_child(entities)
	_residue_layer = Node2D.new()
	_residue_layer.name = "_ResidueLayer"
	_residue_layer.z_index = -8   # 票 §〇3・⛔ 挤进 _room_nodes（那族是换房回收的装饰）
	add_child(_residue_layer)
	telegraphs = Node2D.new()
	telegraphs.name = "AttackTelegraphs"
	add_child(telegraphs)

	player = PlayerScript.new()
	player.position = Vector2(ARENA_W, ARENA_H) * TILE * 0.5
	entities.add_child(player)
	player.died.connect(_on_player_died)
	player.damaged.connect(func(_amt: int) -> void:
		if room_state == "combat" and dungeon != null and dungeon.rooms.has(dungeon.current) \
				and String(dungeon.room(dungeon.current).get("kind", "")) == "challenge":
			_room_damaged = true)

	turret = TurretScript.new()
	entities.add_child(turret)
	turret.target = player

	_build_fx_layers()
	_build_camera()

	for i in 2:
		var p := AudioStreamPlayer.new()
		p.volume_db = -80.0
		add_child(p)
		_bgm.append(p)
	_switch_bgm(0, true)

	hud = HudScript.new()
	add_child(hud)
	upgrade_panel = UpgradePanelScript.new()
	add_child(upgrade_panel)
	upgrade_panel.chosen.connect(_on_upgrade_chosen)
	shrine_panel = ShrinePanelScript.new()
	add_child(shrine_panel)
	shrine_panel.chosen.connect(_on_shrine_chosen)

	Game.level_reached.connect(_on_level_up)

	# 启动自检：注册表/贴图/房间映射；F3 面板可随时看日志
	var problems := Validate.run()
	# SPR105 票1 A：自检期探针 Boss 的 boss_hp_changed 会点亮真 HUD 血条（V13/V14 后残留 val=180/max=360）⇒ 自检完毕即复位
	if is_instance_valid(hud):
		hud.reset_boss_hud()
	if _smoke:
		print("[SMOKE] validate problems=%d" % problems.size())
	add_child(DevOverlayScript.new())
	# SPR48・贴图约定装配探针（只读腿）・独立开关 SMOKE_ATTACH=1・⛔ 挂 _smoke：关主烟测时本腿须能单跑，否则＝静默无覆盖坑
	if OS.get_environment("SMOKE_ATTACH") != "":
		Validate.attach_probe()
	# SPR49・hurt 段注册自证腿（只读）・独立开关 SMOKE_HURT=1・§H427 实施票 §四・⛔ 挂 SMOKE_ATTACH（关装配探针时本腿须能单跑）
	if OS.get_environment("SMOKE_HURT") != "":
		Validate.hurt_probe()
	# SPR50 T020・三动作播放入口**触发面**自证腿（只读・含 await＝前置未齐时自己等 600 拍）・独立开关 SMOKE_ACT_TRIG=1・实施单 §一・⛔ 挂 SMOKE_ATTACH／SMOKE_HURT／_smoke（关别的探针时本腿须能单跑）・⛔ 入 ENVBASE 回归臂
	if OS.get_environment("SMOKE_ACT_TRIG") != "":
		Validate.act_trigger_probe()

	# 坑 7 回归：面板查一个不存在的图标 key，必须走 xicon 白图回退而不是直接查表抛错
	if _smoke and OS.get_environment("SMOKE_RG7") != "":
		var t: Texture2D = upgrade_panel._icon_for("__rg7_missing_key__")
		Dev.check(t != null, "rg7", "upgrade_panel 对不存在的图标 key 返回 null")
		print("[RG-7] upgrade_panel._icon_for(nonexistent) texture=%s" % ("ok" if t != null else "NULL"))
	# ---- SPR43 V-A 悬铃正名锁（单：SPR43_实施单_编程侧_正名墨笠与文案断言连带.md §3；措辞逐字取 V-A1／V-A2／V-A4）----
	# ⛔ 影响 rng、⛔ 写运行时状态：只回读 Relics.POOL／Upgrades.POOL／Data.FLAVOR 与面板取图。
	if _smoke:
		var bl_checked := 0
		var bl_failed := 0
		var bl_declared := 7
		var bl_drone: Dictionary = {}
		for bl_r in Relics.POOL:
			if str(bl_r.get("id", "")) == "drone":
				bl_drone = bl_r
		var bl_turret: Dictionary = {}
		for bl_u in Upgrades.POOL:
			if str(bl_u.get("id", "")) == "turret":
				bl_turret = bl_u
		var bl_old_hits := 0
		for bl_r2 in Relics.POOL:
			for bl_v1 in bl_r2.values():
				if str(bl_v1).contains("\u6e38\u706f"):
					bl_old_hits += 1
		for bl_u2 in Upgrades.POOL:
			for bl_v2 in bl_u2.values():
				if str(bl_v2).contains("\u6e38\u706f"):
					bl_old_hits += 1
		for bl_k in Data.FLAVOR:
			if str(Data.FLAVOR[bl_k]).contains("\u6e38\u706f"):
				bl_old_hits += 1
		var bl_icon: Texture2D = upgrade_panel._icon_for("drone")
		var bl_at: AtlasTexture = bl_icon as AtlasTexture
		var bl_icon_ok: bool = bl_at != null and bl_at.atlas == Assets.T_TURRET and bl_at.region == Assets.TURRET_FRAME_A
		var bl_cases := [
			[str(bl_drone.get("name", "<无>")) == "双悬铃",
				"V-A2 遗物 name 逐字「双悬铃」（实测 %s）" % str(bl_drone.get("name", "<无>"))],
			[str(bl_drone.get("desc", "<无>")) == "再悬一枚残响之铃",
				"V-A2 遗物 desc 逐字「再悬一枚残响之铃」（实测 %s）" % str(bl_drone.get("desc", "<无>"))],
			[str(bl_turret.get("name", "<无>")) == "悬铃调音",
				"V-A2 升级 name 逐字「悬铃调音」（实测 %s）" % str(bl_turret.get("name", "<无>"))],
			[str(bl_turret.get("desc", "<无>")) == "解锁 / 升级悬铃 Mk",
				"V-A2 升级 desc 逐字「解锁 / 升级悬铃 Mk」（实测 %s）" % str(bl_turret.get("desc", "<无>"))],
			[str(Data.FLAVOR.get("relics/drone", "<无>")) == "双悬铃。多一枚跟着。",
				"V-A2 手记 value 逐字「双悬铃。多一枚跟着。」（实测 %s）" % str(Data.FLAVOR.get("relics/drone", "<无>"))],
			[bl_old_hits == 0,
				"V-A1 旧名清零：遗物池／升级池／手记里旧名命中数 == 0（实测 %d）" % bl_old_hits],
			[bl_icon_ok,
				"V-A4 id 未动：_icon_for(drone) 仍回 Assets.T_TURRET ＋ TURRET_FRAME_A（实测 %s）" % ("ok" if bl_icon_ok else "漂移/NULL")],
		]
		for bl_c in bl_cases:
			bl_checked += 1
			if not Dev.check(bool(bl_c[0]), "s43bell", str(bl_c[1])):
				bl_failed += 1
		print("[SMOKE-S43-BELL] done checked=%d declared=%d failed=%d old_name_hits=%d self_consistent=%s" % [
			bl_checked, bl_declared, bl_failed, bl_old_hits, str(bl_checked == bl_declared)])

	if _smoke:
		# 固定种子可复现某张地图：SMOKE_SEED=12345
		var seed_env := OS.get_environment("SMOKE_SEED")
		if seed_env != "":
			Game.rng.seed = int(seed_env)
		print("[SMOKE] seed=%d" % Game.rng.seed)
		_smoke_hero_atlas_probe()   # SPR45 v4 §4-0・🔴 无条件跑（挂 SMOKE_FACING8 分支＝静默无覆盖）
	if _smoke and OS.get_environment("SMOKE_FACING8") != "":
		_smoke_facing8_probe()


	menu = MenuScript.new()
	add_child(menu)
	apply_ui_settings()

	# 验证钩（须在 start_run 之前：daily_mode 影响种子覆盖、calamity_forced 影响层数灾祸）
	if _smoke and OS.get_environment("SMOKE_DAILY") != "":
		Game.daily_mode = true
	if _smoke and OS.get_environment("SMOKE_CALAMITY") != "":
		_calamity_forced = true
	if OS.get_environment("SMOKE_SIGNATURE") != "":
		_smoke_controller_mode = "signature"
	elif OS.get_environment("SMOKE_ENDING") != "":
		_smoke_controller_mode = "ending"
	elif OS.get_environment("SMOKE_CAMPAIGN") != "":
		_smoke_controller_mode = "campaign"
	elif OS.get_environment("SMOKE_CAMPAIGN_REAL") != "":
		_smoke_controller_mode = "campaign_real"   # SPR74 票1・autopilot 真打：⛔ force-clear ⛔ 改伤害血量弹药 ⛔ 格挡/门闸自动化
	if _smoke_controller_mode != "":
		Game.run_mode = "campaign"
	start_run()

	if _smoke:
		player.autopilot = _smoke_controller_mode != "signature" and _smoke_controller_mode != "ending"
		player.control_locked = _smoke_controller_mode in ["signature", "ending"]
		player._immortal = OS.get_environment("SMOKE_DEATH") == ""
		if _smoke_controller_mode == "campaign_real":
			player._immortal = false   # SPR74 票1・实战局可死；⛔ 随之砍血（扣血块认 SMOKE_DEATH 本源＝原语义等价条件）
		if OS.get_environment("SMOKE_SAVE") != "":
			_test_save_roundtrip()
		if OS.get_environment("SMOKE_SHOTS") != "":
			for s in OS.get_environment("SMOKE_SHOTS").split(","):
				_shot_frames.append(int(s))
		if OS.get_environment("SMOKE_DEATH") != "" and not player._immortal:
			# SPR74 票1：条件加 SMOKE_DEATH 本源＝既有等价（_immortal⇔SMOKE_DEATH 空），⛔ 误伤 campaign_real 路（该路 _immortal=false 但不该砍血）
			player.max_hp = 1
			player.hp = 1
			# 每秒强制受击，直到死亡：验证死亡→结算→重开链路（单次探针会被过场锁操作吞掉）
			var death_probe := Timer.new()
			death_probe.wait_time = 1.0
			death_probe.autostart = true
			death_probe.timeout.connect(func() -> void:
				if is_instance_valid(player) and not player.dead:
					player.take_damage(1, player.global_position + Vector2.RIGHT)
				else:
					death_probe.queue_free())
			add_child(death_probe)
		player.bullet_dmg_mult = 10.0
		player.fire_rate_mult = 3.0
		player.extra_count = 2
		# SMOKE_BOSS 验证钩：火力 ×5 再提速，确保 Headless 预算内走完 Boss 房全链
		if OS.get_environment("SMOKE_BOSS") != "":
			player.bullet_dmg_mult = 50.0
		upgrade_panel.autopilot = true
		print("[SMOKE] autopilot on")
		# S-03 显示探针：强制非零状态值，验证 HUD 三个图标 + 数值确实刷新
		if OS.get_environment("SMOKE_STATUS") != "":
			player.shield_charges = 2
			player.chain_chance = 0.5
			player.poison_chance = 0.6
			print("[SMOKE] status probe: shield=2 chain=50% venom=60%")
		if OS.get_environment("SMOKE_META") != "" or OS.get_environment("SMOKE_META_POOL") != "" \
				or OS.get_environment("SMOKE_META_POOLASSERT") != "" \
				or OS.get_environment("SMOKE_META_UNLOCKTEST") != "" \
				or OS.get_environment("SMOKE_META_APPLY") != "" \
				or OS.get_environment("SMOKE_META_BUY") != "" \
				or OS.get_environment("SMOKE_META_SAVE") != "" \
				or OS.get_environment("SMOKE_META_CORRUPT") != "" \
				or OS.get_environment("SMOKE_META_RNGCOUNT") != "" \
				or OS.get_environment("SMOKE_META_QUIT") != "":
			_smoke_meta_probe()
		if OS.get_environment("SMOKE_CAL_THEME") != "":
			_smoke_cal_theme_probe()
		if OS.get_environment("SMOKE_LING") != "":
			# SPR44 切片一：蓝条与灵光断言套件。异步段要真等物理帧（拾取结算／吸附位移／HUD 跟手），
			# 口径同 SMOKE_MELEE／SMOKE_SWEEP ⇒ 走 call_deferred。
			# ⛔ 与 SMOKE_MELEE 同进程双跑：两条都要 `give_player_weapon` + 读写 `slot_mags` /
			#    `Player.melee_swings`，交错推进会把对方的计数吃掉 ⇒ 造错态要响，⛔ 静默跳过。
			if OS.get_environment("SMOKE_MELEE") != "":
				Dev.err("ling", "SMOKE_LING 与 SMOKE_MELEE 同进程双跑（武器槽与近战计数器互扰）⇒ 整条探针未跑")
			else:
				call_deferred("_smoke_ling_probe")
		if OS.get_environment("SMOKE_OATH_GRANT") != "":
			_test_oath_grant()
		if OS.get_environment("SMOKE_PURIFY_COST") != "":
			_test_purify_cost()
		if OS.get_environment("SMOKE_START_BUFFER") != "":
			_test_start_buffer()
		if OS.get_environment("SMOKE_S32_SHRINE") != "":
			_smoke_s32_shrine_probe()
		if OS.get_environment("SMOKE_SHRINE_CAL") != "":
			_smoke_shrine_cal_probe()
		if OS.get_environment("SMOKE_MELEE") != "":
			# Sprint 38 B1：非弹幕形态族运行期探针。异步段要真等物理帧，⛔ 在 _ready 里就地跑完
			call_deferred("_smoke_melee_probe")
		if OS.get_environment("SMOKE_SWEEP") != "":
			# Sprint 40 A 组：近战清扫漂浮弹幕运行期探针（同一理由走 call_deferred——S7 两条输入路径要真等物理帧）
			call_deferred("_smoke_sweep_probe")
		if OS.get_environment("SMOKE_PARRY") != "":
			# Sprint 40 C 组：盾三层窗口＋眩晕运行期探针。⛔ 与 SMOKE_SWEEP 同进程双跑——两条 await 链
			# 会交错推进、共用同一批战场实体与静态计数（parry_count / last_sweep_count 互相污染），
			# 所以这里造错态要**响**（Dev.err 进 [ERR] 计数面），⛔ 静默跳过让 run.sh 拿 rc=0 蒙过去。
			if OS.get_environment("SMOKE_SWEEP") != "":
				Dev.err("parry", "SMOKE_PARRY 与 SMOKE_SWEEP 同进程双跑（异步段交错）⇒ 整条探针未跑")
			else:
				call_deferred("_smoke_parry_probe")
		if OS.get_environment("SMOKE_R106_TELL") != "":
			call_deferred("_smoke_r106_tell_probe")
		if OS.get_environment("SMOKE_R106_GUARD") != "":
			call_deferred("_smoke_r106_guard_probe")
		if OS.get_environment("SMOKE_R106_BOSS") != "":
			call_deferred("_smoke_r106_boss_probe")
		if OS.get_environment("SMOKE_V12") != "" and OS.get_environment("SMOKE_TRACE_RANK") == "":
			# s514 D-7：SMOKE_V12 只是 V-12 像素腿的开关，本体长在痕阶探针里；单开＝整段静默零跑，
			# 造错态要响（口径同上面 SMOKE_PARRY×SMOKE_SWEEP），⛔ 让 run.sh 拿 rc=0 蒙过去
			Dev.err("trace", "SMOKE_V12 未伴 SMOKE_TRACE_RANK ⇒ V-12 像素腿整条未跑")
		if OS.get_environment("SMOKE_TRACE_RANK") != "" or OS.get_environment("SMOKE_TABOO") != "" \
				or OS.get_environment("SMOKE_INCENSE") != "":
			# s512 T7：三条探针同步跑、会清空敌人层并改玩家状态位，与既有异步探针同进程双跑必互相污染
			# ⇒ 造错态要响（口径同 SMOKE_PARRY×SMOKE_SWEEP），⛔ 静默跳过让 run.sh 拿 rc=0 蒙过去
			var t7_clash := ""
			for t7_env in ["SMOKE_MELEE", "SMOKE_SWEEP", "SMOKE_PARRY",
					"SMOKE_R106_TELL", "SMOKE_R106_GUARD", "SMOKE_R106_BOSS"]:
				if OS.get_environment(t7_env) != "":
					t7_clash = t7_env
			if t7_clash != "":
				Dev.err("trace", "痕阶探针与 %s 同进程双跑 ⇒ 整条探针未跑" % t7_clash)
			else:
				if OS.get_environment("SMOKE_TRACE_RANK") != "":
					call_deferred("_smoke_trace_rank_probe")
				if OS.get_environment("SMOKE_TABOO") != "":
					call_deferred("_smoke_taboo_probe")
				if OS.get_environment("SMOKE_INCENSE") != "":
					call_deferred("_smoke_incense_probe")
	if _smoke_controller_mode != "":
		_smoke_controller_start()


## SPR44 裁-245 门前提取证：从**盘上源码**回读 needle 落在哪个顶层 `func` 体内，用来钉住「这道
## 门挂在哪堵墙上」。⛔ 不写死入口名——写死的那条正是这个季度里躺着的错注释：`_smoke_ling_probe`
## 把音频门写成「`_physics_process:524`」，而 `:524` 其实在 `func _process` 体内（裁-244 已订正）。
## 门挪墙而文字不改，靠人读注释读不出来 ⇒ 让机检去读源码。needle 要求以 `\n` + 缩进开头，这样
## 传参处那串字面量不会被自己匹配到（实码行前面是真的换行＋制表符，字面量里是 `\n` 两个字符）。
## 手法沿用本项目既有先例：门禁本来就 `FileAccess.get_file_as_string` 回读源码做字面断言
## （`:955` 读 `attack_tell.gd` 断言它无自有 process 回调；`validate.gd` 的 `_slice(main_src, ...)`）。
## ⛔ 不计进任何 `declared`（`ad_declared` 恒 9（门形补票 改点二・步频门拆①②）、`_LING_DECLARED` 恒 21）——护栏不是被测对象。
func _spr44_gate_entry(needle: String, expect_fn: String) -> Dictionary:
	var res := {"fn": "", "line": 0, "wall": "NOT-FOUND", "ok": false}
	var src := FileAccess.get_file_as_string("res://scripts/game_main.gd")
	var li := src.find(needle)
	if li < 0:
		return res
	var head := src.substr(0, li + 1)
	var fi := head.rfind("\nfunc ")
	if fi >= 0:
		var nl := src.find("\n", fi + 6)
		res["fn"] = src.substr(fi + 6, nl - fi - 6) if nl > fi + 6 else src.substr(fi + 6)
	res["line"] = head.count("\n") + 1
	var fname := String(res["fn"]).split("(")[0].strip_edges()
	res["wall"] = "_physics_process（物理墙）" if fname == "_physics_process" \
		else ("_process（idle 墙）" if fname == "_process" else fname)
	res["ok"] = fname == expect_fn
	return res


## SPR43 音频接线 P0 探针（单 §三 判据／§四 V-C9／§六.1）：注册↔调用集差的**运行时侧**。
## 静态脚本只能看字面量键，本探针管两件事：① 两只新键真在表上且指向对的文件；② V-C10 的
## `Game.sfx_missing_hits` 在本进程真为 0（⛔ 靠"我 grep 过"判绿——grep 看不见变量键／三元式第二段）。
## ⛔ 写任何游戏状态、⛔ 碰 rng、⛔ 调 sfx()：只回读，一枪不开，免得探针自己挪动 E1 三指纹。
func _smoke_s43_audio_probe() -> void:
	if _s43_audio_done:
		return
	_s43_audio_done = true
	# 裁-245 门前提断言（⛔ 不占 `ad_declared` 计数——它是护栏、不是被验断言；那条恒为 9）：
	# 音频门挪墙而文字还说旧墙，这种错在本项目能躺一整季（`_smoke_ling_probe` 里那条就是）。
	# ⇒ 入口墙从盘上源码回读 + 两侧帧数各印；任一不成立＝取样窗口不对，整条探针不算数。
	var _ad_src := _spr44_gate_entry(
		"\n\t\tif not _s43_audio_done and Engine.get_physics_frames() >= 500:", "_process")
	var _ad_walk: int = player._step_walk_ticks if is_instance_valid(player) else -1
	if not bool(_ad_src.get("ok")) or Engine.get_physics_frames() < 500 or _ad_walk < 15:
		Dev.err("s43audio", (
			"SMOKE_S43_AUDIO 门前提不成立：入口=%s（源码行 %s，期望 _process）物理拍=%d（需 >=500）"
			+ "idle 帧=%d walk_ticks=%d（需 >=15；各车实测 92～345 ⇒ 按最坏值 ≥6× 裕度）⇒ 取样窗口不对，整条音频探针不算数，⛔ 记 PASS") % [
				str(_ad_src.get("wall")), str(_ad_src.get("line")), Engine.get_physics_frames(),
				_smoke_frame, _ad_walk])
		return
	print("[SMOKE-S43-AUDIO] gate entry=%s source_line=%s idle_frame=%d physics_frame=%d walk_ticks=%d" % [
		str(_ad_src.get("wall")), str(_ad_src.get("line")), _smoke_frame, Engine.get_physics_frames(), _ad_walk])
	var ad_checked := 0
	var ad_failed := 0
	# SPR98 票1 令②（键集逐键验）・🔴 措辞差照记：令面写「declared 键集 9→22」，但现读在册
	#   `declared=9` 是**断言枚数**、不是键枚数（`Assets.SFX` 一直有 22 枚键・在册只逐键验了
	#   suffix／footstep **两枚**，其余 20 枚只有"文件在盘＋有调用点"的源码面证据）。
	#   ⇒ 本窗落「每键一枚」＝9 枚在册 + 1 枚键数自锁 + 22 枚逐键＝**32**・⛔ 为凑"22"删在册断言
	#   ＝改判据（裁②点头的是断言覆盖面，不是那个数字本身）。
	var ad_declared := 32   # 门形补票 改点二（裁 I／D′）・步频门拆①②＝8→9・SPR98 令② 逐键＝9→32・自校验句随动
	var ad_keys: Array = Assets.SFX.keys()
	ad_keys.sort()	# ⛔ 依赖字典插入序＝键一挪位置，legs 的失败定位就漂
	var ad_suffix_res: Resource = Assets.SFX.get("suffix") as Resource
	var ad_power_res: Resource = Assets.SFX.get("powerup") as Resource
	var ad_step_res: Resource = Assets.SFX.get("footstep") as Resource
	var ad_step_path := "" if ad_step_res == null else str(ad_step_res.resource_path)
	var ad_suffix_path := "" if ad_suffix_res == null else str(ad_suffix_res.resource_path)
	# 步频账（口径 §五 新条：两个分母同条并印，⛔ 只报一个让读者自己对）：
	#   walk_ticks＝时钟真推进的拍（移动且动画是 walk_*）；moving_ticks＝所有移动拍（含开火时动画切到
	#   attack 而被冻结相位的拍）。hz_walk 是构造步频（≈1/周期），hz_moving 是玩家实际听到的密度。
	# raw delta 在 smoke 里被 Engine.time_scale=2.0 放大过（见 player.gd:181 E6 注），故 wall 口径单列。
	var ad_cycle: float = float(player._step_cycle)
	var ad_walk_sec: float = float(player._step_walk_ticks) * Game.FIXED_DT
	var ad_moving_sec: float = float(player._step_moving_ticks) * Game.FIXED_DT
	var ad_hz_walk := float(player._step_plays) / ad_walk_sec if ad_walk_sec > 0.0 else 0.0
	var ad_hz_moving := float(player._step_plays) / ad_moving_sec if ad_moving_sec > 0.0 else 0.0
	var ad_hz_ceiling := 1.0 / ad_cycle if ad_cycle > 0.0 else 0.0
	var ad_cycle_frames := int(round(ad_cycle * 60.0))
	var ad_cases := [
		[Assets.SFX.has("suffix"), "V-C9 suffix 已注册（SPR96 票1：独立件 sfx_suffix.wav・别名已退役）"],
		[ad_suffix_res != null and ad_suffix_path.ends_with("resources/audio/sfx_suffix.wav") and ad_suffix_res != ad_power_res,
			"V-C9 suffix 放的是自己那支件且不再与 powerup 同 Resource（实测 %s）%s" % [
				"null" if ad_suffix_res == null else ad_suffix_path,
				"" if ad_suffix_res != null and ad_suffix_path.ends_with("resources/audio/sfx_suffix.wav") and ad_suffix_res != ad_power_res else "⇒ 独立件断链"]],
		[Assets.SFX.has("footstep"), "V-C9 footstep 已注册（单 §二 取甲：孤儿件首次接线）"],
		[ad_step_path.ends_with("resources/audio/sfx_footstep.wav"),
			"footstep 放的是那支孤儿件本身（实测 %s）" % ad_step_path],
		[Game.sfx_missing_hits == 0,
			"V-C10 本进程未注册键命中数 == 0（实测 %d，键 %s）" % [Game.sfx_missing_hits, str(Game.sfx_missing_keys)]],
		[player._step_plays >= 1,
			"步频门① 真的在响：plays >= 1（实测 %d／行走 %.4f sim 秒／移动 %.4f sim 秒）" % [
				player._step_plays, ad_walk_sec, ad_moving_sec]],
		[ad_cycle > 0.0 and absi(player._step_plays - int(ad_walk_sec / ad_cycle)) <= 1,
			"步频门② 时长归一（裁 D′・floor 非 round・替代旧绝对阈值 3・⛔ 下调成 2）：|plays − floor(行走sim秒 ÷ cycle)| <= 1（实测 plays=%d／行走 %.4f sim 秒 ÷ cycle %.4f s → 预期=%d・Δ=%d）" % [
				player._step_plays, ad_walk_sec, ad_cycle, int(ad_walk_sec / ad_cycle), absi(player._step_plays - int(ad_walk_sec / ad_cycle))]],
		[ad_cycle > 0.0 and ad_hz_ceiling < 4.0 and ad_hz_walk < 4.0 and ad_hz_moving < 4.0,
			"⛔ 机关枪：构造上限 1/周期=%.2f Hz、行走秒=%.2f Hz、移动秒=%.2f Hz 三者皆 < 4.0（周期 %.3f s＝%d 物理帧）" % [
				ad_hz_ceiling, ad_hz_walk, ad_hz_moving, ad_cycle, ad_cycle_frames]],
		[player._step_plays < 2 or (player._step_gap_min >= ad_cycle_frames - 1 and player._step_suppressed == 0),
			"每步至少隔满一个步幅且无同帧叠声：gap_min=%d ≥ 周期帧 %d-1、suppressed=%d（gap=%d—%d plays=%d）" % [
				player._step_gap_min, ad_cycle_frames, player._step_suppressed,
				player._step_gap_min, player._step_gap_max, player._step_plays]],
		# 令② 自锁：⛔ 拿 `ad_keys.size()` 当 declared＝键掉一枚 declared 跟着变小・自校验照样绿＝空心。
		[ad_keys.size() == 22,
			"V-C9 注册键枚数 == 22（现读 %d・逐键覆盖条数的分母前提・实测键=%s）" % [ad_keys.size(), str(ad_keys)]],
	]
	for ad_c in ad_cases:
		ad_checked += 1
		if not Dev.check(bool(ad_c[0]), "s43audio", str(ad_c[1])):
			ad_failed += 1
	# ── 令② 逐键一枚（22 枚）・谓词四件＝非空／在 `resources/audio/` 下／扩展名是音容器／
	#    **路径独占**（两键共用一支＝别名复用回潮＝SPR96 票1 退役掉的那件事・运行面从没拦过）。
	var ad_seen := {}
	var ad_perkey_fail := 0
	for ad_k in ad_keys:
		var ad_key := str(ad_k)
		var ad_r: Resource = Assets.SFX.get(ad_key) as Resource
		var ad_p := "" if ad_r == null else str(ad_r.resource_path)
		var ad_ext := ad_p.get_extension().to_lower()
		var ad_dup := ad_p != "" and ad_seen.has(ad_p)
		if ad_p != "" and not ad_dup:
			ad_seen[ad_p] = ad_key
		var ad_ok: bool = ad_r != null and ad_p.begins_with("res://resources/audio/") \
				and (ad_ext == "wav" or ad_ext == "mp3") and not ad_dup
		ad_checked += 1
		if not Dev.check(ad_ok, "s43audio", (
			"V-C9 逐键 %s・res=%s・path=%s・ext=%s・独占=%s（⛔ 别名复用＝两键同一支件）" % [
				ad_key, "null" if ad_r == null else ad_r.get_class(), ad_p, ad_ext,
				("撞键于 %s" % str(ad_seen.get(ad_p, ""))) if ad_dup else "是"])
		):
			ad_failed += 1
			ad_perkey_fail += 1
	print(("[SMOKE-S43-AUDIO] done checked=%d declared=%d failed=%d walk_sec=%.4f expect_plays=%d expect_delta=%d missing_hits=%d missing_keys=%s "
		+ "step_plays=%d walk_ticks=%d moving_ticks=%d hz_ceiling=%.2f hz_walk=%.2f hz_moving=%.2f "
		+ "cycle=%.4fs/%df gap=%d—%d suppressed=%d vol_db=-9.0 time_scale=%.1f frame=%d self_consistent=%s "
		+ "sfx_keys=%d distinct_paths=%d perkey_fail=%d") % [
			ad_checked, ad_declared, ad_failed, ad_walk_sec, int(ad_walk_sec / ad_cycle) if ad_cycle > 0.0 else -1, absi(player._step_plays - int(ad_walk_sec / ad_cycle)) if ad_cycle > 0.0 else -1, Game.sfx_missing_hits, str(Game.sfx_missing_keys),
			player._step_plays, player._step_walk_ticks, player._step_moving_ticks,
			ad_hz_ceiling, ad_hz_walk, ad_hz_moving, ad_cycle, ad_cycle_frames,
			player._step_gap_min, player._step_gap_max, player._step_suppressed,
			Engine.time_scale, _smoke_frame, str(ad_checked == ad_declared),
			ad_keys.size(), ad_seen.size(), ad_perkey_fail])


## SPR58 T051・乙＝收口收据（票面 `7ca057ee` §三 裁①「乙 先立」＋裁② 准印 `physics_frames`／`playing` 假值拍数・实施单 §二.2）。
## 🔴 一律情报・⛔ 判据：本行 ⛔ 进任何在册硬门（实施单 §二.2／§三）・⛔ 当阈值门（裁①「丙 ⛔ 入主尺」）。
## 五数口径（全部现读・⛔ 手抄＝G8）：
##   `idle_frame`         ＝ `_smoke_frame`（`_process` 每调用一次 +1）＝**idle 帧**口径
##   `physics_frame`      ＝ `Engine.get_physics_frames()`（引擎自起的物理拍计数・与 S43-AUDIO 门同源同尺）
##   `ratio`              ＝ idle:phys（在册漂移带 2.136～2.414・`game_state.gd:166`／本件裁-236 注释块）
##   `game_time`          ＝ `Game.time`（仿真秒・`game_state.gd:193` 吃物理 delta ⇒ ＝真实秒×`time_scale`）
##   `playing_false_ticks` ＝ `Game.playing==false` 的物理拍（`game_state.gd:191-192` 在这些拍上 `return`
##                           ⇒ `Game.time` 不累加 ⇒ **拍数 ≠ game_time/delta**；本量正是把那条反推作废的实测项）
## 另附两枚**来历位**（⛔ 判据・只供本行自证是哪条路收的车）：`tick_budget`（0＝甲闸未挂＝引擎按 `--quit-after` 自退那一路）
##   与 `idle_cap`（外层保险申报值・与留痕探针自报的「尺」同源同序・见 `_ready`）。
func _smoke_budget_receipt() -> void:
	if _smoke_budget_done:
		return
	_smoke_budget_done = true
	var pf := Engine.get_physics_frames()
	var ratio := -1.0
	if pf > 0 and _smoke_frame > 0:
		ratio = float(_smoke_frame) / float(pf)
	print("[SMOKE-BUDGET] idle_frame=%d physics_frame=%d ratio=%.3f game_time=%.3f playing_false_ticks=%d tick_budget=%d idle_cap=%d" % [
		_smoke_frame, pf, ratio, Game.time, _smoke_pf_false, _smoke_tick_budget, _smoke_idle_cap])


## SPR44 裁-221 乙-3 ＋ 裁-236 #7/#8 ＋ 裁-248：玩法计时、创伤相机、自动驾驶节拍搬上**物理墙**。
## 为什么是物理墙（实测存档见 production/sprint-44 切片方案 §十一）：物理 **60.1 拍/真实秒**恒定
## （既不随 `Engine.time_scale`、也不随刷新率变），每拍 `delta = (1/60) × time_scale = 0.033333`
## （min=max=avg）＝**仿真秒**；idle 侧本机 **144.7 帧/真实秒**且随负载漂（同机两车 idle:phys 实测
## 2.384～2.411）⇒ 挂在 idle 墙上的一切计时与 rng 抽样次数都是帧率的函数（裁-236 的 #6/#7/#8
## 三族同根，本批搬 #7/#8，#6 另立单）。搬完的四条后果全部属裁-240 的基线重建，⛔ 别拿旧基线判红：
##   1. `_spawn_cd -= delta` 与 `_trauma - 2.4 * delta` 量纲是秒，语义不变，变的只是**落拍**量化成
##      恒定 1/30——`:4310` 一带触发后重置把余量丢弃，旧写法丢弃的相位随帧率变，新写法恒定。
##   2. `Game.fx_rng` 的两次抽样从「每 idle 帧」变「每物理拍」⇒ 下游依赖抽样次数的绝对值整体挪。
##   3. 父节点 `_physics_process` 先于子节点 ⇒ 生成／清场挪到实体自身物理步**之前**（裁-240）。
##   4. `_smoke_campaign_controller` 的 `_smoke_controller_frames`/`_wait` 是**拍计数**（裁-236 #8），
##      单位由 1/144.7 真实秒变 1/60 真实秒 ⇒ 自动驾驶节拍的仿真耗时 ×2.41，且输入喂给物理世界
##      早一拍；`wait` 常量按裁-249 **不缩放**（烟测脚手架参数，不是设计数值）。
## ⛔ `_tick_room` 的 `if/elif` 互斥整段搬、不拆（裁-221）。⛔ `_trauma * _trauma * 12.0` 的 `12.0`
## 本批不动（属裁-230 的 128 批）。
## SPR44 单β 6-B（裁-236 #6／裁-312）：本函数首行新挂的是 `_tick_hitstop()` 的**采样**——6-A 把 drain 搬进
## 物理墙后，采样若仍留在 `_process`，帧率依赖只是从「时长」挪到「相位」而没消除（它决定冻结的起止拍）。
## 原纪律逐条保留：⛔ 包住本体・⛔ 新字段当冻结状态位・⛔ rng・⛔ create_timer 承载玩法窗・🔴 `_smoke` 全程旁路。
func _physics_process(delta: float) -> void:
	# SPR58 T051・乙 计数＋甲 闸（🔴 一律情报・⛔ 判据）。放在本函数**首行**＝预算那一拍不再往下推本体，
	#   收据报的正是「跑满 N 拍」那一刻的状态；`Game`（autoload）的 `_physics_process` 在本函数之前跑
	#   ⇒ 此处读到的 `Game.playing`／`Game.time` 已含本拍（裁-240 后果 3「父节点先于子节点」的同源序）。
	# 计数在闸**外**＝甲闸未挂的跑也照数 ⇒ 收据五数每跑都有（实施单 §二.2「每跑收口印一行」）。
	# 甲＝分母改**物理拍**：`--quit-after` 数的是 idle 帧（本件 `_process` 每调用一次 +1），而 idle:phys 交换比
	#   随负载漂（同机同码同 seed 两车实测 2.370 vs 1.934・相差 22%・票面 §一.4）⇒ 固定帧预算交付的拍数与
	#   仿真秒不可复现。改以拍计 ⇒ `Engine.get_physics_frames()` 单调 +1 ⇒ 首达 N 即恰为 N ⇒ 两车同值。
	# ⛔ 不设／空／非整数／≤0 ⇒ 本闸不挂＝行为逐字照旧（既有腿零影响・实施单 §二.1）。
	if _smoke:
		if not Game.playing:
			_smoke_pf_false += 1
		if _smoke_tick_budget > 0 and Engine.get_physics_frames() >= _smoke_tick_budget:
			_smoke_budget_receipt()
			get_tree().quit()
			return
	_tick_hitstop()  # SPR44 单β 6-B（裁-236 #6／裁-312）：本行从 `_process` **搬来**（⛔ 两处都调＝同一拍翻两次 mode）——采样落拍由随帧率漂的 idle 帧换成恒定物理拍，顿帧起止不再「时长搬墙了、相位还在 idle」。尾部原纪律⛔ 变：⛔ 包住本体（本行之后的相机抖／`_tick_room`／探针照跑）・⛔ 新字段当冻结状态位・⛔ rng・⛔ create_timer 承载玩法窗・🔴 `_smoke` 全程旁路（见 `_tick_hitstop` 函数头）⇒ 本行在烟测里只读不翻。
	_trauma = maxf(0.0, _trauma - 2.4 * delta)
	if camera:
		var s := _trauma * _trauma * 12.0
		# SPR101 票5・追加腿（主窗 12-30 裁③＝**采 A**・按「钉位到界的余量」夹）・⛔ 采 B（内缩四界）：
		#   `limit_*` 夹的是相机**位置**、`offset` 是夹完之后再叠的（`_tools/spr101/probe/_cam_probe.gd`
		#   实测・headless・0 枚窗额度：B 组 `pos=(160,90) off=(-8,-6)` ⇒ center=`(152,84)` 已越出界盒
		#   [160,544]×[90,358]；C 组 `pos=(50,40) off=0` ⇒ center=`(160,90)`＝夹的确实是 pos；
		#   D 组 off=(9,9) ⇒ center=(169,99)＝**1 world px 对 1**・⛔ 无 zoom 系数）。
		#   ⇒ 贴边／贴角时震屏把视域推出 arena・露 clear 色（票1 实拍那张 7 行 left 竖条＝同一根因・
		#   `_mk_s101_clamp.py` 的 witness 样本 `camera=(336,89)` 越顶界恰 1 world px）。
		#   本腿只夹**越界的那一截**・每轴独立・余量内照原样抖・⛔ 改 `12.0`／`2.4`・
		#   ⛔ 动 rng＝两次 `randf_range` 仍按原次序先抽后夹（消费数不变 ⇒ E1 与 fx 流逐字不漂）。
		var off := Vector2(Game.fx_rng.randf_range(-s, s), Game.fx_rng.randf_range(-s, s))
		var half := camera.get_viewport_rect().size / camera.zoom / 2.0	# 现读・⛔ 手抄 160×90
		_shake_lo = Vector2(camera.limit_left, camera.limit_top) + half
		_shake_hi = Vector2(camera.limit_right, camera.limit_bottom) - half
		# 基准取**引擎夹过的 pos**（探针 C 组＝pos 出界时先夹回 lo/hi 再加 off）・⛔ 拿原始 pos 算余量
		#   （pos 已在界外时那样算会把余量算成负／放行越界方向）。本仓 pos 由 `_pcam` 同值四界夹过＝通常等值。
		var cp := Vector2(clampf(camera.position.x, _shake_lo.x, _shake_hi.x),
			clampf(camera.position.y, _shake_lo.y, _shake_hi.y))
		var clipped := Vector2(clampf(off.x, _shake_lo.x - cp.x, _shake_hi.x - cp.x),
			clampf(off.y, _shake_lo.y - cp.y, _shake_hi.y - cp.y))
		if clipped != off:
			_shake_clip_n += 1
			_shake_clip_max = maxf(_shake_clip_max,
				maxf(absf(clipped.x - off.x), absf(clipped.y - off.y)))
		camera.offset = clipped
	if not _game_over:
		_tick_room(delta)
		_tick_floor_theme(delta)
		_tick_break_hazard(delta)   # SPR51 C1・照票面：紧随 `_tick_floor_theme(delta)` 之后、`_game_over` 闸内（与 `_arena_event_tick` 闸外理由不同＝它带伤、不是收口行）
	_arena_event_tick()  # SPR50 §H513 三拍推进（放在 _game_over 闸外＝玩家恰在发生／残留之间阵亡也不吞掉收口行・空件即返）
	_tick_break_use_probe(delta)   # SPR51 C1・新腿探针（`SMOKE_BREAK_USE` 门内自驱・空件即返・⛔ 复用 SMOKE_ARENA）；闸外＝照 :606 `_arena_event_tick()` 三拍的理由不吞收口行
	_tick_cal_break_probe(delta)   # T026・钩一・新腿探针（`SMOKE_CAL_BREAK` 门内自驱・⛔ 复用 `SMOKE_BREAK_USE`／`SMOKE_ARENA`・H4）；闸外与计数独立同 :607 理由
	if _smoke:
		# SPR98 票1 令③：盾反瞬间钩子的**采样**挂在本块（＝与 `_parry_flash_t` 同一条时钟）・
		# ⛔ 留在 `_process`：headless 下 idle 比物理拍慢约一倍・档位会在**同拍批量冲刷**
		# （S98B v1 实测 n=2 的五档全落 `proc=27 phys=20`＝档没落在自己的拍上）・实拍同理漂。
		_parry_shot_tick()
		# SPR100 票3・hurt／dash 事件驱动抓帧（同一条物理拍时钟・同 `_parry_shot_tick` 的"⛔ 留 `_process`"
		# 理由）・`SMOKE_SHOT_ON_ANIM` 空即返＝对在册腿零影响。
		_anim_shot_tick()
		# 裁-236 #8：自动驾驶计数器改按物理拍累加（本行从 `_process` 搬来；⛔ 两处都调＝双驱动）
		_smoke_campaign_controller(delta)
		# SPR100 票4 件③：以下三条从 `_process` **搬来**（⛔ 两处都调＝双驱动・承同块里
		#   `_tick_hitstop`／`_smoke_campaign_controller` 的在册先例）・`delta` 由此＝定长拍。
		_smoke_shop_tick()
		_smoke_secret_tick()
		# BUG-001 断言：清场后坐标长时间几乎不动（纯 print，不产生 ERROR 行）
		if room_state == "cleared" and is_instance_valid(player):
			_smoke_stall_t += delta
			if _smoke_stall_t >= 10.0:
				if player.global_position.distance_to(_smoke_stall_pos) < 8.0:
					print("[SMOKE-LOOP] position nearly unchanged room=%s pos=%s" % [
						dungeon.current, player.global_position.round()])
				_smoke_stall_pos = player.global_position
				_smoke_stall_t = 0.0


func _process(delta: float) -> void:
	_residue_tick()   # SPR48 留痕入画巡检＝事件驱动・⛔ 新定时器・⛔ 门在 _smoke 内（玩家局也要入画）
	if _smoke:
		_smoke_frame += 1
		# SPR101 票5 追加腿・机理观测（⛔ 参与生产判定・⛔ 任何状态写）：addon
		# `phantom_camera_host.gd:341/:842` 每帧把 `camera_2d.offset` 归零＋叠 pcam 噪声（`:864`），
		# 故本计数在**渲染相**取 `camera.offset`＝证"physics 相夹过的值有没有活到这一帧"。
		# `live_n=0 而 clip_n>0` ⇒ 夹子写在被覆盖的那一相＝追加腿在本 build 里是**机理惰性**的（写进简报）・
		# `live_n>0` ⇒ 值真到了渲染相＝夹生效＝`over` 才有意义・⛔ 拿 `over=0` 单枚当已过。
		if camera != null:
			var live := absf(camera.offset.x) + absf(camera.offset.y)
			if live > 0.001:
				_off_live_n += 1
				_off_live_max = maxf(_off_live_max, live)
		# SPR43 音频接线探针：一车只印一行（⛔ 进 `% 150` 报告块，那会染 `[SMOKE] t=` 的日志形状）。
		# SPR44 裁-234 ＋ 裁-251 ＋ 裁-252 ＋ 裁-268：门条件 **idle 帧 → 物理拍**，取 **500**。换算⛔ 不取单点：
		#   旧门 `_smoke_frame >= 1200` 挂在 idle 墙，而 idle:phys 比**随机器与负载漂**——本机盘上本批前
		#   各车 `d_process/d_physics` = **3845～4346 ÷ 1800 = 2.136～2.414**（n=23，由 `_tmp/spr44_clockstats.py`
		#   现读各车 LING done 行落盘）⇒ 1200 idle 帧的等效拍区间 = 1200 ÷ [2.414, 2.136] = **[497, 562]**。
		#   取 500 落在区间**短端**（比 idle 最慢那辆车少采约一成真实秒），安全理由不是「500 ≈ 503.8」而是裕度：
		#   本门采步音，`walk_ticks` 各车实测 **92～345**（最差 melee 车 92／93），门槛按裁-261 只写
		#   `>= 15` ⇒ 按**最坏值**仍 **≥6×**（⛔ 写 `==` 某值＝恒红尺）。⛔ 取更高＝推后取样点、挤掉 LING 门 525。
		#   旧注释「本车末帧约 1593／`[SMOKE] t=53.1` ÷ 每 150 帧 2.5 sim 秒」是 idle 帧口径，随门换墙作废。
		#   单点参考（⛔ 别当常数——上一版本注释正是把它当成了常数）：4291/1800 = 2.384，见 `_tmp/spr44_hpbarj/`。
		# 裁-245 前提断言在 `_smoke_s43_audio_probe()` 首段：入口墙盘上回读 + 两侧帧数，不满足
		#   `Dev.err` 显式失败退出、⛔ 记 PASS。
		if not _s43_audio_done and Engine.get_physics_frames() >= 500:
			_smoke_s43_audio_probe()
		if OS.get_environment("SMOKE_REPRO_TRACE") != "" and _smoke_frame % 150 == 0:
			print("[SMOKE-META-EXTRA] repro frame=%d time=%.4f" % [_smoke_frame, Game.time])
		if OS.get_environment("SMOKE_DUMP") != "" and (_smoke_frame == 240 or _smoke_frame % 1200 == 0):
			_dump_entities()
		if _smoke_frame == 3000 and OS.get_environment("SMOKE_SAVE") != "":
			_test_save_roundtrip()
		# SPR101 票5・腿二 C4 时基电文（**新族一行**・⛔ 动在册任何族形制）：把「本拍 `_process` delta
		#   ÷ 定长 `Game.FIXED_DT`」摊开。立这行的理由＝作者反馈的"手感忽快忽慢"有两种病因・症状一样・
		#   现有族分不开：① 渲染拍本身漂（负载 ⇒ `delta` 抖）・② 拍子稳但仿真钟跳（`Game.time` 吃**物理**
		#   delta・而 smoke 把 `Engine.time_scale` 顶到 2.0 ⇒ 一条 `t=` 行同时被两件事染）。本行只读不写・
		#   ⛔ rng・⛔ 状态写・⛔ `get_tree()` 之外的引擎调用；采点＝首拍＋每 300 拍（⛔ 每拍一行＝染日志形状）・
		#   计数器 `_smoke_frame` 与 `[SMOKE] t=` 同一条 idle 钟（`+= 1` 在本块首行 ⇒ 首拍值＝1）。
		#   ⚠ 令面期望"ENVBASE 趟 k=2.000"＝按 `--fixed-fps 60` 的窗算的・headless 不锁帧 ⇒ 实测 k 会 <1
		#   （账与两趟实测都进简报 §C4・⛔ 拿"没到 2.000"判产品红＝这是尺的口径不是代码的错）。
		if _smoke_frame == 1 or _smoke_frame % 300 == 0:
			print("[SMOKE-TIME-BASE] delta=%.5f fixed=%.5f k=%.3f time_scale=%.1f" % [
				delta, Game.FIXED_DT, delta / Game.FIXED_DT, Engine.time_scale])
		if _smoke_frame % 150 == 0:
			print("[SMOKE] t=%.1f floor=%d room=(%d,%d) %s state=%s doors=%d kills=%d enemies=%d" % [
				Game.time, Game.floor_num, dungeon.current.x, dungeon.current.y,
				dungeon.room(dungeon.current).get("kind", "?"), room_state, _doors.size(),
				Game.kills, get_tree().get_nodes_in_group("enemies").size()])
			if _smoke_frame % 450 == 0:
				print("[SMOKE-CAM] player=%s camera=%s" % [
					player.global_position.round(), camera.get_screen_center_position().round()])
		if _smoke_frame % 900 == 0:
			for e in get_tree().get_nodes_in_group("enemies"):
				var enemy_variant: String = String(e.get("variant")) if e.get("variant") != null else "boss"
				var enemy_hp: float = float(e.get("hp")) if e.get("hp") != null else 0.0
				print("[SMOKE-E] %s hp=%.0f pos=%s" % [enemy_variant, enemy_hp, e.global_position.round()])
		# 击杀停滞探针：连续 8 秒没击杀且有敌人时， dump 敌情
		if Game.kills == _stall_last_kills:
			_stall_t += delta
		else:
			_stall_last_kills = Game.kills
			_stall_t = 0.0
		if _stall_t > 8.0 and not get_tree().get_nodes_in_group("enemies").is_empty():
			_stall_t = 0.0
			print("[SMOKE-STALL] player=%s room=%s state=%s" % [
				player.global_position.round(), dungeon.current, room_state])
			for e in get_tree().get_nodes_in_group("enemies"):
				var enemy_variant: String = String(e.get("variant")) if e.get("variant") != null else "boss"
				var enemy_hp: float = float(e.get("hp")) if e.get("hp") != null else 0.0
				var enemy_dead: bool = bool(e.get("dead")) if e.get("dead") != null else false
				print("[SMOKE-STALL]   %s hp=%.1f pos=%s dead=%s" % [
					enemy_variant, enemy_hp, e.global_position.round(), enemy_dead])
		# SPR99 票1b・两条腿各有自己的视力范围・各钉各的（S99F 实测：boot 处 `[SMOKE-BG-SAMPLE]` 在
		# `head=Windows` 下仍 `mips=0`・病因**不是**「没上传」也**不是**「赋值晚」＝**该字段压根不携带信息**：
		# `_probe_mips3.gd` 同进程造一个 CPU 侧确定有 8 级链的 `ImageTexture`・它照报 `mips=0 has=false`）：
		#   ・`img_mips=`＝`get_image()` 走**解码路径**＝CPU 侧・headless **也有视力**・1536×1024 的链
		#     ＝底图之外 **10 级**（0..10 共 11 级）・对照物 hero128／`瓦片`＝0・见 `_probe_mips2.gd`；
		#   ・`mips=`／`has_mip=`＝`Texture2D` **基类默认实现**・任何状态恒 0＝坏尺・⛔ 判红也 ⛔ 判绿（只登记・判定见 S99F-RJ）。
		# 本行只跑一次・`_bg_mip_probe` 非 0 即已交卷・⛔ 每帧染一行日志形状（`get_image()` 解一次底图）。
		if _bg_mip_probe == 0 and _smoke_frame >= 30 and is_instance_valid(_bg_layer) and _bg_layer.texture != null:
			_bg_mip_probe = _smoke_frame
			var _bg_img_probe: Image = _bg_layer.texture.get_image()
			print("[SMOKE-BG-MIPS] frame=%d filter=%d mips=%d has_mip=%s img_mips=%d img_has=%s head=%s" % [
				_smoke_frame, _bg_layer.texture_filter, _bg_layer.texture.get_mipmap_count(),
				_bg_layer.texture.has_mipmaps(),
				_bg_img_probe.get_mipmap_count() if _bg_img_probe != null else -1,
				_bg_img_probe.has_mipmaps() if _bg_img_probe != null else false,
				DisplayServer.get_name()])
		if OS.get_environment("SMOKE_SHOTS") != "" and not _shot_frames.is_empty():
			if _smoke_frame >= int(_shot_frames[0]):
				_shot_frames.pop_front()
				var img := get_viewport().get_texture().get_image()
				_smoke_shot_cam(_shot_idx, "fix")   # SPR101 票5 追加腿・归因行（⛔ 动上面在册那行与下面的 `SMOKE` print）
				img.save_png("D:/Create/Game/_tools/dungeon_shot_%d.png" % _shot_idx)
				_shot_idx += 1
				print("[SMOKE] shot saved at frame ", _smoke_frame)
		# SPR98 票1 令③：钩子的**采样**已搬到 `_physics_process` 的 `_smoke` 块（＝与拍子同钟・
		# ⛔ 留两处＝同一拍翻两次档＝双驱动・照 `_tick_hitstop`／`_smoke_campaign_controller` 在册先例）。
		# SPR100 票4 件③：两条 tick 与 BUG-001 停滞探针已**搬**进 `_physics_process` 的 `_smoke` 块
		#   （与拍子同钟・⛔ 留两处＝同一拍翻两次＝双驱动）・`_smoke_frame` 本体仍留在本函数＝它在
		#   本块 `SMOKE_REPRO_TRACE`／`SMOKE_DUMP`／`% 150` 报告／BG 探针那批 idle 门里当尺・本票⛔ 动那批门
		#   （超出票面射程＝照记候后）。


func _smoke_controller_start() -> void:
	if not _smoke or _smoke_controller_mode == "":
		return
	_smoke_controller_done = false
	if _smoke_controller_mode == "signature":
		_smoke_controller_floor = 4
		_smoke_controller_phase = "spawn"
		_smoke_controller_jump(4, "signature")
		print("[SMOKE-SIGNATURE] start floor=4")
	elif _smoke_controller_mode == "ending":
		_smoke_controller_phase = "run"
		_smoke_controller_jump(12, "answer")
		print("[SMOKE-ENDING] start floor=12")
	else:
		_smoke_controller_phase = "run"
		if _smoke_controller_mode == "campaign_real":
			_scr_prev_floor = Game.floor_num
			_scr_prev_room = dungeon.current if dungeon != null else Vector2i(999, 999)
			print("[SMOKE-CAMPAIGN-REAL] start mode=campaign_real floors=12")
		else:
			print("[SMOKE-CAMPAIGN] start mode=campaign floors=12")


func _smoke_campaign_controller(_delta: float) -> void:
	if not _smoke or _smoke_controller_mode == "" or _smoke_controller_done:
		return
	if dungeon == null or not is_instance_valid(player):
		return
	if Game.floor_num != _smoke_controller_last_floor or dungeon.current != _smoke_controller_last_room:
		_smoke_controller_last_floor = Game.floor_num
		_smoke_controller_last_room = dungeon.current
		_smoke_controller_frames = 0
		_smoke_controller_gates = 0
		_smoke_controller_parries = 0
	_smoke_controller_frames += 1
	if _smoke_controller_wait > 0:
		_smoke_controller_wait -= 1
		return
	match _smoke_controller_mode:
		"signature":
			_smoke_signature_controller()
		"ending":
			_smoke_controller_ending()
		"campaign":
			_smoke_controller_campaign()
		"campaign_real":
			_smoke_controller_campaign_real()


func _smoke_signature_controller() -> void:
	if _smoke_controller_phase == "spawn":
		if _smoke_controller_frames == 1:
			_spawn_batch("signature")
			var signature_id := String(dungeon.room(dungeon.current).get("signature_id", ""))
			print("[SMOKE-SIGNATURE] floor=%d id=%s budget=%d" % [
				_smoke_controller_floor, signature_id, _room_budget])
			_smoke_controller_phase = "clear"
	elif _smoke_controller_phase == "clear" and _smoke_controller_frames >= 6:
		_smoke_force_clear_current_room()
		_smoke_controller_phase = "wait"
	elif _smoke_controller_phase == "wait" and _smoke_controller_wait <= 0:
		if _smoke_controller_floor < 11:
			_smoke_controller_floor += 1
			_smoke_controller_phase = "spawn"
			_smoke_controller_jump(_smoke_controller_floor, "signature")
		else:
			_smoke_controller_finish("SIGNATURE", "count=8")


func _smoke_controller_ending() -> void:
	if String(dungeon.room(dungeon.current).get("kind", "")) != "answer":
		_smoke_controller_jump(12, "answer")
		return
	_smoke_controller_answer()


func _smoke_controller_campaign() -> void:
	if campaign_complete:
		_smoke_controller_finish("CAMPAIGN", "floors=12")
		return
	var kind := String(dungeon.room(dungeon.current).get("kind", ""))
	if Game.floor_num == 7 and kind == "boss":
		_smoke_controller_faceless()
		return
	if Game.floor_num == 12 and kind == "answer":
		_smoke_controller_answer()
		return
	if room_state == "combat" and _smoke_controller_frames >= 30:
		_smoke_force_clear_current_room()
		print("[SMOKE-CAMPAIGN] forced_clear floor=%d room=%s" % [Game.floor_num, dungeon.current])
		return
	if room_state == "cleared":
		var stairs := get_tree().get_first_node_in_group("stairs_target")
		if stairs != null:
			player.global_position = stairs.global_position
			return
		var door_pos := autopilot_door_target()
		if door_pos != Vector2.ZERO:
			player.global_position = door_pos
			if auto_door_dir != Vector2i.ZERO:
				use_door(auto_door_dir)


## SPR74 票1・实战 campaign 控制器（SMOKE_CAMPAIGN_REAL=1・实施单 c814e346）：
##   autopilot 真打・⛔ force_clear・⛔ 改伤害/血量/弹药・⛔ faceless 格挡与 answer 门闸自动化（那些＝smoke 口径）；
##   只保留导航辅助（楼梯/门传送＝与 campaign 同款・模拟玩家走路）。逐层上账・房间驻留只 dump 不清场。
##   终止：campaign_complete ⇒ DONE floors／死亡 ⇒ _on_player_died DONE died／帧上限 ⇒ 腿侧 RULER 兜底。
func _smoke_controller_campaign_real() -> void:
	if campaign_complete:
		_smoke_controller_finish("CAMPAIGN-REAL", "floors=%d t=%.1f kills=%d" % [
			Game.max_floor, Game.time, Game.kills])
		return
	if player.dead:
		return
	if Game.floor_num != _scr_prev_floor:
		print("[SMOKE-CAMPAIGN-REAL] floor=%d passed t=%.1f kills=%d" % [
			_scr_prev_floor, Game.time, Game.kills])
		_scr_prev_floor = Game.floor_num
	if dungeon.current != _scr_prev_room:
		_scr_prev_room = dungeon.current
	if room_state != "cleared":
		# 卡点定位：整 1×/3× 驻留预算各 dump 一枚（帧计数随换房重置＝每房至多两枚）・⛔ 在此清场或传送
		if _smoke_controller_frames == _SCR_STALL_FRAMES \
				or _smoke_controller_frames == _SCR_STALL_FRAMES * 3:
			var kind := String(dungeon.room(dungeon.current).get("kind", ""))
			print("[SMOKE-CAMPAIGN-REAL] stall floor=%d room=%s kind=%s state=%s alive=%d hp=%d/%d t=%.1f stage=%d" % [
				Game.floor_num, str(dungeon.current), kind, room_state,
				_smoke_alive_enemies(), player.hp, player.max_hp, Game.time,
				1 if _smoke_controller_frames == _SCR_STALL_FRAMES else 2])
		return
	var stairs := get_tree().get_first_node_in_group("stairs_target")
	if stairs != null:
		player.global_position = stairs.global_position
		return
	var door_pos := autopilot_door_target()
	if door_pos != Vector2.ZERO:
		player.global_position = door_pos
		if auto_door_dir != Vector2i.ZERO:
			use_door(auto_door_dir)


func _smoke_alive_enemies() -> int:
	var alive := 0
	for e in get_tree().get_nodes_in_group("enemies"):
		if is_instance_valid(e) and not e.is_queued_for_deletion():
			alive += 1
	return alive


func _smoke_controller_faceless() -> void:
	var faceless := _smoke_find_faceless()
	if faceless == null:
		return
	match String(faceless.state):
		"INTRO":
			faceless.frames = 1
			faceless._physics_process(1.0 / 60.0)
		"WINDUP", "ACTIVE":
			if _smoke_controller_parries < 3:
				faceless.apply_parry_punish("parry_strike")
				_smoke_controller_parries += 1
				if faceless.arms == 0:
					faceless.hp = minf(faceless.hp, faceless.max_hp * 0.5)
				faceless.recovery = 1
				print("[SMOKE-CAMPAIGN] faceless_parry=%d arms=%d" % [
					_smoke_controller_parries, faceless.arms])
		"RECOVERY":
			faceless.recovery = 1
			faceless._physics_process(1.0 / 60.0)
		"SHELL":
			faceless.frames = 1
			faceless._physics_process(1.0 / 60.0)


func _smoke_controller_answer() -> void:
	var director := _smoke_find_answer_director()
	if director == null:
		return
	match String(director.state):
		"PAGE":
			director._on_page_entered(player)
		"ECHO":
			director.beat = director.ECHO_BEATS - 1
			director.echo_clock = director.ECHO_BEAT_FRAMES - 1
			director._physics_process(1.0 / 60.0)
		"WINDUP":
			director.windup = 1
			director._physics_process(1.0 / 60.0)
			if director.state == "ACTIVE":
				director.apply_parry_punish("parry_strike")
				_smoke_controller_gates += 1
				print("[SMOKE-%s] gate=%d rules=%d" % [
					_smoke_controller_mode.to_upper(), _smoke_controller_gates, director.rules])
		"ACTIVE":
			director.apply_parry_punish("parry_strike")
			_smoke_controller_gates += 1
		"PUNISH", "RECOVERY":
			director.recovery = 1
			director._physics_process(1.0 / 60.0)
		"CHOICE":
			director.choose(0)
			if director.state == "PARASITIZED":
				if _smoke_controller_mode == "ending":
					_smoke_controller_finish("ENDING", "choice=accept")
				else:
					_smoke_controller_finish("CAMPAIGN", "floors=12")
		"PARASITIZED":
			if _smoke_controller_mode == "ending":
				_smoke_controller_finish("ENDING", "choice=accept")
			else:
				_smoke_controller_finish("CAMPAIGN", "floors=12")


func _smoke_controller_jump(floor_num: int, kind_name: String) -> void:
	Game.floor_num = floor_num
	Game.max_floor = maxi(Game.max_floor, floor_num)
	_clear_calamity_effects()
	_calamity = ""
	_apply_floor_theme()
	var frng := _floor_rng(floor_num)
	dungeon = DungeonClass.generate_campaign(floor_num, frng, 7 + floor_num)
	var coord := _smoke_room_coord(kind_name)
	if coord == Vector2i(999, 999):
		_smoke_controller_finish(_smoke_controller_mode.to_upper(), "missing_room=" + kind_name)
		return
	update_floor_sign()
	_enter_room(coord, Vector2i.ZERO)
	_smoke_controller_frames = 0


func _smoke_room_coord(kind_name: String) -> Vector2i:
	for coord in dungeon.rooms:
		if String(dungeon.rooms[coord].get("kind", "")) == kind_name:
			return coord
	return Vector2i(999, 999)


func _smoke_find_faceless() -> Node:
	for child in entities.get_children():
		if child is FacelessScript:
			return child
	return null


func _smoke_find_answer_director() -> Node:
	for child in entities.get_children():
		if child is AnswerDirectorScript:
			return child
	return null


func _smoke_force_clear_current_room() -> void:
	if not _smoke or dungeon == null:
		return
	exorcise_life_borrow_on_clear()
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if is_instance_valid(enemy) and not enemy.is_queued_for_deletion():
			enemy.remove_from_group("enemies")
			enemy.set_process(false)
			enemy.set_physics_process(false)
			enemy.visible = false
	_clear_attack_tells()
	_telegraphs = 0
	_smoke_controller_wait = 600 if String(dungeon.room(dungeon.current).get("kind", "")) == "boss" else 75
	if room_state == "combat":
		_room_cleared()


func _smoke_controller_finish(label: String, detail: String) -> void:
	if _smoke_controller_done:
		return
	_smoke_controller_done = true
	Game.playing = false
	_game_over = true
	print("[SMOKE-%s] DONE %s" % [label, detail])


## [S41-R99-H] 消费点：hitstop_t > 0 时冻结 entities 子树的行为步，相机/HUD/房间 tick 照走＝「渲染 UI 不停」。
## 载体＝entities.process_mode 自身（子树开关即状态位：零新增字段・零 rng・⛔ Engine.time_scale・⛔ create_timer・⛔ 计时器承载玩法窗）。
## 🔴 「零新增字段」的口径只管**冻结载体本身**（用 `process_mode` 当状态位，⛔ 另建 `is_frozen` 一类）；SPR44 单β §二新增的 `Game.hitstop_heavy` 是**命中强度携带件**、⛔ 冻结状态位，⛔ 属该口径的约束对象。依据：裁-300／裁-312。
## 只翻一个子树的 mode，⛔ 包住 _process 本体；本文件不持实体步进器（_tick_room 不推 entities），故这是不碰 bullet.gd 的唯一单文件形态。
## 🔴 _smoke 全程旁路：盾反/清扫探针的③帧计数面要真等物理帧（:7746 纪律），子树冻结会饿死 done 计数＝实施单 s329 明令不得影响的路径。
func _tick_hitstop() -> void:
	if _smoke or entities == null:
		return
	if Game.hitstop_t > 0.0:
		if entities.process_mode != Node.PROCESS_MODE_DISABLED:
			entities.process_mode = Node.PROCESS_MODE_DISABLED
	else:
		if entities.process_mode != Node.PROCESS_MODE_INHERIT:
			entities.process_mode = Node.PROCESS_MODE_INHERIT


## R106 AttackTell 接线：容器与 entities 平级；推进只接受攻击者 windup 的一拍。
func _attack_token(attacker: Node2D, attack_id: String) -> String:
	if not is_instance_valid(attacker) or attack_id == "":
		return ""
	return "%s:%d" % [attack_id, attacker.get_instance_id()]


func _begin_attack_tell(attacker: Node2D, attack_id: String, direction: Vector2, path := PackedVector2Array(), row_override: Dictionary = {}, preview_frames: int = 0) -> String:
	if telegraphs == null or not is_instance_valid(attacker):
		return ""
	if row_override.is_empty() and (not Data.ATTACKS.has(attack_id) or not Data.ATTACKS[attack_id] is Dictionary):
		return ""
	var row = row_override if not row_override.is_empty() else Data.ATTACKS[attack_id]
	if not row is Dictionary or String(row.get("shape", "none")) == "none":
		return ""
	var token := _attack_token(attacker, attack_id)
	if token == "" or _attack_tells.has(token):
		return ""
	var tell = AttackTellScript.new()
	if not tell.begin(token, attack_id, attacker.global_position, direction, path, row_override, preview_frames):
		tell.free()
		return ""
	telegraphs.add_child(tell)
	_attack_tells[token] = tell
	if attacker.is_in_group("enemies"):
		attack_echo_history.append({
			"id": attack_id, "range": float(row.get("range", 0.0)),
			"arc": float(row.get("arc", 0.0)), "width": float(row.get("width", 2.0)),
			"edge_tint": row.get("edge_tint", Color.WHITE),
			"edge_alpha": float(row.get("edge_alpha", 1.0)),
			"direction": direction, "path": path, "origin": attacker.global_position,
		})
		if attack_echo_history.size() > 3:
			attack_echo_history.pop_front()
	return token


func record_player_attack_echo(snapshot: Dictionary) -> void:
	var direction_value = snapshot.get("direction", Vector2.ZERO)
	if not direction_value is Vector2:
		return
	var direction: Vector2 = direction_value
	if direction.length_squared() <= 0.0001:
		return
	var path_value = snapshot.get("path", PackedVector2Array())
	var echo_path: PackedVector2Array = path_value if path_value is PackedVector2Array else PackedVector2Array()
	var origin_value = snapshot.get("origin", Vector2.ZERO)
	var echo_origin: Vector2 = origin_value if origin_value is Vector2 else Vector2.ZERO
	var tint_value = snapshot.get("edge_tint", Color.WHITE)
	var tint: Color = tint_value if tint_value is Color else Color.WHITE
	attack_echo_history.append({
		"id": String(snapshot.get("id", "player_attack")),
		"range": clampf(float(snapshot.get("range", 1.0)), 1.0, 240.0),
		"arc": clampf(float(snapshot.get("arc", 1.0)), 1.0, 360.0),
		"width": clampf(float(snapshot.get("width", 2.0)), 1.0, 8.0),
		"edge_tint": tint,
		"edge_alpha": clampf(float(snapshot.get("edge_alpha", 1.0)), 0.0, 1.0),
		"direction": direction,
		"path": echo_path,
		"origin": echo_origin,
	})
	if attack_echo_history.size() > 3:
		attack_echo_history.pop_front()


func _advance_attack_tell_from_windup(token: String, steps: int) -> int:
	## 调用契约：攻击者先把自己的 windup 递减 steps 拍，再调用本函数；hitstop 时两步都不发生。
	if steps != 1:
		return 0
	var tell = _attack_tells.get(token, null)
	if tell == null:
		return 0
	return tell._advance(token, 1)


func _advance_attack_tell_active(token: String, steps: int) -> int:
	if steps != 1:
		return 0
	var tell = _attack_tells.get(token, null)
	if tell == null:
		return 0
	return tell.advance_active(1)


func _lock_attack_tell_direction(token: String, direction: Vector2) -> void:
	var tell = _attack_tells.get(token, null)
	if tell != null:
		tell.lock_direction(direction)


func _end_attack_tell(token: String) -> bool:
	var tell = _attack_tells.get(token, null)
	if tell == null or not tell.end(token):
		return false
	_attack_tells.erase(token)
	if is_instance_valid(tell) and telegraphs != null and tell.get_parent() == telegraphs:
		telegraphs.remove_child(tell)
		tell.free()
	return true


func _clear_attack_tells() -> void:
	for token in _attack_tells.keys():
		_end_attack_tell(token)
	_attack_tells.clear()


## SMOKE_R106_TELL 骨架：模拟攻击者先减 windup，再推进 tell；不接真实命中或生产攻击者。
func _r106_tick_fake_attacker_windup(windup_left: int, token: String) -> int:
	assert(is_equal_approx(Game.FIXED_DT, 1.0 / 60.0), "R106 tell 必须共用 Game.FIXED_DT")
	var remaining := maxi(0, windup_left - 1)
	_advance_attack_tell_from_windup(token, 1)
	return remaining


func _r106_tell_assert(condition: bool, label: String) -> void:
	_r106_tell_checked += 1
	if condition:
		print("[SMOKE-R106-TELL] OK %s" % label)
	else:
		_r106_tell_failed += 1
		Dev.err("r106-tell", label)


func _smoke_r106_tell_probe() -> void:
	_r106_tell_checked = 0
	_r106_tell_failed = 0
	var rng_seed := Game.rng.seed
	var rng_state := Game.rng.state
	_r106_tell_assert(telegraphs != null and telegraphs.get_parent() == entities.get_parent() \
			and not entities.is_ancestor_of(telegraphs) and not telegraphs.is_ancestor_of(entities), \
			"telegraphs 与 entities 平级")
	var source := FileAccess.get_file_as_string("res://scripts/attack_tell.gd")
	var code := Validate._strip_comments(source)
	_r106_tell_assert(not code.contains("func _process(") and not code.contains("func _physics_process("), \
			"AttackTell 无自有 process 回调")
	_r106_tell_assert(not code.contains("delta") and not code.contains("create_timer") \
			and not code.contains("Engine.time_scale") and not code.contains("Game.rng"), \
			"AttackTell 无第二时钟与 rng")
	var fake_attacker := Node2D.new()
	entities.add_child(fake_attacker)
	_r106_tell_assert(_attack_token(fake_attacker, "dash") == "dash:%d" % fake_attacker.get_instance_id(), \
			"attack token = id + 发起实例 id")
	var cases := ["dash", "sweep", "blast", "overhead", "echo"]
	for attack_id in cases:
		var row: Dictionary = Data.ATTACKS[attack_id]
		var path := PackedVector2Array()
		if attack_id == "echo":
			path = PackedVector2Array([fake_attacker.global_position + Vector2(-80, 20), \
					fake_attacker.global_position + Vector2(0, -20), fake_attacker.global_position + Vector2(90, 10)])
		var token := _begin_attack_tell(fake_attacker, attack_id, Vector2.RIGHT, path)
		var tell = _attack_tells.get(token, null)
		_r106_tell_assert(tell != null and tell.visible and tell.shape == String(row["shape"]), \
				"%s begin 五形状可见" % attack_id)
		_r106_tell_assert(tell != null and tell.advanced_frames == 0 and tell.phase == "windup" \
				and tell.windup_frames == int(row["tell_frames"]), "%s 初始 windup" % attack_id)
		var initial_frames := int(row["tell_frames"])
		var left := initial_frames
		var synchronized := true
		for step in range(1, initial_frames + 1):
			left = _r106_tick_fake_attacker_windup(left, token)
			if tell.advanced_frames != step:
				synchronized = false
			if step < initial_frames and tell.phase != "windup":
				synchronized = false
			if step == initial_frames and tell.phase != "active":
				synchronized = false
		_r106_tell_assert(synchronized and left == 0 and tell.advanced_frames == initial_frames \
				and tell.phase == "active", "%s windup 与 tell 同拍递减" % attack_id)
		var before_wrong: int = tell.advanced_frames
		var wrong := _advance_attack_tell_from_windup(token + ":wrong", 1)
		_r106_tell_assert(wrong == 0 and tell.advanced_frames == before_wrong, "%s 错 token 不推进" % attack_id)
		var extra := _advance_attack_tell_from_windup(token, 1)
		_r106_tell_assert(extra == 0 and tell.advanced_frames == initial_frames, "%s active 不借 windup 推进" % attack_id)
		_r106_tell_assert(tell.active_frames == int(row["active_frames"]) \
				and tell.recovery_frames == int(row["recovery_frames"]) \
				and is_equal_approx(float(initial_frames) * Game.FIXED_DT, float(initial_frames) / 60.0), \
				"%s active/recovery 元数据与 FIXED_DT" % attack_id)
		_r106_tell_assert(not _end_attack_tell(token + ":wrong") and _end_attack_tell(token) \
				and not _attack_tells.has(token), "%s end 清理" % attack_id)
	var before_invalid := _attack_tells.size()
	var invalid := _begin_attack_tell(fake_attacker, "__missing__", Vector2.RIGHT)
	_r106_tell_assert(invalid == "" and _attack_tells.size() == before_invalid, "未知 attack id 拒绝")
	var first := _begin_attack_tell(fake_attacker, "dash", Vector2.RIGHT)
	var second := _begin_attack_tell(fake_attacker, "sweep", Vector2.RIGHT)
	var made_two := first != "" and second != "" and _attack_tells.size() == 2
	_clear_attack_tells()
	_r106_tell_assert(made_two and _attack_tells.is_empty() and telegraphs.get_child_count() == 0, "clear 清独立容器")
	fake_attacker.free()
	_r106_tell_assert(Game.rng.seed == rng_seed and Game.rng.state == rng_state, "零 Game.rng 消费")
	var declared := 42
	print("[SMOKE-R106-TELL] done checked=%d declared=%d failed=%d shapes=5 phase=windup/active/recovery-metadata rng=unchanged" % [
		_r106_tell_checked, declared, _r106_tell_failed])

## R106 探针源码切片：避免探针自身的禁止词字面量污染被测函数判定。
func _r106_source_segment(source: String, head: String, next_head: String) -> String:
	var start := source.find(head)
	var end := source.find(next_head, start + head.length())
	return source.substr(start, end - start) if start >= 0 and end > start else ""


func _r106_guard_assert(condition: bool, label: String) -> void:
	_r106_guard_checked += 1
	if condition:
		print("[SMOKE-R106-GUARD] OK %s" % label)
	else:
		_r106_guard_failed += 1
		Dev.err("r106-guard", label)


## SMOKE_R106_GUARD 骨架：静态结构 + 注册表策略；运行时效果归 #108 隔离趟。
func _smoke_r106_guard_probe() -> void:
	_r106_guard_checked = 0
	_r106_guard_failed = 0
	var player_source := FileAccess.get_file_as_string("res://scripts/player.gd")
	var bullet_source := FileAccess.get_file_as_string("res://scripts/bullet.gd")
	var main_source := FileAccess.get_file_as_string("res://scripts/game_main.gd")
	var scan := _r106_source_segment(player_source, "func _update_shield_scan(", "func _settle_parry(")
	var auto_bullet := _r106_source_segment(player_source, "func _settle_auto_guard(", "func _update_shield_scan(")
	var auto_contact := _r106_source_segment(player_source, "func _settle_auto_contact(", "func _settle_auto_guard(")
	var settle_block := _r106_source_segment(player_source, "func _settle_block(", "func _shield_spark(")
	var settle_parry := _r106_source_segment(player_source, "func _settle_parry(", "func _settle_block(")
	var setup := _r106_source_segment(bullet_source, "func setup(", "func is_sweepable(")
	var hit := _r106_source_segment(bullet_source, "func _handle_hit(", "func _nearest_enemy(")
	_r106_guard_assert(String(Data.ATTACKS["contact"]["guard_policy"]) == "auto", "contact 自动策略")
	_r106_guard_assert(String(Data.ATTACKS["dash"]["guard_policy"]) == "none" \
			and String(Data.ATTACKS["blast"]["guard_policy"]) == "none", "红招不自动防")
	_r106_guard_assert(String(Data.ATTACKS["parry_strike"]["guard_policy"]) == "parry", "白招只手动")
	_r106_guard_assert(scan.count("if not b.is_sweepable():") == 1, "敌弹普通判据单源")
	_r106_guard_assert(not scan.contains("Game.rng") and not scan.contains("create_timer"), "敌弹防御零 rng 与独立计时器")
	_r106_guard_assert(scan.find("_settle_parry(b, k_in_raise)") < scan.find("_settle_auto_guard(b)"), "手动完美先于自动")
	_r106_guard_assert(auto_bullet.contains("_settle_block(b)") and not auto_bullet.contains("parry_count"), "敌弹自动复用 BLOCK 且零 parry")
	_r106_guard_assert(settle_block.contains("var after := int(float(raw) * BLOCK_MULT)") \
			and settle_block.contains("if after > 0:"), "BLOCK_MULT 与 0 点守卫不变")
	_r106_guard_assert(auto_contact.contains("var after := int(float(raw) * BLOCK_MULT)") \
			and auto_contact.contains("if after > 0:") and not auto_contact.contains("parry_count"), "接触自动零返还且 0 点不受伤")
	_r106_guard_assert(not settle_parry.contains("auto_guard_count"), "手动盾反不写自动计数")
	_r106_guard_assert(player_source.contains("static var auto_guard_count := 0"), "auto_guard_count 独立只读账")
	_r106_guard_assert(player_source.contains("func take_damage_from(dmg: int, from_node: Node, attack_id := \"\")") \
			and player_source.contains("_attack_id := \"\") -> void:"), "两个受伤入口可选 attack id")
	_r106_guard_assert(bullet_source.contains("var attack_id := \"\"") and hit.contains("null, attack_id"), "Bullet 传递 attack id")
	_r106_guard_assert(not setup.contains("attack_id") and setup.contains("cluster_v := 0) -> void:"), "Bullet.setup 17 参位未加")
	_r106_guard_assert(main_source.contains("hurt_player: bool, attack_id := \"\") -> void:") \
			and main_source.contains("tint := Color(0.8, 0.45, 1.0), attack_id := \"\") -> void:"), "explode/spawn 可选 attack id")
	_r106_guard_assert(player_source.contains("const BLOCK_MULT := 0.5"), "BLOCK_MULT 占位值不变")
	var declared := 16
	print("[SMOKE-R106-GUARD] done checked=%d declared=%d failed=%d manual_first=True special_auto=False runtime=UNEXECUTED" % [
		_r106_guard_checked, declared, _r106_guard_failed])


func _r106_boss_assert(condition: bool, label: String) -> void:
	_r106_boss_checked += 1
	if condition:
		print("[SMOKE-R106-BOSS] OK %s" % label)
	else:
		_r106_boss_failed += 1
		Dev.err("r106-boss", label)


## SMOKE_R106_BOSS 骨架：首片只登记后续 C 切片阶段机入口，不冒充三阶段运行证据。
func _smoke_r106_boss_probe() -> void:
	_r106_boss_checked = 0
	_r106_boss_failed = 0
	var source := FileAccess.get_file_as_string("res://scripts/boss.gd")
	_r106_boss_assert(source.contains("INTRO") and source.contains("ACTIVE") and source.contains("PHASE_2") \
			and source.contains("PHASE_3") and source.contains("DYING"), "既有五阶段枚举")
	_r106_boss_assert(source.contains("func _enter_phase(") and source.contains("func _pulse_theme("), "阶段/主题脉冲入口在场")
	_r106_boss_assert(source.contains("func apply_stun("), "通用 stun 空实现入口保留")
	_r106_boss_assert(Data.CODEX_BOSS_NAMES.has("prism_warden") and Data.CODEX_BOSS_NAMES.has("pyrothalassian") \
			and Data.CODEX_BOSS_NAMES.has("third_boss"), "三主题 Boss id 保持")
	_r106_boss_assert(Data.ATTACKS.has("dash") and Data.ATTACKS.has("blast") and Data.ATTACKS.has("parry_strike"), "首片攻击合同可供 C 切片复用")
	var declared := 5
	print("[SMOKE-R106-BOSS] done checked=%d declared=%d failed=%d phase_runtime=UNEXECUTED pending=C-slice" % [
		_r106_boss_checked, declared, _r106_boss_failed])


## SMOKE_TRACE_RANK／SMOKE_TABOO／SMOKE_INCENSE（s512 T7）：三条探针全部同步无 await。
## s514 D-7 破例：痕阶探针里挂 SMOKE_V12 才跑的 V-12 像素腿有 await 段（跨 216 帧）。现网 46 套 canon
## 命令不带 SMOKE_V12 ⇒ 整段跳过 ⇒ 三条探针对现网的同步语义与 declared=64 逐字不变（SPR44 前是 58）。
## ⛔ print 门控字典原文（验收面要求 `ok=false` 计数恒 0）：读数一律经 _tr_shot／_tb_shot 压成一行。
## 判定只读 TraceRank／讳表／香位（口径 V-06）：探针是调用方，⛔ 在第二处重算阶。

func _tr_assert(condition: bool, label: String) -> void:
	_tr_checked += 1
	if condition:
		print("[SMOKE-TRACE_RANK] OK %s" % label)
	else:
		_tr_failed += 1
		Dev.err("trace-rank", label)


func _tb_assert(condition: bool, label: String) -> void:
	_tb_checked += 1
	if condition:
		print("[SMOKE-TABOO] OK %s" % label)
	else:
		_tb_failed += 1
		Dev.err("taboo", label)


func _ic_assert(condition: bool, label: String) -> void:
	_ic_checked += 1
	if condition:
		print("[SMOKE-INCENSE] OK %s" % label)
	else:
		_ic_failed += 1
		Dev.err("incense", label)


## 门控结果读数：ok|feel|amount（⛔ 原样打印字典——ok=false 子串会污染验收计数）
func _tr_shot(res: Dictionary) -> String:
	return "%s|%s|%s" % [str(bool(res.get("ok", false))), String(res.get("feel", "")), str(float(res.get("amount", 0.0)))]


## 点名结果读数：hit|feel（本件返回键＝"hit"，⛔"ok"）
func _tb_shot(res: Dictionary) -> String:
	return "%s|%s" % [str(bool(res.get("hit", false))), String(res.get("feel", ""))]


## 伤害数字容器计数（s512 D-2）：只数 spawn_damage_number 落的那批 Label——game_main 直接子节点里
## z_index==60 的 Label（全仓唯一置位点＝spawn_damage_number 内的 `l.z_index = 60`；game_main 内该函数
## 独占 `Label.new()`），⛔ 全仓 Label 扫。⛔ 钉行号（本件插 18 行就会把指针带腐）。
## text_filter != "" 时再按文本等值收窄（(a) 腿的「0」计数用它）。
func _tr_dmgnum_count(text_filter := "") -> int:
	var n := 0
	for c in get_children():
		if c is Label and (c as Label).z_index == 60 \
				and (text_filter == "" or String((c as Label).text) == text_filter):
			n += 1
	return n


## V-12 当前帧贴图（s514 D-7）：AnimatedSprite2D 本身不暴露 get_frame_texture，取贴图要走 sprite_frames。
## 无帧表／动画名不存在返回 null，由调用方判红。
func _v12_frame_tex(spr: AnimatedSprite2D) -> Texture2D:
	var sf := spr.sprite_frames
	if sf == null or not sf.has_animation(spr.animation):
		return null
	var idx: int = clampi(spr.frame, 0, sf.get_frame_count(spr.animation) - 1)
	return sf.get_frame_texture(spr.animation, idx)


## V-12 拍摄几何（s514 D-7）：靶 sprite 的显示区换算到画框像素（ZOOM=3.0 已在 viewport 的 canvas 变换里）。
## AnimatedSprite2D 继承 Node2D 而非 Sprite2D，CanvasItem.get_rect() 对它返回空矩形，故几何自算：
##   当前帧贴图尺寸 × centered/offset/scale ＋ global_transform ＋ viewport canvas 变换。
## 取不到（节点失效／无 sprite／无帧）返回 Rect2(-1,-1,0,0) 让 V-12③ 判红，⛔ 静默兜成可用值。
func _v12_screen_rect(node: Node2D) -> Rect2:
	if node == null or not is_instance_valid(node):
		return Rect2(-1, -1, 0, 0)
	var spr := node.get("sprite") as AnimatedSprite2D
	if spr == null:
		return Rect2(-1, -1, 0, 0)
	var tex := _v12_frame_tex(spr)
	if tex == null:
		return Rect2(-1, -1, 0, 0)
	var sz := Vector2(tex.get_size())
	var origin := -sz * 0.5 if bool(spr.centered) else Vector2.ZERO
	origin += spr.offset
	var xform := get_viewport().get_canvas_transform() * spr.global_transform
	var c0: Vector2 = xform * origin
	var c1: Vector2 = xform * (origin + sz)
	return Rect2(c0, c1 - c0)


## V-12 靶位指纹（s514 D-7）：每次拍照／打击前落一串"外观恒等"证据——当前帧贴图、缩放、染色、朝向、
## 动画帧、坐标、画框 rect，供离线侧证明乙／甲／丁三态之间除了阶没有第二个自变量。
func _v12_pose(node: Node2D) -> String:
	if node == null or not is_instance_valid(node):
		return "靶=INVALID"
	var spr := node.get("sprite") as AnimatedSprite2D
	if spr == null:
		return "靶=NO_SPRITE"
	var tex := _v12_frame_tex(spr)
	return "variant=%s 帧图=%s 帧图尺=%s centered=%s scale=%s mod=%s rot=%.1f 动画=%s/帧=%d/prog=%.4f/playing=%s pos=%s rect=%s" % [
		String(node.get("variant")), str(tex), str(tex.get_size()) if tex != null else "null",
		str(spr.centered), spr.scale, spr.modulate, spr.rotation, String(spr.animation), spr.frame,
		spr.frame_progress, str(spr.is_playing()), node.global_position, str(_v12_screen_rect(node))]


## A1 真值表（实稿 §1.4 六手段×四阶）／A2 id 空间／A3 显式键基线／A4 源码级单源与管线在场
func _smoke_trace_rank_probe() -> void:
	_tr_checked = 0
	_tr_failed = 0
	var rng0 := Game.rng.state
	# ── A1｜真值表（读数经 _tr_shot，⛔ 原样 print）──────────────────────
	_tr_assert(_tr_shot(TraceRank.gate("讳", "faceless", 7.0, "faceless")) == "true|full|7.0", "A1 讳×甲 满伤拦不住")
	_tr_assert(_tr_shot(TraceRank.gate("俗", "goblin", 4.0, "enemy")) == "true|full|4.0", "A1 俗×丁 满伤")
	_tr_assert(_tr_shot(TraceRank.gate("俗", "ogre", 9.0, "enemy")) == "true|cap|1.0", "A1 俗×丙 封顶 1")
	_tr_assert(_tr_shot(TraceRank.gate("俗", "boss", 9.0, "enemy")) == "false|dissipate|0.0", "A1 俗×乙 恒0 散成烟")
	_tr_assert(_tr_shot(TraceRank.gate("俗", "faceless", 9.0, "faceless")) == "false|silent|0.0", "A1 俗×甲 恒0 无回应")
	_tr_assert(_tr_shot(TraceRank.gate("术", "goblin", 4.0, "enemy")) == "true|full|4.0", "A1 术×丁 满伤")
	_tr_assert(_tr_shot(TraceRank.gate("术", "ogre", 4.0, "enemy")) == "true|full|4.0", "A1 术×丙 满伤")
	_tr_assert(_tr_shot(TraceRank.gate("术", "boss", 9.0, "enemy")) == "true|dissipate|4.0", "A1 术×乙 减半 9→4")
	_tr_assert(_tr_shot(TraceRank.gate("术", "dragon", 1.0, "enemy")) == "false|dissipate|0.0", "A1 术×乙 减半归 0 视同恒0")
	_tr_assert(_tr_shot(TraceRank.gate("术", "faceless", 9.0, "faceless")) == "false|silent|0.0", "A1 术×甲 恒0 无回应")
	_tr_assert(_tr_shot(TraceRank.gate("器", "goblin", 6.0, "enemy")) == "true|full|6.0", "A1 器×丁 满伤")
	_tr_assert(_tr_shot(TraceRank.gate("器", "boss", 6.0, "enemy")) == "true|full|6.0", "A1 器×乙 满伤")
	_tr_assert(_tr_shot(TraceRank.gate("器", "faceless", 6.0, "faceless")) == "true|cap|1.0", "A1 器×甲 只留浅浅一道")
	# ── A2｜器族四阶永不归零（V-05）＋甲 只让 讳 与 器 过（V-01 正面）──────
	var voids := 0
	for probe in [["goblin", "enemy"], ["ogre", "enemy"], ["boss", "enemy"], ["faceless", "faceless"]]:
		if not bool(TraceRank.gate(TraceRank.DEFAULT_FAMILY, String(probe[0]), 3.0, String(probe[1])).get("ok", false)):
			voids += 1
	_tr_assert(voids == 0, "A2 器 四阶零归零")
	var armed := 0
	for fam in ["俗", "术", "器"]:
		if bool(TraceRank.gate(fam, "faceless", 9.0, "faceless").get("ok", false)):
			armed += 1
	_tr_assert(armed == 1, "A2 甲 只让 讳 与 器 过（器为 cap 非归零）")
	# ── A3｜id 空间分离（§2.1）：同名跨空间不同阶，神官压过空间 ──────────
	_tr_assert(TraceRank.rank_of("prism_warden", "enemy") == TraceRank.DEFAULT_RANK \
			and TraceRank.rank_of("prism_warden", "codex") == String(TraceRank.RANKS_CODEX["prism_warden"]), "A3 图鉴 id 只在 codex 空间升阶")
	_tr_assert(TraceRank.rank_of("boss", "codex") == TraceRank.DEFAULT_RANK, "A3 ENEMIES 的 boss 不落进 codex 表")
	_tr_assert(TraceRank.rank_of("faceless", "codex") == TraceRank.FACELESS_RANK, "A3 神官阶压过 id 空间")
	# ── A4｜族／极性／表键数（冻结件回读，⛔ 本件重算）────────────────────
	_tr_assert(TraceRank.family_of("zhushan") == "俗" and TraceRank.family_of("wd_cinnifuse") == "俗" \
			and TraceRank.family_of("ml_cleaver") == TraceRank.DEFAULT_FAMILY, "A4 两枚入俗其余归器")
	_tr_assert(TraceRank.polarity_of("skeleton") == "阴" \
			and TraceRank.polarity_of("goblin") == TraceRank.DEFAULT_POLARITY, "A4 极性表与默认阳")
	_tr_assert(TraceRank.FAMILY.size() == 2 and TraceRank.RANKS_ENEMY.size() == 7 \
			and TraceRank.RANKS_CODEX.size() == 3 and TraceRank.POLARITY.size() == 9, "A4 四张表键数 2/7/3/9")
	# ── D3｜显式键基线（同批红线：⛔ 改 SHRINE_OFFERS／CODEX_BOSS_NAMES 条目数）──
	var boss_ai := 0
	for k in Data.ENEMIES.keys():
		var row = Data.ENEMIES[k]
		if row is Dictionary and String(row.get("ai", "")) == "boss":
			boss_ai += 1
	_tr_assert(boss_ai == 4, "D3 ENEMIES ai==boss 恰 4 键")
	_tr_assert(Data.CODEX_BOSS_NAMES.size() == 3, "D3 CODEX_BOSS_NAMES 恰 3 键")
	_tr_assert(not Data.ENEMIES.has("faceless"), "D3 神官不入 ENEMIES（独立第三路）")
	_tr_assert(Data.SHRINE_OFFERS.size() == 10, "D3 SHRINE_OFFERS 未动（香⛔入池）")
	_tr_assert(Data.CAMPAIGN_SIGNATURES.size() == 8, "D3 签名表恰 8 键")
	var sig_ids := ""
	for k in Data.CAMPAIGN_SIGNATURES.keys():
		sig_ids += String(Data.CAMPAIGN_SIGNATURES[k].get("id", "?")) + ","
	_tr_assert(sig_ids == "jie_shou,xiang_hui,dou_zhai,tun_sheng,hui_jin,jing_tong,fu_dai,man_lei,", "D3 签名 id 序列逐字")
	_tr_assert(Data.ENEMIES.has("beholder") and Data.ENEMIES.has("dragon"), "D3 beholder／dragon 仍在")
	_tr_assert(not Data.FLAVOR.values().has(TraceRank.RULE_SENTENCE), "D3 规则句未入 FLAVOR")
	_tr_assert(TraceRank.RULE_SENTENCE.begins_with("手里的东西灵不灵") \
			and TraceRank.RULE_SENTENCE.ends_with("才什么都拦不住。"), "D3 规则句首尾锚（⛔ 钉长度）")
	# ── V-06｜源码级单源闸：阶的表只许 trace_rank.gd 一家声明 ─────────────
	var scanned := 0
	var _V06_NEEDLE: Array[String] = ["const RANKS_" + "ENEMY", "const RANKS_" + "CODEX", "const FACELESS_" + "RANK"]
	for path in ["res://scripts/game_main.gd", "res://scripts/slug.gd", "res://scripts/boss.gd",
			"res://scripts/faceless.gd", "res://scripts/toxic_cloud.gd", "res://scripts/hud.gd",
			"res://scripts/pickup.gd", "res://scripts/player.gd"]:
		var src := FileAccess.get_file_as_string(path)
		scanned += 1
		# needle 拆开拼：本探针就落在 game_main.gd 里，逐字表名会咬到自己（口径同 _og_start_run_body 的自指注释）
		_tr_assert(not src.contains(_V06_NEEDLE[0]) and not src.contains(_V06_NEEDLE[1]) \
				and not src.contains(_V06_NEEDLE[2]), "V-06 %s 无第二张阶表" % path)
	_tr_assert(scanned == 8, "V-06 单源闸真扫满 8 份源（⛔ 空跑）")
	# ── V-01／V-22／V-23｜gate 真吃进伤害管线：五个入口逐一在场（剥注释段，同 _ml_src_segment）──
	var slug_head := _ml_src_segment("res://scripts/slug.gd", "func take_damage(")
	var slug_dot := _ml_src_segment("res://scripts/slug.gd", "func _physics_process(")
	var boss_head := _ml_src_segment("res://scripts/boss.gd", "func take_damage(")
	var face_head := _ml_src_segment("res://scripts/faceless.gd", "func take_damage(")
	var cloud_leg := _ml_src_segment("res://scripts/toxic_cloud.gd", "func _tick_friendly(")
	_tr_assert(slug_head.count("Game.main.trace_gate(self, amount)") == 1 \
			and slug_head.count("return") >= 2, "V-01 slug 直伤腿过 gate 且恒0整条跳过")
	_tr_assert(slug_dot.contains("Game.main.trace_dot(self, _poison_dps * 0.5)"), "V-22 slug 中毒腿走术族")
	_tr_assert(boss_head.contains("Game.main.trace_gate(self, amount)"), "V-01 boss 直伤腿过 gate")
	_tr_assert(face_head.contains("Game.main.trace_gate(self, amount)"), "V-01 faceless 直伤腿过 gate")
	_tr_assert(cloud_leg.count("Game.main.trace_dot(a, dot_dmg)") == 1 \
			and cloud_leg.contains("continue"), "V-23 毒云腿过 gate 且恒0跳整拍")
	_tr_assert(not FileAccess.get_file_as_string("res://scripts/player.gd").contains("trace_gate") \
			and not FileAccess.get_file_as_string("res://scripts/bullet.gd").contains("trace_gate"), "V-01 主角与子弹侧未接（§D 只封「我打别人」）")
	# ── V-01 行为腿（主理人 s512 回件 T7c）：真打三发，⛔ 只验「源码里 gate 在场」────────
	# 口径＝实稿 §1.4：恒0＝整条命中事件跳过（无掉血／无数字／无减速），而 0.0×丁 仍是「一次真命中」，
	# 落一枚字面「0」＝game_state.gd 的 damage_number() 无零值守卫（直转 spawn_damage_number）＋ str(int(0.0))=="0"。
	var pl = player
	_tr_assert(pl != null and is_instance_valid(pl) and Game.playing, "V-01 行为腿前置：player 在场且 Game.playing")
	_tr_assert(_weapon_family() == "俗", "V-01 行为腿前置：在场武器族＝俗（朱砂笔未换）")
	_ml_clear()
	var insight0 := int(pl.insight)
	# (a) 丁 阶吃 0.0 ⇒ 事件照产（一枚「0」数字），hp 一位不动
	var e0 = _ml_place("goblin", 90.0, 0.0)
	var hp0 := float(e0.hp)
	var te0 := trace_events
	var zero0 := _tr_dmgnum_count("0")
	e0.take_damage(0.0, Vector2.RIGHT, false)
	var zero1 := _tr_dmgnum_count("0")
	_tr_assert(zero1 == zero0 + 1 and float(e0.hp) == hp0, "V-01(a) 丁×俗 0.0 ⇒ hp 恒等但仍落一枚「0」数字")
	_tr_assert(trace_events == te0 + 1 and trace_last_feel == "full" \
			and trace_last_target == "goblin", "V-01(a) 0 值命中＝真命中事件（feel=full）")
	# (b) 乙 阶吃 9.0 ⇒ 恒0 整条跳过：无掉血、无数字节点，只留一次 gate 调用
	_ml_clear()
	var e1 = _ml_place("boss", 90.0, 0.0)
	var hp1 := float(e1.hp)
	var te1 := trace_events
	var lab1 := _tr_dmgnum_count()
	e1.take_damage(9.0, Vector2.RIGHT, false)
	var lab2 := _tr_dmgnum_count()
	# e1 会被下一腿的 _ml_clear() 立即 free()（该函数体内是 `e.free()` 不是 queue_free），故两值当场钉死
	var delta_b := hp1 - float(e1.hp)
	_tr_assert(float(e1.hp) == hp1 and not bool(e1.dead), "V-01(b) 乙×俗 9.0 ⇒ hp 恒等且未死")
	_tr_assert(trace_events == te1 + 1 and trace_last_feel == "dissipate" \
			and trace_last_target == "boss", "V-01(b) 恒0 仍计一次 gate 调用（feel=dissipate）")
	_tr_assert(lab2 == lab1, "V-01(b) 恒0 ⇒ 伤害数字容器零增量")
	# (d)｜s514 D-8 承重腿（替换 s512 D-1 的错误代理）：同一个物理节点、同 id、同 amount 9.0、同武器族、同帧，唯一自变量＝space。
	# 上一版拿 goblin vs boss 冒充「同 id 只换阶」＝同时换了 id 与节点类，自变量不唯一，故整条作废、不新增第三条腿。
	# space 由节点派生（_trace_space_of：带 codex_id 属性且非空 ⇒ codex，否则 enemy），全仓只有 boss.gd 声明 codex_id，
	# 所以同一 PrismWarden 实例切 codex_id 空→"boss" 即得 enemy⇒乙／codex⇒丁（RANKS_CODEX 无 "boss" 键 ⇒ DEFAULT_RANK 丁）；
	# ⛔ 动 trace_rank.gd、⛔ 给生产管线加 rank override。节点不入 entities 树 ⇒ _ready 不跑（不建碰撞体／不进 enemies 组／不播 boss_intro）。
	# 两发之间只复位 hp；容器不删，改以「每一发前的即时读数」作基线，故残留 Label 无法污染增量。
	# 丁侧「Label 增量>0」在本节点结构性不可观（boss.gd 全文 damage_number 命中 0 枚）⇒ 该子腿按 UNEXECUTED 回件，⛔ 冒充成判据。
	_ml_clear()
	var wd := PrismWarden.new()
	wd.variant = "boss"
	wd.st = PrismWarden.St.ACTIVE
	wd.hp = 1.0e9
	wd.max_hp = 1.0e9
	var wd_te := trace_events
	wd.codex_id = ""
	var wd_lab_a := _tr_dmgnum_count()
	var wd_hp_e0 := float(wd.hp)
	wd.take_damage(9.0, Vector2.RIGHT, false)
	var wd_lab_b := _tr_dmgnum_count()
	var wd_hp_e1 := float(wd.hp)
	var feel_we := trace_last_feel
	var tgt_we := trace_last_target
	wd.hp = 1.0e9
	var wd_hp_c0 := float(wd.hp)
	wd.codex_id = "boss"
	wd.take_damage(9.0, Vector2.RIGHT, false)
	var wd_lab_c := _tr_dmgnum_count()
	var wd_hp_c1 := float(wd.hp)
	var feel_wc := trace_last_feel
	var tgt_wc := trace_last_target
	var delta_we := wd_hp_e0 - wd_hp_e1
	var delta_wc := wd_hp_c0 - wd_hp_c1
	var wd_te_end := trace_events
	wd.free()
	print("[SMOKE-TRACE_RANK] RAW-D1 同一节点双 space class=PrismWarden id 两发=%s/%s variant=boss fam=%s amount=9.0 dir=RIGHT hp池=1e9 ‖ space=enemy(codex_id=空) hp %.1f->%.1f delta=%.1f dmgnum %d->%d(+%d) feel=%s ‖ space=codex(codex_id=boss) hp %.1f->%.1f delta=%.1f dmgnum %d->%d(+%d) feel=%s ‖ gate 计数 %d->%d ‖ 对照(b)腿 Slug×boss delta=%.1f" % [
		tgt_we, tgt_wc, _weapon_family(), wd_hp_e0, wd_hp_e1, delta_we, wd_lab_a, wd_lab_b, wd_lab_b - wd_lab_a, feel_we, wd_hp_c0, wd_hp_c1, delta_wc, wd_lab_b, wd_lab_c, wd_lab_c - wd_lab_b, feel_wc, wd_te, wd_te_end, delta_b])
	_tr_assert(delta_we == 0.0 and delta_wc == 9.0 and wd_lab_b == wd_lab_a and tgt_we == "boss" and tgt_wc == "boss" \
			and feel_we == "dissipate" and feel_wc == "full" and wd_te_end == wd_te + 2 and _weapon_family() == "俗", \
			"V-01(d) 同 id 双 space：enemy⇒乙 恒0（delta=0.0 且容器 +0）、codex⇒丁 满伤（delta=9.0）；丁侧 Label 增量>0 UNEXECUTED＝boss 受击路径无数字发射点")
	# (c) 乙 阶罩友方毒云连两拍 ⇒ 术族 floor(0.5/2)=0 视同恒0：hp 恒等、减速一并吞掉
	_ml_clear()
	var e2 = _ml_place("boss", 60.0, 0.0)
	var hp2 := float(e2.hp)
	var te2 := trace_events
	var cloud := ToxicCloudScript.new()
	entities.add_child(cloud)
	cloud.setup_friendly(52.0, 9.9, 0.5, 0.5, Color(0.45, 0.9, 0.95, 0.5), true)
	cloud.global_position = e2.global_position
	cloud._tick_friendly()
	cloud._tick_friendly()
	_tr_assert(float(e2.hp) == hp2, "V-01(c) 毒云两拍 ⇒ 乙阶 hp 恒等（0.5 减半 floor 归 0）")
	_tr_assert(trace_events == te2 + 2 and trace_last_feel == "dissipate", "V-01(c) 两拍各计一次术族 gate")
	_tr_assert(absf(float(e2._slow_mult) - 1.0) < 0.0001 and float(e2._slow_t) == 0.0, "V-01(c) 恒0 跳整拍 ⇒ 减速一并吞掉")
	_tr_assert(int(pl.insight) == insight0, "V-01 行为腿⛔ 顺手刷见地（四发无 ok&&!full 组合）")
	if is_instance_valid(cloud):
		cloud.free()
	_ml_clear()
	_tr_assert(int(Game.rng.state) == int(rng0), "V-13 痕阶判据全程零 Game.rng 消费")
	# ══ s514 D-7｜V-12 像素腿（env 闸门：现网 46 套 canon 命令不设 SMOKE_V12 ⇒ v12_extra=0 ⇒ declared 恒 58）══
	# 官方命令＝R2 四条 + `--fixed-fps 60 --delta-smoothing disable`，窗口 300 帧，SMOKE_SEED=777，
	# SMOKE_SHOTS=70,84,99,118,133,152,161,186,210 ⇒ 块内帧号与该清单逐一对应（V-12② 钉住命中帧）。
	# 靶＝同一个物理 Slug：_ml_place("boss") 进 entities 后只改写 variant（_trace_id_of 的非 codex 分支读它）
	#   boss⇒乙／faceless⇒甲／goblin⇒丁。贴图在 _ready 里 `sprite.sprite_frames = _frames_for(variant)` 取定，
	#   setup 之后改 variant 不换皮 ⇒ 三态外观恒等（每发前 _v12_pose 落证据串），唯一自变量＝阶。
	# 三发等量：amount=9.0／武器族=俗／dir=RIGHT／crit=false；_ml_place 置 _face=RIGHT ⇒ from_dir·_face=+1 不入 armor 支路。
	# 静态化＝set_physics_process(false)（⛔ AI 走位／弹幕／召唤）＋ sprite.pause()（⛔ 走路动画自己会动）
	#   ＋ _spawn_cd 顶死 ＋ 玩家锁住 ＋ _trauma=0（相机零抖） ＋ hud.visible=false（R2 条件①）。
	# 判据三条＝拍摄条件／钉帧与阶读数／rect 非退化且跨帧不动。像素 diff 由离线件现算，⛔ 在此断言 diff 值。
	var v12_extra := 0
	if OS.get_environment("SMOKE_V12") != "":
		v12_extra = 3
		var v12_spawn := _spawn_cd
		var v12_vp := get_viewport().get_visible_rect().size
		_spawn_cd = 1.0e9
		_trauma = 0.0
		pl.autopilot = false
		pl.control_locked = true
		pl.velocity = Vector2.ZERO
		hud.visible = false
		while _smoke_frame < 30:
			await get_tree().process_frame
		_ml_clear()
		var v12_t = _ml_place("boss", 60.0, 0.0)
		v12_t.set_physics_process(false)
		v12_t.sprite.pause()
		var v12_insight_pre := int(pl.insight)
		var v12_events_pre := trace_events
		print("[SMOKE-V12] CAL frame=%d seed=%d fps=pinned60 delta_smoothing=disable window=300 viewport=%s zoom=%.1f hud=%s ‖ 靶 %s ‖ cam=%s offset=%s trauma=%.3f autopilot=%s locked=%s spawn_cd=%.0f ‖ shot表=70,84,99,118,133,152,161,186,210" % [
			_smoke_frame, int(Game.rng.seed), v12_vp, ZOOM, str(hud.visible), _v12_pose(v12_t),
			camera.global_position, camera.offset, _trauma, str(pl.autopilot), str(pl.control_locked), _spawn_cd])
		_tr_assert(not hud.visible and is_instance_valid(v12_t) and not bool(v12_t.sprite.is_playing()) \
				and bool(pl.control_locked) and not bool(pl.autopilot) \
				and _spawn_cd > 1.0e8 and _trauma == 0.0 and not bool(v12_t.is_physics_processing()), \
				"V-12① 拍摄条件：hud 层已隐藏／靶在场且走路动画与 AI 双双冻死／玩家锁住／刷怪顶死／相机零抖")
		while _smoke_frame < 46:
			await get_tree().process_frame
		var v12_rect_a := _v12_screen_rect(v12_t)
		var v12_anim_a := "%d/%.4f" % [v12_t.sprite.frame, v12_t.sprite.frame_progress]
		while _smoke_frame < 52:
			await get_tree().process_frame
		var v12_rect_b := _v12_screen_rect(v12_t)
		var v12_anim_b := "%d/%.4f" % [v12_t.sprite.frame, v12_t.sprite.frame_progress]
		var v12_pad := Vector2(6, 6)
		var v12_crop := Rect2(v12_rect_a.position - v12_pad, v12_rect_a.size + v12_pad * 2.0)
		var v12_lab := hud.get("_trace_label") as Label
		var v12_lab_rect := Rect2(-1, -1, 0, 0)
		if v12_lab != null:
			v12_lab_rect = v12_lab.get_global_rect()
		print("[SMOKE-V12] RECT frame=%d rect首测=%s 复测(6帧后)=%s 相等=%s ‖ 动画帧首/末=%s/%s 不动=%s ‖ 裁片=%d,%d,%d,%d 装得进画框=%s ‖ trace_label rect=%s 文本=%s ‖ viewport=%s" % [
			_smoke_frame, str(v12_rect_a), str(v12_rect_b), str(v12_rect_a == v12_rect_b),
			v12_anim_a, v12_anim_b, str(v12_anim_a == v12_anim_b),
			int(v12_crop.position.x), int(v12_crop.position.y), int(v12_crop.size.x), int(v12_crop.size.y),
			str(v12_crop.position.x >= 0.0 and v12_crop.position.y >= 0.0 and v12_crop.end.x <= float(v12_vp.x) and v12_crop.end.y <= float(v12_vp.y)),
			str(v12_lab_rect), "" if v12_lab == null else String(v12_lab.text), v12_vp])
		_tr_assert(v12_rect_a.size.x >= 8.0 and v12_rect_a.size.y >= 8.0 and v12_rect_a == v12_rect_b \
				and v12_anim_a == v12_anim_b \
				and v12_crop.position.x >= 0.0 and v12_crop.position.y >= 0.0 \
				and v12_crop.end.x <= float(v12_vp.x) and v12_crop.end.y <= float(v12_vp.y) \
				and v12_lab != null, \
				"V-12③ 目标 rect 非退化（≥8px）、跨 6 帧逐位不动且动画帧/进度不动、加 6px 余量后整块仍在画框内 ⇒ 靶没漂出视野、相机没跑")
		var v12_frames := []
		var v12_feels := []
		var v12_tgts := []
		var v12_deltas := []
		var v12_labelplus := []
		var v12_ids := ["boss", "faceless", "goblin"]
		var v12_hit_frames := [96, 130, 158]
		for v12_i in 3:
			v12_t.variant = String(v12_ids[v12_i])
			while _smoke_frame < int(v12_hit_frames[v12_i]):
				await get_tree().process_frame
			var v12_hp0 := float(v12_t.hp)
			var v12_cnt0 := _tr_dmgnum_count()
			var v12_f0 := _smoke_frame
			v12_t.take_damage(9.0, Vector2.RIGHT, false)
			v12_frames.append(v12_f0)
			v12_feels.append(trace_last_feel)
			v12_tgts.append(trace_last_target)
			v12_deltas.append(v12_hp0 - float(v12_t.hp))
			v12_labelplus.append(_tr_dmgnum_count() - v12_cnt0)
			print("[SMOKE-V12] HIT#%d id=%s frame=%d feel=%s target=%s hp %.1f->%.1f delta=%.1f 伤害数字+%d ‖ %s" % [
				v12_i + 1, v12_ids[v12_i], v12_f0, trace_last_feel, trace_last_target,
				v12_hp0, float(v12_t.hp), v12_deltas[v12_i], v12_labelplus[v12_i], _v12_pose(v12_t)])
		_tr_assert(int(v12_frames[0]) == 96 and int(v12_frames[1]) == 130 and int(v12_frames[2]) == 158 \
				and v12_feels == ["dissipate", "silent", "full"] \
				and v12_tgts == ["boss", "faceless", "goblin"] \
				and v12_deltas == [0.0, 0.0, 9.0] and v12_labelplus == [0, 0, 1] \
				and trace_events == v12_events_pre + 3 and int(pl.insight) == v12_insight_pre, \
				"V-12② 三发钉在 96/130/158 帧（同节点同图同坐标）且读数＝乙 dissipate·delta0·+0字／甲 silent·delta0·+0字／丁 full·delta9·+1字")
		var v12_lab_shot := []
		var v12_lab_ids := ["boss", "faceless"]
		var v12_lab_frames := [182, 206]
		while _smoke_frame < 170:
			await get_tree().process_frame
		hud.visible = true
		for v12_j in 2:
			while _smoke_frame < int(v12_lab_frames[v12_j]) - 8:
				await get_tree().process_frame
			v12_t.variant = String(v12_lab_ids[v12_j])
			while _smoke_frame < int(v12_lab_frames[v12_j]):
				await get_tree().process_frame
			var v12_lf0 := _smoke_frame
			v12_t.take_damage(9.0, Vector2.RIGHT, false)
			var v12_ltxt := "" if v12_lab == null else String(v12_lab.text)
			var v12_lpos: Vector2 = Vector2.ZERO if v12_lab == null else v12_lab.position
			var v12_lmod := 1.0 if v12_lab == null else float(v12_lab.modulate.a)
			var v12_lrect := Rect2(-1, -1, 0, 0) if v12_lab == null else v12_lab.get_global_rect()
			v12_lab_shot.append("%d|%s|%s" % [v12_lf0, trace_last_feel, v12_ltxt])
			print("[SMOKE-V12] HUDLEG#%d id=%s frame=%d feel=%s label_text=%s label_pos=%s label_alpha=%.3f label_rect=%s ‖ %s" % [
				v12_j + 1, v12_lab_ids[v12_j], v12_lf0, trace_last_feel, v12_ltxt, v12_lpos, v12_lmod,
				str(v12_lrect), _v12_pose(v12_t)])
		while _smoke_frame < 216:
			await get_tree().process_frame
		var v12_rect_c := _v12_screen_rect(v12_t)
		_ml_clear()
		_spawn_cd = v12_spawn
		pl.autopilot = true
		pl.control_locked = false
		print("[SMOKE-V12] RESTORE frame=%d hud=%s autopilot=%s locked=%s spawn_cd=%.1f ‖ 钉帧读数=%s ‖ feel=%s ‖ deltas=%s ‖ 伤害数字增量=%s ‖ rect首/6帧后/216帧=%s/%s/%s 全程不动=%s" % [
			_smoke_frame, str(hud.visible), str(pl.autopilot), str(pl.control_locked), _spawn_cd,
			str(v12_frames), str(v12_feels), str(v12_deltas), str(v12_labelplus),
			str(v12_rect_a), str(v12_rect_b), str(v12_rect_c), str(v12_rect_a == v12_rect_c)])
	# ══ SPR44｜族必须随**手上**武器（主理人核验 §三-3 三条腿）══
	# 这三条是「已换」态的孪生腿：s512 回执 §:149 当年因「会动玩家状态面」而未动，本件把它动了——
	# 入口整组快照 slots/slot/slot_mags/_swap_t，出口逐字还原并补发 weapon_changed，⛔ 污染后续探针与存档。
	var wf_slots: Array = pl.weapon_slots.duplicate(true)
	var wf_slot := int(pl.slot)
	var wf_mags: Dictionary = pl.slot_mags.duplicate(true)
	var wf_swap_t := float(pl._swap_t)
	pl.weapon_slots = ["zhushan", "liechi"]
	pl.slot = 1
	# SPR44 裁-165：liechi 是**弹幕**武器 ⇒ ⛔ 不写 `slot_mags`（该表已收窄为近战专用，
	# 弹幕 DEFS 也已无 `mag` 字段）。原行 `pl.slot_mags["liechi"] = pl.mag_cap_for("liechi")` 删除。
	pl._swap_t = 0.0
	_tr_assert(String(pl.cur_weapon()) == "liechi" and String(pl.weapon_slots[0]) == "zhushan", \
			"SPR44 前置：0 号槽朱砂笔／1 号槽 liechi（器）／手上＝1 号槽")
	_tr_assert(_weapon_family() == "器", \
			"SPR44① 已换态族＝器（修前这里读到 0 号槽的「俗」＝SPR44 本体缺陷）")
	_ml_clear()
	var wf_e = _ml_place("boss", 90.0, 0.0)
	var wf_hp0 := float(wf_e.hp)
	var wf_te := trace_events
	wf_e.take_damage(9.0, Vector2.RIGHT, false)
	var wf_delta := wf_hp0 - float(wf_e.hp)
	_tr_assert(absf(wf_delta - 9.0) < 1e-9 and trace_events == wf_te + 1 and trace_last_feel == "full", \
			"SPR44② 器×乙 同一次 take_damage＝原值 9.0（⛔ 恒 0、⛔ 封顶 1）feel=full｜delta=%.1f gate %d→%d" % [
				wf_delta, wf_te, trace_events])
	_ml_clear()
	pl._swap_t = 0.0
	pl.swap_weapon()
	_tr_assert(int(pl.slot) == 0 and _weapon_family() == "俗", \
			"SPR44③a swap→手上回 0 号槽朱砂笔＝俗（按 Q 只翻 slot，族必须跟着翻）")
	pl._swap_t = 0.0
	pl.swap_weapon()
	_tr_assert(int(pl.slot) == 1 and _weapon_family() == "器", \
			"SPR44③b 再 swap→手上回 1 号槽 liechi＝器")
	pl.weapon_slots = wf_slots
	pl.slot = wf_slot
	pl.slot_mags = wf_mags
	pl._swap_t = wf_swap_t
	pl.weapon_changed.emit(pl.weapon_slots, pl.slot)
	_tr_assert(String(pl.cur_weapon()) == String(wf_slots[wf_slot]) and _weapon_family() == "俗" \
			and not pl.slot_mags.has("liechi"), \
			"SPR44 出口：玩家状态面逐字还原（手上回朱砂笔、族回俗、liechi 配额不留在表里）")
	# 站点 57 处，V-06 那条在 8 元素 for 里 ⇒ 实跑 64 遍；V-12 像素腿只在 SMOKE_V12 下再叠 3 遍（硬上界 67）
	var declared := 64 + v12_extra
	print("[SMOKE-TRACE_RANK] done checked=%d declared=%d failed=%d rng.seed=%d rng.state=%d flavor_size=%d" % [
		_tr_checked, declared, _tr_failed, int(Game.rng.seed), int(Game.rng.state), Data.FLAVOR.size()])


## SMOKE_TABOO｜M1 掌讳：点名分档＋⛔致死＋一局一名＋忆途（零 rng）
func _smoke_taboo_probe() -> void:
	_tb_checked = 0
	_tb_failed = 0
	var pl = player
	if pl == null or not is_instance_valid(pl) or not Game.playing:
		Dev.err("taboo", "SMOKE_TABOO 前置不成立：player=%s playing=%s ⇒ 整条探针未跑" % [
			str(pl != null), str(Game.playing)])
		return
	var rng0 := Game.rng.state
	var fx0 := Game.fx_rng.state
	var spawn_save := _spawn_cd
	var taboo_save := taboo_ids.duplicate()
	var floor_save := _taboo_memory_floor
	var record_len: int = pl.record.size()
	trace_events = 0
	trace_last_feel = ""
	_spawn_cd = 1.0e9
	# ── B1｜未掌讳不可点名（V-07：先知道，再喊）────────────────────────
	taboo_ids.clear()
	_ml_clear()
	var e0 = _ml_place("skeleton", 60.0, 0.0)
	_tb_assert(_tb_shot(trace_name("")) == "false|unknown", "B1 未掌讳的最近目标点不着")
	_tb_assert(_tb_shot(trace_name("skeleton")) == "false|unknown", "B1 指名未掌讳者同样不响应")
	_tb_assert(taboo_ids.is_empty() and pl.record.size() == record_len, "B1 空点不吃香不入册")
	# ── B2｜丁 阶：定身 24 拍；键＝id ⇒ 同名全体响应（⛔ 实例计数）─────────
	taboo_ids.append("skeleton")
	_tb_assert(_tb_shot(trace_name("skeleton")) == "true|full", "B2 丁 阶点名＝定身")
	_tb_assert(taboo_ids.is_empty(), "B2 一局同名只许点 1 次（键＝id）")
	_tb_assert(absf(float(e0._stun_t) - _trace_beat_seconds(TABOO_STUN_BEATS)) < 0.0001 \
			and absf(float(e0._stun_t) - 4.8) < 0.001, "B2 定身＝24 拍＝4.8 秒")
	_ml_clear()
	var b1 = _ml_place("skeleton", 40.0, 0.0)
	var b2 = _ml_place("skeleton", 120.0, 90.0)
	taboo_ids.append("skeleton")
	trace_name("skeleton")
	_tb_assert(float(b1._stun_t) > 0.0 and float(b2._stun_t) > 0.0 \
			and absf(float(b1._stun_t) - float(b2._stun_t)) < 0.0001, "B2 同名全体响应（出视野也吃）")
	# ── B3｜⛔ 点名致死（V-08）────────────────────────────────────────
	_ml_clear()
	var e3 = _ml_place("skeleton", 60.0, 0.0)
	e3.hp = 1.0
	taboo_ids.append("skeleton")
	trace_name("skeleton")
	_tb_assert(float(e3.hp) == 1.0 and not bool(e3.dead), "B3 点名⛔致死（V-08）")
	# ── B4｜乙 阶：降一阶位，⛔ 定身 ───────────────────────────────────
	_ml_clear()
	var e4 = _ml_place("skeleton", 60.0, 0.0)
	taboo_ids.append("dragon")
	_tb_assert(_tb_shot(trace_name("dragon")) == "true|dissipate", "B4 乙 阶点名＝dissipate")
	_tb_assert(float(e4._stun_t) == 0.0, "B4 乙 阶⛔任何定身")
	_tb_assert(_is_taboo_nameable("dragon") and _trace_space_for_id("dragon") == "enemy", "B4 dragon 走 ENEMIES 具名层")
	# ── B5｜甲 阶：只中断，⛔ 任何被控制表现；不写痕阶表现位 ──────────────
	var feel_before := trace_last_feel
	taboo_ids.append("faceless")
	_tb_assert(_tb_shot(trace_name("faceless")) == "true|silent", "B5 甲 阶点名＝silent")
	_tb_assert(float(e4._stun_t) == 0.0 and trace_last_feel == feel_before, "B5 甲 阶不吃控制、不串痕阶读数")
	_tb_assert(_trace_space_for_id("faceless") == "faceless", "B5 神官＝独立第三路")
	# ── B6｜点名即入册、按 id 去重 ─────────────────────────────────────
	_tb_assert(pl.record.has("dragon") and pl.record.has("faceless") \
			and pl.record.size() == record_len + 3, "B6 点过名即入册按 id 去重")
	# ── B7｜忆（§2.2-③）：图鉴已有同族⇒进层免费掌讳一条，⛔ rng ──────────
	_ml_clear()
	taboo_ids.clear()
	_taboo_memory_floor = -1
	var codex_n: int = Game.codex.get("bosses", []).size()
	var before := taboo_ids.size()
	_grant_memory_taboo()
	var after1 := taboo_ids.size()
	_tb_assert(after1 == before + (1 if codex_n > 0 else 0), "B7 忆一次只补一条（实测图鉴 boss=%d）" % codex_n)
	_grant_memory_taboo()
	_tb_assert(taboo_ids.size() == after1, "B7 同层不重复补（层号闸门）")
	Game.floor_num += 1
	_grant_memory_taboo()
	Game.floor_num -= 1
	_tb_assert(taboo_ids.size() - before <= codex_n and taboo_ids.size() >= after1, "B7 换层再补也不超图鉴持有数")
	var uniq := {}
	for x in taboo_ids:
		uniq[x] = true
	_tb_assert(uniq.size() == taboo_ids.size(), "B7 补入按 id 去重（⛔ 同 id 两条）")
	var stray := 0
	for x in taboo_ids:
		if not _is_taboo_nameable(String(x)):
			stray += 1
	_tb_assert(stray == 0, "B7 忆只补可名对象（⛔ 丁阶杂兵）")
	# ── B8｜中断当前动作：无预告时返回 0 且不崩 ──────────────────────────
	_tb_assert(_interrupt_attack_tells("skeleton") == 0, "B8 无进行中预告时中断数＝0")
	_tb_assert(absf(_trace_beat_seconds(TABOO_STUN_BEATS) - 4.8) < 0.001, "B8 拍换算只经 _trace_beat_seconds 一处")
	# ── B9｜零 rng（红线：⛔ 用随机数选点名目标）＋还原 ───────────────────
	_tb_assert(int(Game.rng.state) == int(rng0) and int(Game.fx_rng.state) == int(fx0), "B9 点名全程零 rng 消费")
	_ml_clear()
	taboo_ids.clear()
	for keep in taboo_save:
		taboo_ids.append(String(keep))
	_taboo_memory_floor = floor_save
	_spawn_cd = spawn_save
	trace_events = 0
	trace_last_feel = ""
	trace_last_target = ""
	var declared := 23
	print("[SMOKE-TABOO] done checked=%d declared=%d failed=%d rng.seed=%d rng.state=%d stun_beats=%d codex_bosses=%d record_now=%d" % [
		_tb_checked, declared, _tb_failed, int(Game.rng.seed), int(Game.rng.state), TABOO_STUN_BEATS, codex_n, pl.record.size()])


## SMOKE_INCENSE｜M4 香：烧＝掌讳（含白烧）／撒＝阴性减速；⛔ 掉血、⛔ rng、⛔ 写存档结构
func _smoke_incense_probe() -> void:
	_ic_checked = 0
	_ic_failed = 0
	var pl = player
	if pl == null or not is_instance_valid(pl) or not Game.playing:
		Dev.err("incense", "SMOKE_INCENSE 前置不成立：player=%s playing=%s ⇒ 整条探针未跑" % [
			str(pl != null), str(Game.playing)])
		return
	var rng0 := Game.rng.state
	var fx0 := Game.fx_rng.state
	var spawn_save := _spawn_cd
	var inc_save := int(pl.incense)
	var taboo_save := taboo_ids.duplicate()
	var floor_save := _taboo_memory_floor
	var record_len: int = pl.record.size()
	var meta0 := str(Game.meta)
	trace_events = 0
	trace_last_feel = ""
	_spawn_cd = 1.0e9
	# ── C1｜规格常数（实稿 §3.1／§3.2／§2.3）───────────────────────────
	_ic_assert(INCENSE_SCATTER_RADIUS == 56.0 and absf(INCENSE_SCATTER_SLOW - 0.7) < 0.0001 \
			and INCENSE_SCATTER_BEATS == 60, "C1 撒＝56／×0.7／60 拍")
	_ic_assert(TABOO_STUN_BEATS == 24, "C1 定身＝24 拍")
	_ic_assert(absf(_trace_beat_seconds(60) - 12.0) < 0.001 and absf(_trace_beat_seconds(24) - 4.8) < 0.001, "C1 拍→秒折算")
	_ic_assert(int(pl.incense) == 0 and int(pl.incense_cap) == 3, "C1 起始香 0／上限 3（§3.1）")
	# ── C2｜空手不响：⛔ 扣成负数、⛔ 入表 ─────────────────────────────
	_ml_clear()
	taboo_ids.clear()
	pl.incense = 0
	_ic_assert(not use_incense("burn") and int(pl.incense) == 0 and taboo_ids.is_empty(), "C2 无香时烧＝整条不响")
	_ic_assert(not use_incense("scatter") and int(pl.incense) == 0, "C2 无香时撒＝整条不响")
	# ── C3｜白烧（V-09）：最近对象不在讳表⇒代价照扣、不入表、零命中事件 ──────
	var d1 = _ml_place("skeleton", 40.0, 0.0)
	pl.incense = 1
	_ic_assert(use_incense("burn") and int(pl.incense) == 0, "C3 白烧照扣一炷（代价是真代价）")
	_ic_assert(taboo_ids.is_empty(), "C3 白烧不入讳表")
	_ic_assert(float(d1.hp) >= 1.0e8 and int(trace_events) == 0, "C3 烧香⛔ 产生命中事件（§3.2 只掌讳）")
	# ── C4｜成功掌讳：神官＝独立第三路；已掌讳再烧＝白烧 ──────────────────
	_ml_clear()
	var f := FacelessScript.new()
	entities.add_child(f)
	f.global_position = pl.global_position + Vector2(70.0, 0.0)
	_ic_assert(_trace_id_of(f) == "faceless" and _trace_space_of(f) == "faceless", "C4 神官 id／空间自成一类")
	pl.incense = 1
	_ic_assert(use_incense("burn") and taboo_ids.size() == 1 and String(taboo_ids[0]) == "faceless", "C4 烧＝对最近可名对象掌讳")
	pl.incense = 1
	_ic_assert(use_incense("burn") and taboo_ids.size() == 1, "C4 已掌讳者再烧＝白烧不重复入库")
	# ── C5｜最近目标排序键＝距离升序，⛔ rng、⛔ 视野外 ──────────────────
	_ml_clear()
	var near = _ml_place("skeleton", 30.0, 0.0)
	_ml_place("skeleton", 120.0, 90.0)
	_ic_assert(_nearest_trace_target(pl.global_position) == near, "C5 最近＝距离升序（非树序）")
	var blind = _ml_place("skeleton", INCENSE_SIGHT_RADIUS + 60.0, 0.0)
	_ic_assert(_nearest_trace_target(pl.global_position) == near, "C5 视野半径闸门生效")
	_ic_assert(_nearest_trace_target(blind.global_position) == blind, "C5 纯几何无粘滞")
	# ── C6｜撒：只吃极性、⛔ 掉血、⛔ 产生命中事件 ──────────────────────
	_ml_clear()
	var yin = _ml_place("skeleton", 40.0, 0.0)
	var yang = _ml_place("goblin", 40.0, 90.0)
	var out = _ml_place("skeleton", 90.0, 200.0)
	var hy := float(yin.hp)
	var hg := float(yang.hp)
	pl.incense = 1
	_ic_assert(use_incense("scatter") and int(pl.incense) == 0, "C6 撒香扣一炷")
	_ic_assert(absf(float(yin._slow_mult) - INCENSE_SCATTER_SLOW) < 0.0001, "C6 阴性×0.7")
	_ic_assert(absf(float(yin._slow_t) - _trace_beat_seconds(INCENSE_SCATTER_BEATS)) < 0.0001, "C6 减速 60 拍＝12 秒")
	_ic_assert(absf(float(yang._slow_mult) - 1.0) < 0.0001 and float(yang._slow_t) == 0.0, "C6 阳性不吃撒香")
	_ic_assert(absf(float(out._slow_mult) - 1.0) < 0.0001, "C6 半径 56 外不吃撒香")
	_ic_assert(float(yin.hp) == hy and float(yang.hp) == hg and int(trace_events) == 0, "C6 撒⛔ 掉血⛔ 不产生命中事件")
	_ic_assert(TraceRank.polarity_of("prism_warden") == TraceRank.DEFAULT_POLARITY, "C6 图鉴三主极性走默认阳（实测）")
	var f2 := FacelessScript.new()
	entities.add_child(f2)
	f2.global_position = pl.global_position + Vector2(20.0, 0.0)
	_ic_assert(not f2.has_method("apply_slow"), "C6 神官没有 apply_slow 入口")
	pl.incense = 1
	_ic_assert(use_incense("scatter"), "C6 撒香遇神官不崩（守卫生效）")
	# ── C7｜香⛔ 写存档结构／讳册（红线：⛔ 新存档字段）───────────────────
	_ic_assert(str(Game.meta) == meta0 and pl.record.size() == record_len, "C7 香⛔ 写存档结构／讳册（只动内存香位）")
	# ── C8｜零 rng（红线：⛔ 用随机数选香目标）＋还原 ──────────────────────
	_ic_assert(int(Game.rng.state) == int(rng0) and int(Game.fx_rng.state) == int(fx0), "C8 香全程零 Game.rng/fx_rng 消费")
	_ml_clear()
	pl.incense = inc_save
	taboo_ids.clear()
	for keep in taboo_save:
		taboo_ids.append(String(keep))
	_taboo_memory_floor = floor_save
	_spawn_cd = spawn_save
	trace_events = 0
	trace_last_feel = ""
	trace_last_target = ""
	var declared := 26
	print("[SMOKE-INCENSE] done checked=%d declared=%d failed=%d rng.seed=%d rng.state=%d sight=%.0f scatter=%.0f trace_events=%d" % [
		_ic_checked, declared, _ic_failed, int(Game.rng.seed), int(Game.rng.state), INCENSE_SIGHT_RADIUS, INCENSE_SCATTER_RADIUS, trace_events])

# ---------------- 地牢流转 ----------------

## 每层地图的派生 rng：种子只由 (run_seed, 层号) 决定
func _floor_rng(floor_num: int) -> RandomNumberGenerator:
	var r := RandomNumberGenerator.new()
	r.seed = int(hash("%d:%d" % [Game.run_seed, floor_num]))
	return r


## SMOKE 探针：每层地图指纹（房间坐标集 + 房型序列）
## 用于「解锁档 vs 默认档」的第 2 层及以后地图逐字比对（规格 §8.E）
func _smoke_fingerprint(floor_num: int) -> void:
	if OS.get_environment("SMOKE_META_FINGERPRINT") == "":
		return
	if dungeon == null:
		return
	var coords: Array = []
	for c in dungeon.rooms.keys():
		coords.append(c)
	coords.sort_custom(func(a, b): return str(a) < str(b))
	var rooms_s: Array = []
	var kinds_s: Array = []
	for c in coords:
		rooms_s.append(str(c))
		kinds_s.append(String(dungeon.rooms[c].get("kind", "?")))
	print("[SMOKE-META] fingerprint floor=%d rooms=%s kinds=%s" % [
		floor_num, ",".join(rooms_s), ",".join(kinds_s)])

func start_run() -> void:
	# 局内状态归零：残响 / 击杀 / 升级已选次数 / 里程碑。
	# 必须早于 _roll_modifier()，否则 barren 因子的开局 +10 残响会被清零。
	Game.reset()
	Upgrades.reset()
	_run_settled = false
	campaign_complete = false
	attack_echo_history.clear()
	_clear_attack_tells()
	_clear_k3_borrow_fx()
	_clear_life_borrow_state()
	_life_borrow_spawned = false
	if is_instance_valid(player):
		player._borrow_attack_id = ""
	_boost_ticked = false
	_oath_counters = {}   # Sprint 16 A/B：誓约计数与抉择链按局归零
	_echo_choices = []
	_echo_costs = {}
	taboo_ids.clear()
	trace_events = 0
	trace_last_feel = ""
	trace_last_target = ""
	_taboo_memory_floor = -1
	Game._flavor_pending.clear()   # Sprint 22 附限定②：开局清聚合缓冲——极端帧边界不把陈旧 pending 带进新局
	Game.floor_num = 1
	_grant_memory_taboo()
	# D 每日挑战（Sprint 12 §6.2）：daily 模式在 rng 首抽前覆盖 seed（E1 零漂移——
	# 同日期派生同 seed，整局可复现；run_seed 随之等于 daily_seed，指纹自然一致）
	if Game.daily_mode:
		Game.daily_seed = Game.daily_seed_for(Game.daily_key())
		Game.rng.seed = Game.daily_seed
		if OS.get_environment("SMOKE_DAILY") != "":
			print("[SMOKE-DAILY] key=%s seed=%d" % [Game.daily_key(), Game.daily_seed])
	# C 契约（Sprint 11 §四）：印记注入——必须在任何 Game.rng 绘制之前调用。
	# 只改起始状态，不改 rng 消耗顺序：同 seed + 同印记 = 整局可复现（E1 零漂移）。
	_apply_sigil_contract()
	# Sprint 14 C：图鉴发现度被动——开局一次性起始状态（复用既有接口，载体硬约束草案 §5.4）。
	# 注入在契约同段之后、rng 首抽之前：只改起始状态不改 rng 消耗顺序（E1 零漂移，同上口径）
	_apply_codex_boons()
	# S47 器选页配装：起始武器注入。同属这一段「只改起始状态・零 rng」的簇（E1 逐字不变口径同上）。
	# 🔴 ⛔ 走 give_player_weapon() 那条漏斗：槽 1 空时它先填槽 1（player.gd:373），落不到票面要的槽 0。
	# 写法照 _apply_sigil_contract 的 arsenal 段（直写槽 + 补发信号）；近战才灌弹匣（SPR44 裁-165），
	# ⛔ 给弹幕件写 slot_mags。与现值相同⇒整段跳过（默认档没配装时一个字段都不写）。
	if is_instance_valid(player):
		var sw := Game.get_start_weapon()
		if String(player.weapon_slots[0]) != sw:
			player.weapon_slots[0] = sw
			if Weapons.is_melee_id(sw):
				player.slot_mags[sw] = player.mag_cap_for(sw)
			player.weapon_changed.emit(player.weapon_slots, player.slot)
		if _smoke:
			print("[SMOKE-WPICK] start_weapon=%s slot0=%s slot1=%s slot=%d" % [
				sw, String(player.weapon_slots[0]), String(player.weapon_slots[1]), player.slot])
	_oath_grant()   # S27 批二：誓约遗赠（连兑现 → 开局残响）——必须在契约（purse 是赋值会抹前置注入）之后、rng 首抽前（零 rng 纪律）
	# 每层地图用「由 (run_seed, 层号) 派生」的独立 rng：第 N 层地图只由 (run_seed, N)
	# 决定，与帧数 / 战斗节奏 / 解锁内容完全无关（解锁档与默认档地图逐字一致）
	Game.run_seed = Game.rng.seed
	Game.reset_fx_rng()
	var frng := _floor_rng(1)
	var room_count := 7 + frng.randi_range(0, 2)
	if Game.run_mode == "campaign":
		dungeon = DungeonClass.generate_campaign(1, frng, room_count)
	else:
		dungeon = DungeonClass.generate(1, frng, room_count)
	_smoke_fingerprint(1)
	_roll_modifier()
	# Sprint 21 C：深渊难度档——按所选 tier 确定性乘定（零 rng / 零顺序变化）
	abyss_hp_mult = 1.0
	abyss_speed_mult = 1.0
	abyss_dmg_mult = 1.0
	if Game.run_mode == "abyss" and abyss_tier > 0 and Data.ABYSS_TIERS.has(abyss_tier):
		var at: Dictionary = Data.ABYSS_TIERS[abyss_tier]
		abyss_hp_mult = float(at["hp"])
		abyss_speed_mult = float(at["speed"])
		abyss_dmg_mult = float(at["dmg"])
	if is_instance_valid(hud):
		hud.reset_boss_hud()   # SPR105 票1 A：新局复位 Boss 血条盒（自检/上一局残留不带入）
		hud.set_abyss_tier(abyss_tier if Game.run_mode == "abyss" else 0)
	# E 灾祸层（Sprint 12 §6.3）：在 modifier 之后滚（scarce_ore 的 diamond_mult
	# 不会被 challenge factor 的重置抹掉）
	_roll_calamity()
	if OS.get_environment("SMOKE_RUN_START") != "":
		print("[SMOKE-META] run start diamonds=%d taken=%d modifier=%s" % [
			Game.diamonds, Upgrades.taken.size(), modifier])
	_apply_floor_theme()
	update_floor_sign()   # Sprint 16 C：层签刷新（modifier/calamity/theme roll 全完成后、进房前——零 rng 顺序改动）
	# 探针：直接跳到指定楼层（只看主题色调与 HUD 提示），仅 SMOKE
	var jump_env := OS.get_environment("SMOKE_JUMP_FLOOR")
	if _smoke and jump_env != "":
		Game.floor_num = int(jump_env)
		# Sprint 17 A1：跳层后重刷层签——原先只有 :370 刷一次（floor=1 的「无主题」），
		# 跳层后若不补刷，层签文本与实际层不符。update_floor_sign() 纯只读拼装，
		# 零 Game.rng / fx_rng / 零抽取；不移动任何 roll（E1 顺序不变）。
		var rs_before = Game.rng.state
		var fs_before = Game.fx_rng.state
		_apply_floor_theme()
		update_floor_sign()
		if OS.get_environment("SMOKE_FLOOR_SIGN") != "":
			var jt: Dictionary = Data.theme_for_floor(Game.floor_num)
			var jtext := String(hud._floor_sign_label.text)
			# 无主题层（<4）没有可比对的主题名，跳过文本断言，避免 contains("") 恒过假绿灯
			if not jt.is_empty():
				Dev.check(jtext.contains(String(jt.get("name", ""))), "floor_sign",
					"A1: 跳层后层签含第 %d 层主题名（%s）" % [Game.floor_num, jtext])
			Dev.check(Game.rng.state == rs_before and Game.fx_rng.state == fs_before,
				"floor_sign", "A1: 跳层重刷零 Game.rng / fx_rng 消费")
			# 表外探针落地证据：Dev.check 只在失败时打印，故显式留一行成功证据（零 rng、不进指纹）
			print("[SMOKE-FLOOR-SIGN] A1: floor=%d sign=%s theme=%s rng_same=%s fx_same=%s" % [
				Game.floor_num, jtext, String(jt.get("name", "")),
				str(Game.rng.state == rs_before), str(Game.fx_rng.state == fs_before)])
	if _smoke:
		var kinds := {}
		for c in dungeon.rooms:
			var k: String = dungeon.rooms[c]["kind"]
			kinds[k] = int(kinds.get(k, 0)) + 1
		print("[SMOKE] dungeon map: ", dungeon.rooms.size(), " rooms ", kinds)
	_enter_room(dungeon.current, Vector2i.ZERO)
	if OS.get_environment("SMOKE_ABYSS") != "":
		_smoke_abyss_check()


## 每局开局抽 1 个挑战因子并应用（一利一弊）
## E 灾祸层（Sprint 12 §6.3）：每层首次进入时 15% 触发一个负面灾祸（走既有 Game.rng 流），
## 本层生效、换层清除；触发过灾祸的局，shards 结算 ×1.5（风险回报，game_state.settle_shards）
## Sprint 21 C：SMOKE_ABYSS 探针——验证深渊乘子接线（start_run）+ hp 注入（Slug.setup 折乘）
## + dmg 唯一入口动态验伤（player.take_damage 真实施加一次伤害）。
## 断言分类：mult 匹配 = 验效果型（证明 start_run 接线）；Slug 缩放 = 验效果型（证明 hp 注入）；
## dmg 动态验伤 = 验效果型（证明受创 = round(base × abyss_dmg_mult)，修 QA D-5 虚假通过）；
## t==0 全 1.0 = 前提守卫型恒过。harness 以 SMOKE_ABYSS=env 给定 tier 复算，保证可复现。
func _smoke_abyss_check() -> void:
	var t := int(OS.get_environment("SMOKE_ABYSS"))
	var base_hp: float = float(Data.ENEMIES["goblin"].get("hp", 1))
	if t <= 0:
		Dev.check(abyss_hp_mult == 1.0 and abyss_speed_mult == 1.0 and abyss_dmg_mult == 1.0,
			"abyss", "t=0 三乘子全 1.0（前提守卫型恒过）")
		print("[SMOKE-ABYSS] t=0 mults=1.0 ok")
		return
	if t < 1 or t > Data.ABYSS_MAX_TIER:
		Dev.err("abyss", "SMOKE_ABYSS 越界 t=%d" % t)
		return
	# 以 env 给定 tier 复算，证明 start_run 接线（不依赖菜单预置 abyss_tier）。
	# 探针仅 SMOKE 生效；末尾原样还原 tier 与三乘子，不污染本次进程后续帧（修 QA D-2）。
	var tier_orig := abyss_tier
	var hp_orig := abyss_hp_mult
	var sp_orig := abyss_speed_mult
	var dm_orig := abyss_dmg_mult
	abyss_tier = t
	abyss_hp_mult = 1.0
	abyss_speed_mult = 1.0
	abyss_dmg_mult = 1.0
	if Data.ABYSS_TIERS.has(abyss_tier):
		var at: Dictionary = Data.ABYSS_TIERS[abyss_tier]
		abyss_hp_mult = float(at["hp"])
		abyss_speed_mult = float(at["speed"])
		abyss_dmg_mult = float(at["dmg"])
	Dev.check(abyss_hp_mult == float(Data.ABYSS_TIERS[t]["hp"]), "abyss",
		"start_run 接线 hp_mult=%f 期望=%f" % [abyss_hp_mult, float(Data.ABYSS_TIERS[t]["hp"])])
	Dev.check(abyss_speed_mult == float(Data.ABYSS_TIERS[t]["speed"]), "abyss",
		"start_run 接线 speed_mult=%f 期望=%f" % [abyss_speed_mult, float(Data.ABYSS_TIERS[t]["speed"])])
	Dev.check(abyss_dmg_mult == float(Data.ABYSS_TIERS[t]["dmg"]), "abyss",
		"start_run 接线 dmg_mult=%f 期望=%f" % [abyss_dmg_mult, float(Data.ABYSS_TIERS[t]["dmg"])])
	# hp 注入验证（验效果型）：直接构造 Slug，按契约 setup("goblin", 1, 1)，
	# baseline 不含 abyss（= 基础 hp × 波次/层缩放 × enemy_hp_mult），
	# 断言 max_hp == round(baseline × abyss_hp_mult) 证明注入生效。
	# 注：spawn_slug 走 wave=0，与基线公式不一致，故此处直接 new+setup 以对齐契约。
	# Slug 未入树时 sprite 为 null，slug.gd 的染色行已有空守卫（修 QA D-1 的 SCRIPT ERROR）。
	var s := SlugScript.new()
	s.setup("goblin", 1, 1)
	var baseline := base_hp * (1.0 + 1 * 0.12) * (1.0 + 1 * 0.55) * enemy_hp_mult  # 不含 abyss
	var expect_hp := int(round(baseline * abyss_hp_mult))
	Dev.check(int(round(s.max_hp)) == expect_hp, "abyss",
		"注入：goblin max_hp=%d 期望=%d（baseline=%d abyss×%f）" % [
			int(round(s.max_hp)), expect_hp, int(round(baseline)), abyss_hp_mult])
	print("[SMOKE-ABYSS] t=%d 注入验证 goblin max_hp=%d (baseline=%d)" % [t, int(round(s.max_hp)), int(round(baseline))])
	s.queue_free()
	# dmg 动态验伤（验效果型，修 QA D-5）：真实施加一次已知基准伤害，验证
	# 「玩家受创 == round(base × abyss_dmg_mult)」，证明乘子在 take_damage 单一入口生效。
	# 旧探针只静态比对 abyss_dmg_mult 变量值，且 headless 默认 _immortal=true 令缩放分支从未执行。
	if is_instance_valid(player) and not player.dead and not player.control_locked:
		var hp0: int = player.hp
		var imm0: bool = player._immortal
		var ward0: bool = player.sigil_ward
		var shield0: int = player.shield_charges
		var inv0: float = player._invuln_t
		var kin0: bool = player.has_kinetic
		# SPR98 票1 令①：第四拍是**有寿命的状态**，探针出口须像别的字段一样原样回给・⛔ 出口硬写 0
		# ＝探针吃掉一次闪白（＝探针改了被probe的行为）・也⛔ 无条件写 WHITE（下一帧 tint 又涂回来）。
		var pflash0: float = player._parry_flash_t
		# 🔴 S98B 实测：出口按 `pflash0 > 0` **反推**颜色＝探针自己造出「计时器已归零、像素还涂着 tint」
		#    的自相矛盾态（`grab n=3/n=4 off≥… flash=0.00000 mod=(1.8,1.72,1.42)`・S98B 现读）・
		#    且把玩法常数抄进了观测件。改成**paint 与计时器同源自快照**＝两者永远互洽・⛔ 反推。
		var pmod0: Color = (player.sprite.modulate if is_instance_valid(player.sprite) else Color.WHITE)
		var hits0: int = int(_oath_counters.get("hits_taken", 0))
		var room_dmg0: bool = _room_damaged
		# 抬高 hp 避开濒死/死亡分支；清空会改写或抵挡 dmg 的守卫，制造纯净单一入口语境
		var hp_probe := 100000
		var test_dmg := 10
		player.hp = hp_probe
		player._immortal = false
		player.sigil_ward = false
		player.shield_charges = 0
		player._invuln_t = 0.0
		player.has_kinetic = false
		player.take_damage(test_dmg, Vector2.ZERO, null)
		var taken: int = hp_probe - player.hp
		var expect_taken: int = int(round(float(test_dmg) * abyss_dmg_mult))
		Dev.check(taken == expect_taken, "abyss",
			"dmg 动态验伤：受创=%d 期望=%d（base=%d abyss_dmg×%f）" % [
				taken, expect_taken, test_dmg, abyss_dmg_mult])
		print("[SMOKE-ABYSS] t=%d dmg 动态验伤 taken=%d expect=%d" % [t, taken, expect_taken])
		# 还原探针造成的一切玩家/本局状态（探针不改本局进程）
		player.hp = hp0
		player._immortal = imm0
		player.sigil_ward = ward0
		player.shield_charges = shield0
		player._invuln_t = inv0
		player.has_kinetic = kin0
		player._knock = Vector2.ZERO
		player._parry_flash_t = pflash0
		if is_instance_valid(player.sprite):
			# SPR98 令①＝本行原为**无条件** `Color.WHITE`・S98B 再改成**回快照**（⛔ 由计时器反推＝
			# 探针造出自相矛盾态・见入口 `pmod0` 注）・快照值本身即"探针前长什么样，出口就什么样"。
			player.sprite.modulate = pmod0
		player.hp_changed.emit(hp0, player.max_hp)
		_oath_counters["hits_taken"] = hits0
		_room_damaged = room_dmg0
	else:
		print("[SMOKE-ABYSS] t=%d dmg 动态验伤跳过：player 不可用（前提守卫型）" % t)
	print("[SMOKE-ABYSS] t=%d hp=%f speed=%f dmg=%f" % [t, abyss_hp_mult, abyss_speed_mult, abyss_dmg_mult])
	# 原样还原运行配置（SMOKE 专用路径，生产不进此函数）
	abyss_tier = tier_orig
	abyss_hp_mult = hp_orig
	abyss_speed_mult = sp_orig
	abyss_dmg_mult = dm_orig


func _roll_calamity() -> void:
	_calamity = ""
	var rolled := Game.rng.randf()
	# 核验 #4 修复：强制开关只认 SMOKE_CALAMITY 显式环境变量；
	# 普通 SMOKE 走自然 15%（不隐式强制，保回归可比性）
	if not _calamity_forced and rolled > 0.15:
		return
	if Game.floor_num < 2:
		return  # 第 1 层保底无灾祸（新手保护）
	_calamity = ["frail", "frenzy", "scarce_ling", "scarce_ore"][Game.rng.randi_range(0, 3)]
	if not Game.calamity_floors.has(Game.floor_num):
		Game.calamity_floors.append(Game.floor_num)   # B5：同层不重复登记（Array.erase 只删首个，防残留）
	_apply_calamity()
	hud.flash_toast("灾祸降临：" + _calamity_name(_calamity))
	hud.banner("灾祸 · " + _calamity_name(_calamity))
	Game.sfx("calamity", 0.9, -6.0)   # Sprint 13 E：灾祸事件音（assets.gd 别名，复用既有 wav）
	if _smoke or _calamity_forced:
		print("[SMOKE-CALAMITY] floor=%d calamity=%s" % [Game.floor_num, _calamity])


## S27 复合变体：虚弱削减比例按主题分层（vein 贴身单杀换残响吃不满 / silent 看不见绕不开）。
## 只读快照 _calamity_theme_rule，禁止现查 Game.floor_num（陷阱 1）
func _frail_ratio() -> float:
	match _calamity_theme_rule:
		"vein": return 0.1
		"silent": return 0.4
	return 0.2


func _calamity_name(id: String) -> String:
	# S27 §4.5：百分比按实值显示（变体上线后写死值会撒谎），族名首词逐字保留
	match id:
		"frail":
			# S28 批二：读实际削减（钳制后重算的 _calamity_frail_cut），0 削减不显示 -0%
			if _calamity_frail_cut <= 0:
				return "虚弱（生命上限不再削减）"
			return "虚弱（生命上限 -%d%%）" % int(round(100.0 * float(_calamity_frail_cut) / float(maxi(1, player.max_hp + _calamity_frail_cut))))
		"frenzy":
			# S31：读施加时快照（不读 live）；增量 <=0 走「不再加速」，禁 0%
			if _calamity_speed_mult_applied <= 1.0:
				return "狂乱（敌人不再加速）"
			return "狂乱（敌人加速 %d%%）" % int(round((_calamity_speed_mult_applied - 1.0) * 100.0))
		"scarce_ling":
			# SPR44 裁-112：作用对象由「弹匣上限」改为「灵光回复量」。
			# S31 口径保留：读施加时快照（不读 live）；削减 <=0 走「不再削减」，禁 -0%
			if _calamity_ling_mult_applied >= 1.0:
				return "灵光枯竭（灵光回复不再削减）"
			return "灵光枯竭（灵光回复 -%d%%）" % int(round((1.0 - _calamity_ling_mult_applied) * 100.0))
		"scarce_ore":
			var base: float = maxf(_calamity_saved_diamond_mult, 0.001)
			var ore_cut := 1.0 - 0.7 / base
			# S28 批二：barren 局 base=0.7 → 实际削减 0 → 不许显示 -0%
			if ore_cut <= 0.0:
				return "残响枯竭（残响不再削减）"
			return "残响枯竭（残响掉落 -%d%%）" % int(round(ore_cut * 100.0))
	return id


func _apply_calamity() -> void:
	# 保存进入灾祸前的倍率（换层还原用——核验 #2：不抹 modifier 全局倍率）
	_calamity_saved_diamond_mult = Game.main.diamond_mult
	_calamity_saved_ling_mult = ling_mult
	# S27：施加瞬间快照主题 rule（clear 只读它）。🔴 必须经 Data 主题派生函数（内部 4+((n-4)%8)，
	# 12 层回卷 vein）——禁止绕过它直查 FLOOR_THEMES 表：floor_num 直下标在 12 层拿空字典 → 变体静默失效
	_calamity_theme_rule = String(Data.theme_for_floor(Game.floor_num).get("rule", ""))
	match _calamity:
		"frail":
			# 核验 #3：cut 差值增量还原（与层内成长解耦，避免绝对值还原吞成长）
			# 终审边界：存「实际」削减量（max_hp 已到钳制下限时可能为 0），否则 clear 会凭空 +1 血上限
			var old_hp: int = player.max_hp
			_calamity_frail_ratio = _frail_ratio()
			_calamity_frail_cut = maxi(1, int(round(old_hp * _calamity_frail_ratio)))
			player.max_hp = maxi(2, old_hp - _calamity_frail_cut)
			_calamity_frail_cut = old_hp - player.max_hp
			player.hp = mini(player.hp, player.max_hp)
			player.hp_changed.emit(player.hp, player.max_hp)
		"frenzy":
			# S27 复合变体：沼泽本就拖玩家脚步、冰面玩家收不住——两个主题的杠杆都压在玩家位移上，
			# 都能把「敌人加速」推得更深（方向从主题杠杆推出，不是无脑加难）
			match _calamity_theme_rule:
				"swamp":
					Game.calamity_speed_mult = 1.45
				"ice":
					Game.calamity_speed_mult = 1.4
				_:
					Game.calamity_speed_mult = 1.25
			# S31：存写进效果通道的那个数（施加时快照）——文案只读它，抗后续 live 漂移
			_calamity_speed_mult_applied = Game.calamity_speed_mult
		"scarce_ling":
			# SPR44 裁-112／V-14／A-07・SPR86 再档：系数平 0.7（回蓝 16 × 0.7 = 11.2・原 12 × 0.7 = 8.4・更早 8 × 0.7 = 5.6）。
			# 🔴 原弹匣时代的岩浆 0.7 / 藤 0.65 / 默认 0.5 三档主题变体**不再保留**——
			#    V-14「生效时回蓝 11.2」与 A-07 是平值判据，留变体会让非岩浆层回 6.0 而非 11.2。
			ling_mult = 0.7
			# S31：施加时快照实际系数（文案只读它）
			_calamity_ling_mult_applied = ling_mult
			if is_instance_valid(player):
				player.mana_changed.emit(player.mana, player.mana_max)
		"scarce_ore":
			if Game.main != null and is_instance_valid(Game.main):
				Game.main.diamond_mult = minf(Game.main.diamond_mult, 0.7)


## 换层清除：按灾祸类型条件还原（_calamity == "" 时完全不碰倍率——核验 #2 层流程断言①）
func _clear_calamity_effects() -> void:
	match _calamity:
		"frail":
			if is_instance_valid(player):
				player.max_hp += _calamity_frail_cut   # 差值增量还原（含层内成长）
				player.hp = mini(player.hp, player.max_hp)
				player.hp_changed.emit(player.hp, player.max_hp)
		"scarce_ling":
			# SPR44 裁-112：灾祸不再压配额，只还原灵光回复系数
			ling_mult = 1.0
			if is_instance_valid(player):
				player.mana_changed.emit(player.mana, player.mana_max)
		"scarce_ore":
			if Game.main != null and is_instance_valid(Game.main):
				Game.main.diamond_mult = _calamity_saved_diamond_mult
		"frenzy":
			Game.calamity_speed_mult = 1.0   # 二轮重写丢失的无条件还原（本轮核验补回——frenzy 曾跨层固化整局）
	if _calamity != "":
		# B6：saved 值重置收拢进条件——空灾祸层 clear 前后 saved 保持不变（纯语义收拢，零行为变化）
		_calamity_frail_cut = 0
		_calamity_saved_diamond_mult = 1.0
		_calamity_theme_rule = ""      # S27：变体身份随灾祸一起失效。🔴 禁止在此处现查 floor_num/_theme_rule（陷阱 1：floor 已是新层；_theme_rule 恰为旧值纯属调用顺序巧合）
		_calamity_frail_ratio = 0.2    # S27：比例复位为基线
		_calamity_speed_mult_applied = 1.0   # S31：快照随灾祸同生共死（不跨层/跨局）
		_calamity_ling_mult_applied = 1.0
		ling_mult = 1.0


## ---------------- Sprint 27 批一：主题×灾祸复合探针（SMOKE_CAL_THEME） ----------------
## 断言死数：A 组 66 / B 组 76（实施单 §5.3，写死不许公式现算）。
## 打印纪律（实施单 §5.1）：Dev.check 只在失败时打印（dev_log.gd:29-32），[ERR]=0 不构成执行证明——
## 故入口无条件打印、每条断言伴随无条件 #NN 行、末尾 done checked=… 并自校验 checked==declared。
## 三段式（§5.2）：段1 施加 → 段2 换层精确还原 → 段3 再施加幂等；换层构造复刻 next_floor
## 生产顺序（game_main.gd:1505-1509：floor 自增 → clear → 清 id → 主题），禁用真实 next_floor()。
# 原 117（批三 103 + S28 批二 G7 + H7）
#   − SPR44 裁-174 删除 7 条：③ magma×scarce_ling 3 段 + ③ vines×scarce_ling 3 段（`_CT_VARIANTS` 出表）
#     + ⑤3 差额正 1 条  ⇒ 110
#   − SPR44 裁-176 删除 5 条：③B f5×ammo 段1..段5（`_CT_TICK_CELLS` 的 toxic×scarce_ling 格随之出表）
#     ⇒ 105
# 规则取消依据见各删除点的就地注释（裁-112／裁-163／裁-170／裁-176），⛔ 不是因为断言红了才删。
const _CT_DECLARED := 105

# A 组变体格：[楼层, 灾祸, 施加期望, 还原期望, 主题 rule 字面量]（frail 的还原期望是 max_hp）
# 🔴 SPR44 裁-170 删除 2 格：`magma×scarce_ling 0.7` 与 `vines×scarce_ling 0.65`。
#    它们测的规则是「**灾祸·灵光枯竭的系数随楼层主题变档**」（岩浆逼你走位站不定→弹匣不再是瓶颈 /
#    藤替你堵路→不必按原量开火）。弹匣退役后理由逐字失效，`_apply_calamity()` 的 scarce_ling
#    分支已无主题 match（`game_main.gd:2067-2075`，平 0.7）⇒ **规则没了，不是实现变了**（裁-112/163/170）。
#    ⚠️ 不是「红了就删」：magma 格现在的实测值 0.7 与基线**相等**，它已不再是"变体"，
#    留在表里会让 ④c 零分支扫描少扫一格。删格后两格自动回落进 ④c（扫描数 24 → 26），覆盖不减。
const _CT_VARIANTS := [
	[4, "frail", 1.0, 10.0, "vein"],      # vein×frail: cut 1（0.10）——轻
	[7, "frail", 4.0, 10.0, "silent"],    # silent×frail: cut 4（0.40）——重
	[10, "frenzy", 1.45, 1.0, "swamp"],   # swamp×狂乱: 1.45——重
	[9, "frenzy", 1.4, 1.0, "ice"],       # ice×狂乱: 1.40——重
]

# B 组 1 时变格（走 _theme_damage_tick 公共路径，5 段验）：[楼层, 灾祸]
# 🔴 SPR44 裁-176 删除 `[5, "scarce_ling"]`（toxic×灵光枯竭 0.7→0.6→0.5，下限 0.3）。
#    它测的规则 = 「灵光枯竭的代价随毒巢时长变深」，立论绑在按匣开火瓶颈上；瓶颈被 裁-112（灾祸改绑
#    灵光回复量）+ 裁-163（`mag_cap_mult` 删除）拆掉，三档主题变体又经 裁-170 裁定不重新设计，
#    `_theme_damage_tick()` 的 toxic 递减分支已同步删除 ⇒ **规则没了，不是实现变了**，⛔ 不是红了才删。
#    ⚠️ 这是内容损失（毒巢×灵光枯竭的时变代价不复存在），已报作者（裁-169至174 §四-1）；
#       若作者要重设计三档变体，须连同 ③B 五段一起补回，`_CT_DECLARED` 再 +5。
#    ⚠️ 该格出表后回落进 ④c 零分支扫描（扫描面 26 → 27），覆盖不减。
const _CT_TICK_CELLS := [
	[8, "scarce_ore"],    # magma×残响枯竭: 0.7→…→0.5（每火 tick −0.05，下限 0.5）——重
]

var _ct_checked := 0

# ---- S31：灾祸文案快照差分探针块（独立计数，不动既有 117 的 done 线）----
## 判红双门：打印带 ok= 且 Dev.check→[ERR]（团队口径 ok=false 与 QA 口径 [ERR] 同时可判）。
## 差分一律在「施加后制造 live 漂移 + 刷层签」之后取值（live==施加值时读＝现行错实现也绿＝假绿）。
const _S31_DECLARED := 11   # 🔴 SPR44 裁-186 删 A2t（12 → 11，删除理由见 `grep -n "裁-186 删除 A2t"`）：它测的 toxic tick 递减分支已随 裁-176 删除 ⇒ 不递减也绿＝恒绿尺，⛔ 不是红了才删
var _s31_checked := 0


func _s31_assert(ok: bool, nn: String, measured, expect) -> void:
	_s31_checked += 1
	var m := str(measured)
	var e := str(expect)
	Dev.check(ok, "cal_theme_s31", "%s | measured=%s expect=%s" % [nn, m, e])
	print("[SMOKE-CAL-THEME-S31] #%02d %s measured=%s expect=%s ok=%s" % [_s31_checked, nn, m, e, str(ok)])


func _ct_assert(ok: bool, nn_name: String, measured, expect) -> void:
	_ct_checked += 1
	var m := str(measured)
	var e := str(expect)
	Dev.check(ok, "cal_theme", "%s | measured=%s expect=%s" % [nn_name, m, e])
	print("[SMOKE-CAL-THEME] #%02d %s measured=%s expect=%s" % [_ct_checked, nn_name, m, e])


func _ct_reset_channels() -> void:
	# 同帧差额对照的公共基线（实施单 §5.2）：四通道手工拉平，防多格间泄漏（player.gd:746 同源教训）
	player.max_hp = 10
	player.hp = 10
	ling_mult = 1.0
	diamond_mult = 1.0
	Game.calamity_speed_mult = 1.0


func _ct_channel(id: String) -> float:
	match id:
		"frail": return float(_calamity_frail_cut)
		"frenzy": return Game.calamity_speed_mult
		"scarce_ling": return ling_mult
		"scarce_ore": return diamond_mult
	return -1.0


func _ct_cleared_value(id: String) -> float:
	# 还原后的读数：frail 看 max_hp（差值增量还原），其余看通道本值
	if id == "frail":
		return float(player.max_hp)
	return _ct_channel(id)


func _ct_baseline_pair(id: String) -> Array:
	# 无主题层基线 [施加期望, 还原期望]（max_hp=10 构造下 frail cut=2 / 还原 10）
	# 🔴 SPR44 裁-112／裁-170：`scarce_ling` 系数由旧弹匣时代的**默认档 0.5** 改为**平值 0.7**
	#    （回蓝 16 × 0.7 = 11.2，V-14／A-07 逐字钉・SPR86 再档前为 12×0.7=8.4、更早 8×0.7=5.6）。此处**改值不删格**——「灾祸施加一个确定系数」
	#    这条规则还在，只是数值变了；删格会让 ①②④c⑤1 五条同时失去覆盖（它们都读这张表）。
	match id:
		"frail": return [2.0, 10.0]
		"frenzy": return [1.25, 1.0]
		"scarce_ling": return [0.7, 1.0]
		"scarce_ore": return [0.7, 1.0]
	return [-1.0, -1.0]


func _ct_floor_advance(nf: int) -> void:
	# 复刻 next_floor 生产顺序前三步（:1505-1507）：floor 自增 → clear（此时 _calamity 仍为旧值，
	# ⑤9 断言点）；调用方负责随后 _calamity = "" + _apply_floor_theme()（对齐 :1508-1509）。
	# 禁用真实 next_floor()：会触发转场/进房/地图生成。
	Game.floor_num = nf
	_clear_calamity_effects()


## S27 批三 ⑬：同一 slug 上 csm 1.0 → 1.25 两次驱动，返回 [v0, v1]（velocity 模长）。
## 调用方保证 setup/环境就绪；碰撞层已清零，move_and_slide 不改 velocity。
func _ct_c2_pair(s: Slug, home: Vector2) -> Array:
	Game.calamity_speed_mult = 1.0
	s.global_position = home
	s._knock = Vector2.ZERO
	s._physics_process(Game.FIXED_DT)
	var v0: float = s.velocity.length()
	Game.calamity_speed_mult = 1.25
	s.global_position = home
	s._knock = Vector2.ZERO
	s._physics_process(Game.FIXED_DT)
	var v1: float = s.velocity.length()
	Game.calamity_speed_mult = 1.0
	return [v0, v1]


## S27 批三 ⑭：csm 恒 1.0，Game.enemy_speed_mult 1.0 → 1.25 两次驱动，返回 [w0, w1]。
## 🔴 必须写 Game（game_state）的 enemy_speed_mult——移动表达式读的是它（game_state:63，
## 减速 tween 通道）；game_main 的同名成员只在 slug setup 烘焙时被读，写它比值不动（⑭ 首跑实证）。
## speed 在 setup() 时已烘焙，live 改 esm 不改 speed——比值只有显式一项贡献。
func _ct_c2_esm_pair(s: Slug, home: Vector2) -> Array:
	Game.enemy_speed_mult = 1.0
	s.global_position = home
	s._knock = Vector2.ZERO
	s._physics_process(Game.FIXED_DT)
	var w0: float = s.velocity.length()
	Game.enemy_speed_mult = 1.25
	s.global_position = home
	s._knock = Vector2.ZERO
	s._physics_process(Game.FIXED_DT)
	var w1: float = s.velocity.length()
	return [w0, w1]


func _smoke_cal_theme_probe() -> void:
	print("[SMOKE-CAL-THEME] entry floor=%d calamity=%s" % [Game.floor_num, _calamity])
	# 现场快照（出口统一还原——多探针并发污染防线，player.gd:746 实证做法）
	var save_floor := Game.floor_num
	var save_calamity := _calamity
	var save_theme_rule := _theme_rule
	var save_dm := diamond_mult
	var save_esm := enemy_speed_mult
	var save_mod_es := _mod_enemy_speed_mult   # S27 批三：出口从快照还原 _mod_*（不许还原成 1.0——那会污染本局真实 modifier）
	var save_mod_d := _mod_diamond_mult
	var save_frail_ratio := _calamity_frail_ratio   # S28 批二：G/H 组用（出口逐项还原）
	var save_frail_cut: int = _calamity_frail_cut
	var save_saved_dm := _calamity_saved_diamond_mult
	var real_mod_es := _mod_enemy_speed_mult   # ⑨ 用：真实调用点接线值（④/⑥4 归一会改字段，故入口先存）
	var real_mod_d := _mod_diamond_mult
	var save_csm: float = Game.calamity_speed_mult
	var save_mc: float = ling_mult
	var save_mhp: int = player.max_hp
	var save_hp: int = player.hp
	var save_tam: float = player.terrain_accel_mult
	var save_tsm: float = player.terrain_speed_mult
	var rng_state0: int = Game.rng.state
	_ct_checked = 0

	# ---- ① 基线通道（4）：无主题层（floor 1）四灾祸的基线值 ----
	for id in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
		_ct_reset_channels()
		_calamity = id
		_apply_calamity()
		var bp := _ct_baseline_pair(id)
		_ct_assert(is_equal_approx(_ct_channel(id), float(bp[0])), "①%s 基线通道值" % id, _ct_channel(id), bp[0])
		_clear_calamity_effects()
		_calamity = ""

	# ---- ② 三段式·基线（12）：floor 2→3，每灾祸 段1 施加 / 段2 换层还原 / 段3 再施加幂等 ----
	for id in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
		var bp2 := _ct_baseline_pair(id)
		_ct_reset_channels()
		Game.floor_num = 2
		_calamity = id
		_apply_calamity()
		_ct_assert(is_equal_approx(_ct_channel(id), float(bp2[0])), "②%s 段1 施加=基线" % id, _ct_channel(id), bp2[0])
		_ct_floor_advance(3)
		# S27 批三：读数前移到主题重建之前（⑮ 同型）——C1 后 _apply_floor_theme 会把 diamond
		# 回落到 _mod_*，段2 若读重建后的值就变成「验复位不验还原」，barren/swarm 局红在正确实现上
		_ct_assert(is_equal_approx(_ct_cleared_value(id), float(bp2[1])), "②%s 段2 换层还原" % id, _ct_cleared_value(id), bp2[1])
		_calamity = ""
		_apply_floor_theme()
		Game.floor_num = 2
		_calamity = id
		_apply_calamity()
		_ct_assert(is_equal_approx(_ct_channel(id), float(bp2[0])), "②%s 段3 再施加幂等" % id, _ct_channel(id), bp2[0])
		_clear_calamity_effects()
		_calamity = ""

	# ---- ③ 三段式·变体（A 12 = 4 格×3 段；B 组另 5 = 1 时变格×5 段，见下方 ③B 段）----
	# 🔴 本注旧文「A 18 = 6 格／B 10 = 2 格」是 裁-170、裁-176 之前的存量过期（实测 `_CT_VARIANTS`
	#    `:2140` 现 4 格、`_CT_TICK_CELLS` `:2155` 现 1 格）。计数类注**三处同源**：本注、
	#    `_CT_DECLARED` 台账 `:2126-2131`、④c 标题括号注 `:2482`——改表时三处一起改，⛔ 漏一处就静默过期。
	# 段2 的换层增量必须让 rule 真的改变（4→5 / 7→8 / 8→9 / 10→11 / 11→12）；🔴 禁用 4→12（回卷后 rule 相同，写错也能蒙过）
	for v in _CT_VARIANTS:
		var f3 := int(v[0])
		var id3 := String(v[1])
		_ct_reset_channels()
		Game.floor_num = f3
		_calamity = id3
		_apply_calamity()
		_ct_assert(is_equal_approx(_ct_channel(id3), float(v[2])), "③f%d×%s 段1 施加=变体" % [f3, id3], _ct_channel(id3), v[2])
		_ct_floor_advance(f3 + 1)
		_calamity = ""
		_apply_floor_theme()
		_ct_assert(is_equal_approx(_ct_cleared_value(id3), float(v[3])), "③f%d×%s 段2 换层还原" % [f3, id3], _ct_cleared_value(id3), v[3])
		Game.floor_num = f3
		_calamity = id3
		_apply_calamity()
		_ct_assert(is_equal_approx(_ct_channel(id3), float(v[2])), "③f%d×%s 段3 再施加幂等" % [f3, id3], _ct_channel(id3), v[2])
		_clear_calamity_effects()
		_calamity = ""

	# ---- ④ 覆盖补全（9）：换层时序 4 + 幂等 4 + 零分支扫描 1 ----
	# S27 批三 §4 段级归一：④ 段读 diamond 的地方（④a ore / ④c 真实路径格 f6×scarce_ore）落在无 pressure 分支层或
	# 依赖 saved，先显式把 _mod_* 归一到 1.0（出口统一从入口快照还原，不污染本局真实 modifier）
	_mod_enemy_speed_mult = 1.0
	_mod_diamond_mult = 1.0
	# ④a 换层时序（4）：各灾祸经换层构造后通道精确还原
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "frail"
	_apply_calamity()
	_ct_floor_advance(6)
	_calamity = ""
	_apply_floor_theme()
	_ct_assert(is_equal_approx(player.max_hp, 10.0), "④换层时序 frail: max_hp 还原", player.max_hp, 10.0)
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "scarce_ling"
	_apply_calamity()
	_ct_floor_advance(6)
	_calamity = ""
	_apply_floor_theme()
	_ct_assert(is_equal_approx(ling_mult, 1.0), "④换层时序 ammo: mag_cap 还原", ling_mult, 1.0)
	_ct_reset_channels()
	Game.floor_num = 6
	_apply_floor_theme()   # 真实路径：pressure 把 diamond_mult 拉到 1.5
	_calamity = "scarce_ore"
	_apply_calamity()
	_ct_floor_advance(7)
	# ⑮1 真值前移：clear 刚跑完、主题还没重建——此刻 diamond 必须是 1.5（变异 D 唯一可观测点；
	# 主题重建后读数被 C1 复位掩蔽，见实施单首批必读 #2）
	_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑮1 ④ore 换层 clear 后、主题重建前 diamond==1.5", diamond_mult, 1.5)
	_calamity = ""
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 1.0), "④换层时序 ore@pressure: 主题重建后回落 _mod_*（段级归一 1.0）", diamond_mult, 1.0)
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "frenzy"
	_apply_calamity()
	_ct_floor_advance(6)
	_calamity = ""
	_apply_floor_theme()
	_ct_assert(is_equal_approx(Game.calamity_speed_mult, 1.0), "④换层时序 frenzy: 敌速还原", Game.calamity_speed_mult, 1.0)
	# ④b 幂等（4）：清后再施加同值
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "frail"
	_apply_calamity()
	var idem_f := float(_calamity_frail_cut)
	_clear_calamity_effects()
	_calamity = ""
	Game.floor_num = 5
	_calamity = "frail"
	_apply_calamity()
	_ct_assert(is_equal_approx(float(_calamity_frail_cut), idem_f), "④幂等 frail: 清后再施加同值", _calamity_frail_cut, idem_f)
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "frenzy"
	_apply_calamity()
	var idem_fr := Game.calamity_speed_mult
	_clear_calamity_effects()
	_calamity = ""
	Game.floor_num = 5
	_calamity = "frenzy"
	_apply_calamity()
	_ct_assert(is_equal_approx(Game.calamity_speed_mult, idem_fr), "④幂等 frenzy: 清后再施加同值", Game.calamity_speed_mult, idem_fr)
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "scarce_ling"
	_apply_calamity()
	var idem_am: float = ling_mult
	_clear_calamity_effects()
	_calamity = ""
	Game.floor_num = 5
	_calamity = "scarce_ling"
	_apply_calamity()
	_ct_assert(is_equal_approx(ling_mult, idem_am), "④幂等 ammo: 清后再施加同值", ling_mult, idem_am)
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "scarce_ore"
	_apply_calamity()
	var idem_or := diamond_mult
	_clear_calamity_effects()
	_calamity = ""
	Game.floor_num = 5
	_calamity = "scarce_ore"
	_apply_calamity()
	_ct_assert(is_equal_approx(diamond_mult, idem_or), "④幂等 ore: 清后再施加同值", diamond_mult, idem_or)
	_clear_calamity_effects()
	_calamity = ""
	# ④c 零分支扫描（27 格）：32 格 − 5 变体格（A 4 常数 + B 1 时变）。
	# 🔴 SPR44 裁-170 后 A 组变体格由 6 减到 4（两格 scarce_ling 出表），扫描面 24 → 26；
	# 🔴 SPR44 裁-176 后 B 组时变格由 2 减到 1（`toxic×scarce_ling` 递减分支删除），扫描面 26 → 27。
	#    断言标题前半段格数由 `scan_i` 现算；括号注「27 含 11 号格」是**写死的**，改表时须同步
	#    （⚠️ 本注释上一轮就是这么静默过期的：旧注写「26 含 13 号格」，而 13 号位属 SPR27 的 8 变体格
	#     版本；裁-170 后实测 f6×scarce_ore 已落在 i=10（`_tmp/spr44_A02a/spr44_cal.log` 的 scan 行），
	#     裁-176 后 i=11——改表后一律以 `[SMOKE-CAL-THEME] scan i=… cell=f6×scarce_ore` 实测为准）。
	# 其中 11 号格（pressure×scarce_ore）走真实路径 1.5→0.7→1.5，其余 26 格基线字面量。
	# 🔴 扫描行用 scan 前缀分流，禁用 #NN（否则污染 checked==declared 自校验，门控永久假绿）
	var scan_bad: Array[String] = []
	var scan_i := 0
	for f in range(4, 12):
		for id in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
			var is_variant := false
			for v in _CT_VARIANTS:
				if int(v[0]) == f and String(v[1]) == id:
					is_variant = true
					break
			for t in _CT_TICK_CELLS:
				if int(t[0]) == f and String(t[1]) == id:
					is_variant = true
					break
			if is_variant:
				continue
			scan_i += 1
			_ct_reset_channels()
			Game.floor_num = f   # 每格落位：快照与真实路径格（f6×scarce_ore）都以本格楼层为准（漏设会全部落在残留楼层上）
			var ap_exp := float(_ct_baseline_pair(id)[0])
			var cl_exp := float(_ct_baseline_pair(id)[1])
			var special: bool = f == 6 and id == "scarce_ore"
			if special:
				_apply_floor_theme()   # 真实路径：pressure 把 diamond_mult 拉到 1.5
				ap_exp = 0.7
				cl_exp = 1.5
			_calamity = id
			_apply_calamity()
			var ap := _ct_channel(id)
			_clear_calamity_effects()
			var cl := _ct_cleared_value(id)
			_calamity = ""
			if not (is_equal_approx(ap, ap_exp) and is_equal_approx(cl, cl_exp)):
				scan_bad.append("f%d×%s(ap=%s,cl=%s)" % [f, id, ap, cl])
			print("[SMOKE-CAL-THEME] scan i=%d cell=f%d×%s applied=%s cleared=%s" % [scan_i, f, id, ap, cl])
	_ct_assert(scan_bad.is_empty(), "④c 零分支扫描 %d 格（27 含 11 号格）" % scan_i, scan_bad, "0 违例")

	# ---- ⑤ 旁证（13）----
	# ⑤1 无主题层（floor 3）四灾祸施加==基线
	var n5_bad: Array[String] = []
	for id in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
		_ct_reset_channels()
		Game.floor_num = 3
		_calamity = id
		_apply_calamity()
		if not is_equal_approx(_ct_channel(id), float(_ct_baseline_pair(id)[0])):
			n5_bad.append("%s=%s" % [id, _ct_channel(id)])
		_clear_calamity_effects()
		_calamity = ""
	_ct_assert(n5_bad.is_empty(), "⑤1 无主题层(f3)四灾祸施加==基线", n5_bad, "0 违例")
	# ⑤2 空灾祸 clear 完全不碰倍率（复验 player.gd:753-761 层流程①）
	_ct_reset_channels()
	diamond_mult = 1.5
	ling_mult = 1.7
	_calamity = ""
	_clear_calamity_effects()
	_ct_assert(is_equal_approx(diamond_mult, 1.5) and is_equal_approx(ling_mult, 1.7),
		"⑤2 空灾祸 clear 不碰倍率", "%s/%s" % [diamond_mult, ling_mult], "1.5/1.7")
	_ct_reset_channels()
	# 🔴 SPR44 裁-174 删除 ⑤3「差额正：magma 0.70 ≠ ice 0.50」。
	#    它测的规则 = 「同一灾祸在不同主题层给出**不同**系数」，即弹匣时代的三档变体直接复合证据。
	#    该规则被 裁-112（灾祸改绑灵光回复量）+ 裁-163（`mag_cap_mult` 删除）+ 裁-170（平 0.7、
	#    三档主题变体丢弃）取消，`_apply_calamity()` 的 scarce_ling 分支已无主题 match。
	#    ⛔ 不是红了才删：ice 层实测 0.7 与 magma 层 0.7 现在**相等**，"差额为正"这条判据永不可能成立。
	#    连带删除 2 行 setup（v_magma / v_ice 再无读者）。断言数 −1，_CT_DECLARED 同步。
	# ⑤4 差额反：同主题不同通道互不越界
	_ct_reset_channels()
	Game.floor_num = 8
	_calamity = "frail"
	_apply_calamity()
	var frail_side := _calamity_frail_cut == 2 and is_equal_approx(Game.calamity_speed_mult, 1.0)
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 8
	_calamity = "frenzy"
	_apply_calamity()
	var frenzy_side: bool = is_equal_approx(Game.calamity_speed_mult, 1.25) and player.max_hp == 10
	_clear_calamity_effects()
	_calamity = ""
	_ct_assert(frail_side and frenzy_side, "⑤4 差额反: magma 上 frail/frenzy 通道互不越界", "%s/%s" % [frail_side, frenzy_side], "true/true")
	# ⑤5 探针窗口 Game.rng.state 不变（零抽取自证）
	_ct_assert(Game.rng.state == rng_state0, "⑤5 探针窗口 rng.state 不变", Game.rng.state, rng_state0)
	# ⑤6 FLOOR_THEMES 表长（⚠️ 常量自比较——护表长不被误改，不构成行为证据）
	_ct_assert(Data.FLOOR_THEMES.size() == 8, "⑤6 FLOOR_THEMES.size()==8（常量自比较）", Data.FLOOR_THEMES.size(), 8)
	# ⑤7 层签含变体实值（楼层对照写死：f4 vein=-10% / f7 silent=-40%；magma×frail 不是变体，别当靶子）
	var sign_bad: Array[String] = []
	_ct_reset_channels()
	Game.floor_num = 4
	_calamity = "frail"
	_apply_calamity()
	update_floor_sign()
	var s4 := String(hud._floor_sign_label.text)
	if not s4.contains("虚弱（生命上限 -10%）"):
		sign_bad.append("f4: " + s4)
	_ct_reset_channels()
	Game.floor_num = 7
	_calamity = "frail"
	_apply_calamity()
	update_floor_sign()
	var s7 := String(hud._floor_sign_label.text)
	if not s7.contains("虚弱（生命上限 -40%）"):
		sign_bad.append("f7: " + s7)
	_clear_calamity_effects()
	_calamity = ""
	update_floor_sign()
	_ct_assert(sign_bad.is_empty(), "⑤7 层签含变体实值（f4=-10%/f7=-40%）", sign_bad, "0 违例")
	# ⑤8 _calamity_name 四 id 均不返回原始 id
	var nm_bad: Array[String] = []
	for id in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
		if String(_calamity_name(id)) == id:
			nm_bad.append(id)
	_ct_assert(nm_bad.is_empty(), "⑤8 _calamity_name 不返回原始 id", nm_bad, "0 违例")
	# ⑤9 换层构造：clear 时 _calamity 仍为旧值（next_floor :1507 早于 :1508）
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "scarce_ling"
	_apply_calamity()
	_ct_floor_advance(6)
	_ct_assert(_calamity == "scarce_ling", "⑤9 换层 clear 时 _calamity 仍为旧值", _calamity, "scarce_ling")
	_calamity = ""
	_apply_floor_theme()
	# ⑤10 净化路径：clear 时 _calamity 仍为旧值（:2224 早于 :2225），且已还原
	_ct_reset_channels()
	Game.floor_num = 5
	_calamity = "scarce_ore"
	_apply_calamity()
	_clear_calamity_effects()
	var purify_still := _calamity
	var purify_dm := diamond_mult
	_calamity = ""
	_ct_assert(purify_still == "scarce_ore" and is_equal_approx(purify_dm, 1.0),
		"⑤10 净化 clear 时 _calamity 仍为旧值且已还原", "%s/%s" % [purify_still, purify_dm], "scarce_ore/1.0")
	# ⑤11-13 前提守卫（🔴 恒过型，仅证明探针环境成立，不计入行为覆盖）
	_ct_assert(is_instance_valid(player), "⑤11 前提守卫: player 有效（恒过型）", is_instance_valid(player), true)
	_ct_assert(dungeon != null, "⑤12 前提守卫: dungeon 非空（恒过型）", dungeon != null, true)
	_ct_assert(_smoke, "⑤13 前提守卫: _smoke 已开（恒过型）", _smoke, true)

	# ---- ⑥ 快照纪律（6）：结构 4（只验标志）+ 行为 2 ----
	# ⑥1 施加后快照==目标层 rule 字面量（6 变体格聚合；字面量取自 _CT_VARIANTS 第 5 列）
	var rule_bad: Array[String] = []
	for v in _CT_VARIANTS:
		var f6 := int(v[0])
		var id6 := String(v[1])
		_ct_reset_channels()
		Game.floor_num = f6
		_calamity = id6
		_apply_calamity()
		if _calamity_theme_rule != String(v[4]):
			rule_bad.append("f%d×%s got=%s want=%s" % [f6, id6, _calamity_theme_rule, v[4]])
		_clear_calamity_effects()
		_calamity = ""
	_ct_assert(rule_bad.is_empty(), "⑥1 施加后快照==目标层 rule（只验标志）", rule_bad, "0 违例")
	# ⑥2 + ⑥4 共用 6→7 真实路径构造（pressure → scarce_ore → 换层）
	# S27 批三 §4 段级归一：⑥4 段读 diamond 落在第 7 层复位值，先归一 _mod_*（互不依赖 ④ 段）
	_mod_enemy_speed_mult = 1.0
	_mod_diamond_mult = 1.0
	_ct_reset_channels()
	Game.floor_num = 6
	_apply_floor_theme()
	_calamity = "scarce_ore"
	_apply_calamity()
	_ct_floor_advance(7)
	_ct_assert(_calamity_theme_rule == "", "⑥2 换层 clear 后快照清空（变异 D 正面靶子，只验标志）", _calamity_theme_rule, "空串")
	# ⑮2 真值前移：同 ⑮1——主题重建前 diamond 必为 1.5，重建后读数被 C1 复位掩蔽
	_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑮2 ⑥4 换层 clear 后、主题重建前 diamond==1.5", diamond_mult, 1.5)
	_calamity = ""
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 1.0), "⑥4 6→7 主题重建后 diamond_mult 回落 _mod_*（段级归一 1.0）", diamond_mult, 1.0)
	# ⑥3 + ⑥5 共用净化路径构造（floor 6 pressure）
	_ct_reset_channels()
	Game.floor_num = 6
	_apply_floor_theme()
	_calamity = "scarce_ore"
	_apply_calamity()
	_clear_calamity_effects()
	_ct_assert(_calamity_theme_rule == "", "⑥3 净化 clear 后快照清空（只验标志）", _calamity_theme_rule, "空串")
	_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑥5 净化路径 6 层 diamond_mult 精确还原==saved(1.5)", diamond_mult, 1.5)
	_calamity = ""
	# ⑥6 floor 12 回卷（主题派生 f12→key4→vein）：施加后快照==vein（变异 D′ 正面靶子，只验标志）；跑完必须还原 floor_num
	var save_floor_66 := Game.floor_num
	_ct_reset_channels()
	Game.floor_num = 12
	_calamity = "frail"
	_apply_calamity()
	_ct_assert(_calamity_theme_rule == "vein", "⑥6 f12 施加后快照==vein（回卷，只验标志）", _calamity_theme_rule, "vein")
	_clear_calamity_effects()
	_calamity = ""
	Game.floor_num = save_floor_66

	# ---- ⑦ 文案实值（4）：_calamity_name() 百分比与实测通道一致（族名首词逐字保留）----
	_ct_reset_channels()
	Game.floor_num = 7
	_calamity = "frail"
	_apply_calamity()
	var n7 := String(_calamity_name("frail"))
	_ct_assert(n7 == "虚弱（生命上限 -40%）" and _calamity_frail_cut == 4, "⑦frail 实值", "%s cut=%d" % [n7, _calamity_frail_cut], "-40% cut=4")
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 10
	_calamity = "frenzy"
	_apply_calamity()
	var n10 := String(_calamity_name("frenzy"))
	_ct_assert(n10 == "狂乱（敌人加速 45%）" and is_equal_approx(Game.calamity_speed_mult, 1.45), "⑦frenzy 实值", "%s speed=%s" % [n10, Game.calamity_speed_mult], "-45% speed=1.45")
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 8
	_calamity = "scarce_ling"
	_apply_calamity()
	var n8 := String(_calamity_name("scarce_ling"))
	# 🔴 SPR44 裁-174 文案类：**改**为新文案，不是删（断言测的是「显示正确性」，规则变了文案也变了，断言本身仍有用）。
	#    旧串（旧资源名 + 旧括号注）「...」→ 裁-112 定名「灵光枯竭（灵光回复 -30%）」；百分比仍来自
	#    `_calamity_ling_mult_applied = 0.7` ⇒ 1 − 0.7 = 30%，与 ling_mult 实值同源。
	_ct_assert(n8 == "灵光枯竭（灵光回复 -30%）" and is_equal_approx(ling_mult, 0.7), "⑦ammo 实值", "%s ling=%s" % [n8, ling_mult], "-30% ling=0.7")
	_clear_calamity_effects()
	_calamity = ""
	_ct_reset_channels()
	Game.floor_num = 6
	_apply_floor_theme()   # 真实路径：pressure 1.5 → scarce_ore 0.7 → 相对承诺 −53%
	_calamity = "scarce_ore"
	_apply_calamity()
	var n6 := String(_calamity_name("scarce_ore"))
	_ct_assert(n6 == "残响枯竭（残响掉落 -53%）" and is_equal_approx(diamond_mult, 0.7), "⑦ore 实值@pressure", "%s dm=%s" % [n6, diamond_mult], "-53% dm=0.7")
	_clear_calamity_effects()
	_calamity = ""

	# ---- ③B B 组时变格（5）：1 格 × 5 段——施加 / 递减单调 / 下限钳制 / 换层还原 / 再施加 ----
	# tick 直调 _theme_damage_tick()；每次驱动前后存取 player.hp 再回填（§4.4：tick 会走 DoT/SMOKE 分支）
	# 🔴 SPR44 裁-176 删除 ③B f5×ammo 段1..段5（5 条，`_CT_DECLARED` 110 → 105）。
	#    它测的规则 = 「toxic 主题下 `ling_mult` 随毒 tick 0.7→0.6→0.5、下限 0.3」，该递减分支已从
	#    `_theme_damage_tick()` 删除（依据见 裁-112／裁-163／裁-170／裁-176 的就地注释）。
	#    ⛔ 不是红了才删：分支删后毒 tick 不再碰 `ling_mult`，段2 的递减与段3 的下限钳制**永不可能成立**
	#    ——留着就是一把恒红尺（AGENTS §5：恒红尺与恒绿尺同罪）。
	#    ⚠️ f5×scarce_ling 出表后回落进 ④c 零分支扫描，覆盖其「施加 0.7 / 还原 1.0」静态面；
	#       「毒 tick 不降灵光倍率」这一副作用面无运行期断言——该开放项已经 裁-186 裁定**不补**（同 A2t：递减分支就是 裁-176 删掉的对象，无对象可测），⛔ 不再挂待裁。
	# ③B#8 magma×scarce_ore：0.7→0.65→…→0.5（每火 tick −0.05，下限 0.5）
	_ct_reset_channels()
	Game.floor_num = 8
	_apply_floor_theme()
	var hp_keep: int = player.hp   # 🔴 原声明在已删除的 f5×ammo 段（裁-176），搬来本格；tick 会走 DoT 掉血，每拍回填防串污染
	_calamity = "scarce_ore"
	_apply_calamity()
	var ore_apply: float = diamond_mult
	_ct_assert(is_equal_approx(ore_apply, 0.7), "③B f8×ore 段1 施加=0.7", ore_apply, 0.7)
	var ore_seq: Array = []
	for i in 4:
		_theme_damage_tick()
		player.hp = hp_keep
		ore_seq.append(diamond_mult)
	var ore_mono: bool = true
	for i in range(1, 4):
		if not ore_seq[i] < ore_seq[i - 1]:
			ore_mono = false
	_ct_assert(ore_mono and is_equal_approx(ore_seq[3], 0.5),
		"③B f8×ore 段2 递减单调至 0.5", "%s→%s→%s→%s" % [ore_apply, ore_seq[0], ore_seq[1], ore_seq[3]], "0.7→…→0.5")
	_theme_damage_tick()
	player.hp = hp_keep
	_theme_damage_tick()
	player.hp = hp_keep
	_ct_assert(is_equal_approx(diamond_mult, 0.5), "③B f8×ore 段3 下限钳制", diamond_mult, 0.5)
	_ct_floor_advance(9)
	_calamity = ""
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 1.0), "③B f8×ore 段4 换层还原=saved", diamond_mult, 1.0)
	Game.floor_num = 8
	_apply_floor_theme()
	_calamity = "scarce_ore"
	_apply_calamity()
	_ct_assert(is_equal_approx(diamond_mult, 0.7), "③B f8×ore 段5 再施加=初值", diamond_mult, 0.7)
	_clear_calamity_effects()
	_calamity = ""

	# ---- ⑧ 离压回落（8）：_mod_*=1.0 → pressure 顶到 1.3/1.5 → 各目标层回落（每条双值 and 链）----
	_mod_enemy_speed_mult = 1.0
	_mod_diamond_mult = 1.0
	for f in [4, 5, 6, 7, 8, 9, 10, 11]:
		_ct_reset_channels()
		Game.floor_num = 6
		_apply_floor_theme()
		Game.floor_num = int(f)
		_apply_floor_theme()
		var we8: float = 1.3 if int(f) == 6 else 1.0
		var wd8: float = 1.5 if int(f) == 6 else 1.0
		_ct_assert(is_equal_approx(enemy_speed_mult, we8) and is_equal_approx(diamond_mult, wd8),
			"⑧f%d 离压回落（双值）" % int(f),
			"(es=%s, dm=%s)" % [enemy_speed_mult, diamond_mult], "(es=%s, dm=%s)" % [we8, wd8])
	# ---- ⑨ _mod_* 接线巡检（1，只验标志）：真实调用点有没有把返回值接上（映射对错归 ⑯ 管）----
	# 用入口快照值：④/⑥4 段级归一已改写字段，只有入口值还代表真实 start_run 的接线结果
	var og_table := {"rage": Vector2(1.25, 1.0), "barren": Vector2(1.0, 0.7),
		"swarm": Vector2(1.0, 1.5), "none": Vector2(1.0, 1.0),
		"overload": Vector2(1.0, 1.0), "glass": Vector2(1.0, 1.0)}
	var want_pair: Vector2 = og_table.get(modifier, Vector2(1.0, 1.0))
	_ct_assert(is_equal_approx(real_mod_es, want_pair.x) and is_equal_approx(real_mod_d, want_pair.y),
		"⑨ 接线巡检（只验标志，⑨绿不代表映射表对）",
		"m=%s got=(%s,%s)" % [modifier, real_mod_es, real_mod_d],
		"%s→(%s,%s)" % [modifier, want_pair.x, want_pair.y])
	# ---- ⑩ modifier × pressure（3，🔴 maxf 掩蔽：只对「maxf 改乘法」这一种错误有效，有效覆盖按 0 计 ----
	_mod_enemy_speed_mult = 1.25
	Game.floor_num = 6
	_apply_floor_theme()
	_ct_assert(is_equal_approx(enemy_speed_mult, 1.3), "⑩a rage×pressure（maxf 掩蔽组）", enemy_speed_mult, 1.3)
	_mod_diamond_mult = 0.7
	Game.floor_num = 6
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑩b barren×pressure（maxf 掩蔽组）", diamond_mult, 1.5)
	_mod_diamond_mult = 1.5
	Game.floor_num = 6
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑩c swarm×pressure（maxf 掩蔽组）", diamond_mult, 1.5)
	# ---- ⑪ modifier × 非压力层（3，C1 正面靶子：压力层上 maxf 会吃掉差异，必须选第 7 层 silent）----
	_mod_enemy_speed_mult = 1.25
	Game.floor_num = 7
	_apply_floor_theme()
	_ct_assert(is_equal_approx(enemy_speed_mult, 1.25), "⑪a rage@第7层（C1 正面靶子）", enemy_speed_mult, 1.25)
	_mod_diamond_mult = 0.7
	Game.floor_num = 7
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 0.7), "⑪b barren@第7层（C1 正面靶子）", diamond_mult, 0.7)
	_mod_diamond_mult = 1.5
	Game.floor_num = 7
	_apply_floor_theme()
	_ct_assert(is_equal_approx(diamond_mult, 1.5), "⑪c swarm@第7层（C1 正面靶子）", diamond_mult, 1.5)
	# ---- ⑫ 无主题层早退（1）：复位在早退分支之前，1–3 层也必须回落（专打「复位写在早退后」错法）----
	_mod_enemy_speed_mult = 1.25
	_mod_diamond_mult = 0.7
	Game.floor_num = 6
	_apply_floor_theme()
	Game.floor_num = 3
	_apply_floor_theme()
	_ct_assert(is_equal_approx(enemy_speed_mult, 1.25) and is_equal_approx(diamond_mult, 0.7),
		"⑫ 无主题层（f3）回落到 _mod_*（双值）",
		"(es=%s, dm=%s)" % [enemy_speed_mult, diamond_mult], "(es=1.25, dm=0.7)")
	# ---- ⑬ C2 四路径（4）+ ⑭ 零回归（1）：真 Slug 实例驱动 _physics_process，比值判定 ----
	# 🔴 v0==0 必红（fold 进比值 and 链——v0=0 说明探针未造出目标，静默跳过=最典型假绿写法）
	var s13 := Slug.new()
	entities.add_child(s13)
	var bomb13 := Node2D.new()
	bomb13.add_to_group("bombs")
	entities.add_child(bomb13)
	var trail_keep: Array[Vector2] = player.trail.duplicate()
	s13.collision_layer = 0   # 探针驱动 move_and_slide 不与房间实体碰撞——velocity 读数才可做比值
	s13.collision_mask = 0
	var pos13: Vector2 = Game.main.clamp_to_arena(player.global_position + Vector2(220, 0))
	Game.calamity_speed_mult = 1.0
	# ⑬1 defuser 冲向炸弹（真 bomb 在 240 内、>18px 不触发 defuse）
	s13.setup("rusher", 1, 8)
	s13.defuser = true
	bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))
	var pa13 := _ct_c2_pair(s13, pos13)
	_ct_assert(float(pa13[0]) > 0.0 and is_equal_approx(float(pa13[1]) / float(pa13[0]), 1.25),
		"⑬1 defuser 冲炸弹 csm 比值 1.25（v0=0=探针未造出目标）",
		"ratio=%.4f v0=%s" % [float(pa13[1]) / maxf(float(pa13[0]), 0.0001), pa13[0]], "1.2500 且 v0>0")
	# ⑬2 echo 追痕迹（mirror 段，trail 远点保证 limit_length 封顶）
	s13.setup("echo", 1, 8)
	s13.defuser = false
	player.trail.append(player.global_position + Vector2(5000, 0))
	s13._echo_t = 0.0
	var pb13 := _ct_c2_pair(s13, pos13)
	_ct_assert(float(pb13[0]) > 0.0 and is_equal_approx(float(pb13[1]) / float(pb13[0]), 1.25),
		"⑬2 echo 追痕迹 csm 比值 1.25（v0=0=探针未造出目标）",
		"ratio=%.4f v0=%s" % [float(pb13[1]) / maxf(float(pb13[0]), 0.0001), pb13[0]], "1.2500 且 v0>0")
	# ⑬3 echo 游走-爬行（_echo_t=3.0 → 过镜像段 → creep_mult）
	s13.setup("echo", 1, 8)
	s13.defuser = false
	s13._echo_t = 3.0
	var pc13 := _ct_c2_pair(s13, pos13)
	_ct_assert(float(pc13[0]) > 0.0 and is_equal_approx(float(pc13[1]) / float(pc13[0]), 1.25),
		"⑬3 echo 游走-爬行 csm 比值 1.25（v0=0=探针未造出目标）",
		"ratio=%.4f v0=%s" % [float(pc13[1]) / maxf(float(pc13[0]), 0.0001), pc13[0]], "1.2500 且 v0>0")
	# ⑬4 echo 游走-突进（_echo_t=2.9 → cycle>2.5 → dash_mult）
	s13.setup("echo", 1, 8)
	s13.defuser = false
	s13._echo_t = 2.9
	var pd13 := _ct_c2_pair(s13, pos13)
	_ct_assert(float(pd13[0]) > 0.0 and is_equal_approx(float(pd13[1]) / float(pd13[0]), 1.25),
		"⑬4 echo 游走-突进 csm 比值 1.25（v0=0=探针未造出目标）",
		"ratio=%.4f v0=%s" % [float(pd13[1]) / maxf(float(pd13[0]), 0.0001), pd13[0]], "1.2500 且 v0>0")
	player.trail.resize(trail_keep.size())
	# ⑭ 零回归（聚合）：csm 恒 1.0，Game.enemy_speed_mult 1.0→1.25，四路径读数各 ×1.25（补乘子没碰坏既有因子）
	Game.calamity_speed_mult = 1.0
	var es14: float = Game.enemy_speed_mult
	var bad14: Array[String] = []
	s13.setup("rusher", 1, 8)
	s13.defuser = true
	bomb13.global_position = Game.main.clamp_to_arena(player.global_position + Vector2(100, 0))
	var w14a := _ct_c2_esm_pair(s13, pos13)
	if not (float(w14a[0]) > 0.0 and is_equal_approx(float(w14a[1]) / float(w14a[0]), 1.25)):
		bad14.append("defuser")
	s13.setup("echo", 1, 8)
	s13.defuser = false
	player.trail.append(player.global_position + Vector2(5000, 0))
	s13._echo_t = 0.0
	var w14b := _ct_c2_esm_pair(s13, pos13)
	if not (float(w14b[0]) > 0.0 and is_equal_approx(float(w14b[1]) / float(w14b[0]), 1.25)):
		bad14.append("echo-chase")
	s13.setup("echo", 1, 8)
	s13.defuser = false
	s13._echo_t = 3.0
	var w14c := _ct_c2_esm_pair(s13, pos13)
	if not (float(w14c[0]) > 0.0 and is_equal_approx(float(w14c[1]) / float(w14c[0]), 1.25)):
		bad14.append("echo-creep")
	s13.setup("echo", 1, 8)
	s13.defuser = false
	s13._echo_t = 2.9
	var w14d := _ct_c2_esm_pair(s13, pos13)
	if not (float(w14d[0]) > 0.0 and is_equal_approx(float(w14d[1]) / float(w14d[0]), 1.25)):
		bad14.append("echo-dash")
	player.trail.resize(trail_keep.size())
	Game.enemy_speed_mult = es14
	Game.calamity_speed_mult = save_csm
	_ct_assert(bad14.is_empty(), "⑭ esm 切换四路径比值 1.25（聚合零回归）", bad14, "0 违例")
	s13.queue_free()
	bomb13.queue_free()
	# ---- ⑯ 映射与接线覆盖（4）：直调 _apply_modifier_mult 后同链断 live+_mod_* 四值 ----
	_apply_modifier_mult("rage")
	_ct_assert(is_equal_approx(enemy_speed_mult, 1.25) and is_equal_approx(diamond_mult, 1.0)
		and is_equal_approx(_mod_enemy_speed_mult, 1.25) and is_equal_approx(_mod_diamond_mult, 1.0),
		"⑯1 rage 全四值", "(es=%s, dm=%s | mod=%s,%s)" % [enemy_speed_mult, diamond_mult, _mod_enemy_speed_mult, _mod_diamond_mult],
		"(1.25, 1.0 | 1.25,1.0)")
	_apply_modifier_mult("barren")
	_ct_assert(is_equal_approx(enemy_speed_mult, 1.0) and is_equal_approx(diamond_mult, 0.7)
		and is_equal_approx(_mod_enemy_speed_mult, 1.0) and is_equal_approx(_mod_diamond_mult, 0.7),
		"⑯2 barren 全四值", "(es=%s, dm=%s | mod=%s,%s)" % [enemy_speed_mult, diamond_mult, _mod_enemy_speed_mult, _mod_diamond_mult],
		"(1.0, 0.7 | 1.0,0.7)")
	_apply_modifier_mult("swarm")
	_ct_assert(is_equal_approx(enemy_speed_mult, 1.0) and is_equal_approx(diamond_mult, 1.5)
		and is_equal_approx(_mod_enemy_speed_mult, 1.0) and is_equal_approx(_mod_diamond_mult, 1.5),
		"⑯3 swarm 全四值", "(es=%s, dm=%s | mod=%s,%s)" % [enemy_speed_mult, diamond_mult, _mod_enemy_speed_mult, _mod_diamond_mult],
		"(1.0, 1.5 | 1.0,1.5)")
	var pair_bad := ""
	for m in ["none", "overload", "glass"]:
		_apply_modifier_mult(String(m))
		if not (is_equal_approx(enemy_speed_mult, 1.0) and is_equal_approx(diamond_mult, 1.0)
				and is_equal_approx(_mod_enemy_speed_mult, 1.0) and is_equal_approx(_mod_diamond_mult, 1.0)):
			pair_bad = String(m)
		print("[SMOKE-CAL-THEME] pair m=%s got=(%.2f,%.2f)" % [m, enemy_speed_mult, diamond_mult])
	_ct_assert(pair_bad == "", "⑯4 none/overload/glass 三档聚合（全四值）", pair_bad, "无违例")

	# ---- G 组（7，S28 批二）：第 12 层回卷真跑（G08=刀一变异，非运行期断言——口径 §1.3 明注）----
	# G01/G07 前提守卫（恒过，不构成覆盖）：只验 Data 函数返回值，直查表的错误实现照样绿
	_ct_assert(String(Data.theme_for_floor(12).get("rule", "")) == "vein", "G01 前提守卫（恒过）：theme_for_floor(12) 回卷 vein", Data.theme_for_floor(12).get("rule"), "vein")
	_ct_assert(String(Data.theme_for_floor(13).get("rule", "")) == String(Data.theme_for_floor(5).get("rule", "")),
		"G07 前提守卫（恒过）：f13 回卷 key5 与 f5 同 rule（模运算而非 12 特判）",
		"%s/%s" % [Data.theme_for_floor(13).get("rule"), Data.theme_for_floor(5).get("rule")], "相等")
	# 换层构造选择：11→12 推进（vines→vein，rule 真改变；省构造——12 的回卷结果才是靶心）
	Game.floor_num = 11
	_apply_floor_theme()
	_ct_reset_channels()
	var g_old_hp: int = player.max_hp
	var g_hp0: int = player.max_hp
	var g_mc0: float = ling_mult
	var g_dm0: float = diamond_mult
	var g_cs0: float = Game.calamity_speed_mult
	Game.floor_num = 12
	_calamity = "frail"
	_apply_calamity()
	_ct_assert(_calamity_theme_rule == "vein", "G02 靶心：f12 施加后快照==vein（直查 FLOOR_THEMES.get(12) 的实现此处为空串）", _calamity_theme_rule, "vein")
	_ct_assert(is_equal_approx(_calamity_frail_ratio, 0.1), "G03 f12 frail 比例==vein 实值 0.1（实读 _frail_ratio vein 支）", _calamity_frail_ratio, 0.1)
	_ct_assert(float(g_old_hp - player.max_hp) == 1.0, "G04 f12 实际削减==1（10×0.1，maxi(1,…) 钳）", g_old_hp - player.max_hp, 1)
	_ct_floor_advance(13)
	_ct_assert(_calamity_theme_rule == "", "G05 f12→f13 clear 后快照清空（clear 里现查 f13 主题的错误实现此处为 toxic）", _calamity_theme_rule, "空串")
	_ct_assert(player.max_hp == g_hp0 and is_equal_approx(ling_mult, g_mc0) and is_equal_approx(diamond_mult, g_dm0) and is_equal_approx(Game.calamity_speed_mult, g_cs0),
		"G06 f12 clear 后四通道还原入口快照（主题重建前读——⑮ 同型）",
		"(hp=%s, mc=%s, dm=%s, cs=%s)" % [player.max_hp, ling_mult, diamond_mult, Game.calamity_speed_mult],
		"(hp=%s, mc=%s, dm=%s, cs=%s)" % [g_hp0, g_mc0, g_dm0, g_cs0])
	_calamity = ""
	# ---- H 组（7，S28 批二）：文案名义值 → 实际值 ----
	# H01 名义≠实际构造：old_hp=6、基线比例 0.2 → 名义 20%，实际 cut=1/6≈17%（相等则恒过不算覆盖）
	Game.floor_num = 1
	_ct_reset_channels()
	player.max_hp = 6
	player.hp = 6
	_calamity = "frail"
	_apply_calamity()
	var h_cut: int = _calamity_frail_cut
	var h_old: int = player.max_hp + _calamity_frail_cut
	var h_pct := int(round(100.0 * float(h_cut) / float(maxi(1, h_old))))
	var h01_name := String(_calamity_name("frail"))
	_ct_assert(h_pct != 20 and h01_name == "虚弱（生命上限 -%d%%）" % h_pct and h01_name.contains("虚弱"),
		"H01 frail 常规局文案含实际百分比（读名义即红）", "%s (nominal=20, actual=%d)" % [h01_name, h_pct], "含 -%d%% 且首词保留" % h_pct)
	# H02 钳制局：max_hp=2 → cut 重算为 0 → 「不再削减」且不含 -0%
	player.max_hp = 2
	player.hp = 2
	_calamity = "frail"
	_apply_calamity()
	var h02 := String(_calamity_name("frail"))
	_ct_assert(h02.contains("不再削减") and not h02.contains("-0%"), "H02 frail 钳制局不显示 -0%（靶心）", h02, "含「不再削减」且无 -0%")
	_ct_assert(player.max_hp == 2, "H03 前提守卫（恒过）：钳制局 max_hp 确为 2", player.max_hp, 2)
	# H04 常规 scarce_ore：base=1.0 → -30%
	_ct_reset_channels()
	_calamity = "scarce_ore"
	_apply_calamity()
	var h04 := String(_calamity_name("scarce_ore"))
	_ct_assert(h04.contains("-30%") and h04.contains("残响枯竭"), "H04 scarce_ore 常规局 -30%（base=1.0 实读）", h04, "含 -30% 且首词保留")
	# H05 barren 局：diamond=0.7 → apply 真链捕获 saved=0.7 → 不再削减（靶心）
	diamond_mult = 0.7
	_calamity = "scarce_ore"
	_apply_calamity()
	var h05 := String(_calamity_name("scarce_ore"))
	_ct_assert(h05.contains("不再削减") and not h05.contains("-0%"), "H05 barren 局 scarce_ore 不显示 -0%（靶心）", h05, "含「不再削减」且无 -0%")
	_ct_assert(is_equal_approx(_calamity_saved_diamond_mult, 0.7), "H06 前提守卫（恒过）：构造真的在 base=0.7", _calamity_saved_diamond_mult, 0.7)
	# H07 四条文案首词逐字保留（跨批回归守卫，聚合）
	# 🔴 SPR44 裁-174 文案类：**改**首词期望（旧资源名 → 灵光枯竭，裁-112），断言性质不变（仍验显示正确性）。
	var h07_bad: Array[String] = []
	for pair in [["frail", "虚弱"], ["frenzy", "狂乱"], ["scarce_ling", "灵光枯竭"], ["scarce_ore", "残响枯竭"]]:
		if not String(_calamity_name(String(pair[0]))).contains(String(pair[1])):
			h07_bad.append(String(pair[0]))
	_ct_assert(h07_bad.is_empty(), "H07 四条文案首词逐字保留（跨批回归守卫）", h07_bad, "0 违例")
	_calamity = ""

	# ---- 出口：还原现场 ----
	Game.floor_num = save_floor
	_calamity = save_calamity
	_theme_rule = save_theme_rule
	diamond_mult = save_dm
	enemy_speed_mult = save_esm
	_mod_enemy_speed_mult = float(save_mod_es)   # S27 批三：还原本局真实 modifier 贡献（不许写 1.0）
	_mod_diamond_mult = float(save_mod_d)
	_calamity_frail_ratio = float(save_frail_ratio)   # S28 批二：G/H 组现场逐项还原
	_calamity_frail_cut = int(save_frail_cut)
	_calamity_saved_diamond_mult = float(save_saved_dm)
	Game.calamity_speed_mult = save_csm
	ling_mult = save_mc
	player.max_hp = save_mhp
	player.hp = save_hp
	player.terrain_accel_mult = save_tam
	player.terrain_speed_mult = save_tsm
	_calamity_theme_rule = ""
	_calamity_frail_ratio = 0.2
	_calamity_frail_cut = 0
	_calamity_saved_diamond_mult = 1.0
	_calamity_saved_ling_mult = 1.0
	player.hp_changed.emit(player.hp, player.max_hp)
	player.mag_changed.emit(player.mag(), player.mag_cap())
	update_floor_sign()
	Dev.check(_ct_checked == _CT_DECLARED, "cal_theme",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_ct_checked, _CT_DECLARED])
	print("[SMOKE-CAL-THEME] done checked=%d declared=%d" % [_ct_checked, _CT_DECLARED])
	_smoke_cal_theme_s31_probe()


## S31 灾祸文案快照差分探针：造局施加 → 制造 live 漂移 → 刷层签 → 取 _calamity_name + 层签文本。
## 11 条（F1/F2/F0/A1/A2/A0/O1/O2/O3/O4/W1；🔴 原 12 条，A2t 已随 裁-186 删除，就地注见 `grep -n "裁-186 删除 A2t"`）。出口整体还原，不污染后续 autopilot / 八探针。
func _smoke_cal_theme_s31_probe() -> void:
	_s31_checked = 0
	var sv_mhp: int = player.max_hp
	var sv_hp: int = player.hp
	var sv_mc: float = ling_mult
	var sv_dm: float = diamond_mult
	var sv_csm: float = Game.calamity_speed_mult
	var sv_floor: int = Game.floor_num
	var sv_cal: String = _calamity
	var sv_rule: String = _calamity_theme_rule
	var sv_speed_app: float = _calamity_speed_mult_applied
	var sv_ammo_app: float = _calamity_ling_mult_applied
	var sv_mod_dm: float = _mod_diamond_mult

	# F1 frenzy apply 当刻（前提守卫·恒过：live==施加值，错实现也绿）
	_ct_reset_channels()
	Game.floor_num = 1
	_calamity = "frenzy"
	_apply_calamity()
	var f1: String = _calamity_name("frenzy")
	_s31_assert(f1.contains("狂乱") and f1.contains("25%"), "F1 frenzy apply 当刻=25%", f1, "含 狂乱+25%")

	# F2 frenzy 施加后改 live=1.6，文案仍报快照 25%（验效果型·差分）
	Game.calamity_speed_mult = 1.6
	update_floor_sign()
	var f2n: String = _calamity_name("frenzy")
	var f2s: String = String(hud._floor_sign_label.text)
	_s31_assert(f2n.contains("25%") and not f2n.contains("60%") and f2s.contains("25%") and not f2s.contains("60%"),
		"F2 frenzy 名义≠实际(live=1.6)", "name=%s | sign=%s" % [f2n, f2s], "含25% 不含60%")

	# F0 frenzy 0 增量（合成前提守卫，走「不再加速」禁 0%）
	_calamity_speed_mult_applied = 1.0
	var f0: String = _calamity_name("frenzy")
	_s31_assert(f0.contains("狂乱（敌人不再加速）") and not f0.contains("0%"), "F0 frenzy 0=不再加速", f0, "含 敌人不再加速 不含 0%")
	_calamity_speed_mult_applied = 1.25

	# A1 ammo apply 当刻（前提守卫）
	# 🔴 SPR44 裁-174 文案类：改期望（裁-112 定名 + 裁-170 平 0.7 ⇒ 快照 -30%，旧值 -50% 属默认档 0.5）
	_ct_reset_channels()
	Game.floor_num = 1
	_calamity = "scarce_ling"
	_apply_calamity()
	var a1: String = _calamity_name("scarce_ling")
	_s31_assert(a1.contains("灵光枯竭") and a1.contains("-30%"), "A1 ammo apply 当刻=-30%", a1, "含 灵光枯竭+-30%")

	# A2 ammo 施加后改 live=0.9，文案仍报快照 -30%（验效果型·差分）
	ling_mult = 0.9
	update_floor_sign()
	var a2n: String = _calamity_name("scarce_ling")
	var a2s: String = String(hud._floor_sign_label.text)
	_s31_assert(a2n.contains("-30%") and not a2n.contains("-10%") and a2s.contains("-30%") and not a2s.contains("-10%"),
		"A2 ammo 名义≠实际(live=0.9)", "name=%s | sign=%s" % [a2n, a2s], "含-30% 不含-10%")

	# 🔴 SPR44 裁-186 删除 A2t「ammo 真实 toxic tick 至0.5 仍报-30%」（`_S31_DECLARED` 12 → 11）。
	#    它测的规则＝「toxic tick 把 `ling_mult` 递减 0.7→0.6→0.5、文案仍报快照 -30%」——该递减分支
	#    已随 裁-176 从 `_theme_damage_tick()` 删除 ⇒ 现行下「-50% 永不出现」，本条退化成**不递减也绿**
	#    的恒绿尺（AGENTS §5：恒绿尺与恒红尺同罪）。删的据＝裁-176 ＋ 裁-186，⛔ 不是红了才删。
	#    副作用面「毒 tick 不碰 `ling_mult`」经 裁-186 判**不补运行期断言**（就地注现盘位置：
	#    `grep -n "毒 tick 不降灵光倍率"`；本块删行会让那个注的旧行号漂，⛔ 别再引死号）。
	# A0 ammo 0 削减（合成前提守卫）
	_calamity_ling_mult_applied = 1.0
	var a0: String = _calamity_name("scarce_ling")
	_s31_assert(a0.contains("灵光枯竭（灵光回复不再削减）") and not a0.contains("-0%"), "A0 ammo 0=不再削减", a0, "含 灵光回复不再削减 不含 -0%")
	_calamity_ling_mult_applied = 0.7

	# O1 压力层 ore base=1.5 → -53%（验效果型；快照分母）
	_ct_reset_channels()
	_mod_diamond_mult = 1.0
	diamond_mult = 1.0
	Game.floor_num = 6
	_apply_floor_theme()
	_calamity = "scarce_ore"
	_apply_calamity()
	var o1: String = _calamity_name("scarce_ore")
	_s31_assert(o1.contains("-53%"), "O1 pressure ore 快照分母=-53%", "base=%s | %s" % [str(_calamity_saved_diamond_mult), o1], "含-53%")

	# O2 承 O1 改 live diamond=1.2，分母不变（验效果型）
	diamond_mult = 1.2
	var o2: String = _calamity_name("scarce_ore")
	_s31_assert(o2.contains("-53%") and not o2.contains("-42%"), "O2 ore 改live后分母仍快照", o2, "含-53% 不含-42%")

	# O3 常规 ore base=1.0 → -30%（验效果型·跨批回归；常态 _mod==saved==1.0）
	_ct_reset_channels()
	_mod_diamond_mult = 1.0
	Game.floor_num = 1
	_calamity = "scarce_ore"
	_apply_calamity()
	var o3: String = _calamity_name("scarce_ore")
	_s31_assert(o3.contains("-30%"), "O3 常规 ore=-30%", o3, "含-30%")

	# O4 barren ore base=0.7 → 不再削减（验效果型·跨批回归；barren 的 _mod==saved==0.7）
	_ct_reset_channels()
	_mod_diamond_mult = 0.7
	diamond_mult = 0.7
	Game.floor_num = 1
	_calamity = "scarce_ore"
	_apply_calamity()
	var o4: String = _calamity_name("scarce_ore")
	_s31_assert(o4.contains("不再削减") and not o4.contains("-0%"), "O4 barren ore=不再削减", o4, "含不再削减 不含-0%")

	# W1 四条族名首词逐字保留（验效果型）
	player.max_hp = 10
	_calamity_frail_cut = 2
	_calamity_saved_diamond_mult = 1.0
	_calamity_speed_mult_applied = 1.25
	_calamity_ling_mult_applied = 0.7   # 🔴 SPR44 裁-174 文案类：探针出口回填现行施加系数（旧 0.5 属弹匣默认档）
	var w1_bad: Array[String] = []
	if not String(_calamity_name("frail")).contains("虚弱"): w1_bad.append("frail")
	if not String(_calamity_name("frenzy")).contains("狂乱"): w1_bad.append("frenzy")
	if not String(_calamity_name("scarce_ling")).contains("灵光枯竭"): w1_bad.append("scarce_ling")   # 🔴 SPR44 裁-112 定名
	if not String(_calamity_name("scarce_ore")).contains("残响枯竭"): w1_bad.append("scarce_ore")
	_s31_assert(w1_bad.is_empty(), "W1 四首词逐字保留", str(w1_bad), "0 违例")

	# 出口整体还原
	_calamity = sv_cal
	_calamity_theme_rule = sv_rule
	_calamity_speed_mult_applied = sv_speed_app
	_calamity_ling_mult_applied = sv_ammo_app
	Game.floor_num = sv_floor
	player.max_hp = sv_mhp
	player.hp = sv_hp
	ling_mult = sv_mc
	diamond_mult = sv_dm
	_mod_diamond_mult = sv_mod_dm
	Game.calamity_speed_mult = sv_csm
	update_floor_sign()
	Dev.check(_s31_checked == _S31_DECLARED, "cal_theme_s31",
		"自校验失败: s31 checked(%d) != declared(%d)" % [_s31_checked, _S31_DECLARED])
	print("[SMOKE-CAL-THEME-S31] done checked=%d declared=%d" % [_s31_checked, _S31_DECLARED])


## ---------------- Sprint 32：圣所随地形改写探针（SMOKE_S32_SHRINE） ----------------
## 19 条（S1–S5 + M1–M9 + D1–D4 + P1）；P2–P5 是门外分跑门，不在此块计。
## 前缀 [SMOKE-S32-SHRINE]（非 [SMOKE-SHRINE] 超集），计数独立；双门同布尔；统计行恒打印不判红。
const _S32_DECLARED := 19
var _s32_checked := 0
const _S32_EIGHT := [Vector2i(3, 4), Vector2i(3, 5), Vector2i(4, 4), Vector2i(0, 1),
	Vector2i(-2, 7), Vector2i(7, -3), Vector2i(1, 1), Vector2i(20, 20)]
# _S32_FROZEN_F3 逐字串是在这个 run_seed 下算出来的，D3 比对前必须自钉同一个种子
const _S32_FROZEN_SEED := 12345
const _S32_FROZEN_F3 := "(3,4)=[blood_relic,ore_upgrade,heal] (3,5)=[greed_pact,heal,ward_boon] (4,4)=[blood_relic,greed_pact,heal] (0,1)=[blood_relic,ore_upgrade,ward_boon] (-2,7)=[blood_relic,ore_upgrade,heal] (7,-3)=[ore_upgrade,ward_boon,heal] (1,1)=[heal,ward_boon,blood_relic] (20,20)=[ward_boon,ore_upgrade,greed_pact]"


func _s32_assert(ok: bool, nn: String, measured, expect) -> void:
	_s32_checked += 1
	var m := str(measured)
	var e := str(expect)
	Dev.check(ok, "s32_shrine", "%s | measured=%s expect=%s" % [nn, m, e])
	print("[SMOKE-S32-SHRINE] #%02d %s measured=%s expect=%s ok=%s" % [_s32_checked, nn, m, e, str(ok)])


func _s32_ids(offers: Array) -> Array:
	var out: Array = []
	for o in offers:
		out.append(String((o as Dictionary).get("id", "?")))
	return out


## 在指定 floor/calamity 下扫 1681 网格，聚合 命中/首槽/次槽/重复/出现集合；出口还原现场
func _s32_scan(floor_n: int, cal: String) -> Dictionary:
	var sv_floor := Game.floor_num
	var sv_cal := _calamity
	Game.floor_num = floor_n
	_calamity = cal
	var n := 0
	var hit := {}
	var slot0 := {}
	var slot1 := {}
	var idset := {}
	var dup := 0
	for x in range(-20, 21):
		for y in range(-20, 21):
			var offers := _shrine_offers_for(Vector2i(x, y))
			if offers.size() != 3:
				continue
			n += 1
			var i0 := String(offers[0]["id"])
			var i1 := String(offers[1]["id"])
			var i2 := String(offers[2]["id"])
			hit[i0] = int(hit.get(i0, 0)) + 1
			hit[i1] = int(hit.get(i1, 0)) + 1
			hit[i2] = int(hit.get(i2, 0)) + 1
			idset[i0] = true
			idset[i1] = true
			idset[i2] = true
			slot0[i0] = int(slot0.get(i0, 0)) + 1
			slot1[i1] = int(slot1.get(i1, 0)) + 1
			if i0 == i1 or i1 == i2 or i0 == i2:
				dup += 1
	Game.floor_num = sv_floor
	_calamity = sv_cal
	return {"n": n, "hit": hit, "slot0": slot0, "slot1": slot1, "idset": idset, "dup": dup}


func _s32_rate(st: Dictionary, id: String) -> float:
	var n := int(st["n"])
	if n <= 0:
		return 0.0
	return float(int((st["hit"] as Dictionary).get(id, 0))) / float(n)


func _s32_cnt(st: Dictionary, key: String, id: String) -> int:
	return int((st[key] as Dictionary).get(id, 0))


## 现行三段抽取基线（独立复算，用于 M8 等价）：返回 id 串
func _s32_baseline_ids(floor_n: int, cal: String, coord: Vector2i) -> Array:
	var sv_floor := Game.floor_num
	var sv_cal := _calamity
	Game.floor_num = floor_n
	_calamity = cal
	var pool: Array = []
	for id in Data.SHRINE_OFFERS:
		var o: Dictionary = Data.SHRINE_OFFERS[id]
		if Game.floor_num < int(o.get("min_floor", 3)):
			continue
		if String(id) == "purify" and not _purify_allowed(_calamity):
			continue
		pool.append(String(id))
	var out: Array = []
	if pool.size() >= 3:
		var key := "%d_%d_%d" % [Game.run_seed, Game.floor_num, coord.x * 1000 + coord.y]
		var used := {}
		for i in 3:
			var idx: int = Game.stable_hash("%s#%d" % [key, i]) % pool.size()
			while used.has(idx):
				idx = (idx + 1) % pool.size()
			used[idx] = true
			out.append(pool[idx])
	Game.floor_num = sv_floor
	_calamity = sv_cal
	return out


## 指定 floor/cal 下「偏好子集」的 id 列表（保声明序）——D4 独立复算分母
func _s32_pref_pool_ids(floor_n: int, cal: String) -> Array:
	var sv_floor := Game.floor_num
	var sv_cal := _calamity
	Game.floor_num = floor_n
	_calamity = cal
	var pref: Array = _shrine_theme_pref()[0]
	var out: Array = []
	for id in Data.SHRINE_OFFERS:
		var o: Dictionary = Data.SHRINE_OFFERS[id]
		if Game.floor_num < int(o.get("min_floor", 3)):
			continue
		if String(id) == "purify" and not _purify_allowed(_calamity):
			continue
		if pref.has(String(id)):
			out.append(String(id))
	Game.floor_num = sv_floor
	_calamity = sv_cal
	return out


func _smoke_s32_shrine_probe() -> void:
	_s32_checked = 0
	# 预扫七靶 + vines 灾祸靶（各 1681 网格）
	var s1 := _s32_scan(9, "")
	var s2 := _s32_scan(5, "frail")
	var s3 := _s32_scan(4, "")
	var s4 := _s32_scan(6, "")
	var s5 := _s32_scan(14, "")
	var s6 := _s32_scan(7, "frail")
	var s7 := _s32_scan(7, "")
	var s8 := _s32_scan(11, "frail")
	var n1 := int(s1["n"])
	var n3 := int(s3["n"])

	# 统计行（恒打印、不判红）
	print("[SMOKE-S32-SHRINE] rate T1 ice ward=%.4f wind=%.4f | T2 heal=%.4f ward=%.4f | T3 ore=%.4f ward=%.4f greed=%.4f | T4 wind=%.4f power=%.4f | T5 wind=%.4f power=%.4f | T8 heal=%.4f" % [
		_s32_rate(s1, "ward_boon"), _s32_rate(s1, "wind_dance"),
		_s32_rate(s2, "heal"), _s32_rate(s2, "ward_boon"),
		_s32_rate(s3, "ore_upgrade"), _s32_rate(s3, "ward_boon"), _s32_rate(s3, "greed_pact"),
		_s32_rate(s4, "wind_dance"), _s32_rate(s4, "power_surge"),
		_s32_rate(s5, "wind_dance"), _s32_rate(s5, "power_surge"),
		_s32_rate(s8, "heal")])
	print("[SMOKE-S32-SHRINE] slot0 T1 ward=%d/%d | down@slot1 T1=%d T2=%d T3=%d" % [
		_s32_cnt(s1, "slot0", "ward_boon"), n1,
		_s32_cnt(s1, "slot1", "wind_dance"), _s32_cnt(s2, "slot1", "ward_boon"), _s32_cnt(s3, "slot1", "greed_pact")])

	# S1 ice 偏好卡命中率 1.0000
	var r1 := _s32_rate(s1, "ward_boon")
	_s32_assert(r1 >= 0.99, "S1 ice pref命中率", "%.4f" % r1, ">=0.99 (1.0000)")

	# S2 ice 低偏好压低且未消失
	var r2 := _s32_rate(s1, "wind_dance")
	_s32_assert(r2 >= 0.05 and r2 <= 0.20, "S2 ice down压低未消失", "%.4f" % r2, "[0.05,0.20] (0.1077)")

	# S3 toxic 交叉（pref/down 各一）
	var r3h := _s32_rate(s2, "heal")
	var r3w := _s32_rate(s2, "ward_boon")
	_s32_assert(r3h >= 0.99 and r3w >= 0.05 and r3w <= 0.20, "S3 toxic交叉",
		"heal=%.4f ward=%.4f" % [r3h, r3w], "heal>=0.99 ward∈[0.05,0.20]")

	# S4 vein 双 pref 同时抬升 + down 压低
	var r4o := _s32_rate(s3, "ore_upgrade")
	var r4w := _s32_rate(s3, "ward_boon")
	var r4g := _s32_rate(s3, "greed_pact")
	_s32_assert(r4o >= 0.70 and r4w >= 0.70 and r4g >= 0.20 and r4g <= 0.36, "S4 vein双pref+down",
		"ore=%.4f ward=%.4f greed=%.4f" % [r4o, r4w, r4g], "ore,ward>=0.70 greed∈[0.20,0.36]")

	# S5 T1 其余 7 张中性卡 各自 ∈ [0.22,0.33]（前提守卫）
	var s5bad: Array[String] = []
	for id in ["blood_relic", "ore_upgrade", "heal", "relic_suffix", "greed_pact", "shard_pact", "power_surge"]:
		var rr := _s32_rate(s1, String(id))
		if rr < 0.22 or rr > 0.33:
			s5bad.append("%s=%.4f" % [id, rr])
	_s32_assert(s5bad.is_empty(), "S5 中性7卡∈[0.22,0.33]", str(s5bad), "0 越界")

	# M1 T1 偏好唯一 → 首槽恒 ward_boon
	var m1 := _s32_cnt(s1, "slot0", "ward_boon")
	_s32_assert(m1 == n1, "M1 首槽恒偏好卡", "%d/%d" % [m1, n1], "%d/%d" % [n1, n1])

	# M2 down 不进第二槽（三靶各 0）
	var m2 := _s32_cnt(s1, "slot1", "wind_dance") + _s32_cnt(s2, "slot1", "ward_boon") + _s32_cnt(s3, "slot1", "greed_pact")
	_s32_assert(m2 == 0, "M2 down不进#1", str(m2), "0（三靶合计）")

	# M3 三卡 id 两两不等（三靶 dup 0）
	var m3 := int(s1["dup"]) + int(s2["dup"]) + int(s3["dup"])
	_s32_assert(m3 == 0, "M3 三卡两两不等", str(m3), "0（三靶合计重复组）")

	# M4 vein 首槽只在两张 pref 内且各约半 [800,880]
	var m4_nonpref := 0
	for id in (s3["slot0"] as Dictionary):
		if String(id) != "ore_upgrade" and String(id) != "ward_boon":
			m4_nonpref += int((s3["slot0"] as Dictionary)[id])
	var m4o := _s32_cnt(s3, "slot0", "ore_upgrade")
	var m4w := _s32_cnt(s3, "slot0", "ward_boon")
	_s32_assert(m4_nonpref == 0 and m4o >= 800 and m4o <= 880 and m4w >= 800 and m4w <= 880,
		"M4 vein首槽=两pref各约半", "nonpref=%d ore=%d ward=%d/%d" % [m4_nonpref, m4o, m4w, n3], "nonpref0 ore,ward∈[800,880]")

	# M5 pressure 第 6 层单向上行（power_surge 未入池）
	var m5w := _s32_rate(s4, "wind_dance")
	var m5p := _s32_rate(s4, "power_surge")
	_s32_assert(m5w >= 0.99 and m5p == 0.0, "M5 pressure首轮单向上行",
		"wind=%.4f power=%.4f" % [m5w, m5p], "wind>=0.99 power=0")

	# M6 pressure 第 14 层双向
	var m6w := _s32_rate(s5, "wind_dance")
	var m6p := _s32_rate(s5, "power_surge")
	var m6s := _s32_cnt(s5, "slot1", "power_surge")
	_s32_assert(m6w >= 0.99 and m6p >= 0.05 and m6p <= 0.20 and m6s == 0, "M6 pressure第14层双向",
		"wind=%.4f power=%.4f #1=%d" % [m6w, m6p, m6s], "wind>=0.99 power∈[0.05,0.20] #1=0")

	# M7 silent 有灾祸 → purify 唯一偏好
	var m7 := _s32_rate(s6, "purify")
	_s32_assert(m7 >= 0.99, "M7 silent灾祸 purify唯一", "%.4f" % m7, ">=0.99")

	# M8 silent 无灾祸 → 整层无偏向（=现行基线，且 purify 0 次）
	var svf8 := Game.floor_num
	var svc8 := _calamity
	Game.floor_num = 7
	_calamity = ""
	var m8_bad := 0
	var m8_purify := 0
	for x in range(-20, 21):
		for y in range(-20, 21):
			var c8 := Vector2i(x, y)
			var got8 := _s32_ids(_shrine_offers_for(c8))
			if got8.has("purify"):
				m8_purify += 1
			if got8 != _s32_baseline_ids(7, "", c8):
				m8_bad += 1
	Game.floor_num = svf8
	_calamity = svc8
	_s32_assert(m8_bad == 0 and m8_purify == 0, "M8 silent无灾祸=基线",
		"bad=%d purify=%d" % [m8_bad, m8_purify], "bad=0 purify=0")

	# M9 vines（down 空）≠ 只卖 heal：heal 1.0 且出现过 10 个不同 id
	var m9h := _s32_rate(s8, "heal")
	var m9n := (s8["idset"] as Dictionary).size()
	_s32_assert(m9h >= 0.99 and m9n == 10, "M9 vines down空≠只卖heal",
		"heal=%.4f distinct=%d" % [m9h, m9n], "heal>=0.99 distinct=10")

	# D1 同 key 两次派生逐字相同，且 8 坐标互不全同（三靶各）
	var d1_bad := 0
	var d1_var_ok := true
	for t in [[9, ""], [5, "frail"], [4, ""]]:
		var svf1 := Game.floor_num
		var svc1 := _calamity
		Game.floor_num = int(t[0])
		_calamity = String(t[1])
		var d1_seen := {}
		for c1 in _S32_EIGHT:
			var a1 := _s32_ids(_shrine_offers_for(c1))
			var b1 := _s32_ids(_shrine_offers_for(c1))
			if a1 != b1:
				d1_bad += 1
			d1_seen[str(a1)] = true
		if d1_seen.size() < 2:
			d1_var_ok = false
		Game.floor_num = svf1
		_calamity = svc1
	_s32_assert(d1_bad == 0 and d1_var_ok, "D1 同key两次一致且互不全同",
		"bad=%d var_ok=%s" % [d1_bad, str(d1_var_ok)], "bad=0 var_ok=true")

	# D2 零 Game.rng 消费（8 主题 × 1681 派生前后 seed/state 逐字不变）
	var d2_seed := Game.rng.seed
	var d2_state := Game.rng.state
	var svf2 := Game.floor_num
	var svc2 := _calamity
	for f2 in range(4, 12):
		Game.floor_num = f2
		_calamity = ""
		for x in range(-20, 21):
			for y in range(-20, 21):
				_shrine_offers_for(Vector2i(x, y))
	Game.floor_num = svf2
	_calamity = svc2
	_s32_assert(Game.rng.seed == d2_seed and Game.rng.state == d2_state, "D2 零rng消费",
		"seed %s->%s state %s->%s" % [str(d2_seed), str(Game.rng.seed), str(d2_state), str(Game.rng.state)], "seed/state 恒定")

	# D3 零偏好等价（f=3 N=5 八坐标逐字 == 冻结串；f=1/2 返回 []）
	var svf3 := Game.floor_num
	var svc3 := _calamity
	var svseed3 := Game.run_seed
	Game.run_seed = _S32_FROZEN_SEED
	Game.floor_num = 3
	_calamity = ""
	var d3_parts: Array[String] = []
	for c3 in _S32_EIGHT:
		d3_parts.append("(%d,%d)=[%s]" % [c3.x, c3.y, ",".join(PackedStringArray(_s32_ids(_shrine_offers_for(c3))))])
	var d3_str := " ".join(PackedStringArray(d3_parts))
	Game.floor_num = 1
	var d3_f1 := _shrine_offers_for(Vector2i(0, 0)).size()
	Game.floor_num = 2
	var d3_f2 := _shrine_offers_for(Vector2i(0, 0)).size()
	Game.floor_num = svf3
	Game.run_seed = svseed3
	_calamity = svc3
	_s32_assert(d3_str == _S32_FROZEN_F3 and d3_f1 == 0 and d3_f2 == 0, "D3 零偏好=冻结基线",
		d3_str, _S32_FROZEN_F3 + " | f1=%d f2=%d" % [d3_f1, d3_f2])

	# D4 hash#0 逐字不动（T3 vein 8 坐标 offers[0] == 复算 pr[stable_hash(key#0)%2]）
	var svf4 := Game.floor_num
	var svc4 := _calamity
	Game.floor_num = 4
	_calamity = ""
	var pr4 := _s32_pref_pool_ids(4, "")
	var d4_ok := 0
	if pr4.size() > 0:
		for c4 in _S32_EIGHT:
			var got0 := String((_shrine_offers_for(c4))[0]["id"])
			var key4 := "%d_%d_%d" % [Game.run_seed, Game.floor_num, c4.x * 1000 + c4.y]
			var exp0 := String(pr4[Game.stable_hash("%s#0" % key4) % pr4.size()])
			if got0 == exp0:
				d4_ok += 1
	Game.floor_num = svf4
	_calamity = svc4
	_s32_assert(d4_ok == 8, "D4 hash#0逐字不动", "%d/8" % d4_ok, "8/8（pr.size=%d）" % pr4.size())

	# P1 恒可解：9 层 × 1681（size==3、无空槽、无重复）
	var p1_bad := 0
	var p1_n := 0
	var svf5 := Game.floor_num
	var svc5 := _calamity
	for f5 in [4, 5, 6, 7, 8, 9, 10, 11, 14]:
		Game.floor_num = f5
		_calamity = ""
		for x in range(-20, 21):
			for y in range(-20, 21):
				var o5 := _shrine_offers_for(Vector2i(x, y))
				p1_n += 1
				if o5.size() != 3:
					p1_bad += 1
					continue
				var a5 := String(o5[0]["id"])
				var b5 := String(o5[1]["id"])
				var c5 := String(o5[2]["id"])
				if a5 == "" or b5 == "" or c5 == "" or a5 == b5 or b5 == c5 or a5 == c5:
					p1_bad += 1
	Game.floor_num = svf5
	_calamity = svc5
	_s32_assert(p1_bad == 0 and p1_n == 9 * 1681, "P1 恒可解(9层×1681)",
		"bad=%d n=%d" % [p1_bad, p1_n], "bad=0 n=%d" % (9 * 1681))

	Dev.check(_s32_checked == _S32_DECLARED, "s32_shrine",
		"自校验失败: s32 checked(%d) != declared(%d)" % [_s32_checked, _S32_DECLARED])
	print("[SMOKE-S32-SHRINE] done checked=%d declared=%d" % [_s32_checked, _S32_DECLARED])


## ---------------- Sprint 33：灾祸压低 dn 并集 + 赎回结算探针（SMOKE_SHRINE_CAL） ----------------
## SC1–SC9 九条（实施单 §B2；判据出处 = 验证口径 §V-A..§V-E）。S32 的 19 条一条不动、不删、期望不反写。
## 网格类全部自钉 run_seed=_S32_FROZEN_SEED；rng / 两本账 / shards 入口快照、出口还原。
## 🔴 自戒（F01 纪律）：凡被全仓文本扫描的模式，探针源码一律拼接字面，不得出现完整字面（注释命中也算）。
## 注：SC6 会真跑 _roll_calamity，日志里出现的 [SMOKE-CALAMITY]/banner 行是探针自造噪声，不入任何 churn 判定。
const _SCL_DECLARED := 9
var _scl_checked := 0
## SC3 冻结串：run_seed=_S32_FROZEN_SEED、floor_num=9(ice)、_calamity="frail"、_S32_EIGHT 八坐标下
## 三槽 id 串的逐字基线（采集即本探针首跑实测，之后任何改动都该在此变红）
const _SCL_FROZEN_F3C := "(3,4)=[ward_boon,shard_pact,power_surge] (3,5)=[ward_boon,purify,greed_pact] (4,4)=[ward_boon,purify,greed_pact] (0,1)=[ward_boon,greed_pact,ore_upgrade] (-2,7)=[ward_boon,greed_pact,power_surge] (7,-3)=[ward_boon,relic_suffix,ore_upgrade] (1,1)=[ward_boon,purify,shard_pact] (20,20)=[ward_boon,greed_pact,shard_pact]"


func _scl_assert(ok: bool, nn: String, what: String, measured, expect) -> void:
	_scl_checked += 1
	Dev.check(ok, "shrine_cal", "%s %s | measured=%s expect=%s" % [nn, what, str(measured), str(expect)])
	print("[SMOKE-SHRINE-CAL] #%02d %s measured=%s expect=%s ok=%s" % [
		_scl_checked, nn + " " + what, str(measured), str(expect), str(ok)])


## 全仓 scripts/*.gd 拼接文本（SC1 禁后缀全仓 0 次的扫描底面）；任一文件读失败判红不静默
func _scl_scripts_text() -> String:
	var dir := DirAccess.open("res://scripts")
	var parts: Array[String] = []
	if dir != null:
		dir.list_dir_begin()
		var fn := dir.get_next()
		while fn != "":
			if not dir.current_is_dir() and fn.ends_with(".gd"):
				var f := FileAccess.open("res://scripts/" + fn, FileAccess.READ)
				if f != null:
					parts.append(f.get_as_text())
					f.close()
				else:
					parts.append("")   # 保留空位，让 miss 计数在下断言里显式红
			fn = dir.get_next()
	return "\n".join(PackedStringArray(parts))


## 单坐标出卡的 id 三元组（本探针内反复用）
func _scl_ids3(coord: Vector2i) -> Array:
	return _s32_ids(_shrine_offers_for(coord))


func _smoke_shrine_cal_probe() -> void:
	_scl_checked = 0
	var sv_seed := Game.run_seed
	var sv_floor := Game.floor_num
	var sv_cal := _calamity
	var sv_rseed := Game.rng.seed
	var sv_rstate := Game.rng.state
	var sv_cfloors: Array = Game.calamity_floors.duplicate()
	var sv_redeemed: Array = Game.redeemed_floors.duplicate()
	var sv_purified: bool = Game.purified_run
	var sv_shards: int = int(Game.sigils["shards"])
	var sv_codex: Dictionary = Game.codex.duplicate(true)
	var sv_counters: Dictionary = _oath_counters.duplicate()
	var sv_offers: Array = _shrine_offers.duplicate()
	var sv_coord: Vector2i = _shrine_coord
	var sv_mh: int = player.max_hp
	var sv_hp: int = player.hp
	var sv_shield: int = player.shield_charges
	var sv_dia: int = Game.diamonds
	Game.run_seed = _S32_FROZEN_SEED

	# ---- SC1 后缀字面锁（V-C1/C2）：禁后缀全仓 0 次；_shrine_offers_for 函数体内三式 + key 派生式各恰 1 次 ----
	var all_src := _scl_scripts_text()
	var bad_suf: Array[String] = []
	for pat in ["#p" + "2", "#1" + "c", "#p" + "2c", "c" + "#"]:   # 拼接自戒：全仓扫描面含探针自身
		if all_src.count(pat) != 0:
			bad_suf.append("%s×%d" % [pat, all_src.count(pat)])
	var fstart := all_src.find("func _shrine_offers" + "_for(")   # 同戒：find 串本身也是全仓字面
	var fend := all_src.find("\nfunc ", fstart + 1)
	var fn_src := all_src.substr(fstart, fend - fstart) if fstart >= 0 and fend > fstart else ""
	# 下面四式只在函数体切片内数（切片不含探针自身），完整字面允许
	var sc1_c0 := fn_src.count("%s#0\" % key")
	var sc1_c1 := fn_src.count("%s#1\" % key")
	var sc1_c2 := fn_src.count("%s#2\" % key")
	var sc1_ck := fn_src.count("\"%d_%d_%d\" % [Game.run_seed, Game.floor_num, coord.x * 1000 + coord.y]")
	_scl_assert(fn_src != "" and bad_suf.is_empty() and sc1_c0 == 1 and sc1_c1 == 1 and sc1_c2 == 1 and sc1_ck == 1,
		"SC1", "后缀字面锁：#0/#1/#2 三式+key 派生式各恰 1、禁后缀全仓 0 次",
		"bad=%s c=%d/%d/%d key=%d" % [str(bad_suf), sc1_c0, sc1_c1, sc1_c2, sc1_ck], "bad=0 c=1/1/1 key=1")

	# ---- SC2 四灾祸两两可分（V-C6）：floor9(ice,pr=[ward_boon]) 同 seed 全 1681 网格逐坐标三槽比对 ----
	# 🔴 判据面用全网格而非 _S32_EIGHT 八坐标抽样：ice 主题下 frail 与 scarce_ore 的 c1 只在首位分岔
	#    （removed=blood vs removed=ore，其余六位同序），仅 h%7==0 的坐标才让 slot1 真的不同——
	#    八坐标抽样实测两签名全等（s34a 首跑），漏掉了这个结构性近似。
	Game.floor_num = 9
	var sc2_sig := {}
	var sc2_slot1 := {}
	for cal2 in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
		_calamity = cal2
		var arr2: Array[String] = []
		var s1cnt := {}
		for x2 in range(-20, 21):
			for y2 in range(-20, 21):
				var ids2 := _scl_ids3(Vector2i(x2, y2))
				arr2.append("%d_%d:%s|%s|%s" % [x2, y2, ids2[0], ids2[1], ids2[2]])
				s1cnt[ids2[1]] = int(s1cnt.get(ids2[1], 0)) + 1
		sc2_sig[cal2] = arr2
		sc2_slot1[cal2] = str(s1cnt.keys())
	var cal_keys: Array = sc2_sig.keys()
	var sc2_bad: Array[String] = []
	var sc2_pairs: Array[String] = []
	for i2a in cal_keys.size():
		for j2a in range(i2a + 1, cal_keys.size()):
			var a_arr: Array = sc2_sig[cal_keys[i2a]]
			var b_arr: Array = sc2_sig[cal_keys[j2a]]
			var d2x := 0
			for k2 in a_arr.size():
				if String(a_arr[k2]) != String(b_arr[k2]):
					d2x += 1
			sc2_pairs.append("%s~%s=%d" % [cal_keys[i2a], cal_keys[j2a], d2x])
			if d2x == 0:
				sc2_bad.append("%s==%s" % [cal_keys[i2a], cal_keys[j2a]])
	print("[SMOKE-SHRINE-CAL] stat SC2 差异坐标数 %s | slot1 档型 %s" % [
		str(sc2_pairs), str(sc2_slot1)])
	_scl_assert(sc2_bad.is_empty(), "SC2", "四灾祸网格签名两两不全等（6 对逐对差异坐标数≥1）",
		str(sc2_bad) + " " + str(sc2_pairs), "0 对全等")

	# ---- SC3 F3C 新冻结串（V-C7）：有灾祸+有偏好分支逐字进断言（D3 串只盖 _calamity=""，本条补有灾祸面）----
	Game.floor_num = 9
	_calamity = "frail"
	var f3c_parts: Array[String] = []
	for c3v in _S32_EIGHT:
		f3c_parts.append("(%d,%d)=[%s]" % [c3v.x, c3v.y, ",".join(PackedStringArray(_scl_ids3(c3v)))])
	var f3c := " ".join(PackedStringArray(f3c_parts))
	_scl_assert(f3c == _SCL_FROZEN_F3C, "SC3", "有灾祸+有偏好网格冻结串（U4 已裁 ⇒ 采集条件解锁）",
		f3c, _SCL_FROZEN_F3C)

	# ---- SC4 dn 并集真实生效（V-B3，M-2/M-3 的正向依赖）：反证基准 = 同灾祸同 pool，只撤 cal_dn 并入 ----
	# 🔴 判据面不采用 V-B3 原文的「与 `_calamity=""` 同坐标比」：门禁句使 purify 在有/无灾祸两态下入池与否不同
	#    ⇒ pool 规模变 ⇒ pr/c1/c2 取模落点级联位移，与 dn 毫无关系也照样 diff（M-2/M-3 撤掉并入后仍 diff=6292
	#    全绿＝把门禁效应误记成 dn 效应的假绿面，s34c_shrinecal.log）。故基线换 _scl_offers_unwidened。
	Game.floor_num = 9
	_calamity = ""
	var empty_lu := {}
	for x4a in range(-20, 21):
		for y4a in range(-20, 21):
			var ids4a := _scl_ids3(Vector2i(x4a, y4a))
			empty_lu["%d_%d" % [x4a, y4a]] = [ids4a[1], ids4a[2]]
	var sc4_diff := 0
	var sc4_by := {}
	var sc4_mix := 0   # 诊断用：旧判据（对空灾祸比）的差异数，含门禁混淆，不参与判绿
	for cal4 in ["frail", "frenzy", "scarce_ling", "scarce_ore"]:
		_calamity = cal4
		var d4x := 0
		for x4b in range(-20, 21):
			for y4b in range(-20, 21):
				var co4 := Vector2i(x4b, y4b)
				var ids4b := _scl_ids3(co4)
				var uw4: Array = _scl_offers_unwidened(co4)
				if uw4.size() == 3 and (ids4b[1] != uw4[1] or ids4b[2] != uw4[2]):
					d4x += 1
				var bl4: Array = empty_lu["%d_%d" % [x4b, y4b]]
				if ids4b[1] != bl4[0] or ids4b[2] != bl4[1]:
					sc4_mix += 1
		sc4_by[cal4] = d4x
		sc4_diff += d4x
	_scl_assert(sc4_diff >= 1, "SC4", "存在 slot1/2 因 dn 变宽而变的坐标（撤并入 ⇒ 反证基准与生产全等 ⇒ 恒 0 即红）",
		"diff=%d %s | 旧判据(对空灾祸)=%d 含门禁混淆" % [sc4_diff, str(sc4_by), sc4_mix], ">=1")

	# ---- SC5 交集特例（V-B4）：id∈pr∩cal_down 被抬进 slot0 后不再出现于 slot1/2（floor4 vein，pr 含 ore_upgrade）----
	Game.floor_num = 4
	_calamity = "scarce_ore"
	var sc5_case := 0
	var sc5_viol := 0
	for x5 in range(-20, 21):
		for y5 in range(-20, 21):
			var o5 := _shrine_offers_for(Vector2i(x5, y5))
			if o5.size() != 3:
				continue
			if String(o5[0]["id"]) == "ore_upgrade":
				sc5_case += 1
				if String(o5[1]["id"]) == "ore_upgrade" or String(o5[2]["id"]) == "ore_upgrade":
					sc5_viol += 1
	_scl_assert(sc5_case >= 1 and sc5_viol == 0, "SC5", "pr∩cal_down 抬进首槽后后两槽无它（case≥1 为前提守卫面）",
		"case=%d viol=%d" % [sc5_case, sc5_viol], "case>=1 viol=0")

	# ---- SC6 重复登记负向靶（V-D4）：同层 40 连掷不重登记 + 两层真实赎回账无重复 + 两账交集空 ----
	Game.reset()
	Game.run_seed = _S32_FROZEN_SEED
	Game.floor_num = 2
	var sc6_hits := 0
	for i6 in 40:
		_roll_calamity()
		_clear_calamity_effects()   # apply/clear 成对走，防 debuff 叠加（clear 的 match 需 _calamity 还在）
		if Game.calamity_floors.has(2):
			sc6_hits += 1
	var sc6_cf_dup := 0
	for f6 in Game.calamity_floors:
		if Game.calamity_floors.count(f6) != 1:
			sc6_cf_dup += 1
	var pc6: Dictionary = Data.SHRINE_OFFERS["purify"].duplicate()
	pc6["id"] = "purify"
	Game.calamity_floors = [2, 3]
	Game.floor_num = 2
	_shrine_offers = [pc6]
	_shrine_coord = Vector2i.ZERO
	_on_shrine_chosen(0)
	Game.floor_num = 3
	_shrine_offers = [pc6.duplicate()]
	_on_shrine_chosen(0)
	var sc6_rd_dup := 0
	for r6 in Game.redeemed_floors:
		if Game.redeemed_floors.count(r6) != 1:
			sc6_rd_dup += 1
	var sc6_inter := 0
	for r6b in Game.redeemed_floors:
		if Game.calamity_floors.has(r6b):
			sc6_inter += 1
	_scl_assert(sc6_cf_dup == 0 and sc6_rd_dup == 0 and sc6_inter == 0 and sc6_hits >= 1 and Game.redeemed_floors == [2, 3],
		"SC6", "同层连掷不重登记+赎回账无重复+两账交集空（has() 去重与层单调的负向靶）",
		"cf_dup=%d rd_dup=%d inter=%d roll命中=%d rd=%s cf=%s" % [
			sc6_cf_dup, sc6_rd_dup, sc6_inter, sc6_hits, str(Game.redeemed_floors), str(Game.calamity_floors)],
		"全 0、命中≥1、rd=[2,3]")

	# ---- SC7 结算实值三点（V-E3/E4）：整数落点 + is_equal_approx 比例，不得只验标志 ----
	Game.reset()
	Game.calamity_floors.assign([2, 3])   # N=2 R=0
	Game.sigils["shards"] = sv_shards
	var s7a := Game.settle_shards(1000)   # 基线 int(1000×2)=2000
	Game.calamity_floors.assign([3])
	Game.redeemed_floors.assign([2])      # N=1 R=1
	Game.sigils["shards"] = sv_shards
	var s7b := Game.settle_shards(1000)
	Game.calamity_floors.assign([])
	Game.redeemed_floors.assign([2, 3])   # N=0 R=2
	Game.sigils["shards"] = sv_shards
	var s7c := Game.settle_shards(1000)
	var sc7_ok := s7a == 3000 and s7b == 2500 and s7c == 2000 \
		and is_equal_approx(float(s7a) / 2000.0, 1.5) \
		and is_equal_approx(float(s7b) / 2000.0, 1.25) \
		and is_equal_approx(float(s7c) / 2000.0, 1.0)
	_scl_assert(sc7_ok, "SC7", "结算三点 (2,0)→1.5 (1,1)→1.25 (0,2)→1.0：整数落点+实值比例双验",
		"%d/%d/%d" % [s7a, s7b, s7c], "3000/2500/2000（÷2000=1.5/1.25/1.0）")

	# ---- SC8 出卡零 rng（V-C3）：五态 × 1681 网格，rng seed/state 逐字不动 ----
	Game.run_seed = _S32_FROZEN_SEED
	Game.floor_num = 9
	var s8_seed := Game.rng.seed
	var s8_state := Game.rng.state
	for cal8 in ["", "frail", "frenzy", "scarce_ling", "scarce_ore"]:
		_calamity = cal8
		for x8 in range(-20, 21):
			for y8 in range(-20, 21):
				_shrine_offers_for(Vector2i(x8, y8))
	_scl_assert(Game.rng.seed == s8_seed and Game.rng.state == s8_state, "SC8",
		"五态×1681 出卡零 Game.rng 消费",
		"seed %s→%s state_changed=%s" % [str(s8_seed), str(Game.rng.seed), str(Game.rng.state != s8_state)], "全不变")

	# ---- SC9 门禁方向锁（V-A1/A2）：M7/M8 之外的独立第三式，方向写反即系统性假绿 ----
	Game.floor_num = 9
	_calamity = ""
	var sc9_p9 := 0
	for x9a in range(-20, 21):
		for y9a in range(-20, 21):
			if _scl_ids3(Vector2i(x9a, y9a)).has("purify"):
				sc9_p9 += 1
	Game.floor_num = 7
	_calamity = ""
	var sc9_p7 := 0
	for x9b in range(-20, 21):
		for y9b in range(-20, 21):
			if _scl_ids3(Vector2i(x9b, y9b)).has("purify"):
				sc9_p7 += 1
	_calamity = "frail"
	var sc9_n := 0
	var sc9_p0 := 0
	for x9c in range(-20, 21):
		for y9c in range(-20, 21):
			var o9 := _shrine_offers_for(Vector2i(x9c, y9c))
			if o9.size() != 3:
				continue
			sc9_n += 1
			if String(o9[0]["id"]) == "purify":
				sc9_p0 += 1
	var sc9_ratio := float(sc9_p0) / float(sc9_n) if sc9_n > 0 else 0.0
	_scl_assert(sc9_p9 == 0 and sc9_p7 == 0 and sc9_ratio >= 0.99, "SC9",
		"无灾祸网格 purify=0（9 层与 silent 7 层）+ silent 灾祸首槽 purify≥0.99",
		"p9=%d p7=%d slot0=%.4f" % [sc9_p9, sc9_p7, sc9_ratio], "0/0/>=0.99")

	# ---- 出口还原（rng/种子/层/灾祸/两本账/shards）----
	Game.run_seed = sv_seed
	Game.floor_num = sv_floor
	_calamity = sv_cal
	Game.rng.seed = sv_rseed
	Game.rng.state = sv_rstate
	Game.calamity_floors = sv_cfloors
	Game.redeemed_floors = sv_redeemed
	Game.set("purified_run", sv_purified)   # 记账赋值走 Game.set（F01 静态门自戒）
	Game.sigils["shards"] = sv_shards
	Game.codex = sv_codex.duplicate(true)
	_oath_counters = sv_counters
	_shrine_offers = sv_offers
	_shrine_coord = sv_coord
	player.max_hp = sv_mh
	player.hp = sv_hp
	player.shield_charges = sv_shield
	Game.diamonds = sv_dia
	Dev.check(_scl_checked == _SCL_DECLARED, "shrine_cal",
		"自校验失败: shrine_cal checked(%d) != declared(%d)" % [_scl_checked, _SCL_DECLARED])
	print("[SMOKE-SHRINE-CAL] done checked=%d declared=%d" % [_scl_checked, _SCL_DECLARED])


## S27 批三：modifier → (敌速倍率, 残响倍率)。纯函数：零 rng、零副作用、不读成员。
## 两个倍率的唯一来源，match 里不再写字面量（防「两处来源各自漂移」）。
func _modifier_mult_pair(m: String) -> Vector2:
	match m:
		"rage":
			return Vector2(1.25, 1.0)
		"barren":
			return Vector2(1.0, 0.7)
		"swarm":
			return Vector2(1.0, 1.5)
		_:
			return Vector2(1.0, 1.0)


## S27 批三：把纯函数结果落到 _mod_* 与 live 两处。零 rng、零副作用（只写 4 个倍率字段）。
## 单独抽出来的唯一目的：让探针能在不调 _roll_modifier()（会抽 rng）的前提下，
## 确定性地验到 _mod_* 与 live 的接线——包括 pair.x/pair.y 接反这种错误。
func _apply_modifier_mult(m: String) -> void:
	var pair := _modifier_mult_pair(m)
	_mod_enemy_speed_mult = pair.x             # 先落 _mod_*
	_mod_diamond_mult = pair.y
	enemy_speed_mult = _mod_enemy_speed_mult    # live 再从 _mod_* 读
	diamond_mult = _mod_diamond_mult


func _roll_modifier() -> void:
	modifier = Data.roll_modifier()
	enemy_hp_mult = 1.0
	enemy_speed_mult = 1.0
	abyss_hp_mult = 1.0
	abyss_speed_mult = 1.0
	abyss_dmg_mult = 1.0
	diamond_mult = 1.0
	_apply_modifier_mult(modifier)
	match modifier:
		"rage":
			enemy_hp_mult = 0.85
		"barren":
			Game.add_diamonds(10)
		"overload":
			player.skill_cd_mult = 0.6
			player.max_hp = maxi(1, player.max_hp - 1)
			player.hp = mini(player.hp, player.max_hp)
		"glass":
			player.crit_chance = minf(player.crit_chance + 0.2, 0.8)
			player.speed_base *= 0.9
	if _smoke:
		print("[SMOKE] modifier=%s" % modifier)
	var m: Dictionary = Data.MODIFIERS.get(modifier, {})
	Dev.info("modifier", "%s：%s" % [m.get("name", modifier), m.get("desc", "")])
	if is_instance_valid(hud):
		hud.refresh_meta()


## 探针：存档接口往返自测（取快照 → 读回 → 再取一次，逐字段比对）
func _test_save_roundtrip() -> void:
	var d1: Dictionary = Game.to_dict()
	Game.from_dict(d1)
	var d2: Dictionary = Game.to_dict()
	var keys := ["kills", "score", "level", "diamonds", "floor_num", "modifier", "resonance"]
	var ok := true
	for k in keys:
		if str(d1[k]) != str(d2[k]):
			ok = false
			print("[SMOKE-SAVE] mismatch %s: %s vs %s" % [k, str(d1[k]), str(d2[k])])
	print("[SMOKE-SAVE] roundtrip=%s upgrades=%d relics=%d" % [
		"OK" if ok else "FAIL", d1["upgrades_taken"].size(), d1["relics"].size()])
	# 设置持久化往返：验证后恢复原值，不污染玩家设置
	var orig: Dictionary = Game.settings.duplicate()
	Game.settings["sfx"] = 0.42
	Game.save_settings()
	Game.load_settings()
	var got: float = float(Game.settings.get("sfx", -1.0))
	Game.settings = orig
	Game.save_settings()
	var set_ok: bool = absf(got - 0.42) < 0.001
	if not set_ok:
		ok = false
	print("[SMOKE-SAVE] settings persist=%s" % ("OK" if set_ok else "FAIL"))


## SMOKE 探针：局外 meta 的池过滤 / 断言 / 存读往返 / 坏档回退
## 只写隔离档 user://_smoke_meta.cfg，绝不碰玩家档
func _smoke_meta_probe() -> void:
	if OS.get_environment("SMOKE_META_POOL") != "":
		print("[SMOKE-META] upgrade pool: [%s]" % ", ".join(_meta_pool_ids("upgrade")))
		print("[SMOKE-META] relic pool: [%s]" % ", ".join(_meta_pool_ids("relic")))
		print("[SMOKE-META] weapon pool: [%s]" % ", ".join(_meta_pool_ids("weapon")))
	if OS.get_environment("SMOKE_META_POOLASSERT") != "":
		for kind in ["upgrade", "relic", "weapon"]:
			var need := int(Meta.MIN_USABLE.get(kind, 1))
			var have := _meta_usable(kind)
			Dev.check(have >= need, "meta", "%s 可用条目 %d 少于需求 %d" % [kind, have, need])
		# MG-PW1（GUARD-3）：武器池的**内容集**断言。旧版只有上一条那种数量下限——
		# 池里换成别的武器照样绿，所以它守不住「可用的是不是这四把」。
		# 🔴 语义陷阱（两条路不同源，别把它们当同一个池）：这一路走 _meta_pool_ids 过滤**整张 DEFS**
		#    （Meta.content_available：没有 gate 节点＝默认可用，meta.gd:133-137），
		#    而抽卡/货架走 Weapons.random_unlocked() 只过滤 DROP_POOL（weapons.gd:86-97）——
		#    所以 Boss 专武进 DEFS 会进**这里**、不会进抽卡，正是 W3=A 要的效果。
		# ⛔ 有序整串比较会假红（Dictionary 迭代序不保证跨版本稳定），判集合相等。
		var want := {}
		for id in META_WEAPON_POOL_BASELINE:
			want[String(id)] = true
		var have_ids := {}
		for id in _meta_pool_ids("weapon"):
			have_ids[String(id)] = true
		var missing := []
		for id in want:
			if not have_ids.has(id):
				missing.append(String(id))
		var extra := []
		for id in have_ids:
			if not want.has(id):
				extra.append(String(id))
		Dev.check(missing.is_empty() and extra.is_empty(), "meta",
			"武器可用集与基线不符：缺 [%s] 多 [%s]（基线变更须由主理人重新登记，不许就地改串）" % [
				", ".join(missing), ", ".join(extra)])
		print("[SMOKE-META] pool assert=OK pool=%d" % _meta_usable("upgrade"))
	if OS.get_environment("SMOKE_META_UNLOCKTEST") != "":
		_meta_unlock_test()
	if OS.get_environment("SMOKE_META_APPLY") != "":
		_meta_apply_test()
	if OS.get_environment("SMOKE_META_BUY") != "":
		_meta_buy_test()
	if OS.get_environment("SMOKE_META_SAVE") != "":
		# 只在隔离档上往返：改 → 存 → 读 → 比对 → 还原
		var orig := Game.meta.duplicate(true)
		Game.meta["crystals"] = 12345
		Game.meta["unlocked"] = ["u_mx_pierce"]
		Game.save_meta()
		Game.load_meta()
		var ok := int(Game.meta.get("crystals", 0)) == 12345 \
			and (Game.meta.get("unlocked", []) as Array).has("u_mx_pierce")
		Game.meta = orig
		Game.save_meta()
		print("[SMOKE-META] roundtrip=%s crystals=%d unlocked=%d" % [
			"OK" if ok else "FAIL", int(Game.meta.get("crystals", 0)),
			(Game.meta.get("unlocked", []) as Array).size()])
	if OS.get_environment("SMOKE_META_RNGCOUNT") != "":
		_smoke_rngcount_probe()
	if OS.get_environment("SMOKE_META_QUIT") != "":
		# 不在 _ready 里重载场景（会无限重启）；只校验结算口径与「主动退出不结算」
		var reason: String = "cancel" if OS.get_environment("SMOKE_META_QUIT_ACTION") == "cancel" else "confirm"
		print("[SMOKE-META] quit estimate=%d reason=%s" % [quit_estimate(), reason])
	var corrupt := OS.get_environment("SMOKE_META_CORRUPT")
	if corrupt != "":
		Game.meta_corrupt_test(corrupt)


## 该类内容当前可用条目数（已解锁过滤后）
func _meta_usable(kind: String) -> int:
	var n := 0
	match kind:
		"upgrade":
			for p in Upgrades.POOL:
				if Game.meta_content_unlocked("upgrade", p):
					n += 1
		"relic":
			for p in Relics.POOL:
				if Game.meta_content_unlocked("relic", p):
					n += 1
		"weapon":
			for k in Weapons.DEFS:
				if Game.meta_content_unlocked("weapon", {"id": String(k)}):
					n += 1
	return n


## 该类内容当前可用的条目 id 清单（已解锁过滤后）
func _meta_pool_ids(kind: String) -> Array:
	var out := []
	match kind:
		"upgrade":
			for p in Upgrades.POOL:
				if Game.meta_content_unlocked("upgrade", p):
					out.append(String(p.get("id", "")))
		"relic":
			for p in Relics.POOL:
				if Game.meta_content_unlocked("relic", p):
					out.append(String(p.get("id", "")))
		"weapon":
			for k in Weapons.DEFS:
				if Game.meta_content_unlocked("weapon", {"id": String(k)}):
					out.append(String(k))
	return out


## 端到端：解锁某项 → 确认它真的进了池（测完还原解锁集）
func _meta_unlock_test() -> void:
	var saved := Game.meta_unlocked_ids()
	var saved_crystals := Game.meta_crystals()
	Game.meta["crystals"] = 100000
	for id in Meta.unlock_ids():
		var nid := String(id)
		var n: Dictionary = Meta.node(nid)
		var kind := String(n.get("kind", ""))
		var target := String(n.get("target", ""))
		var before := _meta_usable(kind)
		var before_crystals := Game.meta_crystals()
		var was_owned := Game.meta_is_unlocked(nid)
		var ok := Game.meta_unlock(nid)
		var after := _meta_usable(kind)
		var in_pool := Game.meta_content_unlocked(kind, {"id": target})
		if was_owned:
			# 已经解锁（探针预置）→ 再买必须被拒，且它本来就该在池里
			Dev.check(not ok and in_pool, "meta", "已解锁项 %s 状态异常" % nid)
		else:
			Dev.check(ok and in_pool and after == before + 1, "meta",
				"解锁 %s 未真正进池（%s，%d -> %d）" % [nid, target, before, after])
		var left := Game.meta_crystals()
		print("[SMOKE-META] unlock test=OK id=%s cost=%d left=%d" % [
			nid, int(n.get("cost", 0)), left])
		print("[SMOKE-META-EXTRA] unlock diag id=%s kind=%s target=%s usable %d->%d inpool=%s balance %d->%d" % [
			nid, kind, target, before, after, str(in_pool), before_crystals, left])
		# 幂等：重复购买必须被拒
		var dup := Game.meta_unlock(nid)
		Dev.check(not dup, "meta", "重复购买被接受：%s" % nid)
	Game.meta["unlocked"] = saved
	Game.meta["crystals"] = saved_crystals
	Game.save_meta()


## 8 项解锁物的效果自测：直接走 apply 分支 + 武器行为标志，验证效果真的落地
func _meta_apply_test() -> void:
	var pl = Game.main.player
	Upgrades.apply("mx_pierce", Game.main)
	Dev.check(pl.pierce_bonus == 1, "meta", "mx_pierce 的 apply 未生效（pierce_bonus）")
	print("[SMOKE-META-EXTRA] apply mx_pierce pierce_bonus=%d dmg_mult=%.2f" % [
		pl.pierce_bonus, pl.bullet_dmg_mult])
	Upgrades.apply("mx_critboom", Game.main)
	Dev.check(pl.crit_boom, "meta", "mx_critboom 的 apply 未生效")
	print("[SMOKE-META-EXTRA] apply mx_critboom crit_boom=%s" % str(pl.crit_boom))
	Upgrades.apply("mx_resocore", Game.main)
	Dev.check(pl.has_resocore, "meta", "mx_resocore 的 apply 未生效")
	print("[SMOKE-META-EXTRA] apply mx_resocore has_resocore=%s" % str(pl.has_resocore))
	Relics.apply("mr_resoshield", Game.main)
	Dev.check(pl.has_resoshield, "meta", "mr_resoshield 的 apply 未生效")
	print("[SMOKE-META-EXTRA] apply mr_resoshield has_resoshield=%s" % str(pl.has_resoshield))
	Relics.apply("mr_kinetic", Game.main)
	Dev.check(pl.has_kinetic, "meta", "mr_kinetic 的 apply 未生效")
	print("[SMOKE-META-EXTRA] apply mr_kinetic has_kinetic=%s" % str(pl.has_kinetic))
	# S38 T-K K1：旧版这段只遍历**带 homing/arc/cluster 任一键**的条目，新 kind（近战族三键全无）
	#   会被那句 `continue` 静默跳过——条目加得越多、探针覆盖面越窄，是新增的假绿面。
	#   改成按 `kind` 分派的两段，⛔ 删旧断言凑数：段 A 逐字保留行为位传递，段 B 查扇形几何＋挥击守恒。
	# 🔴 三段计数（段 A 条目数／段 B 条目数／未分派条目数）加起来必须等于 DEFS 总数，
	#    并且**打印出来**：没有分母的 `checked=N declared=N` 只是把静默跳过换了个说法。
	var n_a := 0
	var n_a_bits := 0
	var n_b := 0
	var n_none := 0
	for wid in Weapons.DEFS:
		var d: Dictionary = Weapons.DEFS[wid]
		var k := String(d.get("kind", ""))
		if Weapons.is_melee_kind(k):
			# ── 段 B：非弹幕形态（melee / spear / shieldbash）
			n_b += 1
			var miss := ""
			for f in Weapons.MELEE_FIELDS:
				if not d.has(String(f)):
					miss += String(f) + " "
			Dev.check(miss == "", "meta",
				"近战条目 %s 缺 MELEE_FIELDS 字段 [%s]（缺一个＝_swing 读它时取默认值，机检查不到）" % [String(wid), miss])
			var reach_v := float(d.get("reach", 0.0))
			var deg := float(d.get("arc_deg", 0.0))
			Dev.check(reach_v > 0.0, "meta", "近战条目 %s reach=%f 非正（扇形半径为零＝永不命中）" % [String(wid), reach_v])
			Dev.check(deg > 0.0 and deg <= 180.0, "meta",
				"近战条目 %s arc_deg=%f 不在 (0,180]（>180 的扇形在 angle_difference 上是重叠角，读不出边界）" % [String(wid), deg])
			# 守恒：count 取 mag-1，⛔ 让整弹打完踩进过载分支（那是 V-C1 的口径，见 _melee_probe_swing ③）
			var cnt := maxi(1, int(d.get("mag", 1)) - 1)
			var r: Dictionary = _melee_probe_swing(String(wid), cnt)
			Dev.check(bool(r.get("ok", false)), "meta", "近战条目 %s 的挥击探针没跑起来：%s" % [String(wid), String(r.get("why", ""))])
			Dev.check(int(r.get("swings", -1)) == cnt, "meta",
				"近战条目 %s 挥击计数不守恒：请求 %d 实测 %d（少的那几次＝配额／过载分支吞了输入）" % [
					String(wid), cnt, int(r.get("swings", -1))])
			Dev.check(int(r.get("draws", -1)) == int(r.get("swings", 0)), "meta",
				"近战条目 %s 每次有效挥击未恰消费 1 抽：swings=%d draws=%d（HP-2）" % [
					String(wid), int(r.get("swings", -1)), int(r.get("draws", -1))])
			Dev.check(int(r.get("enemies", -1)) == 0, "meta",
				"近战探针跑在敌人生成之后（在场 %d 个）：守恒账里会混入击杀掉落抽取，这是探针摆放问题、不是近战实现问题" % int(r.get("enemies", -1)))
			Dev.check(bool(r.get("state_ok", false)), "meta",
				"近战条目 %s 的 rng.state 与独立复算不符（自报计数器与真实流两套账，V-E1a 的假绿面）" % String(wid))
			print("[SMOKE-META-EXTRA] melee-swing id=%s kind=%s count=%d swings=%d draws=%d mag_left=%d state_ok=%s" % [
				String(wid), k, cnt, int(r.get("swings", -1)), int(r.get("draws", -1)),
				int(r.get("mag_left", -1)), str(r.get("state_ok", false))])
			continue
		if k == "" or not Weapons.KIND_PROJECTILE.has(k):
			n_none += 1
			Dev.check(false, "meta",
				"武器 %s 的 kind=%s 不在两段口径任一档（新增形态没接进分派＝探针静默跳过它）" % [String(wid), k])
			continue
		# ── 段 A：弹幕形态（projectile / throw / wand）——旧断言逐字保留
		n_a += 1
		if not d.has("homing") and not d.has("arc") and not d.has("cluster") and not d.has("phase_boom"):
			continue
		n_a_bits += 1
		var hm := bool(d.get("homing", false))
		var ac := int(d.get("arc", 0))
		var cl := int(d.get("cluster", 0))
		var pb: Variant = d.get("phase_boom", null)
		var phase_boom := false
		if pb is Dictionary:
			phase_boom = int(pb.get("n", 0)) > 0 and float(pb.get("radius", 0.0)) > 0.0 and float(pb.get("mult", 0.0)) > 0.0
		Dev.check(hm or ac > 0 or cl > 0 or phase_boom, "meta",
			"武器 %s 声明了行为位却全为零（行为位＝哑位）" % String(wid))
		var b := BulletScript.new()
		b.setup(Vector2.ZERO, Vector2.RIGHT, 100.0, 1.0, true, Color.WHITE, 1.0, 0, 0.0, 1.4, 0, 0.0,
			false, false, hm, ac, cl)
		var ok := b.homing == hm and b.arc == ac and b.cluster == cl
		Dev.check(ok, "meta", "武器 %s 的行为标志未传到子弹" % String(wid))
		print("[SMOKE-META-EXTRA] apply weapon %s homing=%s arc=%d cluster=%d phase_boom=%s" % [
			String(wid), str(b.homing), b.arc, b.cluster, str(phase_boom)])
		b.free()
	Dev.check(n_a + n_b + n_none == Weapons.DEFS.size(), "meta",
		"kind 分派覆盖面漏了：段A=%d 段B=%d 未分派=%d 合计 %d ≠ DEFS %d" % [
			n_a, n_b, n_none, n_a + n_b + n_none, Weapons.DEFS.size()])
	print("[S38-K1] DEFS=%d 段A(弹幕)=%d 其中带行为位=%d 段B(近战)=%d 未分派=%d" % [
		Weapons.DEFS.size(), n_a, n_a_bits, n_b, n_none])


## 端到端：走真实购买路径（Game.meta_unlock）—— 扣费 / 入集 / 重复购买被拒
func _meta_buy_test() -> void:
	var orig := Game.meta.duplicate(true)
	Game.meta["crystals"] = 100000
	for id in Meta.unlock_ids():
		var nid := String(id)
		var before := Game.meta_crystals()
		var ok := Game.meta_unlock(nid)
		Dev.check(ok, "meta", "购买解锁 %s 失败" % nid)
		Dev.check(Game.meta_is_unlocked(nid), "meta", "购买后 %s 未标记为已解锁" % nid)
		print("[SMOKE-META-EXTRA] buy %s ok=%s cost=%d balance %d->%d" % [
			nid, str(ok), int(Meta.node(nid).get("cost", 0)), before, Game.meta_crystals()])
	var dup := Game.meta_unlock(String(Meta.unlock_ids()[0]))
	Dev.check(not dup, "meta", "重复购买被接受")
	Game.meta = orig
	Game.save_meta()


## 读档后重新应用套装效果
func reapply_sets(keys: Array) -> void:
	for k in keys:
		Upgrades._apply_set(String(k), player, self)


## 里程碑提示：每局每条只播一次（复用 toast 通道，零额外 UI 成本）
func _milestone(id: String) -> void:
	if Game.milestones.has(id):
		return
	Game.milestones[id] = true
	var m: Dictionary = Data.MILESTONES.get(id, {})
	if m.is_empty():
		Dev.warn("milestone", "未知里程碑 id（表里没这条）：%s" % id)
		return
	hud.flash_toast(String(m.get("text", "")))
	Game.sfx("powerup", 1.1)
	if _smoke:
		print("[SMOKE] milestone: %s" % id)


## SPR105 票2 §三A：房 tint 唯一出处＝主题层 th.tint（th 非空且有 tint 键）否则 FLOOR_TINTS 轮值。
## _build_arena 与 _apply_floor_theme 两处赋值一律走这组纯函数＝先后顺序与重入不再影响结果。
func _room_tint_now() -> Color:
	var th: Dictionary = Data.theme_for_floor(Game.floor_num)
	if not th.is_empty() and th.has("tint"):
		var c: Color = th["tint"]
		return c
	return FLOOR_TINTS[(Game.floor_num - 1) % FLOOR_TINTS.size()]


func _floor_modulate_now() -> Color:
	var t := _room_tint_now()
	return Color(t.r, t.g, t.b, 1.0)   # alpha 恒 1.0（S105 覆盖 SPR50 §H500 裁甲① k=0.55）


func _wall_modulate_now() -> Color:
	return _room_tint_now().darkened(0.38)   # alpha 恒 1.0・⛔ 写成 t*0.62（会连 alpha 乘）


## 应用当前楼层主题：环境规则倍率 + 地板色调 + HUD 提示
func _apply_floor_theme() -> void:
	_theme_rule = ""
	_theme_t = 0.0
	# S27 批三 C1：主题倍率先回落到 modifier 贡献（复位必须在 th.is_empty() 早退之前，
	# 否则 1–3 层走早退分支、复位不执行，离压残留）。pressure 的 maxf 在此之上抬起。
	enemy_speed_mult = _mod_enemy_speed_mult
	diamond_mult = _mod_diamond_mult
	var th: Dictionary = Data.theme_for_floor(Game.floor_num)
	_bg_apply(th)   # SPR50 §H500 裁甲④／§H498 D-10：换图钩・键于 rule 字符串・⛔ 挪到下面早退之后（1–3 层 th 空＝要走 silent 默认底＝§H500 裁甲③）
	# SPR105 票2 §三A：地/墙色刷新前移到 th.is_empty() 早退之前＝1–3 层重入本函数也不再冲掉
	# _build_arena 的 tint（两处赋值同源 _floor_modulate_now/_wall_modulate_now・墙不再被提亮）
	if is_instance_valid(_floor_layer):
		_floor_layer.modulate = _floor_modulate_now()
	if is_instance_valid(_wall_layer):
		_wall_layer.modulate = _wall_modulate_now()
	if th.is_empty():
		if is_instance_valid(hud):
			hud.refresh_meta()
			hud.set_minimap_hidden(false)
		return
	_theme_rule = String(th.get("rule", ""))
	Game.mark_codex("themes", _theme_rule)   # Sprint 13 C：已历主题登记（图鉴）
	# 地形系数先复位，再按主题覆写（冰面/毒沼作用于 player 物理）
	if is_instance_valid(player):
		player.terrain_accel_mult = 1.0
		player.terrain_speed_mult = 1.0
	match _theme_rule:
		"pressure":
			enemy_speed_mult = maxf(enemy_speed_mult, 1.3)
			diamond_mult = maxf(diamond_mult, 1.5)
		"ice":
			if is_instance_valid(player):
				player.terrain_accel_mult = 0.3
		"swamp":
			if is_instance_valid(player):
				player.terrain_speed_mult = 0.7
	if is_instance_valid(hud):
		hud.refresh_meta()
		hud.set_minimap_hidden(_theme_rule == "silent")
		hud.banner("楼层主题 · " + String(th.get("name", "")))
	if _smoke:
		print("[SMOKE] floor theme: floor=%d name=%s rule=%s" % [
			Game.floor_num, String(th.get("name", "")), _theme_rule])


## C 契约（Sprint 11 §四）：印记注入——必须在任何 Game.rng 绘制之前调用。
## 只改起始状态，不改 rng 消耗顺序（同 seed + 同印记 = 整局可复现）。
## 注入全部为「绝对置位」，start_run 重复调用幂等。
func _apply_sigil_contract() -> void:
	var eq := Game.equipped_sigil()
	if _smoke:
		print("[SMOKE-SIGIL] contract enter: eq='%s' player_valid=%s" % [eq, str(is_instance_valid(player))])
	if eq == "" or not is_instance_valid(player):
		return
	match eq:
		"vigor":
			player.max_hp = Player.BASE_MAX_HP + 1
			player.hp = player.max_hp
			player.hp_changed.emit(player.hp, player.max_hp)
			if _smoke:
				print("[SMOKE-SIGIL] vigor injected: player.max_hp=%d" % player.max_hp)
		"arsenal":
			player.weapon_slots[1] = "liechi"
			# SPR44 裁-165：liechi 是**弹幕**武器 ⇒ ⛔ 不写 `slot_mags`（近战专用）。
			player.weapon_changed.emit(player.weapon_slots, player.slot)
		"purse":
			Game.diamonds = 15
			Game.diamonds_changed.emit(Game.diamonds)
		"kindred":
			# Sprint 12 A：临时协战水晶（30s，追击最近敌人）。确定性生成（玩家旁固定偏移，零 rng）
			if is_instance_valid(_ally):
				_ally.queue_free()
			_ally = AllyScript.new()
			_ally.position = clamp_to_arena(player.global_position + Vector2(-40, -30))
			entities.add_child(_ally)
		"sprinter":
			player.dash_boost_mult = 1.3
		"harvester":
			player.harvester_active = true
		"ward":
			player.sigil_ward = true
		"scholar":
			player.scholar_active = true
		"bulwark":
			# Sprint 12 核验 #1 修复：此前 match 漏了本分支（印记完全不生效）
			player.relic_shield_t = maxf(player.relic_shield_t, 2.5)
	if _smoke:
		print("[SMOKE-SIGIL] applied contract: %s (before any rng draw)" % eq)


## 楼层主题的持续规则（毒巢：每 3 秒掉 1 血；岩浆：每 0.5 秒掉 1 血）。
## DoT 计时统一走 E6 固定步（Game.FIXED_DT）——Sprint 10 规划侧裁定，毒巢由 raw delta 收敛
## SPR44 裁-236 #7 同批搬上物理墙（调用点在 `_physics_process`）＋ 裁-248 计时基准换成 delta。
## 🔴 本函数**显式覆盖**紧随其上那条 Sprint 10 正典「DoT 计时统一走 E6 固定步（Game.FIXED_DT）」。
## 覆盖理由（裁-248）：那条裁定的**目的**是消除 idle 墙 raw delta 的变帧率性；搬上物理墙后 `delta`
## 已恒定（实测 min=max=avg=0.033333）⇒ 目的由物理墙本身达成，而继续用 `Game.FIXED_DT` 反而**引入
## 新偏差**：60 拍/真实秒 × 1/60 = 1.0/真实秒，而仿真钟 = time_scale×真实秒 = 2.0/真实秒 ⇒ 门跑在
## smoke 里，环境 DoT 会比世界慢 2 倍（toxic 的 3.0 阈值要 6 仿真秒才响）。真机 ts=1 恰好对上，但
## 验收面在 smoke ⇒ 不改就是把已知 2× 偏差留在门里跑一整批。⛔ 阈值 `3.0`／`0.5` 一字未动；
## ⛔ `_theme_t = 0.0` 的余量丢弃写法照旧（与 `_spawn_cd` 同型，本批只换基准、不换触发形状）。
func _tick_floor_theme(delta: float) -> void:
	match _theme_rule:
		"toxic":
			_theme_t += delta
			if _theme_t >= 3.0:
				_theme_t = 0.0
				_break_theme_frame = Engine.get_physics_frames()   # SPR51 C1 裁 E 戳（两臂都打・⛔ 打进 `_theme_damage_tick()` 体内）
				_theme_damage_tick()
		"magma":
			_theme_t += delta
			if _theme_t >= 0.5:
				_theme_t = 0.0
				_break_theme_frame = Engine.get_physics_frames()   # SPR51 C1 裁 E 戳（两臂都打・⛔ 打进 `_theme_damage_tick()` 体内）
				_theme_damage_tick()


## 环境 DoT 的单次结算；SMOKE 下默认无敌会吞掉 take_damage，探针绕过并保底留 1 血
func _theme_damage_tick() -> void:
	if not is_instance_valid(player):
		return
	# 🔴 SPR44 裁-176 删除 toxic×scarce_ling 递减分支（原 `if _calamity == "scarce_ling" and
	#    _theme_rule == "toxic"`：每毒 tick `ling_mult` −0.1、下限 0.3，变化时再 emit 一次 HUD）。
	#    它测的规则 = 「灵光枯竭的代价随毒巢时长变深」，立论绑在**按匣开火瓶颈**上（毒巢逼你少开火）；
	#    该瓶颈被 裁-112（灾祸改绑灵光回复量）+ 裁-163（`mag_cap_mult` 删除）拆掉，三档主题变体又经
	#    裁-170 裁定「不重新设计」⇒ **规则没了，不是实现变了**，⛔ 不是因为断言红了才删。
	#    连带：`_CT_TICK_CELLS` 删 `[5, "scarce_ling"]`、③B 删该格 5 段、`_CT_DECLARED` 110 → 105、
	#    该格回落进 ④c 零分支扫描（扫描面 26 → 27）。⚠️ 内容损失已报作者（裁-169至174 §四-1）。
	# S27 B 组复合变体（现存唯一）：时间让代价变深。snappedf 把累加拉回 0.001 网格——
	# 0.7 连减 4 次 0.05 不收敛会得 0.49999999999999983（同序复算实测）
	if _calamity == "scarce_ore" and _theme_rule == "magma":
		var dm_new := maxf(0.5, snappedf(diamond_mult - 0.05, 0.001))
		diamond_mult = dm_new
	if _smoke and OS.get_environment("SMOKE_MAGMA_PROBE" if _theme_rule == "magma" else "SMOKE_TOXIC_PROBE") != "":
		player.hp = maxi(player.hp - 1, 1)
		player.hp_changed.emit(player.hp, player.max_hp)
		print("[SMOKE] %s tick hp=%d" % [_theme_rule, player.hp])
	else:
		player.take_damage(1, player.global_position + Vector2(0, -70))


## SPR51 C1・裁 A 甲：只有**破坏产物**格带伤（运行期名单 `_break_haz`）・装饰 HAZARD（:5573 `Game.rng` 撒的那批）免疫＝SC6 守。
## 周期＝裁 B 0.5：与 :4362 magma 臂**同形同钟**（`delta` 仿真秒）⇒ 真机 ts=1.0 下即 0.5s＝30 拍；
## smoke 下 time_scale=2.0・:578-580 实测 delta=0.0333/拍⇒同周期＝15 拍。⛔ 改用 `Game.FIXED_DT`——:4348-4352 已裁那会「引入新偏差」。
## 首跳宽限＝裁 C 8 拍（拍＝`Engine.get_physics_frames()`・⛔ 新计时体系・⛔ create_timer），基准＝名单转非空那一拍。
## ⚠ 如实报：周期本身（smoke 15–16 拍／真机 30 拍）已长于宽限 8 拍⇒此闸两条钟下都**不触发**＝防御性闸；
## 探针在 SC3 明细里印「名单起拍／窗首拍／首跳距名单起」三枚实测拍数自证它没被当成承重组件（⛔ 拿它凑「宽限生效」）。
## 裁 D＝不吃灾祸乘数（⛔ 照 :4380 `scarce_ore` 形制去乘）；裁 E（主窗裁②「同周期内」）＝主题 DoT 在 30 拍窗口内结算过⇒本跳跳过。
func _tick_break_hazard(delta: float) -> void:
	if _break_haz.is_empty():
		_break_t = 0.0
		_break_t0 = -1
		return
	if not is_instance_valid(player):
		return
	if _break_t0 < 0:
		_break_t0 = Engine.get_physics_frames()
	_break_t += delta
	if _break_t < 0.5:
		return
	if Engine.get_physics_frames() - _break_t0 < 8:
		return
	if not _player_on_break_hazard():
		return
	_break_t = 0.0
	if Engine.get_physics_frames() - _break_theme_frame < 30:
		return
	# smoke 旁路照抄在册形状（`_theme_damage_tick()` 体内那枚・⛔ 按行号硬查＝会漂・见块头披露②）：默认无敌会吞掉 take_damage⇒不绕过＝恒不响
	if _smoke and OS.get_environment("SMOKE_BREAK_USE") != "":
		player.hp = maxi(player.hp - 1, 1)
		player.hp_changed.emit(player.hp, player.max_hp)
		print("[SMOKE] break-haz tick hp=%d 名单=%d" % [player.hp, _break_haz.size()])
	else:
		player.take_damage(1, player.global_position + Vector2(0, -70))


## 玩家所在格是否落在破坏产物名单上。映射＝在册形制（:5264 `floori(world / TILE)`・两层皆 origin 无偏移 :5534-5541）
## ⇒ 与 `_arena_ev` cells 同坐标系。⛔ 逐帧扫全格（本函数只算玩家自己那一格）。
func _player_on_break_hazard() -> bool:
	if _break_haz.is_empty() or not is_instance_valid(player):
		return false
	return _break_haz.has(Vector2i(floori(player.global_position.x / float(TILE)), floori(player.global_position.y / float(TILE))))


## 残响共鸣：每拾取 1 个升级/遗物 +1 层，满 5 层触发全屏爆发
func add_resonance(n := 1) -> void:
	resonance += n
	while resonance >= _resonance_step:
		resonance -= _resonance_step
		_resonance_burst()
	if is_instance_valid(hud):
		hud.refresh_resonance()
	if _smoke:
		print("[SMOKE] resonance=%d/%d" % [resonance, _resonance_step])


func _resonance_burst() -> void:
	Game.add_score(50)
	player.grant_invuln(1.5)
	# 残响共鸣核心（mx_resocore）：冲击波伤害 6 → 9
	var burst_dmg := 9.0 if player.has_resocore else 6.0
	for e in get_tree().get_nodes_in_group("enemies"):
		if is_instance_valid(e) and e.has_method("take_damage"):
			e.take_damage(burst_dmg, player.global_position, false)
	# 谐振护盾 mr_resoshield：爆发时获得 1 层护盾
	if player.has_resoshield:
		player.shield_charges += 1
		if is_instance_valid(hud):
			hud.flash_toast("谐振护盾 · 护盾 +1（剩 %d 层）" % player.shield_charges)
	var ex := preload("res://scripts/explosion.gd").new()
	ex.setup("blast", 1.4)
	ex.position = player.global_position
	entities.add_child(ex)
	hud.banner("残响共鸣 · 爆发！")
	Game.sfx("secret")
	_milestone("resonance_burst")
	if _smoke:
		print("[SMOKE] resonance burst")


func _tick_room(delta: float) -> void:
	if _transitioning:
		return
	var kind: String = dungeon.room(dungeon.current).get("kind", "combat")
	if room_state == "combat":
		if _room_spawned < _room_budget:
			_spawn_cd -= delta
			if _spawn_cd <= 0.0:
				_spawn_batch(kind)
				_spawn_cd = clampf(1.1 - Game.floor_num * 0.06, 0.3, 1.1)
		elif _telegraphs == 0:
			exorcise_life_borrow_on_clear()
			if get_tree().get_nodes_in_group("enemies").is_empty():
				_room_cleared()


func _spawn_batch(kind: String) -> void:
	if kind == "signature" and _room_spawned == 0:
		var signature_id := String(dungeon.room(dungeon.current).get("signature_id", Data.signature_for_floor(Game.floor_num)))
		if signature_id != "jie_shou":
			_telegraph_slug(signature_id, _arena_center() + Vector2(0, -72), 0.9)
			return
	var batch := 1 + (1 if Game.floor_num >= 2 else 0)
	for i in batch:
		if _room_spawned >= _room_budget:
			return
		# F3 编队房：按模板成员出怪（front 近点 / back 远点），取代随机池
		if not _squad_queue.is_empty():
			var m: Dictionary = _squad_queue.pop_front()
			var radius := 210.0 if bool(m.get("front", true)) else 300.0
			var pos := clamp_to_arena(player.global_position \
				+ Vector2.from_angle(Game.rng.randf() * TAU) * radius)
			if pos.distance_to(player.global_position) < 150.0:
				pos = clamp_to_arena(player.global_position \
					+ Vector2.from_angle(Game.rng.randf() * TAU) * 190.0)
			_telegraph_slug(String(m["id"]), pos, 0.55, String(m.get("affix", "")),
				bool(m.get("defuser", false)))
			# 拆弹确定性探针：在拆弹单位旁放一颗长引信哑弹，验证追近+拆除链路
			if bool(m.get("defuser", false)) and OS.get_environment("SMOKE_DEFUSER_PROBE") != "":
				Game.safe_delay(1.2, self, false, func() -> void:
					if _game_over:
						return
					var bomb := BombScript.new()
					var bpos := clamp_to_arena(pos + Vector2(70, 0))
					bomb.setup(bpos, bpos, 1.0, 0.0)
					bomb.set_fuse(9.0)
					entities.add_child(bomb)
					print("[SMOKE] defuser probe bomb planted at ", bpos.round()))
			continue
		var pick: Array = _roll_variant(kind)
		_telegraph_slug(String(pick[0]), _pick_spawn_pos(), 0.55, String(pick[1]))


## F3 敌人编队：combat 房 40% 概率整组生成（走 Game.rng 主流；
## 组合打印走 [SMOKE-SQUAD] 表外探针，不入 E1 指纹——坑 45/规划草案 §二）
func _roll_squad() -> void:
	_squad_queue = []
	_squad_id = ""
	var gate := Game.rng.randf()
	# SMOKE_FORCE_SQUAD 钉死编队时跳过 40% 概率门（保持 rng 消耗不变）
	var forced := OS.get_environment("SMOKE_FORCE_SQUAD")
	if Game.floor_num < 3 or (forced == "" and gate > 0.4):
		return
	var eligible: Array = []
	var total := 0
	for sid in Data.SQUADS:
		var s: Dictionary = Data.SQUADS[sid]
		if Game.floor_num < int(s.get("min_floor", 3)):
			continue
		eligible.append([sid, int(s.get("weight", 1))])
		total += int(s.get("weight", 1))
	if eligible.is_empty():
		return
	var picked: Dictionary = {}
	# 表外测试钩：SMOKE_FORCE_SQUAD 钉死编队选取（forced 已在函数头声明）
	if forced != "" and Data.SQUADS.has(forced) and Game.floor_num >= int(Data.SQUADS[forced].get("min_floor", 3)):
		_squad_id = forced
		picked = Data.SQUADS[forced]
	else:
		var r := Game.rng.randi_range(0, maxi(total - 1, 0))
		for e in eligible:
			r -= int(e[1])
			if r < 0:
				picked = Data.SQUADS[String(e[0])]
				_squad_id = String(e[0])
				break
	if picked.is_empty():
		return
	for m in picked.get("members", []):
		for i in int(m.get("count", 1)):
			_squad_queue.append(m)
	_room_budget = _squad_queue.size()
	if _smoke:
		var summary := {}
		for m in _squad_queue:
			summary[String(m["id"])] = int(summary.get(String(m["id"]), 0)) + 1
		print("[SMOKE-SQUAD] room=%s squad=%s(%s) total=%d" % [
			dungeon.current, _squad_id, String(picked.get("name", "")), _squad_queue.size()])


## 返回 [敌人 id, 词缀 id]（SPR81 甲-3・裁定件 05e7744a：f==1 精英房头 **一枚** ogre・原为头两枚・其它层照旧）
func _roll_variant(kind: String) -> Array:
	if kind == "boss" and _room_spawned == 0:
		return [Data.boss_for_floor(Game.floor_num), ""]
	if kind == "elite" and _room_spawned <= (0 if Game.floor_num == 1 else 1):
		return [Data.elite_for_floor(Game.floor_num), ""]
	return Data.roll_enemy(Game.floor_num)


func _weighted_pick(pool: Dictionary) -> String:
	var total := 0
	for k in pool:
		total += pool[k]
	var r := Game.rng.randi_range(0, total - 1)
	for k in pool:
		r -= pool[k]
		if r < 0:
			return k
	return "rusher"


## 首领层判定（Sprint 11 B）：每个 8 主题周期的最后一层生成棱镜守望者
func _is_warden_floor(n: int) -> bool:
	return n > 4 and (n - 4) % 8 == 7


## 主权层判定（Sprint 12 C）：每 16 层一次，与守望者（每 8 层）错开；命中时 Boss 房生成熔潮主宰
func _is_sovereign_floor(n: int) -> bool:
	return n > 4 and (n - 4) % 16 == 15


## Sprint 15 A：第三 Boss 层（F2 解绑）——每 32 层一次，落在首领层且避开主权层
## （23%8=7 是 warden 层、23%16=7≠15 非 sovereign）；纯函数零 rng。命中 n=27/59…
func _is_third_floor(n: int) -> bool:
	return n > 4 and (n - 4) % 32 == 23


## Sprint 18 A v3：本层**房型计数**提示的纯只读派生（主理人 2026-11-08 v3 口径）。
## 只读 `dungeon.rooms` **当前已生成那张图**的 `kind` 字段；零 rng / 零计时 / 零权重 / 零状态写入。
## 废弃 v2 的 `Data.SQUADS` 布尔特征并集：那是**每层恒定查表**——3 层恒为「远射 · 冲锋 · 成群」，
## 跑两局就背下来，不再构成信息；且 `ROOM_META` 里 start/combat/elite/cursed 的 mark 全是 ""
## （data.gd:297-306），小地图对这四类房型零标注——本函数补的正是这个信息盲区。
## 注意：本函数读的是**已生成**的地图，与 `Game.floor_num` 无关；改 floor_num 不会重生成地图，
## 而重生成会消费 `Game.rng`（破 E1 零抽取红线），故探针不得靠改楼层造语境。
## 红线：只陈述房型事实，**不得出现任何推荐语**（建议/推荐/优先/带）——从机制上杜绝主导策略。
func floor_layout_hint() -> String:
	if dungeon == null:
		return ""
	var ne := 0
	var has_cursed := false
	for c in dungeon.rooms:
		var k := String(dungeon.rooms[c].get("kind", ""))
		if k == "elite":
			ne += 1
		elif k == "cursed":
			has_cursed = true
	var parts: Array[String] = []
	parts.append(("精英 %d" % ne) if ne > 0 else "无精英")
	if has_cursed:
		parts.append("有诅咒房")
	return " ｜ ".join(PackedStringArray(parts))


## Sprint 16 C：层签刷新（纯只读拼装——主题 name+mark + 灾祸名或「无」，恰好 2 项默认）。
## 零 rng / 零 fx_rng / 零抽取；挂点：start_run 与 next_floor 的 roll 全完成之后（§4.2，严禁移动 roll）
## Sprint 18 B：主行文本**一字不改**，新增第二行 = `本层 · <房型计数>` ｜ 主题手记（`FLAVOR["themes/"+rule]`），
## 两段皆空则传 `""`（第二行隐藏）。**只走层签常驻行，不调 flash_toast()**——首发现播报归 mark_codex()。
func update_floor_sign() -> void:
	if not is_instance_valid(hud):
		return
	var th: Dictionary = Data.theme_for_floor(Game.floor_num)
	var theme_part := (String(th.get("name", "")) + String(th.get("mark", ""))) if th.has("name") else "无主题"
	var cal: String = _calamity_name(_calamity) if _calamity != "" else "无"
	var sub_parts: Array[String] = []
	var lay := floor_layout_hint()
	if lay != "":
		sub_parts.append("本层 · " + lay)
	var rule := String(th.get("rule", ""))
	if rule != "":
		var flav := String(Data.FLAVOR.get("themes/" + rule, ""))
		if flav != "":
			sub_parts.append(flav)
	hud.set_floor_sign("层签 · %s ｜ 灾祸：%s" % [theme_part, cal],
		" ｜ ".join(PackedStringArray(sub_parts)))
	_sync_hud_calamity()


## HUD B（作者 12-11 点单）：左上「当前灾祸名与效果」行的唯一写入点。
## 与层签同一次拼装、同一个时机（roll 全完成后）——⛔ 在 hud 侧再拼一遍百分比；
## 无灾祸传空串，hud 侧 visible=false 不占位。百分比读 `_calamity_name()` 的实值口径（S27 §4.5）。
func _sync_hud_calamity() -> void:
	if not is_instance_valid(hud):
		return
	hud.set_calamity(_calamity_name(_calamity) if _calamity != "" else "")


func _pick_spawn_pos() -> Vector2:
	for i in 10:
		var p := player.global_position + Vector2.from_angle(Game.rng.randf() * TAU) * Game.rng.randf_range(230, 320)
		p = clamp_to_arena(p)
		if p.distance_to(player.global_position) > 150.0:
			return p
	return Vector2(24, 24)


func _room_cleared() -> void:
	room_state = "cleared"
	var kind: String = dungeon.room(dungeon.current).get("kind", "combat")
	if kind == "signature":
		_clear_signature_fire_pools()
		merchant_ledger_observe(String(dungeon.room(dungeon.current).get("signature_id", "")), "signature_room", "cleared")
	dungeon.rooms[dungeon.current]["cleared"] = true
	Game.wave += 1
	Game.add_score(30 + Game.floor_num * 10)
	# 博学印记：每层首次清场额外 +2 地窖碎片
	if is_instance_valid(player) and player.scholar_active and _scholar_floor_done != Game.floor_num:
		_scholar_floor_done = Game.floor_num
		Game.add_shards(2)
		hud.flash_toast("博学印记 +2 地窖碎片")
	for d in _doors:
		d.set_locked(false)
	match kind:
		"combat":
			for i in 2 + Game.floor_num:
				drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40)), "diamond", 1)
			if Game.rng.randf() < 0.14:
				drop_pickup(_arena_center(), "heal")
		"elite":
			drop_pickup(_arena_center(), "relic", 1, Relics.roll(1)[0]["id"])
			hud.flash_toast("精英房奖励：遗物！")
			Game.sfx("secret")
			_milestone("first_elite")
		"boss":
			_milestone("first_boss")
			# Sprint 21 C：真·终boss层（第三 Boss 层）通关 → 解锁深渊档 + 记录最高 tier
			if _is_third_floor(Game.floor_num):
				Game.meta["abyss_unlocked"] = true
				if Game.run_mode == "abyss" and abyss_tier > 0:
					Game.meta["abyss_best_tier"] = maxi(int(Game.meta.get("abyss_best_tier", 0)), abyss_tier)
			if not (Game.run_mode == "campaign" and Game.floor_num >= CAMPAIGN_FLOORS):
				drop_pickup(_arena_center() + Vector2(0, 30), "stairs")
			drop_pickup(_arena_center() + Vector2(-34, -10), "weapon", 1, _boss_weapon_drop())
			drop_pickup(_arena_center() + Vector2(34, -10), "relic", 1, Relics.roll(1)[0]["id"])
			if Game.run_mode == "campaign" and Game.floor_num >= CAMPAIGN_FLOORS:
				hud.banner("它被击溃，但页还没有合上。")
			else:
				# SPR55：取实际 Boss 名（原 `Data.enemy(Data.boss_for_floor(...))` 返回主题 Boss 名，
				# 与三主题 Boss 无交集 ⇒ 恒「巨岩虫之王」）
				hud.banner("%s 已被击溃！楼梯出现了" % _actual_boss_name())
			Game.sfx("secret")
		"challenge":
			# 掉血：普通掉落 + 保底 +30 分；无伤：额外遗物 + 大宝箱
			for i in 3:
				drop_pickup(player.global_position + Vector2(Game.rng.randf_range(-40, 40), Game.rng.randf_range(-40, 40)), "diamond", 1)
			if _room_damaged:
				# D1：固定 +30 分保底 + 专属 toast；掉落表不动，避免「3 改 6」不可感知
				Game.add_score(30)
				hud.flash_toast("挑战失败 · 保底 +30 分")
				if _smoke:
					print("[SMOKE] challenge failed (consolation +30 score)")
			else:
				drop_pickup(_arena_center(), "relic", 1, Relics.roll(1)[0]["id"])
				drop_pickup(_arena_center() + Vector2(0, 26), "chest_big")
				hud.banner("无伤通过！奖励：遗物 + 大宝箱")
				if _smoke:
					print("[SMOKE] challenge no-hit clear")
				Game.sfx("secret")
				Game.add_score(200)
	hud.refresh_minimap(dungeon)


func _random_weapon() -> String:
	return Weapons.random_unlocked()


## S36 T-B3：Boss 房定向掉落——只掉「这一只 Boss 名下的专武子集」中的一把。
## 🔴 刻意绕开 _random_weapon()→Weapons.random_unlocked()：那条路只过滤 DROP_POOL（三把基础枪），
##    专武永远进不去；且它每调一次就消耗一发 Game.rng，掉落结果会随随机流位置漂移。
## 这里是 stable_hash 纯派生（同 run_seed＋同层 = 同一把），零新增 rng 消费（AGENTS §4 E1）。
## ⚠️ 已知代价（实稿 §6.2）：shotgun/railgun/launcher 从此不出主题 Boss 房——按裁定接受，勿加补偿。
## 第四组常规守关怪（§6.3 裁定不加专武）名下无子集 ⇒ 原样退回旧路径，不动它们的掉落语义。
func _boss_weapon_drop() -> String:
	if Game.floor_num == 8: return "wd_cinnifuse"
	var ids := Weapons.boss_weapon_ids(_codex_boss_at_floor(Game.floor_num))
	if ids.is_empty():
		return _random_weapon()
	# HP-3 key 拼法（实施单逐字要求，⛔ 自创）：seed／层／房坐标三段 + "#序号"，
	# 与盘上既有范式同源（`:3213`、`:3436`）。单发取用固定 i=0，同局同层同房 = 同一把。
	var coord := dungeon.current
	var key := "%d_%d_%d" % [Game.run_seed, Game.floor_num, coord.x * 1000 + coord.y]
	return String(ids[Game.stable_hash("%s#%d" % [key, 0]) % ids.size()])


## 本层 Boss 房里「这一只」的图鉴 id，供定向掉落查子集。
## 🔴 ⛔ 用 Data.boss_for_floor 取：它返回的是主题 Boss（skeleton_king / demon / dragon / boss），
##    与 CODEX_BOSS_NAMES 三键无交集 ⇒ boss_weapon_ids 恒空 ⇒ 定向掉落静默退回随机池，
##    T-B3 看着像做完了、实际一枪没响（C3 静态表门查不出这条，因为它只读 DEFS/BOSS_WEAPON）。
## 优先链与生成侧（_enter_room 的 third > sovereign > warden）逐字对齐，含同一对表外测试钩；
## 常规守关层返回 ""，调用方据此退回 _random_weapon()，不动旧掉落语义。
func _codex_boss_at_floor(n: int) -> String:
	if _is_third_floor(n) or OS.get_environment("SMOKE_FORCE_THIRD_BOSS") != "":
		return "third_boss"
	if _is_sovereign_floor(n) or OS.get_environment("SMOKE_FORCE_SOVEREIGN") != "":
		return "pyrothalassian"
	if _is_warden_floor(n):
		return "prism_warden"
	return ""


## SPR55：「实际 Boss 名」单一取数口（Boss 房入场横幅／击溃横幅共用・纯函数零 rng 零树依赖）。
## 取数链与生成侧逐字同源：`_codex_boss_at_floor`（上注自证「与生成侧 third > sovereign > warden 对齐」）
## ⇒ `Data.CODEX_BOSS_NAMES` 取名；campaign F7 无面神官不在该链（生成侧同一支 `elif` 判定）；
## SPR105 票1 A：非主题层真身＝生成侧同源 `Data.boss_for_floor`（1 层 boss／2 层 skeleton_king／3 层 demon／余者回退 dragon）
## ⇒ 取 `Data.ENEMIES[id]["name"]` 真名（1 层「巨岩虫之王」不变）；主题层与 campaign F7 字面逐字不变（V15 在册）。
func _actual_boss_name() -> String:
	var cid := _codex_boss_at_floor(Game.floor_num)
	if cid != "":
		return String(Data.CODEX_BOSS_NAMES.get(cid, "Boss"))
	if Game.run_mode == "campaign" and Game.floor_num == 7:
		return "无面神官·半残"
	var bid := Data.boss_for_floor(Game.floor_num)
	return String(Data.ENEMIES.get(bid, {}).get("name", "巨岩虫之王"))


## SPR55：Boss 房入场横幅文本（抽成函数 ⇒ 探针可同步复算真文本，不必真进房）。
func _boss_room_banner_text() -> String:
	return "Boss 房 —— %s！" % _actual_boss_name()


func _arena_center() -> Vector2:
	return Vector2(ARENA_W, ARENA_H) * TILE * 0.5


func _enter_room(coord: Vector2i, arrive_dir: Vector2i) -> void:
	dungeon.current = coord
	var info: Dictionary = dungeon.rooms[coord]
	info["visited"] = true
	var kind: String = info["kind"]
	var revisit: bool = bool(info.get("cleared", false))  # 进房前是否已清过（Boss 房补楼梯用）
	room_state = "enter"
	_secret_bombed_dirs.clear()
	_room_spawned = 0
	# 进房会清掉上一批 telegraph 节点，它们的减计数回调随节点一起被丢掉，
	# _telegraphs 只增不减会跨房间累积 → 房间永远清不了场 → 自动驾驶反复进出同一房间（BUG-001 真因）
	_telegraphs = 0
	_spawn_cd = 0.4
	_clear_attack_tells()
	_doors = []

	# 清场： entities 里除玩家/浮游炮外全是临时实体
	for c in entities.get_children():
		if c != player and c != turret:
			c.queue_free()
	# SPR105 票1 A：换房清场同步收 Boss 血条（无残条跨房；新房有 Boss 由其出生/受击信号在新房重新点亮）
	if is_instance_valid(hud):
		hud.reset_boss_hud()
	_residue_rebuild(coord)   # SPR48 留痕＝记录常在、节点随房（实稿决定三）・⛔ 套延迟

	_build_arena(coord)
	_spawn_decor()
	if not bool(info.get("cleared", false)) and _theme_rule == "vein" and not _life_borrow_spawned:
		if Game.run_mode == "abyss" and kind == "combat":
			_spawn_life_borrow()
		elif Game.run_mode == "campaign" and kind == "signature" \
				and Data.signature_for_floor(Game.floor_num) == "jie_shou":
			_spawn_life_borrow()

	match kind:
		"start", "treasure", "shop", "secret", "super_secret", "shrine":
			room_state = "cleared"
			for d in _doors:
				d.set_locked(false)
			if kind == "start":
				# 起点房本就是清场状态；不置 true 的话 BFS 每层都会把它当"未清目标"，
				# 玩家于是在起点房与别的房间之间反复折返（BUG-001 第二条路径）
				info["cleared"] = true
			elif info["cleared"]:
				# 宝箱/商店一次性：领取后标记已清，防止重进无限刷
				info["skip_loot"] = true
		"answer":
			if info["cleared"]:
				room_state = "cleared"
				for d in _doors:
					d.set_locked(false)
			else:
				room_state = "answer"
				_room_budget = 0
				_room_spawned = 1
				var answer := AnswerDirectorScript.new()
				answer.position = _arena_center() + Vector2(0, -24)
				entities.add_child(answer)
				hud.banner("答案在等你翻开。")
				Game.sfx("secret")
		"signature":
			if info["cleared"]:
				room_state = "cleared"
				for d in _doors:
					d.set_locked(false)
			else:
				room_state = "combat"
				var signature_id := String(info.get("signature_id", Data.signature_for_floor(Game.floor_num)))
				merchant_ledger_observe(signature_id, "signature_room", "entered")
				if signature_id == "jie_shou":
					_room_budget = 3
				else:
					_room_budget = 1
					if signature_id == "hui_jin":
						_spawn_signature_fire_pool()
					hud.banner("遗痕回响 —— %s" % Data.enemy(signature_id).get("name", signature_id))
					Game.sfx("secret")
		"combat", "elite", "boss", "challenge", "cursed":
			if info["cleared"]:
				# 清过的房间不重刷（以撒规则）
				room_state = "cleared"
				for d in _doors:
					d.set_locked(false)
			elif kind == "boss":
				room_state = "combat"
				# 表外测试钩：SMOKE_FORCE_THIRD_BOSS=1 / SMOKE_FORCE_SOVEREIGN=1 强制低层验证
				var third := _is_third_floor(Game.floor_num) \
					or OS.get_environment("SMOKE_FORCE_THIRD_BOSS") != ""
				var sovereign := _is_sovereign_floor(Game.floor_num) \
					or OS.get_environment("SMOKE_FORCE_SOVEREIGN") != ""
				if third:
					# Sprint 15 A：第三 Boss 层（每 32 层收尾）——优先链最高：third > sovereign > warden > 常规
					_room_budget = 1
					var boss3 := Boss3Script.new()
					boss3.position = _arena_center() - Vector2(0, 120)
					entities.add_child(boss3)
					boss3.setup(Game.floor_num)
					if _smoke:
						print("[SMOKE-THIRD-BOSS] third floor boss replaced: floor=%d" % Game.floor_num)
				elif sovereign:
					# 主权层（每 16 层）：熔潮主宰优先（与守望者错开，Sprint 12 C）
					_room_budget = 1
					var boss2 := Boss2Script.new()
					boss2.position = _arena_center() - Vector2(0, 120)
					entities.add_child(boss2)
					boss2.setup(Game.floor_num)
					if _smoke:
						print("[SMOKE-BOSS2] sovereign floor boss replaced: floor=%d" % Game.floor_num)
				elif Game.run_mode == "campaign" and Game.floor_num == 7:
					_room_budget = 1
					_room_spawned = 1
					var faceless := FacelessScript.new()
					faceless.position = _arena_center() - Vector2(0, 120)
					entities.add_child(faceless)
					faceless.retreat_finished.connect(_on_faceless_retreat)
					if _smoke:
						print("[SMOKE-FACELESS] floor=7 half-crippled boss spawned")
				elif _is_warden_floor(Game.floor_num):
					# 首领层（每 8 主题周期收尾）：棱镜守望者取代常规 Boss，
					# 常规 SQUADS 抽取暂停（增援由 Boss 状态机独立控制，避免双重召唤）
					_room_budget = 1
					var warden := PrismWardenScript.new()
					warden.position = _arena_center() - Vector2(0, 120)
					entities.add_child(warden)
					warden.setup(Game.floor_num)
					if _smoke:
						print("[SMOKE-BOSS] warden floor boss replaced: floor=%d" % Game.floor_num)
				else:
					_room_budget = 4 + Game.floor_num * 2
					_telegraph_slug(Data.boss_for_floor(Game.floor_num), _arena_center() - Vector2(0, 120), 1.2)
			else:
				room_state = "combat"
				_room_budget = int((5 + Game.floor_num * 3) * (1.6 if kind == "elite" else 1.0))
				# SPR77 甲-2（裁定件 828b44b）：第 1 层精英房预算封顶 8 枚（f==1 专项・⛔ 动通用 1.6 系数）
				if kind == "elite" and Game.floor_num == 1:
					_room_budget = mini(_room_budget, 8)
				if kind == "challenge":
					_room_damaged = false
					# SMOKE 默认无敌，掉血分支永远走不到；用探针强制复现失败结算
					if _smoke and OS.get_environment("SMOKE_CHALLENGE_FAIL") != "":
						_room_damaged = true
						print("[SMOKE] forced challenge-fail probe")
					hud.banner("无伤挑战 —— 掉一滴血就没额外奖励")
					Game.sfx("secret")
				_roll_squad()

	if modifier == "swarm" and room_state == "combat" and kind != "signature":
		_room_budget += 2

	match kind:
		"treasure":
			if not info.get("skip_loot", false):
				drop_pickup(_arena_center(), "chest_big")
				info["cleared"] = true  # 领取标记（ chest 落地即视为已用）
			hud.banner("宝箱房！")
		"shop":
			if not info.get("skip_loot", false):
				_spawn_shop()
				info["cleared"] = true
				_shop_bought = false
				var m := MerchantScript.new()
				m.position = _arena_center() + Vector2(0, -58)
				entities.add_child(m)
			hud.banner("商店 · 按 E 购买")
		"shrine":
			# 选定后 cleared=true → 重进置 skip_loot 不再出面板（宝箱/商店同范式）；
			# 未选可自由离开，重进重开面板（门不锁的非战斗房语义）
			if not info.get("skip_loot", false):
				hud.banner("抉择圣所 —— 三选其一")
				_open_shrine(coord)
		"secret":
			if not info.get("skip_loot", false):
				drop_pickup(_arena_center(), "chest_big")
				drop_pickup(_arena_center() + Vector2(-26, 6), "relic", 1, Relics.roll(1)[0]["id"])
				drop_pickup(_arena_center() + Vector2(26, 6), "diamond", 8)
				info["skip_loot"] = true
			hud.banner("秘密房！")
			Game.sfx("secret")
		"super_secret":
			# cleared=true 会让 _enter_room 置 skip_loot，故用独立标记保证首次进入确实发奖
			if not info.get("super_loot_taken", false):
				var relics: Array = Relics.roll(2)
				var rid0: String = String(relics[0]["id"])
				var rid1: String = String(relics[1]["id"])
				drop_pickup(_arena_center(), "chest_big")
				drop_pickup(_arena_center() + Vector2(-34, -12), "relic", 1, rid0)
				drop_pickup(_arena_center() + Vector2(34, -12), "relic", 1, rid1)
				drop_pickup(_arena_center() + Vector2(0, 30), "diamond", 12)
				info["super_loot_taken"] = true
				if _smoke:
					print("[SMOKE] super_secret loot dropped: big chest + 2 relics + 12 diamond")
			hud.banner("超级秘密房！稀有奖励")
			Game.sfx("secret")
			_milestone("first_super")
		"challenge":
			if not revisit:
				hud.banner("挑战房！")
		"cursed":
			if not info.get("cursed_paid", false):
				info["cursed_paid"] = true
				player.take_damage(1, _arena_center())
				if _smoke:
					print("[SMOKE] cursed room entry: -1 hp")
			if not info.get("cursed_loot", false):
				info["cursed_loot"] = true
				drop_pickup(_arena_center(), "chest_big")
				drop_pickup(_arena_center() + Vector2(-30, 0), "relic", 1, Relics.roll(1)[0]["id"])
				drop_pickup(_arena_center() + Vector2(30, 0), "diamond", 8)
			hud.banner("诅咒房 —— 生命为代价")
			Game.sfx("secret")
			_milestone("first_cursed")
		"boss":
			if revisit:
				# 已打过但没踩楼梯就出门：重进补回楼梯，否则整层卡死
				if not (Game.run_mode == "campaign" and Game.floor_num >= CAMPAIGN_FLOORS):
					drop_pickup(_arena_center() + Vector2(0, 30), "stairs")
			# SPR55：按实际生成分支取名（原恒「巨岩虫之王」）
			hud.banner(_boss_room_banner_text())
		"start":
			hud.banner("第 %d 层" % Game.floor_num)
		"elite":
			hud.banner("精英房！")

	# 玩家落位：从门进来贴对侧门，否则居中
	# 0.36 而非 0.42：门触发区半高 17 + 玩家半径 7 = 24，0.42 时落点距门仅 24px 会立刻回触
	if arrive_dir == Vector2i.ZERO:
		player.position = _arena_center()
	else:
		player.position = clamp_to_arena(_arena_center() - Vector2(arrive_dir) * Vector2(ARENA_W, ARENA_H) * TILE * 0.36)
	player.velocity = Vector2.ZERO
	# 防落点压门：万一落点仍压在门触发区内，该门先失效，待玩家离开后恢复
	for dd in _doors:
		if dd.global_position.distance_to(player.global_position) < 24.0:
			dd.hold_until_exit()
	turret.global_position = player.global_position
	camera.position = player.position
	_pcam.global_position = player.position

	_switch_bgm(int(Data.ROOM_META.get(kind, {}).get("bgm", 0)))
	hud.refresh_minimap(dungeon)
	hud.set_room_info(Game.floor_num, kind)
	if _smoke:
		if kind == "super_secret":
			print("[SMOKE] entered super_secret room at ", coord)
		for dd in _doors:
			var nc: Vector2i = coord + dd.dir
			print("[SMOKE-DOOR] room=%s dir=%s locked=%s neighbor=%s cleared=%s" % [
				coord, dd.dir, dd.locked, dungeon.has_room(nc),
				dungeon.room(nc).get("cleared", "-") if dungeon.has_room(nc) else "-"])


func _spawn_shop() -> void:
	var price_base := 15 + Game.floor_num * 5
	var stands := [
		{"kind": "weapon", "payload": _random_weapon(), "price": price_base + 10},
		{"kind": "relic", "payload": Relics.roll(1)[0]["id"], "price": price_base + 5},
		{"kind": "heal", "payload": "", "price": price_base / 2},
	]
	var xs := [-52, 0, 52]
	for i in stands.size():
		var s := ShopStandScript.new()
		s.setup(stands[i]["kind"], stands[i]["payload"], stands[i]["price"])
		s.position = _arena_center() + Vector2(xs[i], 10)
		entities.add_child(s)


func use_door(dir: Vector2i) -> void:
	if _transitioning or not dungeon.has_room(dungeon.current + dir):
		return
	if _smoke:
		print("[SMOKE] use_door dir=", dir, " from=", dungeon.current)
	var next := dungeon.current + dir
	# BUG-001 断言：同一过门按层计数，重复到第 4 次只打印标记，不制造 ERROR 行
	if _smoke:
		var key: String = "%d:%s>%s" % [Game.floor_num, dungeon.current, next]
		var n: int = int(_smoke_door_repeat.get(key, 0)) + 1
		_smoke_door_repeat[key] = n
		if n == 4:
			print("[SMOKE-LOOP] repeated door %d times: %s" % [n, key])
	_fade_to(func() -> void: _enter_room(next, dir))


## 炸弹炸开秘密房裂纹墙：标记揭示并重建本房间（出现正常门）
func reveal_secret(dir: Vector2i) -> void:
	var nc: Vector2i = dungeon.current + dir
	if not dungeon.rooms.has(nc):
		return
	var nk: String = String(dungeon.rooms[nc].get("kind", "secret"))
	dungeon.rooms[nc]["revealed"] = true
	Game.sfx("secret")
	add_shake(Game.SHAKE_SECRET_REVEAL)
	var reveal_text := "炸开一道暗门 —— 超级秘密房！" if nk == "super_secret" else "炸开一道暗门 —— 秘密房！"
	hud.flash_toast(reveal_text)
	_build_arena(dungeon.current)
	hud.refresh_minimap(dungeon)
	if _smoke:
		print("[SMOKE] secret revealed at ", nc, " kind=", nk)
		if OS.get_environment("SMOKE_DUMP") != "":
			print("[RG-6] reveal rebuild: room=%s state=%s doors=%s" % [
				dungeon.current, room_state, _doors.map(func(d): return [d.dir, d.locked])])


func next_floor() -> void:
	if _transitioning or _game_over:
		return
	_clear_k3_borrow_fx()
	_clear_life_borrow_state()
	if is_instance_valid(player):
		player._borrow_attack_id = ""
	if Game.run_mode == "campaign" and Game.floor_num >= CAMPAIGN_FLOORS:
		if not bool(dungeon.rooms[dungeon.current].get("answer_resolved", false)):
			hud.banner("页未合上，深渊门没有回应。")
			return
		complete_campaign()
		return
	var nf := Game.floor_num + 1
	_fade_to(func() -> void:
		Game.floor_num = nf
		_residue_clear_floor()   # SPR48 留痕换层清空（钉在 floor_num 之后、_clear_calamity_effects 之前）・⛔ 挪 _calamity 那句
		Game.max_floor = maxi(Game.max_floor, nf)
		_clear_calamity_effects()
		_calamity = ""   # 核验 #5：消除换层瞬间 _calamity 残留（圣所 purify 过滤读过期状态的时序不对称）
		_apply_floor_theme()
		# SPR44 实稿 §1.2：进层**初始满**（不保留上一层的蓝，避免囤积）
		if is_instance_valid(player):
			player.reset_mana_full()
		if nf >= 3:
			_milestone("floor3")
		var frng := _floor_rng(nf)
		if Game.run_mode == "campaign":
			dungeon = DungeonClass.generate_campaign(nf, frng, 7 + nf)
		else:
			dungeon = DungeonClass.generate(nf, frng, 7 + nf)
		_smoke_fingerprint(nf)
		_enter_room(dungeon.current, Vector2i.ZERO)
		_roll_calamity()
		update_floor_sign()   # Sprint 16 C：层签刷新（本路径 roll 在进房后——roll 完成后补刷，零 rng 顺序改动 §4.2）
		drop_pickup(_arena_center() + Vector2(0, 40), "heal")
		_grant_memory_taboo()
		if _smoke:
			print("[SMOKE] === entered floor ", nf, " ===")
		Game.sfx("powerup", 0.9))


func merchant_ledger_observe(signature_id: String, event_name: String, result_name: String) -> void:
	MerchantLedgerScript.record(Game.run_seed, Game.floor_num, signature_id, event_name, result_name)


func _on_faceless_retreat() -> void:
	if dungeon == null or dungeon.room(dungeon.current).get("kind", "") != "boss":
		return
	dungeon.rooms[dungeon.current]["cleared"] = true
	dungeon.rooms[dungeon.current]["faceless_retreated"] = true
	merchant_ledger_observe("faceless", "boss_room", "retreated")
	room_state = "cleared"
	for d in _doors:
		d.set_locked(false)
	var stairs := PickupScript.new()
	stairs.kind = "stairs"
	stairs.position = _arena_center() + Vector2(0, 30)
	entities.add_child(stairs)
	hud.banner("门开了，它没死。")
	Game.sfx("secret")
	hud.refresh_minimap(dungeon)


func _on_answer_choice(choice_name: String) -> bool:
	if dungeon == null or dungeon.room(dungeon.current).get("kind", "") != "answer":
		return false
	if bool(dungeon.rooms[dungeon.current].get("answer_resolved", false)):
		return true
	var ending_text := AnswerDirectorScript.ending_text(choice_name)
	if ending_text == "" or not complete_campaign(ending_text, choice_name):   # SPR74 票3・档位名随局送征录（room 字典键在其后才写）
		return false
	dungeon.rooms[dungeon.current]["answer_resolved"] = true
	dungeon.rooms[dungeon.current]["answer_choice"] = choice_name
	dungeon.rooms[dungeon.current]["cleared"] = true
	merchant_ledger_observe("answer", "finale", choice_name)
	room_state = "cleared"
	for d in _doors:
		d.set_locked(false)
	hud.refresh_minimap(dungeon)
	return true


func complete_campaign(ending_text := "", choice_name := "") -> bool:
	if Game.run_mode != "campaign" or campaign_complete:
		return Game.run_mode == "campaign"
	var had_unlock := bool(Game.meta.get("abyss_unlocked", false))
	Game.meta["abyss_unlocked"] = true
	if not Game.save_meta():
		Game.meta["abyss_unlocked"] = had_unlock
		return false
	campaign_complete = true
	_write_zheng_lu(choice_name, ending_text)   # SPR74 票3・征录落卷（独立文件・⛔ 动 meta 字段/结算文案/布局）
	var settle_text := _settle_meta()
	Game.playing = false
	_game_over = true
	if is_instance_valid(hud):
		if ending_text != "":
			hud.game_over(settle_text, ending_text)
		else:
			hud.banner("主线完结 · 深渊已解锁")
			hud.game_over(settle_text)
	return true


## SPR74 票3・征录（通关记录史书化最小切片・实施单 c814e346・设计依据 S48 §二-bis）：
##   一局通关成功＝生成一份纯文本征录，字段全取现成源（⛔ 新数值 ⛔ 新 rng ⛔ 改 Game.meta 字段——独立文件不入存档），
##   落 `user://zheng_lu/<seed>.txt`；SMOKE 下走隔离目录（照 `_smoke_meta.cfg`／codex_path 先例・⛔ 污染作者真档）。
##   失败局「残卷」本轮不做（S48：机制实稿另件再钉）・结算屏不加提示行（⛔ 动既有结算文案/布局）。
##   灭种账（本局逐型余数）机制尚未落地＝正典无现成源，此处以图鉴在册快照承担「已灭种快照」口径（简报写明）。
func _write_zheng_lu(choice_name: String, ending_text: String) -> void:
	var path := Game.zheng_lu_path(Game.run_seed)
	var dir := path.get_base_dir()
	if not DirAccess.dir_exists_absolute(dir):
		DirAccess.make_dir_recursive_absolute(dir)
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		print("[ZHENG-LU] FAIL err=%d path=%s" % [DirAccess.get_open_error(), path])
		return
	var st := _run_stats()
	var relics: Array = player.relics if is_instance_valid(player) else []
	var cd: Dictionary = Game.codex
	var seen_e: Array = cd.get("enemies", [])
	var lines := PackedStringArray()
	lines.append("征录 · seed %d" % Game.run_seed)
	lines.append("最深层：%d" % int(st.get("max_floor", 0)))
	lines.append("用时：%s" % Game.fmt_run_clock())
	lines.append("击杀：%d" % int(st.get("kills", 0)))
	lines.append("残响（累计结晶・同主菜单复盘口径）：%d" % int(st.get("diamonds", 0)))
	lines.append("拾取遗物：%d 件：%s" % [relics.size(), "、".join(PackedStringArray(relics))])
	lines.append("图鉴余数：敌 %d/%d・Boss %d/%d・遗物 %d/%d・词缀 %d/%d・主题 %d/%d・圣所 %d/%d" % [
		(cd.get("enemies", []) as Array).size(), Data.ENEMIES.size(),
		(cd.get("bosses", []) as Array).size(), Data.codex_bosses_total(),
		(cd.get("relics", []) as Array).size(), Relics.POOL.size(),
		(cd.get("suffixes", []) as Array).size(), Data.RELIC_SUFFIXES.size(),
		(cd.get("themes", []) as Array).size(), Data.FLOOR_THEMES.size(),
		(cd.get("shrine", []) as Array).size(), Data.SHRINE_OFFERS.size()])
	lines.append("已见于图鉴（本局在册快照）：%s" % "、".join(PackedStringArray(seen_e)))
	lines.append("通关档位：%s" % (choice_name if choice_name != "" else "未留名"))
	if ending_text != "":
		lines.append("终局：%s" % ending_text)
	f.store_string("\n".join(lines) + "\n")
	f.close()
	print("[ZHENG-LU] wrote %s floor=%d t=%.1f kills=%d" % [
		path, Game.max_floor, Game.time, Game.kills])


func _fade_to(action: Callable) -> void:
	_transitioning = true
	player.control_locked = true
	var tw := create_tween()
	tw.tween_property(_fade_rect, "color:a", 1.0, 0.22)
	tw.tween_callback(action)
	tw.tween_callback(func() -> void:
		player.control_locked = false
		_transitioning = false)
	tw.tween_property(_fade_rect, "color:a", 0.0, 0.22)


## 自动驾驶过门目标：
## 1) BFS 穿过已清房间，走向最近的未清房间（路径第一扇门）
## 2) 全图清空 → 走向 Boss 房（楼梯在 Boss 倒下后才落地，必须回去踩）
## 3) 兜底 → 任意开着的门
func autopilot_door_target() -> Vector2:
	# ── SPR79 乙5（裁定件 SPR78_主理人裁定_票1判收与下一档乙5_v1・FZ 四十取 4365a08e）：
	#    「未清精英房」既不当目标、也不当走廊——r9 首稿红账：只在 pred1 跳目标会被 BFS 把精英房
	#    当通路穿过去（绕账+2 照样进房战），故 blocked 硬墙不入 prev 不入队・另路（普通未清／
	#    Boss）都在 ⇒ 真绕；pred1 空 ⇒ pred2 Boss 路（墙解除＝必经穿房照进）⇒ pred3 还原旧口径。
	#    ⛔ 改房间生成・⛔ 改数值——只动「选目标/选路」层，过门/门锁/清场判定逐字未动 ──
	var yi5_seen: Array = []   # 本轮 pred1 搜索被硬墙挡在前沿的未清精英格＝真被绕的格
	var yi5_wall := func(c: Vector2i) -> bool:
		var r: Dictionary = dungeon.room(c)
		return String(r.get("kind", "")) == "elite" and not bool(r.get("cleared", false))
	var yi5_blocked := func(c: Vector2i) -> bool:
		if yi5_wall.call(c):
			yi5_seen.append(c)
			return true
		return false
	var yi5_pred1 := func(c: Vector2i) -> bool:
		var r: Dictionary = dungeon.room(c)
		if not bool(r.get("cleared", false)):
			return String(r.get("kind", "")) != "elite"   # 乙5：未清精英房不当目标（墙先到・双保险）
		# 已炸开的秘密房/超级秘密房也要去一趟（拿奖励）
		var rk: String = String(r.get("kind", ""))
		if (rk == "secret" or rk == "super_secret") and bool(r.get("revealed", false)) \
				and not bool(r.get("visited", false)):
			return true
		return false
	var found: Array = _bfs_find(yi5_pred1, yi5_blocked)
	var yi5_forced := false
	if found[0] == Vector2i(99, 99):
		found = _bfs_find(func(c: Vector2i) -> bool:
			return String(dungeon.room(c).get("kind", "")) == "boss")
	if found[0] == Vector2i(99, 99):
		# 乙5 必经还原：非精英目标与 Boss 路都寻不到 ⇒ 退回旧口径（含精英），⛔ 永绕致整层卡死
		yi5_forced = true
		found = _bfs_find(func(c: Vector2i) -> bool:
			return not bool(dungeon.room(c).get("cleared", false)))
	var goal: Vector2i = found[0]
	var prev: Dictionary = found[1]
	# ── 乙5 行为账（过渡边沿去重・仅 _smoke）・必经＝goal 落在精英或路径（pred2/pred3 的 prev）穿墙格 ──
	if _smoke and goal != Vector2i(99, 99):
		var yi5_path_hit := false
		var yi5_c: Vector2i = goal
		while yi5_c != dungeon.current and prev.has(yi5_c):
			if yi5_wall.call(yi5_c):
				yi5_path_hit = true
				break
			yi5_c = prev[yi5_c]
		yi5_seen.sort()
		var yi5_k := "%d|%s|%s" % [Game.floor_num, str(yi5_seen), str(goal)]
		if yi5_forced or yi5_path_hit or yi5_wall.call(goal):
			if yi5_k != _yi5_key:
				_yi5_key = yi5_k
				_yi5_forced_n += 1
				print("[SMOKE-AP] elite forced n=%d goal=(%d,%d) t=%.1f" % [
					_yi5_forced_n, goal.x, goal.y, Game.time])
		elif not yi5_seen.is_empty():
			if yi5_k != _yi5_key:
				_yi5_key = yi5_k
				_yi5_n += 1
				print("[SMOKE-AP] elite bypass n=%d skip=%d goal=(%d,%d) t=%.1f" % [
					_yi5_n, yi5_seen.size(), goal.x, goal.y, Game.time])
	if goal != Vector2i(99, 99):
		var step: Vector2i = goal
		while prev.get(step, dungeon.current) != dungeon.current:
			step = prev[step]
		var dir: Vector2i = step - dungeon.current
		for d in _doors:
			# 目标房还在战斗时门是锁着的，但贴门 1.2 秒的强制过门照样能进，
			# 所以这里不按锁过滤——以前按锁过滤会匹配不上、静默落到兜底，
			# 兜底再挑一扇开着的门，于是自动驾驶在未清房与已清房之间反复横跳（BUG-001 复发）
			if d.dir == dir:
				auto_door_dir = d.dir
				return d.global_position
		if _smoke and not _bfs_warned:
			_bfs_warned = true
			print("[SMOKE-BFS] goal=%s dir=%s 无匹配门 → 落兜底" % [goal, dir])
	for d in _doors:
		if d.locked:
			continue
		var ri: Dictionary = dungeon.room(dungeon.current + d.dir)
		# BUG-001：兜底只走没去过的方向，绝不在已清房间之间反复横跳
		if bool(ri.get("visited", false)):
			continue
		if _smoke and not _bfs_warned:
			_bfs_warned = true
			print("[SMOKE-BFS] fallback pick %s -> %s visited=%s cleared=%s" % [
				d.dir, ri.get("kind", "?"), ri.get("visited", false), ri.get("cleared", false)])
		auto_door_dir = d.dir
		return d.global_position
	auto_door_dir = Vector2i.ZERO
	return Vector2.ZERO


## BFS：默认只按 pred 停；blocked(c)=true 的格＝硬墙（不入 prev 不入队・⛔ 当走廊）
func _bfs_find(pred: Callable, blocked: Callable = Callable()) -> Array:
	var prev := {dungeon.current: Vector2i(99, 99)}
	var queue: Array[Vector2i] = [dungeon.current]
	while not queue.is_empty():
		var c: Vector2i = queue.pop_front()
		for n in dungeon.neighbors(c):
			if prev.has(n):
				continue
			if blocked.is_valid() and blocked.call(n):
				continue
			prev[n] = c
			if pred.call(n):
				return [n, prev]
			queue.append(n)
	return [Vector2i(99, 99), prev]


## 过门后坐标钳制用
func clamp_to_arena(p: Vector2) -> Vector2:
	return Vector2(
		clampf(p.x, 24.0, ARENA_W * TILE - 24.0),
		clampf(p.y, 24.0, ARENA_H * TILE - 24.0))


# ---------------- SPR50 §H513・Boss 场地破坏（六件・三拍・只破坏不回填） ----------------

## 事件表＝票 §一 六件 × §H513 裁三格类。键＝`codex_id|相位索引`：身份串现读在册值・⛔ 自造名
## （boss.gd:32 `prism_warden`／boss2.gd:12 `pyrothalassian`／boss3.gd:15 `third_boss`——注意第三只的**在册键不是设计稿的"玄渊/abyss"**）。
## `phase`＝§H513 令「相位字符串键作日志字段」，取法与 boss.gd:659 `[ACTIVE,PHASE_2,PHASE_3][k]` 同义；
## ⛔ 用 `_warden_phase_key()`：那只读 `_warden_phase_index`，而该字段只在 warden 分支写（:675），熔潮／玄渊恒读成 ACTIVE。
## 四条硬律落点：①只破坏不回填＝每格本局只写一次・⛔ 任何恢复原 coord 的路径；②三拍可读＝预告（`pre` 拍）→发生→残留（`post` 拍后回读）；
## ③产物走在册素材＝`to` 只用已注册的 VOID_COORD／HAZARD_COORD・预告记号用已注册从未画过的 Assets.TILE_TRIM・⛔ 新素材；
## ④数值不进＝只 `set_cell`・⛔ 碰 hp/dmg/掉落/经验/碰撞定义。
## 几何＝焦点格＋`span`・纯算术（⛔ Game.rng・⛔ fx_rng）⇒ 同焦点必得同格集（可机读证）。
const ARENA_BREAKS := {
	"prism_warden|1": {"name": "浮晶棱碎", "phase": "PHASE_2", "layer": "wall", "to": VOID_COORD, "shape": "pierce", "span": 3, "pre": 4, "post": 8},
	"prism_warden|2": {"name": "光环扫场", "phase": "PHASE_3", "layer": "floor", "to": VOID_COORD, "shape": "ring", "span": 6, "pre": 4, "post": 8},
	"pyrothalassian|1": {"name": "裂纹被砸开", "phase": "PHASE_2", "layer": "floor", "to": HAZARD_COORD, "shape": "band", "span": 9, "pre": 4, "post": 8},
	"pyrothalassian|2": {"name": "熔沟合围", "phase": "PHASE_3", "layer": "floor", "to": HAZARD_COORD, "shape": "twin", "span": 9, "pre": 6, "post": 8},
	"third_boss|1": {"name": "浮碑落砸", "phase": "PHASE_2", "layer": "wall", "to": VOID_COORD, "shape": "corner", "span": 3, "pre": 4, "post": 8},
	"third_boss|2": {"name": "黑潮上涌", "phase": "PHASE_3", "layer": "floor", "to": HAZARD_COORD, "shape": "rim", "span": 1, "pre": 6, "post": 8},
}

## 三拍状态机・空＝无件在走。⛔ 新存档字段（纯运行期内存・`_build_arena` 重建即清＝裁二「房内残留」）・
## ⛔ 新计时体系（拍＝`Engine.get_physics_frames()`，与 :623 同一条在册物理拍时钟・⛔ create_timer）
var _arena_ev: Dictionary = {}

## SPR51 C1・裁 A 甲＋裁 G：破坏产物**运行期名单**（⛔ 新存档字段・⛔ 新计时体系・寿命与 `_arena_ev` 同＝`_build_arena` 重建即洗）。
## 只收 `_arena_fire` 里 `to==HAZARD_COORD` 的产物格 ⇒ 装饰 HAZARD（:5573 `Game.rng` 撒的那批）天然免疫（SC6 守）；
## VOID 产物⛔ 入册（它带的是「可走面积真变大」＝SC2 的账・不是伤）。⇒ 射程＝产物格・⛔ 凡 HAZARD 格带伤。
var _break_haz: Array[Vector2i] = []
## 裁 B 周期的**独立**累加器（⛔ 共用 `_theme_t`＝两族互相吞帧）；`_break_t0`＝名单转非空那一拍（裁 C 宽限基准・-1＝名单空）
var _break_t := 0.0
var _break_t0 := -1
## 裁 E 互斥戳＝主题 DoT 结算那一拍。形制（主窗裁②）＝打在 `_tick_floor_theme` 的 toxic／magma **两臂**内、
## ⛔ 打在 `_theme_damage_tick()` 体内——:2812／:2821／:2823 三处探针直调点会污染它（直调不是周期结算）。
var _break_theme_frame := -99999

## SPR51 T026・钩一（实施单 §一・六裁 H1+H2）：破坏件 `pre` 预警拍的**灾祸档快照**。
## 形制照 `_calamity_theme_rule`（:187・其行注即「施加瞬间快照・禁现查 floor_num——陷阱 1：换层时 floor_num 已先自增」）⇒
## ⛔ 现查、⛔ 落存档（纯运行期内存・寿命与 `_break_haz` 同＝`_build_arena` 重建即洗）、⛔ 新计时体系（拍＝`Engine.get_physics_frames()`）。
## 只 `frenzy` 一档有语义（H2・⛔ 给四键硬凑语义）⇒ 其余三档快照了也不用（`arena_event` 的 `pre` 三元只认 `frenzy`）。
var _break_cal := ""


## 唯一入口＝PrismWarden._enter_phase 头部一处（三 Boss 同源・boss2/3 覆写体只 super 后改色 ⇒ 一处即覆盖九次迁移）
func arena_event(codex_id: String, phase_k: int, focus_world: Vector2) -> void:
	if phase_k < 1:
		return   # ACTIVE 入场不是场地大事（票 §一＝每 Boss 只在两阈值各一件）
	var id := "%s|%d" % [codex_id, phase_k]
	if not ARENA_BREAKS.has(id):
		return
	if dungeon == null or not dungeon.has_room(dungeon.current):
		return
	if String(dungeon.room(dungeon.current).get("kind", "")) != "boss":
		return   # 票 §二 硬前置・⛔ 只动 Boss 房（取法同 :634 的在册读房型）
	if _floor_layer == null or _wall_layer == null:
		return
	if not _arena_ev.is_empty():
		return   # ⛔ 叠拍：上一件的残留拍未落即不再接（现网两阈值间隔远・此为闸不是玩法）
	var e: Dictionary = ARENA_BREAKS[id]
	var focus := Vector2i(floori(focus_world.x / float(TILE)), floori(focus_world.y / float(TILE)))
	var cells: Array = _arena_break_cells(String(e["shape"]), int(e["span"]), focus, String(e["layer"]) == "wall")
	if cells.is_empty():
		# 空集＝几何尺不合（焦点贴边等极端），显式留痕・⛔ 静默当无事・⛔ 拿"没印"当"没坏"
		print("[SMOKE-BREAK] 拍=落空 件=", id, " 形=", String(e["shape"]), " 焦点=", focus.x, ",", focus.y, " 格数=0")
		return
	# T026・钩一：施加瞬间快照灾祸档（形制照 :187 `_calamity_theme_rule` 的行注＝「施加瞬间快照・禁现查」）⇒ 下面 `pre` 只读它。
	# ⛔ 落存档・⛔ 现查 `Game.floor_num`・寿命与 `_break_haz` 同（`_build_arena` 的 `_break_haz.clear()` 同点清）。
	_break_cal = _calamity
	_arena_ev = {
		"id": id, "name": String(e["name"]), "phase": String(e["phase"]), "layer": String(e["layer"]),
		"to": e["to"], "focus": focus, "cells": cells, "pre": maxi(1, int(e["pre"]) - 2) if _break_cal == "frenzy" else int(e["pre"]), "post": int(e["post"]),
		"step": 0, "t0": Engine.get_physics_frames(), "t1": 0,
		"before": _arena_cells_state(cells, String(e["layer"])) if _arena_probe_on() else [],
	}
	_arena_preview()


## 拍=预告：内场目标先在场上落一格 TILE_TRIM 刻痕（纯视觉・无碰体）⇒ 三拍不只可读于日志、亦可读于场地。
## 墙目标⛔ 落记号：TRIM 无碰体・提前铺＝把墙的可通行性在游戏之前改掉・违 §H513 裁三「WALL 破坏＝真改通行」的发生拍语义。
func _arena_preview() -> void:
	if String(_arena_ev["layer"]) == "floor":
		for c in _arena_ev["cells"]:
			_floor_layer.set_cell(c, 0, Assets.TILE_TRIM)
	if _arena_probe_on():
		var mark := "记号=TILE_TRIM" if String(_arena_ev["layer"]) == "floor" else "墙层⛔ 预铺（碰体等发生拍）"
		var b := ""
		for i in (_arena_ev["cells"] as Array).size():
			b += _arena_coord_name(_arena_state_at(_arena_ev["before"], i)) + " "
		print("[SMOKE-BREAK] 拍=预告 件=", String(_arena_ev["id"]), " 名=", String(_arena_ev["name"]),
			" 相位=", String(_arena_ev["phase"]), " 层=", String(_arena_ev["layer"]),
			" 格数=", (_arena_ev["cells"] as Array).size(),
			" 焦点=", Vector2i(_arena_ev["focus"]).x, ",", Vector2i(_arena_ev["focus"]).y,
			" 前摇=", int(_arena_ev["pre"]),
			" 帧=", int(_arena_ev["t0"]), " ", mark, " 改前=", b.strip_edges())


## 拍=发生：一次性写定（⛔ 逐帧重刷・⛔ 轮询补帧——set_cell 改一次即定格＝§H511 现读 §二.1）
func _arena_fire() -> void:
	var layer: TileMapLayer = _floor_layer if String(_arena_ev["layer"]) == "floor" else _wall_layer
	var to: Vector2i = _arena_ev["to"]
	for c in _arena_ev["cells"]:
		layer.set_cell(c, 0, to)
		if to == HAZARD_COORD:
			_break_haz.append(c)   # SPR51 C1 裁 A 甲：只有破坏产物入册・装饰 HAZARD（:5573）⛔ 入（SC6）
	_arena_ev["step"] = 1
	_arena_ev["t1"] = Engine.get_physics_frames()
	if _arena_probe_on():
		print("[SMOKE-BREAK] 拍=发生 件=", String(_arena_ev["id"]), " 层=", String(_arena_ev["layer"]),
			" 改后=", _arena_coord_name(to), " 格数=", (_arena_ev["cells"] as Array).size(),
			" 帧=", int(_arena_ev["t1"]), " 距预告=", int(_arena_ev["t1"]) - int(_arena_ev["t0"]))


## 拍=残留：`post` 拍后**回读盘面**（不是复述写过的数）⇒ 「只破坏不回填」在此可证伪：回填＝现值退回改前值・须 0
func _arena_residue() -> void:
	var layer_name := String(_arena_ev["layer"])
	var cells: Array = _arena_ev["cells"]
	var to: Vector2i = _arena_ev["to"]
	var before: Array = _arena_ev["before"]
	var same := 0
	var refilled := 0
	var opened := 0
	for i in cells.size():
		var now := _arena_cell_at(cells[i], layer_name)
		if now == to:
			same += 1
		elif layer_name == "floor" and i < before.size() and now == _arena_state_at(before, i):
			refilled += 1
		if layer_name == "wall" and i < before.size() and _arena_state_at(before, i) == WALL_COORD:
			opened += 1   # 改前是真墙（有碰体）・改后 VOID ⇒ 可走面积**真**变大
	if _arena_probe_on():
		print("[SMOKE-BREAK] 拍=残留 件=", String(_arena_ev["id"]), " 层=", layer_name,
			" 格数=", cells.size(), " 一致=", same, " 回填=", refilled,
			" 可走变化=", opened if layer_name == "wall" else 0,
			" 帧=", Engine.get_physics_frames(), " 距发生=", Engine.get_physics_frames() - int(_arena_ev["t1"]))
	_arena_ev = {}


## 三拍推进＝挂在既有物理拍循环里的一枚整数计数（形制出处＝boss.gd:157-158 `_core_exposure_frames_left`／:707 `shift_frames_left`）
## ⛔ `_process` 轮询补帧、⛔ 新定时器；空档只付一次 `is_empty()` 读，无件即零开销。
func _arena_event_tick() -> void:
	if _arena_ev.is_empty():
		return
	var now := Engine.get_physics_frames()
	if int(_arena_ev["step"]) == 0:
		if now - int(_arena_ev["t0"]) >= int(_arena_ev["pre"]):
			_arena_fire()
	elif now - int(_arena_ev["t1"]) >= int(_arena_ev["post"]):
		_arena_residue()


## 几何单源＝纯函数（焦点＋尺＋层）→格集・⛔ 读引擎状态・⛔ rng ⇒ 独立只读探针可直接调它复算
func _arena_break_cells(shape: String, span: int, focus: Vector2i, on_wall: bool) -> Array:
	var out: Array = []
	var seen := {}
	var max_x := ARENA_W - 1
	var max_y := ARENA_H - 1
	var f := Vector2i(clampi(focus.x, 0, max_x), clampi(focus.y, 0, max_y))
	if on_wall:
		# 墙类只碰边框格（内场格在正典里没有墙＝:5281-5295）
		var dl := f.x
		var dr := max_x - f.x
		var du := f.y
		var dd := max_y - f.y
		if shape == "corner":
			var cx := 0 if dl <= dr else max_x
			var cy := 0 if du <= dd else max_y
			_arena_push(out, seen, Vector2i(cx, cy))
			_arena_push(out, seen, Vector2i(cx + (-1 if cx == max_x else 1), cy))
			_arena_push(out, seen, Vector2i(cx, cy + (-1 if cy == max_y else 1)))
			return out
		var c := f
		var m := mini(mini(dl, dr), mini(du, dd))
		if m == dl:
			c = Vector2i(0, f.y)
		elif m == dr:
			c = Vector2i(max_x, f.y)
		elif m == du:
			c = Vector2i(f.x, 0)
		else:
			c = Vector2i(f.x, max_y)
		var half: int = maxi(0, (span - 1) / 2)
		for i in range(-half, half + 1):
			var p := c
			if c.x == 0 or c.x == max_x:
				p.y = clampi(c.y + i, 0, max_y)
			else:
				p.x = clampi(c.x + i, 0, max_x)
			_arena_push(out, seen, p)
		return out
	# 内场类只碰非边框格（⛔ 覆盖墙＝那是墙类事件的活）
	match shape:
		"band":
			_arena_band(out, seen, f, span, 0, _arena_long_axis(f))
		"twin":
			var horiz := _arena_long_axis(f)
			_arena_band(out, seen, f, span, -3, horiz)
			_arena_band(out, seen, f, span, 3, horiz)
		"ring":
			var r: int = maxi(1, span)
			for dx in range(-r, r + 1):
				for dy in range(-r, r + 1):
					if maxi(absi(dx), absi(dy)) == r:
						_arena_inner(out, seen, Vector2i(f.x + dx, f.y + dy))
		"rim":
			for t in range(1, maxi(1, span) + 1):
				for x in range(t, ARENA_W - t):
					_arena_inner(out, seen, Vector2i(x, t))
					_arena_inner(out, seen, Vector2i(x, max_y - t))
				for y in range(t, ARENA_H - t):
					_arena_inner(out, seen, Vector2i(t, y))
					_arena_inner(out, seen, Vector2i(max_x - t, y))
		_:
			pass
	return out


## 带＝沿「居中容得下」的那条轴排 span 格（⛔ 写死横平竖直：焦点贴左右墙时自动转竖）；off＝垂直偏移
func _arena_band(out: Array, seen: Dictionary, center: Vector2i, span: int, off: int, horiz: bool) -> void:
	var max_x := ARENA_W - 1
	var max_y := ARENA_H - 1
	var half: int = maxi(0, (span - 1) / 2)
	for i in range(-half, half + 1):
		var p := center
		if horiz:
			p.x = clampi(center.x + i, 1, max_x - 1)
			p.y = clampi(center.y + off, 1, max_y - 1)
		else:
			p.y = clampi(center.y + i, 1, max_y - 1)
			p.x = clampi(center.x + off, 1, max_x - 1)
		_arena_inner(out, seen, p)


func _arena_long_axis(f: Vector2i) -> bool:
	return mini(f.x - 1, ARENA_W - 2 - f.x) >= mini(f.y - 1, ARENA_H - 2 - f.y)


func _arena_inner(out: Array, seen: Dictionary, p: Vector2i) -> void:
	if p.x <= 0 or p.y <= 0 or p.x >= ARENA_W - 1 or p.y >= ARENA_H - 1:
		return
	_arena_push(out, seen, p)


func _arena_push(out: Array, seen: Dictionary, p: Vector2i) -> void:
	var key := "%d,%d" % [p.x, p.y]
	if seen.has(key):
		return
	seen[key] = true
	out.append(p)


## 只读面：取某格现值（无格＝(-1,-1)）・仅 SMOKE_ARENA 门内调用 ⇒ 出货路径仍是"只写不读"
func _arena_cell_at(c: Vector2i, layer_name: String) -> Vector2i:
	var l: TileMapLayer = _floor_layer if layer_name == "floor" else _wall_layer
	if l == null:
		return Vector2i(-9, -9)
	if l.get_cell_source_id(c) < 0:
		return Vector2i(-1, -1)
	return l.get_cell_atlas_coords(c)


func _arena_cells_state(cells: Array, layer_name: String) -> Array:
	var out: Array = []
	for c in cells:
		out.append(_arena_cell_at(c, layer_name))
	return out


func _arena_state_at(before: Array, i: int) -> Vector2i:
	if i < 0 or i >= before.size():
		return Vector2i(-9, -9)
	return before[i]


func _arena_coord_name(c: Vector2i) -> String:
	if c == Vector2i(-1, -1):
		return "无格"
	if c == VOID_COORD:
		return "VOID"
	if c == WALL_COORD:
		return "WALL"
	if c == HAZARD_COORD:
		return "HAZARD"
	if c == CABLE_COORD:
		return "CABLE"
	if c == Assets.TILE_TRIM:
		return "TRIM"
	if (Assets.TILE_FLOORS as Array).has(c):
		return "FLOOR"
	return "%d,%d" % [c.x, c.y]


func _arena_probe_on() -> bool:
	return OS.get_environment("SMOKE_ARENA") != ""  # §H525②・⛔ 复用 SMOKE_BOSS（那枚还驱动 :381 火力×5 提速＝与拍数判据一字两用）


## ---------------- SPR51 C1・[SMOKE-BREAK-USE] 探针（SC1–SC7・实施单 §一／票面 §五・七裁见实施单 §二） ----------------
## 开关＝`SMOKE_BREAK_USE`（⛔ 复用 SMOKE_ARENA・禁项照票面 §五:66「那枚只驱动留痕打印・一字两用会污染旧腿判据」：
##   本探针的闸**只**读 `SMOKE_BREAK_USE`（见 `_break_use_on()`）・故旧腿给 `SMOKE_ARENA=1` 而无 `SMOKE_BREAK_USE` 时本族恒静默＝零污染）。
## 本腿须另给两枚**在册既有**开关，否则量到的是假数（分账如实・⛔ 一概而论）：
##   `SMOKE_ARENA=1`——:5551 `_arena_probe_on()` 不成立则 `_arena_ev["before"]` 恒空⇒**SC2** 的「改前真墙复算」恒 0⇒两条 wall 件全报未受核
##     ⇒`_bu_nmeas==0`⇒SC2 必红；且 [SMOKE-BREAK] 四拍留痕行不印⇒票面 §五「四拍字段一字不增不减」在本腿无可读对象。
##     ⚠ **SC1 不依赖它**：SC1 比的是 `_bu_dsafe`（地板层独立点数）vs `_bu_grab_n`＝`_arena_ev["cells"].size()`，
##     而 `cells` 与 `_arena_probe_on()` 无关（:5328-5333 只有 `before` 那一键受闸）⇒SC1 在两条 ENV 下都可测。
##   `SMOKE_MAGMA_PROBE=1`——:4387 主题旁路不成立则 magma 主题伤被无敌吞掉⇒SC7 量到的会是 0 而不是叠伤。两枚都是在册既有件・⛔ 本票新造。
## ⚠ 行号纪律（指针会烂・不当事实用）：改前 LF=11261・改后 LF=11909（**+648 行**・含 SC7 非空跑闸 6 行＋SC2 裁F 实测更正 3 行）⇒ 本块内 `:NNNN` 除 :209／:578-580 两处
##   （在一切改点之前・前后逐字节同・现读坐实）外，**其余皆＝改前面 `8d528c5a` 的现读锚**，且下游漂移**非齐量**
##   （E6 在 :602-607 加 2 行⇒:3888-3890 那组 restore 形制＝改前 :3886-3888・+2；E1–E5 与探针块再加⇒下界锚漂 +612〜+648）。
##   ⇒ 主窗复核请**按符号名定位**（每条锚都点名了函数／常量／键名），⛔ 按行号硬查；本块自身引用一律写符号名。
## 🔴 非正典组面（主窗裁①・如实披露・⛔ 当正典事实报）：
##   ① SC7 的「magma × 破坏产物」真局**跑不到**：`Data.theme_for_floor`（data.gd:751-756）key＝4+((n-4)%8)，
##      magma＝key 8⇒n≡4 (mod 8)⇒n∈{8,16,24,32}；而三个 Boss 房谓词都蕴含 (n-4)%8==7⇒Boss 层恒 key 11「藤蔓阻挡」(vines)。
##      ⇒ 本腿用 `_smoke_controller_jump(8,"boss")`（dungeon.gd:63 无条件把最远房设为 Boss 房）＋直调 `arena_event(...)` 组出来。
##      ⇒ 「裁 E 的互斥分支在真局跑不到」记为**设计事实**（⛔ 本窗自裁成设计缺陷）。
##   ② SC1／SC2 在一个 Boss 房里直调六件（含不属于该房 Boss 的件）：`arena_event` 的闸（:5250-5262）只查 kind=="boss"・⛔ 校验 Boss 身份。
## 🔴 抬血（主窗裁③）：slug.gd:54-55 `hp:=3.0`／`max_hp:=3.0`＋旁路 `maxi(hp-1,1)`⇒可观测掉血封顶 2⇒[4,7] 带量不出来。
##   故窗内抬 `max_hp`／`hp`＝20，收口按 :3886-3888 形制原样 restore；SC 行印抬后差值・restore 另印一行自证。
## 🔴 站桩窗口径（如实披露・⛔ 藏在脚注里）：票面「3.0s＝180 拍」是 **ts=1.0 的算术**。smoke 下 time_scale=2.0（:209）、
##   :578-580 实测每拍 delta=0.033333 仿真秒⇒3.0 仿真秒＝90 拍（180 拍＝6.0 仿真秒）。本腿按**仿真秒**站桩
##   ＝与周期 0.5 仿真秒同一条钟⇒票面「3.0s → 6 跳」的算术在两条钟下都成立；拍数同时印出（smoke 实测 90・正典口径 180）。
const _BREAK_USE_DECLARED := 7
const _BU_STAND_SIM := 3.0
const _BU_CONT_TICKS := 60
const _BU_RAISED := 20.0
const _BU_LO := 4
const _BU_HI := 7
const _BU_FLOOR_IDS := ["pyrothalassian|1", "pyrothalassian|2", "third_boss|2", "prism_warden|2"]
const _BU_WALL_IDS := ["prism_warden|1", "third_boss|1"]
const _BU_HAZ_ID := "pyrothalassian|1"

var _break_use_checked := 0
var _break_use_failed := 0
var _break_use_done := false
var _break_use_gate := -1   # -1＝未读・0＝关・1＝开（⛔ 每物理拍读一次 env）
var _break_use_state := 0
var _bu_sf := 0
var _bu_qi := 0
var _bu_inflight := false
var _bu_id := ""
var _bu_layer := ""
var _bu_grab_n := 0
var _bu_before: Array = []
var _bu_safe0 := 0
var _bu_safe1 := 0
var _bu_wall0 := 0
var _bu_wall1 := 0
var _bu_dsafe := 0
var _bu_dwall := 0
var _bu_opened := 0
var _bu_nmeas := 0
var _bu_nunreach := 0
var _bu_cell := Vector2i(-9, -9)
var _bu_off := Vector2i(-9, -9)
var _bu_decor := Vector2i(-9, -9)
var _bu_pin := Vector2i(-9, -9)
var _bu_stand_t := 0.0
var _bu_stand_frames := 0
var _bu_hp_start := 0.0
var _bu_cont_frames := 0
var _bu_hp_cont0 := 0.0
var _bu_sc1 := ""
var _bu_sc2 := ""
var _bu_sc5a := ""
var _bu_mapok := true
var _bu_sv_hp := 0.0
var _bu_sv_mh := 0.0
var _bu_sv_sh := 0
var _bu_sv_auto := true
var _bu_delta := 0.0
var _bu_sc5a_ok := false
var _bu_win_f0 := -1


func _break_use_on() -> bool:
	return OS.get_environment("SMOKE_BREAK_USE") != ""


## 断言器＝照 :3603 `_scl_assert` 形制（checked 递增＋Dev.check＋`#%02d … ok=%s` 行）；⛔ 自改判据凑绿
func _break_use_assert(ok: bool, nn: String, what: String, measured, expect) -> void:
	_break_use_checked += 1
	if not ok:
		_break_use_failed += 1
	Dev.check(ok, "break_use", "%s %s | measured=%s expect=%s" % [nn, what, str(measured), str(expect)])
	print("[SMOKE-BREAK-USE] #%02d %s %s measured=%s expect=%s ok=%s" % [
		_break_use_checked, nn, what, str(measured), str(expect), str(ok)])


func _tick_break_use_probe(delta: float) -> void:
	if _break_use_done or not _smoke:
		return
	if _break_use_gate < 0:
		_break_use_gate = 1 if _break_use_on() else 0
	if _break_use_gate == 0:
		return
	if not is_instance_valid(player) or dungeon == null or _floor_layer == null or _wall_layer == null:
		return
	# SPR51 T022 修②（首跑 legA a1 的 `^[ERR]=1` 处・**不拆别人的门・只推迟自己**）：
	# SC0 会 `_bu_freeze()`（`autopilot=false`＋`player.set_physics_process(false)`）⇒`_tick_footsteps()` 不再跑
	# ⇒在册 S43-AUDIO 门（:512 要 `walk_ticks>=15`・取样拍 `>=500`）前提不成立⇒印 `[ERR] s43audio`＝预期外红。
	# 实测基准腿（`SPR51OG__fullr1.log` :608）frame=500 时 `walk_ticks=51 moving_ticks=393`⇒速率约 0.1／拍，
	# 故「冻结推迟到 SC3」并不够（拍 60 前只有约 6 枚）⇒ 本探针整体推迟到物理拍 >=600 才动手，
	# 拍 1–600 玩家照常由 autopilot 走动⇒S43-AUDIO 在拍 500 取样时读到的仍是它自己的真读数。
	# ⛔ 改 S43-AUDIO 的门／⛔ 改 `player.gd`／⛔ 抬 walk_ticks／⛔ 改判据凑绿。600＝500＋100 拍裕度。
	if Engine.get_physics_frames() < 600:
		return
	_bu_delta = delta
	_bu_sf += 1
	match _break_use_state:
		0:
			_bu_s0()
		1:
			_bu_s1()
		2:
			_bu_s2()
		3:
			_bu_s3()
		4:
			_bu_s4()
		5:
			_bu_s5()
		6:
			_bu_s6()
		7:
			_bu_s7()
		8:
			_bu_s8()
		9:
			_bu_s9()
		10:
			_bu_s10()
		11:
			_bu_s11()
		12:
			_bu_s12()
		13:
			_bu_s13()
		14:
			_bu_s14()
		_:
			_break_use_done = true


func _bu_enter(n: int) -> void:
	_break_use_state = n
	_bu_sf = 0
	# SPR51 T022 修①（首跑 legA a1 撞死处）：`_bu_qi` 是**每态私有**的 staging 索引・⛔ 跨态沿用。
	# 首跑实测：SC1 走完 `_bu_qi=4`⇒进态2 后 `_bu_stage(_BU_WALL_IDS)` 首行 `_bu_qi >= ids.size()`(4>=2) 恒真⇒恒返 0
	# ⇒态2 永停⇒无 SC2–SC7・无 restore・无 done 行（log `SPR51BU__legA_a1.log` :89 之后全族静默）。
	# 修法＝换态即归零（⛔ 改 `_bu_stage` 的返回契约・⛔ 改任何断言）。
	_bu_qi = 0


## 站桩窗推进（仿真秒口径）：每拍重钉玩家位置＝⛔ 让物理推挤把「站桩」变成「走位」。满窗即 true
func _bu_stand() -> bool:
	_bu_stand_t += _bu_delta
	_bu_stand_frames += 1
	if is_instance_valid(player) and _bu_pin != Vector2i(-9, -9):
		player.global_position = Vector2((float(_bu_pin.x) + 0.5) * float(TILE), (float(_bu_pin.y) + 0.5) * float(TILE))
	return _bu_stand_t >= _BU_STAND_SIM


func _bu_begin_stand(c: Vector2i) -> void:
	_bu_pin = c
	player.global_position = Vector2((float(c.x) + 0.5) * float(TILE), (float(c.y) + 0.5) * float(TILE))
	player.velocity = Vector2.ZERO
	_bu_stand_t = 0.0
	_bu_stand_frames = 0
	_bu_win_f0 = Engine.get_physics_frames()
	_bu_hp_start = player.hp


func _bu_freeze() -> void:
	if not is_instance_valid(player):
		return
	_bu_sv_auto = player.autopilot
	_bu_sv_hp = player.hp
	_bu_sv_mh = player.max_hp
	_bu_sv_sh = player.shield_charges
	player.autopilot = false
	player.set_physics_process(false)


func _bu_thaw() -> void:
	if not is_instance_valid(player):
		return
	player.autopilot = _bu_sv_auto
	player.set_physics_process(true)


## 安全格数（主窗照准的操作化定义）：地板层有格・atlas∈TILE_FLOORS∪{HAZARD_COORD, CABLE_COORD}・∉`_break_haz`。
## VOID／WALL／TRIM 无地板或只是预告记号⇒不算；装饰 HAZARD 在名单外⇒算安全（SC6 的那一面）。
func _bu_safe_count() -> int:
	var n := 0
	for y in ARENA_H:
		for x in ARENA_W:
			var c := Vector2i(x, y)
			if _floor_layer.get_cell_source_id(c) < 0:
				continue
			var a := _floor_layer.get_cell_atlas_coords(c)
			if not ((Assets.TILE_FLOORS as Array).has(a) or a == HAZARD_COORD or a == CABLE_COORD):
				continue
			if _break_haz.has(c):
				continue
			n += 1
	return n


func _bu_wall_count() -> int:
	var n := 0
	for y in ARENA_H:
		for x in ARENA_W:
			var c := Vector2i(x, y)
			if _wall_layer.get_cell_source_id(c) < 0:
				continue
			if _wall_layer.get_cell_atlas_coords(c) == WALL_COORD:
				n += 1
	return n


func _bu_find_decor() -> Vector2i:
	for y in ARENA_H:
		for x in ARENA_W:
			var c := Vector2i(x, y)
			if _floor_layer.get_cell_source_id(c) < 0:
				continue
			if _floor_layer.get_cell_atlas_coords(c) == HAZARD_COORD and not _break_haz.has(c):
				return c
	return Vector2i(-9, -9)


func _bu_find_adjacent(p: Vector2i) -> Vector2i:
	for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
		var c: Vector2i = p + d
		if _floor_layer.get_cell_source_id(c) < 0:
			continue
		var a := _floor_layer.get_cell_atlas_coords(c)
		if not ((Assets.TILE_FLOORS as Array).has(a) or a == CABLE_COORD):
			continue
		if not _break_haz.has(c):
			return c
	return Vector2i(-9, -9)


## 双算法互证（主窗那句「可在探针里同位双算法互证」）：在册 :5264 的 `floori(world/TILE)` vs 层自己的 `local_to_map(to_local(...))`
func _bu_cell_two_ways() -> Array:
	var wp := player.global_position
	var a := Vector2i(floori(wp.x / float(TILE)), floori(wp.y / float(TILE)))
	var lp := _floor_layer.to_local(wp)
	var b := _floor_layer.local_to_map(Vector2i(floori(lp.x), floori(lp.y)))
	return [a, b]


## 件队列推进：发一件→等三拍走完→返回 1 让调用方做「残留后回读」。
## 返回 0＝本拍无事・1＝可回读・2＝闸拒或落空（`_arena_ev` 仍空⇒没件在走）。
## 焦点＝`_arena_center()`（与真挂点 boss.gd:661 递交的 Boss `global_position` 同族・且确定⇒同 seed 同格集）。
func _bu_stage(ids: Array) -> int:
	if _bu_qi >= ids.size():
		return 0
	if _bu_inflight:
		return 0 if not _arena_ev.is_empty() else 1
	var id := String(ids[_bu_qi])
	var parts := id.split("|")
	_bu_safe0 = _bu_safe_count()
	_bu_wall0 = _bu_wall_count()
	arena_event(String(parts[0]), int(parts[1]), _arena_center())
	_bu_id = id
	if _arena_ev.is_empty():
		_bu_layer = "-"
		_bu_grab_n = 0
		_bu_before = []
		return 2
	_bu_layer = String(_arena_ev["layer"])
	_bu_grab_n = (_arena_ev["cells"] as Array).size()
	_bu_before = _arena_ev["before"] as Array
	_bu_inflight = true
	return 0


## 残留后回读：Δ安全格数（SC1・地板层独立点数）／Δ可走格数（SC2・墙层独立点数）＋该件「改前真墙」复算。
## 「改前真墙」＝:5387-5388 生产侧 `可走变化=` 的同源复算（`before` 快照里 atlas==WALL 的枚数）。
func _bu_readback() -> void:
	_bu_safe1 = _bu_safe_count()
	_bu_wall1 = _bu_wall_count()
	_bu_dsafe = _bu_safe0 - _bu_safe1
	_bu_dwall = _bu_wall0 - _bu_wall1
	_bu_opened = 0
	for i in _bu_before.size():
		if _arena_state_at(_bu_before, i) == WALL_COORD:
			_bu_opened += 1


# ---- 态 0：入口（进 Boss 房＋双算法互证＋冻结玩家＋抬血）----
## ⚠ 进 Boss 房走 `_smoke_room_coord("boss")`＋`_enter_room`（轻路：⛔ 重生成地牢・⛔ 改层号・⛔ 清灾祸）。
## 1–3 层 `Data.theme_for_floor` 返回空⇒`_theme_rule==""`⇒主题 DoT 不结算⇒SC3–SC6 量到的是**纯破坏伤**、
## 且 `_break_theme_frame` 恒 -99999⇒裁 E 不会在这些 SC 上误suppress。
func _bu_s0() -> void:
	if _bu_sf > 1:
		return
	var tw := _bu_cell_two_ways()
	_bu_mapok = (tw[0] == tw[1])
	print("[SMOKE-BREAK-USE] 入口 物理拍=%d floor=%d 主题='%s' 名单=%d 双算法互证 floori=%s local_to_map=%s 等=%s・冻结前 walk_ticks=%d moving_ticks=%d（修②自证＝walk_ticks 须 >=15 才不拆 S43-AUDIO 门）" % [
		Engine.get_physics_frames(), Game.floor_num, _theme_rule, _break_haz.size(), str(tw[0]), str(tw[1]), str(_bu_mapok),
		player._step_walk_ticks, player._step_moving_ticks])
	if OS.get_environment("SMOKE_MAGMA_PROBE") == "" or OS.get_environment("SMOKE_ARENA") == "":
		print("[SMOKE-BREAK-USE] ⚠ 入口即报：SMOKE_ARENA／SMOKE_MAGMA_PROBE 未给⇒SC2 无「改前真墙」基准（before 快照恒空⇒两件全未受核⇒必红）・四拍留痕行不印・SC7 量到 0（如实报・⛔ 自改断言）")
	var bc := _smoke_room_coord("boss")
	if bc == Vector2i(999, 999):
		print("[SMOKE-BREAK-USE] 🔴 本层无 Boss 房⇒六件全不可触（裁 F：报未受核・⛔ 当绿）")
		_break_use_assert(false, "SC1", "四条 floor 件 降安全格数==发生拍格数", "无 Boss 房⇒件全不可触", "逐件 Δ==格数")
		_break_use_assert(false, "SC2", "两条 wall 件 Δ可走格数==可走变化", "无 Boss 房⇒件全不可触", "逐件 Δ==可走变化")
		_bu_enter(14)
		return
	_enter_room(bc, Vector2i.ZERO)
	print("[SMOKE-BREAK-USE] 入口 已进 Boss 房 coord=%s・层=%s・名单=%d" % [str(bc), _bu_layer_of_room(), _break_haz.size()])
	_bu_freeze()
	player.max_hp = _BU_RAISED
	player.hp = _BU_RAISED
	_bu_enter(1)


func _bu_layer_of_room() -> String:
	var info: Dictionary = dungeon.rooms[dungeon.current]
	return String(info.get("kind", ""))


# ---- 态 1：SC1 四条 floor 件・降安全格数 == 发生拍 格数= ----
func _bu_s1() -> void:
	var st := _bu_stage(_BU_FLOOR_IDS)
	if st == 0:
		return
	if st == 2:
		print("[SMOKE-BREAK-USE] SC1 明细 件=%s 闸拒或落空（⛔ 静默当无事・如实报）" % _bu_id)
		_bu_sc1 += "%s 闸拒/落空 🔴 " % _bu_id
		_bu_qi += 1
	else:
		_bu_readback()
		print("[SMOKE-BREAK-USE] SC1 明细 件=%s 层=%s 降安全格数=%d・发生拍格数=%d・等=%s・前态安全=%d・后态安全=%d・名单=%d" % [
			_bu_id, _bu_layer, _bu_dsafe, _bu_grab_n, str(_bu_dsafe == _bu_grab_n and _bu_grab_n > 0),
			_bu_safe0, _bu_safe1, _break_haz.size()])
		if _bu_dsafe == _bu_grab_n and _bu_grab_n > 0:
			_bu_sc1 += "%s Δ%d==格数%d " % [_bu_id, _bu_dsafe, _bu_grab_n]
		else:
			_bu_sc1 += "%s Δ%d!=格数%d 🔴 " % [_bu_id, _bu_dsafe, _bu_grab_n]
		_bu_qi += 1
		_bu_inflight = false
	if _bu_qi >= _BU_FLOOR_IDS.size():
		_break_use_assert(_bu_sc1.count("🔴") == 0, "SC1", "四条 floor 件 降安全格数==发生拍格数（地板层独立点数）",
			"%s・件数=%d" % [_bu_sc1.strip_edges(), _BU_FLOOR_IDS.size()], "逐件 Δ==格数・且格数>0")
		_bu_enter(2)


# ---- 态 2：SC2 两条 wall 件・Δ可走格数 == 残留拍 可走变化=・且方向为正 ----
## 裁 F：`pierce` 的格集可能整落门口豁口（`_arena_center()` 焦点⇒最近边＝南边 x∈[21,23]＝南门豁口区・`dungeon.gd:63` 的 Boss 房
## 若有南邻则 `_arena_break_cells()` 的豁口分支恰好跳过那三格）⇒ 该件在本房**无墙可开**＝不可触⇒报未受核・⛔ 当红也⛔ 当绿。
## ⚠ 实测更正（legA a2・`logs/SPR51BU__legA_a2.log`）：本房（coord=(2,1)・层=boss）**两件皆可触**＝`prism_warden|1` Δ3==真墙3・
## `third_boss|1` Δ3==真墙3・可触件=2・未受核件=0⇒上面那条推演在本房**没发生**（豁口为何没切到那三格・本窗未坐实⇒只报实测面・
## ⛔ 当已解释报）。未受核分支仍在册（⛔ 删＝拿掉裁 F 的出口）・只是本腿没走到。
## `corner`（third_boss|1）三格恒在角上・永不落豁口区⇒「至少 1 件可触」有底。
func _bu_s2() -> void:
	var st := _bu_stage(_BU_WALL_IDS)
	if st == 0:
		return
	if st == 2:
		print("[SMOKE-BREAK-USE] SC2 明细 件=%s 闸拒或落空（⛔ 静默当无事・如实报）" % _bu_id)
		_bu_sc2 += "%s 闸拒/落空 🔴 " % _bu_id
		_bu_qi += 1
	else:
		_bu_readback()
		if _bu_opened == 0:
			_bu_nunreach += 1
			print("[SMOKE-BREAK-USE] SC2 明细 件=%s Δ可走=%d・%d 格里改前真墙 0 枚⇒本房不可触＝未受核（裁 F）" % [
				_bu_id, _bu_dwall, _bu_grab_n])
			_bu_sc2 += "%s 未受核(真墙0/格%d) " % [_bu_id, _bu_grab_n]
		else:
			_bu_nmeas += 1
			var ok := (_bu_dwall == _bu_opened) and (_bu_dwall > 0)
			print("[SMOKE-BREAK-USE] SC2 明细 件=%s Δ可走格数=%d・改前真墙复算=%d・等=%s・前态墙=%d・后态墙=%d" % [
				_bu_id, _bu_dwall, _bu_opened, str(ok), _bu_wall0, _bu_wall1])
			if ok:
				_bu_sc2 += "%s Δ%d==真墙%d " % [_bu_id, _bu_dwall, _bu_opened]
			else:
				_bu_sc2 += "%s Δ%d!=真墙%d 🔴 " % [_bu_id, _bu_dwall, _bu_opened]
		_bu_qi += 1
		_bu_inflight = false
	if _bu_qi >= _BU_WALL_IDS.size():
		_break_use_assert(_bu_sc2.count("🔴") == 0 and _bu_nmeas > 0, "SC2",
			"两条 wall 件 Δ可走格数==残留拍可走变化・方向为正（不可触件按裁 F 报未受核）",
			"%s・可触件=%d・未受核件=%d" % [_bu_sc2.strip_edges(), _bu_nmeas, _bu_nunreach],
			"逐件 Δ==可走变化 且 Δ>0・至少 1 件可触")
		_bu_enter(3)


# ---- 态 3：SC3 起（站产物格＋抬血已就位＋开 3.0 仿真秒窗）----
func _bu_s3() -> void:
	if _bu_sf > 1:
		return
	if _break_haz.is_empty():
		print("[SMOKE-BREAK-USE] SC3 🔴 名单空⇒无处可站（前序件未产出 HAZARD）")
		_break_use_assert(false, "SC3", "站产物格 3.0仿真秒 掉血∈[4,7]", "名单=0", "名单>0・掉血∈[4,7]")
		_bu_enter(12)
		return
	_bu_cell = _break_haz[_break_haz.size() - 1]
	player.hp = _BU_RAISED
	_bu_begin_stand(_bu_cell)
	_bu_enter(4)


# ---- 态 4：SC3 窗满 ⇒ 断言（掉血∈[4,7]・主窗裁定带）＋起 SC5a 续站 ----
func _bu_s4() -> void:
	if not _bu_stand():
		return
	var drop := int(round(_bu_hp_start - player.hp))
	var ok := drop >= _BU_LO and drop <= _BU_HI
	print("[SMOKE-BREAK-USE] SC3 明细 站产物格=%s・窗=%.3f仿真秒=%d拍・掉血=%d・带=[%d,%d]・名单=%d・抬血=%.0f・裁C 名单起拍=%d・窗首拍=%d・首跳距名单起=%d拍（宽限 8 拍⇒两条钟下都不触发＝防御性闸）" % [
		str(_bu_cell), _bu_stand_t, _bu_stand_frames, drop, _BU_LO, _BU_HI, _break_haz.size(), _BU_RAISED,
		_break_t0, _bu_win_f0, _bu_win_f0 - _break_t0])
	_break_use_assert(ok, "SC3", "站产物格 3.0仿真秒 掉血∈[4,7]（旁路每跳 1・抬血 20）",
		"掉血=%d・拍=%d・仿真秒=%.3f・名单=%d・主题='%s'" % [drop, _bu_stand_frames, _bu_stand_t, _break_haz.size(), _theme_rule],
		"掉血∈[4,7]")
	_bu_cont_frames = 0
	_bu_hp_cont0 = player.hp
	_bu_enter(5)


# ---- 态 5：SC5a 续站 60 拍（残留拍之后 `_arena_ev` 已空 :5394・名单仍在⇒须继续掉血）----
func _bu_s5() -> void:
	_bu_cont_frames += 1
	if is_instance_valid(player):
		player.global_position = Vector2((float(_bu_pin.x) + 0.5) * float(TILE), (float(_bu_pin.y) + 0.5) * float(TILE))
	if _bu_cont_frames < _BU_CONT_TICKS:
		return
	var drop := int(round(_bu_hp_cont0 - player.hp))
	_bu_sc5a_ok = (_arena_ev.is_empty()) and (drop >= 1)
	_bu_sc5a = "残留后已空=%s・续站%d拍掉血=%d・名单=%d" % [str(_arena_ev.is_empty()), _BU_CONT_TICKS, drop, _break_haz.size()]
	print("[SMOKE-BREAK-USE] SC5a 明细 %s・玩家仍在产物格=%s" % [_bu_sc5a, str(_break_haz.has(_bu_cell))])
	_bu_enter(6)


# ---- 态 6：SC4 起（移到同层相邻**非产物**格＝空心闸）----
func _bu_s6() -> void:
	if _bu_sf > 1:
		return
	_bu_off = _bu_find_adjacent(_bu_cell)
	if _bu_off == Vector2i(-9, -9):
		print("[SMOKE-BREAK-USE] SC4 🔴 产物格 %s 无安全相邻格" % str(_bu_cell))
		_break_use_assert(false, "SC4", "站同层相邻非产物格 3.0仿真秒 掉血须 0", "相邻格=无", "掉血=0")
		_bu_enter(8)
		return
	player.hp = _BU_RAISED
	_bu_begin_stand(_bu_off)
	_bu_enter(7)


# ---- 态 7：SC4 窗满 ⇒ 断言 ----
func _bu_s7() -> void:
	if not _bu_stand():
		return
	var drop := int(round(_bu_hp_start - player.hp))
	print("[SMOKE-BREAK-USE] SC4 明细 站非产物格=%s・掉血=%d・拍=%d・名单=%d・该格在名单=%s" % [
		str(_bu_off), drop, _bu_stand_frames, _break_haz.size(), str(_break_haz.has(_bu_off))])
	_break_use_assert(drop == 0, "SC4", "站同层相邻非产物格 3.0仿真秒 掉血须 0（空心闸）",
		"掉血=%d・拍=%d・名单=%d" % [drop, _bu_stand_frames, _break_haz.size()], "掉血=0")
	_bu_enter(8)


# ---- 态 8：SC6 起（移到装饰 HAZARD 格＝名单外的 HAZARD・甲案的真判别）----
func _bu_s8() -> void:
	if _bu_sf > 1:
		return
	_bu_decor = _bu_find_decor()
	if _bu_decor == Vector2i(-9, -9):
		print("[SMOKE-BREAK-USE] SC6 🔴 房内无「名单外装饰 HAZARD」格")
		_break_use_assert(false, "SC6", "站装饰 HAZARD 格（名单外）掉血须 0", "装饰格=无", "掉血=0")
		_bu_enter(10)
		return
	player.hp = _BU_RAISED
	_bu_begin_stand(_bu_decor)
	_bu_enter(9)


# ---- 态 9：SC6 窗满 ⇒ 断言（须名单非空⇒证「免疫来自名单判别」而非「房内根本没产物」）----
func _bu_s9() -> void:
	if not _bu_stand():
		return
	var drop := int(round(_bu_hp_start - player.hp))
	print("[SMOKE-BREAK-USE] SC6 明细 装饰格=%s・掉血=%d・拍=%d・名单=%d・该格在名单=%s" % [
		str(_bu_decor), drop, _bu_stand_frames, _break_haz.size(), str(_break_haz.has(_bu_decor))])
	_break_use_assert(drop == 0 and _break_haz.size() > 0, "SC6", "站装饰 HAZARD 格（名单外）掉血须 0＝裁 A 甲案",
		"掉血=%d・拍=%d・名单=%d（须>0⇒非空跑）" % [drop, _bu_stand_frames, _break_haz.size()], "掉血=0 且 名单>0")
	_bu_enter(10)


# ---- 态 10：SC5b 起（重建房⇒:5872 名单清空⇒站原产物格须归零）----
func _bu_s10() -> void:
	if _bu_sf > 1:
		return
	var before_n := _break_haz.size()
	_build_arena(dungeon.current)
	print("[SMOKE-BREAK-USE] SC5b 明细 重建房 coord=%s・名单 %d→%d（清空点 :5872）・玩家回站原产物格=%s（该格现已是重建后的地板）" % [
		str(dungeon.current), before_n, _break_haz.size(), str(_bu_cell)])
	player.hp = _BU_RAISED
	_bu_begin_stand(_bu_cell)
	_bu_enter(11)


# ---- 态 11：SC5b 窗满 ⇒ 断言 SC5（5a 续站继续掉血 ＋ 5b 重建后归零・合一条）----
func _bu_s11() -> void:
	if not _bu_stand():
		return
	var drop := int(round(_bu_hp_start - player.hp))
	var ok := _bu_sc5a_ok and drop == 0
	print("[SMOKE-BREAK-USE] SC5 明细 5a %s・5b 重建后掉血=%d・拍=%d" % [_bu_sc5a, drop, _bu_stand_frames])
	_break_use_assert(ok, "SC5", "残留后名单仍在⇒续站继续掉血・换房重建后⇒掉血归零",
		"%s・重建后掉血=%d" % [_bu_sc5a, drop], "5a 掉血≥1 且 `_arena_ev` 已空・5b 掉血=0")
	_bu_enter(12)


# ---- 态 12：SC7（跳 floor 8⇒magma・直调 HAZARD 件・等残留・站产物格开 3.0 仿真秒窗）----
## 🔴 非正典组面（主窗裁①）：见块头披露①。「裁 E 互斥分支真局跑不到」＝设计事实・⛔ 当正典事实报。
func _bu_s12() -> void:
	if _bu_sf == 1:
		_smoke_controller_jump(8, "boss")
		print("[SMOKE-BREAK-USE] SC7 入口 已跳 floor=8・主题='%s'・Boss房=%s・名单=%d（重建即洗）・🔴 非正典组面：magma×产物真局跑不到（主题代数见块头）" % [
			_theme_rule, _bu_layer_of_room(), _break_haz.size()])
		var hp_parts := _BU_HAZ_ID.split("|")
		arena_event(String(hp_parts[0]), int(hp_parts[1]), _arena_center())
		if _arena_ev.is_empty():
			print("[SMOKE-BREAK-USE] SC7 🔴 件被闸拒或落空⇒未受核")
			_break_use_assert(false, "SC7", "magma×产物 3.0仿真秒 掉血∈[4,7]（裁 E 互斥带）", "件未起", "掉血∈[4,7]")
			_bu_enter(14)
		return
	if not _arena_ev.is_empty():
		return
	if _break_haz.is_empty():
		print("[SMOKE-BREAK-USE] SC7 🔴 残留已落但名单空⇒未受核")
		_break_use_assert(false, "SC7", "magma×产物 3.0仿真秒 掉血∈[4,7]（裁 E 互斥带）", "名单=0", "掉血∈[4,7]")
		_bu_enter(14)
		return
	_bu_cell = _break_haz[_break_haz.size() - 1]
	player.hp = _BU_RAISED
	_bu_begin_stand(_bu_cell)
	_bu_enter(13)


# ---- 态 13：SC7 窗满 ⇒ 断言（互斥带 [4,7]：主题每 0.5 仿真秒结算⇒破坏跳全被裁 E 吞⇒总量＝主题那一份）----
func _bu_s13() -> void:
	if not _bu_stand():
		return
	var drop := int(round(_bu_hp_start - player.hp))
	# 非空跑闸（票面 §七.5「⛔ 把探针写成恒不响的铃」）：magma 窗内一次不结算⇒drop 只能 0⇒红；
	# 但若 magma 不响而破坏跳响，drop≈6 会**假绿**落进 [4,7]⇒「互斥」结论变空⇒本条补上。
	# 手法＝用在册现成戳 `_break_theme_frame`（`_tick_floor_theme` 两臂在结算前打它）证「窗内≥1 次主题结算」；
	# ⛔ 新计时体系／⛔ 新存档字段／⛔ 新数值通道（照主窗裁②）。基准 `_bu_win_f0` 由 `_bu_begin_stand` 每窗刷新。
	var theme_settled := _break_theme_frame > _bu_win_f0
	var ok := drop >= _BU_LO and drop <= _BU_HI and theme_settled
	print("[SMOKE-BREAK-USE] SC7 明细 站产物格=%s・窗=%.3f仿真秒=%d拍・主题='%s'・掉血=%d・带=[%d,%d]（互斥⇒总量只主题那份）・名单=%d・窗内主题结算=%s（戳 %d ＞ 窗首拍 %d）" % [
		str(_bu_cell), _bu_stand_t, _bu_stand_frames, _theme_rule, drop, _BU_LO, _BU_HI, _break_haz.size(),
		str(theme_settled), _break_theme_frame, _bu_win_f0])
	_break_use_assert(ok, "SC7", "magma×产物 站产物格 3.0仿真秒 掉血∈[4,7]（裁 E 互斥带・且窗内主题确有结算＝非空跑）",
		"掉血=%d・拍=%d・主题='%s'・名单=%d・窗内主题结算=%s・🔴 非正典组面" % [drop, _bu_stand_frames, _theme_rule, _break_haz.size(), str(theme_settled)],
		"掉血∈[4,7] 且 窗内≥1 次主题结算")
	_bu_enter(14)


# ---- 态 14：收口（还原 hp／max_hp／shield／autopilot＝照 :3886-3888 形制）＋ done 行 ----
func _bu_s14() -> void:
	if _bu_sf > 1:
		return
	player.hp = _bu_sv_hp
	player.max_hp = _bu_sv_mh
	player.shield_charges = _bu_sv_sh
	_bu_thaw()
	var ok_r: bool = (player.hp == _bu_sv_hp) and (player.max_hp == _bu_sv_mh) and (player.shield_charges == _bu_sv_sh)
	print("[SMOKE-BREAK-USE] restore 抬值=%.0f・还原 hp=%.0f/max_hp=%.0f/shield=%d・autopilot=%s・物理拍进程已还=%s・restore已核=%s" % [
		_BU_RAISED, player.hp, player.max_hp, player.shield_charges, str(player.autopilot),
		str(is_instance_valid(player) and player.is_physics_processing()), str(ok_r)])
	print("[SMOKE-BREAK-USE] done checked=%d declared=%d failed=%d" % [
		_break_use_checked, _BREAK_USE_DECLARED, _break_use_failed])
	_break_use_done = true


## ==================== T026・[SMOKE-CAL-BREAK] 探针族（CB0–CB4／CB6／CB7・票面 §三・实施单 §一／§二・六裁 H1–H6・主窗裁① 后加 CB7）====================
## 开关＝`SMOKE_CAL_BREAK`（⛔ 复用 `SMOKE_BREAK_USE`／`SMOKE_ARENA`・理由在册「一字两用会污染旧腿判据」）
##   ⇒ `_cb_on()` **只**读 `SMOKE_CAL_BREAK` 一枚 ⇒ 旧腿不给它时本族恒 0 行＝零污染（CB5 由**腿侧**坐实・⛔ 入 `_CB_DECLARED`）。
## 计数**独立** `_CB_DECLARED`（⛔ 并入 `_break_use_checked`／`_BREAK_USE_DECLARED := 7`・那会撑爆九段 done）。
## 标号用 **CB**（⛔ 撞 `SC`：`SC1..SC9` 已被 `[SMOKE-SHRINE-CAL]` 与 `[SMOKE-BREAK-USE]` 两族两用＝腿侧解析会串）。
## 断言器形制照 `_break_use_assert`（checked 递增＋`Dev.check`＋`#%02d … ok=%s` 行）。
## 灾祸置入＝窗内**直调** `_calamity = id`＋`_apply_calamity()`（形制照 `_smoke_cal_theme_probe` 的 `save_*`／`_clear_calamity_effects()`／`_calamity = ""` 清单）
##   ＋出口逐项还原；🔴 ⛔ 拿 `SMOKE_CALAMITY=1` 当两腿对照＝`_roll_calamity` rng 消耗**不对称**⇒下游地牢重排⇒E1 必漂＝假差异淹没真差异。
## 600 拍推迟闸＝照 `_tick_break_use_probe` 形制继承（S43-AUDIO 教训・⛔ 拆别人的门）⇒ CB6 量它。
## ⛔ 新 rng：`_apply_calamity()`／`arena_event()` 现读＝**各自零抽取**（前者 `frenzy` 臂只读 `Data.theme_for_floor`＋写字段＋⛔ 发信号・后者只走纯函数＋`set_cell`）。
## 🔴 裁① 更正（本窗自曝・⛔ 藏）：上面那句「各自零抽取」**⛔ 推得出**「跨 s0→s5 全程 `Game.rng.state` 不变」——
##   因本探针是**跨帧状态机**（s0@拍600→s5・其间 ~680 物理拍活体仿真一直在跑）⇒ 票面点名的 SC8 形制是**单帧同步**
##   （save→紧嵌套纯函数→assert・之间无活体帧）⇒ 前提不同。在册的**多帧**形制（C1 BU restore :6141）本来也只断 hp／max_hp／shield・⛔ 断 rng。
##   ⇒ 「改点路径零 rng」改由 **CB7 单帧同步窗**主张（`_apply_calamity()`／`arena_event` 前后各取一次 `state`・之间无活体帧）；
##   ⇒ **CB4 只断 `rng.seed`＋灾祸＋倍率＋主题规则**・跨帧 `rng.state` 漂移**照实披露、⛔ 当断言**（裁① 明判不成立）。
## ⛔ 新存档字段：`_break_cal` 纯运行期内存・寿命与 `_break_haz` 同。⛔ 新计时体系：拍＝`Engine.get_physics_frames()`。
## 🔴 射程如实披露两条（⛔ 当正典事实报・⛔ 藏在脚注里）：
##   ① **只量 2 件**（`pyrothalassian|1` 表值 pre=4・`pyrothalassian|2` 表值 pre=6・现读 ARENA_BREAKS 区）
##      ⇒ H2「4→2・6→4」两档各一件；其余四件不量（⛔ 拿 2 件的账冒充 6 件）。⛔ 改盘面／⛔ 改伤害 ⇒ 六件的 `cells`／伤害语义未受本票核。
##   ② `Game.calamity_floors` **本探针不动**：登记点在 `_roll_calamity`（🔴 实施单 §四 禁项「⛔ 改 `_ROLL`/`_roll_calamity` 面」）
##      ⇒ 票面 §三 明令的「直调 `_calamity=id`＋`_apply_calamity()`」置入形制**按设计不登记** `calamity_floors`
##      ⇒ CB3 点名的「`calamity_floors` 真变」在该形制下**不可得**（⛔ 拿假登记冒充・⛔ 拿它当通过）
##      ⇒ CB3 改断「`_calamity`／`_break_cal`／`Game.calamity_speed_mult` 三项真变」＋`calamity_floors` **只如实报未变＋成因**（候裁）。
## ⚠ 与 `[SMOKE-BREAK-USE]` 族**⛔ 同腿**：两族都发件・`arena_event` 的 `_arena_ev.is_empty()` 闸＝「⛔ 叠拍」⇒ 同腿会互塞成假红。
const _CB_DECLARED := 7   # 裁① 后＝CB0／CB1／CB2／CB3／CB4／CB6／CB7 七枚（CB5＝腿侧零污染・⛔ 入计数）
const _CB_CAL := "frenzy"
const _CB_IDS := ["pyrothalassian|1", "pyrothalassian|2"]
const _CB_DEFER := 600

var _cb_checked := 0
var _cb_failed := 0
var _cb_done := false
var _cb_gate := -1
var _cb_state := 0
var _cb_qi := 0
var _cb_left := 0
var _cb_rng0 := 0
var _cb_rngseed0 := 0
var _cb_spd0 := 1.0
var _cb_cfloors0 := 0
var _cb_rule0 := ""
var _cb_id := ""
var _cb_pe: Array[int] = []
var _cb_pf: Array[int] = []
var _cb_ne: Array[int] = []
var _cb_nf: Array[int] = []
var _cb_hg: Array[int] = []
var _cb_rd: Array[int] = []
var _cb_ok3: Array[bool] = []
var _cb_haz0 := 0
var _cb_rd0 := 0
var _cb_froze := false
var _cb_spd_f := 1.0
var _cb_cfloors_f := 0
var _cb_rule_f := ""
var _cb_drop := 0
var _cb_hp0 := 0
## 裁① CB7 用：单帧同步零 rng 窗的逐窗留痕＋其中漂移窗枚数（⛔ 跨帧窗不入此列＝CB4 只披露）
var _cb_zr: Array[String] = []
var _cb_zr_nz := 0


func _cb_on() -> bool:
	return OS.get_environment("SMOKE_CAL_BREAK") != ""


func _cb_assert(ok: bool, nn: String, what: String, measured, expect) -> void:
	_cb_checked += 1
	if not ok:
		_cb_failed += 1
	Dev.check(ok, "cal_break", "%s %s | measured=%s expect=%s" % [nn, what, str(measured), str(expect)])
	print("[SMOKE-CAL-BREAK] #%02d %s %s measured=%s expect=%s ok=%s" % [
		_cb_checked, nn, what, str(measured), str(expect), str(ok)])


## 裁① 形制＝**SC8 的真射程**：单帧同步零 rng 窗。取前数→被测调用→取后数 全在同一函数体内⇒之间**无活体帧**
##   ⇒「零抽取」在此可断（跨帧窗不可断＝CB4 只披露不断言）。本函数自身零抽取（只读两枚 `.state`）。
func _cb_zr_note(jid: String, what: String, z0: int, z1: int) -> void:
	if z0 != z1:
		_cb_zr_nz += 1
	_cb_zr.append("%s・%s・rng.state %d→%d%s" % [jid, what, z0, z1, "" if z0 == z1 else " 🔴漂移"])


func _tick_cal_break_probe(delta: float) -> void:
	if _cb_done or not _smoke:
		return
	if _cb_gate < 0:
		_cb_gate = 1 if _cb_on() else 0
	if _cb_gate == 0:
		return
	if not is_instance_valid(player) or dungeon == null or _floor_layer == null or _wall_layer == null:
		return
	if Engine.get_physics_frames() < _CB_DEFER:
		return
	match _cb_state:
		0: _cb_s0()
		1: _cb_s1()
		2: _cb_s2()
		3: _cb_s3()
		_: _cb_s5()


func _cb_enter(n: int) -> void:
	_cb_state = n


## 置入／撤出灾祸档（形制照 `_smoke_cal_theme_probe`：先清档、再 `_calamity=id`＋`_apply_calamity()`）
## 裁①：`_apply_calamity()` 的调用**包进单帧同步零 rng 窗**（前后各取一次 `rng.state`・之间无活体帧）⇒ CB7 量它。
func _cb_set_cal(cal: String) -> void:
	if _calamity != "":
		_clear_calamity_effects()
		_calamity = ""
	if cal != "":
		_calamity = cal
		var z0 := int(Game.rng.state)
		_apply_calamity()
		_cb_zr_note(_cb_id, "_apply_calamity", z0, int(Game.rng.state))


## 纯函数复算（票面 §三 CB2・`_arena_break_cells` 自述「独立只读探针可直接调它复算」・零 rng・⛔ 起第二份尺）
## ⚠ 如实报其强度：`arena_event` 用的就是这同一枚函数⇒本复算证的是「生产路走纯函数＋同焦点同格集（确定性）」・
## ⛔ 证「几何正确」（那要另起一把尺＝票面明禁）。0＝逐格等・-1＝不等（枚数或任一格不同）。
func _cb_recompute_diff() -> int:
	var e: Dictionary = ARENA_BREAKS[_cb_id]
	var again: Array = _arena_break_cells(String(e["shape"]), int(e["span"]), Vector2i(_arena_ev["focus"]), String(e["layer"]) == "wall")
	var live: Array = _arena_ev["cells"] as Array
	if again.size() != live.size():
		return -1
	for i in live.size():
		if Vector2i(again[i]) != Vector2i(live[i]):
			return -1
	return 0


# ---- 态 0：入口（快照＋CB6 推迟闸自证＋冻结＋进 Boss 房）----
func _cb_s0() -> void:
	_cb_pe.clear()
	_cb_pf.clear()
	_cb_ne.clear()
	_cb_nf.clear()
	_cb_hg.clear()
	_cb_rd.clear()
	_cb_ok3.clear()
	_cb_assert(Engine.get_physics_frames() >= _CB_DEFER, "CB6", "继承 600 拍推迟闸（S43-AUDIO 教训・⛔ 拆别人的门）",
		"入口物理拍=%d" % Engine.get_physics_frames(), ">=%d" % _CB_DEFER)
	var bc := _smoke_room_coord("boss")
	if bc == Vector2i(999, 999):
		print("[SMOKE-CAL-BREAK] 🔴 本层无 Boss 房⇒两件全不可触（照 C1 形制＝报未受核・⛔ 当绿）")
		for nn in ["CB0", "CB1", "CB2", "CB3", "CB4", "CB7"]:
			_cb_assert(false, nn, "本层无 Boss 房⇒件全不可触（未受核）", "不可触", "可触")
		# 🔴 就地收口・⛔ 再走 s5（本窗实现裁① 时自查出的两处潜在缺陷・⛔ 藏・⛔ 当未发生）：
		#   ① s5 会**二断** CB4／CB7⇒`checked` 超 `declared`；② s5 的 `player.hp = _cb_hp0` 在本路**未快照**（`_cb_hp0` 仍是 0）⇒会把血清零。
		_cb_done = true
		return
	_enter_room(bc, Vector2i.ZERO)
	_bu_freeze()   # 复用 C1 冻结件（⛔ 起第二份冻结机制・⛔ 让物理推挤把「站桩」变成「走位」⇒ 换房即 `_build_arena` 洗账）
	_cb_froze = true
	# 🔴 快照一律取在 `_enter_room` **之后**：`_build_arena` 的装饰撒点 consumes `Game.rng`（在册 `leg_breakuse.sh` 头注同因）
	#   ⇒ 取在进房前会让 `_cb_rng0` 成陈旧基线⇒CB4 必红＝假红（本窗自曝并就地改正・⛔ 起腿后才知）。
	_cb_rng0 = int(Game.rng.state)
	_cb_rngseed0 = int(Game.rng.seed)
	_cb_spd0 = Game.calamity_speed_mult
	_cb_cfloors0 = Game.calamity_floors.size()
	_cb_rule0 = _calamity_theme_rule
	_cb_hp0 = player.hp
	_cb_haz0 = _break_haz.size()
	print("[SMOKE-CAL-BREAK] 入口 物理拍=%d floor=%d 主题='%s' Boss房=%s 名单=%d 灾祸='%s' rng.state=%d rng.seed=%d 倍率=%.3f calamity_floors=%d 主题规则='%s'" % [
		Engine.get_physics_frames(), Game.floor_num, _theme_rule, str(bc), _cb_haz0, _calamity,
		_cb_rng0, _cb_rngseed0, _cb_spd0, _cb_cfloors0, _cb_rule0])
	_cb_enter(1)


# ---- 态 1：置**空**灾祸档（H5＝C1 腿原态）＋直调 `arena_event` ⇒ 录第一态 ----
func _cb_s1() -> void:
	if _cb_qi >= _CB_IDS.size():
		_cb_enter(5)
		return
	_cb_id = String(_CB_IDS[_cb_qi])
	var parts := _cb_id.split("|")
	_cb_set_cal("")
	_cb_haz0 = _break_haz.size()
	var z0 := int(Game.rng.state)
	arena_event(String(parts[0]), int(parts[1]), _arena_center())
	_cb_zr_note(_cb_id, "arena_event(空态)", z0, int(Game.rng.state))
	if _arena_ev.is_empty():
		print("[SMOKE-CAL-BREAK] 🔴 落空 件=%s 空灾祸态（`arena_event` 闸未过）⇒ 如实报・⛔ 当绿" % _cb_id)
		_cb_assert(false, "CB1", "覆盖（格数枚>0）", "件=%s 落空⇒格数=0" % _cb_id, ">0")
		_cb_enter(5)
		return
	_cb_ne.append((_arena_ev["cells"] as Array).size())
	_cb_pe.append(int(_arena_ev["pre"]))
	var rd0 := _cb_recompute_diff()
	_cb_rd0 = rd0
	_cb_rd.append(rd0)
	print("[SMOKE-CAL-BREAK] 空态 件=%s 层='%s' 前摇=%d 格数=%d 复算差=%d 名单起=%d 快照灾祸='%s' 快照拍=%d" % [
		_cb_id, String(_arena_ev["layer"]), int(_arena_ev["pre"]), (_arena_ev["cells"] as Array).size(), rd0,
		_cb_haz0, _break_cal, int(_arena_ev["t0"])])
	_cb_left = int(_arena_ev["pre"]) + int(_arena_ev["post"]) + 8
	_cb_enter(2)


# ---- 态 2：走完三拍（固定倒数＝⛔ 轮询 `_arena_ev`・⛔ 新定时器）⇒ 转狂乱态发第二件 ----
func _cb_s2() -> void:
	_cb_left -= 1
	if _cb_left > 0:
		return
	_cb_set_cal(_CB_CAL)
	var parts := _cb_id.split("|")
	var z0 := int(Game.rng.state)
	arena_event(String(parts[0]), int(parts[1]), _arena_center())
	_cb_zr_note(_cb_id, "arena_event(狂乱态)", z0, int(Game.rng.state))
	if _arena_ev.is_empty():
		print("[SMOKE-CAL-BREAK] 🔴 落空 件=%s 狂乱态（`arena_event` 闸未过）⇒ 如实报・⛔ 当绿" % _cb_id)
		_cb_assert(false, "CB1", "覆盖（格数枚>0）", "件=%s 狂乱态落空⇒格数=0" % _cb_id, ">0")
		_cb_enter(5)
		return
	_cb_nf.append((_arena_ev["cells"] as Array).size())
	_cb_pf.append(int(_arena_ev["pre"]))
	_cb_spd_f = Game.calamity_speed_mult
	_cb_cfloors_f = Game.calamity_floors.size()
	_cb_rule_f = _calamity_theme_rule
	var rd1 := _cb_recompute_diff()
	print("[SMOKE-CAL-BREAK] 狂乱态 件=%s 层='%s' 前摇=%d 格数=%d 复算差=%d 名单起=%d 灾祸='%s' 快照灾祸='%s' 倍率=%.3f 主题规则='%s' calamity_floors=%d" % [
		_cb_id, String(_arena_ev["layer"]), int(_arena_ev["pre"]), (_arena_ev["cells"] as Array).size(), rd1,
		_cb_haz0, _calamity, _break_cal, _cb_spd_f, _cb_rule_f, _cb_cfloors_f])
	_cb_ok3.append((_calamity == _CB_CAL) and (_break_cal == _CB_CAL))
	_cb_rd[_cb_qi] = -1 if (rd1 < 0 or _cb_rd0 < 0) else 0
	_cb_left = int(_arena_ev["pre"]) + int(_arena_ev["post"]) + 8
	_cb_enter(3)


# ---- 态 3：走完第二件三拍 ⇒ 攒够两件后断 CB0／CB1／CB2／CB3 ----
func _cb_s3() -> void:
	_cb_left -= 1
	if _cb_left > 0:
		return
	_cb_hg.append(_break_haz.size() - _cb_haz0)
	_cb_qi += 1
	if _cb_qi < _CB_IDS.size():
		_cb_enter(1)
		return
	# CB0＝票面「今日基线必红」判据：两态 `pre` 不相等。修后应绿（差=2）；修前恒 0⇒必红（反事实见交付件・⛔ 当实测报）
	var d0: Array[String] = []
	for i in _cb_pe.size():
		d0.append("%s:%d→%d" % [String(_CB_IDS[i]), _cb_pe[i], _cb_pf[i]])
	_cb_assert(_cb_pe.size() == _CB_IDS.size() and _cb_pf.size() == _CB_IDS.size() and _cb_pe != _cb_pf,
		"CB0", "同一件在灾祸有／无两态下 pre 不相等（今日基线必红判据）", ",".join(d0), "两态不等")
	# CB1＝覆盖：格数枚>0（两态各一枚・⛔ 拿 1 件的账冒充 2 件）
	_cb_assert(_cb_ne.size() == _CB_IDS.size() and _cb_nf.size() == _CB_IDS.size()
		and not _cb_ne.has(0) and not _cb_nf.has(0),
		"CB1", "覆盖（格数枚>0・两态各一件）", "空态=%s・狂乱态=%s" % [str(_cb_ne), str(_cb_nf)], "皆>0")
	# CB2＝纯函数复算逐格等（⚠ 强度自陈见 `_cb_recompute_diff` 头注）
	_cb_assert(_cb_rd.size() == _CB_IDS.size() and not _cb_rd.has(-1),
		"CB2", "纯函数复算 `_arena_break_cells` 逐格等（两态各一件）", str(_cb_rd), "皆 0")
	# CB3＝置入自证（🔴 射程收窄两条已在块头披露・⛔ 拿 `calamity_floors` 冒充）
	var ok3_all := true
	for i in _cb_ok3.size():
		if not _cb_ok3[i]:
			ok3_all = false
	_cb_assert(_cb_ok3.size() == _CB_IDS.size() and ok3_all and _cb_spd_f != _cb_spd0,
		"CB3", "置入自证（`_calamity`／`_break_cal` 真变＋倍率真变）",
		"ok3=%s・倍率 %.3f→%.3f・calamity_floors %d→%d（🔴 按设计不变＝`_roll_calamity` 才是登记点・禁项面）" % [
			str(_cb_ok3), _cb_spd0, _cb_spd_f, _cb_cfloors0, _cb_cfloors_f],
		"三项真变")
	print("[SMOKE-CAL-BREAK] 情报 名单增量=%s・主题规则 '%s'→'%s'・`Game.calamity_floors` 现读 %d→%d（🔴 未变＝成因见块头披露②・候裁）" % [
		str(_cb_hg), _cb_rule0, _cb_rule_f, _cb_cfloors0, _cb_cfloors_f])
	_cb_enter(5)


# ---- 态 5：出口逐项还原＋CB4＋done 行 ----
func _cb_s5() -> void:
	_cb_set_cal("")   # 清档（`_clear_calamity_effects()`＋`_calamity=""`＝形制照 `_smoke_cal_theme_probe` 出口）
	_cb_drop = _cb_hp0 - player.hp
	player.hp = _cb_hp0
	if _cb_froze:
		_bu_thaw()   # ⚠ 只在真冻过时解冻（s0 无 Boss 房路未冻⇒`_bu_sv_*` 是陈旧值・解冻会把 autopilot 写成假值）
		_cb_froze = false
	# 裁①：CB4 **去掉** `rng.state` 一枚（跨 ~680 拍活体窗上该主张不成立）⇒ 只断 `rng.seed`＋灾祸档＋倍率＋主题规则
	#   ＝与在册**多帧**形制（C1 BU restore :6141・只断 hp／max_hp／shield）同射程。跨帧 `rng.state` 漂移**照实披露、⛔ 当断言**。
	var ok_r: bool = (Game.rng.seed == _cb_rngseed0) \
		and (_calamity == "") and is_equal_approx(Game.calamity_speed_mult, _cb_spd0) \
		and (_calamity_theme_rule == _cb_rule0)
	_cb_assert(ok_r, "CB4", "出口还原（`rng.seed`＋灾祸档＋倍率＋主题规则・射程照 C1 BU restore :6141）",
		"rng.seed %d→%d・灾祸='%s'・倍率 %.3f→%.3f・主题规则 '%s'→'%s'・🔴 跨帧 rng.state %d→%d（裁① 明判不成立＝~680 拍活体仿真・只披露⛔断言）" % [
			_cb_rngseed0, int(Game.rng.seed), _calamity,
			_cb_spd0, Game.calamity_speed_mult, _cb_rule0, _calamity_theme_rule,
			_cb_rng0, int(Game.rng.state)],
		"四项逐项还原・跨帧 rng.state ⛔ 不断言")
	# CB7＝票面 SC8 的**真射程**（裁①）：改点路径**单帧同步**零 rng＝每件的 `_apply_calamity()` 与两态 `arena_event()`
	#   前后各取一次 `rng.state`・之间**无活体帧**⇒「零抽取」在此可证。⛔ 跨帧窗另论（CB4 只披露）。
	_cb_assert(_cb_zr.size() == 6 and _cb_zr_nz == 0, "CB7",
		"改点路径零 rng（单帧同步窗・SC8 真射程・裁①）",
		"窗枚=%d・漂移窗枚=%d・逐窗=%s" % [_cb_zr.size(), _cb_zr_nz, str(_cb_zr)],
		"窗枚=6（2件×3窗＝`_apply_calamity` 1＋`arena_event` 2）・漂移=0")
	print("[SMOKE-CAL-BREAK] restore 名单还=%d・掉血=%d・hp 还原=%d・灾祸='%s'・快照灾祸还='%s'・倍率还原=%.3f・物理拍进程已还=%s・restore已核=%s" % [
		_break_haz.size(), _cb_drop, player.hp, _calamity, _break_cal, Game.calamity_speed_mult,
		str(is_instance_valid(player) and player.is_physics_processing()), str(ok_r)])
	print("[SMOKE-CAL-BREAK] done checked=%d declared=%d failed=%d" % [
		_cb_checked, _CB_DECLARED, _cb_failed])
	_cb_done = true
	# 出口洗账：`_break_cal` 与 `_break_haz` 同寿命⇒本探针留下的快照在此洗（⛔ 跨族带档）
	_break_cal = ""


# ---------------- 竞技场/装饰 ----------------

func _build_arena(coord: Vector2i) -> void:
	# 每个房间重建瓦片层（含门口豁口）；旧门/装饰一并清掉
	_arena_ev = {}   # SPR50 §H513 裁二＝房内残留・重建即洗（⛔ 跨房记账・⛔ 未收的三拍打进新房的层）
	_break_haz.clear()   # SPR51 C1 裁 G：名单与 `_arena_ev` 同寿命 ⇒ 换房重建即归零（SC5 后半的清空点）
	_break_cal = ""   # T026・钩一：灾祸档快照与 `_break_haz`／`_arena_ev` 同寿命 ⇒ 换房重建即洗（⛔ 跨房带档・⛔ 落存档）
	_break_t = 0.0
	_break_t0 = -1
	for d in _doors:
		if is_instance_valid(d):
			d.queue_free()
	_doors = []
	for n in _room_nodes:
		if is_instance_valid(n):
			n.queue_free()
	_room_nodes = []
	if _floor_layer:
		_floor_layer.queue_free()
	if _wall_layer:
		_wall_layer.queue_free()

	var ts := TileSet.new()
	ts.tile_size = Vector2i(TILE, TILE)
	ts.add_physics_layer(0)
	ts.set_physics_layer_collision_layer(0, 1)
	ts.set_physics_layer_collision_mask(0, 0)
	var src := TileSetAtlasSource.new()
	src.texture = Assets.T_TILES
	src.texture_region_size = Vector2i(TILE, TILE)
	var used: Array[Vector2i] = []
	for c in Assets.TILE_FLOORS:
		used.append(c)
	for c in [HAZARD_COORD, CABLE_COORD, Assets.TILE_TRIM, WALL_COORD, VOID_COORD]:
		used.append(c)
	for c in used:
		src.create_tile(c)
	ts.add_source(src, 0)
	var td := src.get_tile_data(WALL_COORD, 0)
	td.add_collision_polygon(0)
	td.set_collision_polygon_points(0, 0, PackedVector2Array([
		Vector2(-8, -8), Vector2(8, -8), Vector2(8, 8), Vector2(-8, 8)]))

	_floor_layer = TileMapLayer.new()
	_floor_layer.tile_set = ts
	_floor_layer.z_index = -10  # entities 容器先于本层创建，必须压到最底
	_wall_layer = TileMapLayer.new()
	_wall_layer.tile_set = ts
	_wall_layer.z_index = -9
	add_child(_floor_layer)
	add_child(_wall_layer)
	# 旧档（SPR50 §H500 裁甲①・k=0.55＝只补 alpha・⛔ 动色值・§H498 停报 b9b33c8d／裁甲②＝墙层不透明当边框
	# ＋SPR101 票4 P2 darkened 0.3 档位沿革）已由 S105 票2 覆盖：作者明确要求场景与背景融洽⇒floor alpha 恒 1.0、
	# 墙档 0.3→0.38；地砖格坐标与 Game.rng 抽数不变（下面 roll/_pick_floor 段逐字未动）。
	_floor_layer.modulate = _floor_modulate_now()
	_wall_layer.modulate = _wall_modulate_now()

	# 门位：朝向相邻房间的墙中央开 3 格豁口
	var gaps := {}
	var mid_w := ARENA_W / 2
	var mid_h := ARENA_H / 2
	for d in Dungeon.DIRS:
		if dungeon.has_room(coord + d):
			gaps[d] = true

	# ── SPR105 票2 §三B：门洞门槛垫（独立固定容器・只清 children 重填・不进 _room_nodes／entities／_floor_layer）──
	# 地垫＝新瓦片 (0,0) 无缝砖 16×16・centered=false 对齐格左顶点 (cell*TILE)・modulate 走 _floor_modulate_now()
	if _arena_trim_layer == null:
		_arena_trim_layer = Node2D.new()
		_arena_trim_layer.z_index = -9	# 与墙同层但豁口格无墙格（if skip: continue）＝高于地板 -10・低于实体 0
		add_child(_arena_trim_layer)
	else:
		for c0 in _arena_trim_layer.get_children():
			c0.queue_free()
	# 场外压暗收边（静态图・生成一次跨房复用・中心 704×448 严格 alpha=0＝不遮场内任何像素）
	if _offmap_veil_layer == null:
		_offmap_veil_layer = Node2D.new()
		_offmap_veil_layer.z_index = -10	# _bg_layer(-11) 之上（-12 处遮罩压不暗 bg＝层级坑・令面已核）
		add_child(_offmap_veil_layer)
		var veil := Sprite2D.new()
		veil.centered = true
		veil.texture = _offmap_veil_texture()
		veil.position = _arena_center()
		_offmap_veil_layer.add_child(veil)
	var trim_tex: Texture2D = Assets.at(Assets.T_TILES, Rect2(0, 0, 16, 16))
	var trim_mod := _floor_modulate_now()
	for dg: Vector2i in gaps:
		if dg == Vector2i(0, -1):
			for gx in range(mid_w - 1, mid_w + 2):
				_add_trim_mat(trim_tex, trim_mod, Vector2i(gx, 0))
		elif dg == Vector2i(0, 1):
			for gx in range(mid_w - 1, mid_w + 2):
				_add_trim_mat(trim_tex, trim_mod, Vector2i(gx, ARENA_H - 1))
		elif dg == Vector2i(-1, 0):
			for gy in range(mid_h - 1, mid_h + 2):
				_add_trim_mat(trim_tex, trim_mod, Vector2i(0, gy))
		elif dg == Vector2i(1, 0):
			for gy in range(mid_h - 1, mid_h + 2):
				_add_trim_mat(trim_tex, trim_mod, Vector2i(ARENA_W - 1, gy))

	for y in ARENA_H:
		for x in ARENA_W:
			var cell := Vector2i(x, y)
			var border := x == 0 or y == 0 or x == ARENA_W - 1 or y == ARENA_H - 1
			if border:
				var skip := false
				if gaps.has(Vector2i(0, -1)) and y == 0 and x >= mid_w - 1 and x <= mid_w + 1:
					skip = true
				if gaps.has(Vector2i(0, 1)) and y == ARENA_H - 1 and x >= mid_w - 1 and x <= mid_w + 1:
					skip = true
				if gaps.has(Vector2i(-1, 0)) and x == 0 and y >= mid_h - 1 and y <= mid_h + 1:
					skip = true
				if gaps.has(Vector2i(1, 0)) and x == ARENA_W - 1 and y >= mid_h - 1 and y <= mid_h + 1:
					skip = true
				if skip:
					continue
				_wall_layer.set_cell(cell, 0, WALL_COORD)
				continue
			var roll := Game.rng.randf()
			if roll < 0.02:
				_floor_layer.set_cell(cell, 0, HAZARD_COORD)
			elif roll < 0.04:
				_floor_layer.set_cell(cell, 0, CABLE_COORD)
			else:
				_floor_layer.set_cell(cell, 0, _pick_floor())

	# 门节点（秘密房未揭示时改成裂纹墙）
	var door_defs := [
		[Vector2i(0, -1), Vector2(mid_w * TILE + 8, 12)],
		[Vector2i(0, 1), Vector2(mid_w * TILE + 8, ARENA_H * TILE - 12)],
		[Vector2i(-1, 0), Vector2(12, mid_h * TILE + 8)],
		[Vector2i(1, 0), Vector2(ARENA_W * TILE - 12, mid_h * TILE + 8)],
	]
	var secret_dirs := {}
	for d in Dungeon.DIRS:
		var nc: Vector2i = coord + d
		if dungeon.has_room(nc):
			var ni: Dictionary = dungeon.room(nc)
			var nk: String = String(ni.get("kind", ""))
			if (nk == "secret" or nk == "super_secret") and not bool(ni.get("revealed", false)):
				secret_dirs[d] = true
	for dd in door_defs:
		if not gaps.has(dd[0]):
			continue
		if secret_dirs.has(dd[0]):
			var wall := SecretWallScript.new()
			wall.dir = dd[0]
			wall.position = dd[1]
			wall.z_index = 30
			add_child(wall)
			_room_nodes.append(wall)
			continue
		var door := DoorScript.new()
		door.dir = dd[0]
		door.position = dd[1]
		door.z_index = 30
		add_child(door)
		_doors.append(door)
		_room_nodes.append(door)

	# 重建（如炸开秘密墙/超级秘密墙）时：清场状态下门必须解锁，否则玩家被关在房里
	# 坑 6：任何新增的重建路径都必须经过这里，禁止绕过或删除
	if room_state == "cleared":
		for d in _doors:
			d.set_locked(false)
		if _smoke:
			for d in _doors:
				Dev.check(not d.locked, "rg6", "重建后门仍上锁 dir=%s" % d.dir)

	# 战斗房随机机柜 + 障碍物
	var info: Dictionary = dungeon.rooms[coord]
	if info["kind"] in ["combat", "elite", "challenge"]:
		for i in 6:
			var crate := CrateScript.new()
			crate.position = _crate_cell_pos()
			entities.add_child(crate)
		_spawn_props()


## 普通/可互动障碍：石柱挡路、爆炸桶、图腾、尖刺
func _spawn_props() -> void:
	var center := _arena_center()
	# 避开正上/正下门口走廊，免得石柱堵住出门路线（12 点位：基础 8 + 藤蔓层备用 4）
	var spots := [
		Vector2(-170, -80), Vector2(170, 80), Vector2(-120, 96), Vector2(120, -96),
		Vector2(-150, -120), Vector2(150, 120), Vector2(-210, 0), Vector2(210, 0),
		Vector2(-80, -176), Vector2(80, 176), Vector2(-240, -80), Vector2(240, -80),
	]
	spots.shuffle()
	var idx := 0
	# 2 根石柱
	for i in 2:
		_spawn_prop("pillar", center + (spots[idx] as Vector2))
		idx += 1
	# 2 个爆炸桶
	for i in 2:
		_spawn_prop("barrel", center + (spots[idx] as Vector2))
		idx += 1
	# 30% 图腾
	if Game.rng.randf() < 0.3:
		_spawn_prop("totem", center + (spots[idx] as Vector2))
		idx += 1
	# 25% 两处尖刺
	if Game.rng.randf() < 0.25:
		for i in 2:
			_spawn_prop("spike", center + (spots[idx] as Vector2) + Vector2(0, i * 100))
			idx += 1
	# 藤蔓层：3 处藤蔓阻挡（全向阻挡，可打掉）
	if _theme_rule == "vines":
		for i in 3:
			_spawn_prop("vine", center + (spots[idx % spots.size()] as Vector2))
			idx += 1


func _spawn_prop(kind: String, pos: Vector2) -> void:
	if _smoke and OS.get_environment("SMOKE_DUMP") != "":
		print("[SMOKE] prop %s at %s" % [kind, pos.round()])
	var p := PropScript.new()
	p.setup(kind)
	p.position = clamp_to_arena(pos)
	entities.add_child(p)


func _pick_floor() -> Vector2i:
	var total := 0
	for w in Assets.TILE_FLOOR_WEIGHTS:
		total += w
	var r := Game.rng.randi_range(0, total - 1)
	for i in Assets.TILE_FLOORS.size():
		r -= Assets.TILE_FLOOR_WEIGHTS[i]
		if r < 0:
			return Assets.TILE_FLOORS[i]
	return Assets.TILE_FLOORS[0]


func _spawn_decor() -> void:
	# SPR105 票2 判收尾微修②：撤除科幻小屏与闪烁报警灯装饰（纯视觉无碰撞无 rng），保留接口防空引用
	pass


func _crate_cell_pos() -> Vector2:
	var center := _arena_center()
	for i in 20:
		var cell := Vector2i(Game.rng.randi_range(3, ARENA_W - 4), Game.rng.randi_range(3, ARENA_H - 4))
		var pos := Vector2(cell * TILE) + Vector2(8, 8)
		if pos.distance_to(center) > 5 * TILE:
			return pos
	return Vector2(5, 5) * TILE + Vector2(8, 8)


func _build_fx_layers() -> void:
	var fx_layer := CanvasLayer.new()
	fx_layer.layer = 5
	add_child(fx_layer)
	_fx_rect = ColorRect.new()
	_fx_rect.color = Color(0, 0, 0, 0)
	_fx_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fx_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fx_layer.add_child(_fx_rect)

	var fade_layer := CanvasLayer.new()
	fade_layer.layer = 8
	add_child(fade_layer)
	_fade_rect = ColorRect.new()
	_fade_rect.color = Color(0, 0, 0, 0)
	_fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade_layer.add_child(_fade_rect)


func _build_camera() -> void:
	camera = Camera2D.new()
	camera.zoom = Vector2(ZOOM, ZOOM)
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = ARENA_W * TILE
	camera.limit_bottom = ARENA_H * TILE
	camera.position = player.position
	camera.add_child(PCamHost.new())
	add_child(camera)
	camera.make_current()
	_pcam = PCam2D.new()
	_pcam.follow_mode = _pcam.FollowMode.SIMPLE
	_pcam.follow_target = player
	_pcam.follow_damping = false  # 即时跟随：竞技场射击不需要漂移镜头
	_pcam.zoom = Vector2(ZOOM, ZOOM)  # pcam 会接管 Camera2D 的 zoom
	# SPR101 票1・场外黑块修：`camera.limit_*`（上面四行）单独设**不够**——镜头实际由 `_pcam` 接管，
	#   host 每帧拿 `_active_pcam_2d.get_transform_output()` 写 `camera_2d.global_transform`
	#   （addon `phantom_camera_host.gd:343/:886`），而 pcam 的界只在 `_limit_inactive_pcam` 为真时
	#   才夹（`phantom_camera_2d.gd:1040-1041`・该标志由 `_check_limit_is_not_default()` :1107-1112 置）・
	#   且 host 还会把 pcam 的界**反向覆写**回 `camera_2d.set_limit()`（:1247-1249・`update_limit_all_sides()`
	#   尾段 :1285-1288）⇒ pcam 的默认 ±10,000,000（:445-461）会把手设的 0/0/704/448 冲掉＝贴边时视域
	#   越出 arena・露出 clear 色（作者 12-30 反馈的「黑块」）。故这里给 `_pcam` 设**同源同值**的四界。
	#    setter 走 `update_limit_all_sides()`（:1806-1845）・`_is_active` 那步在 `add_child` 前 return＝
	#   只更新 `_limit_sides`・⛔ 依赖 host 在场。⛔ 动 zoom／follow 参数（令面禁）・视口 960×540 ÷
	#   zoom 3.0＝320×180 可见框 < arena 704×448 ⇒ 夹位区间 `x∈[160,544] y∈[90,358]` 非空・不会
	#   出现「可见框比界还宽」时 `clampf(v, lo>hi)` 退化钉边的旧坑。
	_pcam.limit_left = 0
	_pcam.limit_top = 0
	_pcam.limit_right = ARENA_W * TILE
	_pcam.limit_bottom = ARENA_H * TILE
	add_child(_pcam)
	if _smoke:
		print("[SMOKE-CAM-LIMIT] l=%d t=%d r=%d b=%d" % [
			int(_pcam.limit_left), int(_pcam.limit_top), int(_pcam.limit_right), int(_pcam.limit_bottom)])


# ---------------- 出怪/奖励 ----------------

## 出怪前摇：红色火花原地脉冲再落地
func _telegraph_slug(variant: String, pos: Vector2, delay := 0.55, affix := "", defuser := false) -> void:
	_telegraphs += 1
	_room_spawned += 1
	var mark := Sprite2D.new()
	mark.texture = Assets.at(Assets.T_BOOM, Rect2(0, 0, Assets.BOOM_FRAME, Assets.BOOM_FRAME))
	mark.scale = Vector2(0.35, 0.35)
	mark.modulate = Color(1.0, 0.25, 0.2, 0.8)
	mark.position = pos
	mark.z_index = 40
	add_child(mark)
	var tw := mark.create_tween()
	tw.set_loops(int(delay / 0.18))
	tw.tween_property(mark, "scale", Vector2(0.5, 0.5), 0.09)
	tw.tween_property(mark, "scale", Vector2(0.35, 0.35), 0.09)
	Game.safe_delay(delay, self, false, func() -> void:
		if is_instance_valid(mark):
			mark.queue_free()
		if not _game_over:
			spawn_slug(variant, pos, affix, defuser)
		_telegraphs -= 1)


func spawn_slug(variant: String, pos: Vector2, affix := "", defuser := false) -> void:
	var slug := SlugScript.new()
	slug.position = clamp_to_arena(pos)
	entities.add_child(slug)
	slug.setup(variant, 0, Game.floor_num, affix)
	slug.defuser = defuser
	Game.mark_codex("enemies", variant)   # Sprint 13 C：已遇敌人登记（图鉴）
	## SPR57 T046・日志门改读**净显示缩放**（＝改前 `slug.scale.x` 的取值・Z1甲 把显示补偿挪到 sprite 级后 `slug.scale.x` 只剩 cfg ⇒ 门变宽、spawned 4→20）
	if _smoke and (String(Data.enemy(variant).get("ai", "")) == "boss" or affix != "" or slug.display_world_scale() > 1.4):
		print("[SMOKE] spawned %s%s%s scale=%.2f" % [variant,
			(" [" + affix + "]") if affix != "" else "",
			" [拆弹]" if defuser else "", slug.display_world_scale()])


func drop_pickup(pos: Vector2, kind: String, value := 1, payload := "") -> void:
	if kind == "diamond" and diamond_mult != 1.0:
		value = maxi(1, int(round(value * diamond_mult)))
	var pk := PickupScript.new()
	pk.kind = kind
	pk.value = value
	pk.payload = payload
	pk.position = clamp_to_arena(pos + Vector2(Game.rng.randf_range(-8, 8), Game.rng.randf_range(-8, 8)))
	entities.add_child(pk)
	if kind == "relic" and payload != "":
		Game.mark_codex("relics", payload)   # Sprint 13 C：已发现遗物登记（图鉴）


## SPR44 裁-129／V-08：场上灵光上限 12 颗，超出时**最老的**消失。
const LING_FIELD_CAP := 12
var _ling_pickups: Array = []   # 生成序，最老在前


## SPR44 裁-106／V-05：掉一颗灵光。
## 🔴 抖动走 `Game.fx_rng`（呈现层旁路），⛔ 不动 `Game.rng`——
## AGENTS §4-2「核心循环零新增 Game.rng 消费」。`drop_pickup()` 用的是 `Game.rng`，
## 灵光不能走那条，否则整条随机流前移、E1 与冻结串全漂。
func drop_ling(pos: Vector2) -> void:
	# 先清掉已被拾取/释放的失效引用，再判上限
	_ling_pickups = _ling_pickups.filter(func(p) -> bool: return is_instance_valid(p))
	var pk := PickupScript.new()
	pk.kind = "ling"
	pk.value = 1
	# V-05 边界态：击杀发生在屏幕边缘时灵光**不出界**——clamp_to_arena 保证落在可拾取范围
	pk.position = clamp_to_arena(pos + Vector2(Game.fx_rng.randf_range(-8, 8), Game.fx_rng.randf_range(-8, 8)))
	entities.add_child(pk)
	_ling_pickups.append(pk)
	while _ling_pickups.size() > LING_FIELD_CAP:
		var oldest = _ling_pickups.pop_front()
		if is_instance_valid(oldest):
			oldest.queue_free()


## SPR44 场上灵光数（V-08／A-06 断言用）
func ling_field_count() -> int:
	_ling_pickups = _ling_pickups.filter(func(p) -> bool: return is_instance_valid(p))
	return _ling_pickups.size()


## SPR44 收尾轮：**补盲口径**。数 `entities` 下**全部** kind=ling 拾取物（含未登记的），
##    含 ⛔ 没登记进 `_ling_pickups` 的 `_ling_spawn()` 件（该函数注释明写刻意绕开 `drop_ling`，
##    免被场上上限回收）。`ling_field_count()` 看不见它们 ⇒ 静置窗口的每帧清场用本函数补盲区。
func _ling_all_count() -> int:
	var n := 0
	for c in entities.get_children():
		if c is Pickup and String((c as Pickup).kind) == "ling":
			n += 1
	return n


## ── SPR48 留痕层（residue）・票 §二・实稿决定一／二／三 ──────────────────────────────────────
## 🔴 入画时机＝事件驱动（尸身 sprite 失效当帧）・⛔ 任何挂钟秒数当基准・⛔ `safe_delay(0.36,…)`・⛔ 新建定时器
##    （K1′ 补拍趟两侧 26 枚实测＝同事件活窗 0.099–0.310 s ⇄ headless 0.329–0.877 s・差 2.9×・主理人 14:2x 自改票）
## 🔴 宿主与队列只能属于本文件＝实稿 §三.5 那条"owner 用错不会报错、只是地上什么都没有"的最坏假绿
## 🔴 不参与任何判定・零 rng **取数**（R8① 只现读 `Game.rng.state` 作入画前后差分・⛔ 调任何 randf／randi）・零新素材・零新存档字段（作者裁定④＋八帧实稿 §五.6）・分档 ⛔ 用 `scale`（决定四）・显示必取 `Data.ENEMIES[vid].scale`（§九 改点一・经 `Assets.monster_display_scale` 单一出处）
func _residue_note_death(slug) -> void:
	if slug == null or not is_instance_valid(slug) or _residue_layer == null:
		return
	_residue_stat["deaths"] += 1
	var vid := String(slug.get("variant"))
	var cfg: Dictionary = Data.ENEMIES.get(vid, {})   # 🔴 用只读字典而非 `Data.enemy()`＝后者对未知 id 会 `Dev.err("data",…)`・留痕 ⛔ 有权新增 [ERR] 行
	# 排除面三条＝**只数不拦**（票 §二②）・现读事实：jie_shou 在 `slug.gd:_die` 的借命分支 0.35 s 后直接 return、
	# 根本不到本函数；mini／boss 类**会**到本函数（boss.gd:936 也调），靠"该家无 `_die.png`／`_remains.png`"天然不建痕＝
	# 排除成立于**资产面**而不是调用链面（🔴 与实稿决定五③的理由不同、已在交件 §如实报 里报主理人）
	if vid == "jie_shou":
		_residue_stat["jie_shou"] += 1
	elif vid == "mini":
		_residue_stat["mini"] += 1
	elif String(cfg.get("ai", "")) == "boss" or (String(slug.get("codex_id")) if "codex_id" in slug else "") != "":
		_residue_stat["boss"] += 1
	var fam := String(cfg.get("tex", vid))   # 🔴 贴图家名・⛔ variant id（echo→shadow／dou_zhai→imp／hui_jin→knight）
	# 档＝资产驱动（实稿决定四）・⛔ 按 id 或 scale 分档
	var d: Dictionary = Assets.monster_grey_residue(fam, "remains")
	if d["tex"] == null:
		d = Assets.monster_grey_residue(fam, "body")
	if d["tex"] == null:
		_residue_stat["no_tex"] += 1
		if not Array(_residue_stat["no_tex_fams"]).has(fam):
			_residue_stat["no_tex_fams"].append(fam)
		return
	var sp: Node = slug.get("sprite")   # 只存引用・入队后 ⛔ 解引用（只在 is_instance_valid 为真时读 frame）
	if sp == null or not is_instance_valid(sp):
		_residue_stat["no_sp"] += 1
		return
	var rec := {
		"seq": _residue_records.size(), "coord": dungeon.current, "pos": Vector2(slug.get("global_position")),
		"fam": fam, "grade": String(d["grade"]), "tex": d["tex"], "idx": int(d["idx"]), "cells": int(d["cells"]),
		# §九 改点一(2)・改点四＝尺度走**在册静态值**（⛔ 读 slug.scale・受击压扁 0.8／bob 呼吸都在瞬时 transform 上）
		#   格径＝灰版件现读高（⛔ 全局常量）・显示＝Assets.monster_display_scale 单一出处（入画处算・此处只存原料）
		"scale": float(cfg.get("scale", 1.0)), "cell": int((d["tex"] as Texture2D).get_height()),
		"flip": bool(sp.get("flip_h")), "sp": sp, "sp_id": sp.get_instance_id(),   # 探针按 id 配对＝已释放对象 ⛔ 作有类型实参（Godot 会 SCRIPT ERROR）
		"q": Engine.get_frames_drawn(), "q_us": Time.get_ticks_usec(),
		"last_us": Time.get_ticks_usec(), "last_cell": -1, "last_q": Engine.get_frames_drawn(),
		"dead": -1, "dead_cell": -1, "enter": "", "frame": -1, "why": "", "rng0": -1, "rng1": -1,
	}
	_residue_records.append(rec)
	_residue_pending.append(rec)


## 逐帧巡检＝挂在既有 `_process` 里（⛔ 新建定时器）・失效当帧入画＝拍差 0・超 60 拍＝兜底（如实计数、⛔ 静默丢弃）
func _residue_tick() -> void:
	if _residue_pending.is_empty():
		return
	var now: int = Engine.get_frames_drawn()
	var i: int = _residue_pending.size() - 1
	while i >= 0:
		var r: Dictionary = _residue_pending[i]
		var alive: bool = is_instance_valid(r["sp"])
		if alive and now - int(r["q"]) < _RESIDUE_FRAMES_MAX:
			r["last_us"] = Time.get_ticks_usec()
			r["last_cell"] = int((r["sp"] as Node).get("frame"))
			r["last_q"] = now
			i -= 1
			continue
		r["dead"] = now
		r["dead_cell"] = int(r["last_cell"])
		r["why"] = "deadline" if alive else "sp失效"
		_residue_pending.remove_at(i)
		_residue_place(r, "兜底" if alive else "失效帧")
		i -= 1


func _residue_place(r: Dictionary, mode: String) -> void:
	if _residue_layer == null or not is_instance_valid(_residue_layer):
		return
	var rs0: int = int(Game.rng.state)   # R8① 差分腿・入画前现读（⛔ 取数・⛔ 只在汇总行比＝须逐枚）
	var s := Sprite2D.new()
	s.texture = r["tex"]
	s.position = Vector2(r["pos"])
	s.flip_h = bool(r["flip"])
	# §九 改点一(3)／改点四＝显示尺度必落节点（⛔ 写死 0.5）・原料取在册 `scale` ＋ 件现读 `cell`・单一出处在 Assets
	s.scale = Vector2.ONE * Assets.monster_display_scale(float(r["scale"]), int(r["cell"]))
	s.region_enabled = false   # 贴整枚灰版・⛔ AtlasTexture・⛔ material／shader（V3）・z 由容器层给
	_residue_layer.add_child(s)
	r["rng0"] = rs0
	r["rng1"] = int(Game.rng.state)   # 出画后现读・不等即红（入画须零 rng 足迹）
	r["enter"] = mode
	r["frame"] = Engine.get_frames_drawn()


## 换房＝清节点＋按 `房 == 新 coord` 逐条**立即**重建（尸早凉透了）・队列同刻清空（⛔ 让上一房的失效事件在新房里触发）
func _residue_rebuild(coord: Vector2i) -> void:
	if _residue_layer == null or not is_instance_valid(_residue_layer):
		return
	_residue_stat["queue_drop"] += _residue_pending.size()
	_residue_pending.clear()
	for c in _residue_layer.get_children():
		c.queue_free()
	for r in _residue_records:
		if Vector2i(r["coord"]) == coord:
			_residue_place(r, "即时")


## 换层＝记录＋节点全清（实稿决定三）・`next_floor` 本批唯一改动者（S33 W3 默认裁语＝现状不动・⛔ 顺手挪那句）
func _residue_clear_floor() -> void:
	_residue_stat["floor_clear"] += 1
	_residue_pending.clear()
	_residue_records.clear()
	if _residue_layer != null and is_instance_valid(_residue_layer):
		for c in _residue_layer.get_children():
			c.queue_free()


func on_slug_killed(slug) -> void:
	Game.sfx("die", Game.fx_rng.randf_range(0.9, 1.15), -6.0)
	Game.register_kill(slug.score_value)
	_residue_note_death(slug)   # SPR48 留痕唯一创建点（票 §二②）・只读・零 rng・⛔ 保存 slug 引用
	# Sprint 14 A：Boss 图鉴登记改「codex_id 优先、variant 回退」（§3.1/§3.2）——
	# boss.gd _die 实际会走本回调：守望者 variant="warden" 曾零登记（假阴性）、
	# boss2 variant="boss" 曾误登记巨岩虫之王（假阳性）；专用 id 隔离后两者各归其位
	var cid := String(slug.get("codex_id")) if "codex_id" in slug else ""   # 普通 slug 无此属性（get 返回 null，String(null) 不存在）
	if cid != "":
		Game.mark_codex("bosses", cid)
	elif String(Data.enemy(slug.variant).get("ai", "")) == "boss":
		Game.mark_codex("bosses", slug.variant)
	if Game.combo >= 20:
		_milestone("combo20")
	# 楼层主题「往生脉」：每次击杀额外掉 1 残响
	if _theme_rule == "vein":
		drop_pickup(slug.global_position, "diamond", 1)
	var xp: int = slug.xp_value
	var drops := mini(xp, 8)
	for i in drops:
		drop_pickup(slug.global_position, "diamond", int(ceil(xp / float(drops))))
	# 丰收印记：击杀额外 +1 残响
	if is_instance_valid(player) and player.harvester_active:
		drop_pickup(slug.global_position, "diamond", 1)
	# 回响击败增益：2s 攻速提升（规划 §5.2；数值 Sprint 13 E 提为 Data.ECHO_TUNING）
	if slug.variant == "echo":
		player.buff("echo_rate", float(Data.ECHO_TUNING["buff_mult"]), float(Data.ECHO_TUNING["buff_time"]))
		if _smoke:
			print("[SMOKE-ECHO] echo slain → echo_rate buff 2s")
	# F2/A 反应词缀掉落：精英/Boss 必掉，普通怪 6%（抽取走 Game.rng 掉落循环——
	# 绘制顺序变化为规划草案 §3.4 明示的预期代价，E1 基线随本批重定）
	var suffix_chance := 0.06
	if slug.variant in ["elite", "boss"]:
		suffix_chance = 1.0
	if Game.rng.randf() < suffix_chance:
		var spool: Array = Data.RELIC_SUFFIXES.keys()
		drop_pickup(slug.global_position + Vector2(0, 14), "suffix", 1,
			String(spool[Game.rng.randi_range(0, spool.size() - 1)]))
	# 吸血獠牙
	if player.lifesteal_chance > 0.0 and Game.rng.randf() < player.lifesteal_chance:
		player.heal(1)
	match slug.variant:
		"brute":
			if Game.rng.randf() < 0.10:
				drop_pickup(slug.global_position, "heal")
		"bomber":
			if Game.rng.randf() < 0.15:
				drop_pickup(slug.global_position, "bomb")
		"elite":
			drop_pickup(slug.global_position, "chest")
		"boss":
			drop_pickup(slug.global_position, "chest")
			add_shake(Game.SHAKE_BOSS_KILL)
	# SPR44 裁-106／V-05：击杀必掉灵光——普通 1 颗 / 精英 3 颗 / BOSS **回满**。
	# ⚠️ 放在所有 `Game.rng` 抽取**之后**，且灵光自身走 fx_rng（见 drop_ling 注释），
	#    ⛔ 不改动既有随机流的消耗顺序。
	if slug.variant == "boss":
		if is_instance_valid(player):
			player.reset_mana_full()
	elif slug.variant == "elite":
		for i in 3:
			drop_ling(slug.global_position)
	else:
		drop_ling(slug.global_position)


# ---------------- M2 痕阶／M1 掌讳／M4 香 接线（s512 T4—T6.5） ----------------
## ⛔ 阶的判定只许在 trace_rank.gd 一处（口径 V-06）：本块只转调 TraceRank，不再算第二遍阶。

const INCENSE_SIGHT_RADIUS := 240.0
const INCENSE_SCATTER_RADIUS := 56.0
const INCENSE_SCATTER_SLOW := 0.7
const INCENSE_SCATTER_BEATS := 60
const TABOO_STUN_BEATS := 24

var taboo_ids: Array[String] = []
var trace_events := 0
var trace_last_feel := ""
var trace_last_target := ""
var _taboo_memory_floor := -1


## 拍＝answer_director.gd:8 的既有节拍单位（ECHO_BEAT_FRAMES=12 帧），⛔ 另立新时间单位
func _trace_beat_seconds(beats: int) -> float:
	return float(beats * AnswerDirector.ECHO_BEAT_FRAMES) * Game.FIXED_DT


func _trace_id_of(target: Node) -> String:
	if target.get_script() == FacelessScript:
		return "faceless"
	# 普通 Slug 无 codex_id 属性：get 返回 null，String(null) 非法——同 :5545 的既有守卫写法
	if not ("codex_id" in target):
		return String(target.get("variant"))
	var codex_name := String(target.get("codex_id"))
	return codex_name if codex_name != "" else String(target.get("variant"))


func _trace_space_of(target: Node) -> String:
	if target.get_script() == FacelessScript:
		return "faceless"
	if not ("codex_id" in target):
		return "enemy"
	return "codex" if String(target.get("codex_id")) != "" else "enemy"


## 讳表＝实稿 §2.1 的三处 id 空间并列（具名层 Boss／图鉴专用 id／神官），⛔ 合成一张表
func _is_taboo_nameable(id: String) -> bool:
	if id == "faceless":
		return true
	if id == "":
		return false
	var row = Data.ENEMIES.get(id, {})
	if row is Dictionary and String(row.get("ai", "")) == "boss":
		return true
	return Data.CODEX_BOSS_NAMES.has(id)


func _trace_space_for_id(id: String) -> String:
	if id == "faceless":
		return "faceless"
	var row = Data.ENEMIES.get(id, {})
	if row is Dictionary and String(row.get("ai", "")) == "boss":
		return "enemy"
	return "codex" if Data.CODEX_BOSS_NAMES.has(id) else "enemy"


## P5「最近目标」排序键＝〔distance_squared_to 升序，同距按 str(get_path()) 字典序〕；⛔ rng 参与
func _nearest_trace_target(from_pos: Vector2) -> Node2D:
	var best: Node2D = null
	var best_d2 := INF
	var best_path := ""
	for a in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(a) or a.dead or not (a is Node2D):
			continue
		var d2: float = from_pos.distance_squared_to(a.global_position)
		if d2 > INCENSE_SIGHT_RADIUS * INCENSE_SIGHT_RADIUS:
			continue
		var path_str := str(a.get_path())
		if best == null or d2 < best_d2 or (d2 == best_d2 and path_str < best_path):
			best = a
			best_d2 = d2
			best_path = path_str
	return best


## T6.5 唯一漏斗：直伤吃武器族，持续伤害固定吃「术」族（主理人 §D 裁 (a)）
func _trace_gate_fam(fam: String, target_id: String, amount: float, space: String) -> Dictionary:
	var res := TraceRank.gate(fam, target_id, amount, space)
	trace_events += 1
	trace_last_feel = String(res.get("feel", ""))
	trace_last_target = target_id
	_record_insight(res)
	return res


## 实稿 §1.7 见地＝「以低族命中高阶」：gate 自己给出的 feel 不是 full，⛔ 另立第二套门槛
func _record_insight(res: Dictionary) -> void:
	if not bool(res.get("ok", false)) or String(res.get("feel", "")) == "full":
		return
	if is_instance_valid(player):
		player.insight += 1


func _weapon_family() -> String:
	if not is_instance_valid(player) or player.weapon_slots.is_empty():
		return TraceRank.DEFAULT_FAMILY
	return TraceRank.family_of(String(player.cur_weapon()))


func trace_gate(target: Node, amount: float) -> Dictionary:
	return _trace_gate_fam(_weapon_family(), _trace_id_of(target), amount, _trace_space_of(target))


func trace_dot(target: Node, amount: float) -> Dictionary:
	return _trace_gate_fam("术", _trace_id_of(target), amount, _trace_space_of(target))


## T4 香·烧（实稿 §3.2）：对视野内最近的一个对象掌讳；不在讳表内＝白烧，代价照扣（V-09 边界态）
func _burn_incense() -> void:
	var target := _nearest_trace_target(player.global_position)
	var id := _trace_id_of(target) if target != null else ""
	if id == "" or not _is_taboo_nameable(id) or taboo_ids.has(id):
		Game.sfx("reload", 0.85, -4.0)
		return
	taboo_ids.append(id)
	hud.banner("你知道了它叫什么")
	Game.sfx("secret", 1.0, 0.0)


## T4 香·撒（实稿 §3.2）：半径 56 内「阴」性敌人 ×0.7、60 拍；⛔ 任何掉血／伤害数字
func _scatter_incense() -> void:
	var slowed := 0
	for a in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(a) or a.dead or not (a is Node2D):
			continue
		if not a.has_method("apply_slow"):
			continue
		if player.global_position.distance_to(a.global_position) > INCENSE_SCATTER_RADIUS:
			continue
		if TraceRank.polarity_of(_trace_id_of(a)) != "阴":
			continue
		a.apply_slow(INCENSE_SCATTER_SLOW, _trace_beat_seconds(INCENSE_SCATTER_BEATS))
		slowed += 1
	Game.sfx("boom", 1.7, -10.0)
	if slowed > 0:
		hud.banner("香灰散开")


## T4 指令入口：香先扣再判有没有用（V-09「代价必须是真代价」）；⛔ 随机选目标（红线）
func use_incense(mode := "burn") -> bool:
	if not is_instance_valid(player) or player.incense <= 0:
		return false
	player.incense -= 1
	if mode == "scatter":
		_scatter_incense()
	else:
		_burn_incense()
	return true


## 实稿 §2.2-③「忆」：图鉴里已记的同族，进层时免费掌讳一条；⛔ rng、⛔ 新存档结构
func _grant_memory_taboo() -> void:
	if _taboo_memory_floor == Game.floor_num:
		return
	_taboo_memory_floor = Game.floor_num
	for entry in Game.codex.get("bosses", []):
		var id := String(entry)
		if _is_taboo_nameable(id) and not taboo_ids.has(id):
			taboo_ids.append(id)
			return


## 「中断当前动作」＝撤掉该目标已铺的攻击预兆（首批只到这里，真状态机打断留刀二，见回执申报）
func _interrupt_attack_tells(target_id: String) -> int:
	var ended := 0
	for a in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(a) or a.dead or _trace_id_of(a) != target_id:
			continue
		var suffix := ":%d" % a.get_instance_id()
		for token in _attack_tells.keys():
			if String(token).ends_with(suffix):
				if _end_attack_tell(String(token)):
					ended += 1
	return ended


## T5 点名（实稿 §2.3 分档）：⛔ 永不致死（V-08）——本函数全通路无一行写 hp；⛔ 用实例计数（V-07）
func trace_name(target_id := "") -> Dictionary:
	if not is_instance_valid(player):
		return {"hit": false, "feel": "no_player"}
	var id := target_id
	var space := "enemy"
	if id == "":
		var nearest := _nearest_trace_target(player.global_position)
		if nearest == null:
			return {"hit": false, "feel": "no_target"}
		id = _trace_id_of(nearest)
		space = _trace_space_of(nearest)
	else:
		space = _trace_space_for_id(id)
	if id == "" or not taboo_ids.has(id):
		return {"hit": false, "feel": "unknown"}
	taboo_ids.erase(id)
	if not player.record.has(id):
		player.record.append(id)
	_interrupt_attack_tells(id)
	var rank := TraceRank.rank_of(id, space)
	if rank == TraceRank.FACELESS_RANK:
		return {"hit": true, "feel": "silent"}
	if rank == String(TraceRank.RANKS_ENEMY["boss"]):
		return {"hit": true, "feel": "dissipate"}
	var stunned := 0
	for a in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(a) or a.dead or _trace_id_of(a) != id:
			continue
		if a.has_method("apply_stun"):
			a.apply_stun(_trace_beat_seconds(TABOO_STUN_BEATS))
			stunned += 1
	return {"hit": true, "feel": "full" if stunned > 0 else "cap"}


# ---------------- 战斗结算 ----------------

func explode(pos: Vector2, radius: float, dmg: float, hurt_player: bool, attack_id := "") -> void:
	var ex := ExplosionScript.new()
	ex.position = pos
	ex.scale = Vector2.ONE * (radius / 20.0)
	entities.add_child(ex)
	Game.sfx("boom")
	add_shake(Game.SHAKE_EXPLODE)
	for slug in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(slug) or slug.dead:
			continue
		var d: float = slug.global_position.distance_to(pos)
		if d < radius + 10.0:
			slug.take_damage(dmg * (1.0 - 0.4 * d / radius), (slug.global_position - pos).normalized(), false)
	for crate in get_tree().get_nodes_in_group("crates"):
		if is_instance_valid(crate) and crate.global_position.distance_to(pos) < radius + 6.0:
			crate.crate_take_damage(dmg)
	for wall in get_tree().get_nodes_in_group("secret_walls"):
		if is_instance_valid(wall) and wall.global_position.distance_to(pos) < radius + 14.0:
			wall.bomb_hit()
	if hurt_player and is_instance_valid(player) and not player.dead:
		var pd: float = player.global_position.distance_to(pos)
		if pd < radius + 8.0:
			player.take_damage(2, pos, null, attack_id)
			player.apply_blast_push((player.global_position - pos).normalized() * 210.0 * (1.0 - pd / (radius + 8.0)))


func spawn_player_bullet(pos: Vector2, dir: Vector2, speed: float, dmg: float, pierce: int,
		tint: Color, scale_f: float, explosive := 0.0, life := 1.4, bounce := 0, frost := 0.0,
		crit := false, crit_boom := false, homing := false, arc := 0, cluster := 0) -> void:
	var b := BulletScript.new()
	b.setup(pos, dir, speed, dmg, true, tint, scale_f, pierce, explosive, life, bounce, frost,
		crit, crit_boom, homing, arc, cluster)
	entities.add_child(b)


func spawn_enemy_bullet(pos: Vector2, dir: Vector2, speed := 95.0, dmg := 1.0,
		tint := Color(0.8, 0.45, 1.0), attack_id := "") -> void:
	_spawn_enemy_bullet_impl(pos, dir, speed, dmg, tint, attack_id, null)


func spawn_enemy_bullet_from(pos: Vector2, dir: Vector2, speed := 95.0, dmg := 1.0,
		tint := Color(0.8, 0.45, 1.0), attack_id := "", source_node: Node = null) -> void:
	_spawn_enemy_bullet_impl(pos, dir, speed, dmg, tint, attack_id, source_node)


func _spawn_enemy_bullet_impl(pos: Vector2, dir: Vector2, speed: float, dmg: float,
		tint: Color, attack_id: String, source_node: Node) -> void:
	var b := BulletScript.new()
	b.setup(pos, dir, speed, dmg, false, tint, 0.85, 0)
	b.attack_id = attack_id
	if source_node != null:
		b.set_meta("source_node", source_node)
	entities.add_child(b)


func spawn_toxic_cloud(pos: Vector2) -> void:
	var c := ToxicCloudScript.new()
	c.position = pos
	entities.add_child(c)


func _clear_k3_borrow_fx() -> void:
	if telegraphs == null or not is_instance_valid(telegraphs):
		return
	for child in telegraphs.get_children():
		if child.is_in_group("k3_borrow_fx") and child.get_parent() == telegraphs:
			telegraphs.remove_child(child)
			child.free()


func _k3_borrow_line(points: PackedVector2Array, tint: Color, width: float) -> Line2D:
	var line := Line2D.new()
	line.points = points
	line.width = width
	line.default_color = tint
	line.antialiased = false
	line.begin_cap_mode = Line2D.LINE_CAP_NONE
	line.end_cap_mode = Line2D.LINE_CAP_NONE
	return line


func _new_k3_borrow_fx(fx_kind: String, attack_id: String, row: Dictionary,
		center: Vector2, arc_deg: float, duration_frames: int) -> Node2D:
	if telegraphs == null or not is_instance_valid(telegraphs):
		return null
	var root := Node2D.new()
	root.name = "K3Borrow" + fx_kind.capitalize()
	root.position = center
	root.z_index = 45
	root.add_to_group("k3_borrow_fx")
	root.set_meta("fx_kind", fx_kind)
	root.set_meta("attack_id", attack_id)
	root.set_meta("tint", row["tint"])
	root.set_meta("pose", row["pose"])
	root.set_meta("reach", float(row["reach"]))
	root.set_meta("arc_deg", arc_deg)
	root.set_meta("source_arc_deg", float(row["arc_deg"]))
	root.set_meta("duration_frames", duration_frames)
	telegraphs.add_child(root)
	var tw := root.create_tween()
	tw.tween_interval(float(duration_frames) * Game.FIXED_DT)
	tw.tween_property(root, "modulate:a", 0.0, 2.0 * Game.FIXED_DT)
	tw.tween_callback(root.queue_free)
	return root


func spawn_borrow_trace(attack_id: String, from_pos: Vector2, to_pos: Vector2) -> Node2D:
	if not Data.K3_BORROW_MELEE.has(attack_id):
		return null
	var row: Dictionary = Data.K3_BORROW_MELEE[attack_id]
	var tint: Color = row["tint"]
	var root := _new_k3_borrow_fx("trace", attack_id, row, to_pos, float(row["arc_deg"]), 8)
	if root == null:
		return null
	var delta := to_pos - from_pos
	if delta.length_squared() < 1.0:
		delta = Vector2.RIGHT
	var direction := delta.normalized()
	var tangent := Vector2(-direction.y, direction.x)
	var travel := minf(delta.length(), 42.0)
	for i in range(3):
		var offset := float(i - 1) * 7.0
		var start := -direction * travel + tangent * offset + direction * float(i) * 3.0
		var length := 12.0 + float(i) * 4.0
		root.add_child(_k3_borrow_line(PackedVector2Array([start, start + direction * length]),
			tint, 2.0 if i == 1 else 1.0))
	return root


func spawn_borrow_slash(attack_id: String, center: Vector2, direction: Vector2,
		effective_arc_deg: float) -> Node2D:
	if not Data.K3_BORROW_MELEE.has(attack_id):
		return null
	var row: Dictionary = Data.K3_BORROW_MELEE[attack_id]
	var reach := float(row["reach"])
	var arc_deg := effective_arc_deg if effective_arc_deg > 0.0 else float(row["arc_deg"])
	var tint: Color = row["tint"]
	var root := _new_k3_borrow_fx("slash", attack_id, row, center, arc_deg, 10)
	if root == null:
		return null
	var base_angle := direction.angle() if direction.length_squared() > 0.0 else 0.0
	var half := deg_to_rad(arc_deg) * 0.5
	var points := PackedVector2Array()
	for i in range(25):
		var angle := base_angle - half + 2.0 * half * float(i) / 24.0
		var radius := reach * (1.0 - 0.08 * float(i % 3))
		points.append(Vector2.from_angle(angle) * radius)
	root.add_child(_k3_borrow_line(points, tint, 3.0))
	var radial_factors := [0.62, 0.78, 0.70]
	var angle_factors := [-0.55, 0.0, 0.55]
	for i in range(3):
		var radial := Vector2.from_angle(base_angle + half * float(angle_factors[i]))
		var tangent := Vector2(-radial.y, radial.x)
		var p := radial * reach * float(radial_factors[i])
		var scrap: PackedVector2Array
		if i == 0:
			scrap = PackedVector2Array([p - tangent * 4.0, p + tangent * 4.0])
		elif i == 1:
			scrap = PackedVector2Array([p - radial * 3.0, p + tangent * 2.0, p + radial * 3.0])
		else:
			scrap = PackedVector2Array([p - tangent * 5.0, p - tangent * 2.0, p + tangent * 5.0])
		root.add_child(_k3_borrow_line(scrap, tint.lightened(0.12), 1.0))
	return root


func _spawn_signature_fire_pool() -> void:
	var cloud := ToxicCloudScript.new()
	cloud.position = _arena_center() + Vector2(-96, 36)
	cloud.radius = 52.0
	cloud.life = 999.0
	cloud.tick = 0.8
	cloud.puff_tint = Color(1.0, 0.42, 0.12, 0.55)
	cloud.fixed_step = true
	cloud.set_meta("signature_fire_pool", true)
	entities.add_child(cloud)


func _clear_signature_fire_pools() -> void:
	for child in entities.get_children():
		if is_instance_valid(child) and child.get_meta("signature_fire_pool", false):
			child.queue_free()


func _spawn_life_borrow() -> void:
	if _life_borrow_spawned:
		return
	_life_borrow_spawned = true
	var ghost := SlugScript.new()
	ghost.position = _arena_center() + Vector2(0.0, -48.0)
	entities.add_child(ghost)
	ghost.setup("jie_shou", 0, Game.floor_num, "")
	if is_instance_valid(player):
		ghost.life_borrow_started.connect(player._on_life_borrow_started)
		ghost.life_borrow_shortened.connect(player._on_life_borrow_shortened)
		ghost.life_borrow_ended.connect(player._on_life_borrow_ended)
	_life_borrow_ghost = ghost


func exorcise_life_borrow_on_clear() -> bool:
	if not is_instance_valid(_life_borrow_ghost):
		return false
	if String(_life_borrow_ghost.get("life_borrow_state")) not in ["POSSESSED", "RELEASE"]:
		return false
	var ash_pos: Vector2 = _life_borrow_ghost.global_position
	_life_borrow_ghost.cleanup_life_borrow()
	_life_borrow_ghost = null
	spawn_muzzle_spark(ash_pos, false)
	return true


func _clear_life_borrow_state() -> void:
	if is_instance_valid(player):
		player._clear_life_borrow()
	if is_instance_valid(_life_borrow_ghost):
		_life_borrow_ghost.cleanup_life_borrow()
	_life_borrow_ghost = null


func spawn_muzzle_spark(pos: Vector2, flip: bool) -> void:
	var ex := ExplosionScript.new()
	ex.setup("spark", 0.5, flip)
	ex.position = pos
	ex.z_index = 45
	entities.add_child(ex)


func spawn_damage_number(pos: Vector2, text: String, crit := false) -> void:
	var l := Label.new()
	l.text = text
	if Assets.font():
		l.add_theme_font_override("font", Assets.font())
	l.add_theme_font_size_override("font_size", 22 if crit else 16)
	l.add_theme_color_override("font_color", Color(1.0, 0.85, 0.3) if crit else Color(1, 1, 1))
	l.add_theme_color_override("font_outline_color", Color(0.1, 0.08, 0.1))
	l.add_theme_constant_override("outline_size", 4)
	l.position = pos + Vector2(-14, -18)
	l.z_index = 60
	add_child(l)
	var tw := l.create_tween()
	tw.set_parallel(true)
	tw.tween_property(l, "position:y", l.position.y - 24.0, 0.5)
	tw.tween_property(l, "modulate:a", 0.0, 0.5).set_ease(Tween.EASE_IN)
	tw.chain().tween_callback(l.queue_free)


# ---------------- 相机/BGM/慢镜 ----------------

func add_shake(amount: float) -> void:
	_trauma = clampf(_trauma + amount, 0.0, 1.0)


func _switch_bgm(track: int, instant := false) -> void:
	if track == _bgm_track:
		return
	if track < 0 or track >= Assets.MUSIC.size():
		return
	_bgm_track = track
	var dur := 0.2 if instant else 1.0
	var cur := _bgm[_bgm_cur]
	var nxt := _bgm[1 - _bgm_cur]
	# SPR105 票1 C：连切（上次淡出未毕）先杀旧 tween——旧链尾 `cur.stop` 回调迟到会停掉本次刚起播的新路
	# （两路皆停＝BGM 全哑；切房连过两门即触发，探针已复现）
	if _bgm_tw != null and _bgm_tw.is_valid():
		_bgm_tw.kill()
	_bgm_tw = null
	nxt.stream = Assets.MUSIC[track]
	nxt.volume_db = -80.0
	nxt.play()
	_bgm_tw = create_tween()
	_bgm_tw.set_parallel(true)
	_bgm_tw.tween_property(nxt, "volume_db", _bgm_target_db(), dur)
	_bgm_tw.tween_property(cur, "volume_db", -80.0, dur)
	_bgm_tw.chain().tween_callback(cur.stop)
	_bgm_cur = 1 - _bgm_cur


## BGM 目标音量：基础 -6dB 叠加设置里的 bgm 系数
func _bgm_target_db() -> float:
	return -6.0 + linear_to_db(clampf(float(Game.settings.get("bgm", 0.8)), 0.001, 1.0))


## 设置里改了 BGM 音量时立刻生效
## SPR105 票1 C：先收集在播目标，非空才建 tween——两路皆未 playing（暂停期 playing 读 false／连切哑掉等）时
## 旧写法建出零 tweener 的空 tween，引擎逐条报 `Tween (bound to /root/Main): started with no Tweeners.`（探针已复现）
func apply_audio_settings() -> void:
	var target: float = _bgm_target_db()
	var targets: Array = []
	for p in _bgm:
		if p.playing:
			targets.append(p)
	if targets.is_empty():
		return
	var tw := create_tween()
	tw.set_parallel(true)
	for p in targets:
		tw.tween_property(p, "volume_db", target, 0.15)


## 设置里的精简 HUD 开关
func apply_ui_settings() -> void:
	if hud != null and is_instance_valid(hud):
		hud.set_compact(bool(Game.settings.get("compact_hud", false)))


func slowmo_fx(duration: float) -> void:
	if _fx_rect == null:
		return
	var tw := create_tween()
	tw.tween_property(_fx_rect, "color", Color(0.35, 0.45, 0.8, 0.22), 0.25)
	get_tree().create_timer(duration, false, true).timeout.connect(func() -> void:
		if is_instance_valid(_fx_rect):
			var tw2 := create_tween()
			tw2.tween_property(_fx_rect, "color", Color(0, 0, 0, 0), 0.6))


# ---------------- 升级/商店/暂停/结束 ----------------

func _on_level_up(level: int) -> void:
	if _game_over:
		return
	Game.sfx("powerup")
	if _smoke:
		print("[SMOKE] level up -> Lv.%d choices" % level)
	# A3 预置档：三流派各 2/3，任意 offered 卡都应显示「再选 1 件集齐」
	if OS.get_environment("SMOKE_SET_PRESET") != "":
		for pid in ["atk", "rate", "bomb", "venom", "speed", "hp"]:
			Upgrades.apply(pid, self)
		Dev.info("a3", "预置流派计数 %s" % str(Upgrades.tag_counts))
	upgrade_panel.show_choices(Upgrades.roll(3))


func _on_upgrade_chosen(id: String) -> void:
	Upgrades.apply(id, self)
	# 残响共鸣核心（mx_resocore）解锁后，共鸣计数源改为残响 → 旧的「拾取升级 +1」不再计入
	if not player.has_resocore:
		add_resonance(1)
	if is_instance_valid(hud):
		hud.refresh_tags()
	if _smoke:
		print("[SMOKE] upgrade picked: ", id)
	Game.sfx("powerup", 1.1)


## ---------------- Sprint 13 A 抉择圣所 ----------------

var _shrine_coord := Vector2i.ZERO   # 当前圣所房坐标（选择回写 cleared 用）
var _shrine_offers: Array = []       # 本圣所房的三卡（stable_hash 派生，见 §4.5）


## 三卡选项集：stable_hash 纯派生（同 seed+同层+同坐标 = 同三选一），零 Game.rng 消费。
## 奖励执行复用既有接口（Relics.roll / Upgrades.roll 属玩家驱动的既有 rng 路径，
## 不新建 rng 流，已登记交付文档 §4.5 口径）
## S32：本层主题的圣所偏好 —— 返回 [[更常…], [更少…]]（id 列表；「更少」允许为空）
## 🔴 载体必须经 Data.theme_for_floor() 派生，禁读 _theme_rule live（探针只改 floor_num、不同步 live）
## 🔴 方向来自主题自己的杠杆（成本相对性 / 伤害的时间形状 / 兑现前提），不是「难就卖强的」
func _shrine_theme_pref() -> Array:
	match String(Data.theme_for_floor(Game.floor_num).get("rule", "")):
		"vein":     return [["ore_upgrade", "ward_boon"], ["greed_pact"]]
		"toxic":    return [["heal"], ["ward_boon"]]
		"pressure": return [["wind_dance"], ["power_surge"]]
		"silent":   return [["purify"], []]
		"magma":    return [["power_surge"], ["heal"]]
		"ice":      return [["ward_boon"], ["wind_dance"]]
		"swamp":    return [["wind_dance"], ["blood_relic"]]
		"vines":    return [["heal"], []]
	return [[], []]


## S33 方案β：灾祸→压低名单（每种灾祸打空一种经济支柱，圣所对该支柱卡「少卖」而非「禁卖」）
## 🔴 只并进 dn（c1 少一张 ⇒ p1 落点变 ⇒ c2/p2 随之变）；pool 构造与顺序、派生 key、三个 hash 后缀、c2 判定式逐字不动
const CALAMITY_SHRINE_DOWN := {
	"frail": ["blood_relic"],          # 体弱当层卖血契 = 劝人拿最薄的本钱去赌
	"frenzy": ["ward_boon"],           # 狂乱当层护佑承诺的是它给不了的东西
	"scarce_ling": ["shard_pact"],     # 弹药稀缺当层，契约类钻石承诺兑现不了
	"scarce_ore": ["ore_upgrade"],     # 缺矿当层，淬炼升级是画饼
}


## 表按 id 键存（同 RELIC_SUFFIXES 范式）；流动中的 offer 一律带 id 字段（面板/执行/探针统一）
func _shrine_entry(id: String) -> Dictionary:
	var e: Dictionary = (Data.SHRINE_OFFERS[id] as Dictionary).duplicate()
	e["id"] = id
	return e


func _purify_allowed(calamity: String) -> bool:
	return calamity != ""


func _shrine_offers_for(coord: Vector2i) -> Array:
	var pool: Array = []
	for id in Data.SHRINE_OFFERS:
		var o: Dictionary = Data.SHRINE_OFFERS[id]
		if Game.floor_num < int(o.get("min_floor", 3)):
			continue
		if String(id) == "purify" and not _purify_allowed(_calamity):
			continue   # 无灾祸层不出现净化（§4.6）；起点房时序不对称（B4）当前无害的前提：shrine 恒非 Vector2i.ZERO（validate 启动期断言）
		pool.append(_shrine_entry(String(id)))
	if pool.size() < 3:
		return []   # 空池护栏：floor<3 / 过滤后不足三张（房型门槛已挡住正常流程，探针兜底）
	var key := "%d_%d_%d" % [Game.run_seed, Game.floor_num, coord.x * 1000 + coord.y]
	# S32：按本层主题偏好改写「卖哪三张」（不改价格/效果/门槛/派生 key；零 rng，全 stable_hash）
	# 🔴 候选序 = pool 原始声明序（经 min_floor / calamity 过滤后）——硬前置，换序则落卡变、D4 红
	var td: Array = _shrine_theme_pref()
	var pr: Array = []
	for o in pool:
		if td[0].has(String(o["id"])):
			pr.append(o)
	if pr.is_empty():
		# 无偏好（1–3 层 / 偏好被门槛滤掉 / silent 无灾祸）→ 逐字走现行三段抽取
		var picks: Array = []
		var used := {}
		for i in 3:
			var idx: int = Game.stable_hash("%s#%d" % [key, i]) % pool.size()
			while used.has(idx):   # 线性探查取不重复索引（pool >= 3 恒可解）
				idx = (idx + 1) % pool.size()
			used[idx] = true
			picks.append(pool[idx])
		return picks
	else:
		# 三段定向池：p0 取偏好子集（首槽）= 地形可读；p1 排除 p0+down（压低低偏好）；p2 只排 p0/p1（down 靠不进第二槽结构性压低，非永不出现）
		# ↑ c2 本批逐字不动（S32 原样）：S33 的灾祸经「dn 变宽 → c1 少一张 → p1 落点变 → c2 随之变」级联改写第二/三槽
		var dn: Array = td[1]
		# S33：灾祸压低名单并入 dn（取「存在于本层 pool」的交集；无灾祸 ⇒ 交集空 ⇒ dn 逐字同 S32）
		var cal_dn: Array = CALAMITY_SHRINE_DOWN.get(_calamity, [])
		if not cal_dn.is_empty():
			var dn_wide: Array = td[1].duplicate()   # 不 mutate td[1]（主题表是共享常量载体）
			for o in pool:
				var oid := String(o["id"])
				if cal_dn.has(oid) and not dn_wide.has(oid):
					dn_wide.append(oid)
			dn = dn_wide
		var p0: Dictionary = pr[Game.stable_hash("%s#0" % key) % pr.size()]
		var c1: Array = []
		for o in pool:
			if String(o["id"]) != String(p0["id"]) and not dn.has(String(o["id"])):
				c1.append(o)
		var p1: Dictionary = c1[Game.stable_hash("%s#1" % key) % c1.size()]
		var c2: Array = []
		for o in pool:
			if String(o["id"]) != String(p0["id"]) and String(o["id"]) != String(p1["id"]):
				c2.append(o)
		var p2: Dictionary = c2[Game.stable_hash("%s#2" % key) % c2.size()]
		return [p0, p1, p2]


## SC4 反证基准（S33 探针专用，零生产调用点）：与 `_shrine_offers_for` 偏好分支逐字同构，
## 只撤掉「cal_down 并入 dn」那一段（dn 恒 = td[1]）——用来把「dn 变宽」这一根因单独隔离出来。
## 🔴 不得拿 `_calamity = ""` 当反证基线：门禁句让 purify 在有/无灾祸两态下入不入池不同 ⇒ pool 规模本身变
##    ⇒ pr/c1/c2 取模落点级联位移，即使 dn 一字不并 slot1/2 也照变。刀 M-2/M-3 实测对旧判据 diff=6292 全绿
##    ＝该判据把门禁效应误记成 dn 效应（假绿），故此处必须同灾祸、同 pool，只撤 dn。
## ⛔ 本函数是三段抽取的独立复刻，不是对生产的包装：包装会让 M-2 变成自我比较、永不红。
##    漂移防护＝生产若改 key/后缀/三段结构，SC1 与 D 组冻结网格同步变红，helper 不会静默失真。
##    helper 自身零 rng、零记账位、不写任何状态（只读 _calamity / Game.floor_num / run_seed）。
func _scl_offers_unwidened(coord: Vector2i) -> Array:
	var pool: Array = []
	for id in Data.SHRINE_OFFERS:
		var o: Dictionary = Data.SHRINE_OFFERS[id]
		if Game.floor_num < int(o.get("min_floor", 3)):
			continue
		if String(id) == "purify" and not _purify_allowed(_calamity):
			continue
		pool.append(_shrine_entry(String(id)))
	if pool.size() < 3:
		return []
	var key := "%d_%d_%d" % [Game.run_seed, Game.floor_num, coord.x * 1000 + coord.y]
	var td: Array = _shrine_theme_pref()
	var pr: Array = []
	for o in pool:
		if td[0].has(String(o["id"])):
			pr.append(o)
	if pr.is_empty():
		return []   # 无偏好分支不经 dn，反证面只在偏好分支
	var dn: Array = td[1]   # ← 唯一与生产不同处：不并 cal_dn
	var p0: Dictionary = pr[Game.stable_hash("%s#0" % key) % pr.size()]
	var c1: Array = []
	for o in pool:
		if String(o["id"]) != String(p0["id"]) and not dn.has(String(o["id"])):
			c1.append(o)
	var p1: Dictionary = c1[Game.stable_hash("%s#1" % key) % c1.size()]
	var c2: Array = []
	for o in pool:
		if String(o["id"]) != String(p0["id"]) and String(o["id"]) != String(p1["id"]):
			c2.append(o)
	var p2: Dictionary = c2[Game.stable_hash("%s#2" % key) % c2.size()]
	return [String(p0["id"]), String(p1["id"]), String(p2["id"])]


## 代价可支付校验（不足 → 卡置灰不可选：防负数 / 防 max_hp 扣死——§4.6）
func _shrine_affordable(offer: Dictionary) -> bool:
	match String(offer.get("cost_kind", "")):
		"diamonds":
			return Game.diamonds >= int(offer["cost"])
		"max_hp":
			return player.max_hp - int(offer["cost"]) >= 1
		"score":
			return Game.score >= int(offer["cost"])
	return true


func _open_shrine(coord: Vector2i) -> void:
	_shrine_coord = coord
	_shrine_offers = _shrine_offers_for(coord)
	if _shrine_offers.is_empty():
		# 核验 #3：空池不发选项不播音效不点里程碑，直接置已清——防「有横幅无面板」死房
		dungeon.rooms[coord]["cleared"] = true
		return
	oath_count("shrine_visits")   # Sprint 16 A：誓约计数（圣所常客/兼修并蓄）
	_milestone("first_shrine")
	Game.sfx("shrine")
	shrine_panel.autopilot = _smoke
	shrine_panel.open(_shrine_offers)
	if _smoke:
		var ids := []
		for o in _shrine_offers:
			ids.append(String(o["id"]))
		print("[SMOKE-SHRINE] floor=%d coord=%s offers=%s" % [Game.floor_num, coord, str(ids)])


## 效果 + 代价执行（探针与面板选择走同一入口；先效果后代价，顺序无 rng 影响）
func _shrine_execute(offer: Dictionary) -> void:
	match String(offer["id"]):
		"blood_relic":
			drop_pickup(_arena_center(), "relic", 1, Relics.roll(1)[0]["id"])
		"ore_upgrade":
			upgrade_panel.show_choices(Upgrades.roll(3))
		"purify":
			# 核验 #1 修复：先条件还原再清空——clear 的 match 需要 _calamity 还在，
			# 先清空会走空分支把 debuff 永久固化（max_hp/弹匣/掉率/敌速）
			_clear_calamity_effects()
			_calamity = ""
			# HUD B：赎回当场撤掉左上灾祸行（`_calamity` 已清空 ⇒ 传空串＝不占位）。
			# 层签主行沿用旧文本不动——那是本轮范围外的既有表现，⛔ 顺手改。
			_sync_hud_calamity()
			Game.redeemed_floors.append(Game.floor_num)   # S33：赎回记账的单一来源（F01 模式乙数它，第二处即红）
			Game.purified_run = true   # S28 批一：本局净化过——S33 起仅作文案读数，代价改由赎回账计（作者 2026-11-17 裁决）
			Game.calamity_floors.erase(Game.floor_num)   # 记录如实；本行不再承担代价（代价按未赎回份额计，见 settle_shards）
			oath_count("purify_used")   # Sprint 16 A：净化誓约计数
		"ward_boon":
			player.shield_charges += 1
		"heal":
			player.heal(2)
		"relic_suffix":
			player.attach_suffix(_shrine_suffix_pick())
		# Sprint 15 D：池扩容新增四选项（全部复用既有接口——buff/add_diamonds/add_shards，零 rng）
		"greed_pact":
			Game.add_diamonds(10)
		"wind_dance":
			player.buff("boots", 1.25, 120.0)
		"power_surge":
			player.buff("book", 1.3, 90.0)
		"shard_pact":
			Game.add_shards(6)
	match String(offer.get("cost_kind", "")):
		"diamonds":
			# 核验 #4：spend 只动余额——add_diamonds 负数会倒扣共鸣计数与 earned 统计
			Game.spend(int(offer["cost"]))
		"max_hp":
			player.max_hp = maxi(1, player.max_hp - int(offer["cost"]))
			player.hp = mini(player.hp, player.max_hp)
			player.hp_changed.emit(player.hp, player.max_hp)
		"score":
			Game.add_score(-int(offer["cost"]))


## 铭刻词缀确定性选取（同 key 同词缀——与三卡同源 stable_hash 派生，零 rng）
func _shrine_suffix_pick() -> String:
	var sids: Array = Data.RELIC_SUFFIXES.keys()
	sids.sort()
	var skey := "%d_%d_%d" % [Game.run_seed, Game.floor_num,
		_shrine_coord.x * 1000 + _shrine_coord.y]
	return String(sids[Game.stable_hash("suffix_" + skey) % sids.size()])


func _on_shrine_chosen(index: int) -> void:
	if index < 0 or index >= _shrine_offers.size():
		return
	var offer: Dictionary = _shrine_offers[index]
	if not _shrine_affordable(offer):
		return   # 置灰卡不生效（面板已拦，此处双保险）
	_shrine_execute(offer)
	dungeon.rooms[_shrine_coord]["cleared"] = true   # 重进置 skip_loot，不重复扣/发
	# Sprint 19 A：shrine 第六类发现集——只登记「实际交换过」的选项。
	# 时序：_shrine_affordable() 双保险在前（置灰卡不算），_shrine_execute() 成功返回在后（执行链早退不算）；
	# 与 _echo_choices 同源同序，零新增事件源 / 零 rng / 零计时。纯局外登记，不进 _smoke_fingerprint。
	Game.mark_codex("shrine", String(offer["id"]))
	# Sprint 16 B：抉择链登记（offer 依时间序 + 代价类型分布——只增，局末落 last_run 平行字段）
	_echo_choices.append(String(offer["id"]))
	var ck := String(offer.get("cost_kind", ""))
	_echo_costs[ck] = int(_echo_costs.get(ck, 0)) + 1
	Game.sfx("powerup", 1.1)
	if _smoke:
		print("[SMOKE-SHRINE] chose=%s coord=%s" % [String(offer["id"]), _shrine_coord])


## ---------------- Sprint 16 A/B：地窖誓约 + 抉择回声（只读事件计数 + 局末画像） ----------------

var _oath_counters := {}       # 本局誓约事件计数（只增；键集 = Data.OATH_CONDITIONS watched 并集）
var _echo_choices: Array = []  # B：本局圣所抉择链（offer id 依时间序）
var _echo_costs := {}          # B：代价类型分布 {cost_kind: count}


## 誓约事件计数：既有分支处调用（零 rng、零计时、不调 mark_codex——P0 自激红线）
func oath_count(key: String, n := 1) -> void:
	_oath_counters[key] = int(_oath_counters.get(key, 0)) + n


## 誓约兑现度派生（纯只读）：装备印记 → {id, name, desc, done, cur, need}
## 多条件（watched 多键）取最小计数，全达标才兑现；kills 直接读既有全局计数
## def_override 仅为 SMOKE 负向断言提供测试缝：默认空字典走既有表，
## 既有全部调用（_write_codex_replay / _oath_probe）零参数调用 → 零行为变化。
## Data.OATH_CONDITIONS 是 const（含内嵌 Array 运行时只读，Godot 4.7.2 实测），不能靠探针改表注入。
func oath_fulfillment(def_override: Dictionary = {}) -> Dictionary:
	var equipped: String = String(Game.sigils.get("equipped", ""))
	var def: Dictionary = def_override if not def_override.is_empty() else Data.OATH_CONDITIONS.get(equipped, {})
	if def.is_empty():
		return {}
	# Sprint 17 A2：空 watched 早退——原 cur := 999 会使 done = 999 >= need 恒真。
	# validate 启动期已挡空 watched（无实害），此处补运行期防线；正常数据下零行为变化。
	if (def["watched"] as Array).is_empty():
		return {}
	var cur := 999
	for w in def["watched"]:
		var v: int = Game.kills if String(w) == "kills" else int(_oath_counters.get(String(w), 0))
		cur = mini(cur, v)
	var need: int = int(def["need"])
	return {"id": equipped, "name": String(def["name"]), "desc": String(def["desc"]),
		"done": cur >= need, "cur": cur, "need": need}


## 抉择回声标签：按主导代价类型派生（六道卷的克制口吻）
func _echo_tag() -> String:
	if _echo_choices.is_empty():
		return "未入圣所"
	var best_k := ""
	var best_n := -1
	for k in _echo_costs:
		if int(_echo_costs[k]) > best_n:
			best_n = int(_echo_costs[k])
			best_k = String(k)
	match best_k:
		"max_hp":
			return "血偿流"
		"diamonds":
			return "散财流"
		"score":
			return "功勋流"
	return "实用流"


## A/B 平行字段落盘：写入 codex["last_run"] 的 oath / echo 键并再存一次盘。
## 不改 set_codex_last_run 本体、不扩 STATS_KEYS（字段若塞进 stats 会被其白名单静默丢弃——§2.3）
## Sprint 23 B：可选参数 prev_streak——>=0 时连绩写回（f(S,H,D) 三态，H/D 取自**本次刚写回的**
## last_run["oath"]，与 oath 同一次落盘防撕裂 T3）；**-1 哨兵跳过连绩写入**——player.gd 无参直调
## 零回归、SMOKE 隔离档不污染。注意陷阱：oath_streak 塞进 stats 会被 set_codex_last_run 的
## STATS_KEYS 白名单静默丢弃（n3 实证），故只能走本函数的平行字段
func _write_codex_replay(prev_streak := -1) -> void:
	var echo := {"choices": _echo_choices.duplicate(), "costs": _echo_costs.duplicate(),
		"tag": _echo_tag(), "count": _echo_choices.size()}
	Game.codex["last_run"]["oath"] = oath_fulfillment()
	Game.codex["last_run"]["echo"] = echo
	if prev_streak >= 0:
		var o: Dictionary = Game.codex["last_run"]["oath"]
		var H := 0 if o.is_empty() else 1
		var D := 1 if (H == 1 and bool(o.get("done", false))) else 0
		Game.codex["last_run"]["oath_streak"] = next_oath_streak(prev_streak, H, D)
	Game.save_codex()


## Sprint 23 B：连绩读侧（纯读内存态 last_run，零 IO/零 rng/零计时）——
## 旧档无键 → .get 默认 0；坏档非数值 → 类型守卫归 0（实稿三道防线，不迁移不补写不改 load_codex）
func _read_oath_streak() -> int:
	var v = Game.codex["last_run"].get("oath_streak", 0)
	if v is int or v is float:
		return maxi(int(v), 0)
	return 0


## Sprint 23 B：连绩状态转移 f（纯函数 static，零全局态读取——实稿 §一 1.2）
## f(S,H,D) = S+1 若 H=1 且 D=1（兑现续一局）；= 0 若 H=1 且 D=0（立誓未兑现 → 断）；
## = S 若 H=0（未立誓不计入、不断绩——§七① 拍板）
static func next_oath_streak(prev: int, H: int, D: int) -> int:
	if H == 0:
		return prev
	return prev + 1 if D == 1 else 0


## Sprint 27 批二：连绩档位 → 开局残响回流值（纯函数，零全局读取，零 rng）
## 封顶 8 < 12（共鸣契约价）：回流单靠自己换不到契约，必须继续打。
static func _oath_grant_amount(s: int) -> int:
	if s <= 0:
		return 0
	if s == 1:
		return 3
	if s == 2:
		return 5
	return 8


## Sprint 27 批二：誓约遗赠——把上一局的连兑现折成本局开局残响。
## 载体只能是 Game.diamonds 直写：走既有发放接口会污染 run_diamonds_earned /
## diamonds_picked（自激「满载而归」）/ _reso_pickups（白送共鸣），三条实读确认。
## 零 rng、零计时、零新实体。daily 模式一律不发（榜单可比性）。
func _oath_grant() -> void:
	if Game.daily_mode:
		return
	# 🔴 上局未立誓 → 不发。streak 在 H=0 时永不衰减（next_oath_streak 既定语义），
	# 若不守这一条，玩家达成 S=3 后「永不再装印记」即可每局白拿 +8 且零风险 → 单向棘轮。
	if (Game.codex["last_run"].get("oath", {}) as Dictionary).is_empty():
		return
	var s := _read_oath_streak()   # 只读一次，档位与文案共用（C08 静态门：读侧恰 3 行）
	var n := _oath_grant_amount(s)
	if n <= 0:
		return
	Game.diamonds += n
	Game.diamonds_changed.emit(Game.diamonds)
	if is_instance_valid(hud):
		hud.flash_toast("%s · 连兑现 %d 局，开局残响 +%d" % [_OG_TOAST_TAG, s, n])


## ---------------- Sprint 14 C：图鉴发现度被动（开局一次性起始状态） ----------------

## 落地 boons：shield/diamonds/max_hp/suffix 四类一次性增量。
## 载体硬约束（§5.4）：禁用 diamond_mult 等全局倍率——_roll_modifier/_roll_calamity/
## 换层 clear 会重置它们（Sprint 12 #2 实害教训）；本函数零 rng、零计时
func _apply_codex_boons() -> void:
	var boons: Dictionary = Game.codex_boons()
	if boons.is_empty():
		return
	for id in boons:
		var b: Dictionary = boons[id]
		match String(b["effect"]):
			"shield":
				player.shield_charges += int(b["value"])
			"diamonds":
				Game.add_diamonds(int(b["value"]))
			"max_hp":
				player.max_hp += int(b["value"])
				player.hp = mini(player.hp + int(b["value"]), player.max_hp)
				player.hp_changed.emit(player.hp, player.max_hp)
			"suffix":
				player.attach_suffix(_codex_boon_suffix())
	# S29：发现度改写深渊起点——档数 1:1 折射为开局环盾，仅深渊局生效。
	# 零 rng：codex_boons() 只读派生、tier 为菜单预置，落点在 run_seed 之前。
	if Game.run_mode == "abyss" and abyss_tier > 0:
		player.shield_charges += boons.size()
	if _smoke:
		print("[SMOKE-CODEX-BOON] applied: %s" % str(boons.keys()))


## 铭刻词缀稳定派生：由图鉴发现集拼 key 走 stable_hash（同档同词缀，零 rng）
func _codex_boon_suffix() -> String:
	var sids: Array = Data.RELIC_SUFFIXES.keys()
	sids.sort()
	var key := ""
	for k in Game.CODEX_KINDS:
		# Sprint 19 §九-1：跳过 shrine —— 本批只加「发现集」这一层关系，不得让 shrine 发现度
		# 改变既有 boon 的开局铭刻词缀派生（否则老档 key 平白多 "shrine=|" → 跨版本基线漂移）。
		# 图鉴档是局外输入，该漂移不属 E1 违规，但属无意的既得结果变化，主动切断。
		if String(k) == "shrine":
			continue
		key += "%s=%s|" % [String(k), ",".join(Game.codex[k])]
	return String(sids[Game.stable_hash(key) % sids.size()])


func give_player_weapon(id: String) -> void:
	player.give_weapon(id)
	# T-C2：反超句「比它自己更疼」的倍数由 Data.WEAPON_SURPASS_RATIO／BOSS_PULSE_BASE 实算派生，
	# ⛔ 手写百分比——写死就会和 DEFS 的 dmg/interval 漂移，C3 断言绿而屏上句子假。
	hud.flash_toast("获得 %s（Q 切换）%s" % [Weapons.DEFS[id]["name"], Weapons.surpass_note(id)])
	Game.sfx("secret")


func give_player_relic(id: String) -> void:
	Relics.apply(id, self)
	# 同上：mx_resocore 解锁后共鸣只由残响计数
	if not player.has_resocore:
		add_resonance(1)
	_milestone("first_relic")
	var r: Dictionary = Relics.by_id(id)
	hud.flash_toast("遗物：%s — %s" % [r["name"], r["desc"]])
	Game.sfx("powerup", 1.15)


## SMOKE：发现相邻未揭示秘密房/超级秘密房就逐帧逐个炸开（走真实 explode→bomb_hit→reveal 链路）
func _smoke_secret_tick() -> void:
	# SPR100 票4 件③：本函数已搬物理拍・取样门若**仍吃 `_smoke_frame`（画面帧号）**＝每拍只看一次・
	#   而 idle:phys 实测 2.1～2.4・大部分 180 的倍数会被**跳过**＝把帧率依赖从时长挪到相位（在册
	#   旧病形＝本文件 `_process` 里裁-234 那段换算注释）・故门的**钟**跟着搬、模数 180 逐字不动。枚数账（TBUD=1500）：
	#   旧 19 枚（3467//180）・新 8 枚（1500//180）・两枚俱实测（s100f_pre 与 s100f p1）・见简报 §四。
	if _smoke and OS.get_environment("SMOKE_DUMP") != "" and Engine.get_physics_frames() % 180 == 0:
		print("[SMOKE-DOORS] props=%d n=%d %s state=%s pos=%s" % [get_tree().get_nodes_in_group("props").size(), _doors.size(),
			_doors.map(func(d): return [d.dir, d.locked]), room_state, player.global_position.round()])
	if not _smoke or dungeon == null:
		return
	if room_state != "cleared" or _transitioning:
		return
	for dir in Dungeon.DIRS:
		var nc: Vector2i = dungeon.current + dir
		if not dungeon.rooms.has(nc):
			continue
		var r: Dictionary = dungeon.room(nc)
		var rk: String = String(r.get("kind", ""))
		# 一帧只炸一面墙：reveal_secret 会重建房间，同帧连炸会产生重复门节点
		if (rk == "secret" or rk == "super_secret") and not bool(r.get("revealed", false)) \
				and not _secret_bombed_dirs.has(dir):
			_secret_bombed_dirs[dir] = true
			var pos := Vector2(ARENA_W * TILE * 0.5, 12)
			match dir:
				Vector2i(0, 1): pos = Vector2(ARENA_W * TILE * 0.5, ARENA_H * TILE - 12)
				Vector2i(-1, 0): pos = Vector2(12, ARENA_H * TILE * 0.5)
				Vector2i(1, 0): pos = Vector2(ARENA_W * TILE - 12, ARENA_H * TILE * 0.5)
			explode(pos, 58.0, 3.0, false)
			print("[SMOKE] bombed secret wall dir=", dir, " kind=", rk)
			return


func _smoke_shop_tick() -> void:
	if not _smoke or _shop_bought:
		return
	if dungeon and dungeon.room(dungeon.current).get("kind") == "shop" and Game.time > 2.0:
		for c in entities.get_children():
			if c is ShopStand and not c.sold:
				c._try_buy()
				_shop_bought = true
				print("[SMOKE] bought shop item: ", c.kind)
				break


## HUD B 连带修（作者 12-11 点单）：选卡面板的**真实**可见态。
## 外层 `upgrade_panel` 是 CanvasLayer，全仓从没写过它的 `visible`（默认恒 true），
## 旧写法 `if upgrade_panel.visible: return` ⇒ 生产里 Esc 永远开不了暂停页，不只是选卡时。
## 真标志在面板内部：upgrade_panel.gd:22 `_root: Control`，:31 关 :162 开 :274 选完关。
## 走 `get()` 动态取：`upgrade_panel` 在本文件声明为 CanvasLayer（:95），跨脚本取不到私有成员。
func _upgrade_panel_open() -> bool:
	if upgrade_panel == null or not is_instance_valid(upgrade_panel):
		return false
	var r: Variant = upgrade_panel.get("_root")
	return r is Control and (r as Control).visible


func toggle_pause() -> void:
	if _upgrade_panel_open() or _game_over or _transitioning:
		return
	var p := not get_tree().paused
	get_tree().paused = p
	# 🔴 S47-R 件一（作者 12-11 目视点单）：菜单暂停页在台时，HUD 那套暂停浮层**整体不出**。
	# 旧写法同时开两套：`hud.set_paused(p)` 亮 hud.gd:278-285 的 holder（0.62 遮罩＋「已暂停」＋「Esc 继续」），
	# `menu.show_page("pause")` 又盖 menu.gd:34-37 的 _shade（alpha 0.93・layer 200 压 HUD layer 10）——
	# HUD 那套被压成一行残影（作者原屏约 (640,395) 的「Esc 继续」）。压暗由菜单页自己的 _shade 承担・⛔ 再叠 HUD 遮罩。
	# SMOKE 趟（menu == null 或 _smoke）菜单页不开・HUD 浮层照旧＝既有断言口径一字未改。
	var menu_page := menu != null and not _smoke
	hud.set_paused(p and not menu_page)
	if menu_page:
		menu.show_page("pause" if p else "")


## 回主菜单：重载场景，新场景的菜单层会显示主菜单
## 主动退出 = 弃局：不结算，但引导加成照常递减（§10.3）
func to_main_menu() -> void:
	if OS.get_environment("SMOKE_META_QUIT") != "":
		print("[SMOKE-META] quit estimate=%d reason=%s" % [quit_estimate(), "confirm"])
	get_tree().paused = false
	_tick_boost_once()
	get_tree().reload_current_scene()


func _on_player_died() -> void:
	if _game_over:
		return
	_game_over = true
	_clear_k3_borrow_fx()
	_clear_life_borrow_state()
	Game.playing = false
	Game.sfx("player_die")
	add_shake(Game.SHAKE_PLAYER_DIED)
	# 结算必须在任何 Game.reset() 之前取数：reset 只发生在 _ready / SMOKE 定时器 / restart
	var settle_text := _settle_meta()
	hud.game_over(settle_text)
	if _smoke:
		print("[SMOKE] player died — floor=%d kills=%d t=%.1f" % [Game.floor_num, Game.kills, Game.time])
		if _smoke_controller_mode == "campaign_real":
			# SPR74 票1・实战局死亡＝终局：⛔ smoke 自动重开（reload 会重跑新一局），死因现场随本行＋该房 stall dump 上账
			print("[SMOKE-CAMPAIGN-REAL] death_ctx kind=%s alive=%d pos=%s" % [
				String(dungeon.room(dungeon.current).get("kind", "")) if dungeon != null else "?",
				_smoke_alive_enemies(), str(player.global_position.round())])
			_smoke_controller_finish("CAMPAIGN-REAL", "died floor=%d kills=%d t=%.1f" % [
				Game.floor_num, Game.kills, Game.time])
			return
		Game.safe_delay(1.0, self, false, func() -> void: Game.reset(); get_tree().reload_current_scene())


## 本局结算统计（死亡结算与「主动退出预计损失」共用同一份口径）
func _run_stats() -> Dictionary:
	var stats := {
		"diamonds": Game.run_diamonds_earned, "kills": Game.kills,
		"max_floor": Game.max_floor, "time": Game.time, "score": Game.score,
	}
	var override := OS.get_environment("SMOKE_META_SETTLE_STATS")
	if override != "":
		for part in override.split(","):
			var kv := String(part).split("=")
			if kv.size() != 2:
				continue
			var k := String(kv[0]).strip_edges()
			var v := String(kv[1]).strip_edges()
			match k:
				"diamonds": stats["diamonds"] = int(v)
				"kills": stats["kills"] = int(v)
				"max_floor": stats["max_floor"] = int(v)
				"time": stats["time"] = float(v)
				"score": stats["score"] = int(v)
		print("[SMOKE-META-EXTRA] settle stats overridden=%s" % override)
	return stats


## 主动退出确认框显示的「本局将损失约 N 结晶」；与 §3.1 经济公式同源
func quit_estimate() -> int:
	return Meta.payout(_run_stats())


## 一局只递减一次引导加成：死亡结算里已递减，回主菜单 / 重开不得再减一次
func _tick_boost_once() -> void:
	if _boost_ticked:
		return
	_boost_ticked = true
	Game.meta_boost_tick()


## E8″ 受控计数探针：固定次数调用三个抽卡入口，两档（默认 / all）计数必须逐字相同
func _smoke_rngcount_probe() -> void:
	Upgrades.rng_draws = 0
	Relics.rng_draws = 0
	Weapons.rng_draws = 0
	for i in 20:
		Upgrades.roll(3)
		Relics.roll(2)
		Weapons.random_unlocked()
	# S38 T-K K3：攻击动作侧的抽取入口以前看不见。近战这一路走 `_melee_probe_swing`，
	# 🔴 两档（默认／全解锁）逐字相同的**依据**是它的守恒复算：每次有效挥击恒 1 抽，
	#    与解锁表、`crit_chance`（探针内归零，只消结果不消抽取）、弹匣加成、敌人在否都无关。
	#    ⛔ 把 `melee=` 做成"读自报计数器"就完事——那等于让被测方自己出具体检报告。
	var mp := _melee_probe_swing("ml_cleaver", 3)
	print("[SMOKE-META-EXTRA] rng count upgrades=%d relics=%d weapons=%d melee=%d" % [
		Upgrades.rng_draws, Relics.rng_draws, Weapons.rng_draws, int(mp.get("draws", -1))])
	# 🔴 两档必须**两行都真跑真打**：⛔ 只跑默认档然后声称"全解锁档同理"——那是把结论写进前提。
	#    full 档按最坏值压上近战可能读到的三个解锁位（crit_chance / crit_boom / mag_bonus）。
	#    比对的是**去掉档名标签后的正文**：⛔ 拿整行相等当判据，标签自己就会让它恒假（第一版就是这么红的）。
	var body_a := _melee_tier_probe("default")
	var body_b := _melee_tier_probe("full")
	Dev.check(body_a == body_b, "meta",
		"V-E1b 两档不逐字相同：默认[%s] 全解锁[%s]" % [body_a, body_b])
	print("[SMOKE-META-EXTRA] rng melee tier=default %s" % body_a)
	print("[SMOKE-META-EXTRA] rng melee tier=full %s" % body_b)


## K3 的单档近战抽取探针（`_smoke_rngcount_probe` 用），返回**不含档名**的正文。
## 只碰这三个字段、跑完即还原，⛔ 在这里做整套"全解锁模拟"（那会把 apply 链路的账混进抽取守恒里，
## apply 有它自己的门 `_meta_apply_test`）。
func _melee_tier_probe(tier: String) -> String:
	var pl = player
	if pl == null or not is_instance_valid(pl):
		return "UNAVAILABLE（player 无效）"
	var s_crit := float(pl.crit_chance)
	var s_boom := bool(pl.crit_boom)
	var s_bonus := int(pl.mag_bonus)
	if tier == "full":
		pl.crit_chance = 0.95
		pl.crit_boom = true
		pl.mag_bonus = 3
	var r: Dictionary = _melee_probe_swing("ml_cleaver", 3)
	pl.crit_chance = s_crit
	pl.crit_boom = s_boom
	pl.mag_bonus = s_bonus
	return "swings=%d draws=%d state_ok=%s enemies=%d" % [
		int(r.get("swings", -1)), int(r.get("draws", -1)),
		str(r.get("state_ok", false)), int(r.get("enemies", -1))]


## S38 T-K K1／T-N：近战挥击探针的**唯一**入口——装枪 → 同步挥 count 次 → 与独立复算对账 → 原样还原。
## 🔴 四件事必须在这里一次做完，⛔ 让每个探针各写一套（各写一套＝各留一种污染面）：
##    ①快照/还原玩家状态（双槽、弹匣、三个计时器、暴击率、准星、`Game.rng.state`、两个近战计数器），
##      探针跑完世界要回到进来之前的样子，否则后面每一条门都在测自己的残留；
##    ②ground truth 用**独立复算**：拿快照 state 起一台 scratch RNGPCG 推进实测挥次数再比 state。
##      ⛔ 拿 `melee_rng_draws` 的自报数当证据——那是被测方自己的账本，自报只能证明它没改自己的数；
##    ③弹匣给 count+1：⛔ 让循环里出现 `_start_reload()` 那条零抽取分支（V-C1 的口径），
##      混进来守恒账就变成「守恒 + 一次过载」的糊账；
##    ④crit 归零只消**结果**不消**抽取**（HP-2 说的正是抽取与结果无关）：全解锁档带着 mx_critboom 时
##      一次暴击会在扇形里 `explode()`，那会把别处的 rng 消费混进近战账，两档也就无从逐字比对。
func _melee_probe_swing(id: String, count: int) -> Dictionary:
	var pl = player
	if pl == null or not is_instance_valid(pl):
		return {"ok": false, "why": "player 无效或未入树"}
	if not Weapons.DEFS.has(id):
		return {"ok": false, "why": "DEFS 无 %s" % id}
	if count < 1:
		return {"ok": false, "why": "count=%d < 1（零次挥击的守恒断言恒真）" % count}
	var s_slots: Array = pl.weapon_slots.duplicate(true)
	var s_slot := int(pl.slot)
	var s_mags: Dictionary = pl.slot_mags.duplicate(true)
	var s_reload := float(pl._reload_t)
	var s_cd := float(pl._fire_cd)
	var s_swap := float(pl._swap_t)
	var s_crit := float(pl.crit_chance)
	var s_aim: Vector2 = pl._aim
	var s_state := int(Game.rng.state)
	var s_sw := Player.melee_swings
	var s_dr := Player.melee_rng_draws
	var n_before := 0
	for e in get_tree().get_nodes_in_group("enemies"):
		if is_instance_valid(e) and not e.dead:
			n_before += 1
	pl.give_weapon(id)
	pl.slot_mags[id] = count + 1
	pl._reload_t = 0.0
	pl._swap_t = 0.0
	pl._aim = Vector2.RIGHT
	pl.crit_chance = 0.0
	for i in count:
		pl._swing()
	var d_sw := Player.melee_swings - s_sw
	var d_dr := Player.melee_rng_draws - s_dr
	var mag_left := int(pl.slot_mags.get(id, -1))
	var oracle := RandomNumberGenerator.new()
	oracle.state = s_state
	for i in count:  # 🔴 复算次数取请求值 count，⛔ 取 d_sw（实现自报数）：实现连挥击计数一起不涨时这条神谕会退化成同源自比较，#48 已实测漏抓过刀9
		oracle.randf()
	var state_ok := int(Game.rng.state) == int(oracle.state)
	# 还原：rng 流、玩家状态、计数器账本三样一起退回，探针不留痕
	Game.rng.state = s_state
	pl.weapon_slots = s_slots
	pl.slot = s_slot
	pl.slot_mags = s_mags
	if not s_mags.has(id):
		# give_weapon 写进来的探针键：⛔ 留在表里＝下一局 mag() 读到上一把探针的余弹
		pl.slot_mags.erase(id)
	pl._reload_t = s_reload
	pl._fire_cd = s_cd
	pl._swap_t = s_swap
	pl.crit_chance = s_crit
	pl._aim = s_aim
	Player.melee_swings = s_sw
	Player.melee_rng_draws = s_dr
	pl.weapon_changed.emit(pl.weapon_slots, pl.slot)
	pl.mag_changed.emit(pl.mag(), pl.mag_cap())
	return {"ok": true, "id": id, "count": count, "swings": d_sw, "draws": d_dr,
		"state_ok": state_ok, "mag_left": mag_left, "enemies": n_before}


# ---------------- Sprint 38 B1：非弹幕形态族运行期探针（SMOKE_MELEE） ----------------
## 观测面纪律（🔴 三条，⛔ 事后觉得"差不多"就拆掉）：
##    ①伤害一律取 `hp` 差额，⛔ 取 `Game.damage_number` 的文本——那条走 `str(int(amount))`
##      （game_state.gd 的 damage_number），0.54 与 0.6 会被截成同一个数，V-B6／V-D3 的账就废了；
##    ②`Game.rng.state` 每次挥击前钉回 `_ML_STATE0`，⛔ 拿上一段的落点当下一段的起点——
##      那样 Δstate 跨摆位不可比，V-E2「命中 0／1／5 个抽取相同」根本无从判；
##    ③敌人一律 `speed=0 / dmg=0 / hp=1e9` 且几何段**同步**挥击：AI 每物理帧把 `_face` 改成指向玩家
##      （slug.gd `_physics_process` 里那句），V-B6／V-B7 要的正是"我指定的朝向"，中间隔一帧这两条自己就失效。
## 三段异步（C2 复位／C4 切换窗／D4 反向弹幕）各自 await，且全程把 `_spawn_cd` 顶高——
## 🔴 ⛔ 让刷怪插进几何段：那会把"探针摆的靶"和"房间生成的活物"混进同一个扇形，命中数就不是断言了。
## 🔴 卫生规则（主理人核验 §一，V-H #2）：`declared` 必须是**循环展开后的实数**，
##    ⛔ 写成"调用点数 × 猜测条目数"；循环集合一变（例：`_ML_BASE3` 3→4 条会 +2）就同步改这里，
##    实跑数不符时探针末尾那条自校验会直接红，不会静默漏断言。
##    87（B1 首轮）→ 88（A3x）→ 91（D5 三条）→ 94（C2c 三条：主理人 §十一.2 记的是 +2，
##    编程侧多加了「give_weapon 确实执行」那条反证——⛔ 没有它，"捡武器"这条路一旦静默失败，
##    "旧复位不生效"会因为"根本没发生任何事"而假绿。偏差已在交付报告里向主理人点明）。
const _ML_DECLARED := 92   # SPR44 裁-164：原 94，删 C3 两条（规则已被裁-112 取消）
const _ML_STATE0 := 20261118
# V-A3 基准值（口径表逐字）：[dmg, reach, arc_deg, interval, mag, reload]
const _ML_BASE3 := {
	"ml_cleaver": [1.80, 46.0, 110.0, 0.55, 4.0, 0.9],
	"sp_thorn": [2.40, 78.0, 42.0, 0.72, 3.0, 1.1],
	"sh_bulwark": [1.20, 34.0, 150.0, 0.90, 3.0, 1.3],
}
const _ML_OUTSIDE_FIELDS := ["count", "spread", "speed", "life", "pierce", "explosive"]

var _ml_checked := 0
var _ml_enemies: Array = []


func _ml_assert(ok: bool, nn: String, measured, expect) -> void:
	_ml_checked += 1
	var m := str(measured)
	var e := str(expect)
	Dev.check(ok, "melee", "%s | measured=%s expect=%s" % [nn, m, e])
	print("[SMOKE-MELEE] #%02d %s measured=%s expect=%s ok=%s" % [_ml_checked, nn, m, e, str(ok)])


func _ml_close(a: float, b: float) -> bool:
	return absf(a - b) < 0.001


## 清空敌人组：⛔ queue_free——那要等一物理帧，下一段摆位会把旧敌人一起算进扇形
func _ml_clear() -> void:
	for e in get_tree().get_nodes_in_group("enemies"):
		if is_instance_valid(e):
			e.free()
	_ml_enemies = []


## 摆位工具（V-B 说的"极坐标靶"）。⛔ 走 spawn_slug：它会 mark_codex（污染图鉴档）、
## 按楼层缩放 hp、还会 clamp 到场外——本探针要的是"我放的坐标就是它所在的坐标"。
func _ml_place(variant: String, r: float, ang_deg: float, face := "right") -> Slug:
	var pl = player
	return _ml_place_at(variant, pl.global_position + Vector2.from_angle(deg_to_rad(ang_deg)) * r, face)


func _ml_place_at(variant: String, pos: Vector2, face: String) -> Slug:
	var pl = player
	var e := SlugScript.new()
	entities.add_child(e)
	e.setup(variant, 0, 1, "")
	e.global_position = pos
	e.speed = 0.0
	e.dmg = 0
	e.hp = 1.0e9
	e.max_hp = 1.0e9
	if face == "player":
		e._face = (pl.global_position - pos).normalized()
	elif face == "away":
		e._face = (pos - pl.global_position).normalized()
	else:
		e._face = Vector2.RIGHT
	_ml_enemies.append(e)
	return e


## 装备：直接写三样（slots / slot / slot_mags）。⛔ 用 give_weapon——它会把 `_reload_t` 归零、
## 按当前灾祸系数灌满配额，V-C 那组要的是"配额从第 1 发起算"的可控起点。
func _ml_equip(id: String, mag_left: int) -> void:
	var pl = player
	var keys: Array = pl.slot_mags.keys()
	for k in keys:
		pl.slot_mags.erase(k)
	pl.weapon_slots[0] = id
	pl.weapon_slots[1] = ""
	pl.slot = 0
	pl.slot_mags[id] = mag_left
	pl._reload_t = 0.0
	pl._fire_cd = 0.0
	pl._swap_t = 0.0
	pl._aim = Vector2.RIGHT
	# 🔴 三个「会改基准值的基准值」在这里钉死：`mag_cap_of` 折 `mag_bonus`（V-C3 的 floor(4×0.5)=2
	#    只有在 bonus=0 时才是那个数）、`skill_active()` 一真就整条免配额（V-C1 直接失效）、
	#    crit 两开关决定 V-D2/D3 走不走爆炸分支。跑完由 `_ml_restore_stats` 还原。
	pl.mag_bonus = 0
	ling_mult = 1.0
	pl.skill_t = 0.0
	pl.crit_chance = 0.0
	pl.crit_boom = false
	# 🔴 实测教训（首轮 8 条红）：⛔ 假定 SMOKE 局的乘区是 1.0——本文件 `_ready` 的烟雾台架在
	#    `SMOKE=1` 时就把 `bullet_dmg_mult` 拍到 10.0（见上面 game_main 开头那段 dev 火力钩），
	#    于是 V-B1 的「阔刃一刀 1.8」实测 18.0、V-B6 的 0.54 实测 5.4。绝对伤害断言一律先把
	#    乘区钉成 1.0，需要倍率的条目（V-D1）用 `_ml_shot` 的 `mods` 在装备**之后**显式施加，
	#    跑完由 `_ml_restore_stats` 还原。`stats0` 打印行是对账用的原始值。
	pl.damage_mult = 1.0
	pl.bullet_dmg_mult = 1.0


func _ml_stats() -> Dictionary:
	var pl = player
	return {"dmg_mult": float(pl.damage_mult), "bdmg": float(pl.bullet_dmg_mult),
		"bscale": float(pl.bullet_scale), "crit": float(pl.crit_chance), "boom": bool(pl.crit_boom),
		"chain": float(pl.chain_chance), "poison": float(pl.poison_chance), "fire": bool(pl.set_fire),
		"frost": float(pl.frost_chance), "bounce": int(pl.bounce_count), "pierce": int(pl.pierce_bonus),
		"cap_mult": float(ling_mult), "mbonus": int(pl.mag_bonus),
		"auto": bool(pl.autopilot), "skill": float(pl.skill_t)}


func _ml_restore_stats(s: Dictionary) -> void:
	var pl = player
	pl.damage_mult = float(s["dmg_mult"])
	pl.bullet_dmg_mult = float(s["bdmg"])
	pl.bullet_scale = float(s["bscale"])
	pl.crit_chance = float(s["crit"])
	pl.crit_boom = bool(s["boom"])
	pl.chain_chance = float(s["chain"])
	pl.poison_chance = float(s["poison"])
	pl.set_fire = bool(s["fire"])
	pl.frost_chance = float(s["frost"])
	pl.bounce_count = int(s["bounce"])
	pl.pierce_bonus = int(s["pierce"])
	ling_mult = float(s["cap_mult"])
	pl.mag_bonus = int(s["mbonus"])
	pl.autopilot = bool(s["auto"])
	pl.skill_t = float(s["skill"])


## 一次「摆位 → 钉 state → 同步挥一击 → 取 hp 差额」的最短路径。
## spots = [[r, Δθ], ...]；Δθ 是相对 `_aim`（本探针一律把 `_aim` 钉在世界角 0°）的夹角。
func _ml_shot(id: String, spots: Array, face := "right", variant := "goblin", mag_left := 99,
		crit := 0.0, boom := false, mods := {}) -> Dictionary:
	var pl = player
	_ml_clear()
	var before: Array = []
	for s in spots:
		before.append(_ml_place(variant, float(s[0]), float(s[1]), face).hp)
	_ml_equip(id, mag_left)
	pl.crit_chance = crit
	pl.crit_boom = boom
	var pre_mods := {}
	for k in mods:
		pre_mods[k] = pl.get(String(k))
		pl.set(String(k), mods[k])
	Game.rng.state = _ML_STATE0
	var sw0 := Player.melee_swings
	var dr0 := Player.melee_rng_draws
	pl._swing()
	var deltas: Array = []
	for i in _ml_enemies.size():
		deltas.append(float(before[i]) - float(_ml_enemies[i].hp))
	# N-5（主理人核验 §九）：`mods` 用完**就地**还原。旧写法把 `bullet_scale=3.0` 一路留到探针末尾的
	# `_ml_restore_stats`，中途任何提前 return／崩掉都会把脏倍率漏给后面的探针段（跨探针隐性污染）。
	for k in mods:
		pl.set(String(k), pre_mods[k])
	return {"deltas": deltas, "swings": Player.melee_swings - sw0,
		"draws": Player.melee_rng_draws - dr0, "state": int(Game.rng.state)}


func _ml_count_bullets() -> int:
	var n := 0
	for c in entities.get_children():
		if c is Bullet:
			n += 1
	return n


## 切出某个脚本里一个函数体的源码段（剥掉注释行，⛔ 让"禁止事项写在注释里"被当成命中）。
## 🔴 V-B9 的自证与 V-D5 的源码级判据**共用这一份**（主理人核验 §五："两处逻辑同源，别各修各的"），
##    手法与 `validate.gd` 切 `_swing()` 段一致。段取空/取错会让上游断言退化成"空串==空串"的恒真比较，
##    ⇒ 凡是用它做判据的条款都必须配一条**段本体反证**（长度＋一个必然在场的 token）。
func _ml_src_segment(path: String, head: String) -> String:
	var seg := ""
	var in_fn := false
	for ln in FileAccess.get_file_as_string(path).split("\n"):
		var s := String(ln)
		if s.begins_with(head):
			in_fn = true
			continue
		if in_fn and s.begins_with("func "):
			break
		if in_fn and not s.strip_edges().begins_with("#"):
			seg += s + "\n"
	return seg


## V-D5 专用：主动遗物的**可观测效果字段**快照。
## 🔴 主理人核验 §五 明令：⛔ 拿 `_ml_stats()` 或 `slot_mags` 凑数——那张表全是玩家乘区，
##    与遗物无关，凑出来的就是恒真断言。`orbit` 一栏顺带当"计时确实在推进"的在场证据
##    （环盾轨道节点只由 `_tick_relic_shield()` 建，帧不推进就永远是 false）。
func _ml_relic_state() -> Dictionary:
	var pl = player
	return {
		"cd_orb": float(pl.active_relic_cds.get("orb_shield", 0.0)),
		"cd_dash": float(pl.active_relic_cds.get("dash_dodge", 0.0)),
		"cd_volley": float(pl.active_relic_cds.get("volley_burst", 0.0)),
		"cd_toxic": float(pl.active_relic_cds.get("toxic_freeze", 0.0)),
		"shield_t": float(pl.relic_shield_t),
		"suppress_t": float(pl.relic_suppress_t),
		"orbit": pl._relic_shield_orbit != null and is_instance_valid(pl._relic_shield_orbit),
	}


## V-D5 专用：把主动遗物计时推到"活着"的状态，跑 4 个物理帧，其中 `with_swing` 决定每帧前是否
## 真挥一击；返回**相对衰减**。两条轨迹的差值＝"近战额外吃掉了多少遗物计时"。
## 🔴 用「同帧数空转」当对照，⛔ 去预测精确帧数——`physics_frame` 信号与 `player._physics_process`
##    的先后有一帧抖动面，绝对帧数断言会抖出假红；对照法只依赖"两趟走了同样多的帧"。
##    ⚠️ 本函数会 await，只能在异步段调；`_ml_equip` 已把 `crit_boom/skill/mag` 钉死 ⇒ 挥击不会
##    引出爆炸、换弹或子弹，观测面干净。
func _ml_relic_decay(with_swing: bool) -> Dictionary:
	var pl = player
	_ml_clear()
	_ml_equip("sh_bulwark", 99)
	pl.active_relic_cds = {"orb_shield": 9.0, "dash_dodge": 6.0, "volley_burst": 12.0, "toxic_freeze": 10.0}
	pl.relic_shield_t = 5.0
	pl.relic_suppress_t = 4.0
	var a := _ml_relic_state()
	for i in 4:
		if with_swing:
			pl._swing()
		await get_tree().physics_frame
	var b := _ml_relic_state()
	var out := {}
	for k in a:
		out[k] = bool(b[k]) if k == "orbit" else float(a[k]) - float(b[k])
	return out


func _ml_wait_frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


## 主探针：V-A3／V-B1..B9／V-C1..C4／V-D1..D4／V-E1..E5 逐条对号。
func _smoke_melee_probe() -> void:
	_ml_checked = 0   # R7 §15.1.4 入口复位：双驱动下 checked 翻倍会假红（对照 _ct/_s31/_s32/_scl）
	var pl = player
	if pl == null or not is_instance_valid(pl) or not Game.playing:
		Dev.err("melee", "SMOKE_MELEE 前置不成立：player=%s playing=%s（整条探针未跑，⛔ 记 PASS）" % [
			str(pl != null), str(Game.playing)])
		return
	var st0 := _ml_stats()
	var s_spawn := _spawn_cd
	var s_swings := Player.melee_swings
	var s_draws := Player.melee_rng_draws
	_spawn_cd = 1.0e9		# 异步段防刷怪混进扇形（跑完还原）
	_ml_clear()
	# 开局乘区如实打印：绝对伤害断言的基准是"钉成 1.0 之后"，这条是给人看的对账行
	print("[SMOKE-MELEE] stats0 dmg_mult=%.3f bdmg=%.3f bscale=%.3f crit=%.2f boom=%s mbonus=%d capmult=%.2f auto=%s" % [
		st0["dmg_mult"], st0["bdmg"], st0["bscale"], st0["crit"], st0["boom"],
		st0["mbonus"], st0["cap_mult"], st0["auto"]])

	# ── V-A3｜表值与规格外字段 ───────────────────────────────────────────────
	for id in _ML_BASE3:
		var d: Dictionary = Weapons.DEFS[id]
		var got: Array = [float(d["dmg"]), float(d["reach"]), float(d["arc_deg"]),
			float(d["interval"]), float(d["mag"]), float(d["reload"])]
		_ml_assert(str(got) == str(_ML_BASE3[id]), "A3 钉值(实稿§3.2/3.4/3.5) %s" % id, got, _ML_BASE3[id])
		var found := ""
		for f in _ML_OUTSIDE_FIELDS:
			if d.has(f):
				found += f + " "
		_ml_assert(found == "", "A3 规格外字段 %s" % id, found, "（无）")
	# A3x｜第四把 melee 的**存在性**断言（主理人裁定 §四.2）：`ml_needler` 的数值属配平域、主理人不预先钉，
	# ⇒ ⛔ 不进 `_ML_BASE3`（那等于让探针把编程侧的配平当规格，以后调它数值必红得没道理）。
	# 它只由静态门 `_check_weapon_kinds()` 守形式不变量（reach>0／arc_deg∈(0,180]／interval>0／mag≥1／reload>0／无规格外字段）。
	_ml_assert(Weapons.DEFS.has("ml_needler"), "A3x ml_needler 在场（数值属配平域，主理人未钉）",
		Weapons.DEFS.has("ml_needler"), true)

	# ── V-E7／HP-6｜B1 阶段六把新 id **零获取途径**：DROP_POOL 一行不改 ⇒ 取模分母不变 ──
	for nid in ["ml_cleaver", "ml_needler", "sp_thorn", "sh_bulwark", "th_kunai", "wd_whisper"]:
		_ml_assert(not Weapons.DROP_POOL.has(nid), "E7 %s 不在 DROP_POOL（本批拿不到）" % nid,
			Weapons.DROP_POOL.has(nid), false)

	# ── V-B1／B2｜阔刃扇形边界（半角 55°、reach 46）───────────────────────────
	var r1 := _ml_shot("ml_cleaver", [[40.0, 0.0]])
	_ml_assert(_ml_close(float(r1["deltas"][0]), 1.80), "B1 r40 Δ0 恰一次全额", r1["deltas"][0], 1.80)
	for deg in [50.0, -50.0]:
		var rr := _ml_shot("ml_cleaver", [[40.0, deg]])
		_ml_assert(_ml_close(float(rr["deltas"][0]), 1.80), "B1 r40 Δ%s 命中" % str(deg), rr["deltas"][0], 1.80)
	for deg in [60.0, -60.0]:
		var rr := _ml_shot("ml_cleaver", [[40.0, deg]])
		_ml_assert(_ml_close(float(rr["deltas"][0]), 0.0), "B1 r40 Δ%s 不命中（半角 55）" % str(deg), rr["deltas"][0], 0.0)
	var r2 := _ml_shot("ml_cleaver", [[52.0, 0.0]])
	_ml_assert(_ml_close(float(r2["deltas"][0]), 0.0), "B2 r52 超 reach 不命中", r2["deltas"][0], 0.0)

	# ── V-B3｜多目标各吃全额（⛔ 只打最近一只是 spear 的语义）──────────────────
	var r3 := _ml_shot("ml_cleaver", [[40.0, 0.0], [40.0, 20.0], [40.0, -20.0]])
	for i in 3:
		_ml_assert(_ml_close(float(r3["deltas"][i]), 1.80), "B3 第%d只全额" % (i + 1), r3["deltas"][i], 1.80)

	# ── V-B4｜荆刺窄扇（半角 21°、reach 78）＋ 同距命中数不多于阔刃 ─────────────
	for deg in [15.0, -15.0]:
		var rr := _ml_shot("sp_thorn", [[70.0, deg]])
		_ml_assert(_ml_close(float(rr["deltas"][0]), 2.40), "B4 荆刺 r70 Δ%s 命中" % str(deg), rr["deltas"][0], 2.40)
	for deg in [25.0, -25.0]:
		var rr := _ml_shot("sp_thorn", [[70.0, deg]])
		_ml_assert(_ml_close(float(rr["deltas"][0]), 0.0), "B4 荆刺 r70 Δ%s 不命中（半角 21）" % str(deg), rr["deltas"][0], 0.0)
	# 🔴 同距比较必须落在**两把都够得着**的距离上：首轮我拿 r=70（荆刺的 reach）比，阔刃 reach=46
	#    当然 0 命中，于是"荆刺≤阔刃"测成 1≤0——那是我把摆位距离写错，不是实现错。
	#    Δ=±30° 在阔刃半角 55° 内、在荆刺半角 21° 外——正是这条设计断言要的对照。
	var spots := [[40.0, 0.0], [40.0, 30.0], [40.0, -30.0]]
	var n_sp: Array = _ml_shot("sp_thorn", spots)["deltas"]
	var n_cl: Array = _ml_shot("ml_cleaver", spots)["deltas"]
	var hit_sp := 0
	var hit_cl := 0
	for i in 3:
		if float(n_sp[i]) > 0.0:
			hit_sp += 1
		if float(n_cl[i]) > 0.0:
			hit_cl += 1
	_ml_assert(hit_sp <= hit_cl and hit_sp == 1, "B4 同距命中数 荆刺≤阔刃（设计断言）",
		"%d<=%d" % [hit_sp, hit_cl], "1<=3")

	# ── V-B5｜稳壁命中带减速标记；未命中的不受影响（反证面）─────────────────────
	var r5 := _ml_shot("sh_bulwark", [[30.0, 0.0], [30.0, 80.0]])
	_ml_assert(_ml_close(float(_ml_enemies[0]._slow_mult), 0.6), "B5 命中者速度系数", _ml_enemies[0]._slow_mult, 0.6)
	_ml_assert(_ml_close(float(_ml_enemies[0]._slow_t), 1.2), "B5 命中者减速时长", _ml_enemies[0]._slow_t, 1.2)
	_ml_assert(_ml_close(float(_ml_enemies[1]._slow_mult), 1.0) and _ml_close(float(r5["deltas"][1]), 0.0),
		"B5 未命中者不受影响", "%s/%s" % [_ml_enemies[1]._slow_mult, r5["deltas"][1]], "1.0/0.0")

	# ── V-B6｜from_dir 是玩家→敌人单位向量 ⇒ 正面甲照常生效（这条是"近战没把减伤写废"的唯一证据）
	var r6a := _ml_shot("ml_cleaver", [[40.0, 0.0]], "player", "knight")
	_ml_assert(_ml_close(float(r6a["deltas"][0]), 0.54), "B6 盾骑士正面挨阔刃（armor 0.7）", r6a["deltas"][0], 0.54)
	var r6b := _ml_shot("ml_cleaver", [[40.0, 0.0]], "away", "knight")
	_ml_assert(_ml_close(float(r6b["deltas"][0]), 1.80), "B6 绕背全额", r6b["deltas"][0], 1.80)

	# ── V-B7｜spear 无视护甲 ＋ 旁路标志结算内清零（跨帧泄漏反证）───────────────
	var r7 := _ml_shot("sp_thorn", [[70.0, 0.0]], "player", "knight")
	_ml_assert(_ml_close(float(r7["deltas"][0]), 2.40), "B7 荆刺正面捅盾骑士＝全额", r7["deltas"][0], 2.40)
	_ml_assert(_melee_pierce_armor == false, "B7 结算后旁路标志已清零", _melee_pierce_armor, false)
	var kn: Slug = _ml_enemies[0]
	var hp_before := kn.hp
	var to_kn: Vector2 = (kn.global_position - pl.global_position).normalized()
	kn.take_damage(1.0, to_kn, false)		# 子弹路径调的就是这个入口（bullet.gd `_handle_hit`）
	_ml_assert(_ml_close(float(hp_before - kn.hp), 0.30), "B7 紧接下一次 take_damage 重新按 armor 减伤",
		hp_before - kn.hp, 0.30)

	# ── V-B8／V-A2｜无敌挥空仍算一次动作、零伤害事件；dead 目标不命中；一条子弹都不生成
	var kills0 := Game.kills
	var bul0 := _ml_count_bullets()
	var r8 := _ml_shot("ml_cleaver", [])
	_ml_assert(int(r8["swings"]) == 1 and int(r8["draws"]) == 1, "B8 空场挥击仍算一次动作",
		"%d/%d" % [r8["swings"], r8["draws"]], "1/1")
	_ml_assert(Game.kills == kills0, "B8 空场零伤害事件（kills 不变）", Game.kills, kills0)
	var dead_e := _ml_place("goblin", 40.0, 0.0)
	dead_e.dead = true
	var hp_dead := dead_e.hp
	_ml_equip("ml_cleaver", 99)
	pl._swing()
	_ml_assert(dead_e.hp == hp_dead, "B8 组内 dead==true 的敌人不命中", dead_e.hp, hp_dead)
	_ml_assert(_ml_count_bullets() == bul0, "A2 近战全程零 spawn_player_bullet（子弹节点数）",
		_ml_count_bullets(), bul0)

	# ── V-B9｜近战不破坏木箱／暗墙（实稿未授予）──────────────────────────────
	_ml_clear()
	var crate := CrateScript.new()
	crate.position = pl.global_position + Vector2(40.0, 0.0)
	entities.add_child(crate)
	_ml_equip("ml_cleaver", 99)
	for i in 3:
		pl._swing()
	_ml_assert(int(crate.hp) == 3, "B9 木箱在 reach 内挨三刀血量不变", crate.hp, 3)
	_ml_assert(crate.is_in_group("crates"), "B9 木箱确在 crates 组（反证：不是摆错位置所以没挨打）",
		crate.is_in_group("crates"), true)
	crate.free()
	# 暗墙同一断言（`secret_wall.gd` 只有 `bomb_hit()` 一条受伤入口，近战既不调它也不进 explode）
	var swall: Node2D = SecretWallScript.new()
	swall.position = pl.global_position + Vector2(40.0, 0.0)
	entities.add_child(swall)
	_ml_equip("ml_cleaver", 99)
	for i in 3:
		pl._swing()
	_ml_assert(int(swall.hp) == 1, "B9 暗墙挨三刀 hp 仍为 1（未被开）", swall.hp, 1)
	swall.free()
	# 🔴 反证面（⛔ 让 B9 停在"恒真"）：木箱／暗墙血量不变，可能只是因为"根本没扫到它们"——
	#    条款要的是"扫到了也不破坏"这层语义，所以另加一条源码级证据：`_swing` 函数体内
	#    不许出现破坏通路的目标组名／入口（crates / secret_walls / bomb_hit）。注释行剔除，
	#    ⛔ 让"禁止事项写在注释里"被当成命中。
	var swing_body := _ml_src_segment("res://scripts/player.gd", "func _swing(")
	_ml_assert(swing_body.length() > 200 and not swing_body.contains("crates") \
			and not swing_body.contains("secret_walls") and not swing_body.contains("bomb_hit"),
		"B9 自证·_swing 源码段存在（%d 行）且无破坏通路入口" % swing_body.count("\n"),
		"crates=%s secret_walls=%s bomb_hit=%s" % [swing_body.contains("crates"),
			swing_body.contains("secret_walls"), swing_body.contains("bomb_hit")],
		"false/false/false")

	# ── V-E1／E2／E5｜抽取守恒（ground truth＝独立复算，⛔ 只读自报计数器）────
	_ml_assert(Player.melee_rng_draws - s_draws == Player.melee_swings - s_swings,
		"E1 全程累计 draws==swings", "%d/%d" % [Player.melee_rng_draws - s_draws, Player.melee_swings - s_swings],
		"相等")
	var e2_zero: int = _ml_shot("ml_cleaver", [])["state"]
	var e2_one: int = _ml_shot("ml_cleaver", [[40.0, 0.0]])["state"]
	var e2_five: int = _ml_shot("ml_cleaver", [[40.0, 0.0], [40.0, 20.0], [40.0, -20.0], [30.0, 40.0], [30.0, -40.0]])["state"]
	_ml_assert(e2_one == e2_zero, "E2 命中 1 个与命中 0 个的 Δstate 相同", e2_one, e2_zero)
	_ml_assert(e2_five == e2_zero, "E2 命中 5 个与命中 0 个的 Δstate 相同", e2_five, e2_zero)
	# E5＋E1 的 200 次输入（含过载期无效输入）：mag=4 ⇒ 4 次有效 + 196 次无效
	_ml_clear()
	_ml_equip("ml_cleaver", 4)
	Game.rng.state = _ML_STATE0
	var sw1 := Player.melee_swings
	var dr1 := Player.melee_rng_draws
	for i in 200:
		pl._swing()
	var d_sw2 := Player.melee_swings - sw1
	var d_dr2 := Player.melee_rng_draws - dr1
	var oracle := RandomNumberGenerator.new()
	oracle.state = _ML_STATE0
	for i in 4:  # 🔴 次数由探针自钉（= 上面的 mag 配额 4，与 #47 的 expect 同源）；⛔ 取 d_sw2＝拿实现的自报数当独立复算，刀9 那种"连挥击计数一起不涨"的实现会让神谕退化成同源自比较（实测漏抓）
		oracle.randf()
	_ml_assert(d_sw2 == 4 and d_dr2 == 4, "E5 过载期无效输入不增计数（200 次输入 ⇒ 4 次有效）",
		"%d/%d" % [d_sw2, d_dr2], "4/4")
	_ml_assert(int(Game.rng.state) == int(oracle.state), "E1 200 次输入的 state 与复算一致",
		Game.rng.state, oracle.state)

	# ── V-D1／D2｜乘区与暴击（⛔ bullet_scale 参与；抽取次数不随暴击结果变）────
	var rd1 := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0, false, {"damage_mult": 1.5})
	_ml_assert(_ml_close(float(rd1["deltas"][0]), 2.70), "D1 damage_mult=1.5 同步放大", rd1["deltas"][0], 2.70)
	var rd1b := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0, false, {"bullet_dmg_mult": 1.5})
	_ml_assert(_ml_close(float(rd1b["deltas"][0]), 2.70), "D1 bullet_dmg_mult=1.5 同步放大", rd1b["deltas"][0], 2.70)
	var rd1c := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0, false, {"bullet_scale": 3.0})
	_ml_assert(_ml_close(float(rd1c["deltas"][0]), 1.80), "D1 bullet_scale 不参与近战伤害", rd1c["deltas"][0], 1.80)
	var rd2a := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 0.0)
	_ml_assert(_ml_close(float(rd2a["deltas"][0]), 1.80), "D2 crit_chance=0 永不暴击", rd2a["deltas"][0], 1.80)
	pl.crit_chance = 1.0
	var rd2b := _ml_shot("ml_cleaver", [[40.0, 0.0]], "right", "goblin", 99, 1.0)
	_ml_assert(_ml_close(float(rd2b["deltas"][0]), 3.60), "D2 crit_chance=1 必暴击（×2.0）", rd2b["deltas"][0], 3.60)
	_ml_assert(int(rd2a["draws"]) == int(rd2b["draws"]), "D2 暴击与否不改本次动作的 rng 消费数",
		"%d/%d" % [rd2a["draws"], rd2b["draws"]], "1/1")

	# ── V-D3｜致命共振在近战上的落点（参数逐字对齐 bullet.gd:119 那条）─────────
	# A＝被挥中的那只（暴击 3.6 ＋ 自家爆炸 2.16），B＝扇外 21px（只吃爆炸，衰减 1-0.4×21/42＝0.8）
	# ⚠️ crit 两开关必须在 `_ml_equip` **之后**写：那条装备路径会把它钉回 0（V-D2 的反面需要这个默认）。
	_ml_clear()
	var eA := _ml_place("goblin", 40.0, 0.0)
	var eB := _ml_place_at("goblin", eA.global_position + Vector2(21.0, 0.0), "right")
	var hpA := eA.hp
	var hpB := eB.hp
	_ml_equip("ml_cleaver", 99)
	pl.crit_chance = 1.0
	pl.crit_boom = true
	pl._swing()
	_ml_assert(_ml_close(float(hpA - eA.hp), 5.76), "D3 暴击目标＝近战全额＋自家爆炸", hpA - eA.hp, 5.76)
	_ml_assert(_ml_close(float(hpB - eB.hp), 1.728), "D3 扇外第二只吃的爆炸伤（系数 0.6×衰减 0.8）",
		hpB - eB.hp, 1.728)
	_ml_clear()
	var eC := _ml_place("goblin", 40.0, 0.0)
	var eD := _ml_place_at("goblin", eC.global_position + Vector2(21.0, 0.0), "right")
	var hpD := eD.hp
	_ml_equip("ml_cleaver", 99)
	pl.crit_chance = 0.0
	pl._swing()
	_ml_assert(_ml_close(float(hpD - eD.hp), 0.0), "D3 非暴击 ⇒ 无爆炸", hpD - eD.hp, 0.0)

	# ── V-D4｜近战一律不吃这六个钩子（挂上后总伤害不变）────────────────────────
	for hook in [["chain", 1.0], ["poison", 1.0], ["frost", 1.0], ["bounce", 4], ["pierce", 3]]:
		pl.set(String(hook[0]), hook[1])
		var rh := _ml_shot("ml_cleaver", [[40.0, 0.0]])
		_ml_assert(_ml_close(float(rh["deltas"][0]), 1.80), "D4 %s 挂上后近战伤害不变" % String(hook[0]),
			rh["deltas"][0], 1.80)
	pl.set("chain", 0.0)
	pl.set("poison", 0.0)
	pl.set("frost", 0.0)
	pl.set("bounce", 0)
	pl.set("pierce", 0)
	pl.set_fire = true
	var rf := _ml_shot("ml_cleaver", [[40.0, 0.0]])
	_ml_assert(_ml_close(float(rf["deltas"][0]), 1.80), "D4 set_fire 挂上后近战伤害不变", rf["deltas"][0], 1.80)
	pl.set_fire = false
	# 🔴 反向断言：⛔ 只测"近战不吃"就收工——那抓不住"为了近战不吃而把弹幕侧一起关掉"的改法。
	#    弹幕侧六个钩子各留一条源码在场证明（死数＝每串在 bullet.gd 恰 1 次），
	#    另配一条**真跑**的淬毒回归（下面 await 段），源码门与运行门分开标注。
	var bsrc := FileAccess.get_file_as_string("res://scripts/bullet.gd")
	for needle in ["pl.chain_chance > 0.0", "pl.poison_chance > 0.0", "pl.set_fire",
			"frost > 0.0", "bounce > 0", "pierce > 0"]:
		_ml_assert(bsrc.count(needle) == 1, "D4 反向·源码 bullet.gd 钩子仍在 [%s]" % needle,
			bsrc.count(needle), 1)

	# ── V-C1｜配额见底＝架式过载：第 5 次输入不结算、进 0.9s 过载、期间再输入不重置计时
	_ml_clear()
	var eX := _ml_place("goblin", 40.0, 0.0)
	_ml_equip("ml_cleaver", 4)
	for i in 4:
		pl._swing()
	var hpX := eX.hp
	var reload_seen := float(pl._reload_t)
	_ml_assert(_ml_close(reload_seen, 0.9), "C1 第 4 发打完进入 0.9s 过载", pl._reload_t, 0.9)
	pl._swing()
	_ml_assert(_ml_close(float(hpX - eX.hp), 0.0), "C1 第 5 次输入不结算伤害", hpX - eX.hp, 0.0)
	var mag_after := int(pl.mag())
	var t_after := float(pl._reload_t)
	pl._swing()
	_ml_assert(int(pl.mag()) == mag_after, "C1 过载期间再输入仍无效（配额不动）", pl.mag(), mag_after)
	_ml_assert(_ml_close(float(pl._reload_t), t_after), "C1 过载期间再输入不许重置计时", pl._reload_t, t_after)

	# ── V-C3｜**已按裁-164 删除**──────────────────────────────────────────────
	# 原断言测的是「灾祸旧 id（scarce_＋旧资源名，裁-112 前）把近战配额减半」这条规则（`ling_mult = 0.5` →
	# `mag_cap_of("ml_cleaver") == 2`）。裁-112 把灾祸改绑到**灵光回复量**、裁-163 删掉
	# `mag_cap_mult`，该规则**已不存在**——不是实现变了，是规则没了。
	# 🔴 删断言的依据＝「它测的规则被裁-112 取消」，⛔ 不是「断言红了就删」。
	# ⛔ C1 / C2 / C2b / C2c / S5 / `_ML_BASE3` V-A3 仍然不动（测的是近战架式配额本身）。

	# ── V-C4｜双槽满时捡新武器替换当前槽（give_weapon 现有语义，一行不改）───────
	_ml_equip("ml_cleaver", 4)
	pl.weapon_slots[1] = "sp_thorn"
	pl.give_weapon("sh_bulwark")
	_ml_assert(String(pl.weapon_slots[0]) == "sh_bulwark" and String(pl.weapon_slots[1]) == "sp_thorn",
		"C4 双槽满捡新武器＝替换当前槽", "%s/%s" % [pl.weapon_slots[0], pl.weapon_slots[1]],
		"sh_bulwark/sp_thorn")

	# ── 异步段：C2 复位／C2b 过载中切枪／C4 切换窗／E3 autopilot／D4 反向弹幕 ──────
	# 🔴 实测教训（#82 首轮红在 measured=0 expect=3）：烟雾台架把 `autopilot` 全程开着（见 stats0
	#    `auto=true`），await 的那几十帧里玩家会**自己开枪把配额吃掉**——于是"切过去的那把不被误灌"
	#    看起来像复位灌错了武器。异步段一律先关掉自动驾驶，E3 要的那段再单独打开（下面）。
	pl.autopilot = false
	_ml_clear()
	_ml_equip("ml_cleaver", 1)
	var eY := _ml_place("goblin", 40.0, 0.0)
	pl._swing()						# 第 1 发有效 → 配额见底 → 过载
	_ml_assert(float(pl._reload_t) > 0.0, "C2 过载已开启（await 前置）", pl._reload_t > 0.0, true)
	var waited := 0
	while pl._reload_t > 0.0 and waited < 240:
		await get_tree().physics_frame
		waited += 1
	_ml_assert(pl.mag() == pl.mag_cap_of("ml_cleaver"), "C2 过载结束自动复位配额（无需额外操作）",
		pl.mag(), pl.mag_cap_of("ml_cleaver"))
	_ml_assert(_ml_close(float(eY.hp), eY.max_hp) or eY.hp > 0.0, "C2 复位期间探针敌人未被打死",
		eY.hp > 0.0, true)
	# C2 边界态（口径 V-C2 右栏）：过载中切枪 ⇒ 切枪语义优先，且**复位必须落在起手那把**。
	# 🔴 这正是 `_start_reload()` 从"回调里取 cur_weapon()"改成"开始时钉 wid"的原因：
	#    旧写法在这里会把 thorn 的配额灌满、cleaver 永远停在 0（近战卡死在过载）。
	_ml_equip("ml_cleaver", 1)
	pl.weapon_slots[1] = "sp_thorn"
	pl.slot_mags["sp_thorn"] = 3
	pl._swing()							# 一发打空配额 → 进 0.9s 过载
	_ml_assert(float(pl._reload_t) > 0.0, "C2b 切枪前过载已开启", pl._reload_t > 0.0, true)
	pl.swap_weapon()
	_ml_assert(String(pl.cur_weapon()) == "sp_thorn" and _ml_close(float(pl._reload_t), 0.0),
		"C2b 过载中切枪：切枪语义优先（_reload_t 归零、当前槽变 thorn）",
		"%s/%.2f" % [pl.cur_weapon(), pl._reload_t], "sp_thorn/0.00")
	var waited0 := 0
	while float(pl.slot_mags["ml_cleaver"]) < 4.0 and waited0 < 240:
		await get_tree().physics_frame
		waited0 += 1
	_ml_assert(int(pl.slot_mags["ml_cleaver"]) == pl.mag_cap_of("ml_cleaver"),
		"C2b 延时复位落在起手那把（cleaver 回满 4）", pl.slot_mags["ml_cleaver"], 4)
	_ml_assert(int(pl.slot_mags["sp_thorn"]) == 3, "C2b 切过去的那把不被误灌（thorn 仍是 3）",
		pl.slot_mags["sp_thorn"], 3)
	# C2c（主理人核验 §八）：过载中**捡武器**。`give_weapon()` 把 `_reload_t` 清成 0 只是"看起来取消了换弹"，
	# 它在飞的 `safe_delay` 回调取消不了 ⇒ 旧武器照样被灌满（玩家白得一次复位）。修法＝`_reload_gen` 代数令牌。
	_ml_equip("ml_cleaver", 1)
	pl._swing()							# 打掉唯一一发 → 0.9s 过载 + 复位回调已在飞
	_ml_assert(int(pl.slot_mags["ml_cleaver"]) == 0 and float(pl._reload_t) > 0.0,
		"C2c 前提守卫·阔刃配额见底且复位确已在飞（令牌已发，⛔ 验效果）",
		"%s/%s" % [pl.slot_mags["ml_cleaver"], pl._reload_t > 0.0], "0/true")
	pl.give_weapon("sp_thorn")			# 清 _reload_t ＋ 令牌 +1 ⇒ 旧回调必须自己认账失效
	var waited5 := 0
	while waited5 < 120:				# 远超 reload 0.9s（约 54 帧）：给了旧回调充分的落地机会
		await get_tree().physics_frame
		waited5 += 1
	_ml_assert(int(pl.slot_mags["ml_cleaver"]) == 0,
		"C2c 捡武器后旧 pending 复位不生效（cleaver 在 120 帧后仍停在 0）", pl.slot_mags["ml_cleaver"], 0)
	_ml_assert(int(pl.slot_mags["sp_thorn"]) == pl.mag_cap_for("sp_thorn"),
		"C2c 反证·give_weapon 确实执行且配额系统没坏（否则上一条是假绿）",
		pl.slot_mags["sp_thorn"], pl.mag_cap_for("sp_thorn"))
	# C4：Q 切换在近战上生效（_swap_t=0.25）＋ 切换窗内不许挥出第一发
	_ml_equip("ml_cleaver", 4)
	pl.weapon_slots[1] = "sp_thorn"
	pl.slot = 0
	var sw2 := Player.melee_swings
	pl.autopilot = true
	pl.swap_weapon()
	_ml_assert(_ml_close(float(pl._swap_t), 0.25), "C4 近战 Q 切换 _swap_t=0.25", pl._swap_t, 0.25)
	await get_tree().physics_frame
	_ml_assert(Player.melee_swings == sw2, "C4 切换窗内（_swap_t>0）不许挥击", Player.melee_swings - sw2, 0)
	var waited2 := 0
	while pl._swap_t > 0.0 and waited2 < 120:
		await get_tree().physics_frame
		waited2 += 1
	await get_tree().physics_frame
	_ml_assert(Player.melee_swings > sw2, "E3／C4 切换完成后 autopilot 挥出近战（分派真走了 _swing）",
		Player.melee_swings > sw2, true)
	_ml_assert(Player.melee_rng_draws - s_draws == Player.melee_swings - s_swings,
		"E3 autopilot 全程 draws==swings",
		"%d/%d" % [Player.melee_rng_draws - s_draws, Player.melee_swings - s_swings], "相等")
	# D4 反向·真跑一条：弹幕侧淬毒钩子仍生效（⛔ 只留源码门）
	pl.autopilot = false
	pl.poison_chance = 1.0
	_ml_clear()
	var eZ := _ml_place("goblin", 90.0, 0.0)
	eZ.hp = 1.0e9
	_ml_equip("zhushan", 30)
	spawn_player_bullet(pl.global_position, Vector2.RIGHT, 300.0, 1.0, 0, Color.WHITE, 1.0)
	var waited3 := 0
	while eZ._poison_t <= 0.0 and is_instance_valid(eZ) and waited3 < 120:
		await get_tree().physics_frame
		waited3 += 1
	_ml_assert(is_instance_valid(eZ) and float(eZ._poison_t) > 0.0, "D4 反向·弹幕侧 poison_chance 仍生效",
		eZ._poison_t if is_instance_valid(eZ) else -1.0, ">0")
	pl.poison_chance = 0.0

	# ── V-D5｜主动遗物与近战无关（主理人裁定 §五：调用级＋源码级＋段本体反证；⛔ 不开新 env、⛔ 不注输入）──
	# 状态级用「同帧数空转」当对照（`_ml_relic_decay`）：两趟唯一差别是有没有那四次挥击，
	# ⇒ 近战若多扣/重置了任何遗物计时，两条轨迹就会分叉。⛔ 去预测精确帧数（信号与 _physics_process 有一帧抖动面）。
	var dS := await _ml_relic_decay(true)
	var dN := await _ml_relic_decay(false)
	_ml_assert(str(dS) == str(dN) and bool(dS["orbit"]) and float(dS["shield_t"]) > 0.0,
		"D5 四次近战挥击与同帧数空转的主动遗物计时衰减逐字相同（附环盾轨道在场＋计时确在推进两道防空转）",
		str(dS), str(dN))
	var d5seg := _ml_src_segment("res://scripts/player.gd", "func _swing(")
	_ml_assert(not d5seg.contains("relic") and not d5seg.contains("give_player_relic"),
		"D5 _swing() 源码段内不引用任何遗物入口（盾击不会顺手消耗环盾）", d5seg.count("relic"), 0)
	_ml_assert(d5seg.contains("take_damage") and d5seg.length() > 200,
		"D5 反证·该段确为 _swing 本体（⛔ 让上两条退化成空串比空串）",
		"%d/%s" % [d5seg.length(), d5seg.contains("take_damage")], "%d/true" % d5seg.length())

	_ml_restore_stats(st0)
	_ml_clear()
	_spawn_cd = s_spawn
	Dev.check(_ml_checked == _ML_DECLARED, "melee",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_ml_checked, _ML_DECLARED])
	print("[SMOKE-MELEE] done checked=%d declared=%d swings_total=%d draws_total=%d" % [
		_ml_checked, _ML_DECLARED, Player.melee_swings - s_swings, Player.melee_rng_draws - s_draws])


# ---------------- Sprint 40 A 组：近战清扫漂浮弹幕运行期探针（SMOKE_SWEEP） ----------------
## 组织照上面的 `SMOKE_MELEE` 块（主理人 R1 §2-b1 批准落点与本范式），观测面纪律四条：
##    ①敌弹一律本探针经 `BulletScript.new()`＋`setup(...)` 显式摆：`spawn_enemy_bullet()` 把七个行为参位
##      钉死为零（P0 盘点：全仓敌弹唯一入口 `game_main.gd:3947`，调用点 slug.gd:180/277/426），
##      从生产入口出发**造不出** V-S1 要的 8 个反例；
##    ②每档清扫前把 `Game.rng.state` 钉回 `_SW_STATE0`，⛔ 拿上一档落点当下一档起点（跨摆位的 Δstate 不可比）；
##    ③几何段⛔ 隔帧：一律同步直调 `pl._swing()`——隔一物理帧 slug 的 AI 会改朝向、玩家也会走位，
##      扇区就不再是我摆的那个扇区；只有 S7 故意走输入层（`Input.action_press`／`autopilot`），
##      那是 V-S4 要的「手动路径与 autopilot 路径同权」等价面；
##    ④`declared` 是循环展开后的实数（V-H #2），末尾自校验不等即红，⛔ 静默漏断言。
## 🔴 判据独立性（主理人 R1 §2-b2 裁「M-5 让位于单一真源条款」）：本探针**允许**调 `is_sweepable()`，
##    但「这 8 颗应当不可扫」的期望集在 `_SW_CASES` 里**逐条硬编码**——独立性由摆位方式保证；
##    ⛔ 在此再抄一遍那七个条件（抄一份＝删哪一项都可能两边同时动，正是 S33「门槛行复制 3 份」那类假绿）。
const _SW_STATE0 := 20261118
const _SW_DECLARED := 56
# 九条摆位＝1 正例 + 7 个行为位反例（各占一位）+ 1 颗「友方全零弹」反例；第三列＝期望「可扫与否」，写死。
const _SW_CASES := [
	["S1 正例·全零敌弹", {}, true],
	["S1 反例①pierce≠0", {"pierce": 1}, false],
	["S1 反例②explosive≠0", {"explosive": 1.0}, false],
	["S1 反例③bounce≠0", {"bounce": 1}, false],
	["S1 反例④frost≠0", {"frost": 0.5}, false],
	["S1 反例⑤homing", {"homing": true}, false],
	["S1 反例⑥arc≠0", {"arc": 1}, false],
	["S1 反例⑦cluster≠0", {"cluster": 1}, false],
	["S1 反例⑧friendly 全零弹", {"friendly": true}, false],
]

var _sw_checked := 0


## 计数与落盘行照 `_ml_assert`：`[SMOKE-SWEEP] #NN` 一条一行，机检面按标签取数
func _sw_assert(ok: bool, nn: String, measured, expect) -> void:
	_sw_checked += 1
	var m := str(measured)
	var e := str(expect)
	Dev.check(ok, "sweep", "%s | measured=%s expect=%s" % [nn, m, e])
	print("[SMOKE-SWEEP] #%02d %s measured=%s expect=%s ok=%s" % [_sw_checked, nn, m, e, str(ok)])


## 摆一颗弹：距玩家 `r`、相对世界角 `ang_deg`（0°＝东＝`_ml_equip` 钉住的那个朝向）张角处的漂浮死物。
## `ov` 覆盖行为参位 ⇒ V-S1 的七个反例各占一位；`friendly=true` 时**故意**把这颗玩家弹塞进
## `enemy_bullets` 组——真实路径里友方弹不在该组，塞进来才让 `is_sweepable()` 里 `not friendly`
## 那一项有牙（删掉它 ⇒ S2「反例仍在树」当场报红，V-S1 反向刀要的正是这个形状）。
## `life_v` 给到 30s：⛔ 让 `_life -= delta` 的自然过期在异步段里把弹提前收走——那是另一种失效原因，
## 会冒充「清扫没扫」；`speed=0` 同理（弹不乱跑，接触伤害与 `_impact()` 自毁都排除掉）。
func _sw_place(r: float, ang_deg: float, ov := {}) -> Bullet:
	var pl = player
	var dir := Vector2.from_angle(deg_to_rad(ang_deg))
	var b := BulletScript.new()
	b.setup(pl.global_position + dir * r, dir, float(ov.get("speed", 120.0)),
		float(ov.get("dmg", 1.0)), bool(ov.get("friendly", false)), Color(0.80, 0.45, 1.00), 0.85,
		int(ov.get("pierce", 0)), float(ov.get("explosive", 0.0)), 30.0,
		int(ov.get("bounce", 0)), float(ov.get("frost", 0.0)), false, false,
		bool(ov.get("homing", false)), int(ov.get("arc", 0)), int(ov.get("cluster", 0)))
	entities.add_child(b)
	if bool(ov.get("friendly", false)):
		b.add_to_group("enemy_bullets")
	return b


## 清场：已 `queue_free()` 的弹⛔ 再 `free()`（同帧里它还 `is_instance_valid`），跳过它们并等一物理帧出树
func _sw_clear() -> void:
	for b in get_tree().get_nodes_in_group("enemy_bullets"):
		if is_instance_valid(b) and not b.is_queued_for_deletion():
			b.free()
	await get_tree().physics_frame


## 「这颗弹已经不在了」的统一观法：同步段里它是 `queued_for_deletion`（queue_free 排到帧尾），
## 异步段等过一物理帧后节点**已真删**——那时调任何方法都报 "previously freed instance"，
## 所以必须先 `is_instance_valid` 短路（S6① 第一次跑就撞在这里）。
## 🔴 参数⛔ 标 `: Bullet`：已释放的实例过不了类型检查（Godot 报 "…is not a subclass of the expected
##    type"，第二次跑就撞在这），只能收 Variant 并由 `is_instance_valid` 兜住。
func _sw_gone(b) -> bool:
	return not is_instance_valid(b) or b.is_queued_for_deletion()


## 把弹钉在「玩家身前 `r`、扇心方向」——S7 两条输入路径专用：⛔ 让「玩家走位把弹甩出扇区」这种
## 与清扫无关的失效冒充红灯（扇区几何由 S3 的同步段负责，本段只证这条代码路径也会扫）
func _sw_pin_in_sector(b, r: float) -> void:
	if is_instance_valid(b) and not b.is_queued_for_deletion():
		b.global_position = player.global_position + player._aim * r


## 主探针：S1 谓词 9／S2 扇区清理 11／S3 几何一致 8／S4 rng 守恒 9／S5 计数与配额 11／S6 不串味 4／S7 输入层 4
func _smoke_sweep_probe() -> void:
	_sw_checked = 0
	var pl = player
	if pl == null or not is_instance_valid(pl) or not Game.playing:
		Dev.err("sweep", "SMOKE_SWEEP 前置不成立：player=%s playing=%s（整条探针未跑，⛔ 记 PASS）" % [
			str(pl != null), str(Game.playing)])
		print("[SMOKE-SWEEP] UNEXECUTED done checked=0 declared=%d" % _SW_DECLARED)
		return
	var st0 := _ml_stats()
	var s_spawn := _spawn_cd
	var s_state := Game.rng.state
	_spawn_cd = 1.0e9		# 异步段防刷怪混进扇形（跑完还原）
	_ml_clear()
	await _sw_clear()
	var s_sweep := Player.bullets_swept
	var s_swings := Player.melee_swings
	var s_draws := Player.melee_rng_draws
	var reach_c := float(Weapons.DEFS["ml_cleaver"]["reach"])
	var reach_b := float(Weapons.DEFS["sh_bulwark"]["reach"])
	print("[SMOKE-SWEEP] base0 reach(cleaver/bulwark)=%.0f/%.0f swept=%d swings=%d draws=%d state=%d" % [
		reach_c, reach_b, Player.bullets_swept, Player.melee_swings, Player.melee_rng_draws, s_state])

	# ── S1｜谓词面（9 条）＋ S2｜扇区清理面（11 条）：同一批摆位跑两面，⛔ 给判据换现场 ──
	var made: Array[Bullet] = []
	for c in _SW_CASES:
		made.append(_sw_place(20.0, 0.0, c[1]))
	for i in _SW_CASES.size():
		var want: bool = bool(_SW_CASES[i][2])
		_sw_assert(made[i].is_sweepable() == want, "%s（oracle 与硬编码期望同号）" % String(_SW_CASES[i][0]),
			made[i].is_sweepable(), want)
	_ml_equip("ml_cleaver", 4)
	var s2_base := Player.bullets_swept
	pl._swing()
	_sw_assert(made[0].is_queued_for_deletion(), "S2 正例（全零敌弹）已被刃风排掉",
		made[0].is_queued_for_deletion(), true)
	for i in range(1, _SW_CASES.size()):
		_sw_assert(not made[i].is_queued_for_deletion(),
			"S2 %s 仍在树（携带机制的弹⛔ 被刃风吃掉）" % String(_SW_CASES[i][0]),
			made[i].is_queued_for_deletion(), false)
	_sw_assert(Player.bullets_swept - s2_base == 1, "S2 bullets_swept 增量恰为 1（⛔ 把反例也计进去）",
		Player.bullets_swept - s2_base, 1)
	_sw_assert(Player.last_sweep_count == 1, "S2 last_sweep_count==最近一次的清扫数",
		Player.last_sweep_count, 1)
	await _sw_clear()

	# ── S3｜几何一致（8 条）：清扫扇区必须**等于**伤害扇区，⛔ 另立第二套半径/半角常数 ──
	# ①②夹在两把武器 reach 之间的那颗：bulwark(34) 扫不到、cleaver(46) 扫得到 ⇒ 清扫范围确实随武器变
	var mid_r := (reach_b + reach_c) * 0.5
	var b1 := _sw_place(mid_r, 0.0)
	_ml_equip("sh_bulwark", 3)
	pl._swing()
	_sw_assert(not b1.is_queued_for_deletion(), "S3 %.1fpx 的弹：bulwark(reach %.0f) 扫不到" % [mid_r, reach_b],
		b1.is_queued_for_deletion(), false)
	_ml_equip("ml_cleaver", 4)
	pl._swing()
	_sw_assert(b1.is_queued_for_deletion(), "S3 同一颗弹：cleaver(reach %.0f) 扫得到（两把武器不同范围）" % reach_c,
		b1.is_queued_for_deletion(), true)
	await _sw_clear()
	# ③恰在 reach 上＝含等号（与 enemies 循环同式 `> reach → continue`，边界登记）
	var b2 := _sw_place(reach_c, 0.0)
	_ml_equip("ml_cleaver", 4)
	pl._swing()
	_sw_assert(b2.is_queued_for_deletion(), "S3 恰在 reach=%.0f 上的弹被扫（含等号）" % reach_c,
		b2.is_queued_for_deletion(), true)
	await _sw_clear()
	# ④±180° 环绕：玩家朝东（`_aim` 钉 0°）、弹在西偏北 1° ⇒ ⛔ 读成扇内（裸减法会把它算进去）
	var b3 := _sw_place(reach_c * 0.5, 179.0)
	_ml_equip("ml_cleaver", 4)
	pl._swing()
	_sw_assert(not b3.is_queued_for_deletion(), "S3 西偏北 1°（角差 179°＞半角 55°）不在扇内",
		b3.is_queued_for_deletion(), false)
	await _sw_clear()
	# ⑤⑥半角两侧（bulwark arc_deg=150 ⇒ 半角 75°；半径取 reach 的 0.6 倍排除半径干扰）
	var b4 := _sw_place(reach_b * 0.6, 74.0)
	_ml_equip("sh_bulwark", 3)
	pl._swing()
	_sw_assert(b4.is_queued_for_deletion(), "S3 74°（＜半角 75°）在扇内", b4.is_queued_for_deletion(), true)
	var b5 := _sw_place(reach_b * 0.6, 80.0)
	_ml_equip("sh_bulwark", 3)
	pl._swing()
	_sw_assert(not b5.is_queued_for_deletion(), "S3 80°（＞半角）不在扇内", b5.is_queued_for_deletion(), false)
	await _sw_clear()
	# ⑦⑧怪与弹同位同距：一次挥击**同时**打怪与扫弹（⛔ 「扫到弹就不打人」的互斥实现）
	var e7 := _ml_place("goblin", 20.0, 0.0)
	var hp7 := float(e7.hp)
	var b6 := _sw_place(20.0, 0.0)
	_ml_equip("ml_cleaver", 4)
	pl._swing()
	_sw_assert(float(e7.hp) < hp7, "S3 混战同拍：敌人掉血",
		float(e7.hp) if is_instance_valid(e7) else -1.0, "<%.1f" % hp7)
	_sw_assert(b6.is_queued_for_deletion(), "S3 混战同拍：同位同距的弹也被扫（互不阻断）",
		b6.is_queued_for_deletion(), true)
	_ml_clear()
	await _sw_clear()

	# ── S4｜rng 守恒（9 条）：V-S3 判据①——清扫 N 颗不改变主流落点；N∈{0,1,5,20} ──
	_ml_equip("ml_cleaver", 99)
	var s4_sw0 := Player.melee_swings
	var s4_dr0 := Player.melee_rng_draws
	var ref_state := 0
	for n in [0, 1, 5, 20]:
		await _sw_clear()
		for i in n:
			_sw_place(18.0, 0.0)
		Game.rng.state = _SW_STATE0
		var seed0 := Game.rng.seed
		var st_a := Game.rng.state
		var s4_sw := Player.melee_swings
		var s4_dr := Player.melee_rng_draws
		var s4_sp := Player.bullets_swept
		pl._swing()
		var st_b := Game.rng.state
		print("[SMOKE-SWEEP] SW-RNG N=%d seed=%d->%d state=%d->%d swept+%d swings+%d draws+%d" % [
			n, seed0, Game.rng.seed, st_a, st_b, Player.bullets_swept - s4_sp,
			Player.melee_swings - s4_sw, Player.melee_rng_draws - s4_dr])
		_sw_assert(Game.rng.seed == seed0, "S4 N=%d 清扫前后 seed 逐字不变" % n, Game.rng.seed, seed0)
		if n == 0:
			ref_state = st_b		# 参考档＝一颗都没扫的那次落点（⛔ 与自身比＝常量自比较）
		else:
			_sw_assert(int(st_b) == ref_state,
				"S4 N=%d 落点 state==N=0 参考档落点 ⇒ 清扫颗数不进主流序列" % n, st_b, ref_state)
	_sw_assert(Player.melee_rng_draws - s4_dr0 == Player.melee_swings - s4_sw0,
		"S4 四档全程 draws 增量==swings 增量（V-S3 判据②：抽取只跟挥击走）",
		"%d/%d" % [Player.melee_rng_draws - s4_dr0, Player.melee_swings - s4_sw0], "相等")
	var sw_src := _ml_src_segment("res://scripts/player.gd", "func _swing(")
	var sw_cut := sw_src.substr(maxi(sw_src.find("is_sweepable"), 0))
	_sw_assert(sw_src.find("is_sweepable") >= 0 and not sw_cut.contains("Game.rng"),
		"S4 清扫段源码零 Game.rng（V-S3 反证面第③条：⛔ 命中相关的抽取）", sw_cut.count("Game.rng"), 0)
	await _sw_clear()

	# ── S5｜计数与配额（11 条）：V-S4 各行＋主理人 R1 §2-b3 的过载五条 ──
	# 空挥：扇区内没弹 ⇒ 仍算一次动作（swings+1、draws+1），但 swept 增量为 0
	var s5_sw := Player.melee_swings
	var s5_dr := Player.melee_rng_draws
	var s5_sp := Player.bullets_swept
	_ml_equip("ml_cleaver", 4)
	pl._swing()
	_sw_assert(Player.melee_swings - s5_sw == 1, "S5 空挥仍算一次动作", Player.melee_swings - s5_sw, 1)
	_sw_assert(Player.bullets_swept - s5_sp == 0, "S5 空挥 swept+0（⛔ 空挥也抽一次＝HP-3 禁的第③条）",
		Player.bullets_swept - s5_sp, 0)
	# 同一物理帧 5 颗 ⇒ 增量恰为 5（⛔ 每帧上限、⛔ 只清最近一颗）
	for i in 5:
		_sw_place(20.0, float(i) * 8.0 - 16.0)
	var s5_sp2 := Player.bullets_swept
	_ml_equip("ml_cleaver", 4)
	pl._swing()
	_sw_assert(Player.bullets_swept - s5_sp2 == 5, "S5 同帧 5 颗一次挥击全清（增量恰为 5）",
		Player.bullets_swept - s5_sp2, 5)
	_sw_assert(Player.last_sweep_count == 5, "S5 last_sweep_count 跟到最近一次的 5", Player.last_sweep_count, 5)
	# 过载早退五条（R1 §2-b3 逐字）：清扫必须排在 `_swing()` 的过载 return **之后** ⇒ 白嫖清场成立即红
	await _sw_clear()
	_ml_equip("ml_cleaver", 0)
	var b7 := _sw_place(20.0, 0.0)
	var s7_sp := Player.bullets_swept
	var s7_sw := Player.melee_swings
	var s7_dr := Player.melee_rng_draws
	pl._swing()
	_sw_assert(Player.bullets_swept - s7_sp == 0, "S5 过载那一拍 swept 增量==0（⛔ 白嫖清场）",
		Player.bullets_swept - s7_sp, 0)
	_sw_assert(Player.melee_swings - s7_sw == 0, "S5 过载那一拍不算一次动作（swings+0，N7/V-C1）",
		Player.melee_swings - s7_sw, 0)
	_sw_assert(Player.melee_rng_draws - s7_dr == 0, "S5 过载那一拍零主流抽取（draws+0）",
		Player.melee_rng_draws - s7_dr, 0)
	_sw_assert(float(pl._reload_t) > 0.0, "S5 过载早退确实走进 _start_reload()", pl._reload_t, ">0")
	# 🔴 正向命名（主理人 A 组核验件收的一条）：这条过去印的是 `measured=false expect=false`——
	#    "假＝好"，读日志的人得先在脑子里取一次反；被刀咬红时面上写 `measured=true`，看着像"弹没了"，
	#    而 true 在那一刻的含义恰恰相反。改名 `bullet_still_in_tree` 后判据与文案同向。
	var bullet_still_in_tree := not b7.is_queued_for_deletion()
	_sw_assert(bullet_still_in_tree, "S5 过载那一拍扇区里的弹仍在（清扫排在 return 之后）",
		bullet_still_in_tree, true)
	# 过载的另半边（V-S4 第 4 行）：skill_active 时照常清理**且**不扣配额（免配额≠配额归零）
	await _sw_clear()
	_ml_equip("ml_cleaver", 0)
	for i in 3:
		_sw_place(20.0, float(i) * 10.0 - 10.0)
	pl.skill_cd = 0.0
	pl.activate_skill()
	var s5_sp3 := Player.bullets_swept
	pl._swing()
	_sw_assert(Player.bullets_swept - s5_sp3 == 3 and pl.skill_active(),
		"S5 skill_active 时照常清理（与近战伤害同权；附「过载技能真开着」防空转）",
		"%d/%s" % [Player.bullets_swept - s5_sp3, str(pl.skill_active())], "3/true")
	_sw_assert(int(pl.slot_mags["ml_cleaver"]) == 0, "S5 skill_active 不扣配额（本来就 0，⛔ 扣成负数）",
		pl.slot_mags["ml_cleaver"], 0)
	pl.skill_t = 0.0
	await _sw_clear()

	# ── S6｜不与既有系统串味（4 条）：V-S5 环盾行＋A6（⛔ 用清扫触发 ON_SHIELD_BREAK） ──
	# 环盾全程**开着**（`relic_shield_t=5.0`）：阴性那条才有牙——不是「盾没开所以没触发」的前提守卫型恒过
	var sv_shield_t := float(pl.relic_shield_t)
	var sv_suffix = pl.relic_suffixes.get("orb_shield", null)
	var sv_cd = pl._suffix_cds.get("s_frostburst", null)
	pl.relic_suffixes["orb_shield"] = "s_frostburst"
	pl._suffix_cds.erase("s_frostburst")
	pl.relic_shield_t = 5.0
	# ①阳性对照：环盾吃掉 64px 内的弹 ⇒ `suffix_fires` 这本账确实会动
	var bp := _sw_place(20.0, 0.0, {"speed": 0.0})
	var o1 := int(_oath_counters.get("suffix_fires", 0))
	await get_tree().physics_frame
	var d1 := int(_oath_counters.get("suffix_fires", 0)) - o1
	_sw_assert(d1 == 1 and _sw_gone(bp),
		"S6 阳性对照：环盾吃弹确实记一次 suffix_fires（⛔ 让下一条的==0 是假绿）",
		"%d/%s" % [d1, str(_sw_gone(bp))], "1/true")
	await _sw_clear()
	# ②阴性：同样位置、同样三颗，但抢在盾结算之前（同步段零物理帧）被刃风吃掉 ⇒ 词缀一次都不许触发
	for i in 3:
		_sw_place(20.0, float(i) * 12.0 - 12.0, {"speed": 0.0})
	var o2 := int(_oath_counters.get("suffix_fires", 0))
	var s6_sp := Player.bullets_swept
	_ml_equip("ml_cleaver", 99)
	pl._swing()
	var d2 := int(_oath_counters.get("suffix_fires", 0)) - o2
	_sw_assert(d2 == 0 and Player.bullets_swept - s6_sp == 3,
		"S6 近战清弹不触发 ON_SHIELD_BREAK 词缀，且三颗真被扫走（两本账各记各的）",
		"%d/%d" % [d2, Player.bullets_swept - s6_sp], "0/3")
	# ③双计闸：同帧里已被 `queue_free()`（＝模拟环盾刚吃掉）的弹仍在组内、`is_instance_valid` 仍为真
	#    ⇒ 刃风⛔ 再计一次。这条同时钉住实现里那个 `is_queued_for_deletion()`：删掉它增量变 1 ⇒ 红
	var bq := _sw_place(20.0, 0.0, {"speed": 0.0})
	bq.queue_free()
	var s6_sp2 := Player.bullets_swept
	pl._swing()
	_sw_assert(Player.bullets_swept - s6_sp2 == 0,
		"S6 已被环盾排队删除的弹不被刃风二次计数（is_instance_valid 挡不住）",
		Player.bullets_swept - s6_sp2, 0)
	await get_tree().physics_frame
	_sw_assert(_ml_count_bullets() == 0, "S6 被清扫的弹确实出了 enemy_bullets 组（⛔ 靠残留撑上一条）",
		_ml_count_bullets(), 0)
	pl.relic_shield_t = sv_shield_t
	if sv_suffix == null:
		pl.relic_suffixes.erase("orb_shield")
	else:
		pl.relic_suffixes["orb_shield"] = sv_suffix
	if sv_cd == null:
		pl._suffix_cds.erase("s_frostburst")
	else:
		pl._suffix_cds["s_frostburst"] = sv_cd

	# ── S7｜两条输入路径同权（4 条）：V-S4 的 autopilot 行＋R1 §2-b1「驱动方式优先走输入层」 ──
	# 🔴 本段⛔ 直调 `_swing()`：手动＝喂 `Input.action_press("shoot")` 让 `_update_aim_and_fire` 自己分派；
	#    autopilot＝E3 走过的那同一条分派。弹每帧钉在扇心，排除走位假红（几何由 S3 负责）。
	await _sw_clear()
	_ml_equip("ml_cleaver", 99)
	var s7b_sw := Player.melee_swings
	var s7b_dr := Player.melee_rng_draws
	var s7b_sp := Player.bullets_swept
	pl.autopilot = false
	var bm := _sw_place(20.0, 0.0, {"speed": 0.0, "dmg": 0.0})
	Input.action_press("shoot")
	var w0 := 0
	while Player.bullets_swept == s7b_sp and w0 < 90:
		await get_tree().physics_frame
		w0 += 1
		_sw_pin_in_sector(bm, 20.0)
	Input.action_release("shoot")
	_sw_assert(Player.melee_swings - s7b_sw > 0,
		"S7 前置·手动输入层确实挥出了击（⛔ 让下一条因一次没挥而假绿）", Player.melee_swings - s7b_sw, ">0")
	_sw_assert(Player.bullets_swept - s7b_sp > 0, "S7 手动（Input.action_press 射击）那一拍同样清扫",
		Player.bullets_swept - s7b_sp, ">0")
	await _sw_clear()
	var eg := _ml_place("goblin", 52.0, 0.0)		# autopilot 要 `_nearest_enemy()` 非空才开火
	var s7c_sw := Player.melee_swings
	var s7c_sp := Player.bullets_swept
	var ba := _sw_place(20.0, 0.0, {"speed": 0.0, "dmg": 0.0})
	pl.autopilot = true
	var w1 := 0
	while Player.bullets_swept == s7c_sp and w1 < 90:
		await get_tree().physics_frame
		w1 += 1
		_sw_pin_in_sector(ba, 20.0)
	pl.autopilot = false
	_sw_assert(Player.bullets_swept - s7c_sp > 0, "S7 autopilot（E3 同一条分派）那一拍同样清扫",
		Player.bullets_swept - s7c_sp, ">0")
	_sw_assert(Player.melee_rng_draws - s7b_dr == Player.melee_swings - s7b_sw,
		"S7 两条输入路径全程 draws==swings",
		"%d/%d" % [Player.melee_rng_draws - s7b_dr, Player.melee_swings - s7b_sw], "相等")
	_ml_clear()
	await _sw_clear()

	Game.rng.state = s_state
	_ml_restore_stats(st0)
	_spawn_cd = s_spawn
	Dev.check(_sw_checked == _SW_DECLARED, "sweep",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_sw_checked, _SW_DECLARED])
	print("[SMOKE-SWEEP] done checked=%d declared=%d swept_total=%d swings_total=%d draws_total=%d" % [
		_sw_checked, _SW_DECLARED, Player.bullets_swept - s_sweep,
		Player.melee_swings - s_swings, Player.melee_rng_draws - s_draws])


# ---------------- Sprint 40 C 组：盾三层窗口 ＋ 眩晕的运行期探针（SMOKE_PARRY） ----------------
## 组织照上面的 `_smoke_sweep_probe`，摆位工具**复用** `_sw_place`/`_sw_clear`/`_sw_gone` 与
## `_ml_equip`/`_ml_place`/`_ml_clear`/`_ml_src_segment`（⛔ 复制第二份摆位代码＝两处各自腐烂）。
## 观测面纪律四条：
##    ①本探针 `autopilot=false`——窗口帧数与结算次数都要我摆我数，⛔ 让 autopilot 自己那一发挥击／
##      走位混进账（它还会抽主流 rng，P6 的守恒面当场花）；跑完由 `st0` 还原。
##    ②几何面与优先级面**同步直调** `pl._update_shield_scan()`：隔一帧就混进真管线那一跑，两套账。
##    ③帧计数面（P2/P4 松开/P8/P9）**必须真等物理帧**——递减发生在 `_physics_process`，
##      直调永远证不了「每拍减一」；这条与 ②是反着用的两把锁，⛔ 拿②的面冒充③。
##    ④`declared` 是循环展开后的实数，末尾自校验不等即红，⛔ 静默漏断言（V-H #2）。
## 🔴 判据独立性：P3/P6 里「不可清扫＝不可盾反」的期望集用**摆位方式**硬编码（pierce=1 那颗、
##    塞进 `enemy_bullets` 的友方那颗），⛔ 在探针里再抄一遍 `is_sweepable()` 的七个条件（M-5 例外条款同 A 组）。
const _PD_STATE0 := 20261119
const _PD_DECLARED := 83

var _pd_checked := 0


## 落盘行照 `_sw_assert`：`[SMOKE-PARRY] #NN` 一条一行，机检面按标签取数
func _pd_assert(ok: bool, nn: String, measured, expect) -> void:
	_pd_checked += 1
	var m := str(measured)
	var e := str(expect)
	Dev.check(ok, "parry", "%s | measured=%s expect=%s" % [nn, m, e])
	print("[SMOKE-PARRY] #%02d %s measured=%s expect=%s ok=%s" % [_pd_checked, nn, m, e, str(ok)])


## 把盾的三层窗口钉回「刚起手」态：P3~P7 每个同步面开头都要调一次，
## ⛔ 让上一面残留的冷却/帧数决定这一面走 PARRY 还是 BLOCK（那是最阴的假绿：两面互相喂状态）。
func _pd_open(pl, frames: int) -> void:
	pl._stance_t = 1.0
	pl._parry_frames_left = frames
	pl._parry_hit_cd = 0


func _smoke_parry_probe() -> void:
	_pd_checked = 0
	var pl = player
	if pl == null or not is_instance_valid(pl) or not Game.playing:
		Dev.err("parry", "SMOKE_PARRY 前置不成立：player=%s playing=%s（整条探针未跑，⛔ 记 PASS）" % [
			str(pl != null), str(Game.playing)])
		print("[SMOKE-PARRY] UNEXECUTED done checked=0 declared=%d" % _PD_DECLARED)
		return
	var st0 := _ml_stats()
	var s_spawn := _spawn_cd
	var s_state := Game.rng.state
	var s_auto := bool(pl.autopilot)
	var s_shield_t := float(pl.relic_shield_t)
	var s_invuln := float(pl._invuln_t)
	var s_charges := int(pl.shield_charges)
	var s_locked := bool(pl.control_locked)
	var s_mortal := bool(pl._immortal)
	var s_ward := bool(pl.sigil_ward)
	var s_abyss := float(abyss_dmg_mult)
	var s_frames_left := int(pl._parry_frames_left)
	var s_hit_cd := int(pl._parry_hit_cd)
	var s_stance := float(pl._stance_t)
	# 🔴 `_ml_equip()` 会把 `slot_mags` 整表清空、覆写 `weapon_slots[0..1]` 与四个时序基准
	#    （见 :6809）——`_ml_restore_stats()` 那张表全是玩家乘区，管不到这些 ⇒ 武器账另存另还，
	#    ⛔ 探针跑完玩家手里还端着稳壁、弹仓是空的（同进程后面的 `[SMOKE]` 面就在这张残桌上继续跑）。
	var s_slots: Array = pl.weapon_slots.duplicate(true)
	var s_slot := int(pl.slot)
	var s_mags: Dictionary = pl.slot_mags.duplicate(true)
	var s_reload := float(pl._reload_t)
	var s_cd := float(pl._fire_cd)
	var s_swap := float(pl._swap_t)
	var s_aim: Vector2 = pl._aim
	_spawn_cd = 1.0e9		# 异步段防刷怪混进来（跑完还原）
	_ml_clear()
	await _sw_clear()
	pl.autopilot = false
	pl.relic_shield_t = 0.0
	pl._invuln_t = 0.0
	pl.shield_charges = 0
	pl.control_locked = false
	pl._immortal = false
	pl.sigil_ward = false
	abyss_dmg_mult = 1.0
	var reach_b := float(Weapons.DEFS["sh_bulwark"]["reach"])
	var p_parry0 := Player.parry_count
	var p_block0 := Player.block_count
	var p_abs0 := Player.shield_absorbed_dmg
	var p_hp0 := int(pl.hp)
	pl.hp = 20	# 垫高：本探针要真吞两发减伤弹（P4 环/P7 重弹），⛔ 让"恰好被打死"把后面的面全带走；收尾按 p_hp0 还原真值
	print("[SMOKE-PARRY] base0 reach(bulwark)=%.0f PARRY_FRAMES=%d PARRY_HIT_CD=%d BLOCK_MULT=%.2f parry=%d block=%d abs=%d hp=%d" % [
		reach_b, Player.PARRY_FRAMES, Player.PARRY_HIT_CD, Player.BLOCK_MULT,
		Player.parry_count, Player.block_count, Player.shield_absorbed_dmg, p_hp0])

	# ── P1｜三层谓词真值表（10 条）：RAISE/PARRY/BLOCK 的互斥与 kind 闸在最前 ──
	_ml_equip("sh_bulwark", 30)
	pl._stance_t = 0.0
	pl._parry_frames_left = 0
	pl._parry_hit_cd = 0
	_pd_assert(not pl._shield_raise(), "P1 架式关（_stance_t=0）⇒ RAISE 假", pl._shield_raise(), false)
	_pd_assert(not pl._shield_parry(), "P1 RAISE 假 ⇒ PARRY 假（⛔ 完美窗单独活着）", pl._shield_parry(), false)
	_pd_assert(not pl._shield_block(), "P1 RAISE 假 ⇒ BLOCK 假", pl._shield_block(), false)
	pl._stance_open()
	_pd_assert(pl._shield_raise(), "P1 起手拍 shieldbash ∧ _stance_t>0 ⇒ RAISE 真", pl._shield_raise(), true)
	_pd_assert(pl._shield_parry(), "P1 起手拍 ⇒ PARRY 真（裁定件 C1「起手即开窗」）", pl._shield_parry(), true)
	_pd_assert(not pl._shield_block(), "P1 PARRY 真 ⇒ BLOCK 假（宽窄两层互斥）", pl._shield_block(), false)
	pl._parry_frames_left = 0
	_pd_assert(not pl._shield_parry(), "P1 完美窗耗尽 ⇒ PARRY 假", pl._shield_parry(), false)
	_pd_assert(pl._shield_block(), "P1 RAISE ∧ not PARRY ⇒ BLOCK 真（架式还没到期就还有宽窗）",
		pl._shield_block(), true)
	_ml_equip("ml_cleaver", 30)
	pl._stance_t = 1.0
	pl._parry_frames_left = Player.PARRY_FRAMES
	_pd_assert(not pl._shield_raise(), "P1 双账反证：cleaver 就算架式开着也⛔ 举盾（kind 闸）",
		pl._shield_raise(), false)
	_pd_assert(not pl._shield_parry(), "P1 双账反证：kind 闸 ⇒ PARRY 同假（⛔「架式已关、窗还开着」）",
		pl._shield_parry(), false)

	# ── P2｜窗长＝整整 12 物理帧（7 条）：起手拍读 12、逐拍减一、十二拍归零 ──
	_ml_equip("sh_bulwark", 30)
	_pd_assert(round(0.20 / Game.FIXED_DT) == float(Player.PARRY_FRAMES),
		"P2 换算校验 M-2：round(0.20/(1/60))==PARRY_FRAMES",
		round(0.20 / Game.FIXED_DT), float(Player.PARRY_FRAMES))
	pl._stance_t = 0.0
	pl._parry_frames_left = 0
	var p2_dr0 := Player.melee_rng_draws
	pl._swing()
	_pd_assert(int(pl._parry_frames_left) == Player.PARRY_FRAMES,
		"P2 起手那一拍计数器＝12（递减闸排在 aim_and_fire **之前**才成立；排在后面会被自己减成 11）",
		pl._parry_frames_left, Player.PARRY_FRAMES)
	_pd_assert(pl._shield_parry(), "P2 起手拍 PARRY 真", pl._shield_parry(), true)
	await get_tree().physics_frame
	_pd_assert(int(pl._parry_frames_left) == Player.PARRY_FRAMES - 1,
		"P2 一等拍后＝11（每拍恰减 1，⛔ 一拍减两下或按 delta 连续衰减）",
		pl._parry_frames_left, Player.PARRY_FRAMES - 1)
	for i in 11:
		await get_tree().physics_frame
	_pd_assert(int(pl._parry_frames_left) == 0, "P2 共十二拍后窗归零（⛔ 提前、⛔ 拖后）",
		pl._parry_frames_left, 0)
	_pd_assert(not pl._shield_parry(), "P2 窗尽 ⇒ PARRY 假", pl._shield_parry(), false)
	_pd_assert(pl._shield_raise() and pl._shield_block(),
		"P2 窗尽但 0.90s 架式未到期 ⇒ RAISE/BLOCK 仍真（宽窗比窄窗长是本设计的核心不对称）",
		"%s/%s" % [str(pl._shield_raise()), str(pl._shield_block())], "true/true")

	# ── P3｜盾反结算面（11 条）：一颗 PARRY 窗口内的弹该发生什么、不该发生什么 ──
	pl._parry_hit_cd = 0
	var p3_pr := Player.parry_count
	var p3_bl := Player.block_count
	var p3_abs := Player.shield_absorbed_dmg
	var p3_hp := int(pl.hp)
	var p3_dr := Player.melee_rng_draws
	var b1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	_pd_assert(b1.is_queued_for_deletion(), "P3 PARRY 窗口内的弹被吃掉",
		b1.is_queued_for_deletion(), true)
	_pd_assert(Player.parry_count - p3_pr == 1, "P3 parry_count 恰 +1",
		Player.parry_count - p3_pr, 1)
	_pd_assert(Player.block_count - p3_bl == 0, "P3 同一颗⛔ 既算盾反又算硬格",
		Player.block_count - p3_bl, 0)
	_pd_assert(Player.shield_absorbed_dmg - p3_abs == 0, "P3 PARRY 不结算伤害 ⇒ 吸收数不动（⛔ 把免伤记成吸收）",
		Player.shield_absorbed_dmg - p3_abs, 0)
	_pd_assert(int(pl.hp) == p3_hp, "P3 盾反那一拍玩家不掉血", pl.hp, p3_hp)
	_pd_assert(int(pl._parry_hit_cd) == Player.PARRY_HIT_CD,
		"P3 盾反把冷却武装成正号（正＝归盾反，负＝归硬格；一字段两态，⛔ 第二个 bool 位）",
		pl._parry_hit_cd, Player.PARRY_HIT_CD)
	_pd_assert(Player.melee_rng_draws - p3_dr == 0, "P3 结算段零主流抽取（V-P4：返还弹也零抽取的那条同源）",
		Player.melee_rng_draws - p3_dr, 0)
	p3_dr = Player.melee_rng_draws
	pl._swing()
	_pd_assert(Player.melee_rng_draws - p3_dr == 1, "P3 同段里 `_swing()` 仍恒 1 抽（盾反没把近战口径带跑）",
		Player.melee_rng_draws - p3_dr, 1)
	await _sw_clear()
	var out := _sw_place(reach_b + 2.0, 0.0, {"speed": 0.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	_pd_assert(not out.is_queued_for_deletion(),
		"P3 reach+2 之外的弹⛔ 被盾吃掉（范围只认这面盾的 reach=%.0f，⛔ 另立第二个半径常数）" % reach_b,
		out.is_queued_for_deletion(), false)
	var lp := _sw_place(18.0, 0.0, {"speed": 0.0, "pierce": 1})
	var fr := _sw_place(18.0, 90.0, {"speed": 0.0, "friendly": true})
	pl._update_shield_scan()
	_pd_assert(not lp.is_queued_for_deletion(),
		"P3 不可清扫的弹＝不可盾反（T_LASER 与 §2.1 互补，判据同引 is_sweepable）",
		lp.is_queued_for_deletion(), false)
	_pd_assert(not fr.is_queued_for_deletion(), "P3 塞进 enemy_bullets 的友方弹⛔ 被盾反处理",
		fr.is_queued_for_deletion(), false)
	await _sw_clear()

	# ── P4｜C2 冷却闸（7 条）：一次窗口最多 2 次结算＝PARRY 一颗 ＋ BLOCK 一颗 ──
	var c1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	_pd_assert(c1.is_queued_for_deletion() and int(pl._parry_hit_cd) == Player.PARRY_HIT_CD,
		"P4 第 1 颗走 PARRY 并武装 +6",
		"%s/%d" % [str(c1.is_queued_for_deletion()), pl._parry_hit_cd], "true/%d" % Player.PARRY_HIT_CD)
	var c2 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})
	pl._update_shield_scan()
	_pd_assert(c2.is_queued_for_deletion(),
		"P4 冷却内的第 2 颗走 BLOCK（⛔「窗口明明开着、第二颗穿过来打脸」那种读不懂的失败）",
		c2.is_queued_for_deletion(), true)
	_pd_assert(int(pl._parry_hit_cd) == -Player.PARRY_HIT_CD, "P4 硬格把冷却改判成负号",
		pl._parry_hit_cd, -Player.PARRY_HIT_CD)
	var c3 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})
	pl._update_shield_scan()
	_pd_assert(not c3.is_queued_for_deletion(),
		"P4 硬格冷却内的第 3 颗⛔ 再进 BLOCK 结算（C2 第 3 条：防 ×BLOCK_MULT 连乘）",
		c3.is_queued_for_deletion(), false)
	await _sw_clear()
	# 🔴 重新取基线：c1/c2/c3 已经各记了一笔（parry＋block 各 1），⛔ 沿用 5925 行那两个旧值——
	#    那会让环场面读成"增量 2"，把「一次窗口只吃 2 颗」这条自己判红。
	var p4r_pr := Player.parry_count
	var p4r_bl := Player.block_count
	var ring: Array = []
	for i in 8:
		ring.append(_sw_place(18.0, float(i) * 45.0, {"speed": 0.0, "dmg": 2.0}))
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	var alive := 0
	for x in ring:
		if not x.is_queued_for_deletion():
			alive += 1
	_pd_assert(alive == 6, "P4 八向环撞同一次举盾：存活 6 颗（一次窗口只吃 2 颗）", alive, 6)
	_pd_assert(Player.parry_count - p4r_pr == 1, "P4 八向环：parry_count 只 +1",
		Player.parry_count - p4r_pr, 1)
	_pd_assert(Player.block_count - p4r_bl == 1,
		"P4 八向环：block_count 只 +1（⛔ 连乘八次＝变相全免，正是 C2 否掉「窗口内全吃」的理由）",
		Player.block_count - p4r_bl, 1)
	await _sw_clear()

	# ── P5｜环盾让路（5 条）：实稿 §3.2 步骤 3 的优先级 ＋ 它成立所需的几何前提 ──
	var p5_pr := Player.parry_count
	var p5_bl := Player.block_count
	pl.relic_shield_t = 2.0
	var o1 := _sw_place(18.0, 0.0, {"speed": 0.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	_pd_assert(not o1.is_queued_for_deletion(),
		"P5 环盾开着 ⇒ 盾整面让路（这颗记给环盾，⛔ 既算盾反又算环盾摧毁）",
		o1.is_queued_for_deletion(), false)
	_pd_assert(Player.parry_count - p5_pr == 0 and Player.block_count - p5_bl == 0,
		"P5 让路时两个计数各自零增量",
		"%d/%d" % [Player.parry_count - p5_pr, Player.block_count - p5_bl], "0/0")
	pl.relic_shield_t = 0.0
	_pd_assert(64.0 > reach_b,
		"P5 几何前提：环盾半径 64 包住盾 reach %.0f ⇒「让路」是全让而不是漏颗（⛔ 当常识默认，写成断言）" % reach_b,
		64.0 > reach_b, true)
	var o2 := _sw_place(reach_b + 40.0, 0.0, {"speed": 0.0})
	pl._update_shield_scan()
	_pd_assert(not o2.is_queued_for_deletion(),
		"P5 关环盾后 reach 外的弹仍⛔ 被处理（上一颗没让路是因为关盾，不是因为半径）",
		o2.is_queued_for_deletion(), false)
	# 🔴 上一条那一次扫描顺手把让路那颗吃掉了——这是**正确行为**（关环盾 ⇒ 盾照常工作），
	#    但⛔ 让它只体现在 `done` 行的总数上：那样 6 颗盾反里有 1 颗没人认领，读日志的人只能猜。
	_pd_assert(_sw_gone(o1) and Player.parry_count - p5_pr == 1,
		"P5 让路≠免死：环盾一关、下一次扫描就把那颗盾反掉（本面自己认领 done 行多出的那 1）",
		"%s/%d" % [str(_sw_gone(o1)), Player.parry_count - p5_pr], "true/1")
	await _sw_clear()

	# ── P6｜rng 守恒（5 条）：V-P4 的强判据＝盾自己那一段零主流抽取 ＋ 一条反空转 ──
	# 🔴 第 2 颗故意取 dmg=1：`int(1×0.5)==0` ⇒ `_settle_block` 根本不调 `take_damage`（C6 那一档的
	#    直接推论），这样"state 逐字不动"证的才是**结算段本身**，⛔ 混进既有受伤管线的账。
	#    硬格真受伤时多出来的抽取属 E1 旧账（本轮不改受伤侧），源级那条反证把口径钉在函数体内。
	_ml_equip("sh_bulwark", 99)
	Game.rng.state = _PD_STATE0
	var seed_a := Game.rng.seed
	var st_a := Game.rng.state
	var p6_dr := Player.melee_rng_draws
	var p6_pr := Player.parry_count
	var p6_bl := Player.block_count
	var rb1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})
	var rb2 := _sw_place(18.0, 90.0, {"speed": 0.0, "dmg": 1.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	_pd_assert(Game.rng.seed == seed_a, "P6 盾反＋硬格各一颗后 seed 逐字不变", Game.rng.seed, seed_a)
	_pd_assert(Game.rng.state == st_a, "P6 同上 state 逐字不变（⛔ 拿 randf 决定哪颗被吃掉／⛔ 结算里补一次抖动）",
		Game.rng.state, st_a)
	_pd_assert(Player.melee_rng_draws - p6_dr == 0, "P6 结算全程 melee_rng_draws 零增量",
		Player.melee_rng_draws - p6_dr, 0)
	# 🔴 前三条在「扫描一颗都没结算」时也会全绿（seed/state/draws 全都原地不动）⇒ 本条把账钉住，
	#    证明 rng 守恒证的是一段**真发生过**的结算：恰 1 盾反（dmg 2）＋1 硬格（dmg 1）。
	_pd_assert(Player.parry_count - p6_pr == 1 and Player.block_count - p6_bl == 1,
		"P6 反空转：同一次扫描恰记 1 盾反＋1 硬格（⛔ 让前三条的守恒绿成「什么都没跑」的绿）",
		"%d/%d" % [Player.parry_count - p6_pr, Player.block_count - p6_bl], "1/1")
	var seg_pa := _ml_src_segment("res://scripts/player.gd", "func _settle_parry(")
	var seg_bl := _ml_src_segment("res://scripts/player.gd", "func _settle_block(")
	_pd_assert(seg_pa.count("rand") == 0 and seg_bl.count("rand") == 0,
		"P6 源级反证：两个结算函数体内零 rand*（段取空会让上一条退化成恒真 ⇒ 两条各管一头）",
		"%d/%d" % [seg_pa.count("rand"), seg_bl.count("rand")], "0/0")
	await _sw_clear()

	# ── P7｜BLOCK 的伤害算术（6 条）：C6 占位 0.5 ＋ 后半句「允许截断到 0」一起钉死 ──
	_ml_equip("sh_bulwark", 99)
	var p7_bl := Player.block_count
	var p7_pr := Player.parry_count
	var p7_abs := Player.shield_absorbed_dmg
	var hpb := int(pl.hp)
	var h2 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})
	_pd_open(pl, 0)			# frames=0 ⇒ PARRY 假、BLOCK 真：这两档专门测硬格
	pl._invuln_t = 0.0		# 上一面的硬格已挂上无敌帧；本面要的是"减伤后的伤害真进了血"，⛔ 被无敌吃掉
	pl._update_shield_scan()
	_pd_assert(h2.is_queued_for_deletion() and Player.block_count - p7_bl == 1,
		"P7 dmg=2 的弹走 BLOCK 且 block_count +1",
		"%s/%d" % [str(h2.is_queued_for_deletion()), Player.block_count - p7_bl], "true/1")
	_pd_assert(int(pl.hp) == hpb - 1,
		"P7 int(2×0.5)==1 ⇒ 重弹硬格仍掉 1 心（硬格减伤不免伤的落点）", pl.hp, hpb - 1)
	_pd_assert(Player.shield_absorbed_dmg - p7_abs == 1, "P7 吸收数＝原始-实际＝1",
		Player.shield_absorbed_dmg - p7_abs, 1)
	_pd_assert(Player.parry_count - p7_pr == 0, "P7 纯硬格面 parry_count 零增量",
		Player.parry_count - p7_pr, 0)
	var hpc := int(pl.hp)
	var h1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 1.0})
	pl._parry_hit_cd = 0
	pl._update_shield_scan()
	_pd_assert(int(pl.hp) == hpc,
		"P7 int(1×0.5)==0 ⇒ 轻弹硬格免伤到 0（🔴 C6 占位档＝主理人推荐的「允许 0」，⛔ maxi(1,…)）",
		pl.hp, hpc)
	_pd_assert(Player.shield_absorbed_dmg - p7_abs == 2, "P7 两档合计吸收 2（截断掉的部分都算挡住）",
		Player.shield_absorbed_dmg - p7_abs, 2)
	await _sw_clear()
	pl.hp = p_hp0

	# ── P8｜眩晕面（14 条）：四道 `+ _knock` 出口之外还要验「只冻主动位移、slow 同冻、Boss 免疫」＋一条源级 ──
	_ml_clear()
	await _sw_clear()
	# `_dash_t` 只被 leap/boss 两支 AI 读写（slug.gd:212/216），chase 全程不碰 ⇒ 把它钉成正数是
	# 用来关掉 slug.gd:225 那条「贴到 14px 内就停脚」的正经行为。本面要判的是「晕冻住主动位移」，
	# ⛔ 让"追到跟前自然停下"冒充成晕的功劳（e1/e2 一摆就在 20px，6 拍便进 14px 圈）。
	var e1 := _ml_place("goblin", 20.0, 0.0)
	e1.speed = 60.0
	e1._dash_t = 1.0e9
	var e2 := _ml_place("goblin", 20.0, 180.0)
	e2.speed = 60.0
	e2._dash_t = 1.0e9
	_pd_assert(float(e1._stun_t) == 0.0, "P8 新摆的怪初始未晕", e1._stun_t, 0.0)
	e1.apply_stun(0.1)
	_pd_assert(float(e1._stun_t) > 0.0, "P8 apply_stun 置上计时位", e1._stun_t, ">0")
	await get_tree().physics_frame
	_pd_assert(e1.velocity == Vector2.ZERO,
		"P8 晕中（knock=0 时）速度恰为零 ⇒ 主动位移归零（chase AI 本来会往玩家挪）",
		e1.velocity, Vector2.ZERO)
	_pd_assert(e2.velocity.length() > 30.0,
		"P8 同坐标同速度、没被晕的对照体会动（上一条不是「谁都不动」）", e2.velocity.length(), ">30")
	e1.apply_slow(0.5, 1.0)
	e1.apply_stun(0.1)
	await get_tree().physics_frame
	_pd_assert(float(e1._slow_t) == 1.0,
		"P8 晕期间 slow 计时不走（实稿 §3.3「人都停了谈不上慢」；⛔ 晕结束瞬间 slow 已偷偷走完）",
		e1._slow_t, 1.0)
	e1._stun_t = 0.0		# 手动到期：`apply_stun(0.0)` 走 maxf 取大，减不掉上一条剩下的 5 拍
	for i in 4:
		await get_tree().physics_frame
	_pd_assert(float(e1._slow_t) < 1.0,
		"P8 晕结束后 slow 计时恢复走动（上一条不是永久冻结）", e1._slow_t, "<1.0")
	e1.global_position = pl.global_position + Vector2(60.0, 0.0)	# 拉开：一拍 knock 撞不上东墙
	e1.apply_stun(0.5)
	e1._knock = Vector2.RIGHT * 60.0
	await get_tree().physics_frame
	# 逐字对 `Vector2.RIGHT*60`（⛔ 与 `e1._knock` 自比较：闸里先 `velocity = _knock` 后衰减 knock，
	# 两者永不同值，那样写必假红）。e1 在玩家东侧、chase 的自身位移是 (-60,0)，与 knock(+60,0) 恰好
	# 抵消 ⇒ 未冻 AI 的实现这里得 0：本条同时钉住「AI 冻了」与「knock 没冻」两侧。
	_pd_assert(e1.velocity == Vector2.RIGHT * 60.0,
		"P8 晕中 velocity 恰为当拍 knock（AI 那 60 没进来、knock 也没被冻结）",
		e1.velocity, Vector2.RIGHT * 60.0)
	_pd_assert(float(e1._knock.length()) < 60.0,
		"P8 晕中 knock 自己仍在衰减（归零的是主动位移，不是击退）", e1._knock.length(), "<60.0")
	var e3 := _ml_place("goblin", 20.0, 90.0)
	e3.speed = 60.0
	e3._dash_t = 1.0e9
	e3.apply_stun(0.1)
	for i in 8:
		await get_tree().physics_frame
	_pd_assert(float(e3._stun_t) == 0.0, "P8 0.1s＝6 拍后计时归零（FIXED_DT 递减的换算面）",
		e3._stun_t, 0.0)
	_pd_assert(e3.velocity.length() > 30.0, "P8 晕到期后主动位移恢复", e3.velocity.length(), ">30")
	var eb := _ml_place("goblin", 20.0, 45.0)
	eb.variant = "boss"
	eb.apply_stun(1.0)
	eb.apply_stun(1.0)
	_pd_assert(float(eb._stun_t) == 0.0,
		"P8 boss 变体的 Slug 免疫：连调两次 `_stun_t` 仍为 0（实稿 §3.3 硬约束）", eb._stun_t, 0.0)
	var boss_src := FileAccess.get_file_as_string("res://scripts/boss.gd")
	var bs_seg := _ml_src_segment("res://scripts/boss.gd", "func apply_stun(")
	_pd_assert(boss_src.count("func apply_stun(") == 1,
		"P8 boss.gd 里 apply_stun 定义恰一处（段取空会让下一条退化成恒真比较 ⇒ 段本体反证）",
		boss_src.count("func apply_stun("), 1)
	_pd_assert(bs_seg.strip_edges() == "return",
		"P8 主题 Boss 的 apply_stun 是**空实现**（⛔ 给它加 `_stun_t`＝把免疫变成可计时控制）",
		bs_seg.strip_edges(), "return")
	# 🔴 等效刀披露（21:07 实测）：`Game.FIXED_DT`==1/60，引擎物理 tick 也是 60Hz ⇒ 把眩晕递减那一行
	#    换成 `delta` 在**运行期完全分不开**（刀 p7 红条数＝0）。这条红线是源码级的，只能用源级断言钉住；
	#    ⛔ 拿"运行面没红"当成"这条不重要"，也⛔ 假装某条行为面抓得住它。
	var slug_phys := _ml_src_segment("res://scripts/slug.gd", "func _physics_process(delta: float)")
	_pd_assert(slug_phys.count("_stun_t = maxf(0.0, _stun_t - Game.FIXED_DT)") == 1,
		"P8 源级：眩晕递减那一行写死 Game.FIXED_DT（⛔ 换成 delta——本项目两者等值，行为面⛔ 分不开）",
		slug_phys.count("_stun_t = maxf(0.0, _stun_t - Game.FIXED_DT)"), 1)
	_ml_clear()
	await _sw_clear()

	# ── P9｜真管线与源序（5 条）：证「不是我直调才生效」，以及 C3 的插入位置 ──
	var p9_pr := Player.parry_count
	var g1 := _sw_place(18.0, 0.0, {"speed": 0.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	await get_tree().physics_frame
	_pd_assert(_sw_gone(g1),
		"P9 `_physics_process` 里那一跑也会吃弹（⛔ 只有直调才生效的假实现）", _sw_gone(g1), true)
	_pd_assert(Player.parry_count - p9_pr == 1, "P9 真管线 parry_count +1",
		Player.parry_count - p9_pr, 1)
	var pp := _ml_src_segment("res://scripts/player.gd", "func _physics_process(delta: float)")
	_pd_assert(pp.find("_update_shield_scan()") > 0,
		"P9 源序段本体反证：`_update_shield_scan()` 确实在 _physics_process 里（⛔ 空串自比较）",
		pp.find("_update_shield_scan()") > 0, true)
	_pd_assert(pp.find("_update_aim_and_fire(delta)") < pp.find("_update_shield_scan()"),
		"P9 源序：盾扫描排在 `_update_aim_and_fire` **之后**（C3：同帧刚挥的盾 vs 刚到的弹有确定答案）",
		"%d<%d" % [pp.find("_update_aim_and_fire(delta)"), pp.find("_update_shield_scan()")], "升序")
	_pd_assert(pp.find("_update_shield_scan()") < pp.find("_update_bomb_input()"),
		"P9 源序：四个输入更新的相对顺序未动（anim→fire→bomb→skill→relic）",
		"%d<%d" % [pp.find("_update_shield_scan()"), pp.find("_update_bomb_input()")], "升序")
	await _sw_clear()

	# ── P-RNG｜整次盾反主流抽取守恒（10 条）：实施单 A-1 a~e；🔴 S41 最重要的一条防退化笼子 ──
	# 判据形状（V-A1）：每次 PARRY／BLOCK 结算之后（含将来返还弹的 spawn_player_bullet 调用那一拍）
	# 各有一行 measured=rng=(seed,state)，与本面开头基线对逐字相等。P6 已证「单次同步扫描」干净，
	# 本面把覆盖扩到三个未来返还表要穿过的口子：同一次 RAISE 连续三次盾反／BLOCK 分支／spawn 那一拍。
	# c) 的「连续 3 次」用 P7 同款手动续拍（`_parry_hit_cd = 0`）：12 帧窗对 6 帧冷却天然只连得 2 次，
	# 探针侧续拍才连得满 3 次；窗（_parry_frames_left）不重开 ⇒ 严格同一次 RAISE。
	_ml_equip("sh_bulwark", 99)
	Game.rng.state = _PD_STATE0
	var pr_seed := Game.rng.seed
	var pr_state := Game.rng.state
	var pr_pr := Player.parry_count
	var pr_bl := Player.block_count
	# b) 单次盾反：恰一颗、恰一次结算，rng 逐字不变（V-A1 ①）
	var pb1 := _sw_place(18.0, 0.0, {"speed": 0.0, "dmg": 2.0})
	_pd_open(pl, Player.PARRY_FRAMES)
	pl._update_shield_scan()
	_pd_assert(Game.rng.seed == pr_seed and Game.rng.state == pr_state,
		"P-RNG b 单次盾反结算后 rng=(seed,state) 逐字不变（V-A1 ①）",
		"rng=(%d,%d)" % [Game.rng.seed, Game.rng.state], "rng=(%d,%d)" % [pr_seed, pr_state])
	_pd_assert(Player.parry_count - pr_pr == 1 and _sw_gone(pb1),
		"P-RNG b 反空转：恰 1 盾反且弹被吃（⛔ 守恒绿成「什么都没跑」）",
		"%d/%s" % [Player.parry_count - pr_pr, str(_sw_gone(pb1))], "1/true")
	# c) 同一次 RAISE 内连续 3 次盾反（V-A1 ②）：一次 _pd_open 后窗不重开，每拍一颗、位置互异
	_pd_open(pl, Player.PARRY_FRAMES)
	var pr_c := Player.parry_count
	var pc1 := _sw_place(18.0, 45.0, {"speed": 0.0, "dmg": 2.0})
	pl._update_shield_scan()
	_pd_assert(Game.rng.seed == pr_seed and Game.rng.state == pr_state,
		"P-RNG c① 同 RAISE 连续第 1 次盾反后 rng 逐字不变（V-A1 ②）",
		"rng=(%d,%d)" % [Game.rng.seed, Game.rng.state], "rng=(%d,%d)" % [pr_seed, pr_state])
	pl._parry_hit_cd = 0
	var pc2 := _sw_place(18.0, 135.0, {"speed": 0.0, "dmg": 2.0})
	pl._update_shield_scan()
	_pd_assert(Game.rng.seed == pr_seed and Game.rng.state == pr_state,
		"P-RNG c② 同 RAISE 连续第 2 次盾反后 rng 逐字不变（V-A1 ②）",
		"rng=(%d,%d)" % [Game.rng.seed, Game.rng.state], "rng=(%d,%d)" % [pr_seed, pr_state])
	pl._parry_hit_cd = 0
	var pc3 := _sw_place(18.0, 225.0, {"speed": 0.0, "dmg": 2.0})
	pl._update_shield_scan()
	_pd_assert(Game.rng.seed == pr_seed and Game.rng.state == pr_state,
		"P-RNG c③ 同 RAISE 连续第 3 次盾反后 rng 逐字不变（V-A1 ②）",
		"rng=(%d,%d)" % [Game.rng.seed, Game.rng.state], "rng=(%d,%d)" % [pr_seed, pr_state])
	_pd_assert(Player.parry_count - pr_c == 3,
		"P-RNG c 反空转：同一次 RAISE 内恰 3 次盾反（⛔ 用 BLOCK 冒充 PARRY）",
		Player.parry_count - pr_c, 3)
	# d) BLOCK 分支（V-A1 ③）：dmg=1 ⇒ int(1×0.5)==0 不进受伤管线（P6 第 2 颗同款口径）
	_pd_open(pl, 0)
	var pd1 := _sw_place(18.0, 315.0, {"speed": 0.0, "dmg": 1.0})
	pl._update_shield_scan()
	_pd_assert(Game.rng.seed == pr_seed and Game.rng.state == pr_state,
		"P-RNG d 硬格结算后 rng 逐字不变（V-A1 ③；截断 0 ⇒ 无伤害出口）",
		"rng=(%d,%d)" % [Game.rng.seed, Game.rng.state], "rng=(%d,%d)" % [pr_seed, pr_state])
	_pd_assert(Player.block_count - pr_bl == 1 and _sw_gone(pd1),
		"P-RNG d 反空转：恰 1 硬格且弹被吃",
		"%d/%s" % [Player.block_count - pr_bl, str(_sw_gone(pd1))], "1/true")
	# e) 返还预留：spawn_player_bullet 被调用那一拍后仍逐字相等（H9 全参位实调，zhushan 模板值）
	var pe_kids := entities.get_child_count()
	spawn_player_bullet(pl.global_position + Vector2(40.0, 0.0), Vector2.RIGHT, 250.0, 2.0, 0,
		Color(1.0, 0.62, 0.25), 1.0, 0.0, 1.4, 0, 0.0, false, false, false, 0, 0)
	var pe = entities.get_child(entities.get_child_count() - 1)
	_pd_assert(Game.rng.seed == pr_seed and Game.rng.state == pr_state,
		"P-RNG e spawn_player_bullet 那一拍后 rng 逐字不变（返还弹预留位；V-A1 边界态）",
		"rng=(%d,%d)" % [Game.rng.seed, Game.rng.state], "rng=(%d,%d)" % [pr_seed, pr_state])
	_pd_assert(pe is Bullet and pe.friendly == true and entities.get_child_count() == pe_kids + 1,
		"P-RNG e 反空转：真生成了一颗 friendly 弹（⛔ 空调 spawn 占位）",
		"%s/%s/%d" % [str(pe is Bullet), str(pe.friendly), entities.get_child_count() - pe_kids],
		"true/true/1")
	pe.queue_free()
	await _sw_clear()
	# ── P-K8｜八向环的档位输入实测（3 条）：验证口径 V-A4「⚪ 反向」那条的盘上形状 ──
	# 三态冷却（`_parry_hit_cd > 0` 走 BLOCK／`< 0` 直接跳过／`== 0` 且窗开走 PARRY）决定了同一拍内的去向：
	# 首颗 PARRY 把 cd 置正 ⇒ 第 2 颗走 BLOCK 并把 cd 置负 ⇒ 后 6 颗既不被处理也不进第二次 BLOCK 结算。
	# 🔴 本面钉的是「走 PARRY 分支的颗数＝1」＝A-2 里 k 的定义；⛔ 把 k 写成同帧敌弹总数（八向环会撑成 8，白嫖扇档）。
	_ml_equip("sh_bulwark", 99)
	_pd_open(pl, Player.PARRY_FRAMES)
	var k8_pr := Player.parry_count
	var k8_bl := Player.block_count
	var k8_reach: float = pl._shield_reach()
	var kb: Array = []
	for k8_i in 8:
		kb.append(_sw_place(18.0, float(k8_i) * 45.0, {"speed": 0.0, "dmg": 1.0}))
	var k8_alive := 0
	var k8_max_d := 0.0
	for k8_b in kb:
		if not _sw_gone(k8_b):
			k8_alive += 1
		var k8_d: float = k8_b.global_position.distance_to(pl.global_position)
		if k8_d > k8_max_d:
			k8_max_d = k8_d
	pl._update_shield_scan()
	var k8_gone := 0
	for k8_b in kb:
		if _sw_gone(k8_b):
			k8_gone += 1
	_pd_assert(Player.parry_count - k8_pr == 1,
		"P-K8 八向环同一拍内走 PARRY 分支的颗数＝1（V-A4 反向：k 只能 1，⛔ 取同帧敌弹总数）",
		Player.parry_count - k8_pr, 1)
	_pd_assert(Player.block_count - k8_bl == 1 and k8_gone == 2,
		"P-K8 八向环同拍去向实测（现测形状）：BLOCK 颗数／被吃颗数／未处理颗数",
		"%d/%d/%d" % [Player.block_count - k8_bl, k8_gone, 8 - k8_gone], "1/2/6")
	_pd_assert(kb.size() == 8 and k8_alive == 8 and k8_max_d <= k8_reach,
		"P-K8 前提反证：八颗同拍、实测最远距离落在盾 reach 内、扫描前无一被吃（⛔ 空环冒充）",
		"%d/%d/%.0f<=%.0f" % [kb.size(), k8_alive, k8_max_d, k8_reach], "8/8/18<=34")
	for k8_b in kb:
		if is_instance_valid(k8_b):
			k8_b.queue_free()
	await _sw_clear()

	Game.rng.state = s_state
	pl.autopilot = s_auto
	pl.relic_shield_t = s_shield_t
	pl._invuln_t = s_invuln
	pl.shield_charges = s_charges
	pl.control_locked = s_locked
	pl._immortal = s_mortal
	pl.sigil_ward = s_ward
	abyss_dmg_mult = s_abyss
	pl.hp = p_hp0
	pl._parry_frames_left = s_frames_left
	pl._parry_hit_cd = s_hit_cd
	pl._stance_t = s_stance
	pl.weapon_slots = s_slots
	pl.slot = s_slot
	pl.slot_mags = s_mags
	for wid in ["sh_bulwark", "ml_cleaver"]:
		if not s_mags.has(wid):
			pl.slot_mags.erase(wid)	# ⛔ 把探针装备键留在表里＝下一局 mag() 读到探针余弹
	pl._reload_t = s_reload
	pl._fire_cd = s_cd
	pl._swap_t = s_swap
	pl._aim = s_aim
	_ml_restore_stats(st0)
	_spawn_cd = s_spawn
	Dev.check(_pd_checked == _PD_DECLARED, "parry",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_pd_checked, _PD_DECLARED])
	print("[SMOKE-PARRY] done checked=%d declared=%d parry_total=%d block_total=%d absorbed_total=%d hp_restored=%s" % [
		_pd_checked, _PD_DECLARED, Player.parry_count - p_parry0,
		Player.block_count - p_block0, Player.shield_absorbed_dmg - p_abs0, str(int(pl.hp) == p_hp0)])





## 局末结算：把本局累计拾取折算成结晶（一次性，幂等）
## 返回给结算屏显示的文案（空串 = 不显示）
func _settle_meta() -> String:
	if _run_settled:
		return ""
	_run_settled = true
	var picked := Game.run_diamonds_earned
	var floor_num := Game.max_floor   # 用「到达过的最深层」，不是死亡时的当前层
	var kills := Game.kills
	# SMOKE 下默认不结算（反复死亡会把隔离档刷爆，也让回归基线不可复现）；
	# 需要验证结算链路时用 SMOKE_META_SETTLE=1 显式开启
	if _smoke and OS.get_environment("SMOKE_META_SETTLE") == "":
		print("[SMOKE-META-EXTRA] settle skipped picked=%d floor=%d kills=%d" % [picked, floor_num, kills])
		return ""
	# 地窖印记 shards 结算（Sprint 11 C）：floor(cleared × META_RATE)，纯确定性无 rng
	var shard_gain := Game.settle_shards(Game.max_floor)
	# D 每日挑战：记录当日最佳（层数优先，同层比时间）
	if Game.daily_mode:
		Game.record_daily_best(Game.max_floor, Game.time)
	if _smoke:
		print("[SMOKE-SIGIL] shards +%d balance=%d" % [shard_gain, int(Game.sigils["shards"])])
	var stats := _run_stats()
	# Sprint 23 (B)：覆盖前连绩快照——纯读内存态（零 IO/零 rng），必须在覆盖式 set_codex_last_run
	# 抹掉 last_run 之前读（代价 1 实测：stats 只有 5 个 STATS_KEYS 键，oath_streak 塞进 stats
	# 会被白名单静默丢弃——实稿 §五 V3/n3）
	var prev_streak := _read_oath_streak()
	Game.set_codex_last_run(stats)   # Sprint 13 C：上局复盘快照（codex.cfg 持久化）
	_write_codex_replay(prev_streak)   # Sprint 16 A/B + 23 B：誓约+抉择+连绩同一次写盘（防撕裂 T3；两次写盘为既定代价）
	var r := Game.meta_settle_run(stats)
	_boost_ticked = true   # meta_settle_run 内部已递减一次引导加成
	var pay := int(r.get("payout", 0))
	var balance := int(r.get("crystals", 0))
	Dev.info("meta", "局末结算 +%d 结晶（累计拾取 %d / 第 %d 层 / %d 击杀），余额 %d" % [
		pay, picked, floor_num, kills, balance])
	if _smoke:
		print("[SMOKE-META] settle payout=%d balance=%d picked=%d floor=%d kills=%d" % [
			pay, balance, picked, floor_num, kills])
	if pay <= 0:
		return ""
	return "本局结算  +%d 结晶   ·   余额 %d" % [pay, balance]


func restart() -> void:
	_tick_boost_once()
	Game.reset()
	get_tree().paused = false
	get_tree().reload_current_scene()


## SMOKE 调试：全树贴图清单（找可疑/缺图）
func _dump_entities() -> void:
	var prop_counts := {}
	for p in get_tree().get_nodes_in_group("props"):
		prop_counts[p.kind] = int(prop_counts.get(p.kind, 0)) + 1
	print("[DUMP] props: ", prop_counts)
	print("[DUMP] ---- 全树贴图 ----")
	_scan_all(get_tree().root, 0)


func _scan_all(n: Node, depth: int) -> void:
	if depth > 6:
		return
	if n is Sprite2D:
		var t: Texture2D = n.texture
		var info := "<NULL>"
		if t is AtlasTexture:
			info = "atlas=%s region=%s" % [t.atlas.resource_path if t.atlas else "NULL", t.region]
		elif t != null:
			info = t.resource_path
		print("[DUMP] S %s pos=%s scale=%s mod=%s %s" % [n.get_parent().get_class(), n.global_position.round(), n.scale, n.modulate, info])
	elif n is AnimatedSprite2D:
		var sf: SpriteFrames = n.sprite_frames
		print("[DUMP] A %s pos=%s scale=%s anim=%s frames=%s" % [
			n.get_parent().get_class(), n.global_position.round(), n.scale, n.animation,
			(sf.get_frame_count(n.animation) if sf else "NULL")])
	for c in n.get_children():
		_scan_all(c, depth + 1)


## ============================================================================
## Sprint 27 批二 探针：誓约遗赠（SMOKE_OATH_GRANT=1）
## 43 条断言，declared 字面量 43。每条后无条件打印 #NN + 实测值。
## 唯一授予入口 _og_grant()：内部经字符串 call，故全仓授予符号的
## 带括号字面调用点仍恰 1 处（start_run 内那行）——C08 静态门依赖这一点。
## 🔴 本段代码内一律只写 `_oath_grant`（不带括号）；带括号的字面量只由 _OG_SYM_GRANT 拼接产生，
##    否则 C08 全仓扫描会把探针自己的注释/字符串数进去 → 读成 2+ 而假红。
## 本条探针绝不写盘：不调 Game.save_codex() / set_codex_last_run()。
## ============================================================================

const _OG_DECLARED := 43
const _OG_SENTINEL := "__OG_SENTINEL__"
const _OG_PLAIN_SEED := 12345      # 实测该 seed 不走 barren（口径 §0.4 实验 D：默认档开局 3）
const _OG_E2E_SEED := 777          # 实测该 seed 掷出 modifier=barren（口径 §0.4 实验 E：13）

var _og_checked := 0
var _og_sig_cnt := 0               # diamonds_changed 触发次数
var _og_sig_last := -999999        # 末次实参
var _og_wire_fail := 0             # 探针是否接上授予函数（字符串 call 无静态检查，必须运行期自证）
var _og_src: PackedStringArray = []   # game_main.gd 源码行（C08/E04/E05 用）
var _og_body := Vector2i(-1, -1)      # start_run 函数体 [首行, 末行]（1-based）；E04/E05 只在此范围定位
var _og_snap := {}

const _OG_SYM_GRANT := "_oath" + "_grant()"   # 值即授予符号的带括号形式，但源码里不构成字面调用
const _OG_TAG := "誓约遗赠"          # 必须等于生产常量 _OG_TOAST_TAG 的字面值


func _test_oath_grant() -> void:
	_og_checked = 0   # R7 §15.1.4 入口复位
	_og_snap = _og_snapshot()
	_og_load_src()
	Game.diamonds_changed.connect(_og_on_diamonds)
	print("[SMOKE-OATH-GRANT] entry diamonds=%d last_run_oath=%s streak=%s daily=%s has_grant=%s has_amount=%s" % [
		Game.diamonds,
		"empty" if (Game.codex["last_run"].get("oath", {}) as Dictionary).is_empty() else "nonempty",
		str(Game.codex["last_run"].get("oath_streak", "<none>")),
		str(Game.daily_mode),
		str(has_method("_oath_grant")), str(has_method("_oath_grant_amount"))])
	if not has_method("_oath_grant") or not has_method("_oath_grant_amount"):
		print("[SMOKE-OATH-GRANT] FATAL 授予函数不存在 → 43 条全部 measured=MISSING 且 ok=false")
	_og_group_a()
	_og_group_b()
	_og_group_c()
	_og_group_g()
	_og_group_d()
	_og_group_f()
	_og_group_e()          # 🔴 必须最后
	Game.diamonds_changed.disconnect(_og_on_diamonds)
	_og_restore()
	Dev.check(_og_checked == _OG_DECLARED, "oath_grant",
		"自校验失败: checked(%d) != declared(%d)" % [_og_checked, _OG_DECLARED])
	Dev.check(_og_wire_fail == 0, "oath_grant",
		"探针未接上授予函数：字符串 call 无静态检查，_oath_grant 不存在或名字写错（wire_fail=%d）" % _og_wire_fail)
	print("[SMOKE-OATH-GRANT] done checked=%d declared=%d" % [_og_checked, _OG_DECLARED])


# ---------------------------------------------------------------- 基础设施

func _og_on_diamonds(n: int) -> void:
	_og_sig_cnt += 1
	_og_sig_last = n


func _og_sig_reset() -> void:
	_og_sig_cnt = 0
	_og_sig_last = -999999


## 每条断言唯一出口：先计数、再 Dev.check、最后无条件 print（顺序不许换）
func _og_assert(ok: bool, nn: String, what: String, measured, expect) -> void:
	_og_checked += 1
	var msg := "%s %s | measured=%s expect=%s" % [nn, what, str(measured), str(expect)]
	Dev.check(ok, "oath_grant", msg)
	print("[SMOKE-OATH-GRANT] #%02d %s measured=%s expect=%s ok=%s" % [
		_og_checked, nn + " " + what, str(measured), str(expect), str(ok)])


## 唯一授予漏斗：探针不许直接写授予符号的带括号字面调用（C08 全仓只许 1 处）
## 🔴 字符串 call 绕过静态检查，函数名写错只在运行期炸 → 必须 has_method 硬检查，不成立判红、不许静默
func _og_grant() -> void:
	if not has_method("_oath_grant"):
		_og_wire_fail += 1
		print("[SMOKE-OATH-GRANT] wire_fail 探针未接上授予函数（字符串 call 无此方法）")
		return
	call(&"_oath_grant")


func _og_amount(s: int) -> int:
	if not has_method("_oath_grant_amount"):
		return -9999
	return _oath_grant_amount(s)


func _og_oath_ne() -> Dictionary:
	# oath 非空：B01-B06/B08-B10、C、D、E 全部用它，把「未立誓」这一维留给 B07 独占
	return {"id": "untouched", "name": "不受伤", "desc": "probe",
		"done": true, "cur": 9, "need": 9}


func _og_set_last_run(oath: Dictionary, streak, with_key: bool) -> void:
	var lr: Dictionary = Game.codex["last_run"]
	lr["oath"] = oath.duplicate(true)
	if with_key:
		lr["oath_streak"] = streak
	else:
		lr.erase("oath_streak")
	Game.codex["last_run"] = lr


## 拉平基线：三通道 + 信号计数 + 哨兵文本。绝不调 _roll_modifier/Data.roll_modifier（抽 rng 撞 F 组）
func _og_flat(baseline: int = 0) -> void:
	Game.diamonds = baseline
	Game.run_diamonds_earned = 0
	_oath_counters.clear()
	Game._reso_pickups = 0
	resonance = 0
	Game.daily_mode = false
	if is_instance_valid(hud):
		hud._toast.text = _OG_SENTINEL
	_og_sig_reset()


func _og_toast() -> String:
	return hud._toast.text if is_instance_valid(hud) else "<no-hud>"


func _og_label() -> String:
	return hud._diamond_label.text if is_instance_valid(hud) else "<no-hud>"


## 只取标签里的数字串——本批 HUD 写法是纯 str(n)（hud.gd:300），按「文本是否等于 str(n)」判，
## 取不到就打印原文，由核验方看清是格式问题还是数值问题。
func _og_label_num() -> String:
	var t := _og_label()
	var digits := ""
	for i in t.length():
		var c := t[i]
		if c >= "0" and c <= "9":
			digits += c
		elif digits != "":
			break
	return digits if digits != "" else t


# ---------------------------------------------------------------- A 组（9，纯函数）

func _og_group_a() -> void:
	_og_assert(_og_amount(0) == 0, "A01", "amount(0)=0", _og_amount(0), 0)
	_og_assert(_og_amount(1) == 3, "A02", "amount(1)=3", _og_amount(1), 3)
	_og_assert(_og_amount(2) == 5, "A03", "amount(2)=5", _og_amount(2), 5)
	_og_assert(_og_amount(3) == 8, "A04", "amount(3)=8", _og_amount(3), 8)
	_og_assert(_og_amount(4) == 8, "A05", "amount(4)=8", _og_amount(4), 8)
	_og_assert(_og_amount(99) == 8, "A06", "amount(99)=8", _og_amount(99), 8)
	_og_assert(_og_amount(-1) == 0, "A07", "amount(-1)=0", _og_amount(-1), 0)
	# A08：13 点手写期望（禁公式）。旁证行不带 #NN
	var pts := [-2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
	var want := [0, 0, 0, 3, 5, 8, 8, 8, 8, 8, 8, 8, 8]
	var bad := 0
	var got_line: Array = []
	for i in pts.size():
		var got := _og_amount(int(pts[i]))
		got_line.append("s=%d→%d" % [int(pts[i]), got])
		if got != int(want[i]):
			bad += 1
	print("[SMOKE-OATH-GRANT] a08 detail: %s" % " ".join(got_line))
	_og_assert(bad == 0, "A08", "13 点逐点全等", "%d 点错" % bad, "0 点错")
	# A09：去重集合恰 {0,3,5,8}
	var seen := {}
	for s in range(-2, 13):
		seen[_og_amount(int(s))] = true
	var keys := seen.keys()
	keys.sort()
	var set_ok := keys.size() == 4 and keys.has(0) and keys.has(3) and keys.has(5) and keys.has(8)
	print("[SMOKE-OATH-GRANT] a09 detail: distinct=%s" % str(keys))
	_og_assert(set_ok, "A09", "取值集合=={0,3,5,8}", str(keys), "[0, 3, 5, 8]")


# ---------------------------------------------------------------- B 组（10，基线探针手工置）

func _og_group_b() -> void:
	# B01 无 oath_streak 键（oath 非空！）
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 0, false); _og_grant()
	_og_assert(Game.diamonds == 0, "B01", "无 streak 键→不发", Game.diamonds, 0)
	# B02 字符串 "3"
	_og_flat(0); _og_set_last_run(_og_oath_ne(), "3", true); _og_grant()
	print("[SMOKE-OATH-GRANT] b02 detail: naive_int=%d (必须 3，用来证明不能用朴素 int())" % int("3"))
	_og_assert(Game.diamonds == 0, "B02", "streak=\"3\"→不发", Game.diamonds, 0)
	# B03 float 2.9 → 截断 2 → +5
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 2.9, true); _og_grant()
	_og_assert(Game.diamonds == 5, "B03", "streak=2.9→+5", Game.diamonds, 5)
	# B04 bool true
	_og_flat(0); _og_set_last_run(_og_oath_ne(), true, true); _og_grant()
	_og_assert(Game.diamonds == 0, "B04", "streak=true→不发", Game.diamonds, 0)
	# B05 负数
	_og_flat(0); _og_set_last_run(_og_oath_ne(), -5, true); _og_grant()
	_og_assert(Game.diamonds == 0, "B05", "streak=-5→不发", Game.diamonds, 0)
	# B06 null
	_og_flat(0); _og_set_last_run(_og_oath_ne(), null, true); _og_grant()
	_og_assert(Game.diamonds == 0, "B06", "streak=null→不发", Game.diamonds, 0)
	# B07 🔴 棘轮：oath 缺键 + streak=3 → 必须 0
	_og_flat(0); _og_set_last_run({}, 3, true); _og_grant()
	_og_assert(Game.diamonds == 0, "B07", "oath 空+streak3→不发(棘轮)", Game.diamonds, 0)
	# B08 oath 非空 + streak=0 → 0 且不扣成负
	_og_flat(7); _og_set_last_run(_og_oath_ne(), 0, true); _og_grant()
	_og_assert(Game.diamonds == 7 and Game.diamonds >= 0, "B08",
		"未兑现→0 且不扣负", Game.diamonds, "7 且 >=0")
	# B09 基线 7 + streak 3 → 15（唯一抓覆盖式写法）
	_og_flat(7); _og_set_last_run(_og_oath_ne(), 3, true); _og_grant()
	_og_assert(Game.diamonds == 15, "B09", "7+8=15 叠加非覆盖", Game.diamonds, 15)
	# B10 purse 真实路径：X / Y 差值
	var x10 := _og_purse_case(0)
	var y10 := _og_purse_case(3)
	print("[SMOKE-OATH-GRANT] b10 detail: X=%d Y=%d" % [x10, y10])
	_og_assert(y10 - x10 == 8 and x10 >= 15, "B10", "purse Δ=8 且 X>=15",
		"X=%d Y=%d Δ=%d" % [x10, y10, y10 - x10], "X>=15 且 Δ=8")


## purse 真实路径（走 _apply_sigil_contract，不是手工置 15）
func _og_purse_case(streak: int) -> int:
	Game.sigils["equipped"] = "purse"
	_og_flat(0)
	_apply_sigil_contract()                      # ← 真实分支：Game.diamonds = 15
	_og_set_last_run(_og_oath_ne(), streak, true)
	_og_grant()
	return Game.diamonds


# ---------------------------------------------------------------- C 组（9）

func _og_group_c() -> void:
	# C01 信号：次数 + 末次实参（只断信号侧；HUD 侧由 G01 单独断）
	_og_flat(7); _og_set_last_run(_og_oath_ne(), 3, true); _og_grant()
	print("[SMOKE-OATH-GRANT] c01 detail: sigcnt=%d lastarg=%d diamonds=%d" % [
		_og_sig_cnt, _og_sig_last, Game.diamonds])
	_og_assert(_og_sig_cnt >= 1 and _og_sig_last == Game.diamonds, "C01",
		"信号触发且末参==总值", "cnt=%d last=%d d=%d" % [_og_sig_cnt, _og_sig_last, Game.diamonds], "cnt>=1 last==d")
	# C02 run_diamonds_earned Δ
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 3, true)
	var e0 := Game.run_diamonds_earned
	_og_grant()
	_og_assert(Game.run_diamonds_earned - e0 == 0, "C02", "run_diamonds_earned Δ=0",
		Game.run_diamonds_earned - e0, 0)
	# C03 diamonds_picked Δ
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 3, true)
	var o0: int = int(_oath_counters.get("diamonds_picked", 0))
	_og_grant()
	var o1: int = int(_oath_counters.get("diamonds_picked", 0))
	_og_assert(o1 - o0 == 0, "C03", "diamonds_picked Δ=0", o1 - o0, 0)
	# C04 _reso_pickups Δ + resonance Δ（has_resocore=true 才触发该通路）
	var keep_core: bool = player.has_resocore
	player.has_resocore = true
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 3, true)
	var rp0 := Game._reso_pickups
	var rs0 := resonance
	_og_grant()
	var rp1 := Game._reso_pickups
	var rs1 := resonance
	player.has_resocore = keep_core
	_og_assert(rp1 - rp0 == 0 and rs1 - rs0 == 0, "C04", "_reso_pickups Δ=0 且 resonance Δ=0",
		"resoΔ=%d resonanceΔ=%d" % [rp1 - rp0, rs1 - rs0], "0 且 0")
	# C05 daily=true → 不发、无 toast
	_og_flat(7); _og_set_last_run(_og_oath_ne(), 3, true)
	Game.daily_mode = true
	_og_grant()
	var d05 := Game.diamonds
	var t05 := _og_toast()
	Game.daily_mode = false
	_og_assert(d05 == 7 and t05 == _OG_SENTINEL, "C05", "daily 不发且无 toast",
		"d=%d toast=%s" % [d05, t05], "d=7 toast=" + _OG_SENTINEL)
	# C06 daily=false → 正常发
	_og_flat(7); _og_set_last_run(_og_oath_ne(), 3, true); _og_grant()
	_og_assert(Game.diamonds == 15, "C06", "daily=false 正常 +8", Game.diamonds, 15)
	# C07 两次完整 start_run 幂等（rng seed+state 双还原；本批唯一未实测项，飘了如实报）
	var r := _og_e2e_raw(3, "", _OG_E2E_SEED)
	var r2 := _og_e2e_raw(3, "", _OG_E2E_SEED)
	print("[SMOKE-OATH-GRANT] c07 detail: run1=%d run2=%d" % [int(r["diamonds"]), int(r2["diamonds"])])
	_og_assert(int(r["diamonds"]) == int(r2["diamonds"]), "C07", "两次 start_run 残响相同",
		"%d vs %d" % [int(r["diamonds"]), int(r2["diamonds"])], "相等")
	# C08 静态门：字面调用点恰 1（排除 func/static func 定义行；词边界防 _test_oath_grant 自命中）
	var call_lines := _og_grant_call_lines()
	print("[SMOKE-OATH-GRANT] c08 detail: call_lines=%s" % str(call_lines))
	_og_assert(call_lines.size() == 1, "C08", "授予符号字面调用点==1",
		"count=%d lines=%s" % [call_lines.size(), str(call_lines)], 1)
	# C09 不缓存：3 → 授予 8；改 1 → 再授予应为 3
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 3, true); _og_grant()
	var after3 := Game.diamonds
	_og_set_last_run(_og_oath_ne(), 1, true); _og_grant()
	_og_assert(Game.diamonds - after3 == 3, "C09", "改 streak=1 后 Δ=3（不留 8）",
		Game.diamonds - after3, 3)

# ---------------------------------------------------------------- G 组（1，真实 HUD 标签）

## 只读用户能看见的那个字符串（hud.gd:300 就是 _diamond_label.text = str(n)）。
## 禁 mock、禁读 hud 内部缓存字段——「连了信号」是静态事实，「显示对了」必须实测。
func _og_group_g() -> void:
	_og_flat(7); _og_set_last_run(_og_oath_ne(), 3, true); _og_grant()
	var new_total := Game.diamonds                       # 期望 15
	var lab := _og_label_num()
	print("[SMOKE-OATH-GRANT] g01 detail: label_raw=%s label_num=%s diamonds=%d" % [
		_og_label(), lab, Game.diamonds])
	_og_assert(lab == str(new_total), "G01", "真实 hud 标签数字==Game.diamonds", lab, str(new_total))


# ---------------------------------------------------------------- D 组（5，文案）

func _og_group_d() -> void:
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 3, true); _og_grant()
	var t1 := _og_toast()
	_og_assert(t1.begins_with(_OG_TAG), "D01", "toast 以「誓约遗赠」开头", t1, _OG_TAG + "…")
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 2, true); _og_grant()
	var t2 := _og_toast()
	_og_assert(t2.contains("2 局"), "D02", "含连绩局数 2 局", t2, "…2 局…")
	_og_assert(t2.contains("+5"), "D03", "含回流实值 +5", t2, "…+5…")
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 0, true); _og_grant()
	_og_assert(_og_toast() == _OG_SENTINEL, "D04", "streak=0 无 toast（哨兵未变）",
		_og_toast(), _OG_SENTINEL)
	var clash := ""
	for k in Data.OATH_CONDITIONS.keys():
		if String(Data.OATH_CONDITIONS[k].get("name", "")) == _OG_TAG:
			clash = String(k)
	_og_assert(clash == "", "D05", "「誓约遗赠」不与任何誓约名相同", clash, "无同名")


# ---------------------------------------------------------------- F 组（2，零 rng）

func _og_group_f() -> void:
	_og_flat(0); _og_set_last_run(_og_oath_ne(), 3, true)
	var s0 := Game.rng.seed
	var fx0 := Game.fx_rng.seed
	var st0 := Game.rng.state
	_og_grant()
	_og_assert(Game.rng.seed == s0 and Game.fx_rng.seed == fx0 and Game.rng.state == st0, "F01",
		"授予前后 两个 seed + rng.state 不变",
		"seed %d→%d fx %d→%d state_changed=%s" % [s0, Game.rng.seed, fx0, Game.fx_rng.seed,
			str(Game.rng.state != st0)], "全不变")
	var a3a := _og_amount(3)
	var a3b := _og_amount(3)
	var polluted := _og_amount_body_polluted()   # R7 §15.1.2 静态半边改由探针内自判
	print("[SMOKE-OATH-GRANT] f02 detail: 静态半边由 F02 源码定位自判闭合（R7 落地后） polluted=%d" % polluted)
	_og_assert(polluted == 0 and a3a == 8 and a3b == 8, "F02", "同输入钉字面 8 且 amount 体内零全局引用",
		"a3a=%d a3b=%d polluted=%d" % [a3a, a3b, polluted], "8 且 8 且 0")


# ---------------------------------------------------------------- E 组（7，🔴 必须最后）

func _og_group_e() -> void:
	# E01 无印记：控制组 streak=0 vs 处理组 streak=3（同 rng 起点，只断差值）
	var e1 := _og_e2e_pair(0, 3, "", _OG_PLAIN_SEED)
	var d1x := int(e1[0]["diamonds"])
	var d1y := int(e1[1]["diamonds"])
	print("[SMOKE-OATH-GRANT] e2e run=E01 ctrl diamonds=%d run_seed=%s | treat diamonds=%d run_seed=%s modifier=%s" % [
		d1x, str(e1[0]["run_seed"]), d1y, str(e1[1]["run_seed"]), str(e1[1]["modifier"])])
	_og_assert(d1y - d1x == 8, "E01", "E2E 差值 +8", d1y - d1x, 8)
	# E02 purse
	var e2 := _og_e2e_pair(0, 3, "purse", _OG_PLAIN_SEED)
	var d2x := int(e2[0]["diamonds"])
	var d2y := int(e2[1]["diamonds"])
	print("[SMOKE-OATH-GRANT] e2e run=E02 ctrl diamonds=%d | treat diamonds=%d" % [d2x, d2y])
	_og_assert(d2y - d2x == 8 and d2x >= 15, "E02", "purse Δ=8 且 X>=15",
		"X=%d Y=%d Δ=%d" % [d2x, d2y, d2y - d2x], "X>=15 Δ=8")
	# E03 seed 777（barren 场景）
	var e3 := _og_e2e_pair(0, 3, "", _OG_E2E_SEED)
	var d3x := int(e3[0]["diamonds"])
	var d3y := int(e3[1]["diamonds"])
	print("[SMOKE-OATH-GRANT] e2e run=E03 ctrl=%d treat=%d modifier=%s" % [
		d3x, d3y, str(e3[1]["modifier"])])
	_og_assert(d3y - d3x == 8, "E03", "barren 场景差值仍 8", d3y - d3x, 8)
	# E04 / E05 🔴 源码序断言：一次读取算完三个锚点，读失败则两条一起红（不许 PENDING、不许静默跳过）
	# 三个锚点一律只在 start_run() 函数体内定位（探针自身在文件末尾，天然落在范围外，不吃自己的子串）
	var gl := _og_lines_in_body(_OG_SYM_GRANT)
	var sl := _og_lines_in_body("_apply_sigil_contract()")
	var rl := _og_lines_in_body("Game.run_seed = Game.rng.seed")
	var g0 := int(gl[0]) if gl.size() > 0 else -1
	var s1 := int(sl[0]) if sl.size() > 0 else -1
	var rr := int(rl[0]) if rl.size() > 0 else -1
	print("[SMOKE-OATH-GRANT] e04e05 detail: body=%s grant_call_lines=%s sigil_call_lines=%s run_seed_lines=%s src_lines=%d" % [
		str(_og_body), str(gl), str(sl), str(rl), _og_src.size()])
	# 源码读不到 / start_run 找不到 / 锚点找不到 ⇒ -1 ⇒ 两条同时红（这就是设计意图，不是跳过）
	_og_assert(g0 > 0 and s1 > 0 and g0 > s1, "E04", "grant 调用行 > sigil 调用行",
		"grant=%d sigil=%d" % [g0, s1], "grant>sigil>0")
	_og_assert(g0 > 0 and rr > 0 and g0 < rr, "E05", "grant 调用行 < run_seed 行",
		"grant=%d run_seed=%d" % [g0, rr], "0<grant<run_seed")
	# E06 run_seed 逐字相同
	var rs_a := str(e1[0]["run_seed"])
	var rs_b := str(e1[1]["run_seed"])
	_og_assert(rs_a == rs_b, "E06", "两次 run_seed 逐字相同", "%s vs %s" % [rs_a, rs_b], "相等")
	# E07 地图指纹（房间序 + kinds 序）逐字相同
	var fp_a := str(e1[0]["fp"])
	var fp_b := str(e1[1]["fp"])
	print("[SMOKE-OATH-GRANT] e07 detail: fp_ctrl=%s | fp_treat=%s" % [fp_a, fp_b])
	_og_assert(fp_a == fp_b, "E07", "层1 地图指纹逐字相同", "equal" if fp_a == fp_b else "DIFF", "equal")


## 一对 E2E：控制组/处理组用同一 rng 起点（seed + state 双还原），只变 last_run
func _og_e2e_pair(streak_ctrl: int, streak_treat: int, sigil: String, seed_value: int) -> Array:
	var x := _og_e2e_raw(streak_ctrl, sigil, seed_value)
	var y := _og_e2e_raw(streak_treat, sigil, seed_value)
	return [x, y]


func _og_e2e_raw(streak: int, sigil: String, seed_value: int) -> Dictionary:
	Game.sigils["equipped"] = sigil
	Game.daily_mode = false
	# 控制组也是「立誓未兑现」（oath 非空 + streak=0），不混入「未立誓」这一维
	Game.codex["last_run"]["oath"] = _og_oath_ne()
	Game.codex["last_run"]["oath_streak"] = streak
	# 🔴 双还原：只还原 .state 不够（reset/daily 路径会读 .seed）
	Game.rng.seed = seed_value
	Game.rng.state = seed_value * 2654435761                      # 固定起点，避免依赖上一次消耗
	start_run()
	return {"diamonds": Game.diamonds, "run_seed": Game.run_seed,
		"modifier": modifier, "fp": _og_fp()}


## 与 _smoke_fingerprint 同一算法，但不打 [SMOKE-META] 前缀
func _og_fp() -> String:
	if dungeon == null:
		return "<no-dungeon>"
	var coords: Array = []
	for c in dungeon.rooms.keys():
		coords.append(c)
	coords.sort_custom(func(a, b): return str(a) < str(b))
	var rooms_s: Array = []
	var kinds_s: Array = []
	for c in coords:
		rooms_s.append(str(c))
		kinds_s.append(String(dungeon.rooms[c].get("kind", "?")))
	return ",".join(rooms_s) + "|" + ",".join(kinds_s)


# ---------------------------------------------------------------- 源码扫描
# C08  走全仓（「字面调用点全仓恰 1 处」是仓库级事实）
# E04/E05 走 start_run 函数体（「调用点在契约之后、run_seed 之前」是函数体内事实）

func _og_load_src() -> void:
	_og_src = []
	_og_body = Vector2i(-1, -1)
	var f := FileAccess.open("res://scripts/game_main.gd", FileAccess.READ)
	if f == null:
		print("[SMOKE-OATH-GRANT] WARN 读不到 res://scripts/game_main.gd → C08/E04/E05 判红（请从源码目录跑）")
		return
	var txt := f.get_as_text()
	f.close()
	_og_src = txt.split("\n")
	_og_body = _og_start_run_body()


## 定位 start_run() 函数体：[func 头下一行, 下一个顶层 func 前一行]，1-based；找不到返回 (-1,-1)
## 🔴 E04/E05 的三个锚点必须在本范围内找，不许全文件扫：
##    ① 探针函数名 _test_oath_grant 里含「_oath_grant」子串，全景扫会撞到自己；
##    ② 限死函数体后「调用点在哪」没有歧义（探针追加在文件末尾，天然落在范围外）。
func _og_start_run_body() -> Vector2i:
	var s := -1
	for i in _og_src.size():
		if _og_src[i].begins_with("func start_run("):
			s = i
			break
	if s < 0:
		return Vector2i(-1, -1)
	var last := _og_src.size() - 1
	for i in range(s + 1, _og_src.size()):
		var ln: String = _og_src[i]
		if ln.begins_with("func ") or ln.begins_with("static func ") or ln.begins_with("class "):
			last = i - 1
			break
	return Vector2i(s + 2, last + 1)          # 首行取 func 头下一行（跳过函数签名本身）


func _og_is_word(c: String) -> bool:
	if c == "_":
		return true
	if c >= "0" and c <= "9":
		return true
	if c >= "a" and c <= "z":
		return true
	if c >= "A" and c <= "Z":
		return true
	return false


## 词边界匹配（左边界）：符号前不能是标识符字符
## （否则 _test_oath_grant 会被误算成调用点，把 C08 读成 2/3）
func _og_line_has_sym(line: String, sym: String) -> bool:
	var i := line.find(sym)
	while i >= 0:
		var left_ok := i == 0 or not _og_is_word(line[i - 1])
		if left_ok:
			return true
		i = line.find(sym, i + 1)
	return false


## 全仓 1-based 行号数组（排除 func/static func 定义行）
## 🔴 不截断探针自身：探针若写了带括号的字面调用，这里就该读出 2 → C08 判红。
##    为了让这条纪律可执行，探针自己用 _OG_SYM_GRANT 拼接符号，源码里不出现字面量。
func _og_lines_containing(sym: String, also_exclude_func: bool) -> Array:
	var out: Array = []
	for i in _og_src.size():
		var line: String = _og_src[i]
		if not _og_line_has_sym(line, sym):
			continue
		if line.strip_edges().begins_with("func "):
			continue
		if also_exclude_func and line.strip_edges().begins_with("static func "):
			continue
		out.append(i + 1)
	return out


## start_run 函数体 1-based 行号数组（E04/E05 专用；范围外一律不算，读不到源码则为空）
func _og_lines_in_body(sym: String) -> Array:
	var out: Array = []
	if _og_body.x < 0:
		return out
	for ln in range(_og_body.x, _og_body.y + 1):
		if ln - 1 < _og_src.size() and _og_line_has_sym(_og_src[ln - 1], sym):
			out.append(ln)
	return out


func _og_grant_call_lines() -> Array:
	return _og_lines_containing(_OG_SYM_GRANT, true)


## F02 静态半边的源码定位自判（R7 §15.1.2）：锚 `static func _oath_grant_amount(` 全文件唯一，
## 取其后连续缩进行为函数体，返回体内出现 `Game.`／`player.` 的行数（0＝纯查表）。
## 🔴 ⛔ 全文件正则扫：`_test_oath_grant` 含 `_oath_grant` 子串会撞自己（S27 口径 §0.4，同 C08 词边界那条）。
## 锚缺失／不唯一 ⇒ 返回负哨兵，让 F02 判红而不是静默跳过（读不到源码同样是红，与 _og_load_src 口径一致）。
func _og_amount_body_polluted() -> int:
	var s := -1
	for i in _og_src.size():
		if _og_src[i].begins_with("static func _oath_grant_amount("):
			if s >= 0:
				return -2001
			s = i
	if s < 0:
		return -2002
	var hits := 0
	var i := s + 1
	while i < _og_src.size():
		var ln: String = _og_src[i]
		if ln.strip_edges() == "":
			i += 1
			continue
		if not ln.begins_with("\t"):
			break
		if not ln.strip_edges().begins_with("#"):
			if ln.contains("Game.") or ln.contains("player."):
				hits += 1
		i += 1
	return hits



# ---------------------------------------------------------------- 现场快照与还原

func _og_snapshot() -> Dictionary:
	var t: String = hud._toast.text if is_instance_valid(hud) else ""
	return {
		"equipped": String(Game.sigils.get("equipped", "")),
		"codex": Game.codex.duplicate(true),          # 深拷贝：本探针只改内存态
		"daily": Game.daily_mode,
		"has_resocore": player.has_resocore if is_instance_valid(player) else false,
		"diamonds": Game.diamonds,
		"earned": Game.run_diamonds_earned,
		"reso_pickups": Game._reso_pickups,
		"resonance": resonance,
		"toast": t,
	}


## 🔴 E 组会重建地图/player，运行状态不做完整还原（如实声明，不假装还原了）；
## 只还原「会污染其它探针」的全局配置与存档内存态。
func _og_restore() -> void:
	Game.sigils["equipped"] = String(_og_snap.get("equipped", ""))
	Game.codex = (_og_snap.get("codex", {}) as Dictionary).duplicate(true)
	Game.daily_mode = bool(_og_snap.get("daily", false))
	if is_instance_valid(player):
		player.has_resocore = bool(_og_snap.get("has_resocore", false))
	Game.diamonds = int(_og_snap.get("diamonds", 0))
	Game.run_diamonds_earned = int(_og_snap.get("earned", 0))
	Game._reso_pickups = int(_og_snap.get("reso_pickups", 0))
	resonance = int(_og_snap.get("resonance", 0))
	if is_instance_valid(hud):
		hud._toast.text = String(_og_snap.get("toast", ""))
		hud._diamond_label.text = str(Game.diamonds)
	Game.diamonds_changed.emit(Game.diamonds)
	print("[SMOKE-OATH-GRANT] restore equipped=%s daily=%s diamonds=%d（E 组运行态不还原，已声明）" % [
		String(Game.sigils.get("equipped", "")), str(Game.daily_mode), Game.diamonds])


## ============================================================================
## Sprint 28 批一 探针：净化代价（SMOKE_PURIFY_COST=1）
## 28 条断言，declared 字面量 28（S28 原 24 + S33 的 A01b/A02b/A04b + A07）。每条后无条件打印 #NN + 实测值 + ok= 字段
## （判红口径：Dev.check 只在失败时打 [ERR]；ok=false 计数为第二道门）。
## 净化驱动走真实 _on_shrine_chosen 全链（affordable → execute → 记账 → 回声桶）。
## settle_shards 会 save_sigils()：每次调用前后把 shards 还原到入口快照（直接赋值，不走 add_shards）。
## 🔴 本探针源码不得出现记账赋值符号的带上下文完整字面（F01 是文本级静态门，
##    注释命中也算一处；探针自己的记账式赋值一律走 Game.set("purified_run", …)）。
## ============================================================================

const _PC_DECLARED := 28
var _pc_checked := 0


func _pc_assert(ok: bool, nn: String, what: String, measured, expect) -> void:
	_pc_checked += 1
	var msg := "%s %s | measured=%s expect=%s" % [nn, what, str(measured), str(expect)]
	Dev.check(ok, "purify_cost", msg)
	print("[SMOKE-PURIFY-COST] #%02d %s measured=%s expect=%s ok=%s" % [
		_pc_checked, nn + " " + what, str(measured), str(expect), str(ok)])


func _pc_is_word(c: String) -> bool:
	if c == "_":
		return true
	if c >= "0" and c <= "9":
		return true
	if c >= "a" and c <= "z":
		return true
	if c >= "A" and c <= "Z":
		return true
	return false


## 组卡助手：SHRINE_OFFERS 表项不带 id 键（键名即 id，真链由 _open_shrine 注入）——
## 探针喂裸表项会让 offer["id"] 取值报错、execute 静默中止（首跑实证 7 红同源）。
func _pc_purify_offer() -> Dictionary:
	var o: Dictionary = Data.SHRINE_OFFERS["purify"].duplicate()
	o["id"] = "purify"
	return o


## 负向构造用卡：护盾祝福（残响 -5 → 盾 +1）——零 rng、效果可读数、代价走 spend 只动余额。
## 必须真能落地：置灰早退会让负向断言变前提守卫型恒过（刀五级联伪影的教训）。
func _pc_nonpurify_offer() -> Dictionary:
	var o: Dictionary = Data.SHRINE_OFFERS["ward_boon"].duplicate()
	o["id"] = "ward_boon"
	return o


func _test_purify_cost() -> void:
	_pc_checked = 0   # R7 §15.1.4 入口复位
	var shards0: int = int(Game.sigils["shards"])
	var rng_seed0: int = Game.rng.seed
	var rng_state0: int = Game.rng.state
	var floor0: int = Game.floor_num
	var offers0: Array = _shrine_offers.duplicate()
	var coord0: Vector2i = _shrine_coord
	var echo_choices0: Array = _echo_choices.duplicate()
	var echo_costs0: Dictionary = _echo_costs.duplicate()
	var codex0: Dictionary = Game.codex.duplicate(true)
	var counters0: Dictionary = _oath_counters.duplicate()
	var floors0: Array = Game.calamity_floors.duplicate()
	var redeemed0: Array = Game.redeemed_floors.duplicate()   # S33：赎回账同为探针可改状态，必须入还原清单
	print("[SMOKE-PURIFY-COST] entry shards=%d floors=%s purified=%s" % [
		shards0, str(Game.calamity_floors), str(Game.purified_run)])

	# ---- A 状态（7）----
	_pc_assert(Game.purified_run == false, "A01", "新局开局 purified_run=false", Game.purified_run, false)
	_pc_assert(Game.redeemed_floors.size() == 0, "A01b", "S33 新局开局赎回账空（V-D1）", Game.redeemed_floors.size(), 0)
	Game.set("purified_run", true)
	Game.redeemed_floors.assign([2, 3])   # 自戒：走 assign 造脏账，不留记账位字面
	Game.reset()
	_pc_assert(Game.purified_run == false, "A02", "reset 后 purified_run=false（reset 漏清即红）", Game.purified_run, false)
	_pc_assert(Game.redeemed_floors.size() == 0, "A02b", "S33 reset 后赎回账清零（V-D2，reset 漏清即红）", Game.redeemed_floors.size(), 0)
	Game.calamity_floors = [2]
	Game.floor_num = 2
	Game.sigils["shards"] = shards0
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	_on_shrine_chosen(0)
	_pc_assert(Game.purified_run == true, "A03", "净化全链执行后 purified_run=true（记账漏写/写错字段即红）", Game.purified_run, true)
	_pc_assert(Game.calamity_floors.has(2) == false, "A04", "erase 保留：本层已出灾祸表（删 erase 即红）", Game.calamity_floors.has(2), false)
	_pc_assert(Game.redeemed_floors.count(2) == 1, "A04b", "S33 真链净化后当层入赎回账恰一次（V-D3；漏记账或重复记账即红）", Game.redeemed_floors.count(2), 1)
	_pc_assert(String(Data.SHRINE_OFFERS["purify"].get("cost_kind", "x")) == "" and int(Data.SHRINE_OFFERS["purify"].get("cost", -1)) == 0,
		"A05", "purify cost_kind/cost 字段未动", "%s/%s" % [Data.SHRINE_OFFERS["purify"].get("cost_kind"), Data.SHRINE_OFFERS["purify"].get("cost")], "空串/0")
	# A06 负向：非净化卡走完 execute 全链后，记账位必须仍为 false——刀三的唯一守卫。
	# 起点归零是合法前置（同 B 组），reset 语义由 A02 独守，故本条只打「非净化不该记账」一个面。
	var a06_shield0: int = player.shield_charges
	var a06_dia0: int = Game.diamonds
	Game.set("purified_run", false)
	Game.redeemed_floors.clear()   # S33：赎回账同点位归零，使 A06 的负向面覆盖两本账
	Game.calamity_floors = [2]
	Game.floor_num = 3
	Game.diamonds = 5
	_shrine_offers = [_pc_nonpurify_offer()]
	_shrine_coord = Vector2i.ZERO
	_on_shrine_chosen(0)
	var a06_delta: int = player.shield_charges - a06_shield0
	_pc_assert(Game.purified_run == false and Game.redeemed_floors.size() == 0 and a06_delta == 1, "A06",
		"负向：非净化卡全链执行后不记账（记账挪通用入口即红；盾 +1 兼证链路真跑、置灰早退即红）",
		"purified=%s 赎回=%d 盾变化=%d" % [str(Game.purified_run), Game.redeemed_floors.size(), a06_delta], "false/0/1")
	Game.diamonds = a06_dia0
	player.shield_charges = a06_shield0

	# A07 净化真的把 debuff 撤了（刀 M-9 的唯一守卫）。M-9＝purify 分支把 `_clear_calamity_effects()`
	# 与 `_calamity = ""` 换序：clear 走进空串分支 ⇒ 削减永久固化，而 A03/A04/A04b 只查账不查身 ⇒ 全绿。
	# 首轮刀实跑（knife_out.txt M-9 行 reds=-）坐实这是探针盲区，故补本条把「换序」升级为可证伪断言。
	# frail 选它：apply/clear 是 max_hp 差值增量还原（核验 #3），与层内成长解耦 ⇒ 可写精确等值判据。
	var a07_mh0: int = player.max_hp
	var a07_hp0: int = player.hp
	var a07_cal0 := _calamity
	var a07_floor0 := Game.floor_num
	_calamity = "frail"
	Game.floor_num = 2   # 🔴 先定层再施加：_frail_ratio 经 _calamity_theme_rule 快照读主题，快照在 apply 内现查 floor_num
	Game.calamity_floors = [2]
	_apply_calamity()
	var a07_cut: int = a07_mh0 - player.max_hp
	Game.set("purified_run", false)
	Game.redeemed_floors.clear()
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	_on_shrine_chosen(0)
	var a07_resid: int = player.max_hp - a07_mh0
	_pc_assert(a07_cut >= 1 and a07_resid == 0, "A07",
		"净化真还原 frail 削血上限（clear 与置空换序 ⇒ 削减固化即红；施加没生效亦红）",
		"削减=%d 净化后残差=%d" % [a07_cut, a07_resid], "削减>=1 且 残差=0")
	player.max_hp = a07_mh0
	player.hp = a07_hp0
	player.hp_changed.emit(player.hp, player.max_hp)
	_calamity = a07_cal0
	Game.floor_num = a07_floor0
	# 🔴 赎回账 [2] 故意不清：它是 B 组段首归零的真实上游（A03 的残留被 A06 段首清掉了，清到这里就断源，
	#    刀 M-12 便无面可捕——首轮实跑 M-12 reds=- 即此因）。跨组残留按 D2b 属探针卫生，处置在下游段首。

	# ---- B 结算（6，M=10；META_RATE=2.0 → 基线 20 / 全额 ×1.5 = 30）----
	# B01–B03：R≡0 纯欠债态。🔴 段首必须清赎回账——A03/A06 走过真链后账上有 [2]，
	# 不清则 B02/B03 读到 (N=1,R=1)/(N=2,R=1) 得 25/26 假红（s33_r2_purify.log 实证；期望语义一字未改）
	Game.calamity_floors = []
	Game.redeemed_floors.clear()
	Game.set("purified_run", false)
	Game.sigils["shards"] = shards0
	var b01 := Game.settle_shards(10)
	_pc_assert(b01 == 20, "B01", "无灾祸未净化 → 基线 20", b01, 20)
	Game.calamity_floors = [2]
	Game.sigils["shards"] = shards0
	var b02 := Game.settle_shards(10)
	_pc_assert(b02 == 30, "B02", "单灾祸未净化 → ×1.5=30（1.5 被删即红）", b02, 30)
	Game.calamity_floors = [2, 3]
	Game.sigils["shards"] = shards0
	var b03 := Game.settle_shards(10)
	_pc_assert(b03 == 30, "B03", "多灾祸未净化 → 仍 ×1.5（按层累加=方案C误入即红）", b03, 30)
	# B04–B06：S33 形态二——赎回账一律由真实净化链铺出（⛔ 手工造账即绕过 F01 模式乙守的唯一记账位）
	Game.reset()
	Game.calamity_floors = [2, 3]
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	Game.floor_num = 2
	_on_shrine_chosen(0)   # 赎 2 → 余债 [3]
	Game.floor_num = 3
	_on_shrine_chosen(0)   # 赎 3 → 余债空 ⇒ (N=0,R=2) 赎满
	Game.sigils["shards"] = shards0
	var b04 := Game.settle_shards(10)
	_pc_assert(b04 == 20, "B04", "历2层灾祸全部赎回 → ×1.0=20（与从未欠债者同值）", b04, 20)
	Game.reset()
	Game.calamity_floors = [2, 3]
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	Game.floor_num = 2
	_on_shrine_chosen(0)   # 赎 2 → 余债 [3] ⇒ (N=1,R=1)
	Game.sigils["shards"] = shards0
	var b05 := Game.settle_shards(10)
	_pc_assert(b05 == 25, "B05", "部分赎回靶心：历2赎1 → ×1.25=25（既非一刀切20亦非全额30）", b05, 25)
	Game.reset()
	Game.calamity_floors = [2, 3, 9]
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	Game.floor_num = 2
	_on_shrine_chosen(0)   # 赎 2 → 余债 [3,9] ⇒ (N=2,R=1)
	Game.sigils["shards"] = shards0
	var b06 := Game.settle_shards(10)
	_pc_assert(b06 == 26, "B06", "历3赎1余债2 → 按未赎份额回升 ×1.3333→26（部分赎回按 size 比例计）", b06, 26)

	# ---- C 跨局（3）----
	Game.reset()
	Game.calamity_floors = [2]
	Game.sigils["shards"] = shards0
	var c01 := Game.settle_shards(10)
	_pc_assert(c01 == 30, "C01", "净化局 reset 后新局未净化有灾祸 → 恢复 ×1.5", c01, 30)
	var alt_bad := 0
	for i in 3:
		Game.reset()
		Game.calamity_floors = [2]
		Game.sigils["shards"] = shards0
		if i % 2 == 0:
			Game.floor_num = 2
			_shrine_offers = [_pc_purify_offer()]
			_shrine_coord = Vector2i.ZERO
			_on_shrine_chosen(0)
			if Game.settle_shards(10) != 20:
				alt_bad += 1
		else:
			if Game.settle_shards(10) != 30:
				alt_bad += 1
	_pc_assert(alt_bad == 0, "C02", "净化/未净化交替 3 轮按预期交替（状态只增不清即红）", "%d 轮错" % alt_bad, "0 轮错")
	Game.reset()
	Game.calamity_floors = [2, 3]
	Game.set("purified_run", false)
	Game.floor_num = 2
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	_on_shrine_chosen(0)
	Game.sigils["shards"] = shards0
	var c03a := Game.settle_shards(10)
	Game.floor_num = 3
	_on_shrine_chosen(0)
	Game.sigils["shards"] = shards0
	var c03b := Game.settle_shards(10)
	_pc_assert(c03a == 25 and c03b == 20, "C03", "S33 两次真净化逐层赎回：第一次后半赎25、第二次赎满20（一刀切语义已废）", "%s/%s" % [c03a, c03b], "25/20")

	# ---- D 零漂移（4）----
	_pc_assert(_echo_costs.has("") and int(_echo_costs.get("", 0)) >= 1, "D01",
		"净化记账走空串桶（擅迁桶即红）", str(_echo_costs), "含空串键")
	var echo_costs_keep := _echo_costs.duplicate()
	_echo_costs = {"": 1}
	var d02 := _echo_tag()
	_echo_costs = echo_costs_keep
	_pc_assert(d02 == "实用流", "D02", "_echo_tag 对空串桶返回实用流（分支被改死即红）", d02, "实用流")
	_pc_assert(int(_oath_counters.get("purify_used", 0)) >= 1, "D03", "purify_used 誓约计数在位", _oath_counters.get("purify_used", 0), ">=1")
	var d_seed0: int = Game.rng.seed
	var d_state0: int = Game.rng.state
	Game.reset()
	Game.calamity_floors = [2]
	Game.floor_num = 2
	_shrine_offers = [_pc_purify_offer()]
	_shrine_coord = Vector2i.ZERO
	_on_shrine_chosen(0)
	Game.sigils["shards"] = shards0
	Game.settle_shards(10)
	_pc_assert(Game.rng.seed == d_seed0 and Game.rng.state == d_state0, "D04",
		"净化+结算链 rng seed/state 双不变（只比 state 不够——reset/daily 路径读 seed）",
		"seed %d→%d state_changed=%s" % [d_seed0, Game.rng.seed, str(Game.rng.state != d_state0)], "全不变")

	# ---- E 文案（3）----
	_pc_assert(String(Data.SHRINE_OFFERS["purify"]["desc"]).contains("未赎回的层数保留"), "E01",
		"卡面 desc 新文案（S33 部分赎回，仍说「作废」即红）", Data.SHRINE_OFFERS["purify"]["desc"], "含「未赎回的层数保留」")
	var e02: String = shrine_panel._cost_text({"cost_kind": ""})
	_pc_assert(e02 == "代价：本层灾祸销账；结算加成按未赎回的层数保留", "E02",
		"面板代价行新文案（一刀切「作废」文案复活即红）", e02, "代价：本层灾祸销账；结算加成按未赎回的层数保留")
	var e03_bad: Array[String] = []
	for k in Data.SHRINE_OFFERS.keys():
		if String(k) != "purify" and String(Data.SHRINE_OFFERS[k].get("cost_kind", "")) == "":
			e03_bad.append(String(k))
	_pc_assert(e03_bad.is_empty(), "E03", "其余 9 项 cost_kind 均非空（默认分支仅净化可达）", e03_bad, "0 误伤")

	# ---- F 静态（2，文本级门；读失败判红不静默跳过）----
	var f01_cnt := -1
	var f01b_cnt := -1
	var f02_ok := false
	var fg := FileAccess.open("res://scripts/game_main.gd", FileAccess.READ)
	var fg2 := FileAccess.open("res://scripts/game_state.gd", FileAccess.READ)
	if fg != null and fg2 != null:
		var lines_g: PackedStringArray = fg.get_as_text().split("\n")
		var lines_s: PackedStringArray = fg2.get_as_text().split("\n")
		fg.close()
		fg2.close()
		f01_cnt = 0
		var pc_sym := "Game.purified_run " + "= true"
		var rc_sym := "redeemed_" + "floors.append"   # 拆开写：探针自身不得含模式完整字面（自戒）
		f01b_cnt = 0
		for i in lines_g.size():
			var ln := lines_g[i]
			var pos := ln.find(pc_sym)
			while pos >= 0:
				if pos == 0 or not _pc_is_word(ln[pos - 1]):
					f01_cnt += 1
				pos = ln.find(pc_sym, pos + 1)
			pos = ln.find(rc_sym)
			while pos >= 0:
				if pos == 0 or not _pc_is_word(ln[pos - 1]):
					f01b_cnt += 1
				pos = ln.find(rc_sym, pos + 1)
		for i in lines_s.size():
			var ls := lines_s[i]
			if ls.contains("calamity_floors") and ls.contains("redeemed_floors") \
					and not ls.contains("and not purified_run") and not ls.contains("redeemed_" + "floors.has("):
				f02_ok = true
			if ls.contains("and not purified_run") or ls.contains("redeemed_" + "floors.has("):
				f02_ok = false   # 一刀切复活，或退回「本层在不在账里」的存在性布尔（刀 M-8）——两负向面都要红
	_pc_assert(f01_cnt == 1 and f01b_cnt == 1, "F01", "两本账各恰 1 处写入点、合计 2 处（多处记账或漏记账即红）", "%d/%d" % [f01_cnt, f01b_cnt], "1/1")
	_pc_assert(f02_ok, "F02", "settle_shards 判定行同现两本账且不含一刀切/存在性布尔（作者 2026-11-17 裁决）", f02_ok, true)

	# ---- 出口还原 ----
	Game.sigils["shards"] = shards0
	Game.rng.seed = rng_seed0
	Game.rng.state = rng_state0
	Game.calamity_floors = floors0
	Game.set("redeemed_floors", redeemed0)   # 自戒：走 set，不留记账位字面（F01 模式乙只该数到生产那一处）
	Game.set("purified_run", false)
	Game.floor_num = floor0
	_shrine_offers = offers0
	_shrine_coord = coord0
	_echo_choices = echo_choices0
	_echo_costs = echo_costs0
	_oath_counters = counters0
	Game.codex = codex0.duplicate(true)
	Dev.check(_pc_checked == _PC_DECLARED, "purify_cost",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_pc_checked, _PC_DECLARED])
	print("[SMOKE-PURIFY-COST] done checked=%d declared=%d" % [_pc_checked, _PC_DECLARED])


## ============================================================================
## Sprint 29 批一 探针：发现度改写深渊起点（SMOKE_START_BUFFER=1）
## 15 条断言，declared 字面量 15（A4 + B3 + C3 + D2 + G2 + H1）。批二式格式：每条无条件
## 打 #NN + measured/expect + ok= 字段（判红双门：ok=false 主门、[ERR] start_buffer 辅门，
## 两门读数不一致 = 有人改了 helper，按 FAIL）。
## 造档：四类按计数填非法占位 id（只活在本探针写入的内存态，load_codex 会过滤掉）；
## tier 直写深渊档字段（同 SMOKE_ABYSS 范式），不依赖菜单点击。
## 🔴 调用分工是口径 §五 刀表的可复现前提：A01/A02/A03/B*/C*/D* 一律直调落地函数
##    （射程只到该函数体），只有 A04 走完整 start_run()——「调用行被注释」这类漏接线
##    只有 A04 抓得到，直调断言对它天然免疫。
## ============================================================================

const _SB_DECLARED := 15
const _SB_TIER := 3                 # ABYSS_TIERS 合法档内任取（断言只看是否 >0）
var _sb_checked := 0


func _sb_assert(ok: bool, nn: String, what: String, measured, expect) -> void:
	_sb_checked += 1
	Dev.check(ok, "start_buffer", "%s %s | measured=%s expect=%s" % [nn, what, str(measured), str(expect)])
	print("[SMOKE-START-BUFFER] #%02d %s measured=%s expect=%s ok=%s" % [
		_sb_checked, nn + " " + what, str(measured), str(expect), str(ok)])


## SMOKE_CAMPAIGN 上下文「不适用·记 skipped」自证行（SPR73 票1・主窗裁 B・12-23）：
## 深渊局落盾账断言在 campaign 下本就不适用（发放闸要求 run_mode 为 abyss・读数自洽非玩法缺陷）。
## skipped 照记 `_sb_checked`（⛔ 动摇 done 行 checked/declared 计数）、⛔ Dev.err、⛔ 行面出现 ok=false、
## ⛔ 删断言本体・⛔ 改期望值——非 campaign 上下文原 `_sb_assert` 路逐字不变。
func _sb_skip(nn: String, what: String, expect) -> void:
	_sb_checked += 1
	print("[SMOKE-START-BUFFER] #%02d %s measured=不适用(SMOKE_CAMPAIGN上下文) expect=%s ok=skipped" % [
		_sb_checked, nn + " " + what, str(expect)])


## 造一档发现集：四类按计数填占位 id，suffixes/shrine 清空（不参与四类阈值判定）。
## last_run 原样保留——A04 走 start_run 时契约/遗赠两段要读它，抹了会混进别的起点增量。
func _sb_fill_codex(n_en: int, n_re: int, n_th: int, n_bo: int) -> void:
	for kind in Game.CODEX_KINDS:
		Game.codex[kind] = []
	for i in n_en:
		(Game.codex["enemies"] as Array).append("sb_e%d" % i)
	for i in n_re:
		(Game.codex["relics"] as Array).append("sb_r%d" % i)
	for i in n_th:
		(Game.codex["themes"] as Array).append("sb_t%d" % i)
	for i in n_bo:
		(Game.codex["bosses"] as Array).append("sb_b%d" % i)


## 直调一次落地并读回本次落盾层数。读前把盾归零（合法前置：player 每局不重建，
## 不清零会读到上一段残留），残响/血量上限/当前血量/词缀当场还原——
## 保证每一次读数都从同一基线出发，否则「各档互不相同」这条差分就不成立。
func _sb_shield_at(n_en: int, n_re: int, n_th: int, n_bo: int, tier: int) -> int:
	_sb_fill_codex(n_en, n_re, n_th, n_bo)
	abyss_tier = tier
	var dia0: int = Game.diamonds
	var mh1: int = player.max_hp
	var hp1: int = player.hp
	var suf1: Dictionary = player.relic_suffixes.duplicate()
	player.shield_charges = 0
	_apply_codex_boons()
	var got: int = player.shield_charges
	Game.diamonds = dia0
	player.max_hp = mh1
	player.hp = hp1
	player.relic_suffixes = suf1
	player.shield_charges = 0
	return got


func _test_start_buffer() -> void:
	_sb_checked = 0   # R7 §15.1.4 入口复位
	var sb_camp := OS.get_environment("SMOKE_CAMPAIGN") != ""   # SPR73 裁 B：campaign 上下文＝深渊局五条改 skipped
	var tier0 := abyss_tier
	var codex0: Dictionary = Game.codex.duplicate(true)
	var shield0: int = player.shield_charges
	var mh0: int = player.max_hp
	var hp0: int = player.hp
	var dia0: int = Game.diamonds
	var suf0: Dictionary = player.relic_suffixes.duplicate()
	var imm0: bool = player._immortal
	var ward0: bool = player.sigil_ward
	var inv0: float = player._invuln_t
	var kin0: bool = player.has_kinetic
	var lock0: bool = player.control_locked
	var pflash0: float = player._parry_flash_t	# SPR98 票1 令①（同 ABYSS 探针口径・⛔ 出口硬写 0）
	var pmod0: Color = (player.sprite.modulate if is_instance_valid(player.sprite) else Color.WHITE)	# SPR98 S98B・同 ABYSS 出口回快照口径
	var counters0: Dictionary = _oath_counters.duplicate()
	var seed0: int = Game.rng.seed
	var state0: int = Game.rng.state
	var daily0: bool = Game.daily_mode
	# 图鉴档原文快照：铭刻分支 attach_suffix→mark_codex→save_codex 会落盘（SMOKE 下
	# codex_path() 走隔离档 _smoke_codex.cfg，真档永不受影响），出口按原文逐字写回。
	var cfg0 := ""
	var rfp := FileAccess.open(Game.codex_path(), FileAccess.READ)
	if rfp != null:
		cfg0 = rfp.get_as_text()
		rfp.close()
	print("[SMOKE-START-BUFFER] entry tier=%d boons=%d cfg_bytes=%d" % [
		tier0, Game.codex_boons().size(), cfg0.length()])
	if sb_camp:
		print("[SMOKE-START-BUFFER] campaign上下文|A02/A03/A04/C02/C03＝不适用·记 skipped（发放闸要求 run_mode 为 abyss・campaign 下必假＝读数自洽非缺陷）・skipped 仍计 #NN 与 checked・declared=15 不变・⛔ 判 false・⛔ 记 ERR")

	# ---- A 差分（4）Δ = 同档「深渊局落盾 − 普通局落盾」，把被动那一层减干净 ----
	var a01 := _sb_shield_at(0, 0, 0, 0, _SB_TIER) - _sb_shield_at(0, 0, 0, 0, 0)
	_sb_assert(a01 == 0, "A01", "n=0 深渊局缓冲=0（早退使本批块不执行·前提守卫型恒过·不计覆盖）", a01, 0)
	var a02 := _sb_shield_at(0, 0, 3, 2, _SB_TIER) - _sb_shield_at(0, 0, 3, 2, 0)
	if sb_camp:
		_sb_skip("A02", "n=2（bosses2+themes3）深渊局缓冲=2", 2)
	else:
		_sb_assert(a02 == 2, "A02", "n=2（bosses2+themes3）深渊局缓冲=2", a02, 2)
	var a03 := _sb_shield_at(5, 4, 3, 2, _SB_TIER) - _sb_shield_at(5, 4, 3, 2, 0)
	if sb_camp:
		_sb_skip("A03", "n=4 满档深渊局缓冲=4（普通局 1 层被动 → 深渊局 5 层）", 4)
	else:
		_sb_assert(a03 == 4, "A03", "n=4 满档深渊局缓冲=4（普通局 1 层被动 → 深渊局 5 层）", a03, 4)
	# A04 全口径唯一走完整 start_run() 的断言（专抓漏接线）
	_sb_fill_codex(5, 4, 3, 2)
	abyss_tier = _SB_TIER
	Game.daily_mode = false
	Game.rng.seed = seed0
	Game.rng.state = state0
	player.shield_charges = 0
	start_run()
	if sb_camp:
		_sb_skip("A04", "真实 start_run（tier=T, n=4）落盾=5=1 被动+4 缓冲（调用行注释掉即红）", 5)
	else:
		_sb_assert(player.shield_charges == 5, "A04",
			"真实 start_run（tier=T, n=4）落盾=5=1 被动+4 缓冲（调用行注释掉即红）", player.shield_charges, 5)

	# ---- B 普通局反向守卫（3）----
	var b01 := _sb_shield_at(0, 0, 3, 2, 0)
	_sb_assert(b01 == 0, "B01", "n=2 普通局盾=0：无缓冲且无被动（gate 写反或恒真即红）", b01, 0)
	var b02 := _sb_shield_at(5, 4, 3, 2, 0)
	_sb_assert(b02 == 1, "B02", "n=4 普通局盾=1：只含被动那一层（普通局基线被污染即红）", b02, 1)
	_sb_fill_codex(0, 0, 0, 0)
	var b03: int = Game.codex_boons().size()
	_sb_assert(b03 == 0, "B03", "n=0 构造自检派生档数（前提守卫型·构造正确性·不计覆盖）", b03, 0)

	# ---- C 被动与缓冲共存（3）----
	var c01 := _sb_shield_at(5, 0, 0, 0, 0)
	_sb_assert(c01 == 1, "C01", "n=1（仅被动档）普通局盾=1：被动来源独立存在", c01, 1)
	var c02 := _sb_shield_at(5, 0, 0, 0, _SB_TIER)
	if sb_camp:
		_sb_skip("C02", "n=1 深渊局盾=2=1 被动+1 缓冲（叠加非覆盖；写成覆盖赋值即红）", 2)
	else:
		_sb_assert(c02 == 2, "C02", "n=1 深渊局盾=2=1 被动+1 缓冲（叠加非覆盖；写成覆盖赋值即红）", c02, 2)
	var c03 := _sb_shield_at(5, 4, 3, 2, _SB_TIER)
	if sb_camp:
		_sb_skip("C03", "n=4 深渊局盾=5：不重复计数、无全局钳 3（盾字段本无上限）", 5)
	else:
		_sb_assert(c03 == 5, "C03", "n=4 深渊局盾=5：不重复计数、无全局钳 3（盾字段本无上限）", c03, 5)

	# ---- D 零 rng（2）seed 与 state 双比（只比其一会漏，S27 批二缺口②教训）----
	_sb_fill_codex(5, 4, 3, 2)
	abyss_tier = _SB_TIER
	player.shield_charges = 0
	var d_seed_a: int = Game.rng.seed
	var d_state_a: int = Game.rng.state
	_apply_codex_boons()
	_sb_assert(Game.rng.seed == d_seed_a, "D01", "加盾前后 rng.seed 逐字不变（分支内混进抽取即红）",
		"%d→%d" % [d_seed_a, Game.rng.seed], "不变")
	_sb_assert(Game.rng.state == d_state_a, "D02", "加盾前后 rng.state 逐字不变（只比 seed 会漏）",
		"%d→%d" % [d_state_a, Game.rng.state], "不变")
	player.shield_charges = 0

	# ---- G 兑现链（2，走查守卫：本批零改 player.gd，无专属刀，不计行为覆盖）----
	# 满档 5 层逐层消耗。抵挡分支会置无敌 0.6s 且 start_run 末尾的过门会锁操作，
	# headless 单帧内两者都不会自然解除 → 每次命中前手工归零，制造纯净单一入口语境。
	var g_shield0: int = player.shield_charges
	var g_hp0: int = player.hp
	var g_imm0: bool = player._immortal
	var g_ward0: bool = player.sigil_ward
	var g_inv0: float = player._invuln_t
	var g_kin0: bool = player.has_kinetic
	var g_lock0: bool = player.control_locked
	var g_blk0: int = int(_oath_counters.get("shield_blocks", 0))
	player.hp = 100000
	player._immortal = false
	player.sigil_ward = false
	player.has_kinetic = false
	player.control_locked = false
	player.shield_charges = 5
	_oath_counters["shield_blocks"] = 0
	var g_reads: Array[String] = ["0"]
	var g_first_toast := ""
	for i in 5:
		player._invuln_t = 0.0
		player.take_damage(1, Vector2.ZERO, null)
		if i == 0:
			g_first_toast = String(hud._toast.text)
		g_reads.append(str(int(_oath_counters.get("shield_blocks", 0))))
	_sb_assert(",".join(g_reads) == "0,1,2,3,4,5", "G01",
		"满档 5 层逐层消耗·记账六次读数（走查守卫·不计覆盖）", ",".join(g_reads), "0,1,2,3,4,5")
	_sb_assert(g_first_toast.contains("护盾抵挡"), "G02",
		"首次消耗 toast 含「护盾抵挡」（只验标志·不计数值覆盖）", g_first_toast, "含「护盾抵挡」")
	player.shield_charges = g_shield0
	player.hp = g_hp0
	player._immortal = g_imm0
	player.sigil_ward = g_ward0
	player._invuln_t = g_inv0
	player.has_kinetic = g_kin0
	player.control_locked = g_lock0
	_oath_counters["shield_blocks"] = g_blk0

	# ---- H 结构（1，静态门·前提守卫型，计 PASS 不计覆盖）----
	# 口径 §二 把本条写成「加盾块行号 < run_seed 赋值行」，但块在落地函数内（本文件
	# 三千行段）而 run_seed 赋值在 start_run 头部（数百行段），两行号恒不满足前者更小
	# ——正确实现也会被这条判红。按同一条的括注「限 _apply_codex_boons() 函数体内定位」
	# 落地成本批块物理位于该函数体内：刀三（块移出函数体）红、刀八（调用行注释）绿，
	# 与 §五 红集合逐条一致。措辞请主理人裁定后回写口径。
	var h_lo := -1
	var h_hi := -1
	var h_blk := -1
	var hfp := FileAccess.open("res://scripts/game_main.gd", FileAccess.READ)
	if hfp != null:
		var hl: PackedStringArray = hfp.get_as_text().split("\n")
		hfp.close()
		var hs := -1
		for i in hl.size():
			if hl[i].begins_with("func _apply_codex_boons("):
				hs = i
				break
		if hs >= 0:
			var he := hl.size() - 1
			for i in range(hs + 1, hl.size()):
				if hl[i].begins_with("func ") or hl[i].begins_with("static func ") \
						or hl[i].begins_with("class "):
					he = i - 1
					break
			h_lo = hs + 2
			h_hi = he + 1
			for i in range(hs + 1, he + 1):
				if hl[i].contains("abyss_tier") or hl[i].contains("boons.size()"):
					h_blk = i + 1
					break
	_sb_assert(h_lo > 0 and h_blk >= h_lo and h_blk <= h_hi, "H01",
		"本批加盾块物理位于落地函数体内（静态门·不计覆盖）",
		"block=%d body=%d..%d" % [h_blk, h_lo, h_hi], "block 落在 body 区间内")

	# ---- 出口还原 ----
	abyss_tier = tier0
	Game.codex = codex0
	Game.diamonds = dia0
	player.shield_charges = shield0
	player.max_hp = mh0
	player.hp = hp0
	player.relic_suffixes = suf0
	player._immortal = imm0
	player.sigil_ward = ward0
	player._invuln_t = inv0
	player.has_kinetic = kin0
	player.control_locked = lock0
	player._knock = Vector2.ZERO
	player._parry_flash_t = pflash0
	if is_instance_valid(player.sprite):
		player.sprite.modulate = Player.PARRY_FLASH_TINT if pflash0 > 0.0 else Color.WHITE	# SPR98 令①・与 ABYSS 探针出口同形制
	_oath_counters = counters0
	Game.daily_mode = daily0
	Game.rng.seed = seed0
	Game.rng.state = state0
	var wfp := FileAccess.open(Game.codex_path(), FileAccess.WRITE)
	if wfp != null:
		wfp.store_string(cfg0)
		wfp.close()
	Dev.check(_sb_checked == _SB_DECLARED, "start_buffer",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_sb_checked, _SB_DECLARED])
	print("[SMOKE-START-BUFFER] done checked=%d declared=%d cfg_restored_bytes=%d" % [
		_sb_checked, _SB_DECLARED, cfg0.length()])


## ============ SPR44 切片一：蓝条与灵光断言套件（SMOKE_LING） ============
## 落 验证口径 A-01／A-02／A-03'／A-04／A-05／A-07／A-09 ＋ 边界态 B-01～B-06／B-10 ＋ V-01/V-03/V-07/V-11。
## 组织照同文件 `SMOKE_CAL_THEME`：独立计数、入口无条件打印、每条伴随 #NN 行、
## 末尾 done checked=N declared=N 自校验。⛔ 与 SMOKE_MELEE 同进程双跑（两条都要改武器槽与近战计数器）。
## 断言性质逐条标注（AGENTS §5）：本件除 #03／#21 外全为**验效果型**（两侧取于被测动作前后，观测实值差）。
## 条数台账：原 20 → 21（SPR44 裁-178 加 #21「B-01p 非技能期」前提守卫 +1；条号追加在探针末尾，
##   ⛔ 不插在 #05 之后——那会让 #06～#20 顺延 1，扰动主理人本轮复核过的 #15／#19 指针）。
## ⚠️ #03 的判据自 裁-182 起含「隔离面零击杀」、#19 自 裁-185 起同样含（口径同构），两条都不是恒过
##    守卫（⛔ 条数不变，仍各计 1 条；#19 由纯验效果型变**混合型**）。
## ⚠️ 自证串里的「清灵光N帧」自 裁-184 起**删除**（恒 0＝无判别力的恒绿尺），清场动作本身保留。
const _LING_DECLARED := 21
const _LING_IDLE_FRAMES := 1800   # A-02 静置窗口：1800 物理帧 = 30 秒 @60Hz（project.godot 未覆写 → 默认 60）
var _ling_checked := 0


func _la(ok: bool, nn: String, measured, expect) -> void:
	_ling_checked += 1
	Dev.check(ok, "ling", "%s | measured=%s expect=%s" % [nn, str(measured), str(expect)])
	print("[SMOKE-LING] #%02d %s measured=%s expect=%s" % [_ling_checked, nn, str(measured), str(expect)])


## 造一颗拾取物（⛔ 走 `drop_ling`——那条带场上上限回收，会干扰本件的距离／数值断言）
func _ling_spawn(dist: float, dir: Vector2, kind_str := "ling", val := 1) -> Node2D:
	var pk := PickupScript.new()
	pk.kind = kind_str
	pk.value = val
	pk.global_position = player.global_position + dir.normalized() * dist
	entities.add_child(pk)
	return pk


## 等拾取真正结算（`_on_body_entered` 里 `_apply.call_deferred` + `queue_free`）
func _ling_wait_gone(pk: Node, frames := 60) -> bool:
	for _i in frames:
		await get_tree().physics_frame
		if not is_instance_valid(pk):
			return true
	return false


func _smoke_ling_probe() -> void:
	_ling_checked = 0   # 入口复位（口径同 `_ml_checked`）：双驱动下 checked 翻倍会假红
	# 🔴 SPR44 裁-234 起跑门重写：**idle 帧 → 物理拍 ＋ 状态条件**，⛔ 不再拿 `_smoke_frame` 当尺。
	# 本文件 #03 的口径注释早就写着「⛔ 拿 `_smoke_frame` 的绝对值当尺子（那是 process 帧号、不是
	# 物理拍数）」——旧门自己违反了这条：它每物理拍轮询一次、退出条件却是 idle 帧数，于是 144.7Hz
	# 机约 525 拍出循环、60Hz 机要约 750 拍，**世界白跑 225 拍** ⇒ 这就是 LING #12/#13 坐标漂的门源
	# （与裁-236 #8 同根）。换算依据（本机实测、裁-251 要求写在门旁、⛔ 不猜）：idle:phys = 4291/1800
	# = **2.384** ⇒ 旧门 1250 idle ÷ 2.384 = 524.3 → 取 **525 物理拍**。
	# 为什么必须留 525 > 500 这 25 拍余量（原注释那段历史原因，照搬）：本探针要把 `autopilot` 整段
	# 关掉（A-02 静置窗不允许自机开火吃蓝），而 SPR43 音频门要的是「自机一路走」的步音样本——首轮
	# 实测抢先起跑让音频门只拿到 moving_ticks=39／step_plays=1，报出与本批无关的假红 [ERR] s43audio。
	# 两门同挂物理墙之后，525 > 500 就是**结构上的先后保证**（⛔ 退回 idle 帧口径＝跨机可能倒序）。
	# 上限 1800 拍＝30 仿真秒：等不到＝显式 Dev.err 退出、⛔ 记 PASS（「门没跑」另有 `[SMOKE-LING] done
	# checked= declared=` 缺失兜底——churn C-b 比的就是 done 行）。
	var _lg_waited := 0
	while _lg_waited < 1800 and is_inside_tree():
		if is_instance_valid(player) and Game.playing and room_state == "combat" \
			and Engine.get_physics_frames() >= 525:
			break
		_lg_waited += 1
		await get_tree().physics_frame
	# 裁-245 前提断言：入口墙从**盘上源码**回读（⛔ 写死入口名——写死的那条就是刚被裁-244 订正的错
	# 注释），＋ 触发时两侧帧数各印出来供跨机对账。任一不成立＝整条探针不算数。
	var _lg_src := _spr44_gate_entry("\n\twhile _lg_waited < 1800 and is_inside_tree():", "_smoke_ling_probe")
	if not bool(_lg_src.get("ok")) or not is_instance_valid(player) or not Game.playing \
		or room_state != "combat" or Engine.get_physics_frames() < 525:
		Dev.err("ling", (
			"SMOKE_LING 门前提不成立：入口=%s（源码行 %s，期望 _smoke_ling_probe）player=%s "
			+ "playing=%s room_state=%s 物理拍=%d（需 >=525）idle 帧=%d 已等=%d/1800 ⇒ 整条探针未跑，⛔ 记 PASS") % [
				str(_lg_src.get("wall")), str(_lg_src.get("line")), str(is_instance_valid(player)),
				str(Game.playing), room_state, Engine.get_physics_frames(), _smoke_frame, _lg_waited])
		return
	print("[SMOKE-LING] gate entry=%s source_line=%s idle_frame=%d physics_frame=%d waited_beats=%d room_state=%s" % [
		str(_lg_src.get("wall")), str(_lg_src.get("line")), _smoke_frame, Engine.get_physics_frames(),
		_lg_waited, room_state])
	# 门已按物理拍对齐；这 1.2 秒尾隔若仍走 idle 墙，就在门上留一段随帧率漂的量化（裁-234 要求门上
	# ⛔ 不留 idle 量化）⇒ 加第 3 参 process_in_physics=true，与门同墙。
	await get_tree().create_timer(1.2, true, true).timeout
	# ── 现场快照（出口还原，防探针污染在局态）──
	var s_mana: float = player.mana
	var s_autopilot: bool = player.autopilot
	var s_ling_mult: float = ling_mult
	var s_skill_t: float = player.skill_t
	var s_weapon: String = player.cur_weapon()
	var s_slots: Array = player.weapon_slots.duplicate()
	var s_slot := int(player.slot)
	var s_mags: Dictionary = player.slot_mags.duplicate(true)
	var s_shots: Dictionary = player.slot_shots.duplicate(true)
	var s_reload_t: float = player._reload_t
	var s_mag_bonus: int = player.mag_bonus
	var s_crit: float = player.crit_chance
	var s_diamonds: int = Game.diamonds
	var s_score: int = Game.score
	# 确定性基线（口径同 `_ml_setup`）：⛔ 假定烟雾台架的乘区是 1.0
	player.autopilot = false
	player.mag_bonus = 0
	player.crit_chance = 0.0
	player.skill_t = 0.0
	_clear_ling_field()

	# ---- #01 A-01 上限 = 100 且回满 ----
	player.reset_mana_full()
	_la(player.mana_max == 100.0 and player.mana == 100.0, "A-01 上限=100 且 reset 后满",
		"%s/%s" % [player.mana, player.mana_max], "100.0/100.0")
	await _ling_shot("full")

	# ---- #02 A-02 静置 30 秒蓝量逐字不变（不开枪、场上无灵光）----
	# 隔离三件套（口径同 `_ml_setup` 的 `_spawn_cd = 1.0e9`）：⛔ 出怪 / ⛔ 场上灵光 / ⛔ 自机开火。
	# 少任一条，本条量到的都不是"时间回复"，而是掉落回蓝或射击耗蓝。
	var s_spawn_cd := _spawn_cd
	_spawn_cd = 1.0e9
	# 🔴 顺序修正（收尾轮）：先收在飞自机弹，再钉基线。原写法 `mana = 40` 在清弹**之前**，
	#    清弹只是 `queue_free()`（帧末才删），同拍命中仍可能落地 ⇒ 基线被在途回蓝污染。
	var idle_bul := _clear_friendly_bullets()   # 窗口内 ⛔ 自机不再开火（`autopilot=false`），清一次即够
	var idle_entry_ling := _ling_all_count()   # 🔴 必须取在清场**之前**：这就是 d5 实测漏进断言的那颗
	_clear_ling_field()
	player.mana = 40.0   # 取中值：任何自然回复会抬高它，任何漏掉的消耗会压低它
	# 🔴 入窗 settle（收尾轮实测补，⛔ 不是把断言改松）：`pickup.gd:142` 是
	#    `_apply.call_deferred()` + `queue_free()`——回蓝在**同拍帧末**落地、节点同拍被删。
	#    原先基线与首次查场同拍，于是「基线之后涨的那 8.0」没有任何一帧查得见。
	#    实测坐实（`_tmp/spr44_b03diag/ling_d5.log`，同种子 8 连跑里唯一红的一次）：
	#      入窗 tracked=1 all=1 mana=0.0 → 第 0 帧 mana=8.0 tracked=0 all=0 → 全程 `清灵光0帧`（🔴 引的是 裁-184 停打该字段**之前**的历史串）
	#    ⇒ 漏的是**入窗那一拍已在场的 1 颗**（同拍被吃、同拍被删），⛔ 不是窗口里新掉的。
	#    所以：入窗先清场 → 放干在途回蓝（次数进 #03 守卫串，⛔ 不静默吞）→ 才取本窗口的基线
	#    `idle_lo`（下面第 3 拍之后的那次写值才是真基线，`player.mana = 40.0` 是复位）。
	var idle_settle := 0
	for _s in 3:
		await get_tree().physics_frame
		if _ling_all_count() > 0:
			_clear_ling_field()
		if player.mana != 40.0:
			idle_settle += 1   # 在途回蓝落地次数（如实上报，⛔ 不静默吞）
			player.mana = 40.0
	var idle_lo: float = player.mana
	var idle_hi: float = player.mana
	var idle_p0 := _smoke_frame
	var idle_x0 := Engine.get_physics_frames()
	var kills0 := Game.kills
	for _f in _LING_IDLE_FRAMES:
		await get_tree().physics_frame
		# 🔴 隔离面（首轮实测 mana 40→72＝+32＝4 颗灵光被吃）：探针把 autopilot 关掉只保证
		#    "本探针不开枪"，⛔ 保证不了"窗口里没人死"——起跑前自机已经打出去的弹幕还在飞，
		#    命中 → `on_slug_killed` → `drop_ling` → 48px 吸附 → `add_mana(LING_GAIN)`（`pickup.gd:155`・SPR86 起 =16・SPR80 档 =12）。
		#    那是**掉落回蓝**，不是 V-02 要证的**时间自然回复**，两回事。所以窗口内每帧把场上
		#    灵光清干净，让本条只可能因"随时间涨蓝"而红。
		# 🔴 收尾轮改口径：查场用 `_ling_all_count()`（扫 `entities` 全部子节点）——旧 `ling_field_count()`
		#    只数 `_ling_pickups`，⛔ 看不见 `_ling_spawn()`（它刻意绕开 `drop_ling`）造的未登记件。
		# 🔴 裁-184：⛔ 不再打印「清灵光N帧」。两遍 20 个跑次实测**恒 0**（入窗先清 + settle 放干之后
		#    窗口起点本就干净）⇒ 恒 0 的字段没有判别力＝恒绿尺（AGENTS §5，与恒红尺同罪），留着只会
		#    让后来人误以为它在守着。清场动作照做；有判别力的自证是 `kills+%d`／`入窗%d颗`／`在途%d次`。
		if _ling_all_count() > 0:
			_clear_ling_field()
		idle_lo = minf(idle_lo, player.mana)
		idle_hi = maxf(idle_hi, player.mana)
	var idle_dp := _smoke_frame - idle_p0
	var idle_dx := Engine.get_physics_frames() - idle_x0
	var idle_kills := Game.kills - kills0
	_spawn_cd = s_spawn_cd   # 窗口一结束立刻放得出怪，⛔ 让隔离态渗到后面的条目
	_la(player.mana == 40.0 and idle_lo == idle_hi, "A-02 静置 %d 帧蓝量逐字不变" % _LING_IDLE_FRAMES,
		"now=%s min=%s max=%s" % [player.mana, idle_lo, idle_hi], "40.0/40.0/40.0")

	# ---- #03 前提守卫型（裁-182 起**可红**：隔离面零击杀是硬判据）：窗口真推进两套时钟 ----
	# 作用：证明 #02 不是"零帧假绿"（窗口内 `player._physics_process` 确实跑过，蓝量有机会变）。
	# ⚠ 口径说明（实测，⛔ 推算）：烟雾台架 `Engine.time_scale = 2.0`（`game_main.gd:203`）而
	#    headless 的 `_process` 不受 vsync 约束，跑动远快于固定步长的物理 ⇒ 实测
	#    **Δprocess ≈ 2.4 × Δphysics**（4293／1800），方向和我先验写的相反。
	#    ⛔ 拿 `_smoke_frame` 的绝对值当尺子（那是 process 帧号，不是物理拍数），也 ⛔ 用
		#    `Game.time` 当"30 秒"证据——SPR44 裁-237 之后 `Game.time` 已在**物理墙**上 `+= delta`（每拍
		#    (1/60)×time_scale），与物理拍同频、不再和 process 帧脱钩；但它仍＝真实秒×time_scale ⇒ 依旧
		#    ⛔ 不作效果证据。30 游戏秒的口径照旧按物理拍算：1800 ÷ 60Hz（`project.godot` 未覆写）= 30s。
	#    两侧同源 → AGENTS §5 第三类，只作窗口自证，不作效果证据。
	# 🔴 裁-182：`idle_kills == 0` 由「守卫自报计数」升成**硬判据**——原来只把 `隔离面 kills+N`
	#    打进 measured 串，漏了也不拦。这正是 A-02 间歇红的根因：起跑前 autopilot 已打出的弹幕
	#    在窗口里命中 → `on_slug_killed` → `drop_ling` → 回蓝（实测
	#    `_tmp/spr44_b03fix/ling_s12345_r3.log:154` measured=48.0／expect=40.0，当时守卫已自报
	#    `隔离面 kills+2` 却无人拦）。它验的是**探针自身的隔离正确性**、不是产品行为
	#    （AGENTS §5 第二类）⇒ 加它不引入假绿；红了报"隔离失效"，与 #02 的产品红分得开。
	#    ✅ 裁-185 已裁：#19 的 B-03 窗口同构改法落地——同一把尺升成硬判据（`Game.kills == kills19_0`），
	#       两扇隔离窗口口径一致；⛔ 仍只判「隔离失效」，与 #02 的产品红分得开（`_LING_DECLARED` 21 不变）。
	_la(Game.playing and idle_dp > 0 and idle_dx >= _LING_IDLE_FRAMES and idle_kills == 0,
		"A-02p 前提守卫：playing 且两套时钟真推进 且隔离面零击杀",
		"playing=%s Δprocess=%d Δphysics=%d ‖ 隔离面 kills+%d 弹幕清%d发 入窗%d颗 在途%d次" % [
			str(Game.playing), idle_dp, idle_dx, idle_kills, idle_bul, idle_entry_ling, idle_settle],
		"true / >0 / >=%d / kills=0" % _LING_IDLE_FRAMES)

	# ---- #04 V-03 开一枪扣蓝 = 该武器 ling_cost ----
	give_player_weapon("zhushan")
	player.mana = 100.0
	var cost_z: int = Weapons.ling_cost("zhushan")
	var sh0: int = int(player.slot_shots.get("zhushan", 0))
	player._fire()
	# SPR77 甲-1 联动（裁定件 828b44b＋停报采 A）：期望按表值动态推导＝100−cost・⛔ 恒真——
	# 扣蓝恰等于 cost（余量逐字等）、发数 +1、cost≥1（免费枪仍红）三牙全留
	_la(cost_z >= 1 and player.mana == 100.0 - float(cost_z) and int(player.slot_shots.get("zhushan", 0)) == sh0 + 1,
		"V-03 zhushan 开一枪扣蓝=ling_cost", "cost=%d mana=%s shots=%d" % [cost_z, player.mana,
		int(player.slot_shots.get("zhushan", 0))], ">=1 / %s / +1" % str(100.0 - float(cost_z)))

	# ---- #05 B-01 蓝量不足一发：开不了枪、不为负、不计为一发 ----
	# 🔴 裁-178：B-01「蓝量不足开不了枪」经 裁-169 已定**技能期不适用**——技能期开火免蓝
	#    （`player.gd:1039-1040`：`if skill_active(): cost = 0.0`）。不加这道前提守卫，一旦技能窗口
	#    渗进本条（前面 `await _ling_shot()` 的 autopilot 会自己攒技能），mana=1.0 照样连发
	#    ⇒ B-01 会把"探针隔离失效"误判成产品 bug。守卫在本拍**捕获**技能态，断言体落在 #21
	#    （探针末尾）——插在 #05 之后会把 #06～#20 全部顺延 1，而 #15／#19 是主理人本轮复核过的
	#    指针（裁-175至183 §三／§八），⛔ 不做无谓扰动。守卫仍是独立一条、独立标注（AGENTS §5 第二类），
	#    ⛔ 不并进 B-01 的判据里冒充效果证据。
	var b01_skill_active: bool = player.skill_active()   # 🔴 显式标注：`skill_active()` 无返回类型，`:=` 推不出（实测 Parse Error 9666）。捕获必须在改 mana / 开火之前
	# SPR77 甲-1 联动（裁定件 828b44b＋采 A）：旧 1.0 系 cost=2 标定；现按表值动态取「严格小于 cost」
	var b01_mana_lo: float = float(Weapons.ling_cost("zhushan")) - 0.5
	player.mana = b01_mana_lo
	var sh1: int = int(player.slot_shots.get("zhushan", 0))
	player._fire()
	_la(player.mana == b01_mana_lo and int(player.slot_shots.get("zhushan", 0)) == sh1,
		"B-01 蓝量不足开不了枪且不为负", "mana=%s shots_delta=%d" % [player.mana,
		int(player.slot_shots.get("zhushan", 0)) - sh1], "%s / 0" % str(b01_mana_lo))

	# ---- #06 A-09 技能期连续开火：蓝量变化 = 0 且确实开火 ----
	player.mana = 0.0
	player.activate_skill()
	var sh2: int = int(player.slot_shots.get("zhushan", 0))
	for _k in 12:
		player._fire()
	_la(player.mana == 0.0 and int(player.slot_shots.get("zhushan", 0)) == sh2 + 12 and player.skill_active(),
		"A-09 技能期 12 连发蓝量变化=0 且真开火", "mana=%s delta=%d skill=%s" % [player.mana,
		int(player.slot_shots.get("zhushan", 0)) - sh2, str(player.skill_active())], "0.0 / +12 / true")
	player.skill_t = 0.0   # 技能窗口出栈，后续条目按非技能态判定

	# ---- #07 A-04 拾取 1 颗灵光 = +LING_GAIN 精确（SPR80 采 A・动态推导・票前 +8/58.0）----
	ling_mult = 1.0
	player.mana = 50.0
	var pk7 := _ling_spawn(6.0, Vector2.RIGHT)
	var gone7 := await _ling_wait_gone(pk7)
	_la(gone7 and is_equal_approx(player.mana, 50.0 + PickupScript.LING_GAIN * ling_mult), "A-04 拾取灵光 +%d" % int(round(PickupScript.LING_GAIN)),
		"g拾取=%s mana=%s" % [str(gone7), player.mana], "true / %s" % str(50.0 + PickupScript.LING_GAIN * ling_mult))

	# ---- #08 B-04 蓝量 95 拾取 → 封顶 100（不是 107・SPR80 再档前为「不是 103」）----
	# 🔴 SPR44 单α（裁-293／裁-299）：**探针侧隔离件**，⛔ 不改玩法——`drop_ling` 带场上上限回收，
	#    本段自 A-02 静置窗结束到 V-07 起量之间⛔ 无清场，遗留 ling 会在本拍等待窗里被吃掉。`#08`／`#09` 只是被 `add_mana` 封顶吃平（巧合遮蔽，⛔ 隔离正确），`#10`／`#11` 直接红 ⇒ 四拍各补一次。
	#    覆盖面：`_clear_ling_field()` 与 `_ling_all_count()` 都**只认 `kind == "ling"`** ⇒ 本件只保证「**ling 类已清**」，⛔ 写「场上已清空」（diamond 等非 ling 遗留看不见也清不掉，另议）。
	_clear_ling_field()
	player.mana = 95.0
	var pk8 := _ling_spawn(6.0, Vector2.RIGHT)
	var gone8 := await _ling_wait_gone(pk8)
	_la(gone8 and player.mana == 100.0, "B-04 95+%d 封顶 100" % int(round(PickupScript.LING_GAIN)), "mana=%s ling_left=%s" % [player.mana, _ling_all_count()], "100.0")

	# ---- #09 B-05 满蓝拾取：灵光消失且蓝量不溢出 ----
	_clear_ling_field()   # 隔离件（裁-293／裁-299）：本拍起量前清 ling 类
	player.mana = 100.0
	var pk9 := _ling_spawn(6.0, Vector2.RIGHT)
	var gone9 := await _ling_wait_gone(pk9)
	_la(gone9 and player.mana == 100.0, "B-05 满蓝拾取不溢出且消失",
		"gone=%s mana=%s ling_left=%s" % [str(gone9), player.mana, _ling_all_count()], "true / 100.0")

	# ---- #10 A-05 拾取 diamond 蓝量不变（V-09：灵光是独立掉落物）----
	_clear_ling_field()   # 隔离件（裁-293／裁-299）：本拍起量前清 ling 类
	player.mana = 60.0
	var pk10 := _ling_spawn(6.0, Vector2.RIGHT, "diamond", 3)
	var gone10 := await _ling_wait_gone(pk10)
	_la(gone10 and player.mana == 60.0, "A-05 拾取 diamond 蓝量不变",
		"gone=%s mana=%s ling_left=%s" % [str(gone10), player.mana, _ling_all_count()], "true / 60.0")

	# ---- #11 A-07 scarce_ling 生效（ling_mult=0.7）回蓝=LING_GAIN×0.7（SPR80 采 A・动态推导・票前 55.6）----
	ling_mult = 0.7
	_clear_ling_field()   # 隔离件（裁-293／裁-299）：本拍起量前清 ling 类
	player.mana = 50.0
	var pk11 := _ling_spawn(6.0, Vector2.RIGHT)
	var gone11 := await _ling_wait_gone(pk11)
	_la(gone11 and is_equal_approx(player.mana, 50.0 + PickupScript.LING_GAIN * ling_mult), "A-07 灾祸生效回蓝 %s" % str(PickupScript.LING_GAIN * 0.7),
		"mult=%s mana=%s ling_left=%s" % [ling_mult, player.mana, _ling_all_count()], "0.7 / %s" % str(50.0 + PickupScript.LING_GAIN * ling_mult))
	ling_mult = 1.0

	# ---- #12 V-07 40 像素内吸附（逐帧距离严格变小）----
	# 🔴 两轮假红复盘（尺子搭错，⛔ 被测规则有问题）：
	#    轮1 吸速 = 170+(60-d)×4 ≈ 4.2 px/帧（`pickup.gd:114`），40px 处约 10 帧就贴脸被吃掉
	#        ⇒ 量到的是"还剩几个样本"而不是"有没有靠近"。
	#    轮2 首样本 40.000 → 次样本 40.0006 不递减，两个成因：
	#        a) `pickup.gd:107-109` 灵光**第一拍只绑定 `_player` 就 return**，本拍不动；
	#        b) 主角残余滑移（autopilot 关掉后还在减速）没归零，6e-4 px 就够破坏严格性。
	#    ⇒ 先烧掉绑定拍、把 `velocity` 钉零，再取严格递减序列；净靠近量另设下限，⛔ 只比首尾两帧。
	_clear_ling_field()
	player.mana = 100.0
	var s_vel12: Vector2 = player.velocity
	player.velocity = Vector2.ZERO
	var pk12 := _ling_spawn(40.0, Vector2.UP)
	await get_tree().physics_frame   # 绑定拍：灵光这一拍不动，⛔ 计入样本
	var d12: Array = []
	for _k in 4:
		if not is_instance_valid(pk12):
			break
		d12.append(pk12.global_position.distance_to(player.global_position))
		await get_tree().physics_frame
	var mono12: bool = d12.size() >= 3
	for _i in range(1, d12.size()):
		mono12 = mono12 and (float(d12[_i]) < float(d12[_i - 1]))
	var net12: float = (float(d12[d12.size() - 1]) - float(d12[0])) if d12.size() >= 2 else 0.0
	_la(mono12 and net12 <= -8.0, "V-07 40px 内吸附（严格递减且净靠近≥8px）",
		"%s 样本=%d 净=%s" % [str(d12), d12.size(), str(net12)], "≥3 样本 / 严格递减 / ≤-8.0")
	player.velocity = s_vel12
	if is_instance_valid(pk12):
		pk12.queue_free()

	# ---- #13 B-06 60 像素不吸附（位置逐字不变 **且没被吃掉**；⛔ 用"变化很小"这类模糊判据）----
	# 🔴 变异刀 K5（把 `LING_MAGNET_RADIUS` 拍到 480）实测暴露本条的健壮性缺陷：
	#    灵光被吸附后贴脸被 consume → `pk13` 已 free → 下一行读 `global_position` 直接
	#    `SCRIPT ERROR: previously freed` → **探针当场断气**，#14～#20 整段不跑（done 行缺失、
	#    [ERR] 只记 4 条而不是 5 条）。尺子被改动时应该**报红**，⛔ 崩给日志看。
	var pk13 := _ling_spawn(60.0, Vector2.DOWN)
	await get_tree().physics_frame
	var p13a: Vector2 = pk13.global_position
	for _k in 20:
		await get_tree().physics_frame
	var alive13 := is_instance_valid(pk13)
	var p13b: Vector2 = pk13.global_position if alive13 else p13a + Vector2(999.0, 0.0)
	_la(alive13 and p13a == p13b, "B-06 60px 不吸附（位置逐字不变且未被拾取）",
		"alive=%s %s → %s" % [str(alive13), str(p13a), str(p13b)], "true / 同一坐标")
	if alive13:
		pk13.queue_free()

	# ---- #14 A-06 连投 20 颗 → 场上 == 12（硬判据，不是 ≤12 的软判据）----
	# 🔴 变异刀 K6（把 `LING_FIELD_CAP` 拍到 20）实测暴露本条是**常量自比较**（AGENTS §5 第三类）：
	#    原先写 `n14 == LING_FIELD_CAP`，改常量把两侧一起搬走 → 20==20 恒绿，尺子是死的。
	#    V-08 的基准值是**设计常量 12**，⛔ 跟着被测字段走 ⇒ 这里钉死字面量 12。
	_clear_ling_field()
	var far := Vector2(30.0, 30.0)   # 远离主角：⛔ 让吸附在本条期间吃掉计数
	for _k in 20:
		drop_ling(far)
	var n14 := ling_field_count()
	_la(n14 == 12 and LING_FIELD_CAP == 12, "A-06 连投 20 颗场上=上限 12", n14, 12)

	# ---- #15 B-10 边缘投放不出界（落点在竞技场围栏内）----
	drop_ling(Vector2(99999.0, 99999.0))
	var last: Node2D = _ling_pickups[_ling_pickups.size() - 1]
	var inb: bool = last.global_position.x >= 24.0 and last.global_position.y >= 24.0 \
		and last.global_position.x <= ARENA_W * TILE - 24.0 and last.global_position.y <= ARENA_H * TILE - 24.0
	_la(inb, "B-10 屏幕边缘投放不出界", str(last.global_position),
		"[24, %s] 内" % str([ARENA_W * TILE - 24.0, ARENA_H * TILE - 24.0]))
	_clear_ling_field()

	# ---- #16 A-03' 近战路径 `_swing()` 前后蓝量变化 = 0 ----
	give_player_weapon("ml_cleaver")
	player.slot_mags["ml_cleaver"] = 5
	player._reload_t = 0.0
	player.mana = 70.0
	var sw0: int = Player.melee_swings
	player._swing()
	_la(player.mana == 70.0 and Player.melee_swings == sw0 + 1, "A-03' 近战 swing 蓝量变化=0",
		"mana=%s swings_delta=%d" % [player.mana, Player.melee_swings - sw0], "70.0 / +1")

	# ---- #17 B-02 蓝量 = 0 时近战照常出手（压力链兜底）----
	player.mana = 0.0
	player.slot_mags["ml_cleaver"] = 5
	player._reload_t = 0.0
	var sw1: int = Player.melee_swings
	player._swing()
	_la(player.mana == 0.0 and Player.melee_swings == sw1 + 1, "B-02 蓝量 0 近战照常出手",
		"mana=%s swings_delta=%d" % [player.mana, Player.melee_swings - sw1], "0.0 / +1")

	# ---- #18 V-01 HUD 蓝条存在且跟手 ----
	player.mana = 33.0
	await get_tree().physics_frame
	_la(is_instance_valid(hud._mana_bar) \
		and is_equal_approx(hud._mana_bar.value, 33.0) and is_equal_approx(hud._mana_bar.max_value, 100.0),
		"V-01 HUD 蓝条存在且与玩家值同步", "valid=%s value=%s max=%s" % [
		str(is_instance_valid(hud._mana_bar)), hud._mana_bar.value, hud._mana_bar.max_value], "true / 33.0 / 100.0")
	# 「半」专门拍 50%（上面 33.0 那条断言不动，这里只是取图口径对齐 V-01 的"满／半／空"）
	player.mana = 50.0
	await get_tree().physics_frame
	await _ling_shot("half")

	# ---- #19 B-03 蓝量 = 0：静置仍为 0，HUD 空条不隐藏不崩溃 ----
	# 隔离口径补齐到 #02 同款三件套（⛔ 出怪 / ⛔ 场上灵光 / ⛔ 自机开火）。首轮双跑本条
	# 第 2 次红（mana 0.0→8.0）：只清灵光、不冻出怪，窗口里前段残留弹幕打死人 →
	# `on_slug_killed` → `drop_ling` → 48px 吸附 → `add_mana(LING_GAIN)`，那是**掉落回蓝**，
	# 不是本条要证的**不会随时间自己涨**。⚠️ 判据自 裁-185 起加了「隔离面零击杀」（`mana == 0.0` 那半逐字未动）。
	var s_spawn_cd19 := _spawn_cd
	_spawn_cd = 1.0e9
	var bul19 := _clear_friendly_bullets()
	# 🔴 入窗隔离架（收尾轮，口径与 #02 同构；成因复盘见 #02 入窗处那组注）：⛔ 判据 `mana == 0.0` 逐字未动。
	var b03_entry_ling := _ling_all_count()   # 🔴 取在清场**之前**：d5 实测这里=1，就是漏进断言的那颗
	_clear_ling_field()
	player.mana = 0.0
	var kills19_0 := Game.kills   # 🔴 取在 settle **之前**：settle 期间死人也计进 `kills+N`（⛔ 不缩窗口）
	var b03_settle := 0   # 在途回蓝落地次数（实测 d5：入窗 1 颗 → 第 0 帧 mana=8.0 且场上 0 颗）
	for _s in 3:
		await get_tree().physics_frame
		if _ling_all_count() > 0:
			_clear_ling_field()
		if player.mana != 0.0:
			b03_settle += 1   # ⛔ 不静默吞：放干后重新钉 0，次数进本条 measured 串
			player.mana = 0.0
	# 🔴 裁-184：本窗口同样 ⛔ 不再打印「清灵光N帧」（两遍 20 跑次恒 0＝恒绿尺，理由见 #02 入窗处注），清场动作照做。
	for _k in 120:
		await get_tree().physics_frame
		# 同 #02 的隔离口径：窗口里若被残留灵光回蓝，量到的就是"回蓝"而不是"空条不崩"
		# 🔴 收尾轮改口径：查场用 `_ling_all_count()`——`ling_field_count()` 只数 `_ling_pickups`，
		#    ⛔ 看不见 `_ling_spawn()`（它刻意绕开 `drop_ling`）造的未登记件。
		if _ling_all_count() > 0:
			_clear_ling_field()
	_spawn_cd = s_spawn_cd19
	_la(player.mana == 0.0 and hud._mana_bar.visible and hud._mana_bar.value == 0.0 and Game.kills == kills19_0,
		"B-03 蓝量 0 静置仍 0 且 HUD 空条不隐藏 且隔离面零击杀", "mana=%s visible=%s value=%s ‖ 隔离面 kills+%d 弹幕清%d发 入窗%d颗 在途%d次" % [
		player.mana, str(hud._mana_bar.visible), hud._mana_bar.value, Game.kills - kills19_0, bul19, b03_entry_ling, b03_settle],
		"0.0 / true / 0.0 / kills=0")   # 🔴 裁-185：`Game.kills == kills19_0` 升硬判据（口径同 裁-182 的 #03）⇒ 本条变混合型（验效果 + 前提守卫），⛔ 条数不变
	await _ling_shot("empty")

	# ---- #20 V-11 打到蓝空不触转换弹（`_reload_t` 未被弹幕侧拉起）----
	give_player_weapon("zhushan")
	# SPR77 甲-1 联动（裁定件 828b44b＋采 A）：旧 3.0＝cost+1 的 cost=2 标定；现按表值动态推
	# 期望余量＝fmod(cost+1, cost)（cost=2 时逐字复现旧判据 1.0）・牙全留＝打到门槛下后 _reload_t 不被拉起
	player.mana = float(cost_z) + 1.0
	var v11_m0: float = player.mana
	player._reload_t = 0.0
	var rt0: float = player._reload_t
	for _k in 6:
		player._fire()
	_la(player._reload_t == rt0 and player.mana == fmod(v11_m0, float(cost_z)),
		"V-11 打到蓝空不触转换弹（_reload_t 不动）", "reload_t=%s mana=%s" % [player._reload_t, player.mana],
		"0.0 / %s" % str(fmod(v11_m0, float(cost_z))))

	# ---- #21 B-01p 前提守卫型（裁-178）：#05 当时确实处在非技能期 ----
	# 判据取 #05 段头捕获的 `b01_skill_active`，⛔ 取现值——#06 起技能态合法地变过，现值证不了
	#    #05 那一次的前提。红了说明 B-01 那次判定落在技能窗口里，属**探针隔离失效**
	#    （与 #03 同罪口径），⛔ 不是产品行为红；此时若 #05 同时红，先看本条再看 #05。
	_la(not b01_skill_active, "B-01p 前提守卫：B-01 判定时非技能期（技能期免蓝 ⇒ B-01 不适用）",
		"skill_active@B01=%s ‖ 现值=%s skill_t=%s" % [str(b01_skill_active), str(player.skill_active()), player.skill_t],
		"false")
	# ---- 出口：还原现场 ----
	# 🔴 首轮崩后复盘（`SCRIPT ERROR ... cur_def player.gd:305` ×4246）：⛔ 出口用
	#    `give_player_weapon(s_weapon)` 还原——`give_weapon`（`player.gd:360`）在槽位有空格时
	#    会写 `weapon_slots[1]` **并把 `slot` 改成 1**。本探针把 zhushan／ml_cleaver 灌进槽后，
	#    该调用只回填数组、`slot` 却停在 1，而快照数组的槽 1 是 `""` ⇒ `cur_weapon()==""`
	#    ⇒ `DEFS[""]` KeyError，autopilot 每帧复现。正确做法：数组与索引**成对**还原，
	#    再照 `_tr`／`_ml` 的既有写法自己 emit 一次信号刷新 HUD，⛔ 走 give_weapon。
	_clear_ling_field()
	player.weapon_slots = s_slots
	player.slot = s_slot
	player.slot_mags = s_mags
	player.slot_shots = s_shots
	player._reload_t = s_reload_t
	player.mag_bonus = s_mag_bonus
	player.crit_chance = s_crit
	player.skill_t = s_skill_t
	player.mana = s_mana
	player.autopilot = s_autopilot
	ling_mult = s_ling_mult
	Game.diamonds = s_diamonds
	Game.score = s_score
	player.weapon_changed.emit(player.weapon_slots, player.slot)   # 刷新 HUD 武器名（口径同 `_tr_assert` 段）
	# 还原卫生自检：⛔ 记进 21 条断言分母（那是被测规则），这条测的是**探针自己**有没有把在局态弄坏。
	# 坏了必须响——静默还原失败会让后续帧崩在 `cur_def()`，污染同一进程里其它门控的 [ERR] 计数面。
	if not Weapons.DEFS.has(String(player.cur_weapon())):
		Dev.err("ling", "出口还原后 `cur_weapon()` 不在 DEFS 里：%s（slots=%s slot=%d 快照 weapon=%s）" % [
			String(player.cur_weapon()), str(player.weapon_slots), int(player.slot), s_weapon])
	Dev.check(_ling_checked == _LING_DECLARED, "ling",
		"自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [_ling_checked, _LING_DECLARED])
	print("[SMOKE-LING] done checked=%d declared=%d idle_frames=%d d_physics=%d d_process=%d" % [
		_ling_checked, _LING_DECLARED, _LING_IDLE_FRAMES, idle_dx, idle_dp])
	# ================= SPR44 单C · HUD 血条防复发断言（A-H1～A-H4）=================
	# 🔴 挂在 `[SMOKE-LING] done` **之后**：本块要动 `player.hp / max_hp / shield_charges / autopilot`，
	#    放前面会污染 #01～#21 里以生存态与蓝量窗口为前提的判据。⛔ 不计进 `_LING_DECLARED`（那是被测
	#    规则的分母），本块自带 checked/declared 自校验。修复本体见 `hud.gd:810-812` 的轮询三行（方案乙）。
	# 🔴 A-H1 是防复发的关键：只验「血条显示 3/3」是假绿——接错信号期间它**一直**是 3/3（实施单 §二）。
	var hp_snap_hp: int = player.hp
	var hp_snap_max: int = player.max_hp
	var hp_snap_shield: int = player.shield_charges
	var hp_snap_invuln: float = player._invuln_t
	var hp_snap_imm: bool = player._immortal          # 冒烟默认 true（:338），不解除则 A-H1 恒不落地
	var hp_snap_lock: bool = player.control_locked    # :337 控制器态下为 true，同样整口挡（player.gd:2826）
	var hp_snap_ward: bool = player.sigil_ward        # Boss 房整口免伤（player.gd:2834）
	var hp_snap_auto: bool = player.autopilot
	player.autopilot = false   # 静置：⛔ 让自机在断言窗口里走动开火（口径同 A-02 静置窗口）
	# 保证受伤窗口不致死（`take_damage` 打到 0 会走 `_die()`，player.gd:2864）——⛔ 探针不许把主角打死
	player.max_hp = maxi(3, player.max_hp)
	player.hp = player.max_hp
	var hpc := [0, 4]   # [checked, declared]——数组装计数：⛔ 不用成员计数器（那要在 9529 附近加 var，
	                    #   会把它下面所有 `game_main.gd:9935/9939/9985` 一类指针顶偏）⇒ 见文件末尾 `_hp_assert`
	if not is_instance_valid(hud._hp_bar) or not is_instance_valid(hud._hp_label):
		Dev.err("hpbar", "HUD 血条节点不在：_hp_bar=%s _hp_label=%s ⇒ 四条整段未跑（⛔ 记 PASS）" % [
			str(is_instance_valid(hud._hp_bar)), str(is_instance_valid(hud._hp_label))])
	else:
		# 轮询面要先真跑过一拍：time_scale=2.0 下物理拍是渲染帧的 2 倍，只等 physics_frame 不保证跟手（同文件 :10035 首轮踩过）
		for _ha in 2:
			await get_tree().physics_frame
		await get_tree().process_frame
		# ---- A-H1 受伤：走真入口 `take_damage`（player.gd:2825），先清掉会整口挡掉它的无敌帧/护盾（:2826/:2839）----
		# 冒烟默认无敌（`game_main.gd:338`：`player._immortal = SMOKE_DEATH == ""`）=> `take_damage`
		#   会在 player.gd:2828 整口 return。只在本块窗口内解除，出口逐样还原（口径同 :1942 / :9418）。
		player._immortal = false
		player.control_locked = false
		player.sigil_ward = false
		player._invuln_t = 0.0
		player.shield_charges = 0
		var hb1: float = hud._hp_bar.value
		var hh1: int = player.hp
		player.take_damage(1, player.global_position + Vector2.RIGHT)
		for _hb in 2:
			await get_tree().physics_frame
		await get_tree().process_frame
		_hp_assert(hpc, hud._hp_bar.value < hb1 and hud._hp_bar.value == float(player.hp),
			"A-H1 受伤后 _hp_bar.value 真下降",
			"hp %d→%d ‖ bar %s→%s" % [hh1, player.hp, str(hb1), str(hud._hp_bar.value)],
			"bar_after < bar_before 且 == player.hp")
		# ---- A-H2 回血：`heal`（player.gd:2913）真路径；上一步 take_damage 自带 0.9s 无敌窗口 ⇒ 期间无杂伤 ----
		var hb2: float = hud._hp_bar.value
		var hh2: int = player.hp
		player.heal(1)
		for _hc in 2:
			await get_tree().physics_frame
		await get_tree().process_frame
		_hp_assert(hpc, hud._hp_bar.value > hb2 and hud._hp_bar.value == float(player.hp),
			"A-H2 回血后 _hp_bar.value 真上升",
			"hp %d→%d ‖ bar %s→%s" % [hh2, player.hp, str(hb2), str(hud._hp_bar.value)],
			"bar_after > bar_before 且 == player.hp")
		# ---- A-H3 文本逐字一致（⛔ 只比数字相等——「生命 %d/%d」这个格式串本身也是被测面）----
		_hp_assert(hpc, hud._hp_label.text == "生命 %d/%d" % [player.hp, player.max_hp],
			"A-H3 _hp_label.text 与实际 hp/max_hp 逐字一致",
			"label=%s ‖ hp=%d max=%d" % [hud._hp_label.text, player.hp, player.max_hp],
			"生命 %d/%d" % [player.hp, player.max_hp])
		# ---- A-H4 上限变化同步（灾祸「虚弱」正是这条路径：:2060 改 max_hp → :2063 emit）----
		var hb4: float = hud._hp_bar.max_value
		player.max_hp = hp_snap_max + 2
		player.hp = mini(player.hp, player.max_hp)
		player.hp_changed.emit(player.hp, player.max_hp)
		for _hd in 2:
			await get_tree().physics_frame
		await get_tree().process_frame
		_hp_assert(hpc, hud._hp_bar.max_value != hb4 and hud._hp_bar.max_value == float(player.max_hp),
			"A-H4 max_hp 变化时 _hp_bar.max_value 同步",
			"max_hp %d→%d ‖ max_value %s→%s" % [hp_snap_max, player.max_hp, str(hb4), str(hud._hp_bar.max_value)],
			"max_value == 新 max_hp")
		# ---- 出口还原（⛔ 不计进四条分母；口径同上面 cur_weapon() 的还原卫生自检）----
		player.max_hp = hp_snap_max
		player.hp = mini(hp_snap_hp, hp_snap_max)
		player.shield_charges = hp_snap_shield
		player._invuln_t = hp_snap_invuln
		player._immortal = hp_snap_imm
		player.control_locked = hp_snap_lock
		player.sigil_ward = hp_snap_ward
		player.hp_changed.emit(player.hp, player.max_hp)
		player.autopilot = hp_snap_auto
		for _he in 2:
			await get_tree().physics_frame
		await get_tree().process_frame
		if hud._hp_bar.value != float(player.hp) or hud._hp_bar.max_value != float(player.max_hp) \
				or hud._hp_label.text != "生命 %d/%d" % [player.hp, player.max_hp]:
			Dev.err("hpbar", "出口还原后 HUD 血条没跟上：bar=%s max_value=%s label=%s 而 hp=%d/%d" % [
				str(hud._hp_bar.value), str(hud._hp_bar.max_value), hud._hp_label.text, player.hp, player.max_hp])
	if hpc[0] != hpc[1]:
		Dev.err("hpbar", "自校验失败: checked(%d) != declared(%d)——有断言被跳过或死数错" % [hpc[0], hpc[1]])
	print("[SMOKE-HP] done checked=%d declared=%d hp=%d max=%d" % [hpc[0], hpc[1], player.hp, player.max_hp])


## V-01 证伪件：三张 HUD 蓝条截图（满／半／空），肉眼可判。
## 只在 `SMOKE_LING_SHOTS` 非空时落盘；⛔ 无头模式拍不出图（`--headless` 不渲染，
## `get_viewport().get_texture().get_image()` 回空图）⇒ 本件必须窗口模式起 Godot。
## 不新增断言（`_LING_DECLARED` 仍是 21），只多一次 `frame_post_draw` 等待。
func _ling_shot(tag: String) -> void:
	if OS.get_environment("SMOKE_LING_SHOTS") == "":
		return
	# 🔴 必须先让 `hud._process`（蓝条是轮询刷新，hud.gd:796/804）跑过一拍再拍：
	# 冒烟下 `Engine.time_scale=2.0` ⇒ 物理帧率是渲染帧率的 2 倍，只等 1 个 physics_frame
	# 不保证 `_process` 真跑过 ⇒ 首轮实测 tag=full 时 `player.mana=100.0` 而 `bar=56.0`（条没跟上）。
	for _k in 3:
		await get_tree().physics_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var img: Image = get_viewport().get_texture().get_image()
	var dir := "D:/Create/Game/test-1/production/sprint-44/shots"
	DirAccess.make_dir_recursive_absolute(dir)
	var path := "%s/spr44_mana_%s_20261205.png" % [dir, tag]
	var e := img.save_png(path)
	print("[SMOKE-LING-SHOT] tag=%s mana=%s bar=%s save_err=%d size=%dx%d -> %s" % [
		tag, str(player.mana), str(hud._mana_bar.value), e, img.get_width(), img.get_height(), path])


## SPR98 票1 令③＝盾反瞬间的**状态事实＋实拍**（口径承 `_ling_shot`）。在册 `SMOKE_SHOTS` 吃的是
## 固定帧号表，而"哪一帧盾反"不可预知 ⇒ 本件按 `Player.parry_count` 沿变自取。两态门：
##   `SMOKE_PARRY_SHOT` 非空     ＝逐拍打事实行（headless 同样跑＝数字面・⛔ 拿它当"拍到图了"）
##   `SMOKE_PARRY_SHOT_DIR` 非空＝另存 PNG 到**腿件给的目录**（⛔ 无头拍不出图・见 `_ling_shot` 题注；
##                                ⛔ 往仓库外落盘＝`SMOKE_SHOTS` 写死 `D:/Create/Game/_tools/` 的在册病例）
## 🔴 纯情报・⛔ 任何判定（⛔ 进硬门）・⛔ 写游戏状态・⛔ 抽 rng・两门皆空时对在册腿零影响。
func _parry_shot_tick() -> void:
	if OS.get_environment("SMOKE_PARRY_SHOT") == "":
		return
	if not is_instance_valid(player) or not is_instance_valid(player.sprite):
		return
	var n: int = Player.parry_count
	var phys: int = Engine.get_physics_frames()
	if n != _ps_last:
		var d := n - _ps_last
		_ps_last = n
		print("[SMOKE-PARRY-SHOT] edge n=%d d=%d proc=%d phys=%d flash=%.5f mod=%s hitstop=%.5f" % [
			n, d, _smoke_frame, phys, player._parry_flash_t,
			str(player.sprite.modulate), Game.hitstop_t])
		for off in _ps_offs:
			# 排程走**物理拍**（与 `_parry_flash_t` 递减同一条时钟）・⛔ `_smoke_frame`
			_ps_hot.append([phys + int(off), n, int(off)])
		# 🔴 入队后**按 due 重排**・⛔ 只靠"每条沿各自递增"：盾反成串时新沿的早档会排在旧沿的晚档**之后**・
		#    队首一挡住整串就退化成"同拍冲刷"（S98B v2 实测 n=4 的 due=24 把 n=5 的 due=19..23 全堵到
		#    phys=24 一次吐＝五档读的是同一拍・条子看着齐了却全是重复采样）。
		_ps_hot.sort_custom(func(a, b): return int(a[0]) < int(b[0]) or (int(a[0]) == int(b[0]) and int(a[1]) < int(b[1])))
	var dir := OS.get_environment("SMOKE_PARRY_SHOT_DIR")
	# 🔴 排程**晚一拍**冲刷（`>` 而非 `>=`）・⛔ 到点即读：本函数在 game_main 的物理步里跑・而 parent
	#    先于 child ⇒ 读点在 `player._physics_process` →`_update_anim()` **之前**＝同拍早读（v2 实测
	#    沿 n=10 off=6＝`flash=0.00000 mod=(1.8,…)`＝计时器已归零而像素还停在上一拍色・下一拍即归白）。
	#    这个"早读窗"同时造出 `flash>0 却仍白`（n=6 off=0）与 `flash=0 却仍 tint`（n=10 off=6）两种假象・
	#    ⛔ 为此给腿开豁免＝拿判据迁就采样・改成晚一拍读**已画完**的状态（`phys = due + 1` 恒成立・可核）。
	while not _ps_hot.is_empty() and Engine.get_physics_frames() > int(_ps_hot[0][0]):
		var e: Array = _ps_hot[0]
		_ps_hot.pop_front()
		# 🔴 `cnt`＝取样**那一刻**的活计数・⛔ 与 `n` 恒等：盾反成串时（S98B 实测 n=1..5 落
		#    phys 14-19 五拍内）后一次置拍会把 `flash` 重新抬起・腿件按 `cnt==n` 分「还是我这拍」
		#    与「被更新的一拍接管」两类・⛔ 拿"沿内必须单调降"当硬门（v1 的错前提）。
		#    `frozen`＝玩家此刻是否被顿帧冻住（`_tick_hitstop` 关 `entities`）：headless 恒 0
		#    （本件 `_smoke` 旁路）・真窗为 1 时**拍子不递减＝可见时长被顿帧拉长**・S98C 实拍按它解释帧差。
		print("[SMOKE-PARRY-SHOT] grab n=%d cnt=%d off=%d due=%d proc=%d phys=%d flash=%.5f mod=%s hitstop=%.5f frozen=%s png=%s" % [
			int(e[1]), Player.parry_count, int(e[2]), int(e[0]), _smoke_frame, Engine.get_physics_frames(),
			player._parry_flash_t, str(player.sprite.modulate), Game.hitstop_t,
			"1" if (entities != null and entities.process_mode == Node.PROCESS_MODE_DISABLED) else "0",
			"off" if dir == "" else "on"])
		if dir != "":
			_parry_shot_png(dir, int(e[1]), int(e[2]))


## 等 `RenderingServer.frame_post_draw` 再取＝吃**本帧画完**的像（同步取会拿到上一张呈现场）・
## 报 `save_png` 返回码与图像尺寸（⛔ 只说"存了"＝无头下回空图也照样"成功"＝在册 G2 空心病例形）。
func _parry_shot_png(dir: String, n: int, off: int) -> void:
	await RenderingServer.frame_post_draw
	if not is_instance_valid(player) or not is_instance_valid(player.sprite):
		print("[SMOKE-PARRY-SHOT] drop n=%d off=%d・player/sprite 已失效" % [n, off])
		return
	_ps_seq += 1
	DirAccess.make_dir_recursive_absolute(dir)
	var img: Image = get_viewport().get_texture().get_image()
	var path := "%s/s98_parry_n%d_off%d_seq%d.png" % [dir, n, off, _ps_seq]
	var e := img.save_png(path)
	print("[SMOKE-PARRY-SHOT] saved n=%d off=%d seq=%d err=%d size=%dx%d flash=%.5f mod=%s -> %s" % [
		n, off, _ps_seq, e, img.get_width(), img.get_height(), player._parry_flash_t,
		str(player.sprite.modulate), path])


## SPR100 票3・令面「事件驱动抓帧」＝哪一拍 `[SMOKE-ANIM-PLAY]` 打出 fam∈清单，就按 +0/+1/+2 **物理拍**
## 排定格（钟与排序口径承 `_parry_shot_tick()`：沿变按物理拍判・入队后按 due 重排・冲刷晚一拍・图门另置一枚
## env）・**比它紧一档**＝每拍只冲一条（见下方 🔴）。两态门：
##   `SMOKE_SHOT_ON_ANIM=hurt,dash`        非空＝逐沿打事实行（headless 同样跑＝数字面・⛔ 拿它当"拍到图了"）
##   `SMOKE_SHOT_ON_ANIM_DIR=<仓库内目录>`  非空＝另存 PNG（⛔ 无头拍不出真图・⛔ 往仓库外落盘＝`SMOKE_SHOTS`
##                                          写死 `D:/Create/Game/_tools/` 的在册病例）
##   `SMOKE_SHOT_ON_ANIM_MAX`（缺省 2）＝每族最多排几枚沿・⛔ 无上限＝真窗一趟 33 枚沿 ×3 档＝99 张。
## 🔴 纯情报・⛔ 任何判定（⛔ 进硬门）・⛔ 写游戏状态・⛔ 抽 rng・门皆空时对在册腿零影响。
func _anim_shot_tick() -> void:
	if _as_fams.is_empty():
		var raw := OS.get_environment("SMOKE_SHOT_ON_ANIM")
		if raw == "":
			return
		for s in raw.split(","):
			if String(s).strip_edges() != "":
				_as_fams.append(String(s).strip_edges())
		_as_max = 2
		if OS.get_environment("SMOKE_SHOT_ON_ANIM_MAX") != "":
			_as_max = maxi(1, int(OS.get_environment("SMOKE_SHOT_ON_ANIM_MAX")))
	if is_instance_valid(player) and is_instance_valid(player.sprite):
		var e: Dictionary = player._anim_shot_edge
		# 🔴 沿变＝`phys` 换了一拍（同拍多条 print 只取最后一条・沿戳与 `[SMOKE-ANIM-PLAY]` 同源同拍）・
		#    ⛔ 在这里 `return`：v1 把冲刷挂在"沿无效／沿未变／族封顶"三个早退**之后**・结果封顶那拍起
		#    队列就再没人冲（s100e T3 实测 taken=2／expect_grab=6 而 grab=2＝图门开着也只落前两档）・
		#    冲刷改成**无条件每拍跑一条**（见 `_anim_shot_flush`）、沿逻辑只在沿变那拍跑。
		if not e.is_empty() and int(e.get("phys", -1)) != _as_edge_phys:
			_as_edge_phys = int(e.get("phys", -1))
			var fam := String(e.get("fam", ""))
			var anim := String(e.get("anim", ""))
			var n := int(e.get("n", 0))
			var sw: bool = bool(e.get("swing", false))
			var t: float = float(e.get("t", 0.0))
			var cnt := int(_as_taken.get(fam, 0))
			var take := (fam in _as_fams) and (cnt < _as_max)
			print("[SMOKE-ANIM-SHOT] edge seq=%d fam=%s n=%d anim=%s t=%.2f swing=%s proc=%d phys=%d take=%s taken=%d/%d queue=%d" % [
				_as_seq + (1 if take else 0), fam, n, anim, t, str(sw), _smoke_frame, _as_edge_phys,
				"1" if take else "0", cnt, _as_max, _as_hot.size()])
			if take:
				_as_taken[fam] = cnt + 1
				_as_seq += 1
				for off in [0, 1, 2]:
					_as_hot.append([_as_edge_phys + off, _as_seq, fam, anim, n, sw, t, int(off)])
				# 🔴 入队后按 due 重排（承 `_ps_hot` 的理由：成串沿的早档会排在晚档之后・队首一堵整串退化成同拍冲刷）
				_as_hot.sort_custom(func(a, b): return int(a[0]) < int(b[0]) or (int(a[0]) == int(b[0]) and int(a[1]) < int(b[1])))
	_anim_shot_flush()


## 冲刷＝**每拍最多一条**・⛔ 与沿逻辑同进同退（封顶那拍也要把队里的旧档冲掉）。
func _anim_shot_flush() -> void:
	# 🔴 **每拍最多冲一条**（承 `_parry_shot_tick` 的排序理由・但收紧一档）：一条 `while` 排空会把 overdue
	#    的多档挤在**同一拍**读＝三档看着齐了实际全是同一张像（S98B v2 在册病例）・逐拍一条才让 +0/+1/+2
	#    落在三个不同的拍上。⛔ 因此"晚一拍"只能是下界 `phys >= due+1` 而非恒等 `phys == due+1`：
	#    `_physics_process` 顶部有顿帧／非 playing 的早退路・那些拍根本走不到本钩子＝冲刷自然延后。
	#    审计件按 **下界**判红、把 `phys-due` 直方图登记出来（⛔ 拿恒等判红＝拿判据迁就采样・也 ⛔ 判绿放宽）。
	if _as_hot.is_empty() or Engine.get_physics_frames() <= int(_as_hot[0][0]):
		return
	# SPR100 票4 件①：**空队先返**（上面那条）・DIR 只在真要冲的那拍首读一次并缓存。旧形把
	#   `OS.get_environment(...)` 放在早退**之前**＝每条物理拍一次环境查表（钩子关着也查）・
	#   病形在册＝本文件 SMOKE-ANIM 段那条「headless 的 idle:phys 比值随负载漂」记录・
	#   ⛔ 让日志形状吃查表节拍。
	if not _as_dir_read:
		_as_dir_read = true
		_as_dir = OS.get_environment("SMOKE_SHOT_ON_ANIM_DIR")
	var dir := _as_dir
	var it: Array = _as_hot[0]
	_as_hot.pop_front()
	# 🔴 `cur=`／`curframe=`／`swing_now=`＝**采样那一刻**的现场（与沿戳 `anim`／`swing` 并列印）・
	#    ⛔ 拿它们当同一值：hurt 只有 4 格 @12fps＝0.3333s≈20 物理拍・档间必然在变・差几拍是常态。
	print("[SMOKE-ANIM-SHOT] grab seq=%d fam=%s n=%d anim=%s off=%d due=%d proc=%d phys=%d t=%.2f cur=%s curframe=%d swing_now=%s png=%s" % [
		int(it[1]), String(it[2]), int(it[4]), String(it[3]), int(it[7]), int(it[0]),
		_smoke_frame, Engine.get_physics_frames(), float(it[6]),
		String(player.sprite.animation), int(player.sprite.frame), str(player._swing_open()),
		"off" if dir == "" else "on"])
	if dir != "":
		_anim_shot_png(dir, int(it[1]), String(it[2]), int(it[4]), int(it[7]))


## 等 `RenderingServer.frame_post_draw` 再取＝吃**本帧画完**的像（承 `_parry_shot_png`）・报 `save_png`
## 返回码与图像尺寸（⛔ 只说"存了"＝无头下回空图也照样"成功"＝在册 G2 空心病例形）。
func _anim_shot_png(dir: String, seq: int, fam: String, n: int, off: int) -> void:
	await RenderingServer.frame_post_draw
	if not is_instance_valid(player) or not is_instance_valid(player.sprite):
		print("[SMOKE-ANIM-SHOT] drop seq=%d off=%d・player/sprite 已失效" % [seq, off])
		return
	_as_saved += 1
	DirAccess.make_dir_recursive_absolute(dir)
	var img: Image = get_viewport().get_texture().get_image()
	var path := "%s/s100d_%s_n%d_off%d_seq%d.png" % [dir, fam, n, off, seq]
	var e := img.save_png(path)
	print("[SMOKE-ANIM-SHOT] saved seq=%d fam=%s n=%d off=%d err=%d size=%dx%d anim=%s frame=%d hp=%d -> %s" % [
		seq, fam, n, off, e, img.get_width(), img.get_height(),
		String(player.sprite.animation), int(player.sprite.frame), player.hp, path])
	_smoke_shot_cam(seq, fam)


## SPR101 票5・追加腿的**实拍归因行**（新族 `[SMOKE-SHOT-CAM]`）。为什么要有它＝像素尺只看得见图、
##   看不见"这帧相机钉在哪条界上・震屏 offset 夹没夹"・没这行就证不了某张图是「贴边＋正在抖」的帧
##   ＝`void_lines=0` 会退化成"根本没抖"的空心绿（票1 §九-2 上缘像素证缺＝同一个坑的另一种形态）。
##   两条抓帧路共用（`SMOKE_SHOTS` 定帧＝`fam=fix`・`SMOKE_SHOT_ON_ANIM` 沿驱动＝`fam=hurt|dash`）。
##   ・`over=`＝本帧**已应用**的视域中心越出界盒的最大一截（world px）＝夹生效即恒 0・`>0`＝追加腿没夹住＝红；
##   ・`clip_n`／`clip_max`＝从开局到这帧累计夹了几回、最狠夹掉几 px＝证"这一帧确实越界过"；
##   ・`live_n`／`live_max`＝到这一帧为止**渲染相**（`_process`）读到非零 offset 的帧数与最大 L1＝
##     证"physics 相夹过的值有没有活下来"（addon 每帧归零）・`live_n=0` 时 `over=0` 属**平凡真**・⛔ 单拿它当已过；
##   ・`pos`／`box` 都给原值＝归因（哪条界钉着）由调用方现算・⛔ 在本件里判收。
## ⛔ rng・⛔ 任何状态写（只读 `camera`・`_shake_*` 四个观测量在 `_process` 那侧维护）・⛔ 动在册族形制。
func _smoke_shot_cam(seq: int, fam: String) -> void:
	if not camera:
		return
	var cen := camera.get_screen_center_position()
	var over_x := maxf(maxf(_shake_lo.x - cen.x, cen.x - _shake_hi.x), 0.0)
	var over_y := maxf(maxf(_shake_lo.y - cen.y, cen.y - _shake_hi.y), 0.0)
	print("[SMOKE-SHOT-CAM] seq=%d fam=%s proc=%d phys=%d pos=%s off=%s center=%s box=%s,%s over=%.3f clip_n=%d clip_max=%.2f live_n=%d live_max=%.2f" % [
		seq, fam, _smoke_frame, Engine.get_physics_frames(), str(camera.position), str(camera.offset),
		str(cen), str(_shake_lo), str(_shake_hi), maxf(over_x, over_y), _shake_clip_n, _shake_clip_max,
		_off_live_n, _off_live_max])


## 清掉场上灵光（本件多条要"场上无残留"起量）
func _clear_ling_field() -> void:
	# 🔴 SPR44 收尾轮（实测驱动）：`queue_free()` 只保证**帧末**删除，同一物理拍里
	#    `Area2D.body_entered` 照样能触发 → `pickup.gd:137` 的 `_apply.call_deferred()`
	#    仍然回蓝，于是"每帧清场"隔不干净。实测 #19 B-03 双跑第 2 次跑出 mana=8.0
	#    （＝恰好 1 颗 `LING_GAIN`，`pickup.gd:23`），隔离态漏进断言。
	#    先置 `_claimed = true` 让拾取回调（`pickup.gd:138` 首行判 `_claimed`）当拍短路，
	#    清除才真的当拍生效。⛔ 这是探针侧隔离件，不改 `pickup.gd` 的拾取规则。
	for p in _ling_pickups:
		if is_instance_valid(p):
			p._claimed = true
			p.queue_free()
	_ling_pickups.clear()
	for c in entities.get_children():
		if c is Pickup and String((c as Pickup).kind) == "ling":
			(c as Pickup)._claimed = true
			c.queue_free()


## 隔离件：收走场上**自机**在飞弹幕（`friendly=true`），返回发数。⛔ 不动敌弹（敌弹不打自己人）。
## 为什么"每帧清灵光"还不够（实测，非推论）：A-02 的 1800 帧窗口跑出 `隔离面 kills+2 清灵光2帧`（🔴 引的是 裁-184 停打该字段**之前**的历史串）
## 却仍涨 1 颗蓝（`_tmp/spr44_b03fix/ling_s12345_r3.log:154`，measured=48.0）。那 2 次击杀来自
## **探针起跑前 autopilot 已经打出去的弹幕**：命中 → `on_slug_killed` → `drop_ling` → 48px 吸附。
## 灵光一旦在某一物理拍触发 `pickup.gd:137 _on_body_entered`，`_apply` 已经 `call_deferred` 排进
## 队列，同拍之后的 `_claimed=true` / `queue_free()` 都拦不住它 ⇒ 只能从击杀源头断。
## 伤害入口全仓只有 `bullet.gd:118/154/179/195/220` 五处（`Explosion` 是纯特效，`explosion.gd:1-30`
## 无任何 `take_damage`），所以清掉在飞自机弹＝窗口内零击杀＝零掉落回蓝。
func _clear_friendly_bullets() -> int:
	var n := 0
	for c in entities.get_children():
		if c is Bullet and (c as Bullet).friendly:
			(c as Bullet).monitoring = false   # 当拍生效，⛔ 等帧末
			c.queue_free()
			n += 1
	return n


## SPR44 单C · 血条断言的打印/计数件（⛔ 不复用 `_la`：那会计进 `_LING_DECLARED` 的 21 条分母）。
## 计数走调用方传进来的数组（`hpc`），本函数**追加在文件末尾** ⇒ 它上面所有既有行号指针零漂移。
func _hp_assert(box: Array, ok: bool, nn: String, measured, expect) -> void:
	box[0] += 1
	Dev.check(ok, "hpbar", "%s | measured=%s expect=%s" % [nn, str(measured), str(expect)])
	print("[SMOKE-HP] #%02d %s measured=%s expect=%s" % [box[0], nn, str(measured), str(expect)])
## SPR43 真八向只读探针（实施单 §1-3／验证口径 A1–A5・B1–B5・C1–C5）。
## 🔴 只增不改：⛔ 改任何既有断言；探针内对 player 的一切状态改动都在收尾段还原。
## 末行格式：[SMOKE-FACING8] done checked=N declared=N
func _smoke_facing8_probe() -> void:
	const F8_DECLARED := 21
	var f8_checked := 0
	var f8_failed := 0
	var f8: SpriteFrames = Assets.hero_frames()
	var f8_page: Image = Assets._hero_placeholder_tex(true).get_image()
	var f8_facs := ["down", "downright", "right", "upright", "up"]
	var f8_fams := ["idle", "walk", "attack", "die"]	# 🔴 C1／C2b／C3-a 腿＝**占位页**口径・4 族 70 格（票2 ⛔ 扩占位页・此表⛔ 跟着图集变 6 族）
	var f8_fams6 := ["idle", "walk", "attack", "die", "hurt", "dash"]	# 🔴 SPR99 票2＝真图集 6 族（B1／B2／C3-b 用）・⛔ 从 HERO_ATLAS_ROW 反推

	# ---- B1：30 槽齐备且帧数钉死；左侧三向零槽（🔴 SPR99 票2＝6 族 × 5 朝向・帧数写死⛔ 从 HERO_ATLAS_ANIMS 反推）----
	var f8_b1: bool = f8 != null and f8.get_animation_names().size() == 30
	var f8_nwant := {"idle": 4, "walk": 6, "attack": 4, "die": 4, "hurt": 4, "dash": 4}
	for f8_f in f8_facs:
		for f8_m in f8_fams6:
			var f8_n := "%s_%s" % [f8_m, f8_f]
			if not f8.has_animation(f8_n) or f8.get_frame_count(f8_n) != int(f8_nwant[f8_m]):
				f8_b1 = false
	for f8_lf in ["left", "downleft", "upleft"]:
		for f8_lm in f8_fams6:
			if f8.has_animation("%s_%s" % [f8_lm, f8_lf]):
				f8_b1 = false
	f8_checked += 1
	if not Dev.check(f8_b1, "facing8", "B1 恰 30 槽／帧数 idle4·walk6·attack4·die4·hurt4·dash4／左侧三向零槽（实测槽数=%d）" % (f8.get_animation_names().size() if f8 != null else -1)):
		f8_failed += 1

	# ---- B2：fps／loop 逐项不变（🔴 SPR99 票2＝6 族・walk 12.0→**18.0**・新增 hurt 12.0／dash 16.0）----
	#      期望值写死在 `f8_spec`・⛔ 从 `Assets.HERO_ATLAS_ANIMS` 反推（反推＝接线表被改也照样绿・同 S4 规矩）
	var f8_b2 := true
	var f8_spec := {"idle": [3.0, true], "walk": [18.0, true], "attack": [12.0, false], "die": [6.0, false], "hurt": [12.0, false], "dash": [16.0, false]}
	for f8_f2 in f8_facs:
		for f8_m2b in f8_fams6:
			var f8_an2: String = "%s_%s" % [f8_m2b, f8_f2]
			var f8_want: Array = f8_spec[f8_m2b]
			var f8_lp: bool = bool(f8_want[1])
			if not is_equal_approx(f8.get_animation_speed(f8_an2), float(f8_want[0])) or f8.get_animation_loop(f8_an2) != f8_lp:
				f8_b2 = false
	f8_checked += 1
	if not Dev.check(f8_b2, "facing8", "B2 fps／loop 逐项同值（idle 3.0/true・walk 18.0/true・attack 12.0/false・die 6.0/false・hurt 12.0/false・dash 16.0/false）"):
		f8_failed += 1

	# ---- B5：借命三档同对象 ----
	var f8_b5 := Assets.hero_frames("youth") == Assets.hero_frames("middle") and Assets.hero_frames("middle") == Assets.hero_frames("old")
	f8_checked += 1
	if not Dev.check(f8_b5, "facing8", "B5 hero_frames 三档返回同一 SpriteFrames 对象（引用相等）"):
		f8_failed += 1

	# ---- C1：128×640／70 格有内容／10 格全透明 ----
	var f8_filled := 0
	var f8_empty := 0
	for f8_r in 20:
		for f8_c in 4:
			var f8_has := false
			for f8_y in 32:
				for f8_x in 32:
					if f8_page.get_pixel(f8_c * 32 + f8_x, f8_r * 32 + f8_y).a > 0.0:
						f8_has = true
						break
				if f8_has:
					break
			if f8_has:
				f8_filled += 1
			else:
				f8_empty += 1
	var f8_b1c := f8_page.get_width() == 128 and f8_page.get_height() == 640 and f8_filled == 70 and f8_empty == 10
	f8_checked += 1
	if not Dev.check(f8_b1c, "facing8", "C1 占位页 128×640・80 格中 70 有内容／10 全透明（实测 %d×%d 有内容=%d 全透明=%d）" % [f8_page.get_width(), f8_page.get_height(), f8_filled, f8_empty]):
		f8_failed += 1

	# ---- C4：色数 ≤10（含透明）・alpha 只 0/255 ----
	var f8_cols := {}
	var f8_bad_a := 0
	for f8_y2 in 640:
		for f8_x2 in 128:
			var f8_p := f8_page.get_pixel(f8_x2, f8_y2)
			if f8_p.a != 0.0 and f8_p.a != 1.0:
				f8_bad_a += 1
			f8_cols[f8_p.to_rgba32()] = true
	var f8_b4c := f8_cols.size() <= 10 and f8_bad_a == 0
	f8_checked += 1
	if not Dev.check(f8_b4c, "facing8", "C4 用色集合（含透明）≤10 且无半透明（实测色数=%d・非 0/255 alpha 像素=%d）" % [f8_cols.size(), f8_bad_a]):
		f8_failed += 1

	# ---- C5：连续两次生成逐像素全等 ----
	var f8_page2: Image = Assets._hero_placeholder_tex(true).get_image()
	var f8_b5c := f8_page.get_data() == f8_page2.get_data()
	f8_checked += 1
	if not Dev.check(f8_b5c, "facing8", "C5 两次生成占位页逐像素全等（diff=0）"):
		f8_failed += 1

	# ---- C2a：五个真朝向 idle 首帧两两逐像素不同 ----
	var f8_b2c := true
	for f8_i in f8_facs.size():
		for f8_j in range(f8_i + 1, f8_facs.size()):
			var f8_ca := f8_page.get_region(Rect2i(0, f8_i * 128, 32, 32))
			var f8_cb := f8_page.get_region(Rect2i(0, f8_j * 128, 32, 32))
			if f8_ca.get_data() == f8_cb.get_data():
				f8_b2c = false
	f8_checked += 1
	if not Dev.check(f8_b2c, "facing8", "C2a 五个真朝向 idle 首帧两两逐像素不同（像素差 >0）"):
		f8_failed += 1

	# ---- C2b：同朝向四族首帧「只差位移」——标记形状相同、位移互不相同 ----
	var f8_b2d := true
	for f8_i2 in f8_facs.size():
		var f8_shapes := {}
		var f8_origins := {}
		for f8_m2 in f8_fams.size():
			var f8_cell := f8_page.get_region(Rect2i(0, f8_i2 * 128 + f8_m2 * 32, 32, 32))
			var f8_pts := []
				# 99＝min 归约初值・非未命中哨兵（禁止事项那条哨兵指「扫到未命中」的占位值）・取不到标记当场由下方 f8_shapes.size() != 1 破・第二道兜底＝f8_origins.size() != 4
			var f8_min := Vector2i(99, 99)
			for f8_yy in 32:
				for f8_xx in 32:
					if f8_xx > 0 and f8_xx < 31 and f8_yy > 0 and f8_yy < 31:
						var f8_q := f8_cell.get_pixel(f8_xx, f8_yy)
						if f8_q.is_equal_approx(Assets.HERO_EDGE):
							f8_pts.append(Vector2i(f8_xx, f8_yy))
							f8_min.x = mini(f8_min.x, f8_xx)
							f8_min.y = mini(f8_min.y, f8_yy)
			var f8_rel := []
			for f8_pt in f8_pts:
				f8_rel.append(f8_pt - f8_min)
			f8_shapes[str(f8_rel)] = true
			f8_origins[str(f8_min)] = true
		if f8_shapes.size() != 1 or f8_origins.size() != 4:
			f8_b2d = false
	f8_checked += 1
	if not Dev.check(f8_b2d, "facing8", "C2b 同朝向四族首帧：标记形状全同、位移四者互不相同（只差位移）"):
		f8_failed += 1

	# ---- C3：🔴 拆成两腿量两件事（主理人 台账 §四十六 裁定・原 SPR45 v3 §三-1 那份单已物理删除）・仍只计 1 条（F8_DECLARED 不变）----
	# C3-a 占位页腿＝回退路径的镜像轴（口径与旧文一字不动：32×32・%32 对齐・轴 16px・70 对）
	# C3-b 图集腿＝`hero_frames()` 实际帧的几何（region 128×128・%128 对齐・轴 64px・r3/r4 用格两两不同）
	#      ⛔ 断任何 `left*`／`downleft`／`upleft` 动画名——生产里不存在（现依 **v4 §一·五** 的 flip_h 口径・我 台账 §四十六 那句已作废）
	var f8_pairs := 0
	var f8_ok3a := true
	for f8_i3 in f8_facs.size():
		for f8_m3 in f8_fams.size():
			var f8_row := f8_i3 * f8_fams.size() + f8_m3
			var f8_fm: String = f8_fams[f8_m3]
			var f8_nc := 2 if f8_fm == "idle" else 4
			for f8_k in f8_nc:
				var f8_rx := f8_k * 32
				var f8_ry := f8_row * 32
				if f8_rx % 32 != 0 or f8_ry % 32 != 0:
					f8_ok3a = false
				var f8_reg := f8_page.get_region(Rect2i(f8_rx, f8_ry, 32, 32))
				var f8_m16 := Image.create(32, 32, false, Image.FORMAT_RGBA8)
				var f8_mr := Image.create(32, 32, false, Image.FORMAT_RGBA8)
				for f8_ya in 32:
					for f8_xa in 32:
						f8_m16.set_pixel(31 - f8_xa, f8_ya, f8_reg.get_pixel(f8_xa, f8_ya))
						var f8_src := 2 * f8_rx + 31 - (f8_rx + f8_xa)
						f8_mr.set_pixel(f8_xa, f8_ya, f8_page.get_pixel(f8_src, f8_ry + f8_ya))
				if f8_m16.get_data() != f8_mr.get_data():
					f8_ok3a = false
				f8_pairs += 1
	var f8_ok3b := true
	var f8_frames_b := 0
	var f8_axis_ok := true
	var f8_cells := {}
	var f8_atlas_tex: Texture2D = Assets._hero_atlas_tex()
	var f8_apage: Image = f8_atlas_tex.get_image() if f8_atlas_tex != null else null
	for f8_f3 in f8_facs:
		for f8_m3b in f8_fams6:
			var f8_an := "%s_%s" % [f8_m3b, f8_f3]
			for f8_kb in f8.get_frame_count(f8_an):
				var f8_at: AtlasTexture = f8.get_frame_texture(f8_an, f8_kb) as AtlasTexture
				f8_frames_b += 1
				if f8_at == null or f8_at.region.size != Vector2(128, 128) \
						or int(f8_at.region.position.x) % 128 != 0 or int(f8_at.region.position.y) % 128 != 0:
					f8_ok3b = false
					continue
				if int(f8_at.region.size.x) / 2 != 64:
					f8_axis_ok = false
				var f8_cr := Vector2i(int(f8_at.region.position.x) / 128, int(f8_at.region.position.y) / 128)
				if f8_cr.x > 5 or f8_cr.y > 7:
					f8_ok3b = false
				if (f8_cr.y == 3 or f8_cr.y == 4) and not f8_cells.has(f8_cr):
					f8_cells[f8_cr] = f8_apage.get_region(Rect2i(f8_cr.x * 128, f8_cr.y * 128, 128, 128)) \
							if f8_apage != null else null
	# r3／r4 用掉的格必须**两两逐像素不同**＝图集里不存在镜像复制格（左侧靠运行时 flip_h・⛔ 另有左格）
	var f8_ckeys := f8_cells.keys()
	for f8_ci in f8_ckeys.size():
		for f8_cj in range(f8_ci + 1, f8_ckeys.size()):
			var f8_ia: Image = f8_cells[f8_ckeys[f8_ci]]
			var f8_ib: Image = f8_cells[f8_ckeys[f8_cj]]
			if f8_ia == null or f8_ib == null or f8_ia.get_data() == f8_ib.get_data():
				f8_ok3b = false
	f8_checked += 1
	if not Dev.check(f8_ok3a and f8_pairs == 70 and f8_ok3b and f8_axis_ok and f8_frames_b == 130, "facing8",
			"C3 本件量两件事・C3-a 占位页腿（回退路径）＝70 对 32×32 格对齐・格心镜像轴 16px 逐像素全等（实测对数=%d・%s）・C3-b 图集腿＝70 帧 region 128×128・%%128 对齐・轴 64px・r3/r4 用格 %d 枚两两不同（实测帧=%d・几何=%s・轴=%s）" % [
				f8_pairs, "ok" if f8_ok3a else "RED", f8_cells.size(), f8_frames_b,
				"ok" if f8_ok3b else "RED", "ok" if f8_axis_ok else "RED"]):
		f8_failed += 1

	# ---- C3b：左三向槽名映射到右三向（flip_h 复用） ----
	var f8_map_ok := true
	for f8_lf2 in ["left", "downleft", "upleft"]:
		player._facing = f8_lf2
		var f8_want3: String = {"left": "right", "downleft": "downright", "upleft": "upright"}[f8_lf2]
		if player._hero_anim("walk") != "walk_" + f8_want3 or player._hero_anim("attack") != "attack_" + f8_want3:
			f8_map_ok = false
	player._facing = "down"
	f8_checked += 1
	if not Dev.check(f8_map_ok, "facing8", "C3b 左三向槽名复用右三向（left→right／downleft→downright／upleft→upright）"):
		f8_failed += 1

	# ---- A1：8 个代表向量 → 8 个互不相同的正确朝向 ----
	var f8_a1 := true
	var f8_seen := {}
	var f8_expect := ["right", "downright", "down", "downleft", "left", "upleft", "up", "upright"]
	for f8_a in 8:
		var f8_v := Vector2(cos(deg_to_rad(45.0 * f8_a)), sin(deg_to_rad(45.0 * f8_a)))
		var f8_got: String = player._dir_to_facing(f8_v)
		f8_seen[f8_got] = true
		if f8_got != f8_expect[f8_a]:
			f8_a1 = false
	if f8_seen.size() != 8:
		f8_a1 = false
	f8_checked += 1
	if not Dev.check(f8_a1, "facing8", "A1 八扇区映射：0/45/…/315° → right/downright/down/downleft/left/upleft/up/upright，8/8 命中且互不相同"):
		f8_failed += 1

	# ---- A1b：8 条边界向量 ⇒ 归属确定（两次同结果）且落在该边界两侧扇区之一 ----
	# 🔴 Vector2 分量是 float32：tan22.5° 取不到与 `_TAN225`（float64）逐位相等的值 ⇒「恰在边界上」这一态经
	#    Vector2 不可达，开闭由舍入决定；故 A1b 只判「确定 ＋ 归属落在相邻两扇区内」，开闭方向由 A1d 验。
	var f8_a1b := true
	for f8_b in 8:
		var f8_bv := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_b)), sin(deg_to_rad(22.5 + 45.0 * f8_b)))
		var f8_g1: String = player._dir_to_facing(f8_bv)
		var f8_g2: String = player._dir_to_facing(f8_bv)
		if f8_g1 != f8_g2:
			f8_a1b = false
		if f8_g1 != f8_expect[f8_b] and f8_g1 != f8_expect[(f8_b + 1) % 8]:
			f8_a1b = false
	f8_checked += 1
	if not Dev.check(f8_a1b, "facing8", "A1b 22.5°/67.5°/…/337.5° 边界向量：两次调用同结果且归属落在该边界两侧扇区之一"):
		f8_failed += 1

	# ---- A1d：边界两侧各偏 0.001°（＝1.745e-5 rad）⇒ 顺时针侧＝下一扇区、逆时针侧＝上一扇区 ----
	var f8_a1d := true
	for f8_bd in 8:
		var f8_bv2 := Vector2(cos(deg_to_rad(22.5 + 45.0 * f8_bd)), sin(deg_to_rad(22.5 + 45.0 * f8_bd)))
		if player._dir_to_facing(f8_bv2.rotated(deg_to_rad(1e-3))) != f8_expect[(f8_bd + 1) % 8]:
			f8_a1d = false
		if player._dir_to_facing(f8_bv2.rotated(deg_to_rad(-1e-3))) != f8_expect[f8_bd]:
			f8_a1d = false
	f8_checked += 1
	if not Dev.check(f8_a1d, "facing8", "A1d 边界两侧各偏 0.001°（＝1.745e-5 rad）：顺时针侧＝顺时针下一扇区、逆时针侧＝上一扇区（8/8）"):
		f8_failed += 1

	# ---- A1c：同一输入两次调用同结果（无状态） ----
	var f8_a1c := true
	for f8_c2 in 8:
		var f8_v2 := Vector2(cos(deg_to_rad(45.0 * f8_c2 + 7.0)), sin(deg_to_rad(45.0 * f8_c2 + 7.0)))
		if player._dir_to_facing(f8_v2) != player._dir_to_facing(f8_v2):
			f8_a1c = false
	f8_checked += 1
	if not Dev.check(f8_a1c, "facing8", "A1c 同一输入两次调用同结果（`_dir_to_facing` 无状态）"):
		f8_failed += 1

	# ---- A4：翻转只由朝向决定；停步与移动两来源同判 ----
	var f8_a4 := true
	var f8_save_facing: String = player._facing
	var f8_save_last: String = player._last_facing
	var f8_save_aim: Vector2 = player._aim
	var f8_save_vel := player.velocity
	var f8_save_anim: String = player.sprite.animation
	var f8_save_flip: bool = player.sprite.flip_h
	for f8_d in 8:
		var f8_dv := Vector2(cos(deg_to_rad(45.0 * f8_d)), sin(deg_to_rad(45.0 * f8_d)))
		var f8_want_flip: bool = f8_expect[f8_d] in ["left", "downleft", "upleft"]
		player.velocity = Vector2.ZERO
		player._aim = f8_dv
		player._update_anim(Game.FIXED_DT)
		if player.sprite.flip_h != f8_want_flip:
			f8_a4 = false
		player.velocity = f8_dv * 100.0
		player._update_anim(Game.FIXED_DT)
		if player.sprite.flip_h != f8_want_flip or player._facing != f8_expect[f8_d]:
			f8_a4 = false
	f8_checked += 1
	if not Dev.check(f8_a4, "facing8", "A4 翻转只由朝向决定（左三向 true）・停步与移动两来源同判 8/8"):
		f8_failed += 1

	# ---- A3：停步按准星——左下 135° ⇒ downleft ＋ flip_h=true；225° ⇒ upleft ＋ flip_h=true ----
	player.velocity = Vector2.ZERO
	player._aim = Vector2(cos(deg_to_rad(135.0)), sin(deg_to_rad(135.0)))
	player._update_anim(Game.FIXED_DT)
	var f8_a3: bool = player._facing == "downleft" and player.sprite.flip_h
	player._aim = Vector2(cos(deg_to_rad(225.0)), sin(deg_to_rad(225.0)))
	player._update_anim(Game.FIXED_DT)
	if player._facing != "upleft" or not player.sprite.flip_h:
		f8_a3 = false
	f8_checked += 1
	if not Dev.check(f8_a3, "facing8", "A3 速度=0＋准星 135°（左下）⇒ downleft ＋ flip_h=true；225° ⇒ upleft ＋ flip_h=true"):
		f8_failed += 1

	# ---- A3b：准星 (0,0) ⇒ 朝向保持上一次 ----
	player._facing = "upright"
	player._last_facing = "upright"
	player.velocity = Vector2.ZERO
	player._aim = Vector2.ZERO
	player._update_anim(Game.FIXED_DT)
	var f8_a3b: bool = player._facing == "upright"
	f8_checked += 1
	if not Dev.check(f8_a3b, "facing8", "A3b 速度=0 且准星 (0,0) ⇒ 朝向保持上一次（⛔ 归零或回落 down）"):
		f8_failed += 1

	# ---- B3：帧数工具同值 ----
	player._facing = "down"
	var f8_b3: bool = is_equal_approx(player._attack_anim_len(), 4.0 / 12.0) and player._attack_last_cell() == 3
	player.sprite.animation = player._hero_anim("walk")
	f8_b3 = f8_b3 and is_equal_approx(player._walk_cycle_len(), 4.0 / 12.0)
	f8_checked += 1
	if not Dev.check(f8_b3, "facing8", "B3 帧数工具同值：attack 时长=4/12・末帧=3・walk 周期=6/18（🔴 票2 图集 walk＝6 格÷18fps・与占位期 4÷12 等值＝步声周期不漂）"):
		f8_failed += 1

	# ---- A2：边界 ±3° 往返 20 次 ⇒ 朝向变化次数 ≤2（跨物理帧・走 `_update_anim` 状态机） ----
	var f8_a2 := false
	var f8_changes := 0
	if player != null and not player.dead:
		player.set_physics_process(false)
		player._last_facing = "right"
		player._facing = "right"
		player.velocity = Vector2.ZERO
		var f8_prev := "right"
		var f8_base := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))
		for f8_s in 40:
			player._aim = f8_base.rotated(deg_to_rad(-3.0 if f8_s % 2 == 0 else 3.0))
			await get_tree().physics_frame
			player._update_anim(Game.FIXED_DT)
			if player._facing != f8_prev:
				f8_changes += 1
				f8_prev = player._facing
		player.set_physics_process(true)
		f8_a2 = f8_changes <= 2
	f8_checked += 1
	if not Dev.check(f8_a2, "facing8", "A2 22.5° 边界 ±3° 往返 20 次（跨物理帧喂向量序列）⇒ 朝向变化次数 ≤2（实测=%d）" % f8_changes):
		f8_failed += 1
	# ---- A2b：移动态（|v|＝100・> 阈值 8.0）22.5° 边界 ±3° 往返 20 次 ⇒ `_facing` 与 `sprite.flip_h` 各自变化 ≤2 ----
	var f8_a2b := false
	var f8_changes_b := 0
	var f8_flip_changes := 0
	var f8_walk_hits := 0
	if player != null and not player.dead:
		player.set_physics_process(false)
		player._last_facing = "right"
		player._facing = "right"
		var f8_prev_b := "right"
		var f8_prev_flip: bool = player.sprite.flip_h
		var f8_base_b := Vector2(cos(deg_to_rad(22.5)), sin(deg_to_rad(22.5)))
		for f8_sb in 40:
			var f8_vb: Vector2 = f8_base_b.rotated(deg_to_rad(-3.0 if f8_sb % 2 == 0 else 3.0)) * 100.0
			player.velocity = f8_vb
			player._aim = f8_vb
			await get_tree().physics_frame
			player._update_anim(Game.FIXED_DT)
			if player.sprite.animation.begins_with("walk_"):
				f8_walk_hits += 1
			if player._facing != f8_prev_b:
				f8_changes_b += 1
				f8_prev_b = player._facing
			if player.sprite.flip_h != f8_prev_flip:
				f8_flip_changes += 1
				f8_prev_flip = player.sprite.flip_h
		player.set_physics_process(true)
		f8_a2b = f8_changes_b <= 2 and f8_flip_changes <= 2 and f8_walk_hits > 0
	f8_checked += 1
	if not Dev.check(f8_a2b, "facing8", "A2b 移动态 |v|=100・22.5° 边界 ±3° 往返 20 次（跨物理帧）⇒ `_facing` 变化 ≤2 且 `sprite.flip_h` 变化 ≤2 且 walk 槽命中帧 >0（实测 %d/%d/%d）" % [f8_changes_b, f8_flip_changes, f8_walk_hits]):
		f8_failed += 1

	# ---- B4：attack 窗口内持续给移动输入 ⇒ 动画保持 attack_<朝向> 且 _sp_blocks_walk > 0 ----
	var f8_b4 := false
	if player != null and not player.dead:
		var f8_save_probe: bool = player._stance_probe
		var f8_save_blocks: int = player._sp_blocks_walk
		var f8_save_st: float = player._stance_t
		var f8_save_an2: String = player.sprite.animation
		player._stance_probe = true
		player._facing = "down"
		player._stance_open()
		player.sprite.play(player._hero_anim("attack"))
		player.sprite.pause()
		player.velocity = Vector2(0, 100)
		player._update_anim(Game.FIXED_DT)
		player._update_anim(Game.FIXED_DT)
		f8_b4 = player.sprite.animation.begins_with("attack") and player._sp_blocks_walk > f8_save_blocks
		player._stance_probe = f8_save_probe
		player._sp_blocks_walk = f8_save_blocks
		player._stance_t = f8_save_st
		player.sprite.animation = f8_save_an2
	f8_checked += 1
	if not Dev.check(f8_b4, "facing8", "B4 架式窗口内喂移动输入 ⇒ 动画仍 attack_<朝向> 且 `_sp_blocks_walk` 计数增加"):
		f8_failed += 1

	# ---- 还原 ----
	player._facing = f8_save_facing
	player._last_facing = f8_save_last
	player._aim = f8_save_aim
	player.velocity = f8_save_vel
	player.sprite.animation = f8_save_anim
	player.sprite.flip_h = f8_save_flip

	Dev.check(f8_checked == F8_DECLARED, "facing8", "自校验失败: checked(%d) != declared(%d)" % [f8_checked, F8_DECLARED])
	print("[SMOKE-FACING8] done checked=%d declared=%d failed=%d a2_changes=%d" % [
		f8_checked, F8_DECLARED, f8_failed, f8_changes])


## SPR45 **v4 §四**・hero128 图集接线探针（不与 facing8 混计・自有 declared/done 行）・原 v3 §三-3 那份单已物理删除
## 五条判据来源：§4-1 S1 在册＋尺寸／S2 帧数＋回退在册・§4-2 S3 两类分级（v5＝真 13／静 7・S47-R 件二＝真 15／静 5・
##                **🔴 SPR99 票2 v3＝真 30／静 0**）・§4-3 S4 名单制退化判红・§4-4 S5 尺自检（R-45-65）・§4-0 无条件调用（⛔ 静默无覆盖）
const _HA_DECLARED := 5
# 🔴 v4 §4-3・名单写死（⛔ 运行时从 `HERO_ATLAS_ROW` 反推：反推会让映射表的改动悄悄把红变成绿）
#    🔴 SPR99 票2（12-25）＝图集 v3（md5-8 `2d96e35f`／768×1024＝6 列 8 行）・行表加 hurt＝r6／dash＝r7 ⇒ **30 槽全属真逐帧**（idle 转 r0 四格）・⛔ 拿 `get_animation_names()` 自生名单充数。
const _HA_REAL_SLOTS := ["attack_down", "attack_downright", "attack_right", "attack_up", "attack_upright",
		"dash_down", "dash_downright", "dash_right", "dash_up", "dash_upright",
		"die_down", "die_downright", "die_right", "die_up", "die_upright",
		"hurt_down", "hurt_downright", "hurt_right", "hurt_up", "hurt_upright",
		"idle_down", "idle_downright", "idle_right", "idle_up", "idle_upright",
		"walk_down", "walk_downright", "walk_right", "walk_up", "walk_upright"]
# 🔴 静帧名单＝**空表**（票2 起八行全属真逐帧行・依据＝assets.gd 台账 v3 行＋`probe_hero30.txt` 现读 anims=30 frames=130）・留常量清空表体＝S4 静帧腿恒 0 条＝**故意的**
const _HA_STATIC_SLOTS: Array[String] = []
var _ha_checked := 0
var _ha_failed := 0

func _smoke_hero_atlas_probe() -> void:
	_ha_checked = 0
	_ha_failed = 0
	var facs := ["down", "downright", "right", "upright", "up"]
	# 🔴 票2＝6 族（hurt／dash 首轮入场）・本表只决定「遍历谁」・帧数／fps 期望另写死・⛔ 由本表反推判据
	var fams := ["idle", "walk", "attack", "die", "hurt", "dash"]
	var f: SpriteFrames = Assets.hero_frames()
	var atlas: Texture2D = Assets._hero_atlas_tex()
	var on_disk := ResourceLoader.exists(Assets.HERO_ATLAS_PATH)
	# S1 图集在册＋尺寸＋格对齐（🔴 票2＝768×1024＝6 列 × 8 行・上一代 512×768 判据作废）
	var s1 := on_disk and atlas != null
	var a_img: Image = null
	if s1:
		a_img = atlas.get_image()
		s1 = a_img != null and a_img.get_width() == 768 and a_img.get_height() == 1024
	_ha_checked += 1
	if not Dev.check(s1, "hero-atlas",
			"S1 图集在册＝%s・取到=%s・IHDR=%s（应为 768x1024＝6 列 8 行・来源 %s）" % [
				on_disk, atlas != null,
				"%dx%d" % [a_img.get_width(), a_img.get_height()] if a_img != null else "NULL",
				Assets.HERO_ATLAS_PATH]):
		_ha_failed += 1
	# S2 取图失败不静默（在册却拿到 32px 占位帧⇒红）・🔴 票2＝30 槽 130 帧＝(idle4+walk6+attack4+die4+hurt4+dash4) × 5 朝向＝26 × 5
	var s2 := atlas != null
	var n_frame := 0
	var n_128 := 0
	var frames_by_anim := {}
	for fa in facs:
		for fm in fams:
			var an := "%s_%s" % [fm, fa]
			var arr: Array = []
			for k in f.get_frame_count(an):
				var at2: AtlasTexture = f.get_frame_texture(an, k) as AtlasTexture
				n_frame += 1
				if at2 != null and at2.region.size == Vector2(128, 128):
					n_128 += 1
				arr.append(at2)
			frames_by_anim[an] = arr
	s2 = s2 and frames_by_anim.size() == 30 and n_frame == 130 and n_128 == 130 and Assets._cache.has("hero_ph")
	_ha_checked += 1
	if not Dev.check(s2, "hero-atlas",
			"S2 帧源＝图集（非占位回退）・30 槽 130 帧全为 128×128 region・且图集臂已入缓存＝%s（实测槽=%d・帧=%d・128 帧=%d）・取图失败时本条判红不退回" % [
				Assets._cache.has("hero_ph"), frames_by_anim.size(), n_frame, n_128]):
		_ha_failed += 1
	# S3 两类分级（v4 §4-2・判据＝相邻帧 region）・静帧槽**逐字点名**（＝「如实登记不计入绿」的落盘形态）・🔴 票2 换档＝**真 30／静 0**・实测不等则本条判红・⛔ 迁就数字
	var n_real := 0
	var n_static := 0
	var static_names: Array[String] = []
	for an3 in frames_by_anim.keys():
		var fr: Array = frames_by_anim[an3]
		var has_real := false
		var all_same := true
		for i3 in fr.size() - 1:
			var b0: AtlasTexture = fr[i3]
			var b1: AtlasTexture = fr[i3 + 1]
			if b0 == null or b1 == null:
				all_same = false
			elif b0.region != b1.region:
				has_real = true
				all_same = false
		if has_real:
			n_real += 1
		elif all_same and fr.size() >= 2:
			n_static += 1
			static_names.append(String(an3))
	static_names.sort()
	var s3 := n_real == 30 and n_static == 0 and n_real + n_static == 30
	_ha_checked += 1
	if not Dev.check(s3, "hero-atlas",
			"S3 两类分级＝真逐帧 %d（r0..r7 八行全逐帧）・静帧 %d（**如实登记、不计入绿**）＝%s" % [
				n_real, n_static, ", ".join(static_names)]):
		_ha_failed += 1
	# S4 退化判红（v4 §4-3・名单**写死**）・🔴 票2 补「名单内槽缺帧」一腿＝少注册一族会从「0 条退化」变成判红
	var degenerate: Array[String] = []
	for dr in _HA_REAL_SLOTS:
		var frd: Array = frames_by_anim.get(dr, [])
		if frd.size() < 2:
			degenerate.append("%s 槽缺帧＝%d（名单内槽须存在且 >=2 帧）" % [dr, frd.size()])
		for i4 in frd.size() - 1:
			var d0: AtlasTexture = frd[i4]
			var d1: AtlasTexture = frd[i4 + 1]
			if d0 != null and d1 != null and d0.region == d1.region:
				degenerate.append("%s f%d→f%d 真动画退化成同 region" % [dr, i4, i4 + 1])
	for ds in _HA_STATIC_SLOTS:
		var frs: Array = frames_by_anim.get(ds, [])
		for i5 in frs.size() - 1:
			var e0: AtlasTexture = frs[i5]
			var e1: AtlasTexture = frs[i5 + 1]
			if e0 != null and e1 != null and e0.region != e1.region:
				degenerate.append("%s f%d→f%d 静帧槽出现异 region（映射表被改）" % [ds, i5, i5 + 1])
	_ha_checked += 1
	if not Dev.check(degenerate.is_empty(), "hero-atlas",
			"S4 名单制退化判红＝%d 条（真 30 槽须相邻异 region・静帧名单现为空表＝票2 起盘上无静帧槽）%s" % [
				degenerate.size(), "" if degenerate.is_empty() else " → " + " | ".join(degenerate)]):
		_ha_failed += 1
	# S5 尺自检・活体对照（R-45-65）：🔴 票2 起盘上**没有**真实「同图槽」可当对照物（idle 转真逐帧）⇒ 同图对照物改**合成**・另加**负向**合成对照・异图对照物仍走活体 walk_right c0/c1
	var ctl_a := AtlasTexture.new()
	ctl_a.region = Rect2(0, 128, 128, 128)
	var ctl_b := AtlasTexture.new()
	ctl_b.region = Rect2(0, 128, 128, 128)
	var ctl_c := AtlasTexture.new()
	ctl_c.region = Rect2(0, 256, 128, 128)
	var r3: Array = frames_by_anim.get("walk_right", [])
	var ctl_same := atlas != null and ctl_a.region == ctl_b.region
	var ctl_neg := atlas != null and ctl_a.region != ctl_c.region
	var ctl_diff := r3.size() >= 4 and r3[0] != null and r3[1] != null \
			and (r3[0] as AtlasTexture).region != (r3[1] as AtlasTexture).region
	var s5 := ctl_same and ctl_neg and ctl_diff
	_ha_checked += 1
	if not Dev.check(s5, "hero-atlas",
			"S5 尺自检（合成同 region＝%s・合成异 region＝%s・活体 walk_right c0/c1 异＝%s）・三者须真真真・否则尺失效" % [
				ctl_same, ctl_neg, ctl_diff]):
		_ha_failed += 1
	Dev.check(_ha_checked == _HA_DECLARED, "hero-atlas", "自校验失败: checked(%d) != declared(%d)" % [_ha_checked, _HA_DECLARED])
	print("[SMOKE-HERO-ATLAS] done checked=%d declared=%d failed=%d real=%d static=%d degenerate=%d static_names=%s" % [
		_ha_checked, _HA_DECLARED, _ha_failed, n_real, n_static, degenerate.size(), ",".join(static_names)])


# ══ SPR50・楼层主题背景接线（§H498 裁 D-1/D-2/D-5/D-10 ＋ §H500 裁甲③④）・主理人令「照此开工」
# 挂位＝Main 直接子节点 z_index=-11（地板 -10／墙 -9 之下）；⛔ 进 _room_nodes、⛔ 挂 _floor_layer：
# 那两层每进一房都 queue_free 重建（见 _build_arena 头部），本节点须跨房存活。
# ⛔ 动 scripts/assets.gd 冻结面 ⇒ 沿用 menu.gd 的 cellar_bg 直 load() 先例，不进 Assets 注册表。
# SPR99 票1・背景过渡两常数（令面「0.3–0.5s 过渡」取中值 0.4s・融合度 0.78＝压住写实底图的抢戏・
# ⛔ 与 §H500 裁甲① 的地板 alpha 0.55 混为一谈（那是**地板层**透背景的程度・这是**背景自身**的不透明度））
const BG_FADE_SEC := 0.4
const BG_STEADY_A := 0.78
const BG_COVER_MARGIN := 192.0   # SPR105 票2 §三B：bg cover 目标框由 704×448 外扩为 1088×832（越界保险＝常规视域看不到）
var _bg_layer: Sprite2D
var _bg_tex: Dictionary = {}   # rule -> Texture2D・懒载（D-5）＋LRU 上限 2 枚（≈12 MiB 常驻，⛔ 八枚全载 ≈48 MiB）
var _bg_lru: Array[String] = []
var _bg_rule := ""			# SPR99 票1：当前底图键・同键重复调用＝只刷位姿・⛔ 重起 tween
var _bg_ghost: Sprite2D = null	# SPR99 票1：交叉淡出的旧底（挂在更下层・淡完即 queue_free）
var _bg_tw: Tween = null		# SPR99 票1：在飞的淡出・⛔ 让两条 tween 同时写同一个 modulate（连跳两层＝旧 tween 还指着已 queue_free 的 ghost）


## SPR105 票2 §三B：门洞门槛地垫单枚（centered=false・世界位置＝格左上角 cell*TILE・与 skip 语法逐字对齐）
func _add_trim_mat(tex: Texture2D, mod: Color, cell: Vector2i) -> void:
	var sp := Sprite2D.new()
	sp.centered = false
	sp.texture = tex
	sp.position = Vector2(float(cell.x) * TILE, float(cell.y) * TILE)
	sp.modulate = mod
	_arena_trim_layer.add_child(sp)


## SPR105 票2 §三B：场外收边静态图（1088×832 世界 px＝704/448＋2×192・生成一次缓存复用・无 tween 无呼吸）。
## 场地 Rect2(0,0,704,448)（画布内 192..895 × 192..639）严格 alpha=0；界外（判收尾微修①）
## d_out>0 即整档 Color(0.14,0.13,0.12,0.86)——⛔ 0–48px smoothstep 渐入（低 alpha 段把亮山水底透成白环）。
func _offmap_veil_texture() -> ImageTexture:
	if _offmap_veil_tex != null:
		return _offmap_veil_tex
	var w := ARENA_W * TILE + 2 * int(BG_COVER_MARGIN)
	var h := ARENA_H * TILE + 2 * int(BG_COVER_MARGIN)
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	var x0 := int(BG_COVER_MARGIN)
	var y0 := int(BG_COVER_MARGIN)
	var x1 := x0 + ARENA_W * TILE - 1
	var y1 := y0 + ARENA_H * TILE - 1
	for py in h:
		for px in w:
			var dx := maxi(maxi(x0 - px, px - x1), 0)
			var dy := maxi(maxi(y0 - py, py - y1), 0)
			var d_out := maxi(dx, dy)
			if d_out <= 0:
				img.set_pixel(px, py, Color(0.0, 0.0, 0.0, 0.0))
			else:
				img.set_pixel(px, py, Color(0.14, 0.13, 0.12, 0.86))
	_offmap_veil_tex = ImageTexture.create_from_image(img)
	return _offmap_veil_tex


## SPR99 票1＝换 theme/bg 的**交叉淡入淡出**（令面 0.3–0.5s・取 0.4s）。
## 手法＝旧 texture 挪到 z=-12 的 ghost 上原样亮着・新底盖在它上面从 alpha 0 抬到 1 ⇒ 真交叉・
## ⛔ 中途露清屏底色（v 病例：只给新底淡入而不留旧底＝淡入前半段是一片空底・比硬切更突兀）。
## ⛔ 动 `Game.rng`／`fx_rng`（E1 指纹）・⛔ 动数值／玩法・⛔ 换素材・⛔ 动 §H500 裁甲① 的地板 alpha。
func _bg_crossfade(new_tex: Texture2D) -> void:
	var old_tex: Texture2D = _bg_layer.texture
	_bg_layer.texture = new_tex
	_bg_layer.position = _arena_center()
	var s := maxf(float(ARENA_W * TILE + 2 * int(BG_COVER_MARGIN)) / float(maxi(1, new_tex.get_width())),
			float(ARENA_H * TILE + 2 * int(BG_COVER_MARGIN)) / float(maxi(1, new_tex.get_height())))
	_bg_layer.scale = Vector2.ONE * s
	if old_tex == null or old_tex == new_tex:
		# 首帧（还没有旧底）／同图＝没有可交叉的对象・直接落到稳态融合度・⛔ 起 tween（空转）
		_bg_layer.modulate = Color(1, 1, 1, BG_STEADY_A)
		return
	if is_instance_valid(_bg_ghost):
		_bg_ghost.queue_free()
	if _bg_tw != null and _bg_tw.is_valid():
		_bg_tw.kill()	# 连跳两层（SMOKE_JUMP_FLOOR／灾难重算）时旧淡出还在飞・⛔ 两条 tween 写同一字段
	_bg_tw = null
	_bg_ghost = Sprite2D.new()
	_bg_ghost.z_index = -12
	_bg_ghost.centered = true
	_bg_ghost.texture = old_tex
	_bg_ghost.position = _bg_layer.position
	_bg_ghost.scale = _bg_layer.scale
	_bg_ghost.modulate = Color(1, 1, 1, BG_STEADY_A)
	add_child(_bg_ghost)
	_bg_layer.modulate = Color(1, 1, 1, 0.0)
	_bg_tw = create_tween()
	_bg_tw.set_parallel(true)
	_bg_tw.tween_property(_bg_layer, "modulate:a", BG_STEADY_A, BG_FADE_SEC)
	_bg_tw.tween_property(_bg_ghost, "modulate:a", 0.0, BG_FADE_SEC)
	_bg_tw.chain().tween_callback(func() -> void:
		_bg_layer.modulate = Color(1, 1, 1, BG_STEADY_A)
		if is_instance_valid(_bg_ghost):
			_bg_ghost.queue_free()
		_bg_ghost = null
		_bg_tw = null)
	if _smoke:
		print("[SMOKE-BG-FADE] rule=%s ghost=%s dur=%.2f steady_a=%.3f" % [
			_bg_rule, "on" if _bg_ghost != null else "none", BG_FADE_SEC, BG_STEADY_A])


## 按当前主题铺楼层背景。th 空（1–3 层）＝回落 silent 默认底（§H500 裁甲③・D-4 修订）。
## 铺法＝整层 cover（D-2）：以 704×448（ARENA_W/H × TILE）为框取较大缩放、居中、允许裁边。
func _bg_apply(th: Dictionary) -> void:
	var rule := String(th.get("rule", ""))
	if rule == "":
		rule = "silent"
	if _bg_layer == null or not is_instance_valid(_bg_layer):
		_bg_layer = Sprite2D.new()
		_bg_layer.z_index = -11
		_bg_layer.centered = true
		add_child(_bg_layer)
		_bg_layer.modulate = Color(1, 1, 1, BG_STEADY_A)	# SPR99 票1：稳态融合度（⛔ 用 modulate 做淡入・淡入走 self 见 _bg_crossfade）
		# SPR99 票1b（主窗裁①）＝bg 层**单独**改采样：1536×1024 的绘制图被 cover 0.4583 **非整数**缩小・
		# 而 `project.godot:51 default_texture_filter=0`(Nearest)＋`mipmaps/generate=false` ⇒ 点采样丢 54% 列＝
		# 锯齿＋再 ×3 放大＝与 16px×3 整数瓦片两套采样（＝作者说的「突兀／脱节」最大数值来源）。
		# ⛔ 动全局 default（SPR 像素全糊）・⛔ 动地板层与墙（它们吃的就是整数 3×・Nearest 才对）。
		_bg_layer.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		_bg_rule = ""
	if not _bg_tex.has(rule):
		var tex: Texture2D = load("res://resources/texture/bg/floor_" + rule + ".png")
		if tex == null:
			push_warning("[SPR50-BG] rule=%s 底图载入失败・背景留空" % rule)
			_bg_layer.texture = null
			return
		_bg_tex[rule] = tex
		while _bg_lru.size() >= 2:
			_bg_tex.erase(_bg_lru.pop_front())
	_bg_lru.erase(rule)
	_bg_lru.append(rule)
	var t: Texture2D = _bg_tex[rule]
	if rule == _bg_rule and _bg_layer.texture == t:
		# `_apply_floor_theme()` 有 30+ 处调用（灾难／modifier／探针重算）・同图重入＝只刷位姿・
		# ⛔ 每次都重起一次淡入＝淡还没走完被重置・看着像闪（＝把"加了过渡"做成"加了闪烁"）。
		_bg_layer.position = _arena_center()
	else:
		_bg_rule = rule
		_bg_crossfade(t)
	var s := float(_bg_layer.scale.x)	# 缩放由 _bg_crossfade（或首帧分支）落定・⛔ 在这儿再算一遍＝两处口径会漂
	if _smoke:
		print("[SMOKE-BG] floor=%d rule=%s img=%dx%d scale=%.4f draw=%.0fx%.0f arena=%dx%d lru=%s" % [
			Game.floor_num, rule, t.get_width(), t.get_height(), s,
			t.get_width() * s, t.get_height() * s, ARENA_W * TILE, ARENA_H * TILE, ",".join(_bg_lru)])
		# SPR99 票1b 自证行（**新族**・⛔ 动上一行在册形制）：证**赋值那一刻**采样器真的挂上了・
		# ⛔ 拿「.import 改了」当「运行时用了 mipmap」＝空心绿。
		# 🔴 本行的 `mips=` **恒不携带信息**（S99F 实测 `head=Windows` 仍 0）：`get_mipmap_count()`／`has_mipmaps()`
		#    在本引擎 4.7.2 只由**基类** `Texture2D` 声明（`ClassDB` 现读）・`CompressedTexture2D`／`ImageTexture`
		#    均无自己的实现・连 CPU 侧确定有 8 级链的 `ImageTexture` 也报 0（`_probe_mips3.gd`）＝⛔ 判红也⛔ 判绿。
		#    有视力的读数＝**另一行** `[SMOKE-BG-MIPS]` 的 `img_mips`／`img_has`（`get_image()` 解码路径・首帧后）。
		#    ⛔ 也别拿 `RenderingServer.get_current_rendering_method()` 当视力表：S99E 实测 headless 照报
		#    `gl_compatibility`（只是 project.godot 配的渲染方法名・不反映上传）。
		# 文件侧的独立证据（不依赖渲染器）・`_tools/spr99/_mk_mipflag.py`：`.ctex` 头 byte[18] 与
		# `mipmaps/generate` **全库零例外**相关（8 枚 bg＝`0x80`・103 枚其它＝`0x00`）・体积 ×1.326（满链理论 4/3）。
		print("[SMOKE-BG-SAMPLE] rule=%s filter=%d mips=%d head=%s" % [
			rule, _bg_layer.texture_filter, t.get_mipmap_count(), DisplayServer.get_name()])

