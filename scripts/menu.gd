extends CanvasLayer
## 主菜单 / 设置 / 暂停菜单 / 解锁页：单场景覆盖层，不引入多场景切换。
## 设置由 Game 读写（user://settings.cfg）；局外进度由 Game 读写（user://meta.cfg）；
## 音量走系数，不新增 audio bus。

const Meta := preload("res://scripts/meta.gd")
## 遗物池（图鉴 relics 总数与名称）
const RelicsRef := preload("res://scripts/relics.gd")
## S47 器选页：法器表与它的既有静态函数（DEFS/kind/ling_cost/surpass_note/icon/unlocked_ids）
const WeaponsRef := preload("res://scripts/weapons.gd")

var _root: Control
var _shade: ColorRect
var _center: VBoxContainer
var _decor: Control = null   # 仅主菜单的装饰层，切页即释放
var _title: Label
var _rows: VBoxContainer
var _rscroll: ScrollContainer   # S69 票2 E2（裁④）：`_rows` 的整体外壳＝随页限高的滚动器（`_center` 直系＝标题＋滚动器）
var _page := ""
var _back_page := "main"
var _unlock_icons_ok := 0   # §5.4：解锁页图标解析成功数（断言白框）
var _confirm: ConfirmationDialog = null   # G8 购买二次确认，切页即释放

# 按键重绑定
var _capturing_action := ""   # 正在等待新按键的动作名；"" = 非捕获态
var _capture_start_frame := 0 # 忽略发起点击自身的释放残波
var _bind_buttons := {}       # action -> Button（刷新用）


func _ready() -> void:
	layer = 200
	process_mode = Node.PROCESS_MODE_ALWAYS
	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.theme = Assets.theme()
	add_child(_root)
	_shade = ColorRect.new()
	_shade.color = Color(0.05, 0.04, 0.07, 0.93)
	_shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(_shade)
	# Sprint 13 E：地窖背景板（art 预留兑现，纯表现层——遮罩之上、内容层之下）
	var bg := TextureRect.new()
	bg.texture = load("res://resources/texture/generated/cellar_bg.png")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.modulate = Color(0.62, 0.62, 0.72, 0.5)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.add_child(bg)
	_center = VBoxContainer.new()
	_center.set_anchors_preset(Control.PRESET_CENTER)
	_center.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_center.grow_vertical = Control.GROW_DIRECTION_BOTH
	_root.add_child(_center)
	_title = Label.new()
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_title.add_theme_font_size_override("font_size", 40)
	_title.add_theme_color_override("font_color", Color(1.0, 0.82, 0.42))
	_title.add_theme_color_override("font_outline_color", Color(0.08, 0.05, 0.07))
	_title.add_theme_constant_override("outline_size", 6)
	_center.add_child(_title)
	_rows = VBoxContainer.new()
	_rows.add_theme_constant_override("separation", 12)
	_rows.alignment = BoxContainer.ALIGNMENT_CENTER
	# S69 票2 E2（裁④・采 (c) 页级滚动）：`_rows` 整体包进一个随页限高的 ScrollContainer。
	#   ⛔ reparent 行（行仍直属 `_rows`・player.gd 七处 `_rows.get_children()` 扫描一律不动）。
	#   横向关滚动＝菜单页宽由 `_center` 定（⛔ 出横滚条）；纵向 AUTO＝内容高于壳高才出竖滚条⇒短页不出＝居中观感不变。
	_rscroll = ScrollContainer.new()
	_rscroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_rscroll.add_child(_rows)
	_center.add_child(_rscroll)
	# SMOKE 自动化下不弹主菜单（会把整局卡在暂停里）；SMOKE_MENU 仅用于截图菜单
	if OS.get_environment("SMOKE") == "":
		show_page("main")
		get_tree().paused = true
	elif OS.get_environment("SMOKE_MENU") != "":
		show_page("main")
		var pg := OS.get_environment("SMOKE_MENU_PAGE")
		if pg != "":
			show_page(pg, "main")
	else:
		show_page("")
	if OS.get_environment("SMOKE_REBIND") != "":
		_rebind_selftest.call_deferred()


## 开局页：左右分栏 + 专属装饰，刻意与暂停/设置页的「居中一列按钮」区分开
func _build_main_page() -> void:
	# 开局页把遮罩加深：默认 0.93 会让游戏 HUD（血条/计时/层数）透字，画面显脏
	_shade.color = Color(0.05, 0.04, 0.07, 0.985)
	_title.visible = false
	_center.set_anchors_preset(Control.PRESET_FULL_RECT)
	_center.offset_left = 0
	_center.offset_top = 0
	_center.offset_right = 0
	_center.offset_bottom = 0
	_center.alignment = BoxContainer.ALIGNMENT_CENTER
	_rows.add_theme_constant_override("separation", 0)

	_decor = Control.new()
	_decor.set_anchors_preset(Control.PRESET_FULL_RECT)
	_decor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.add_child(_decor)
	_root.move_child(_decor, 1)   # 遮罩之上、按钮之下
	_build_main_decor(_decor)

	# S68 T082：主菜单标题图背景层（进仓件＝resources/texture/bg/title_main.png・美术正典在 _tools 忽略区）
	# 落点＝遮罩与地窖板之上、内容层（_center）之下：铺满＋等比 COVERED（与 :41-48 地窖板同形制・⛔ 拉伸变形）
	# alpha 0.5＝与地窖板同口径（本菜单现有视觉语言＝近黑遮罩上叠半透画・⛔ 另立新阈值）
	# 守卫＝图读不出（缺件／未 import）则整块不建＋报一条 WARNING：主菜单照旧可玩・⛔ 因美术缺件而崩
	var art_tex = load("res://resources/texture/bg/title_main.png")
	if art_tex != null:
		var art := TextureRect.new()
		art.name = "TitleArt"
		art.texture = art_tex
		art.set_anchors_preset(Control.PRESET_FULL_RECT)
		art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		art.modulate = Color(1, 1, 1, 0.5)
		art.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_root.add_child(art)
		_root.move_child(art, _center.get_index())   # 地窖板之上、按钮之下（与 :97 _decor 的 move_child 同族手法）
	else:
		push_warning("menu: 主菜单标题图读不到＝背景层跳过・主菜单照旧（res://resources/texture/bg/title_main.png）")

	var hbox := HBoxContainer.new()
	hbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hbox.add_theme_constant_override("separation", 110)
	hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	_rows.add_child(hbox)

	var left := VBoxContainer.new()
	left.add_theme_constant_override("separation", 16)
	left.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hbox.add_child(left)
	var big := Label.new()
	big.text = "见痕"
	big.add_theme_font_size_override("font_size", 58)
	big.add_theme_color_override("font_color", Color(1.0, 0.86, 0.52))
	big.add_theme_color_override("font_outline_color", Color(0.10, 0.05, 0.04))
	big.add_theme_constant_override("outline_size", 10)
	left.add_child(big)
	var en := Label.new()
	en.text = "ROGUELIKE  /  六道拾痕录"
	en.add_theme_font_size_override("font_size", 16)
	en.add_theme_color_override("font_color", Color(0.74, 0.70, 0.78))
	left.add_child(en)
	var rule := ColorRect.new()
	rule.color = Color(0.95, 0.72, 0.32, 0.85)
	rule.custom_minimum_size = Vector2(320, 2)
	rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
	left.add_child(rule)
	var tag := Label.new()
	tag.text = "入六道   ·   清异常   ·   记归途"
	tag.add_theme_font_size_override("font_size", 15)
	tag.add_theme_color_override("font_color", Color(0.58, 0.56, 0.63))
	left.add_child(tag)
	# D 每日挑战：当日最佳（有记录才显示）
	var best: Dictionary = Game.daily_best_today()
	if int(best.get("layers", 0)) > 0:
		var best_label := Label.new()
		var bt := int(best.get("time", 0.0))
		best_label.text = "今日最佳：第 %d 层 · %02d:%02d" % [int(best["layers"]), int(bt / 60.0), bt % 60]
		best_label.add_theme_font_size_override("font_size", 13)
		best_label.add_theme_color_override("font_color", Color(0.6, 0.9, 0.95))
		left.add_child(best_label)
	# Sprint 17 C：每日分享码 + 最近 7 天本地榜（纯局外只读；返回真实 Label 供验渲染断言）
	build_daily_share_widgets(left)

	var right := VBoxContainer.new()
	right.add_theme_constant_override("separation", 6)   # SPR72 票1B・27.5 上裁修法：14→6（9 钮×50＋9×6＋脚注≈523≤540・钮高与文案不动）
	right.custom_minimum_size = Vector2(268, 0)
	right.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hbox.add_child(right)
	_add_main_button(right, "开始游戏", "diamond", func() -> void:
		Game.daily_mode = false
		Game.run_mode = "campaign"
		if Game.main != null and is_instance_valid(Game.main):
			Game.main.abyss_tier = 0
		start_game(), true)
	_add_main_button(right, "每日挑战", "icon_suffix", func() -> void:
		Game.daily_mode = true
		Game.run_mode = "campaign"
		if Game.main != null and is_instance_valid(Game.main):
			Game.main.abyss_tier = 0
		start_game(), false)
	# Sprint 21 C：深渊档入口（通关解锁；未解锁禁用）
	var _abyss_unlocked: bool = bool(Game.meta.get("abyss_unlocked", false))
	var _abyss_t: int = 0
	if _abyss_unlocked and Game.main != null and is_instance_valid(Game.main):
		_abyss_t = int(Game.main.abyss_tier)
	var _abyss_text: String = "深渊档 · 通关解锁"
	if _abyss_unlocked:
		_abyss_text = "深渊档 · 关" if _abyss_t <= 0 else "深渊档 · t%d" % _abyss_t
	_add_main_button(right, _abyss_text, "icon_guard", func() -> void:
		if bool(Game.meta.get("abyss_unlocked", false)):
			show_page("abyss", "main"), false)
	var _ab := right.get_child(right.get_child_count() - 1) as Button
	if _ab != null:
		_ab.disabled = not _abyss_unlocked
	_add_main_button(right, "印记", "icon_suffix", func() -> void: show_page("sigils", "main"), false)
	# S47 器选页：图标直接取起始法器的既有图标键（同一张图，⛔ 新增素材）
	_add_main_button(right, "器选", "wpn_zhushan", func() -> void: show_page("weapon_pick", "main"), false)
	_add_main_button(right, "解锁", "icon_pierce", func() -> void: show_page("unlocks", "main"), false)
	_add_main_button(right, "图鉴", "icon_codex", func() -> void: show_page("codex", "main"), false)
	_add_main_button(right, "设置", "icon_guard", func() -> void: show_page("settings", "main"), false)
	_add_main_button(right, "退出游戏", "wpn_fushe", func() -> void: get_tree().quit(), false)
	var foot := Label.new()
	foot.text = "v1.1  ·  Sprint 11  ·  按 Esc 暂停"
	foot.add_theme_font_size_override("font_size", 13)
	foot.add_theme_color_override("font_color", Color(0.60, 0.58, 0.64))
	foot.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	right.add_child(foot)


## Sprint 17 C：每日分享码 + 最近 7 天本地榜控件（纯局外只读、零 rng、零计时）。
## 返回真实 Label / LineEdit 节点供 SMOKE_DAILY_SHARE 做「验渲染」断言；探针可在脱离
## 场景树的容器上构建，避免与其它并发探针抢 _rows。不新增 PNG / ACTION_DEFS action。
func build_daily_share_widgets(parent: Node) -> Dictionary:
	var code := Game.daily_share_code()
	var share_label := Label.new()
	share_label.text = "今日分享码：" + code
	share_label.add_theme_font_size_override("font_size", 13)
	share_label.add_theme_color_override("font_color", Color(0.85, 0.78, 0.55))
	parent.add_child(share_label)

	# 状态行同时承载「近 7 日」榜单与载入失败提示（纯文本，不弹窗）
	var hist_label := Label.new()
	hist_label.text = Game.daily_history_text()
	hist_label.add_theme_font_size_override("font_size", 12)
	hist_label.add_theme_color_override("font_color", Color(0.62, 0.72, 0.68))

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	var edit := LineEdit.new()
	edit.text = code
	edit.custom_minimum_size = Vector2(188, 28)
	edit.add_theme_font_size_override("font_size", 13)
	row.add_child(edit)
	var copy_btn := Button.new()
	copy_btn.text = "复制"
	copy_btn.custom_minimum_size = Vector2(52, 28)
	copy_btn.pressed.connect(_copy_daily_share)
	row.add_child(copy_btn)
	var load_btn := Button.new()
	load_btn.text = "载入"
	load_btn.custom_minimum_size = Vector2(52, 28)
	load_btn.pressed.connect(func() -> void:
		_load_daily_share(String(edit.text).strip_edges(), hist_label))
	row.add_child(load_btn)
	parent.add_child(row)
	parent.add_child(hist_label)
	return {"share": share_label, "history": hist_label, "edit": edit}


## headless 下 DisplayServer 为 dummy，剪贴板不可用 → 跳过（同 _skip_confirm 口径）
func _copy_daily_share() -> void:
	if DisplayServer.get_name() == "headless":
		return
	DisplayServer.clipboard_set(Game.daily_share_code())


## 粘贴/载入：只接受「格式+校验位合法且为今日」的码；本地功能不联网、不改 start_run 的 rng 顺序。
## 校验失败只改状态行文本，不启动游戏、不写盘。
func _load_daily_share(code: String, status: Label) -> void:
	if not Game.daily_share_code_valid(code) or Game.daily_share_code_key(code) != Game.daily_key():
		status.text = "分享码校验失败或非今日，未载入"
		return
	Game.daily_mode = true
	start_game()


## 纯几何装饰：不新增任何 PNG / 图标 key，避开「新增图标查表导致面板崩」
func _build_main_decor(d: Control) -> void:
	var band := ColorRect.new()
	band.color = Color(0.85, 0.55, 0.20, 0.06)
	band.position = Vector2(0, 0)
	band.size = Vector2(430, 720)
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	d.add_child(band)
	for y in [64.0, 656.0]:
		var ln := ColorRect.new()
		ln.color = Color(0.92, 0.70, 0.34, 0.26)
		ln.position = Vector2(90, y)
		ln.size = Vector2(1100, 1)
		ln.mouse_filter = Control.MOUSE_FILTER_IGNORE
		d.add_child(ln)
	var sep := ColorRect.new()
	sep.color = Color(0.92, 0.70, 0.34, 0.32)
	sep.position = Vector2(700, 205)
	sep.size = Vector2(1, 310)
	sep.mouse_filter = Control.MOUSE_FILTER_IGNORE
	d.add_child(sep)
	for i in 5:
		var r := ColorRect.new()
		var sz := 26.0 - i * 3.5
		r.color = Color(0.95, 0.72, 0.32, 0.17 - i * 0.026)
		r.size = Vector2(sz, sz)
		r.pivot_offset = Vector2(sz / 2.0, sz / 2.0)
		r.rotation = PI / 4.0
		r.position = Vector2(112 + i * 34, 150 + i * 12)
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		d.add_child(r)
	for i in 5:
		var r2 := ColorRect.new()
		var sz2 := 22.0 - i * 3.0
		r2.color = Color(0.95, 0.72, 0.32, 0.15 - i * 0.023)
		r2.size = Vector2(sz2, sz2)
		r2.pivot_offset = Vector2(sz2 / 2.0, sz2 / 2.0)
		r2.rotation = PI / 4.0
		r2.position = Vector2(1090 - i * 30, 570 - i * 10)
		r2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		d.add_child(r2)


## 开局按钮：带图标 + 统一尺寸；图标复用 §5.1 三段 resolver（解析不出就留白而非崩）
func _add_main_button(parent: Node, text: String, icon_key: String, cb: Callable, primary: bool) -> void:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(268, 50)
	b.add_theme_font_size_override("font_size", 19)
	var t := meta_icon(icon_key)
	if t != null and t != Assets.white_tex:
		b.icon = t
	if primary:
		b.add_theme_color_override("font_color", Color(1.0, 0.90, 0.60))
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.26, 0.19, 0.10, 0.96)
		sb.border_color = Color(0.95, 0.72, 0.32)
		sb.set_border_width_all(2)
		sb.set_corner_radius_all(4)
		b.add_theme_stylebox_override("normal", sb)
		var hov: StyleBoxFlat = sb.duplicate()
		hov.bg_color = Color(0.38, 0.28, 0.13, 0.98)
		hov.border_color = Color(1.0, 0.85, 0.45)
		b.add_theme_stylebox_override("hover", hov)
		var prs: StyleBoxFlat = sb.duplicate()
		prs.bg_color = Color(0.44, 0.32, 0.14, 1.0)
		b.add_theme_stylebox_override("pressed", prs)
	b.pressed.connect(cb)
	parent.add_child(b)


## 切页：main / settings / pause / unlocks / ""（隐藏）
func show_page(page: String, back := "") -> void:
	_close_confirm()
	_capturing_action = ""   # 切页放弃未完成的按键捕获
	_page = page
	# 切页先把 hud 的构筑详情块收回它的隐形抽屉：只有 pause 页借它，⛔ 渗到设置／主菜单等其它页
	_hud_build(false)
	if back != "":
		_back_page = back
	for c in _rows.get_children():
		# 先隐藏再释放：queue_free 延迟到帧末，否则同帧内旧按钮仍可点（重复购买）
		c.visible = false
		c.queue_free()
	if _decor != null and is_instance_valid(_decor):
		_decor.queue_free()
	_decor = null
	# S68 T082：标题图层随页释放（⛔ 加成员变量＝会动 :68 等在册指针・故按名取・与上面 _decor 同族手法）
	# S71 票1A：k2 同形撞名病修——queue_free 帧末才放名牌・同帧再进 main 重建时新 TitleArt 会撞名被自动改名
	#   ⇒ 按名取第二投失踪。照 PageArt 修法先 remove_child 腾名牌再释放（⛔ 动视觉：alpha 0.5/COVERED/z 序照旧）。
	var old_art := _root.get_node_or_null("TitleArt")
	if old_art != null and is_instance_valid(old_art):
		old_art.visible = false
		_root.remove_child(old_art)
		old_art.queue_free()
	# S70 票1A：页级背景层（codex／weapon_pick・进仓件 codex_bg.png／loadout_bg.png）。
	# 同 S68 TitleArt 形制：按名取＋queue_free（⛔ 加成员变量＝动在册指针）、落点 _center 之前地窖板之上；
	#   缺件守卫＝load 不到整块不建＋一条 WARNING・页照旧可玩・⛔ ERROR。
	# ⚠ k2 实测病例（S71 票1A 已把上方 TitleArt 同病同修）：queue_free 帧末才放名牌・同帧 add_child 新件会撞名被自动改名
	#   ⇒ 第二次进 codex/weapon_pick 就取不到 PageArt。故先 remove_child 腾名牌再 queue_free。
	var old_page := _root.get_node_or_null("PageArt")
	if old_page != null and is_instance_valid(old_page):
		old_page.visible = false
		_root.remove_child(old_page)
		old_page.queue_free()
	if page == "codex" or page == "weapon_pick":
		var pg_name := "codex_bg" if page == "codex" else "loadout_bg"
		var pg_tex = load("res://resources/texture/bg/%s.png" % pg_name)
		if pg_tex != null:
			var pg := TextureRect.new()
			pg.name = "PageArt"
			pg.texture = pg_tex
			pg.set_anchors_preset(Control.PRESET_FULL_RECT)
			pg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			pg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
			pg.modulate = Color(1, 1, 1, 0.5)
			pg.mouse_filter = Control.MOUSE_FILTER_IGNORE
			_root.add_child(pg)
			_root.move_child(pg, _center.get_index())   # 地窖板之上、内容之下（与 :122 TitleArt 同族手法）
		else:
			push_warning("menu: 页背景图读不到＝背景层跳过（res://resources/texture/bg/%s.png）" % pg_name)
	# 每次切页复位通用骨架：只有 main 临时改成左右分栏
	_shade.color = Color(0.05, 0.04, 0.07, 0.93)
	_title.visible = true
	_title.add_theme_font_size_override("font_size", 40)
	_center.set_anchors_preset(Control.PRESET_CENTER)
	# set_anchors_preset 默认 keep_offsets=false：从 main 的 FULL_RECT 切回 CENTER 时
	# 会补偿 offsets 把容器留在全屏尺寸，导致其他页按钮被拉成 100% 宽、内容左移。
	# 必须硬复位成 _ready() 的初始 offsets，让 grow BOTH 重新按内容最小尺寸居中。
	_center.offset_left = 0
	_center.offset_top = 0
	_center.offset_right = 0
	_center.offset_bottom = 0
	_center.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_center.grow_vertical = Control.GROW_DIRECTION_BOTH
	_center.alignment = BoxContainer.ALIGNMENT_BEGIN
	_rows.add_theme_constant_override("separation", 12)
	_root.visible = page != ""
	# S69 票2 续做②（主窗核验件 §二 路 (ii)・候处5 裁「main 须修」）：main 页**豁免滚动壳**。
	# 量具现读（d1・MAINCHK 段）：main 的 `_center` 是 FULL_RECT（960 宽）⇒ 壳被拉成 960，
	# 而 ScrollContainer 在 SCROLL_MODE_DISABLED 下**不把子件拉满壳宽**⇒ `_rows` 只拿到自己的最小宽 698 且落在 x=0
	# ⇒ main 的 hbox（EXPAND_FILL＋ALIGNMENT_CENTER）零余量⇒整页左移左裁（主窗 r2_main 目视：「见痕」被左缘裁半）。
	# 故 main 把 `_rows` 直挂回 `_center`（＝E2 前原样・核验件明许「接受上行 27.5 裁」），壳让位藏起；其余页照旧回壳内。
	# ⛔ 动 `_rows` 的子件（裁④ 明禁 reparent 行・F2 在册）⇒ 只搬 `_rows` 自己；⛔ 删 `_ready` 那两枚 add_child（S3 在册）。
	_set_scroll_shell(page == "main")
	if page == "main":
		_build_main_page()
		_fit_rows_scroll()
		return
	match page:
		"settings":
			_title.text = "设置"
			_build_settings()
			_add_button("返回", func() -> void: show_page(_back_page))
		"pause":
			_title.text = "暂停"
			# HUD B（作者 12-11 点单）：构筑详情进**本页**，⛔ 新增入口、⛔ 受击弹出。
			# 挂在 `_center` 而非 `_rows`：`_rows` 每次切页被 `queue_free`（见上面清场注释），
			# 块体是 hud 建并持有的（`Game.main.hud._xxx` 是探针读数口），跟着死就断闸。
			_hud_build(true)
			_add_button("继续", func() -> void: Game.main.toggle_pause())
			_add_button("设置", func() -> void: show_page("settings", "pause"))
			_add_button("回主菜单", func() -> void: show_page("quit_confirm", "pause"))
		"quit_confirm":
			_title.text = "退出本局？"
			var est := 0
			if Game.main != null and is_instance_valid(Game.main) and Game.main.has_method("quit_estimate"):
				est = Game.main.quit_estimate()
			var tip := Label.new()
			tip.text = "主动退出不结算，本局将损失约 %d 结晶" % est
			tip.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			_rows.add_child(tip)
			_add_button("确认退出", func() -> void: Game.main.to_main_menu())
			_add_button("取消", func() -> void: show_page("pause"))
		"unlocks":
			_title.text = "解锁"
			_build_unlocks()
			_add_button("返回", func() -> void: show_page(_back_page))
		"sigils":
			_title.text = "地窖印记"
			_build_sigils()
			_add_button("返回", func() -> void: show_page(_back_page))
		"codex":
			_title.text = "地窖图鉴"
			_build_codex()
			_add_button("返回", func() -> void: show_page(_back_page))
		"abyss":
			_title.text = "深渊档"
			_build_abyss()
			_add_button("返回", func() -> void: show_page(_back_page))
		"weapon_pick":
			_title.text = "器选"
			_build_weapon_pick()
			_add_button("返回", func() -> void: show_page(_back_page))
		_:
			_title.text = ""
	# 每页建完即按内容高拟合壳高（⛔ 等帧：show_page 是同步口径・调用方当趟就读得到）
	_fit_rows_scroll()


## S69 票2 E2（裁④・采 (c) 页级滚动）：按本页内容高给 `_rscroll` 设壳高——
## 短页＝内容高（壳不冒滚条⇒居中观感不变）；长页＝封顶到可见矩形余量（封顶可滚）。
## 余量＝`_center` 的 min 高减滚动器自己的 min 高＝标题＋分隔（＋暂停页借用的 hud 块）——一律现读，⛔ 手抄常数。
## 旧行是 `visible=false`＋`queue_free()`（帧末才真删），但 Godot 的 BoxContainer min 高**不含**不可见子件
## （本窗量具已同引擎标定：隐藏＋待释放后同步读＝只剩可见子件）⇒ 这里同步读到的就是本页内容高。
## 预算 ≤0（标题＋hud 已吃满可见高）时退回内容高＝改前形制，⛔ 把壳压成 0 高让整页变空。
func _fit_rows_scroll() -> void:
	if _rscroll == null or _rows == null or _center == null:
		return
	if _rows.get_parent() != _rscroll:
		return  # main 页豁免滚动壳（续做② 路 (ii)）⇒ 壳不参与拟合・`_rows` 也不在壳里
	var vh: float = get_viewport().get_visible_rect().size.y
	var over: float = _center.get_combined_minimum_size().y - _rscroll.get_combined_minimum_size().y
	var cap: float = vh - over
	var content: float = _rows.get_combined_minimum_size().y
	if cap <= 0.0:
		cap = content
	_rscroll.custom_minimum_size = Vector2(0.0, minf(content, cap))


## S69 票2 续做②（主窗核验件 §二 路 (ii)）：滚动壳的**页级归属**——main 豁免（`_rows` 直挂 `_center`）、其余页进壳。
## 为什么另起函数而不是在 `_ready` 分岔：壳是 `_ready` 一次建成的通用骨架，分岔会让 `_rows` 有两个建点（F3 在册＝只建一次）。
## 形制约束：只搬 `_rows` 自己（`Node.reparent`）⇒ ⛔ 碰它的子件（裁④ 明禁 reparent 行）；
## ⛔ 落 S3／F2 在册的那两枚 add_child 字面（`_center` 收 `_rows` 那枚、`_rows` 收子件那枚）⇒ 会把静态尺判红；页名只在此一处判。
func _set_scroll_shell(exempt: bool) -> void:
	if _rscroll == null or _rows == null or _center == null:
		return
	var host: Control = _center if exempt else _rscroll
	if _rows.get_parent() == host:
		return
	_rows.reparent(host)
	_rscroll.visible = not exempt


## HUD B（作者 12-11 点单）：把 hud 的「构筑详情」块借到暂停页，成对搬回不复制。
## `hud` 在 game_main.gd:94 声明为 CanvasLayer，跨脚本取不到它的静态类型 ⇒ 走 has_method 动态调；
## 局未开（hud 还没建）或块已随局释放 ⇒ 静默跳过，⛔ 让暂停页因此报错。
## 落点＝`_center` 索引 1（标题之下、按钮列之上）：`_rows` 每次切页被 queue_free，块体是 hud 持有的。
func _hud_build(on: bool) -> void:
	if Game.main == null or not is_instance_valid(Game.main):
		return
	var h: Variant = Game.main.hud
	if h == null or not is_instance_valid(h):
		return
	if on:
		if h.has_method("attach_build_details"):
			h.attach_build_details(_center, 1)
	elif h.has_method("detach_build_details"):
		h.detach_build_details()


## Sprint 13 C：地窖图鉴页——只读沉淀（已遇/已发现/已击败 + 上局复盘）。
## 平行页：不读不写 meta.gd UNLOCKS（冻结规格 v2.10）
func _build_codex() -> void:
	var lr: Dictionary = Game.codex.get("last_run", {})
	# Sprint 24 B：三刻度交叉陈述——发现度档只读派生自 codex_boons()（零字段零写盘、
	# 纯展示零数值回注、不入分母不调 mark_codex——P0 自激红线延续）；分母单源 CODEX_BOONS.size()。
	# 词族 T1：前缀「发现度 · 」不复用既有「本局誓约 / 上局誓约 / 连绩 · / 上局连绩 · 」；
	# 状态标签非攻略——禁「建议 / 最优 / 优先 / 划算」等评价词（探针负向对照）
	var boons: Dictionary = Game.codex_boons()
	var boon_seg := ""
	if boons.size() > 0:
		boon_seg = "发现度 · %d/%d 档" % [boons.size(), Data.CODEX_BOONS.size()]
	var streak_seg := ""
	var s_oath: Dictionary = lr.get("oath", {})
	var skey = lr.get("oath_streak", null)
	# Sprint 24 订正③：判据与独立连绩行统一——oath 非空 + done 决定「N 局 / 断了」，
	# H=0（oath 空）→ 段为空（复盘行不含连绩段，与独立行「不创建」同语义）
	if not s_oath.is_empty() and skey != null and (skey is int or skey is float):
		streak_seg = ("连绩 · %d 局" % maxi(int(skey), 0)) if bool(s_oath.get("done", false)) else "连绩 · 断了"
	var replay := Label.new()
	if lr.is_empty():
		replay.text = "上局复盘：暂无记录（完成一局后生成）"
	else:
		var t := int(lr.get("time", 0.0))
		replay.text = "上局复盘 · 最深 %d 层 · 击杀 %d · 残响 %d · 用时 %d:%02d · 得分 %d" % [
			int(lr.get("max_floor", 0)), int(lr.get("kills", 0)), int(lr.get("diamonds", 0)),
			t / 60, t % 60, int(lr.get("score", 0))]
		# Sprint 24 B：交叉陈述——既有行内追加只读文本（原文本一字不改、子串保留）；
		# 空段条件跳过（达成 0 档不显「0/4」——S24 空判精神）
		if streak_seg != "":
			replay.text += " ｜ " + streak_seg
		if boon_seg != "":
			replay.text += " ｜ " + boon_seg
	replay.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	replay.add_theme_font_size_override("font_size", 15)
	replay.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))
	_rows.add_child(replay)
	# Sprint 16 A/B：誓约兑现 + 抉择回声（只读 last_run 平行字段，纯展示零数值）
	var oath: Dictionary = lr.get("oath", {})
	if not oath.is_empty():
		var ol := Label.new()
		var omark := "已兑现" if bool(oath.get("done", false)) else "未兑现"
		ol.text = "本局誓约 · %s「%s」%s（%d/%d）" % [String(oath.get("name", "")),
			String(oath.get("desc", "")), omark, int(oath.get("cur", 0)), int(oath.get("need", 0))]
		ol.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		ol.add_theme_font_size_override("font_size", 14)
		ol.add_theme_color_override("font_color",
			Color(0.6, 0.95, 0.7) if bool(oath.get("done", false)) else Color(0.72, 0.75, 0.82))
		_rows.add_child(ol)
	# Sprint 23 B：连绩行（H=1 的局才创建——沿用「oath 空 → 行不创建」范式；键缺失/坏值不创建）。
	# 前缀「连绩 · 」不复用既有「本局誓约 / 上局誓约」（T1 用词区分）；I1/I2 由 f 保证：
	# done=true ⇒ streak ≥ 1 显「N 局」；done=false ⇒ streak == 0 显「断了」
	var streak_v = lr.get("oath_streak", null)
	if not oath.is_empty() and streak_v != null and (streak_v is int or streak_v is float):
		var s_done := bool(oath.get("done", false))
		var s_next := maxi(int(streak_v), 0)
		var sl := Label.new()
		sl.text = ("连绩 · %d 局" % s_next) if s_done else "连绩 · 断了"
		if boon_seg != "":
			sl.text += " ｜ " + boon_seg   # Sprint 24 B：交叉陈述（原文本子串保留，零新增控件/颜色通道）
		sl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sl.add_theme_font_size_override("font_size", 14)
		sl.add_theme_color_override("font_color",
			Color(0.6, 0.95, 0.7) if s_done else Color(0.72, 0.75, 0.82))
		_rows.add_child(sl)
	# Sprint 24 B：发现度档独立行（达成档数 0 → 整个 Label 不创建，非建后隐藏——S24 空判）
	if boons.size() > 0:
		var bl := Label.new()
		bl.text = boon_seg
		bl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		bl.add_theme_font_size_override("font_size", 14)
		bl.add_theme_color_override("font_color", Color(0.78, 0.82, 0.9))
		_rows.add_child(bl)
	# Sprint 63 票2①：已得增益名行（S60 补词接 UI・只读显示）——新前缀词族「已得增益 · 」，
	# ⛔ 撞「发现度 · 」（上方 3267/3268 逐字锁走 _scan_codex_label 首匹配）・⛔ 复用「连绩 · ／本局誓约／上局复盘」；
	# 名一律现读 codex_boons() 的 value 的 name 字段（分母单源 CODEX_BOONS・⛔ 手抄四枚名）；
	# 达成 0 档 ⇒ 整行不创建（沿用 S24 空判范式）・⛔ 新 kind／⛔ 写盘／⛔ 调 mark_codex／⛔ 评价词。
	if boons.size() > 0:
		var bnames := []
		for bid in boons:
			var bv: Dictionary = boons[bid]
			var nm := String(bv.get("name", ""))
			if nm != "":
				bnames.append(nm)
		if not bnames.is_empty():
			var bnl := Label.new()
			bnl.text = "已得增益 · " + "／".join(bnames)
			bnl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			bnl.add_theme_font_size_override("font_size", 14)
			bnl.add_theme_color_override("font_color", Color(0.78, 0.82, 0.9))
			_rows.add_child(bnl)
	var echo: Dictionary = lr.get("echo", {})
	if int(echo.get("count", 0)) > 0:
		var names := []
		for cid3 in echo.get("choices", []):
			names.append(String(Data.SHRINE_OFFERS.get(String(cid3), {}).get("name", cid3)))
		var el := Label.new()
		el.text = "抉择回声 · %s：%s" % [String(echo.get("tag", "")), " → ".join(names)]
		el.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		el.add_theme_font_size_override("font_size", 13)
		el.add_theme_color_override("font_color", Color(0.78, 0.82, 0.9))
		_rows.add_child(el)

	var boss_total := Data.codex_bosses_total()   # Sprint 14 A：分母单源（ENEMIES 真 Boss + 2 主题 Boss）
	_codex_section("enemies", "已遇敌人", Data.ENEMIES.size(),
		func(id: String) -> String: return String(Data.ENEMIES[id].get("name", id)))
	_codex_section("bosses", "已击败 Boss", boss_total,
		func(id: String) -> String:
			# 显示名单源：主题 Boss 中文名优先（不在 ENEMIES，防英文 id 直出），普通 Boss 走 ENEMIES
			if Data.CODEX_BOSS_NAMES.has(id):
				return String(Data.CODEX_BOSS_NAMES[id])
			return String(Data.ENEMIES[id].get("name", id)))
	_codex_section("relics", "已见遗物", RelicsRef.POOL.size(),
		func(id: String) -> String:
			for r in RelicsRef.POOL:
				if String(r["id"]) == id:
					return String(r.get("name", id))
			return id)
	_codex_section("suffixes", "已获词缀", Data.RELIC_SUFFIXES.size(),
		func(id: String) -> String: return String(Data.RELIC_SUFFIXES[id].get("name", id)))
	var theme_names := {}
	for k in Data.FLOOR_THEMES:
		theme_names[String(Data.FLOOR_THEMES[k]["rule"])] = String(Data.FLOOR_THEMES[k]["name"])
	_codex_section("themes", "已历主题", Data.FLOOR_THEMES.size(),
		func(id: String) -> String: return String(theme_names.get(id, id)))
	# Sprint 19 A：第六类「已行抉择」——分母单源取 SHRINE_OFFERS 表长（不硬编码 10），
	# 显示名取 name 字段并 .get 兜底（防未知 id 直出英文）。灰字恒显逻辑与此处零耦合。
	_codex_section("shrine", "已行抉择", Data.SHRINE_OFFERS.size(),
		func(id: String) -> String: return String(Data.SHRINE_OFFERS.get(String(id), {}).get("name", id)))


func _codex_section(kind: String, title: String, total: int, name_of: Callable) -> void:
	var arr: Array = Game.codex.get(kind, [])
	var head := Label.new()
	head.text = "%s %d / %d" % [title, arr.size(), total]
	head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	head.add_theme_font_size_override("font_size", 16)
	head.add_theme_color_override("font_color", Color(0.6, 0.9, 0.95))
	_rows.add_child(head)
	# Sprint 15 C：进度条可视化（纯 UI 零 rng 零 E1）
	if total > 0:
		var bar := ProgressBar.new()
		bar.max_value = total
		bar.value = arr.size()
		bar.show_percentage = false
		bar.custom_minimum_size = Vector2(560, 6)
		bar.modulate = Color(0.5, 0.9, 0.75)
		_rows.add_child(bar)
	var parts := []
	for id in arr:
		parts.append(String(name_of.call(String(id))))
	var body := Label.new()
	var undiscovered: int = total - arr.size()
	if parts.size() > 0:
		body.text = "　" + "、".join(parts) + (("　（未发现 %d）" % undiscovered) if undiscovered > 0 else "")
	else:
		body.text = "　（尚未发现 %d 项）" % total if total > 0 else "　（尚未发现）"
	body.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.custom_minimum_size = Vector2(560, 0)
	body.add_theme_font_size_override("font_size", 13)
	body.add_theme_color_override("font_color",
		Color(0.78, 0.82, 0.9) if parts.size() > 0 else Color(0.5, 0.52, 0.58))
	_rows.add_child(body)
	# Sprint 16 D：地窖低语展开（已发现条目附见痕手记，纯文本零 rng）。
	# Sprint 19 QA 收口（§九-3 独立批次兑现）：多条手记由无分隔直拼改为**逐条一行**——
	# 每条自带句号可断句，分行后满格 10 条也不会黏成一坨（既有 themes 8 条同形态同步受益）
	var flavor_parts := []
	for id2 in arr:
		var fv := String(Data.FLAVOR.get(kind + "/" + String(id2), ""))
		if fv != "":
			flavor_parts.append(fv)
	if flavor_parts.size() > 0:
		var flavor := "　".join(PackedStringArray(flavor_parts))
		var fl_l := Label.new()
		fl_l.text = "　手记：" + flavor
		fl_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		fl_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		fl_l.custom_minimum_size = Vector2(560, 0)
		fl_l.add_theme_font_size_override("font_size", 12)
		fl_l.add_theme_color_override("font_color", Color(0.62, 0.66, 0.72))
		_rows.add_child(fl_l)


func _build_settings() -> void:
	_add_slider("主音量", "master")
	_add_slider("BGM 音量", "bgm")
	_add_slider("音效音量", "sfx")
	_add_slider("屏幕震动", "shake")
	_add_toggle("精简 HUD", "compact_hud")
	_add_option("分辨率", "resolution", Game.RESOLUTION_PRESETS, Game.RESOLUTION_PRESETS)
	_add_option("窗口模式", "window_mode", [0, 1, 2], Game.WINDOW_MODES)
	_add_option("HUD 字号", "ui_font", ["0", "1", "2"], ["小", "标准", "大"])
	_add_binding_section()


## 按键重绑定：每动作一行「名称 | 当前键」，点击进入捕获态
func _add_binding_section() -> void:
	var head := Label.new()
	head.text = "按键设置 —— 点击后按新键（Esc 取消，冲突会被拒绝）"
	head.add_theme_font_size_override("font_size", 14)
	head.add_theme_color_override("font_color", Color(0.75, 0.75, 0.8))
	_rows.add_child(head)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(430, 208)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_rows.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 4)
	scroll.add_child(list)

	_bind_buttons.clear()
	for action in Assets.ACTION_DEFS:
		var def: Dictionary = Assets.ACTION_DEFS[action]
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		list.add_child(row)
		var l := Label.new()
		l.text = str(def["name"])
		l.custom_minimum_size = Vector2(110, 0)
		l.add_theme_font_size_override("font_size", 15)
		row.add_child(l)
		var b := Button.new()
		b.text = Assets.action_label(action)
		b.custom_minimum_size = Vector2(230, 26)
		b.add_theme_font_size_override("font_size", 14)
		row.add_child(b)
		_bind_buttons[action] = b
		b.pressed.connect(func() -> void: _start_capture(action))

	var reset := Button.new()
	reset.text = "恢复默认按键"
	reset.custom_minimum_size = Vector2(150, 30)
	reset.pressed.connect(func() -> void:
		Assets.reset_bindings()
		Game.save_settings()
		_refresh_bind_buttons()
		Game.flash_toast("按键已恢复默认"))
	_rows.add_child(reset)


func _refresh_bind_buttons() -> void:
	for action in _bind_buttons:
		var b: Button = _bind_buttons[action]
		if is_instance_valid(b):
			b.text = Assets.action_label(action)


func _start_capture(action: String) -> void:
	_capturing_action = action
	_capture_start_frame = Engine.get_process_frames()
	var b: Button = _bind_buttons[action]
	b.text = "按任意键…（Esc 取消）"


func _end_capture() -> void:
	_capturing_action = ""
	_refresh_bind_buttons()


## 捕获态吞掉所有按键/鼠标按下事件：Esc 取消，其余尝试重绑定。
## 用 _input 而非 _unhandled_input：必须先于 hud 的 Esc 暂停处理生效。
func _input(event: InputEvent) -> void:
	if _capturing_action == "":
		return
	var pressed: InputEvent = null
	if event is InputEventKey and event.pressed and not event.echo:
		pressed = event
	elif event is InputEventMouseButton and event.pressed:
		pressed = event
	if pressed == null:
		return
	get_viewport().set_input_as_handled()
	# 发起点击的同一连击（按下/释放残波）忽略
	if Engine.get_process_frames() - _capture_start_frame <= 2:
		return
	var action := _capturing_action
	if pressed is InputEventKey and pressed.physical_keycode == KEY_ESCAPE:
		_end_capture()
		return
	var err: String = Assets.rebind_action(action, pressed)
	if err == "":
		Game.save_settings()
		Game.flash_toast("%s → %s" % [Assets.ACTION_DEFS[action]["name"], Assets.event_label(pressed)])
		_end_capture()
		return
	# 冲突/拒绝：按钮上闪提示 1.4 秒后还原
	var b: Button = _bind_buttons[action]
	b.text = "✗ %s" % err
	_end_capture()
	Game.safe_delay(1.4, self, true, func() -> void:
		if _capturing_action == "" and is_instance_valid(b):
			_refresh_bind_buttons())


## SMOKE_REBIND=1：无头自测——重绑/冲突拒绝/类型禁用/存档往返/恢复默认，结论走 Dev.check
func _rebind_selftest() -> void:
	# 1) 合法重绑 move_up -> T
	var err1: String = Assets.rebind_action("move_up", Assets.event_from_code("k:84"))
	Dev.check(err1 == "", "rebind", "重绑 move_up→T：%s" % ("成功" if err1 == "" else err1))
	# 2) 冲突拒绝：move_down → T（已被 move_up 占用）
	var err2: String = Assets.rebind_action("move_down", Assets.event_from_code("k:84"))
	Dev.check(err2 == "上移", "rebind", "冲突拒绝 move_down→T（占用者=%s）" % err2)
	# 3) 类型禁用：move_up 不接受鼠标
	var err3: String = Assets.rebind_action("move_up", Assets.event_from_code("m:1"))
	Dev.check(err3 == "此动作不接受鼠标", "rebind", "move_up 拒鼠标（%s）" % err3)
	# 4) 存档往返
	Game.save_settings()
	var cfg := ConfigFile.new()
	cfg.load("user://settings.cfg")
	var saved: Dictionary = cfg.get_value("bindings", "map", {})
	Dev.check(str(saved.get("move_up", "")) == "k:84", "rebind", "存档含 move_up=k:84")
	# 5) 读档恢复
	Assets.reset_bindings()
	Game.load_settings()
	var evs := InputMap.action_get_events("move_up")
	Dev.check(evs.size() > 0 and Assets.event_code(evs[0]) == "k:84", "rebind", "读档恢复 move_up=T")
	# 6) 恢复默认并回存
	Assets.reset_bindings()
	Game.save_settings()
	Dev.check(Assets.action_label("move_up") == "W/↑", "rebind", "恢复默认 W/↑")
	print("[SMOKE-REBIND] done")


## 地窖印记页（Sprint 11 C）：shards 余额 + 解锁/携带（每局 1 枚，run 开始前注入）
func _build_sigils() -> void:
	var balance := Label.new()
	balance.text = "地窖碎片：%d（局末按到达层数结算）" % int(Game.sigils["shards"])
	balance.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	balance.add_theme_font_size_override("font_size", 20)
	balance.add_theme_color_override("font_color", Color(0.6, 0.9, 0.95))
	_rows.add_child(balance)
	# Sprint 18 阶段二 C：上局誓约一行（**纯只读展示**——不调 save_codex / set_codex_last_run，
	# 不调 mark_codex，不进任何发现集与分母，不读写 Game.rng）。数据源与 _build_codex() 的
	# 「本局誓约」同源，但词必须区分：图鉴页是事后复盘（本局），印记页是"开局带哪枚"的决策位（上局）。
	# oath 为空或 name 为空 → **整个 Label 不创建**（不建了再隐藏，省一层节点）。
	var last_oath: Dictionary = Game.codex.get("last_run", {}).get("oath", {})
	if not last_oath.is_empty() and String(last_oath.get("name", "")) != "":
		var odone: bool = bool(last_oath.get("done", false))
		var ol := Label.new()
		ol.text = "上局誓约 · %s「%s」%s（%d/%d）" % [String(last_oath.get("name", "")),
			String(last_oath.get("desc", "")), "已兑现" if odone else "未兑现",
			int(last_oath.get("cur", 0)), int(last_oath.get("need", 0))]
		ol.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		ol.add_theme_font_size_override("font_size", 14)
		ol.add_theme_color_override("font_color",
			Color(0.6, 0.95, 0.7) if odone else Color(0.72, 0.75, 0.82))
		_rows.add_child(ol)
	# Sprint 23 B：上局连绩（印记页决策位——与「上局誓约」同源同规则；词族 T1 区分，
	# 绝不复用「上局誓约」前缀）。连绩纯展示、零数值回注、不入任何分母（S22 boon 红线延续）
	var sigil_streak = Game.codex.get("last_run", {}).get("oath_streak", null)
	if not last_oath.is_empty() and sigil_streak != null and (sigil_streak is int or sigil_streak is float):
		var s2_done := bool(last_oath.get("done", false))
		var s2_next := maxi(int(sigil_streak), 0)
		var sl2 := Label.new()
		sl2.text = ("上局连绩 · %d 局" % s2_next) if s2_done else "上局连绩 · 断了"
		sl2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sl2.add_theme_font_size_override("font_size", 14)
		sl2.add_theme_color_override("font_color",
			Color(0.6, 0.95, 0.7) if s2_done else Color(0.72, 0.75, 0.82))
		_rows.add_child(sl2)
	var eq_name := "无"
	if String(Game.sigils["equipped"]) != "" and Data.SIGILS.has(String(Game.sigils["equipped"])):
		eq_name = String(Data.SIGILS[String(Game.sigils["equipped"])]["name"])
	var eq_label := Label.new()
	eq_label.text = "当前携带：%s（每局 1 枚，开局时注入）" % eq_name
	eq_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	eq_label.add_theme_font_size_override("font_size", 14)
	eq_label.add_theme_color_override("font_color", Color(0.78, 0.62, 1.0))
	_rows.add_child(eq_label)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(560, 280)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_rows.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 6)
	scroll.add_child(list)

	for id in Data.SIGILS:
		_add_sigil_row(list, String(id))


func _add_sigil_row(parent: Node, id: String) -> void:
	var def: Dictionary = Data.SIGILS[id]
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	parent.add_child(row)
	var ic := TextureRect.new()
	ic.texture = Assets.g("icon_suffix")
	ic.custom_minimum_size = Vector2(24, 24)
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	row.add_child(ic)
	var info := VBoxContainer.new()
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info.add_theme_constant_override("separation", 2)
	row.add_child(info)
	var nm := Label.new()
	nm.text = String(def["name"])
	nm.add_theme_font_size_override("font_size", 16)
	info.add_child(nm)
	var ds := Label.new()
	ds.text = String(def["desc"])
	ds.add_theme_font_size_override("font_size", 12)
	ds.add_theme_color_override("font_color", Color(0.72, 0.72, 0.78))
	info.add_child(ds)

	var unlocked: bool = (Game.sigils["unlocked"] as Array).has(id)
	var equipped: bool = String(Game.sigils["equipped"]) == id
	var b := Button.new()
	b.custom_minimum_size = Vector2(170, 32)
	if equipped:
		b.text = "已携带（卸下）"
		b.pressed.connect(func() -> void:
			Game.equip_sigil("")
			show_page("sigils", _back_page))
	elif unlocked:
		b.text = "携带"
		b.pressed.connect(func() -> void:
			Game.equip_sigil(id)
			show_page("sigils", _back_page))
	else:
		var cost := int(def["cost"])
		b.text = "解锁（%d 碎片）" % cost
		b.disabled = int(Game.sigils["shards"]) < cost
		b.pressed.connect(func() -> void:
			if Game.unlock_sigil(id):
				Game.equip_sigil(id)
			show_page("sigils", _back_page))
	row.add_child(b)


## 解锁页：结晶余额 + 解锁列表（可滚动，防节点多时溢出屏幕）
func _build_unlocks() -> void:
	_unlock_icons_ok = 0
	var balance := Label.new()
	balance.text = "结算结晶：%d" % Game.meta_crystals()
	balance.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	balance.add_theme_font_size_override("font_size", 20)
	balance.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))
	_rows.add_child(balance)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(560, 330)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_rows.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 6)
	scroll.add_child(list)

	for id in Meta.unlock_ids():
		_add_unlock_row(list, String(id))
	if OS.get_environment("SMOKE") != "":
		print("[SMOKE-META] unlock page rows=%d balance=%d" % [
			Meta.unlock_ids().size(), Game.meta_crystals()])
		print("[SMOKE-META-EXTRA] unlock icons resolved=%d/%d" % [
			_unlock_icons_ok, Meta.unlock_ids().size()])
		Dev.check(_unlock_icons_ok == Meta.unlock_ids().size(), "meta",
			"解锁页图标白框：仅 %d/%d 解析成功" % [
				_unlock_icons_ok, Meta.unlock_ids().size()])
	# 带窗口视觉走查：显式开关下展开一次确认框供 SMOKE_SHOTS 截图（不实际购买）
	if OS.get_environment("SMOKE_MENU") != "" and OS.get_environment("SMOKE_UI_CONFIRM") != "" \
			and DisplayServer.get_name() != "headless":
		var ids := Meta.unlock_ids()
		if not ids.is_empty():
			_open_unlock_confirm(String(ids[0]))


## §5.1 图标三段 resolver：顺序不能反
## ① ICON_RECTS 原图集 → ② generated 直名 → ③ generated/icon_<k>
func meta_icon(k: String) -> Texture2D:
	if Assets.ICON_RECTS.has(k):
		return Assets.icon(k)
	var t := Assets.g(k)
	if t:
		return t
	return Assets.g("icon_" + k)


## 一行解锁项：图标 / 名称 / 描述 / 状态 / 解锁按钮
func _add_unlock_row(parent: Node, id: String) -> void:
	var n: Dictionary = Meta.node(id)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	parent.add_child(row)

	var t := meta_icon(String(n.get("icon", id)))
	if t != null and t != Assets.white_tex:
		_unlock_icons_ok += 1
	else:
		Dev.warn("meta", "解锁页图标解析失败（静默白框）：%s" % id)
	var tex: Texture2D = t if t != null else Assets.white_tex
	var icon_rect := TextureRect.new()
	icon_rect.texture = tex
	icon_rect.custom_minimum_size = Vector2(32, 32)
	icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(icon_rect)

	var name_l := Label.new()
	name_l.text = String(n.get("name", id))
	name_l.custom_minimum_size = Vector2(110, 0)
	name_l.add_theme_font_size_override("font_size", 17)
	row.add_child(name_l)

	var desc := Label.new()
	desc.text = String(n.get("desc", ""))
	desc.custom_minimum_size = Vector2(240, 0)
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.add_theme_font_size_override("font_size", 13)
	desc.add_theme_color_override("font_color", Color(0.78, 0.78, 0.84))
	row.add_child(desc)

	var cost := int(n.get("cost", 0))
	var owned := Game.meta_is_unlocked(id)
	var req_ok := true
	for r in n.get("requires", []):
		if not Game.meta_is_unlocked(String(r)):
			req_ok = false
	var state := Label.new()
	state.custom_minimum_size = Vector2(104, 0)
	state.add_theme_font_size_override("font_size", 14)
	if owned:
		state.text = "已解锁"
		state.add_theme_color_override("font_color", Color(0.55, 0.95, 0.6))
	elif not req_ok:
		state.text = "前置未满足"
		state.add_theme_color_override("font_color", Color(0.6, 0.6, 0.65))
	elif Game.meta_crystals() < cost:
		state.text = "需要 %d（还差 %d）" % [cost, cost - Game.meta_crystals()]
		state.add_theme_color_override("font_color", Color(0.88, 0.55, 0.48))
	else:
		state.text = "可解锁 · %d 结晶" % cost
		state.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))
	row.add_child(state)

	var btn := Button.new()
	btn.text = "已解锁" if owned else "解锁"
	btn.disabled = owned or not req_ok or Game.meta_crystals() < cost
	btn.custom_minimum_size = Vector2(86, 32)
	btn.add_theme_font_size_override("font_size", 15)
	btn.pressed.connect(func() -> void: _try_unlock(id))
	row.add_child(btn)


## 购买解锁：先二次确认，确认后才由 Game.meta_unlock 校验与落盘
func _try_unlock(id: String) -> void:
	# headless / SMOKE 回归绝不弹窗（会卡住自动化）；带窗口视觉走查用 SMOKE_UI_CONFIRM 显式打开
	if _skip_confirm():
		_do_unlock(id)
		return
	_open_unlock_confirm(id)


func _skip_confirm() -> bool:
	if OS.get_environment("SMOKE") == "":
		return false
	if OS.get_environment("SMOKE_UI_CONFIRM") != "" and DisplayServer.get_name() != "headless":
		return false
	return true


func _open_unlock_confirm(id: String) -> void:
	_close_confirm()
	var n: Dictionary = Meta.node(id)
	var d := ConfirmationDialog.new()
	d.title = "确认解锁？"
	d.dialog_text = "解锁「%s」将花费 %d 结晶，确认后不可撤销" % [
		String(n.get("name", id)), int(n.get("cost", 0))]
	d.ok_button_text = "确认解锁"
	d.cancel_button_text = "取消"
	add_child(d)
	_confirm = d
	d.confirmed.connect(func() -> void: _do_unlock(id))
	d.canceled.connect(_close_confirm)
	d.close_requested.connect(_close_confirm)
	d.popup_centered()


func _close_confirm() -> void:
	if _confirm != null and is_instance_valid(_confirm):
		_confirm.hide()
		_confirm.queue_free()
	_confirm = null


func _do_unlock(id: String) -> void:
	_close_confirm()
	if Game.meta_unlock(id):
		Game.sfx("powerup")
	else:
		Game.sfx("pickup", 0.7, -6.0)
	show_page("unlocks")


## Sprint 21 C：深渊档选择页（逐档解锁；staircase：最高可选 best_tier+1）。返回键一律由 show_page 通用那条管（S69 票2 E1：本页两支各一枚重复 ⇒ 删）
func _build_abyss() -> void:
	var unlocked: bool = bool(Game.meta.get("abyss_unlocked", false))
	if not unlocked:
		var lock := Label.new()
		lock.text = "通关（击败第三 Boss / 抵达终局层）后解锁"
		lock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lock.add_theme_font_size_override("font_size", 18)
		lock.add_theme_color_override("font_color", Color(0.72, 0.72, 0.76))
		_rows.add_child(lock)
		return
	var sub := Label.new()
	sub.text = "深渊档 · 逐档解锁（最高达 t%d）" % int(Game.meta.get("abyss_best_tier", 0))
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.add_theme_font_size_override("font_size", 16)
	sub.add_theme_color_override("font_color", Color(0.72, 0.72, 0.76))
	_rows.add_child(sub)
	# staircase 门控（design 推荐）：最高可选 best_tier + 1；全开放 1..MAX 为待用户拍板备选
	var max_sel: int = mini(Data.ABYSS_MAX_TIER, int(Game.meta.get("abyss_best_tier", 0)) + 1)
	for t in range(0, max_sel + 1):
		var label: String = "关闭（主线模式）" if t == 0 else "t%d" % t
		var cb := func(tier: int) -> void:
			if Game.main != null and is_instance_valid(Game.main):
				Game.main.abyss_tier = tier
			Game.run_mode = "abyss" if tier > 0 else "campaign"
			show_page("main")
		_add_button(label, cb.bind(t))


func _add_button(text: String, cb: Callable) -> void:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(240, 44)
	b.add_theme_font_size_override("font_size", 20)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0.14, 0.13, 0.18, 0.95)
	bg.border_color = Color(0.55, 0.4, 0.22)
	bg.set_border_width_all(2)
	bg.set_corner_radius_all(4)
	bg.content_margin_top = 8
	bg.content_margin_bottom = 8
	b.add_theme_stylebox_override("normal", bg)
	var hov: StyleBoxFlat = bg.duplicate()
	hov.bg_color = Color(0.23, 0.21, 0.27, 0.98)
	hov.border_color = Color(1.0, 0.75, 0.35)
	b.add_theme_stylebox_override("hover", hov)
	var prs: StyleBoxFlat = bg.duplicate()
	prs.bg_color = Color(0.30, 0.25, 0.18, 1.0)
	prs.border_color = Color(1.0, 0.85, 0.45)
	b.add_theme_stylebox_override("pressed", prs)
	b.pressed.connect(cb)
	_rows.add_child(b)


func _add_slider(label: String, key: String) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	_rows.add_child(row)
	var l := Label.new()
	l.text = label
	l.custom_minimum_size = Vector2(120, 0)
	l.add_theme_font_size_override("font_size", 18)
	row.add_child(l)
	var s := HSlider.new()
	s.min_value = 0.0
	s.max_value = 1.0
	s.step = 0.05
	s.value = clampf(float(Game.settings.get(key, 1.0)), 0.0, 1.0)
	s.custom_minimum_size = Vector2(220, 26)
	row.add_child(s)
	var val := Label.new()
	val.text = "%d%%" % int(s.value * 100.0)
	val.custom_minimum_size = Vector2(60, 0)
	val.add_theme_font_size_override("font_size", 16)
	row.add_child(val)
	s.value_changed.connect(func(v: float) -> void:
		_set_setting(key, v)
		val.text = "%d%%" % int(v * 100.0))


## 下拉选项：values 为 settings 存储值，labels 为显示文本；切换即应用并保存
func _add_option(label: String, key: String, values: Array, labels: Array) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	_rows.add_child(row)
	var l := Label.new()
	l.text = label
	l.custom_minimum_size = Vector2(120, 0)
	l.add_theme_font_size_override("font_size", 18)
	row.add_child(l)
	var o := OptionButton.new()
	for i in values.size():
		o.add_item(String(labels[i]), i)
	var cur: int = int(Game.settings.get(key, values[0])) if key == "window_mode" \
		else values.find(String(Game.settings.get(key, values[0])))
	o.selected = maxi(cur, 0)
	o.custom_minimum_size = Vector2(220, 30)
	row.add_child(o)
	o.item_selected.connect(func(idx: int) -> void: _set_setting(key, values[idx]))


func _add_toggle(label: String, key: String) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	_rows.add_child(row)
	var l := Label.new()
	l.text = label
	l.custom_minimum_size = Vector2(120, 0)
	l.add_theme_font_size_override("font_size", 18)
	row.add_child(l)
	var c := CheckButton.new()
	c.button_pressed = bool(Game.settings.get(key, false))
	row.add_child(c)
	c.toggled.connect(func(on: bool) -> void: _set_setting(key, on))


func _set_setting(key: String, v) -> void:
	Game.settings[key] = v
	Game.apply_settings()
	Game.save_settings()


## ---------------- S47 器选页（起始武器配装） ----------------

## 三层照实施单 §一.4：列表层＝DEFS 序全法器（与图鉴同序）；详情层＝kind/dmg/interval/
## ling_cost/BOSS_WEAPON 归属/surpass_note（全是既有静态函数与既有表字段・零新数据）；
## 动作＝「设为起手」仅已解锁件可点，只经 Game.set_start_weapon 落盘，⛔ 直写文件。
## 🔴 解锁态只认 WeaponsRef.unlocked_ids() 一条（validate §一.5① 守这条），
##    本页⛔ meta_content_unlocked / meta_is_unlocked / Meta.is_unlocked 之类判断。
## 器纹（裁②）＝只有存档字段位，本页零视觉零呈现。
func _build_weapon_pick() -> void:
	var cur := Game.get_start_weapon()
	var head := Label.new()
	head.text = "起手法器：%s（下一局生效）" % String(WeaponsRef.DEFS[cur].get("name", cur))
	head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	head.add_theme_font_size_override("font_size", 20)
	head.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))
	_rows.add_child(head)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(600, 330)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_rows.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 6)
	scroll.add_child(list)

	# 已解锁集合整页取一次，下面只查成员；⛔ 逐行再判一次（＝把单源拆成 N 处）
	var usable: Array = WeaponsRef.unlocked_ids()
	var total := 0
	for id in WeaponsRef.DEFS:
		_add_weapon_pick_row(list, String(id), usable.has(String(id)), String(id) == cur)
		total += 1
	# 两条白屏闸：DEFS 空表或全被锁 ⇒ 页面只剩标题，玩家看不到也点不动，⛔ 靠肉眼发现
	Dev.check(total > 0, "weapon", "器选页零行：Weapons.DEFS 读出 %d 条" % total)
	Dev.check(usable.size() > 0, "weapon", "器选页无可设件：unlocked_ids() 返回 %d 条" % usable.size())
	if OS.get_environment("SMOKE") != "":
		print("[SMOKE-WPICK] page rows=%d usable=%d current=%s" % [total, usable.size(), cur])


## 一行法器：图标（锁定件暗化成剪影）／名称／详情／状态／「设为起手」。
## 裁③：锁定件显名＋剪影＋无动作 ⇒ 按钮 disabled（可见但点不动），⛔ 隐藏、⛔ 预产剪影素材。
func _add_weapon_pick_row(parent: Node, id: String, usable: bool, is_cur: bool) -> void:
	var d: Dictionary = WeaponsRef.DEFS[id]
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	parent.add_child(row)

	var tex := WeaponsRef.icon(id)
	var icon_rect := TextureRect.new()
	icon_rect.texture = tex if tex != null else Assets.white_tex
	# 剪影＝同一张既有图标整体压暗（批 9 锁档未定 ⇒ ⛔ 任何新图／新形状）
	if not usable:
		icon_rect.modulate = Color(0.34, 0.34, 0.40, 1.0)
	icon_rect.custom_minimum_size = Vector2(32, 32)
	icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(icon_rect)

	var name_l := Label.new()
	name_l.text = ("★ " if is_cur else "") + String(d.get("name", id))
	name_l.custom_minimum_size = Vector2(96, 0)
	name_l.add_theme_font_size_override("font_size", 16)
	row.add_child(name_l)

	var boss := String(WeaponsRef.BOSS_WEAPON.get(id, ""))
	var gnames := []   # S69 票2 C：提到函数域——tooltip 赋值点在下方 desc_l 处・if 块域取不到
	var info := "伤害 %.1f · 间隔 %.2fs · 耗灵 %d" % [
		float(d.get("dmg", 0.0)), float(d.get("interval", 0.0)), WeaponsRef.ling_cost(id)]
	if boss != "":
		info += " · %s 专属" % String(Data.CODEX_BOSS_NAMES.get(boss, boss))
		# Sprint 63 票2②／S69 票2 C：本组招名只读＝BOSS_WEAPON 归属表 × BOSS_PHASE_GRAMMARS 三相 sequence∪declaration
		# 去重取 ATTACKS 的 name・零新数据；C 起 info 尾只留枚数、名全挪 tooltip（⛔ 改挂图鉴裁⑷・⛔ 通用招裁⑴・⛔ 新 SMOKE 段裁⑶）。
		var gph: Dictionary = Data.BOSS_PHASE_GRAMMARS.get(boss, {}).get("phases", {})
		for pk in gph:
			var ph: Dictionary = gph[pk]
			for aid in (ph.get("sequence", []) as Array):
				var an := String(Data.ATTACKS.get(String(aid), {}).get("name", ""))
				if an != "" and not gnames.has(an):
					gnames.append(an)
			var dn := String(Data.ATTACKS.get(String(ph.get("declaration", "")), {}).get("name", ""))
			if dn != "" and not gnames.has(dn):
				gnames.append(dn)
		if not gnames.is_empty():
			info += " · 本组招 %d 枚" % gnames.size()
	var note := WeaponsRef.surpass_note(id)
	if note != "":
		info += "（" + note + "）"
	var desc_l := Label.new()
	desc_l.text = "%s · %s" % [WeaponsRef.kind(id), info]
	desc_l.custom_minimum_size = Vector2(280, 0)
	desc_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART   # S69 票2 C 续做（裁⑤-1）：受控折行——撤单行裁剪・overrun 回默认 NO_TRIMMING（⛔ 截断掉「本组招 N 枚」）；招名只进 tooltip（:1308）
	desc_l.tooltip_text = ("本组招：" + "／".join(gnames)) if not gnames.is_empty() else ""
	desc_l.add_theme_font_size_override("font_size", 12)
	desc_l.add_theme_color_override("font_color", Color(0.78, 0.78, 0.84))
	row.add_child(desc_l)

	var state := Label.new()
	state.text = "起手" if is_cur else ("已解锁" if usable else "未解锁")
	state.custom_minimum_size = Vector2(60, 0)
	state.add_theme_font_size_override("font_size", 13)
	state.add_theme_color_override("font_color",
		Color(1.0, 0.85, 0.45) if is_cur else (Color(0.55, 0.95, 0.6) if usable else Color(0.6, 0.6, 0.65)))
	row.add_child(state)

	var btn := Button.new()
	btn.text = "已是起手" if is_cur else "设为起手"
	btn.disabled = not usable or is_cur
	btn.custom_minimum_size = Vector2(86, 32)
	btn.add_theme_font_size_override("font_size", 15)
	btn.pressed.connect(func() -> void: _pick_start_weapon(id))
	row.add_child(btn)


## 「设为起手」：写档与核验都在 Game 那一侧（单源），本页只负责呈现结果。
## 拒绝／落盘失败 ⇒ 页面标记不动（⛔ 假装改成），并留一条可查的 warn。
func _pick_start_weapon(id: String) -> void:
	if Game.set_start_weapon(id):
		show_page("weapon_pick")
	else:
		Dev.warn("weapon", "设为起手未生效：%s（页面标记保持原样）" % id)


## 开始游戏：收起菜单、解除暂停并重开一局
func start_game() -> void:
	_root.visible = false
	_page = ""
	get_tree().paused = false
	if Game.main != null and is_instance_valid(Game.main):
		Game.main.start_run()
