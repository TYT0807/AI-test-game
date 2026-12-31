extends Node
## 素材工厂：把现有图集切成帧，集中管理所有 rect 常量。
## 图集行号/列号标定有误时，只改这个文件。

const T_JIE_SHOU_OVERLAY := preload("res://resources/texture/jie_shou_overlay.png")
const T_SLUG := preload("res://resources/texture/wraithswarm.png")
const T_TURRET := preload("res://resources/texture/浮游炮.png")
const T_BELL_GHOST := preload("res://resources/texture/bell_ghost_B.png")
const T_BOOM := preload("res://resources/texture/爆炸特效.png")
const T_TILES := preload("res://resources/texture/瓦片.png")
const T_DYN := preload("res://resources/texture/动态瓦片.png")
const T_UI := preload("res://resources/texture/道具ui.png")
const T_ENEMY2 := preload("res://resources/texture/generated/虫群2.png")
const T_GROUND_SHADOW := preload("res://resources/texture/ground_shadow.png")

const SFX := {
	"shoot": preload("res://resources/audio/sfx_shoot.wav"),
	"reload": preload("res://resources/audio/sfx_reload.wav"),
	"boom": preload("res://resources/audio/sfx_boom.wav"),
	"hit": preload("res://resources/audio/sfx_hit.wav"),
	"die": preload("res://resources/audio/sfx_enemy_die.wav"),
	"player_die": preload("res://resources/audio/sfx_player_die.wav"),
	"pickup": preload("res://resources/audio/sfx_pickup.wav"),
	"powerup": preload("res://resources/audio/sfx_powerup.wav"),
	"secret": preload("res://resources/audio/sfx_secret.wav"),
	# Sprint 11 B：Boss 音效（原为别名复用；SPR96 票1 起为独立合成件，⛔ 别名）
	"boss_intro": preload("res://resources/audio/sfx_boss_intro.wav"),
	"boss_phase": preload("res://resources/audio/sfx_boss_phase.wav"),
	"boss_skill": preload("res://resources/audio/sfx_boss_skill.wav"),
	# Sprint 13 E：圣所 / 灾祸事件（同上，SPR96 票1 起独立件）
	"shrine": preload("res://resources/audio/sfx_shrine.wav"),
	"calamity": preload("res://resources/audio/sfx_calamity.wav"),
	# [S41-R99-S] melee_sw/melee_hit/melee_heavy＝原别名复用，SPR96 票1 起独立件；播放只经 Game.sfx(name, fx_rng 抖程, vol)；空挥路径零音效（mag()<=0 分支不播）；引用先于注册＝静默失败隐患族，V-C3 闸＝三键在 Assets.SFX.keys() 现读集合内。
	"melee_sw": preload("res://resources/audio/sfx_melee_sw.wav"),
	"melee_hit": preload("res://resources/audio/sfx_melee_hit.wav"),
	"melee_heavy": preload("res://resources/audio/sfx_melee_heavy.wav"),
	# SPR43 音频接线 P0（单：SPR43_实施单_编程侧_音频接线缺口两则与正向清单.md §一／§二，均取甲）：
	# suffix＝词缀触发（原为 powerup 别名，SPR96 票1 起独立件）；⛔ 复用 secret（空间发现族，会让玩家找不存在的密道）。
	# footstep＝原孤儿件 sfx_footstep.wav 首次接线；调用点在 player.gd 的 _tick_footsteps()。
	"suffix": preload("res://resources/audio/sfx_suffix.wav"),
	"footstep": preload("res://resources/audio/sfx_footstep.wav"),
	# SPR97 票2：盾反反馈链专属音（票1 `_parry_feedback()` 两条入口共用）・boss 击破（原为 `boss_phase`
	# 别名复用，与三阶段切换同音＝听不出「打死了」）・升级选择（原 `upgrade_panel._pick()` 零音效）・
	# 形制逐字承 SPR96 票1：stdlib 程序化合成・PCM 16-bit 立体声 44100・RMS -18.00 dBFS・dBTP <= -1.0。
	"parry_ok": preload("res://resources/audio/sfx_parry_ok.wav"),
	"boss_die": preload("res://resources/audio/sfx_boss_die.wav"),
	"upgrade_pick": preload("res://resources/audio/sfx_upgrade_pick.wav"),
}

const MUSIC := [
	preload("res://resources/audio/bgm_overworld.mp3"),
	preload("res://resources/audio/bgm_outlaw.mp3"),
	preload("res://resources/audio/bgm_finale.mp3"),
]

# ---- 游魂聚合体图集：96x192，3×6 格 32px；每行一种变体，3 帧行走 ----
const S_CELL := 32
const S_ROW_RUSHER := 0
const S_ROW_BRUTE := 1
const S_ROW_SPIT := 2
const S_ROW_ELITE := 3
const S_ROW_BOMBER := 4
const S_ROW_GIB := 5

# ---- 道具 ui：64x80，4×5 格 16px ----
const ICON_RECTS := {
	"clock": Rect2(0, 0, 16, 16),
	"face": Rect2(0, 16, 16, 16),
	"dot": Rect2(16, 16, 16, 16),
	"boots": Rect2(0, 32, 16, 16),
	"ears": Rect2(16, 32, 16, 16),
	"diamond": Rect2(32, 32, 16, 16),
	"bunny": Rect2(0, 48, 16, 16),
	"cards": Rect2(16, 48, 16, 16),
	"chest": Rect2(32, 48, 16, 16),
	"bomb": Rect2(0, 64, 16, 16),
	"book": Rect2(16, 64, 16, 16),
	"gold": Rect2(32, 64, 16, 16),
}
const HP_BAR_RECT := Rect2(16, 1, 48, 14)

# ---- 爆炸特效：240x48，5 帧 48px：尘点/闪光/中爆/大爆/烟雾 ----
const BOOM_FRAME := 48

# ---- 动态瓦片：64x96，2×6 格 32x16 ----
const DYN_CRATE := [Rect2(0, 80, 32, 16), Rect2(32, 80, 32, 16)]
const DYN_ALARM := [Rect2(0, 0, 32, 16), Rect2(32, 0, 32, 16)]
const DYN_SCREEN := [Rect2(0, 64, 32, 16), Rect2(32, 64, 32, 16)]

# ---- 瓦片：64x64，4×4 格 16px ----
const TILE_FLOORS := [Vector2i(0, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(0, 1), Vector2i(0, 2)]
const TILE_FLOOR_WEIGHTS := [5, 2, 2, 1, 1]	# SPR101 票4 P1（美术窗票面 §二・主窗裁「准」）：内嵌「亮屏板」高对比格 (0,1) 2→1・⛔ total 须仍 11（`_pick_floor` 的 `randi_range(0, total-1)` 消费数一变＝E1 指纹漂）
const TILE_HAZARD := Vector2i(2, 1)
const TILE_CABLE := Vector2i(2, 2)
const TILE_TRIM := Vector2i(2, 3)
const TILE_WALL := Vector2i(3, 2)
const TILE_VOID := Vector2i(3, 0)

# 浮游炮帧区（48x32 单元格内：左侧大炮体 + 右侧小型炮体）
const TURRET_FRAME_A := Rect2(2, 1, 12, 30)
const TURRET_FRAME_A2 := Rect2(50, 1, 12, 30)
const TURRET_SHOT_RECT := Rect2(34, 2, 12, 18)

var _cache := {}
var _font: FontFile
var white_tex: ImageTexture
var gen := {}  # 自绘扩展素材（generated/）
var monsters := {}  # CC0 怪物贴图（monsters/，源自 Tiny Creatures）

const MONSTER_NAMES := [
	"goblin", "skeleton", "zombie", "orc", "imp", "wraith", "flameskull", "faerie",
	"vampire", "plant", "mush", "slime", "wolf",
	"knight", "ogre", "minotaur", "beholder",
	"skeleton_king", "demon", "dragon", "shadow",
]

const MONSTER_TEX_DIR := "res://resources/texture/monsters/"
## 🔴 `MONSTER_WALK_CELL` 语义（SPR48 格径票 §三 G1・v1.1 `bdfd3729`）＝**缺省值**・⛔ 判定尺・⛔ 跨代兜底・⛔ 当条带真实格宽
##    取格一律走 `strip_cell()`（＝条带高现读）・混代共存是**受支持的长期态**（票 §七①）・本趟 ⛔ 把 32 改成 64（升格令后另批）
const MONSTER_WALK_CELL := 32
const MONSTER_WALK_FPS := 8.0
# die 条带时长守恒：fps＝格数 × MONSTER_DIE_CELLS_PER_SECOND＝格数 ÷ (1/3) s・4格→12・8格→24・单格恒 0.333 s；walk／idle 仍 8 fps，⛔ 外溢
const MONSTER_DIE_CELLS_PER_SECOND := 3.0   # 时长守恒：每 1/3 秒一格 ⇒ fps = 格数 × 3・4格→12・8格→24・⛔ 保留旧名做别名
## SPR50 §H510・三动作槽 fps **单一出处**（attack／combo／skill）・来源＝终面表 `d7a3955f`
##   （combo T90 row_id5・attack T94 row_id4・skill T95 row_id6・三件皆 loop=false）
## 🔴 依据＝《SPR50_动作名册扩编方案_v1》§二：三动作**无时长恒等约束**（上面 :116-117 只管 walk/idle 8fps 与 die/hurt 格数×3）⇒ fps＝设计自由度
## 🔴 ⛔ 套 `MONSTER_DIE_CELLS_PER_SECOND`（8格×3＝24 不是这三动作的值）・⛔ 美术自报 fps・⛔ 读 `_tools/` 里任何尺面・⛔ 第二份尺度表／常量
const MONSTER_ACTION_FPS := {"attack": 12.0, "combo": 16.0, "skill": 16.0}

const GEN_NAMES := [
	"wpn_zhushan", "wpn_liechi", "wpn_guanglei", "wpn_fushe",
	"door_closed", "door_open", "stairs", "chest_closed", "chest_open", "pedestal",
	"relic_fang", "relic_thorn", "relic_bounce", "relic_frost", "relic_bigbullet",
	"relic_mag", "relic_eye", "relic_radar", "relic_drone", "relic_heart",
	# 第二轮扩展：道具 / 商人皮肤 / 图标
	"prop_barrel", "prop_barrel_hit", "prop_totem", "prop_spike", "prop_pillar", "secret_wall",
	# S46 补登记：`prop.gd:40` 一直在取 `prop_ + kind`、盘上 `prop_vine.png` 早有，漏登记＝隐形碰撞墙。
	"prop_vine",
	"merchant_0", "merchant_1", "merchant_2",
	"icon_chain", "icon_guard", "icon_dice", "icon_venom",
	# Sprint 4：挑战因子 / 残响共鸣 / 词缀头顶标记
	"icon_resonance",
	"icon_mod_rage", "icon_mod_barren", "icon_mod_overload", "icon_mod_glass",
	"icon_mod_swarm", "icon_mod_silent",
	"icon_affix_swift", "icon_affix_armor", "icon_affix_boom",
	"icon_affix_death", "icon_affix_ranged", "icon_affix_shield", "icon_affix_mender",
	# Sprint 7：局外解锁内容专用图标（PNG 已生成，未登记 = Assets.g() 返回 null → 静默白框）
	"icon_pierce", "icon_crit", "wpn_swarm", "wpn_arc",
	# Sprint 36 T-B6：Boss 专武 14 枚，16×16 RGBA8，由 _tools/spr36_icons.py 程序化绘制。
	# 🔴 这一行照脚本打印的「登记行」粘贴，⛔ 手抄——手抄错一个字母就是 GUARD-2 的白框。
	"wpn_bw_latch", "wpn_bw_seam", "wpn_bw_hammer", "wpn_bw_ring", "wpn_bw_quiet", "wpn_bw_tide",
	"wpn_bw_fang", "wpn_bw_slack", "wpn_bw_rake", "wpn_bw_dial", "wpn_bw_ledger", "wpn_bw_beat",
	"wpn_bw_silt", "wpn_bw_key",
	# Sprint 38 T-M M4：非弹幕形态族 6 枚，16×16 RGBA8，由 _tools/spr38_icons.py 程序化绘制。
	# 🔴 同样照脚本打印的「登记行」粘贴，⛔ 手抄（DEFS 的 icon 字段与这行必须逐字一致，validate GUARD-2 比对的就是这两处）。
	"wpn_ml_cleaver", "wpn_ml_needle", "wpn_sp_thorn", "wpn_sh_bulwark", "wpn_th_kunai", "wpn_wd_whisper",
	# Sprint 11：反应词缀拾取标记（F2/A）
	"icon_suffix",
	# Sprint 13 C：地窖图鉴按钮图标（生成与登记必须成对——见上「静默白框」注释）
	"icon_codex",
	# Sprint 11 B：棱镜守望者（核心墨黑 + 绕转碎片 + 死亡碎裂，碎片色运行期按主题 tint）
	"boss_prism_core", "boss_prism_shard", "boss_prism_death_shard",
	# SPR55 T041：熔潮／玄渊 core 两枚（件与登记必须成对——漏登记＝Assets.g 返回 null 静默白框）；取数口＝boss.gd CORE_TEXTURES[codex_id]
	"boss_pyro_core", "boss_third_core",
	# SPR56 T045：熔潮／玄渊 shard 两枚＋ally shard 一枚（取数口＝boss.gd SHARD_TEXTURES[codex_id]／ally.gd sprite）；ally_shard＝boss_prism_shard 字节拷贝（存量豁免・非新美术资产・零视觉漂移）
	"boss_pyro_shard", "boss_third_shard", "ally_shard",
	# SPR58 T056：熔潮／玄渊 death_shard 两枚进仓（取数口＝boss.gd `DEATH_TEXTURES[codex_id]`・件与登记必须成对——漏登记＝Assets.g 返回 null 静默白框）；prism 那枚早在册・⛔ 动
	"boss_pyro_death_shard", "boss_third_death_shard",
	# S53 T029：XICON 九枚进仓（键源＝upgrades.gd DEFS 的 icon 九字段 :5/:6/:7/:8/:9/:10/:12/:13/:14；件与登记必须成对——同 Sprint 7 那行的坑）
	"icon_book", "icon_clock", "icon_cards", "icon_boots", "icon_face",
	"icon_bomb", "icon_diamond", "icon_ears", "icon_dot",
]


func _enter_tree() -> void:
	_register_inputs()


func _ready() -> void:
	_font = load("res://resources/font/IPix.ttf")
	if _font:
		_font.antialiasing = TextServer.FONT_ANTIALIASING_NONE
		_font.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	var img := Image.create(4, 4, false, Image.FORMAT_RGBA8)
	img.fill(Color.WHITE)
	white_tex = ImageTexture.create_from_image(img)
	for m in MUSIC:
		m.loop = true
	for n in GEN_NAMES:
		gen[n] = load("res://resources/texture/generated/%s.png" % n)
		if gen[n] == null:
			push_warning("[assets] 素材加载失败：generated/%s.png" % n)
	for n in MONSTER_NAMES:
		monsters[n] = load("res://resources/texture/monsters/%s.png" % n)


func monster(name: String) -> Texture2D:
	return monsters.get(name)


## 可选附件：`monsters/<名>_walk.png`／`<名>_idle.png`。缺位返回 null，调用方即走单帧老行为。
func _monster_attach(name: String, suffix: String) -> Texture2D:
	var p := MONSTER_TEX_DIR + name + "_" + suffix + ".png"
	if not ResourceLoader.exists(p):
		return null
	return load(p) as Texture2D


## ── SPR48 格径票 §三 G1・格径逐件化：格径＝**条带自身属性**・由件现读 ──────────────────────
## 依据＝本仓从未破坏过的结构不变量：怪物条带恒单行・格恒正方形 ⇒ **格径 == 条带高**（128×32→32・512×64→64）
## 🔴 纯函数・无副作用・可被 validate 直调（`Assets.call("strip_cell", tex)`）・⛔ 新常量／新表／新配置读取
## 🔴 ⛔ 按文件名猜代次・⛔ 用 `MONSTER_NAMES` 索引做特例・⛔「先试 64 不行退 32」的猜测链（票 §五3＝退回旧常量就是本票要消灭的东西）
##    形制不合即返回 **0**＝交件不合・由调用方让探针红・⛔ 就地兜底成 `MONSTER_WALK_CELL`・⛔ 降级切法
func strip_cell(strip: Texture2D) -> int:
	if strip == null:
		return 0
	var h := int(strip.get_height())
	var w := int(strip.get_width())
	if h > 0 and w % h == 0 and w / h >= 2:
		return h
	return 0


## ── SPR48 §九补 改点四・显示尺度**单一出处**（主理人裁定二）──────────────────────────────
## 依据＝在册 `Data.ENEMIES[vid].scale` 是 **32 代基准**上的设计值・64 代件像素翻倍 ⇒ 系数＝32／格径（32 代＝1.0・64 代＝0.5）
## 🔴 纯函数・无副作用・可被 validate 直调（判据「系数」就是这么读的）・⛔ 在别处再乘第二次（第三次乘＝双补偿硬伤）
## 🔴 ⛔ 写死 0.5（那会把 32 代十二家全体砍半）・⛔ 新增第二份尺度表／常量・⛔ 读 `_tools/` 里任何尺面
## 🔴 cell<=0（单格件・形制不合）＝格径现读不出来 ⇒ 退回在册值不补偿・由 `[SMOKE-RESIDUE-SCALE]` 行的 `格径=0` 显形・⛔ 就地猜一个代次
static func monster_display_scale(cfg_scale: float, cell: int) -> float:
	if cell <= 0:
		return cfg_scale
	return cfg_scale * (32.0 / float(cell))

## 怪物动画：默认 walk/die 各一帧（Bob 由代码做），保持与游魂聚合体接口一致。
## 挂了 `_walk.png` 横条的怪 ⇒ walk 按 `strip_cell()`（＝该件条带高・⛔ 全局常量）切格・格数现算・8fps；挂了 `_idle.png` 的怪 ⇒ 多一档 idle，
## 且 die 取 idle 那一帧（⛔ die 落回旧单帧＝怪一死就换成另一只）；挂了 _die.png 横条的怪 ⇒ die 单次播放不循环・fps＝格数×3（格数现算・⛔ 写死 12fps 四格）。
func monster_frames(name: String) -> SpriteFrames:
	var key := "mon_" + name
	if _cache.has(key):
		return _cache[key]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	var tex: Texture2D = monster(name)
	if tex == null:
		tex = white_tex
	var strip: Texture2D = _monster_attach(name, "walk")
	var idle: Texture2D = _monster_attach(name, "idle")
	var wcell := strip_cell(strip)
	if strip != null and wcell > 0:
		var rects: Array = []
		for i in int(strip.get_width()) / wcell:
			rects.append(Rect2(float(i * wcell), 0.0, float(wcell), float(strip.get_height())))
		_add_anim(f, strip, "walk", rects, MONSTER_WALK_FPS, true)
	else:
		if strip != null:
			push_warning("[ASSETS-STRIP] 形制不合＝不切格・走单帧（不降级切法）・跨代门 [SMOKE-CELL] 须红：%s_walk.png" % name)
		f.add_animation("walk")
		f.add_frame("walk", tex)
	# §H458＝idle 条带照 walk 段同法逐格（格径＝strip_cell 现读该家自己的 idle 件・⛔ 全局常量／⛔ 按文件名猜代次）・单格件保持现形
	var icell := strip_cell(idle)
	if idle != null and icell > 0:
		var irects: Array = []
		for i in int(idle.get_width()) / icell:
			irects.append(Rect2(float(i * icell), 0.0, float(icell), float(idle.get_height())))
		_add_anim(f, idle, "idle", irects, MONSTER_WALK_FPS, true)
	elif idle != null:
		f.add_animation("idle")
		f.add_frame("idle", idle)
	var die_strip: Texture2D = _monster_attach(name, "die")
	var dcell := strip_cell(die_strip)
	if die_strip != null and dcell > 0:
		var drects: Array = []
		for i in int(die_strip.get_width()) / dcell:
			drects.append(Rect2(float(i * dcell), 0.0, float(dcell), float(die_strip.get_height())))
		_add_anim(f, die_strip, "die", drects, float(drects.size()) * MONSTER_DIE_CELLS_PER_SECOND, false)
	else:
		if die_strip != null:
			push_warning("[ASSETS-STRIP] 形制不合＝不切格・die 落回单帧（不降级切法）・跨代门 [SMOKE-CELL] 须红：%s_die.png" % name)
		f.add_animation("die")
		f.add_frame("die", idle if idle != null else tex)
	# ── SPR49 §H427・hurt 段（第四段・照上面 die 段同形）・⛔ 复用 die 那套名单（hurt 是**素材属性**不是死亡属性）──
	# 🔴 无件＝**不注册 hurt 槽**：实稿 §二.5 自纠＝初稿「单帧回落沿用 idle」会让无件家被打时定格 idle 0.3s＝可见回归
	#    （die 有那条例外＝死必须有帧可播・hurt 没这个约束）・触发面现读 has_animation("hurt") 自然跳过＝行为零变化
	# 🔴 fps＝格数 × MONSTER_DIE_CELLS_PER_SECOND（⛔ 新常量・⛔ 美术自报 fps）⇒ 总时长恒 1/3 s・与格数无关（4格→12・8格→24）
	var hurt_strip: Texture2D = _monster_attach(name, "hurt")
	var hcell := strip_cell(hurt_strip)
	if hurt_strip != null and hcell > 0:
		var hrects: Array = []
		for i in int(hurt_strip.get_width()) / hcell:
			hrects.append(Rect2(float(i * hcell), 0.0, float(hcell), float(hurt_strip.get_height())))
		_add_anim(f, hurt_strip, "hurt", hrects, float(hrects.size()) * MONSTER_DIE_CELLS_PER_SECOND, false)
	elif hurt_strip != null:
		push_warning("[ASSETS-STRIP] 形制不合＝不注册 hurt 槽（⛔ 单帧回落・不降级切法）・[SMOKE-HURT] 须红：%s_hurt.png" % name)
	# ── SPR50 §H510・三动作段（attack／combo／skill・第五段・照上面 hurt 段同形）・⛔ 动 walk/idle/die/hurt 四支逐字 ──
	# 🔴 无件＝**不注册该槽**（同 hurt 现例）・形制不合＝push_warning 不注册（⛔ 单帧回落・⛔ 降级切法・⛔ 写死格数）
	# 🔴 fps＝`MONSTER_ACTION_FPS` 单一出处（终面表 `d7a3955f`）・loop=false（三动作皆单次）・⛔ 套格数×3・⛔ 新计时体系
	# 🔴 播放入口（slug.gd 触发面）＝另票（票 §四）・本段只落「槽」⇒ 运行期行为零变化（既有触发面逐字不读这三槽）
	for act in ["attack", "combo", "skill"]:
		var a_strip: Texture2D = _monster_attach(name, String(act))
		var acell := strip_cell(a_strip)
		if a_strip != null and acell > 0:
			var arects: Array = []
			for ai in int(a_strip.get_width()) / acell:
				arects.append(Rect2(float(ai * acell), 0.0, float(acell), float(a_strip.get_height())))
			_add_anim(f, a_strip, String(act), arects, float(MONSTER_ACTION_FPS[act]), false)
		elif a_strip != null:
			push_warning("[ASSETS-STRIP] 形制不合＝不注册 %s 槽（⛔ 单帧回落・不降级切法）：%s_%s.png" % [act, name, act])
	_cache[key] = f
	return f

## ── SPR48 留痕层（residue）唯一像素生产者・票 `SPR48-IMPL-RESIDUE` §一・实稿决定一／决定四 ──────────
## 🔴 末帧索引＝int(宽 / 该件格径) - 1・格径＝`src.get_image()` 的高（票 G1・⛔ 全局常量）・⛔ 写死 3 或 7（4 格／8 格两代都要成立）・⛔ 每帧重算
## 🔴 只吃 `get_image()`（现册 `process/fix_alpha_border=true` ⇒ 导入像 ≠ 磁盘 png 像・比色基准只能用它）
## 🔴 格式不合即返回空＝让探针红・⛔ 就地 convert 降级・⛔ 拿 white_tex 顶替
## 🔴 body／remains 两条路共用这**一份**像素循环（⛔ 复制第二份＝票 §三 N3 独证面）
func _grey_last_cell(src: Texture2D) -> Dictionary:
	var out := {"tex": null, "idx": -1, "cells": 0}
	if src == null:
		return out
	var img: Image = src.get_image()
	if img == null or img.get_format() != Image.FORMAT_RGBA8:
		return out
	var cell := int(img.get_height())   # 🔴 票 G1＝格径是**件自身属性**（条带恒单行・格恒正方形 ⇒ 格径==件高）・⛔ MONSTER_WALK_CELL
	if cell <= 0 or img.get_width() % cell != 0:
		return out                       # 形制不合＝交空让探针红・⛔ 就地兜底成常量・⛔ 降级切法
	var cells: int = maxi(1, int(img.get_width()) / cell)
	var last: int = cells - 1
	if last < 0:
		return out
	var g: Image = img.get_region(Rect2i(last * cell, 0, cell, img.get_height()))   # 🔴 裁图只准 get_region(Rect2i)
	for y in g.get_height():
		for x in g.get_width():
			var c: Color = g.get_pixel(x, y)
			if c.a <= 0.0:
				continue   # 🔴 透明像素逐字不动（α 与 RGB 都不动）＝V7 的 α 直方图全等由此保证
			var lum: float = (c.r * 0.299 + c.g * 0.582 + c.b * 0.114) * 0.72
			g.set_pixel(x, y, Color(lum, lum, lum, c.a))
	out["tex"] = ImageTexture.create_from_image(g)
	out["idx"] = last
	out["cells"] = cells
	return out


## 缓存族＝`resid_body_<家>`／`resid_remains_<家>`・键**必须是贴图家名**（⛔ variant id＝dou_zhai 与 imp 各算一枚同像素＝V1 红）
func _grey_residue(fam: String, grade: String) -> Dictionary:
	var key := "resid_" + grade + "_" + fam
	if _cache.has(key):
		return _cache[key]
	var d: Dictionary = _grey_last_cell(_monster_attach(fam, "die" if grade == "body" else "remains"))
	d["fam"] = fam
	d["grade"] = grade
	_cache[key] = d
	return d


## 探针取末帧索引／格数走同一条路＝零重算・⛔ 在探针里再裁一次图
func monster_grey_residue(fam: String, grade: String) -> Dictionary:
	return _grey_residue(fam, grade)


## 整具灰版末帧（body 档）・⛔ 顺手给 walk／idle 做灰版・⛔ 动 `MONSTER_DIE_*`（接架票地盘）
func monster_grey_cell(fam: String) -> Texture2D:
	return _grey_residue(fam, "body")["tex"]


## elite／大怪档＝`<家>_remains.png` 附件在不在决定一切・⛔ 按 variant id 或 scale 分档（实稿决定四）
func monster_grey_remains(fam: String) -> Texture2D:
	return _grey_residue(fam, "remains")["tex"]


func g(name: String) -> Texture2D:
	return gen.get(name)


func font() -> FontFile:
	return _font


func theme() -> Theme:
	var th := Theme.new()
	if _font:
		th.default_font = _font
		th.default_font_size = 16
	return th


func at(tex: Texture2D, rect: Rect2) -> AtlasTexture:
	var a := AtlasTexture.new()
	a.atlas = tex
	a.region = rect
	return a


func icon(key: String) -> AtlasTexture:
	return at(T_UI, ICON_RECTS[key])


func slug_rect(col: int, row: int) -> Rect2:
	return Rect2(col * S_CELL, row * S_CELL, S_CELL, S_CELL)


## 主角占位块（作者令：三张 拾痕者 图全废，新主角尺寸未裁，先放占位）。
## 颜色⛔ 新造：骨白 220,213,196 填 + 近黑 26,26,31 描 1px 边，取现网 16 色板（`_tools/spr25_art_gen.py:32,36`）。
## 两套口径（SPR99 票2）＝图集侧见 `HERO_ATLAS_ANIMS`（6 族・walk 6@18）・**占位页侧逐字沿用旧图集口径**（4 族・walk 4@12・⛔ 跟着改）：步行周期按「帧数 ÷ fps」反推（`player.gd:834 _walk_cycle_len()`・步声挂点 `:856`）・两口径同为 0.3333s＝步声节拍不动。
const HERO_CELL := 32
const HERO_FILL := Color8(220, 213, 196, 255)
const HERO_EDGE := Color8(26, 26, 31, 255)
## 真八向占位页（SPR43 §4）：4 列 × 20 行 @32px ＝ 128×640。行序＝朝向序 × 族序（设计实稿 §3 表）。
## ⛔ 落盘（⛔ save_png 到任何目录）・⛔ 新造颜色（只用 HERO_FILL／HERO_EDGE ＋ 透明底）
## ⛔ 抗锯齿／半透明（alpha 只允许 0 或 255）・⛔ 时间源／随机源（幂等可重渲 C5）。
const HERO_COLS := 4
const HERO_ROWS := 20
const HERO_FACINGS := ["down", "downright", "right", "upright", "up"]
const HERO_FAMS := ["idle", "walk", "attack", "die"]
## 方向标记（7×7 硬边位图，`#` ＝ HERO_EDGE）。同朝向四族**共用同一张**，族间只差位移（C2）。
const _HERO_MARK := {
	"down": [".......", ".......", ".......", "#######", ".#####.", "..###..", "...#..."],
	"downright": ["#......", "##.....", "###....", "####...", "#####..", "######.", "#######"],
	"right": ["...#...", "...##..", "#######", "#######", "#######", "...##..", "...#..."],
	"upright": ["#######", "######.", "#####..", "####...", "###....", "##.....", "#......"],
	"up": ["...#...", "..###..", ".#####.", "#######", ".......", ".......", "......."],
}


## ── hero128 图集接线（SPR45 **v5 单**＝在 v4 之上只加两刀）・唯一权威＝
## `production/sprint-45/SPR45_实施单_编程侧_hero128接线v5.md`（md5-8 0bd9acc6）＋其前置
## `SPR45_实施单_编程侧_hero128接线v4.md`（md5-8 f63fe5cb）・其余一律沿用 v4
## 20 槽映射契约见 **v4 §一·五**（自含表）・v2／v3 两份施工单已由主理人 `rm`＝当作从来没有，⛔ 引旧号旧章
## 盘上事实（尺＝逐格 128×128 RGBA 区域字节 md5・v3 逐格台账＝`_tools/spr42_gemini_inbox/ailine/s99_hero_frames/r5_build/hero128_atlas_v3.json`（a752b5b4・status FINAL_v3）＝
## 🔴 **SPR99 票6 判收＋票2 接线（12-25）・现图集＝v3**：md5-8 **`2d96e35f`**／120 211 B／**768×1024 RGBA**＝**6 列 × 8 行**（行序 r0 idle／r1 walk_down／r2 walk_up／r3 walk_side／r4 attack／r5 die／r6 hurt／r7 dash）。
##    逐格现读＝唯一帧 **38** 枚・空格 **10** 枚（r0／r4／r5／r6／r7 的 c4／c5＝`fcd6bcb5` 全透＝**设计**・非缺件）；r5（die）c2→c3 仍是主理人允许的**定格重复**（`663955e9`×2）、其余各行 c0.. 互异。
##    ⇒ **八行全属真逐帧行**（＝下表 `HERO_ATLAS_SPREAD_ROWS` 取 0..7 的盘上依据）・探针 C3-b 的「r3／r4 用格两两不同」口径续用（新图 r3 六格全互异・r4 四格全互异＝json `regions`）。
## 🔴 上一代＝**S47-R5**（12-12・md5-8 `ce6f7409`／85 459 B／512×768＝4 列 6 行・全图唯一帧 21／剔全透 20・r0＝idle 单格＋c2／c3 全透・真逐帧只有 r1..r5・换 18 格明细见该代 台账）・
##    **本轮回退路径＝`_tools/spr42_gemini_inbox/ailine/s99_hero_frames/hero128_atlas_PRE_ce6f7409.png`**（＝上一代逐字节备份・12-25 票2 开工前现读逐字节等 `ce6f7409`／85 459 B）。
##    其上一代＝**S47-R 件二** v3 靴色版（`852447ea`／89 189 B・来源 `_tools/spr47_art/s47_walk_v3/walk_h1_boots_v3_atlas.png`・由 v3b 只改 r1／r2 脚部带 y110..117 的靴像素而来）・
##    再上一代 v3b＝md5-8 `c8e6dc5f`／49 317 B（12-12 前的落点・备份 `_tools/s47_r2/hero128_atlas_PRE_c8e6dc5f.png`＝**更早一代・⛔ 当本轮回退路径）・再上一代 v2 图集＝唯一帧 10 枚。
##    ⚠️ 本图集**不在 git 版本控制内**（`git status` 显 `??`）・上面那份 PRE_ce6f7409 才是本轮唯一回退路径。
##    历轮逐格侦查刀存档＝`_tools/s47_r2/atlas_census_r1.py`（12-12）・`_tools/spr44_scene/logs/_s45r67_v3b_check_v1.py`・`_s45r47_silent_gate_v1.py`（12-08）＝只作**上一代台账的出处**・⛔ 当现盘事实。
##    v5／件二两代写死的「r1＝7200ba97…・r2＝ced39867…」逐格 hash 属**旧盘**（r2 自 S47-R5 起已换、v3 又整行换）・⛔ 拿它们判 present 帧身份＝现读一律指 json `regions`。🔴 但本尺**只在 PNG 侧成立**：边车 `process/fix_alpha_border=true`＋导入期把透明像素的 RGB 扩张（实测工程内现读：实心像素 a>0 共 101 006 枚与源图**逐字节等**、alpha 通道 md5 也等、而 a==0 但 RGB 非零的像素 1 421→115 191 枚）⇒ **引擎侧逐格全 RGBA md5 ≠ json 值**（唯一相等的是全透格 `fcd6bcb5`）；证件＝`_tools/spr99/logs/probe_hero30.txt` 的 DELTA 行＋`_mk_delta.py`。⇒ ⛔ 探针拿逐格 md5 判帧身份（只判 region 几何＋非全透；可视像素未被换＝实心 RGB 流 md5 等）。
## ⇒ `AtlasTexture` **没有 `offset`**（4.7.2 自有属性只有 `atlas`／`region`／`margin`／`filter_clip`）・
##    所以**图集侧不存在逐帧位移机制**：静帧行（⛔ 旧话「只剩 r0＝idle」自 **v3（SPR99 票2）**起作帯＝八行全逐帧、静帧行数＝**0**）就**如实静止**、由探针 S3 逐槽点名登记，
##    ⛔ 拿位移假装动画。将来若真有位移，只可能来自**图集格内烘好的像素**（拼装侧・v5 钩子），不来自代码。
##    🔴 r5（die）自 **v5 §二**（图集置换为 v3b）起改逐格 c0→c3＝真逐帧・不再属静帧行。
## ⛔ 生成位移过的像素副本・⛔ 碰 `HERO_CELL`／`_hero_placeholder_tex()`／`_hero_disp()`（回退路径要原样活着）。
const HERO_ATLAS_CELL := 128
const HERO_ATLAS_PATH := "res://resources/texture/hero128_atlas.png"
## 族×朝向 → 图集行。🔴 斜向一律借 r3（唯一带腿动的 walk 行）：借它＝3 槽有真动画，
## 按视角忠实映射到 r1/r2 会让斜向退化成静帧。代价（明写）＝3/4 视角看着像纯侧身＝素材现状。
## 🔴 v3（SPR99 票2・12-25）加两行＝`hurt`→r6／`dash`→r7（新图集把这两族做成真逐帧・各 4 格）。
const HERO_ATLAS_ROW := {
	"idle": {"_": 0},
	"walk": {"down": 1, "up": 2, "downright": 3, "right": 3, "upright": 3},
	"attack": {"_": 4},
	"die": {"_": 5},
	"hurt": {"_": 6},
	"dash": {"_": 7},
}
## 真逐帧行＝逐格取 c0..；不在表内的行各帧共用 c0（同 region＝同一张图・如实静止）。
## 🔴 v3（`2d96e35f`・SPR99 票6 判收）＝**八行全属真逐帧**（盘上依据＝json `regions` 逐格 md5・上行台账）・
##    旧两代的换档史（v5 §二 加 r5＝真 13／静 7・S47-R 件二 加 r1／r2＝真 15／静 5）到此作废：
##    idle 行 r0 的 c0..c3 在 v3 里已是四张不同图 ⇒ **0 也入表**、静帧槽归零、`_HA_STATIC_SLOTS := []`。
##    ⛔ 本表若回退成 [1..5]，idle 恒 c0＝四帧同 region＝S4 名单制（30 槽全列・写死）当场判退化红；
##    ⛔ 反过来多取一格（idle／attack／die／hurt／dash 取到 c4／c5）＝吃到 `fcd6bcb5` 全透空格＝画面空心帧。
const HERO_ATLAS_SPREAD_ROWS := [0, 1, 2, 3, 4, 5, 6, 7]
## 🔴 **图集侧专用**族×动画表（＝槽序・帧数・fps・loop・SPR99 票2 §B）：与占位页的 `HERO_FAMS`（4 族）
## 是**两套口径**・⛔ 混用＝有图集 6 族×5 朝向＝**30 槽**、无图集（回退路径）仍 4 族×20 槽（`HERO_ROWS`=20
## 的占位页只画得下四族・⛔ 扩 30 页）。数值逐条照令面写死、⛔ 从 `HERO_ATLAS_ROW` 反推（反推会让映射改动把红变绿）。
## walk 6@18＝0.3333s＝与旧 4@12 **同周期**（步声挂 `player.gd:_walk_cycle_len()` 的「帧数÷fps」・自动跟）。
const HERO_ATLAS_ANIMS := {
	"idle": {"n": 4, "fps": 3.0, "loop": true},
	"walk": {"n": 6, "fps": 18.0, "loop": true},
	"attack": {"n": 4, "fps": 12.0, "loop": false},
	"die": {"n": 4, "fps": 6.0, "loop": false},
	"hurt": {"n": 4, "fps": 12.0, "loop": false},
	"dash": {"n": 4, "fps": 16.0, "loop": false},
}


func _hero_atlas_row(fam: String, facing: String) -> int:
	var m: Dictionary = HERO_ATLAS_ROW[fam]
	return int(m.get(facing, m.get("_", 0)))


## 取图集本体。拿不到 ⇒ **返回 null 并让调用方判红**（⛔ 静默退回占位块拿绿・见探针 S2）。
func _hero_atlas_tex() -> Texture2D:
	if _cache.has("hero_atlas_tex"):
		return _cache["hero_atlas_tex"] as Texture2D
	var t: Texture2D = null
	if ResourceLoader.exists(HERO_ATLAS_PATH):
		t = load(HERO_ATLAS_PATH) as Texture2D
	if t == null:
		push_error("assets・图集取不到＝%s（hero_frames 将退回 32px 占位页・新探针须判红）" % HERO_ATLAS_PATH)
	_cache["hero_atlas_tex"] = t
	return t


## 一帧＝一张 `AtlasTexture`（**只有 `atlas`＋`region`**）・⛔ 复制像素・⛔ 拿 margin／负 region 冒充位移。
func _hero_atlas_frames(tex: Texture2D, fam: String, facing: String, n: int) -> Array:
	var row := _hero_atlas_row(fam, facing)
	var spread: bool = row in HERO_ATLAS_SPREAD_ROWS
	var out: Array = []
	for col in n:
		var c: int = col if spread else 0
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(c * HERO_ATLAS_CELL, row * HERO_ATLAS_CELL, HERO_ATLAS_CELL, HERO_ATLAS_CELL)
		out.append(a)
	return out


func _hero_dir(facing: String) -> Vector2i:
	match facing:
		"down": return Vector2i(0, 1)
		"downright": return Vector2i(1, 1)
		"right": return Vector2i(1, 0)
		"upright": return Vector2i(1, -1)
		"up": return Vector2i(0, -1)
	return Vector2i(0, 1)


## 族内逐帧位移（像素）。四族**首帧**位移互不相同 ⇒ 同朝向四族首帧「只差位移」且两两可分（C2）。
## idle 2 帧／walk 4 帧／attack 4 帧（横向突进）／die 4 帧（下坠）。
func _hero_disp(fam: int, col: int) -> Vector2i:
	match fam:
		0: return Vector2i(0, col)
		1: return Vector2i(0, -1 if col == 0 else col - 1)
		2: return Vector2i(-2 + col, 0)
		3: return Vector2i(0, 1 + col * 2)
	return Vector2i.ZERO


func _hero_cell(img: Image, ox: int, oy: int, facing: String, fam: int, col: int) -> void:
	img.fill_rect(Rect2i(ox, oy, HERO_CELL, HERO_CELL), HERO_FILL)
	img.fill_rect(Rect2i(ox, oy, HERO_CELL, 1), HERO_EDGE)
	img.fill_rect(Rect2i(ox, oy + HERO_CELL - 1, HERO_CELL, 1), HERO_EDGE)
	img.fill_rect(Rect2i(ox, oy, 1, HERO_CELL), HERO_EDGE)
	img.fill_rect(Rect2i(ox + HERO_CELL - 1, oy, 1, HERO_CELL), HERO_EDGE)
	var d := _hero_dir(facing)
	var off := _hero_disp(fam, col)
	var cx := ox + HERO_CELL / 2 + d.x * 4 + off.x - 3
	var cy := oy + HERO_CELL / 2 + d.y * 4 + off.y - 3
	var rows: Array = _HERO_MARK[facing]
	for my in 7:
		var line: String = rows[my]
		for mx in 7:
			if line[mx] == "#":
				img.set_pixel(cx + mx, cy + my, HERO_EDGE)


func _hero_placeholder_tex(force := false) -> ImageTexture:
	if not force and _cache.has("hero_ph_tex"):
		return _cache["hero_ph_tex"]
	var img := Image.create(HERO_CELL * HERO_COLS, HERO_CELL * HERO_ROWS, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	for fi in HERO_FACINGS.size():
		for mi in HERO_FAMS.size():
			var row: int = fi * HERO_FAMS.size() + mi
			var cols: int = 2 if HERO_FAMS[mi] == "idle" else HERO_COLS
			for col in cols:
				_hero_cell(img, col * HERO_CELL, row * HERO_CELL, HERO_FACINGS[fi], mi, col)
	var t := ImageTexture.create_from_image(img)
	if not force:
		_cache["hero_ph_tex"] = t
	return t


## `_stage` 占位期不参与取图（借命三阶段机制照旧跑，只是三档同图），故三档返回同一个对象：
## `player.gd:507` 的 `sprite.sprite_frames == next_frames` 等值早退因此成立，切阶段不会重刷动画。
func hero_frames(_stage := "youth") -> SpriteFrames:
	if _cache.has("hero_ph"):
		return _cache["hero_ph"]
	var atlas: Texture2D = _hero_atlas_tex()
	var use_atlas: bool = atlas != null
	var tex: Texture2D = atlas if use_atlas else _hero_placeholder_tex()
	var f := SpriteFrames.new()
	f.remove_animation("default")
	# 🔴 两套口径（SPR99 票2）＝有图集时走 `HERO_ATLAS_ANIMS`（6 族×5 朝向＝**30 槽**）・
	#   无图集时逐字照旧走 `HERO_FAMS`（4 族×5 朝向＝20 槽・回退路径只保证不崩）。
	#   行号 `fi * HERO_FAMS.size() + mi` 属**占位页**几何（图集侧的格由 `_hero_atlas_frames` 按行表定）・
	#   ⛔ 改成 `fams.size()`＝回退页 20 行会被 6 族撑歪。
	var fams: Array = HERO_ATLAS_ANIMS.keys() if use_atlas else HERO_FAMS
	for fi in HERO_FACINGS.size():
		for mi in fams.size():
			var fam: String = fams[mi]
			var row: int = fi * HERO_FAMS.size() + mi
			var cols: int = HERO_COLS
			var fps := 3.0
			var looped := true
			if use_atlas:
				var spec: Dictionary = HERO_ATLAS_ANIMS[fam]
				cols = int(spec["n"])
				fps = float(spec["fps"])
				looped = bool(spec["loop"])
			else:
				cols = 2 if fam == "idle" else HERO_COLS
				if fam == "walk":
					fps = 12.0
				elif fam == "attack":
					fps = 12.0
					looped = false
				elif fam == "die":
					fps = 6.0
					looped = false
			var rects: Array = []
			if use_atlas:
				rects = _hero_atlas_frames(tex, fam, HERO_FACINGS[fi], cols)
			else:
				for col in cols:
					rects.append(Rect2(col * HERO_CELL, row * HERO_CELL, HERO_CELL, HERO_CELL))
			_add_anim(f, tex, "%s_%s" % [fam, HERO_FACINGS[fi]], rects, fps, looped)
	if use_atlas:
		_cache["hero_ph"] = f
	return f


## 游魂聚合体变体动画（walk 3 帧 + 共用死亡帧）
func slug_frames(row: int) -> SpriteFrames:
	var key := "slug_%d" % row
	if _cache.has(key):
		return _cache[key]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	_add_anim(f, T_SLUG, "walk", [slug_rect(0, row), slug_rect(1, row), slug_rect(2, row)], 8.0, true)
	_add_anim(f, T_SLUG, "die", [slug_rect(0, S_ROW_GIB), slug_rect(1, S_ROW_GIB), slug_rect(2, S_ROW_GIB)], 10.0, false)
	_cache[key] = f
	return f


## 第二轮新敌人图集：3 帧行走 + 共用死亡帧（第 6 行）
func enemy2_frames(row: int) -> SpriteFrames:
	var key := "enemy2_%d" % row
	if _cache.has(key):
		return _cache[key]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	_add_anim(f, T_ENEMY2, "walk", [
		Rect2(0, row * 32, 32, 32), Rect2(32, row * 32, 32, 32), Rect2(64, row * 32, 32, 32)], 9.0, true)
	_add_anim(f, T_ENEMY2, "die", [
		Rect2(0, 5 * 32, 32, 32), Rect2(32, 5 * 32, 32, 32), Rect2(64, 5 * 32, 32, 32)], 10.0, false)
	_cache[key] = f
	return f


## 扩展图标：优先 generated/icon_*.png，其次原图集
func xicon(key: String) -> Texture2D:
	var t: Texture2D = g("icon_" + key)
	if t:
		return t
	if ICON_RECTS.has(key):
		push_warning("[S47-XICON-FALLBACK] key=%s 落回旧图集（generated/icon_%s.png 缺失）" % [key, key])
		return icon(key)
	push_warning("[assets] 图标缺失：%s" % key)
	return white_tex


## 爆炸：spark（枪口/命中）与 blast（炸弹）
func boom_frames() -> SpriteFrames:
	if _cache.has("boom"):
		return _cache["boom"]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	_add_anim(f, T_BOOM, "spark", [Rect2(0, 0, BOOM_FRAME, BOOM_FRAME), Rect2(BOOM_FRAME, 0, BOOM_FRAME, BOOM_FRAME)], 20.0, false)
	_add_anim(f, T_BOOM, "blast", [
		Rect2(BOOM_FRAME * 2, 0, BOOM_FRAME, BOOM_FRAME),
		Rect2(BOOM_FRAME * 3, 0, BOOM_FRAME, BOOM_FRAME),
		Rect2(BOOM_FRAME * 4, 0, BOOM_FRAME, BOOM_FRAME),
	], 14.0, false)
	_cache["boom"] = f
	return f


func turret_frames() -> SpriteFrames:
	if _cache.has("turret"):
		return _cache["turret"]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	# §裁定-5：世界里的悬铃＝虚化铃 B（12x30 整张・⛔ 切旧立牌帧区・α 走 turret.gd 的 modulate）。
	# 旧 `浮游炮.png` 仍供升级面板图标（upgrade_panel.gd:230）与弹幕贴图（bullet.gd:75）用・⛔ 动其帧区常量。
	_add_anim(f, T_BELL_GHOST, "hover", [T_BELL_GHOST], 5.0, true)
	_cache["turret"] = f
	return f


func crate_tex(frame: int) -> AtlasTexture:
	return at(T_DYN, DYN_CRATE[clampi(frame, 0, 1)])


func alarm_frames() -> SpriteFrames:
	if _cache.has("alarm"):
		return _cache["alarm"]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	_add_anim(f, T_DYN, "blink", [DYN_ALARM[0], DYN_ALARM[1]], 2.0, true)
	_cache["alarm"] = f
	return f


func screen_frames() -> SpriteFrames:
	if _cache.has("screen"):
		return _cache["screen"]
	var f := SpriteFrames.new()
	f.remove_animation("default")
	_add_anim(f, T_DYN, "flicker", [DYN_SCREEN[0], DYN_SCREEN[1]], 3.0, true)
	_cache["screen"] = f
	return f


func _add_anim(f: SpriteFrames, tex: Texture2D, anim: String, rects: Array, fps: float, looped: bool) -> void:
	f.add_animation(anim)
	f.set_animation_speed(anim, fps)
	f.set_animation_loop(anim, looped)
	for r in rects:
		f.add_frame(anim, r if r is Texture2D else at(tex, r))


## 动作总表：注册、重绑定、持久化的唯一数据源。
## name=设置页显示名；keys=默认物理键；mouse=默认鼠标键；kb/mb=允许键盘/鼠标重绑
const ACTION_DEFS := {
	"move_up": {"name": "上移", "keys": [KEY_W, KEY_UP], "mouse": [], "kb": true, "mb": false},
	"move_down": {"name": "下移", "keys": [KEY_S, KEY_DOWN], "mouse": [], "kb": true, "mb": false},
	"move_left": {"name": "左移", "keys": [KEY_A, KEY_LEFT], "mouse": [], "kb": true, "mb": false},
	"move_right": {"name": "右移", "keys": [KEY_D, KEY_RIGHT], "mouse": [], "kb": true, "mb": false},
	"shoot": {"name": "射击", "keys": [], "mouse": [MOUSE_BUTTON_LEFT], "kb": true, "mb": true},
	"bomb": {"name": "雷火", "keys": [], "mouse": [MOUSE_BUTTON_RIGHT], "kb": true, "mb": true},
	"skill": {"name": "技能·过载", "keys": [KEY_SPACE], "mouse": [], "kb": true, "mb": true},
	"swap": {"name": "切换武器", "keys": [KEY_Q], "mouse": [], "kb": true, "mb": true},
	"reload": {"name": "整备", "keys": [KEY_R], "mouse": [], "kb": true, "mb": true},
	"buy": {"name": "商店购买", "keys": [KEY_E], "mouse": [], "kb": true, "mb": true},
	"card_1": {"name": "升级卡 1", "keys": [KEY_1], "mouse": [], "kb": true, "mb": true},
	"card_2": {"name": "升级卡 2", "keys": [KEY_2], "mouse": [], "kb": true, "mb": true},
	"card_3": {"name": "升级卡 3", "keys": [KEY_3], "mouse": [], "kb": true, "mb": true},
	"pause": {"name": "暂停", "keys": [KEY_ESCAPE], "mouse": [], "kb": true, "mb": false},
	# F2 主动遗物（默认 F/Z/X/C，均可在设置页重绑；坑 5 护栏已核：F/Z/X/C 无占用）
	"relic_shield": {"name": "遗物·环盾", "keys": [KEY_F], "mouse": [], "kb": true, "mb": true},
	"relic_dash": {"name": "遗物·冲刺", "keys": [KEY_Z], "mouse": [], "kb": true, "mb": false},
	"relic_volley": {"name": "遗物·齐射", "keys": [KEY_X], "mouse": [], "kb": true, "mb": true},
	"relic_toxic": {"name": "遗物·毒云", "keys": [KEY_C], "mouse": [], "kb": true, "mb": false},
	# R99a §H：ACTION_DEFS 第 19 枚＝重击（默认 Shift・mb=false 防与 bomb 右键抢输入・设置页与持久化按单源自适应）。
	"melee_heavy": {"name": "重击", "keys": [KEY_SHIFT], "mouse": [], "kb": true, "mb": false},
}


func _register_inputs() -> void:
	for action in ACTION_DEFS:
		var def: Dictionary = ACTION_DEFS[action]
		_key(action, def["keys"])
		_mouse(action, def["mouse"])


func _key(action: String, keys: Array) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	for k in keys:
		var ev := InputEventKey.new()
		ev.physical_keycode = k
		InputMap.action_add_event(action, ev)


func _mouse(action: String, btns: Array) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	for b in btns:
		var ev := InputEventMouseButton.new()
		ev.button_index = b
		InputMap.action_add_event(action, ev)


# ---------------- 按键重绑定 ----------------

## 事件序列化码："k:87"（物理键码）/ "m:1"（鼠标键索引）
func event_code(ev: InputEvent) -> String:
	if ev is InputEventKey:
		return "k:%d" % ev.physical_keycode
	if ev is InputEventMouseButton:
		return "m:%d" % ev.button_index
	return ""


func event_from_code(code: String) -> InputEvent:
	var parts := code.split(":")
	if parts.size() != 2:
		return null
	if parts[0] == "k":
		var kev := InputEventKey.new()
		kev.physical_keycode = int(parts[1]) as Key
		return kev
	if parts[0] == "m":
		var mev := InputEventMouseButton.new()
		mev.button_index = int(parts[1]) as MouseButton
		return mev
	return null


func event_label(ev: InputEvent) -> String:
	if ev is InputEventKey:
		match ev.physical_keycode:
			KEY_SPACE: return "空格"
			KEY_UP: return "↑"
			KEY_DOWN: return "↓"
			KEY_LEFT: return "←"
			KEY_RIGHT: return "→"
			KEY_ESCAPE: return "Esc"
			KEY_ENTER, KEY_KP_ENTER: return "回车"
			KEY_TAB: return "Tab"
			KEY_SHIFT: return "Shift"
			KEY_CTRL: return "Ctrl"
			KEY_ALT: return "Alt"
			_:
				var s := OS.get_keycode_string(ev.physical_keycode)
				return s if s != "" else "键%d" % ev.physical_keycode
	if ev is InputEventMouseButton:
		match ev.button_index:
			MOUSE_BUTTON_LEFT: return "鼠标左键"
			MOUSE_BUTTON_RIGHT: return "鼠标右键"
			MOUSE_BUTTON_MIDDLE: return "鼠标中键"
			_: return "鼠标%d" % ev.button_index
	return "???"


## 当前动作的显示标签（多个事件用 / 连接）
func action_label(action: String) -> String:
	var parts := []
	for ev in InputMap.action_get_events(action):
		var l := event_label(ev)
		if l != "???" and not parts.has(l):
			parts.append(l)
	if parts.is_empty():
		return "未设置"
	return "/".join(parts)


## 某个事件码当前被哪个动作占用（不含 except_action）；返回动作名或 ""
func code_owner(code: String, except_action := "") -> String:
	for action in ACTION_DEFS:
		if action == except_action:
			continue
		for ev in InputMap.action_get_events(action):
			if event_code(ev) == code:
				return action
	return ""


## 重绑定：把 action 的全部事件替换为 ev。
## 返回 "" 成功；返回占用动作的显示名 = 冲突被拒；"键盘禁用"/"鼠标禁用" = 该动作不允许此输入类型。
func rebind_action(action: String, ev: InputEvent) -> String:
	var def: Dictionary = ACTION_DEFS.get(action, {})
	if ev is InputEventKey and not def.get("kb", true):
		return "此动作不接受键盘"
	if ev is InputEventMouseButton and not def.get("mb", true):
		return "此动作不接受鼠标"
	var code := event_code(ev)
	if code == "":
		return "无效事件"
	var owner := code_owner(code, action)
	if owner != "":
		return ACTION_DEFS[owner]["name"]
	InputMap.action_erase_events(action)
	InputMap.action_add_event(action, ev)
	return ""


## 恢复全部默认绑定
func reset_bindings() -> void:
	for action in ACTION_DEFS:
		var def: Dictionary = ACTION_DEFS[action]
		InputMap.action_erase_events(action)
		_key(action, def["keys"])
		_mouse(action, def["mouse"])


## 持久化：动作 → 第一个事件的码
func bindings_codes() -> Dictionary:
	var out := {}
	for action in ACTION_DEFS:
		var evs := InputMap.action_get_events(action)
		if evs.size() > 0:
			out[action] = event_code(evs[0])
	return out


## 从存档恢复（未知动作/坏码静默跳过，保留默认）
func apply_bindings(dict: Dictionary) -> void:
	for action in dict:
		if not ACTION_DEFS.has(action):
			continue
		var ev := event_from_code(str(dict[action]))
		if ev:
			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, ev)
