extends CanvasLayer
## 升级池（流派标签 / 套装数据）
const Upgrades := preload("res://scripts/upgrades.gd")
const Meta := preload("res://scripts/meta.gd")
## HUD：状态面板、波次横幅、Boss 血条、连杀、暂停/结算覆盖层。
## process_mode = ALWAYS：暂停与死亡时仍接收输入（Esc / R）。

# 左上列：x 原点与块间距（间距≥痕阶上飘量 8px，乙阶浮起来也⛔ 碰到上一行）
const LEFT_COL_X := 12.0
const LEFT_COL_GAP := 12.0
## 状态图标一律走 Assets.xicon(key)（坑 7）；新增状态只追加这里，禁止直接查表
const STATUS_DEFS := [
	{"key": "guard", "name": "护盾"},
	{"key": "chain", "name": "连锁"},
	{"key": "venom", "name": "淬毒"},
]

## S69 票3・Boss 立绘三键（实施单 §三）：键＝Data.CODEX_BOSS_NAMES 的全部键（=BOSS_PHASE_GRAMMARS 同三键），
## 取数口＝game_main._codex_boss_at_floor（只返回这三键或空串）⇒「三枚各 1 命中、无第四支」在 p3_static.py 静态可证。
## ⛔ 手抄假键、⛔ 用 display 名当键（那是 Data.CODEX_BOSS_NAMES 的**值**侧）。
const BOSS_PORTRAIT_BY_ID := {
	"prism_warden": "res://resources/texture/bg/boss_portrait_prism.png",
	"pyrothalassian": "res://resources/texture/bg/boss_portrait_pyro.png",
	"third_boss": "res://resources/texture/bg/boss_portrait_third.png",
}
## alpha 上限 0.5＝令面 §三（照 title_main 先例）・矩形恰 2:3 ⇒ COVERED 零裁切。
const BOSS_PORTRAIT_ALPHA := 0.5
const BOSS_PORTRAIT_RECT := Rect2(-174.0, 215.0, 160.0, 240.0)

var _hp_bar: ProgressBar
var _hp_label: Label
var _xp_bar: ProgressBar
var _mana_bar: ProgressBar      # SPR44 V-01
var _mana_label: Label          # SPR44 V-01
var _ammo_label: Label        # HUD B：弹药行「弹药 · 可开火 N 次 · 炸弹 N」（§F 真值）
var _calamity_label: Label    # HUD B：本层灾祸名与效果（文本单源 game_main._calamity_name）
var _diamond_label: Label
var _score_label: Label
var _time_label: Label
var _kills_label: Label
var _wave_label: Label
var _banner: Label
var _banner_tw: Tween
var _combo: Label
var _boss_box: VBoxContainer
var _boss_bar: ProgressBar
## SPR55：Boss 血条可读面（名／相位／66・33 刻线）。节点名供探针按名取（V13／V14）。
var _boss_name_label: Label
var _boss_phase_label: Label
var _boss_tick66: ColorRect
var _boss_tick33: ColorRect
## S69 票3・Boss 立绘＝纯显影层（⛔ 参与血条／相位语义・⛔ 吃输入）
var _boss_portrait: TextureRect
var _boss_portrait_tex := {}
var _gameover_box: VBoxContainer
var _gameover_holder: Control
var _pause_holder: Control
var _stats_label: Label
var _crystal_label: Label
var _balance_label: Label
var _unlock_label: Label
var _crystal_tw: Tween
var _pause_box: VBoxContainer
var _game_over := false
var _paused := false

# 肉鸽扩展
var _minimap: Control
var _slot_icons: Array[TextureRect] = []
var _slot_panels: Array[PanelContainer] = []
var _skill_bar: ProgressBar
var _skill_label: Label
var _toast: Label
var _toast_tw: Tween
var _hint_label: Label
var _suffix_label: Label   # F2/A 反应词缀行（附着后显示）
var _tag_sig := ""   # 流派计数签名：apply 调用点分散，_process 里变化检测统一刷新
var _status_panel: PanelContainer
var _incense_label: Label
var _trace_label: Label
var _trace_tw: Tween
var _p_trace_sig := -1
var _status_boxes: Array[HBoxContainer] = []
var _status_labels: Array[Label] = []
var _modifier_label: Label
var _modifier_icon: TextureRect
var _resonance_label: Label
var _tag_labels := {}
var _theme_label: Label
var _floor_sign_label: Label   # Sprint 16 C：层签（主题+灾祸常驻只读标签）
var _floor_sign_sub_label: Label   # Sprint 18 B：层签第二行（形势+主题手记；sub 空则隐藏）
var _abyss_tier_label: Label   # Sprint 21 C：深渊档指示（常驻只读，不用 banner）
var _minimap_panel: PanelContainer
var _meta_panel: PanelContainer
var _hp_panel: VBoxContainer    # 左上第一块（生命／灵光两条短条＋弹药行），进顺排链
# HUD B：构筑详情整块改由**现有 Esc 暂停页**渲染（作者 12-11 点单，⛔ 新增入口）。
# 节点仍由 HUD 建、HUD 持有——`Game.main.hud._xxx` 这些探针读数口一个不动，只是父节点在
# 「HUD 隐形抽屉」与「菜单 `_center`」之间成对搬；文本拼装单源仍在下面这些 writer 里。
var _build_holder: Control      # 未挂到暂停页时的落脚处（常驻 visible=false）
var _build_scroll: ScrollContainer
var _build_box: VBoxContainer
var _equip_label: Label         # 装备详目（法器／副手）
var _relic_label: Label         # 已持遗物名
var _trace_lift := 0.0          # 乙阶「散成烟」上飘量（旧实现直接 tween position:y，与顺排互斥）
var _compact := false


## Sprint 13 E：HUD 字号档（设置页 ui_font：0=小 0.85 / 1=标准 1.0 / 2=大 1.2）。
## HUD 每局构建时读取一次（菜单改档 → 下局生效）；全部字号经 _fs 折算，最小 9px 兜底
var _font_scale := 1.0


func _fs(n: int) -> int:
	return maxi(9, int(round(n * _font_scale)))


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 10
	_font_scale = [0.85, 1.0, 1.2][clampi(int(Game.settings.get("ui_font", 1)), 0, 2)]
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = Assets.theme()
	add_child(root)

	# ---- 左上（HUD B・作者 12-11 点单）：只留两条短条＋数值 + 弹药行 ----
	# ⛔ 44×44 头像、⛔ `_style_panel` 大底板：作者点名撤掉，块体直接坐在画面上；
	# 没了底板衬底，数值行改加描边（`outline_*`）保证在亮地形上仍读得清。
	_hp_panel = VBoxContainer.new()
	_hp_panel.add_theme_constant_override("separation", 2)
	_hp_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_hp_panel)

	_hp_bar = ProgressBar.new()
	_hp_bar.custom_minimum_size = Vector2(96, 12)
	_hp_bar.show_percentage = false
	_hp_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_style_bar(_hp_bar, Color("6ab04c"))
	_hp_panel.add_child(_hp_bar)
	_hp_label = _left_value_label(_hp_panel, 12)
	# SPR44 V-01：灵光条（表里字段名仍是 `mana`，文案按裁-112 叫「灵光」）。
	# ⚠️ 走 `_process` 轮询（同 `_skill_bar` 的既有套路），⛔ 不挂 `Game.player_hp_changed`
	# 那类信号——实测该信号在全仓**只有声明与连接、无人 emit**，挂上去是死线。
	# 🔴 B-03 边界态：灵光为 0 时显示空条，⛔ 隐藏（game_main.gd:9998 咬 `_mana_bar.visible`）。
	_mana_bar = ProgressBar.new()
	_mana_bar.custom_minimum_size = Vector2(96, 8)
	_mana_bar.show_percentage = false
	_mana_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_style_bar(_mana_bar, Color("3b7dd8"))
	_hp_panel.add_child(_mana_bar)
	_mana_label = _left_value_label(_hp_panel, 12)
	_ammo_label = _left_value_label(_hp_panel, 12)

	# 资源读数（残响结晶／得分）与修为条属构筑详情，见 `_build_detail_ui`——左上不占位。
	_xp_bar = ProgressBar.new()
	_xp_bar.custom_minimum_size = Vector2(210, 6)
	_xp_bar.show_percentage = false
	_xp_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_style_bar(_xp_bar, Color("4c9db0"))
	_diamond_label = Label.new()
	_diamond_label.add_theme_font_size_override("font_size", _fs(13))
	_score_label = Label.new()
	_score_label.add_theme_font_size_override("font_size", _fs(13))
	_calamity_label = _left_value_label(root, 12)
	_calamity_label.visible = false   # 无灾祸不占位（`set_calamity` 里随文本切）

	# ---- 右上：时间/击杀/波次 ----
	var tr := VBoxContainer.new()
	tr.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	tr.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	tr.offset_right = -14.0
	tr.offset_top = 10.0
	tr.offset_left = -190.0
	tr.add_theme_constant_override("separation", 2)
	root.add_child(tr)
	_time_label = _right_label(tr, 20)
	_kills_label = _right_label(tr, 14)
	_wave_label = _right_label(tr, 14)

	# ---- 顶部中央：横幅 + Boss 条 ----
	_banner = Label.new()
	_banner.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_banner.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_banner.offset_top = 64.0
	_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_banner.add_theme_font_size_override("font_size", _fs(30))
	_banner.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_banner.add_theme_constant_override("outline_size", 8)
	_banner.modulate.a = 0.0
	root.add_child(_banner)

	_boss_box = VBoxContainer.new()
	_boss_box.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_boss_box.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_boss_box.offset_top = 14.0
	_boss_box.offset_left = -170.0
	_boss_box.offset_right = 170.0
	_boss_box.visible = false
	root.add_child(_boss_box)
	_boss_name_label = Label.new()
	_boss_name_label.name = "BossNameLabel"
	_boss_name_label.text = ""   # SPR105 票1 A：建盒不带恒名初值（隐→显时由 _current_boss_display_name 取真名）
	_boss_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_boss_name_label.add_theme_font_size_override("font_size", _fs(13))
	_boss_box.add_child(_boss_name_label)
	_boss_bar = ProgressBar.new()
	_boss_bar.custom_minimum_size = Vector2(0, 10)
	_boss_bar.show_percentage = false
	_style_bar(_boss_bar, Color("d64541"))
	_boss_box.add_child(_boss_bar)
	# SPR55・V14：两道刻线挂在**血条内部**（ProgressBar 非容器 ⇒ 子节点位置不被容器重排），
	# 像素位由 `_layout_boss_ticks()` 按 `_boss_bar.size.x` 算 ⇒ 随宽度变化同步。
	_boss_tick66 = _make_boss_tick("BossTick66", Color(1.0, 0.93, 0.6))
	_boss_tick33 = _make_boss_tick("BossTick33", Color(1.0, 0.7, 0.42))
	_boss_bar.add_child(_boss_tick66)
	_boss_bar.add_child(_boss_tick33)
	_boss_bar.resized.connect(_layout_boss_ticks)
	_layout_boss_ticks()
	# SPR55・V12：相位标签（血条下），文本由 `boss_phase_changed` 维护
	_boss_phase_label = Label.new()
	_boss_phase_label.name = "BossPhaseLabel"
	_boss_phase_label.text = ""
	_boss_phase_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_boss_phase_label.add_theme_font_size_override("font_size", _fs(11))
	_boss_phase_label.add_theme_color_override("font_color", Color(0.86, 0.82, 0.92))
	_boss_phase_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_boss_phase_label.add_theme_constant_override("outline_size", 4)
	_boss_box.add_child(_boss_phase_label)

	# ---- S69 票3・Boss 立绘（右侧・血条之下）----
	# 落点账（逻辑画布 960×540・⛔ 靠记忆记账：k4 趟 p3_shot.gd 的 INV/OCC 全表现读所得）：
	#   立绘 x 786..946 / y 215..455；⊥ `_boss_box`（CENTER_TOP・x 310..650・y 14 起）⇒ ⛔ 遮 Boss 血条；
	#   ⊥ map_panel 块（@PanelContainer@43・x 800..946・y 92..204）⇒ ⛔ 压小地图（留 11px）；
	#   ⊥ `_combo`（@Label@41・x 843..924・y 470..500）⇒ ⛔ 压连杀（留 15px）。
	#   ⚠ 本行原写「_combo y 200..≈232」＝凭空记账（k2 实测 y470..500 ⇒ 立绘压了连杀 20px）⇒ 照实改并挪落点。
	#   玩家恒在画面中央（x≈480）⇒ ⛔ 遮玩家。再 move_child 到 0 ＝压在全部 HUD 件之下。
	_boss_portrait = TextureRect.new()
	_boss_portrait.name = "BossPortrait"
	_boss_portrait.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_boss_portrait.offset_left = BOSS_PORTRAIT_RECT.position.x
	_boss_portrait.offset_top = BOSS_PORTRAIT_RECT.position.y
	_boss_portrait.offset_right = BOSS_PORTRAIT_RECT.end.x
	_boss_portrait.offset_bottom = BOSS_PORTRAIT_RECT.end.y
	_boss_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_boss_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_boss_portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_boss_portrait.modulate = Color(1, 1, 1, BOSS_PORTRAIT_ALPHA)
	_boss_portrait.visible = false
	root.add_child(_boss_portrait)
	root.move_child(_boss_portrait, 0)

	# ---- 连杀 ----
	_combo = Label.new()
	_combo.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	_combo.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_combo.offset_right = -36.0
	_combo.offset_top = 200.0
	_combo.add_theme_font_size_override("font_size", _fs(22))
	_combo.add_theme_color_override("font_color", Color(1.0, 0.7, 0.3))
	_combo.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_combo.add_theme_constant_override("outline_size", 6)
	_combo.modulate.a = 0.0
	root.add_child(_combo)

	# ---- 底部提示（按键重绑自适应：文本从当前 InputMap 动态生成）----
	_hint_label = Label.new()
	_hint_label.text = _build_hint_text()
	_hint_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_hint_label.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_hint_label.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_hint_label.offset_bottom = -12.0
	_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint_label.add_theme_font_size_override("font_size", _fs(14))
	_hint_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_hint_label.add_theme_constant_override("outline_size", 5)
	root.add_child(_hint_label)
	var hint_tw := _hint_label.create_tween()
	hint_tw.tween_interval(9.0)
	hint_tw.tween_property(_hint_label, "modulate:a", 0.0, 1.2)
	Game.bindings_changed.connect(func() -> void: _hint_label.text = _build_hint_text())

	# 全部 HUD（小地图/技能条/武器槽/toast/状态条）先于覆盖层挂到 root：
	# 结算/暂停遮罩绘制在其上，不会穿透露出
	_build_dungeon_ui(root)
	_build_status_ui(root)
	_build_meta_ui(root)
	_build_trace_ui(root)
	# HUD B：构筑详情（装备详目／共鸣与流派进度／香·册·见地／层签…）从左上撤下，
	# 整块交给**现有 Esc 暂停页**渲染。必须在上面四个 builder 之后跑——它搬的是它们建的节点。
	_build_detail_ui(root)

	# ---- 覆盖层：结算 / 暂停 ----
	var go := _overlay(root, "你倒下了", Color(0.9, 0.25, 0.2))
	_gameover_holder = go["holder"]
	_gameover_box = go["box"]
	_stats_label = Label.new()
	_stats_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_stats_label.add_theme_font_size_override("font_size", _fs(18))
	_gameover_box.add_child(_stats_label)
	# G9 结算 5 行：结晶行是唯一高亮，累计 / 解锁物行灰色
	_crystal_label = Label.new()
	_crystal_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_crystal_label.add_theme_font_size_override("font_size", _fs(20))
	_crystal_label.add_theme_color_override("font_color", Color(1.0, 0.82, 0.42))
	_gameover_box.add_child(_crystal_label)
	_balance_label = Label.new()
	_balance_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_balance_label.add_theme_font_size_override("font_size", _fs(16))
	_balance_label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))
	_gameover_box.add_child(_balance_label)
	_unlock_label = Label.new()
	_unlock_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_unlock_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_unlock_label.custom_minimum_size = Vector2(420, 0)
	_unlock_label.add_theme_font_size_override("font_size", _fs(16))
	_unlock_label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))
	_gameover_box.add_child(_unlock_label)
	var retry := Label.new()
	retry.text = "按 R 重新开始"
	retry.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	retry.add_theme_font_size_override("font_size", _fs(16))
	_gameover_box.add_child(retry)
	var blink := retry.create_tween()
	blink.set_loops()
	blink.tween_property(retry, "modulate:a", 0.25, 0.55)
	blink.tween_property(retry, "modulate:a", 1.0, 0.55)
	# 结算屏出口：回主菜单（局外解锁页在主菜单里）
	var to_menu := Button.new()
	to_menu.text = "返回主菜单"
	to_menu.custom_minimum_size = Vector2(160, 36)
	to_menu.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	to_menu.add_theme_font_size_override("font_size", _fs(16))
	to_menu.pressed.connect(func() -> void:
		if Game.main != null and is_instance_valid(Game.main):
			Game.main.to_main_menu())
	_gameover_box.add_child(to_menu)

	# S71 票1B：结算屏背景层（进仓件＝resources/texture/bg/result_bg.png・⛔ 动 _overlay 本体＝暂停页同件共用・视觉不变）。
	# 形制照 S70 PageArt：FULL_RECT＋EXPAND_IGNORE_SIZE＋COVERED＋mouse_filter=IGNORE・alpha 0.5；
	# 落点＝_overlay 遮罩（0.62）之上、内容 cc 之下＝move_child 到序 1（holder 构造序在册＝[shade, cc]）；
	# 缺件守卫＝load 不到整块不建＋一条 WARNING・结算屏照旧・⛔ ERROR・⛔ 新成员变量。
	var rs_tex = load("res://resources/texture/bg/result_bg.png")
	if rs_tex != null:
		var rbg := TextureRect.new()
		rbg.name = "ResultArt"
		rbg.texture = rs_tex
		rbg.set_anchors_preset(Control.PRESET_FULL_RECT)
		rbg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		rbg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		rbg.modulate = Color(1, 1, 1, 0.5)
		rbg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_gameover_holder.add_child(rbg)
		_gameover_holder.move_child(rbg, 1)
	else:
		push_warning("hud: 结算背景图读不到＝背景层跳过・结算屏照旧（res://resources/texture/bg/result_bg.png）")

	var ps := _overlay(root, "已暂停", Color(0.9, 0.8, 0.5))
	_pause_holder = ps["holder"]
	_pause_box = ps["box"]
	var p2 := Label.new()
	p2.text = "Esc 继续"
	p2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p2.add_theme_font_size_override("font_size", _fs(16))
	_pause_box.add_child(p2)

	# ---- 信号 ----
	Game.player_hp_changed.connect(func(hp: int, max_hp: int) -> void:
		_hp_bar.max_value = max_hp
		_hp_bar.value = hp
		_hp_label.text = "生命 %d/%d" % [hp, max_hp])
	# 🔴 HUD B：`Game.bombs_changed`（game_state.gd:5）全仓零 emit＝死信号，作者令**保持死着**、
	# ⛔ 为它新加发射点。炸弹数改由 `_refresh_ammo` 走 `_process` 直读 `player.bombs`（§F）。
	Game.score_changed.connect(func(_s: int) -> void: _refresh_counters())
	Game.combo_pop.connect(_on_combo_pop)
	Game.xp_changed.connect(func(xp: int, need: int, _lv: int) -> void:
		_xp_bar.max_value = need
		_xp_bar.value = xp)
	Game.wave_changed.connect(func(_n: int, _kind: String) -> void:
		# 层数标签由 set_room_info 维护，这里只刷新计数，避免清房后被"第 N 波"覆盖
		_refresh_counters())
	Game.boss_hp_changed.connect(func(hp: float, max_hp: float) -> void:
		# SPR55・V13：血条盒由隐→显＝新 Boss 入场 ⇒ 名复位（SPR105 票1 A：按当前有效 Boss 实体取真名；无实体回落 _actual_boss_name），防上一场 Boss 名残留
		if not _boss_box.visible and hp > 0.0:
			_boss_name_label.text = _current_boss_display_name()
			_boss_phase_label.text = ""
		_boss_box.visible = hp > 0.0
		_boss_bar.max_value = max_hp
		_boss_bar.value = hp)
	# SPR55・V12/V15：相位播报（每场恰 3 次：k=0 入场当场／k=1・2 在 `_enter_phase` 当场）
	Game.boss_phase_changed.connect(func(boss_name: String, phase_k: int, phase_name: String) -> void:
		_boss_name_label.text = boss_name
		_boss_phase_label.text = "第%s相・%s" % [_boss_phase_cn(phase_k), phase_name]
		if phase_k >= 1:
			banner("%s ・ %s相「%s」" % [boss_name, _boss_phase_cn(phase_k), phase_name]))
	# S69 票3・显影走**另挂加法支**（⛔ 动上面两枚在册 handler 的一个字・SPR55 V12/V13/V15 语义原样）：
	# `boss_phase_changed` 全仓只由 boss.gd:162（入场 k=0）／:694（进相）发 ⇒ k==0 恰＝三只主题 Boss 开战当场；
	# ⛔ 拿 `boss_hp_changed` 当触发——无面神官（faceless.gd:32/122/144）与蛞蝓（slug.gd:398/1253）也在发它。
	Game.boss_phase_changed.connect(func(_bn: String, phase_k: int, _pn: String) -> void:
		if phase_k == 0:
			_show_boss_portrait())
	Game.boss_hp_changed.connect(func(hp: float, _mhp: float) -> void:
		if hp <= 0.0:
			_boss_portrait.visible = false)
	_hp_label.text = "生命 3/3"
	_hp_bar.max_value = 3
	_hp_bar.value = 3
	_xp_bar.max_value = 5
	_xp_bar.value = 0
	_ammo_label.text = ""
	_calamity_label.text = ""
	_diamond_label.text = "0"
	_score_label.text = "得分 0"
	_time_label.text = "00:00"
	_kills_label.text = "击杀 0"
	_wave_label.text = "第 1 层"

	# ---- 扩展信号 ----
	Game.diamonds_changed.connect(func(n: int) -> void:
		_diamond_label.text = str(n))
	Game.toast.connect(func(text: String) -> void: flash_toast(text))
	Game.main.player.weapon_changed.connect(_on_weapon_changed)
	_on_weapon_changed(Game.main.player.weapon_slots, Game.main.player.slot)


func _build_dungeon_ui(root: Control) -> void:
	# ---- 小地图（右上，时间块下方）----
	var map_panel := PanelContainer.new()
	_minimap_panel = map_panel
	map_panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	map_panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	map_panel.offset_right = -14.0
	map_panel.offset_top = 92.0
	_style_panel(map_panel)
	root.add_child(map_panel)
	_minimap = Control.new()
	_minimap.custom_minimum_size = Vector2(130, 96)
	_minimap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	map_panel.add_child(_minimap)

	# ---- 技能冷却 + 武器槽（左下）----
	var bl := VBoxContainer.new()
	bl.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	bl.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bl.offset_left = 12.0
	bl.offset_bottom = -44.0
	bl.add_theme_constant_override("separation", 5)
	root.add_child(bl)

	var skill_row := HBoxContainer.new()
	skill_row.add_theme_constant_override("separation", 6)
	bl.add_child(skill_row)
	_skill_label = Label.new()
	_skill_label.text = "空格·过载"
	_skill_label.add_theme_font_size_override("font_size", _fs(12))
	_skill_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_skill_label.add_theme_constant_override("outline_size", 4)
	skill_row.add_child(_skill_label)
	_skill_bar = ProgressBar.new()
	_skill_bar.custom_minimum_size = Vector2(110, 8)
	_skill_bar.show_percentage = false
	_skill_bar.max_value = 1.0
	_skill_bar.value = 1.0
	_style_bar(_skill_bar, Color("e6a23c"))
	skill_row.add_child(_skill_bar)

	var slots_row := HBoxContainer.new()
	slots_row.add_theme_constant_override("separation", 6)
	bl.add_child(slots_row)
	for i in 2:
		var p := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.08, 0.08, 0.12, 0.85)
		sb.border_color = Color(0.35, 0.35, 0.4)
		sb.set_border_width_all(2)
		sb.set_corner_radius_all(4)
		sb.set_content_margin_all(4)
		p.add_theme_stylebox_override("panel", sb)
		p.custom_minimum_size = Vector2(46, 26)
		var icon := TextureRect.new()
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		p.add_child(icon)
		slots_row.add_child(p)
		_slot_panels.append(p)
		_slot_icons.append(icon)

	var swap_hint := Label.new()
	swap_hint.text = "Q 切换武器"
	swap_hint.add_theme_font_size_override("font_size", _fs(11))
	swap_hint.add_theme_color_override("font_color", Color(0.75, 0.75, 0.8))
	swap_hint.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	swap_hint.add_theme_constant_override("outline_size", 4)
	bl.add_child(swap_hint)

	# ---- F2/A 反应词缀行（附着后显示）----
	_suffix_label = Label.new()
	_suffix_label.text = ""
	_suffix_label.add_theme_font_size_override("font_size", _fs(11))
	_suffix_label.add_theme_color_override("font_color", Color(0.78, 0.62, 1.0))
	_suffix_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_suffix_label.add_theme_constant_override("outline_size", 4)
	bl.add_child(_suffix_label)

	# ---- toast（底部提示上方）----
	_toast = Label.new()
	_toast.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_toast.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_toast.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_toast.offset_bottom = -40.0
	_toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_toast.add_theme_font_size_override("font_size", _fs(17))
	_toast.add_theme_color_override("font_color", Color(1.0, 0.85, 0.4))
	_toast.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_toast.add_theme_constant_override("outline_size", 6)
	_toast.modulate.a = 0.0
	root.add_child(_toast)


## 左上状态条：护盾层数 / 连锁闪电 / 淬毒概率，成组一行、图标 ≤20px、未获得不占位（B5/L1）
func _build_status_ui(root: Control) -> void:
	_status_panel = PanelContainer.new()
	_style_panel(_status_panel)
	_status_panel.visible = false  # 三项全 0 时整条隐藏，不占常驻 HUD 位
	root.add_child(_status_panel)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 10)
	_status_panel.add_child(hb)
	for def in STATUS_DEFS:
		var box := HBoxContainer.new()
		box.add_theme_constant_override("separation", 3)
		var icon := TextureRect.new()
		icon.texture = Assets.xicon(String(def["key"]))
		icon.custom_minimum_size = Vector2(20, 20)
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(icon)
		var lbl := Label.new()
		lbl.add_theme_font_size_override("font_size", _fs(12))
		lbl.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
		lbl.add_theme_constant_override("outline_size", 4)
		lbl.text = "%s 0" % String(def["name"])
		box.add_child(lbl)
		box.visible = false
		hb.add_child(box)
		_status_boxes.append(box)
		_status_labels.append(lbl)


## 左上第四块（s512 T6）：香／册／见地计数 ＋ 痕阶四态表现。计数只读，⛔ 在此判定任何阶／族。
## V-12：乙的「散开」与甲的「无回应」必须像素可辨——甲侧＝静置灰字无数字，乙侧＝青字淡出＋上飘。
func _build_trace_ui(root: Control) -> void:
	_incense_label = Label.new()
	_incense_label.add_theme_font_size_override("font_size", _fs(12))
	_incense_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_incense_label.add_theme_constant_override("outline_size", 4)
	_incense_label.text = "香 0/3  册 0  见地 0"
	root.add_child(_incense_label)
	_trace_label = Label.new()
	_trace_label.add_theme_font_size_override("font_size", _fs(16))
	_trace_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_trace_label.add_theme_constant_override("outline_size", 5)
	_trace_label.text = ""
	root.add_child(_trace_label)


## 左上数值行（HUD B 撤掉底板后靠描边读得清）。
func _left_value_label(parent: Node, size: int) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override("font_size", _fs(size))
	l.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	l.add_theme_constant_override("outline_size", 4)
	parent.add_child(l)
	return l


## HUD B（作者 12-11 点单）：**构筑详情块**。左上只留生命／灵光两条短条＋数值、弹药行、活跃护盾数、
## 灾祸名与效果；装备详目、共鸣与流派进度、香／册／见地、层签、修为、结晶／得分全撤出常驻画面，
## 整块交给**现有 Esc 暂停页**（`menu.gd::show_page("pause")`）渲染——⛔ 新增入口、⛔ 受击弹出。
## 节点仍由 HUD 建与持有（`Game.main.hud._xxx` 这些探针读数口一个不动），搬的只是父节点；
## 文本拼装单源仍是下面这些 writer，⛔ 在 menu 侧再拼一遍。
func _build_detail_ui(root: Control) -> void:
	_build_holder = Control.new()
	_build_holder.visible = false
	_build_holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_build_holder)
	_build_scroll = ScrollContainer.new()
	_build_scroll.custom_minimum_size = Vector2(600, 300)
	_build_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_build_box = VBoxContainer.new()
	_build_box.add_theme_constant_override("separation", 3)
	_build_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_scroll.add_child(_build_box)
	_build_holder.add_child(_build_scroll)

	_build_box.add_child(_detail_title("构筑详情"))
	var xp_row := HBoxContainer.new()
	xp_row.add_theme_constant_override("separation", 8)
	xp_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_box.add_child(xp_row)
	xp_row.add_child(_detail_caption("修为"))
	xp_row.add_child(_xp_bar)
	_equip_label = _detail_line("法器 —")
	_relic_label = _detail_line("遗物 —")
	_equip_label.add_theme_color_override("font_color", Color(0.92, 0.88, 0.78))
	_relic_label.add_theme_color_override("font_color", Color(0.92, 0.88, 0.78))
	_suffix_label.reparent(_build_box)        # F2/A 反应词缀（原左下角）
	for i in range(1, _status_boxes.size()):  # 连锁／淬毒＝构筑概率，随详情进暂停页；护盾留左上
		_status_boxes[i].reparent(_build_box)
	_meta_panel.reparent(_build_box)          # 挑战因子／共鸣／三流派／主题／层签／深渊档
	_incense_label.reparent(_build_box)       # 香／册／见地
	var res_row := HBoxContainer.new()
	res_row.add_theme_constant_override("separation", 6)
	res_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_box.add_child(res_row)
	res_row.add_child(_detail_caption("残响结晶"))
	res_row.add_child(_diamond_label)
	res_row.add_child(_detail_caption("得分"))
	res_row.add_child(_score_label)


func _detail_title(t: String) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", _fs(16))
	l.add_theme_color_override("font_color", Color(0.55, 0.85, 0.9))
	return l


func _detail_caption(t: String) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", _fs(13))
	l.add_theme_color_override("font_color", Color(0.62, 0.62, 0.68))
	return l


func _detail_line(t: String) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", _fs(13))
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(560, 0)
	_build_box.add_child(l)
	return l


## 暂停页开页时由 menu 调：把块挂到 `host`。⛔ 挂 `_rows`——`show_page` 每次切页把 `_rows` 子件
## `visible=false` + `queue_free()`（menu.gd:321-324 防同帧重复购买），块跟着一死就断了探针读数口。
## `at_index`＝插在标题与按钮之间；`_center` 的子件不在任何清理路径里，节点身份与 `.text` 全程有效。
func attach_build_details(host: Node, at_index: int = 1) -> void:
	if _build_scroll == null or not is_instance_valid(_build_scroll):
		return
	if host == null or not is_instance_valid(host):
		return
	if _build_scroll.get_parent() != host:
		_build_scroll.reparent(host)
	if at_index >= 0 and at_index < host.get_child_count():
		host.move_child(_build_scroll, at_index)
	_build_scroll.visible = true
	refresh_equip_details()


## 离页即收回隐形抽屉（`visible=false` 的 holder）：⛔ 让块渗到设置／主菜单等其它页，
## ⛔ 让它回到左上占位。抽屉里的 writer 照跑，探针随时读 `.text` 都是真值。
func detach_build_details() -> void:
	if _build_scroll == null or not is_instance_valid(_build_scroll):
		return
	if _build_holder == null or not is_instance_valid(_build_holder):
		return
	if _build_scroll.get_parent() != _build_holder:
		_build_scroll.reparent(_build_holder)


## 装备详目只在开页时拼一次（⛔ 进 `_process` 每帧拼字符串）。
func refresh_equip_details() -> void:
	if _equip_label == null or not is_instance_valid(_equip_label):
		return
	if Game.main == null or not is_instance_valid(Game.main):
		return
	var p = Game.main.player
	if p == null or not is_instance_valid(p):
		return
	var parts: Array[String] = []
	for i in p.weapon_slots.size():
		var tag: String = "主手" if i == 0 else ("副手" if i == 1 else ("槽%d" % (i + 1)))
		parts.append("%s · %s" % [tag, _weapon_display(String(p.weapon_slots[i]))])
	_equip_label.text = "法器 · " + " ｜ ".join(PackedStringArray(parts))
	var rn: Array[String] = []
	for r in p.relics:
		rn.append(String(Data.ACTIVE_RELICS.get(String(r), {}).get("name", String(r))))
	_relic_label.text = "遗物 · " + ("、".join(PackedStringArray(rn)) if not rn.is_empty() else "无")


func _weapon_display(id: String) -> String:
	if id == "" or not Weapons.DEFS.has(id):
		return "空手"
	return String(Weapons.DEFS[id].get("name", id))


## §F 弹药真值（作者 12-11 定）：普通远程＝`floor(灵光 ÷ 每次开火蓝耗)`＝还能开几火（不足一发即 0，
## 与 `player._fire()` 的 `if mana < cost: return` 同式，⛔ 另立算法）。远程技能期＝「过载 · 不耗蓝」
## （裁-169 把技能期 cost 归零，此刻算 mana/cost 是撒谎）。未装备／近战／异常蓝耗（弹幕族却 `ling_cost`
## 为 0）⇒ **整行不显示**，⛔ 报「不限」。炸弹数直读 `player.bombs`；`Game.bombs_changed` 保持死着。
func _refresh_ammo(p) -> void:
	if _ammo_label == null or not is_instance_valid(_ammo_label):
		return
	var wid: String = String(p.cur_weapon())
	if wid == "" or not Weapons.DEFS.has(wid) or Weapons.is_melee_id(wid):
		_ammo_label.visible = false
		return
	var cost: int = Weapons.ling_cost(wid)
	if cost <= 0:
		_ammo_label.visible = false
		return
	_ammo_label.visible = true
	if p.skill_active():
		_ammo_label.text = "弹药 · 过载 · 不耗蓝 · 炸弹 %d" % int(p.bombs)
	else:
		_ammo_label.text = "弹药 · 可开火 %d 次 · 炸弹 %d" % [
			int(floorf(p.mana / float(cost))), int(p.bombs)]


## HUD B：左上灾祸行。文本＝`game_main._calamity_name()` 现算的「名（效果实值）」，由
## `update_floor_sign()` 同通道传入；⛔ 在 hud 侧再拼一遍百分比。无灾祸＝空串＝不占位。
func set_calamity(text: String) -> void:
	if _calamity_label == null or not is_instance_valid(_calamity_label):
		return
	_calamity_label.text = text
	_calamity_label.visible = text != ""


## 左上顺排（作者 12-05 点名「左上还有一大坨胡在一起」）。
## 旧实现给每块钉死 y 槽（12／84／118／152／172），那组数假定每块高 72／34／34／20；
## meta 面板会随层签、层签副行、深渊档、三流派长到 ~130px，香／痕阶两行于是压进它自己的行里。
## 现按**实测高度**顺排：任一块长高只把下面的块顶开，⛔ 互相遮挡。
## 只动位置——⛔ 隐藏内容、⛔ 改文案、⛔ 改字号、⛔ 改任何玩法数值。
## HUD B 后左上只剩四块（血蓝条／护盾／灾祸／痕阶反应）：构筑详情已搬进暂停页，⛔ 在此给搬走的
## 节点定位——它们在 `_build_box` 里由容器排，硬写 `position` 会与容器打架。
## 痕阶行留在左上：它是击杀瞬间的四态反馈（V-12 的甲／乙像素可辨靠它在画面里），不是构筑台账。
func _layout_left() -> void:
	var y := LEFT_COL_X
	for c in [_hp_panel, _status_panel, _calamity_label, _trace_label]:
		if c == null or not is_instance_valid(c) or not c.visible:
			continue
		var lift: float = _trace_lift if c == _trace_label else 0.0
		c.position = Vector2(LEFT_COL_X, y + lift)
		y += c.size.y + LEFT_COL_GAP


func _trace_display_name(id: String) -> String:
	if Data.CODEX_BOSS_NAMES.has(id):
		return String(Data.CODEX_BOSS_NAMES[id])
	var row = Data.ENEMIES.get(id, {})
	return String(row.get("name", id)) if row is Dictionary else id


func _refresh_trace() -> void:
	if _incense_label == null or Game.main == null or not is_instance_valid(Game.main):
		return
	var p = Game.main.player
	if p == null or not is_instance_valid(p):
		return
	_incense_label.text = "香 %d/%d  册 %d  见地 %d" % [p.incense, p.incense_cap, p.record.size(), p.insight]
	if Game.main.trace_events == _p_trace_sig:
		return
	_p_trace_sig = Game.main.trace_events
	if _trace_tw != null and _trace_tw.is_valid():
		_trace_tw.kill()
	_trace_tw = null
	_trace_lift = 0.0
	_trace_label.modulate = Color(1, 1, 1)
	var who := _trace_display_name(String(Game.main.trace_last_target))
	match String(Game.main.trace_last_feel):
		"dissipate":
			_trace_label.text = "%s 散成烟" % who
			_trace_label.modulate = Color(0.45, 0.9, 0.95)
			_trace_tw = _trace_label.create_tween()
			_trace_tw.tween_property(_trace_label, "modulate:a", 0.15, 0.9)
			_trace_tw.parallel().tween_property(self, "_trace_lift", -8.0, 0.9)
		"silent":
			# 甲阶＝世界根本没有回应：一枚静置灰占位，⛔ 数字、⛔ 动效（实稿 §1.6）
			_trace_label.text = "无回应"
			_trace_label.modulate = Color(0.42, 0.42, 0.46)
		"cap":
			_trace_label.text = "%s 只僵了一下" % who
			_trace_label.modulate = Color(0.95, 0.8, 0.4)
		"full":
			_trace_label.text = "%s 应了" % who
			_trace_label.modulate = Color(0.98, 0.96, 0.9)
		_:
			_trace_label.text = ""


## 左上第三块：挑战因子 + 残响共鸣（Sprint 4）
func _build_meta_ui(root: Control) -> void:
	var panel := PanelContainer.new()
	_meta_panel = panel
	_style_panel(panel)
	root.add_child(panel)
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 2)
	panel.add_child(vb)

	var row1 := HBoxContainer.new()
	row1.add_theme_constant_override("separation", 4)
	vb.add_child(row1)
	_modifier_icon = TextureRect.new()
	_modifier_icon.texture = Assets.xicon("mod_silent")
	_modifier_icon.custom_minimum_size = Vector2(16, 16)
	_modifier_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_modifier_icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	row1.add_child(_modifier_icon)
	_modifier_label = Label.new()
	_modifier_label.text = "静默"
	_modifier_label.add_theme_font_size_override("font_size", _fs(12))
	_modifier_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_modifier_label.add_theme_constant_override("outline_size", 4)
	row1.add_child(_modifier_label)

	var row2 := HBoxContainer.new()
	row2.add_theme_constant_override("separation", 4)
	vb.add_child(row2)
	var ri := TextureRect.new()
	ri.texture = Assets.xicon("resonance")
	ri.custom_minimum_size = Vector2(16, 16)
	ri.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ri.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	row2.add_child(ri)
	_resonance_label = Label.new()
	_resonance_label.text = "共鸣 0/5"
	_resonance_label.add_theme_font_size_override("font_size", _fs(12))
	_resonance_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_resonance_label.add_theme_constant_override("outline_size", 4)
	row2.add_child(_resonance_label)

	# 第三行：三流派套装进度
	var row3 := HBoxContainer.new()
	row3.add_theme_constant_override("separation", 8)
	vb.add_child(row3)
	for key in ["fire", "elem", "surv"]:
		var l := Label.new()
		l.text = "%s 0/3" % String(Upgrades.TAGS[key]["name"])
		l.add_theme_font_size_override("font_size", _fs(12))
		l.add_theme_color_override("font_color", Upgrades.TAGS[key]["color"])
		l.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
		l.add_theme_constant_override("outline_size", 4)
		row3.add_child(l)
		_tag_labels[key] = l

	# 第四行：楼层主题（4 层起才有）
	_theme_label = Label.new()
	_theme_label.text = ""
	_theme_label.add_theme_font_size_override("font_size", _fs(12))
	_theme_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_theme_label.add_theme_constant_override("outline_size", 4)
	vb.add_child(_theme_label)
	# Sprint 16 C：层签常驻只读标签（主题+灾祸 2 项默认；set_room_info 同通道持久显示，不用 banner）
	_floor_sign_label = Label.new()
	_floor_sign_label.text = ""
	_floor_sign_label.visible = false
	_floor_sign_label.add_theme_font_size_override("font_size", _fs(12))
	_floor_sign_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_floor_sign_label.add_theme_constant_override("outline_size", 4)
	vb.add_child(_floor_sign_label)
	# Sprint 18 B：层签第二行（形势 + 主题手记 小一号暗灰字；与主行同容器、常驻只读，不用 banner）
	_floor_sign_sub_label = Label.new()
	_floor_sign_sub_label.text = ""
	_floor_sign_sub_label.visible = false
	_floor_sign_sub_label.add_theme_font_size_override("font_size", _fs(11))
	_floor_sign_sub_label.add_theme_color_override("font_color", Color(0.72, 0.72, 0.76))
	_floor_sign_sub_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_floor_sign_sub_label.add_theme_constant_override("outline_size", 4)
	vb.add_child(_floor_sign_sub_label)
	# Sprint 21 C：深渊档指示（常驻只读，不用 banner 的瞬时 tween）
	_abyss_tier_label = Label.new()
	_abyss_tier_label.text = ""
	_abyss_tier_label.visible = false
	_abyss_tier_label.add_theme_font_size_override("font_size", _fs(12))
	_abyss_tier_label.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	_abyss_tier_label.add_theme_constant_override("outline_size", 4)
	vb.add_child(_abyss_tier_label)


## 静默层主题：小地图整块隐藏
func set_minimap_hidden(v: bool) -> void:
	if _minimap_panel != null:
		_minimap_panel.visible = not v


func refresh_tags() -> void:
	for key in _tag_labels:
		var l: Label = _tag_labels[key]
		var n: int = int(Upgrades.tag_counts.get(key, 0))
		var need: int = int(Upgrades.TAGS[key]["need"])
		l.text = "%s %d/%d" % [String(Upgrades.TAGS[key]["name"]), mini(n, need), need]
		l.add_theme_color_override("font_color",
			Upgrades.TAGS[key]["color"] if n < need else Color(1.0, 0.85, 0.35))


func refresh_meta() -> void:
	if _modifier_label == null:
		return
	var m: Dictionary = Data.MODIFIERS.get(Game.main.modifier, {})
	_modifier_label.text = String(m.get("name", Game.main.modifier))
	_modifier_icon.texture = Assets.xicon(String(m.get("icon", "mod_silent")))
	if _theme_label != null:
		var th: Dictionary = Data.theme_for_floor(Game.floor_num)
		# Sprint 13 E：主题符号标记与色值并列展示（色盲友好——颜色不是唯一编码通道）
		_theme_label.text = ("主题 · %s %s" % [String(th.get("name", "")), String(th.get("mark", ""))]) \
			if th.has("name") else ""


func refresh_resonance() -> void:
	if _resonance_label == null:
		return
	_resonance_label.text = "共鸣 %d/%d" % [Game.main.resonance, Game.main._resonance_step]


func _refresh_status(p) -> void:
	var vals: Array[int] = [
		int(p.shield_charges),
		int(roundf(p.chain_chance * 100.0)),
		int(roundf(p.poison_chance * 100.0)),
	]
	var texts: Array[String] = ["×%d" % vals[0], "%d%%" % vals[1], "%d%%" % vals[2]]
	for i in _status_boxes.size():
		var on: bool = vals[i] > 0
		_status_boxes[i].visible = on
		if on:
			_status_labels[i].text = "%s %s" % [String(STATUS_DEFS[i]["name"]), texts[i]]
	# HUD B：左上这条只承载**活跃护盾数**（box0）；连锁／淬毒是构筑概率，已随详情进暂停页，
	# ⛔ 让它们单独把左上撑出一条空板（旧口径「任一 active 就显示」会露出空白底板）。
	_status_panel.visible = _status_boxes[0].visible and not _compact


## 精简 HUD（设置项）：隐藏 meta 面板与状态条
func set_compact(v: bool) -> void:
	_compact = v
	if _meta_panel != null:
		_meta_panel.visible = not v
	if Game.main != null and is_instance_valid(Game.main) and is_instance_valid(Game.main.player):
		_refresh_status(Game.main.player)


func _on_weapon_changed(slots: Array, slot: int) -> void:
	for i in _slot_icons.size():
		var id: String = slots[i] if i < slots.size() else ""
		if id == "":
			_slot_icons[i].texture = null
			_slot_panels[i].modulate = Color(1, 1, 1, 0.4)
		else:
			_slot_icons[i].texture = Weapons.icon(id)
			_slot_panels[i].modulate = Color.WHITE if i == slot else Color(1, 1, 1, 0.55)
			var sb: StyleBoxFlat = _slot_panels[i].get_theme_stylebox("panel")
			sb.border_color = Color(1.0, 0.72, 0.3) if i == slot else Color(0.35, 0.35, 0.4)


func set_room_info(floor_num: int, kind: String) -> void:
	var kind_text: String = {"start": "", "combat": "", "elite": " · 精英", "treasure": " · 宝箱",
		"shop": " · 商店", "boss": " · BOSS", "super_secret": " · 超级秘密"}.get(kind, "")
	_wave_label.text = "第 %d 层%s" % [floor_num, kind_text]


## Sprint 16 C：层签（本层组合签常驻只读显示——主题+灾祸 2 项默认；纯文本零 rng）
## Sprint 18 B：新增第二行 `sub`（形势 + 主题手记）；缺省 `""` → 第二行隐藏，既有调用零改动
func set_floor_sign(text: String, sub: String = "") -> void:
	_floor_sign_label.text = text
	_floor_sign_label.visible = text != ""
	if _floor_sign_sub_label != null:
		_floor_sign_sub_label.text = sub
		_floor_sign_sub_label.visible = sub != ""


## Sprint 21 C：深渊档指示（常驻只读，不用 banner 的瞬时 tween）
func set_abyss_tier(t: int) -> void:
	if _abyss_tier_label == null:
		return
	if t > 0:
		_abyss_tier_label.text = "深渊 t%d・%s" % [t, String(Data.ABYSS_TIERS[t].get("name", ""))]
		_abyss_tier_label.visible = true
	else:
		_abyss_tier_label.visible = false


## F2/A 反应词缀行：附着变化时重绘（词缀名·所属遗物名）
func refresh_suffixes(relic_suffixes: Dictionary) -> void:
	var parts := []
	for relic_id in relic_suffixes:
		var sd: Dictionary = Data.RELIC_SUFFIXES.get(String(relic_suffixes[relic_id]), {})
		if sd.is_empty():
			continue
		var rn: String = String(Data.ACTIVE_RELICS.get(relic_id, {}).get("name", relic_id))
		parts.append("%s(%s)" % [String(sd.get("name", "?")), rn])
	_suffix_label.text = "词缀 " + " · ".join(PackedStringArray(parts)) if parts.size() > 0 else ""


func refresh_minimap(d: Dungeon) -> void:
	if _minimap == null:
		return
	for c in _minimap.get_children():
		c.queue_free()
	# 以房间包围盒居中
	var min_c := Vector2i(99, 99)
	var max_c := Vector2i(-99, -99)
	for coord in d.rooms:
		min_c.x = mini(min_c.x, coord.x)
		min_c.y = mini(min_c.y, coord.y)
		max_c.x = maxi(max_c.x, coord.x)
		max_c.y = maxi(max_c.y, coord.y)
	var span := Vector2(max_c.x - min_c.x + 1, max_c.y - min_c.y + 1)
	var origin := Vector2(65 - span.x * 14 / 2.0, 48 - span.y * 12 / 2.0)
	for coord in d.rooms:
		var info: Dictionary = d.rooms[coord]
		# 秘密房/超级秘密房未炸开前不显示；颜色一律走 Data.room_color(kind)（坑 8）
		var rk: String = String(info.get("kind", ""))
		if (rk == "secret" or rk == "super_secret") and not bool(info.get("revealed", false)):
			continue
		var near_visited: bool = info["visited"]
		if not near_visited:
			for n in d.neighbors(coord):
				if d.room(n).get("visited", false):
					near_visited = true
					break
		if not near_visited:
			continue
		var r := ColorRect.new()
		var pos := origin + Vector2(coord.x - min_c.x, coord.y - min_c.y) * Vector2(14, 12)
		r.position = pos
		r.size = Vector2(11, 9)
		if coord == d.current:
			r.color = Color(1, 1, 1)
		elif info["visited"]:
			r.color = Color(0.95, 0.6, 0.25) if not info["cleared"] else Color(0.5, 0.52, 0.58)
		else:
			r.color = Color(0.28, 0.3, 0.36)
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_minimap.add_child(r)
		var mark: String = Data.ROOM_META.get(String(info["kind"]), {}).get("mark", "")
		if mark != "" and near_visited:
			var l := Label.new()
			l.text = mark
			l.position = pos + Vector2(3, -2)
			l.add_theme_font_size_override("font_size", _fs(9))
			l.add_theme_color_override("font_color", Data.room_color(String(info["kind"])))
			l.mouse_filter = Control.MOUSE_FILTER_IGNORE
			_minimap.add_child(l)


func flash_toast(text: String) -> void:
	_toast.text = text
	if _toast_tw and _toast_tw.is_valid():
		_toast_tw.kill()
	_toast.modulate.a = 1.0
	_toast_tw = _toast.create_tween()
	_toast_tw.tween_interval(2.2)
	_toast_tw.tween_property(_toast, "modulate:a", 0.0, 0.5)


func _process(_delta: float) -> void:
	_time_label.text = Game.fmt_run_clock()
	if Game.main and is_instance_valid(Game.main.player):
		var p = Game.main.player
		var total: float = p.SKILL_CD if p.skill_cd > 0.0 else 1.0
		_skill_bar.value = 1.0 - p.skill_cd / total if p.skill_cd > 0.0 else 1.0
		_skill_label.text = "空格·过载！" if p.skill_active() else ("空格·过载" if p.skill_cd <= 0.0 else "过载冷却")
		# SPR44 V-01：蓝条轮询刷新。V-01 边界态：蓝量为 0 时显示空条，不崩溃、不隐藏。
		_mana_bar.max_value = p.mana_max
		_mana_bar.value = p.mana
		_mana_label.text = "灵光 %d/%d" % [int(floor(p.mana + 0.0001)), int(p.mana_max)]
		_refresh_ammo(p)   # HUD B §F：弹药行（同 `_mana_bar` 套路走轮询，⛔ 吃 `bombs_changed` 死信号）
		# SPR44 单C（方案乙，实施单《HUD血条接错信号》§一）：血条与蓝条**同一套路**走 `_process` 轮询。
		# `Game.player_hp_changed`（game_state.gd:4）全仓**只有声明与 :292 一次连接、0 次 emit** ⇒ 死线；
		# 主角真发的是 `player.hp_changed`（player.gd:7 / :2855 / :2915），连它要吃生成时序 ⇒ ⛔ 不采用方案甲。
		_hp_bar.max_value = p.max_hp
		_hp_bar.value = p.hp
		_hp_label.text = "生命 %d/%d" % [p.hp, p.max_hp]
		_refresh_status(p)
		_refresh_trace()   # s512 T6：痕阶表现轮询（同 _tag_sig 的既有变化检测套路，不开新信号）
	# 流派进度变化检测：选卡/预置/meta 发放/读档都会改 tag_counts，逐一挂接容易漏
	var sig := str(Upgrades.tag_counts) + str(Upgrades.sets_active)
	if sig != _tag_sig:
		_tag_sig = sig
		refresh_tags()
	_layout_left()   # 每帧顺排：块高随文案／字号变，硬编槽位一遇长内容就叠


## 底部提示行：从当前 InputMap 动态生成（按键重绑后自动跟随）
func _build_hint_text() -> String:
	var parts := [
		"%s 射击" % Assets.action_label("shoot"),
		"%s 炸弹" % Assets.action_label("bomb"),
		"%s 技能" % Assets.action_label("skill"),
		"%s 切枪" % Assets.action_label("swap"),
		"%s 购买" % Assets.action_label("buy"),
		"%s 重抽" % Assets.action_label("reload"),
		"%s 暂停" % Assets.action_label("pause"),
	]
	return "    ".join(PackedStringArray(parts))


func _right_label(parent: Container, size: int) -> Label:
	var l := Label.new()
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.08))
	l.add_theme_constant_override("outline_size", 5)
	parent.add_child(l)
	return l


func _style_panel(p: PanelContainer) -> void:
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.10, 0.10, 0.14, 0.82)
	sb.border_color = Color(0.55, 0.35, 0.2)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(4)
	sb.set_content_margin_all(8)
	p.add_theme_stylebox_override("panel", sb)


func _style_bar(bar: ProgressBar, fill: Color) -> void:
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0.08, 0.08, 0.1, 0.9)
	bg.set_corner_radius_all(3)
	var fg := StyleBoxFlat.new()
	fg.bg_color = fill
	fg.set_corner_radius_all(3)
	bar.add_theme_stylebox_override("background", bg)
	bar.add_theme_stylebox_override("fill", fg)


## 覆盖层：遮罩 + 居中内容整体装进 holder，显隐一起切（遮罩绝不单独留着盖屏幕）
func _overlay(root: Control, title: String, color: Color) -> Dictionary:
	var holder := Control.new()
	holder.set_anchors_preset(Control.PRESET_FULL_RECT)
	holder.visible = false
	root.add_child(holder)
	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.62)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	holder.add_child(shade)
	var cc := CenterContainer.new()
	cc.set_anchors_preset(Control.PRESET_FULL_RECT)
	holder.add_child(cc)
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 10)
	cc.add_child(vb)
	var t := Label.new()
	t.text = title
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t.add_theme_font_size_override("font_size", _fs(42))
	t.add_theme_color_override("font_color", color)
	t.add_theme_color_override("font_outline_color", Color(0, 0, 0))
	t.add_theme_constant_override("outline_size", 10)
	vb.add_child(t)
	return {"holder": holder, "box": vb}


## SPR55：相位序中文（k=0 一相／1 二相／2 三相）。
func _boss_phase_cn(k: int) -> String:
	return "一二三"[clampi(k, 0, 2)]


## SPR105 票1 A：当前有效 Boss 实体真名（血条由隐→显时取名）。
## slug 系 Boss（Data.ENEMIES[variant].ai == "boss"：boss/skeleton_king/demon/dragon）⇒ Data.ENEMIES[variant].name；
## boss.gd／boss2／boss3 系（有 boss_name）⇒ 实体 boss_name；找不到实体（自检合成 emit 等）⇒ 回落 _actual_boss_name()。
func _current_boss_display_name() -> String:
	if Game.main != null and is_instance_valid(Game.main):
		var ents = Game.main.get("entities")
		if ents != null and is_instance_valid(ents):
			for c in ents.get_children():
				if c == null or not is_instance_valid(c) or c.is_queued_for_deletion():
					continue
				var bn = c.get("boss_name")
				if bn != null and String(bn) != "":
					if bool(c.get("dead")):
						continue
					return String(bn)
				var vr = c.get("variant")
				if vr != null:
					var vid := String(vr)
					if Data.ENEMIES.has(vid) and String(Data.ENEMIES[vid].get("ai", "")) == "boss":
						if bool(c.get("dead")):
							continue
						return String(Data.ENEMIES[vid].get("name", vid))
		if Game.main.has_method("_actual_boss_name"):
			return String(Game.main._actual_boss_name())
	return "巨岩虫之王"


## SPR105 票1 A：Boss 血条盒／立绘／文案全复位（`_ready` 自检后／`start_run`／`_enter_room` 清场共用）。
func reset_boss_hud() -> void:
	_boss_box.visible = false
	_boss_portrait.visible = false
	_boss_name_label.text = ""
	_boss_phase_label.text = ""
	_boss_bar.value = 0.0
	_boss_bar.max_value = 1.0


## S69 票3・立绘取数＝单源现读（⛔ 手抄 id・⛔ 从 boss_name 反查中文显示名）：
## `Game.main._codex_boss_at_floor(Game.floor_num)` 与掉落／横幅同一支取数口（game_main.gd:4836／:4852）。
## 缺件守卫：非三键 或 load() 拿不到图 ⇒ 不显影・⛔ 报 ERROR・血条与弹幕一律照旧。
func _show_boss_portrait() -> void:
	if Game.main == null or not is_instance_valid(Game.main):
		return
	var bid := String(Game.main._codex_boss_at_floor(Game.floor_num))
	var path := String(BOSS_PORTRAIT_BY_ID.get(bid, ""))
	if path == "":
		return
	var tex = _boss_portrait_tex.get(bid)
	if tex == null:
		tex = load(path)
		if tex == null:
			push_warning("hud: Boss 立绘读不到＝不显影・血条照旧（%s）" % path)
			return
		_boss_portrait_tex[bid] = tex
	_boss_portrait.texture = tex
	_boss_portrait.visible = true


## SPR55：血条刻线（2px 竖线・不吃鼠标）。像素位由 `_layout_boss_ticks()` 按血条实宽算。
func _make_boss_tick(node_name: String, color: Color) -> ColorRect:
	var t := ColorRect.new()
	t.name = node_name
	t.color = color
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	t.size = Vector2(2.0, 10.0)
	return t


## SPR55・V14：刻线左缘＝满宽 66%／33%（误差 0px）。由 `_boss_bar.resized` 驱动 ⇒ 随宽度同步。
func _layout_boss_ticks() -> void:
	var w := _boss_bar.size.x
	_boss_tick66.position = Vector2(w * 0.66, 0.0)
	_boss_tick33.position = Vector2(w * 0.33, 0.0)


func banner(text: String) -> void:
	_banner.text = text
	if _banner_tw and _banner_tw.is_valid():
		_banner_tw.kill()
	_banner.modulate.a = 0.0
	_banner_tw = _banner.create_tween()
	_banner_tw.tween_property(_banner, "modulate:a", 1.0, 0.22)
	_banner_tw.tween_interval(1.4)
	_banner_tw.tween_property(_banner, "modulate:a", 0.0, 0.45)


func _on_combo_pop(n: int) -> void:
	_refresh_counters()
	if n < 2:
		return
	_combo.text = "连杀 ×%d" % n
	_combo.modulate.a = 1.0
	_combo.scale = Vector2(1.25, 1.25)
	var tw := _combo.create_tween()
	tw.set_parallel(true)
	tw.tween_property(_combo, "scale", Vector2.ONE, 0.18)
	tw.tween_property(_combo, "modulate:a", 0.0, 1.6).set_delay(0.9)


func _refresh_counters() -> void:
	_kills_label.text = "击杀 %d" % Game.kills
	_score_label.text = "得分 %d" % Game.score


func game_over(extra: String = "", ending: String = "") -> void:
	_game_over = true
	_boss_box.visible = false
	_boss_portrait.visible = false   # S69 票3・结算屏 ⛔ 留立绘
	_stats_label.text = "存活 %s   ·   击杀 %d   ·   第 %d 层\n最终得分 %d\n本局复盘 · 最深 %d 层 · 残响 %d" % [
		Game.fmt_run_clock(), Game.kills, Game.floor_num, Game.score, Game.max_floor, int(Game.run_diamonds_earned)]
	if ending != "":
		_stats_label.text = ending + "\n\n" + _stats_label.text
	# 结算文案由 game_main 提供（串本身冻结不动），这里只取两个数用于 5 行排版
	var pay := 0
	var balance := Game.meta_crystals()
	if extra != "":
		var plus := extra.split("+", true, 1)
		if plus.size() > 1:
			pay = int(String(plus[1]).strip_edges().split(" ", false, 1)[0])
		var tail := extra.split("余额", true, 1)
		if tail.size() > 1:
			balance = int(String(tail[1]).strip_edges())
	var picked := int(Game.run_diamonds_earned)
	_crystal_label.text = _crystal_line(picked, pay)
	_balance_label.text = "结晶累计 %d" % balance
	_unlock_label.text = "本局遇到的解锁物：%s" % _encountered_unlock_names()
	_gameover_holder.visible = true
	_roll_crystal(picked, pay)


func _crystal_line(picked: int, pay: int) -> String:
	return "本局残响 %d            本局结晶  +%d" % [picked, pay]


## 0 → +N 的 0.8s 数字滚动；SMOKE 下直接落终值，不拖慢 / 卡住 headless
func _roll_crystal(picked: int, pay: int) -> void:
	if _crystal_tw != null and _crystal_tw.is_valid():
		_crystal_tw.kill()
	if pay <= 0 or OS.get_environment("SMOKE") != "":
		_crystal_label.text = _crystal_line(picked, pay)
		return
	_crystal_tw = create_tween()
	_crystal_tw.tween_method(func(v) -> void:
		_crystal_label.text = _crystal_line(picked, int(v)), 0, pay, 0.8)
	Game.sfx("powerup")


## 本局实际拿到的解锁物名称（升级 / 遗物 / 武器槽），按解锁表顺序去重
func _encountered_unlock_names() -> String:
	var targets := {}
	for id in Meta.unlock_ids():
		var n := Meta.node(id)
		targets[String(n.get("target", ""))] = String(n.get("name", id))
	var found: Array = []
	for k in Upgrades.taken.keys():
		_collect_unlock_name(targets, String(k), found)
	if Game.main != null and is_instance_valid(Game.main) and is_instance_valid(Game.main.player):
		var p = Game.main.player
		for r in p.relics:
			_collect_unlock_name(targets, String(r), found)
		for w in p.weapon_slots:
			_collect_unlock_name(targets, String(w), found)
	if found.is_empty():
		return "无"
	var out := ""
	for s in found:
		if out != "":
			out += "、"
		out += String(s)
	return out


func _collect_unlock_name(targets: Dictionary, content_id: String, found: Array) -> void:
	if content_id == "" or not targets.has(content_id):
		return
	var nm := String(targets[content_id])
	if not found.has(nm):
		found.append(nm)


func set_paused(v: bool) -> void:
	_paused = v
	_pause_holder.visible = v


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		Game.main.toggle_pause()
	elif _game_over and event is InputEventKey and event.pressed and not event.echo:
		if event.physical_keycode == KEY_R:
			get_viewport().set_input_as_handled()
			Game.main.restart()
