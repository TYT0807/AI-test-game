extends CanvasLayer
## Sprint 13 A 抉择圣所：三选一状态交换面板（薄面板——规划 §4.4 退路：
## upgrade_panel 的 tags/rarity/reroll/鼠标闭包深耦合 UpgradesClass（mouse_exit 闭包
## 对无 rarity 字典会直接报错），故独立薄面板；键位门控复用已注册的 card_1/2/3
## （坑 5：不新增 ACTION_DEFS 条目），卡片渲染骨架参照 upgrade_panel.gd。

signal chosen(index: int)

## S69 票3・圣所卡面底图三族（实施单 §二 映射逐行照抄・⛔ 自创 id／自创族）。
## 十键＝Data.SHRINE_OFFERS 的全部 id（obj 5／pow 2／life 3）・对账在 _tools/spr69/p3_static.py。
## 表外 id ⇒ 无图（⛔ 猜成 obj：把没登记的 id 画成有归属的族＝伪造正典；候处已报主窗）。
const CARD_ART_BY_ID := {
	"blood_relic": "obj", "ore_upgrade": "obj", "relic_suffix": "obj",
	"greed_pact": "obj", "shard_pact": "obj",
	"power_surge": "pow", "wind_dance": "pow",
	"heal": "life", "ward_boon": "life", "purify": "life",
}
const CARD_ART_PATH_FMT := "res://resources/texture/bg/shrine_card_%s.png"
## 底图压在文本之下、牌面之上；alpha 上限 0.35＝令面 §二・可读性由离屏复拍交主窗目视判收。
const CARD_ART_ALPHA := 0.35

var autopilot := false

var _offers: Array = []
var _ok: Array[bool] = []
var _cards: Array[PanelContainer] = []
var _arts: Array[TextureRect] = []
var _art_tex := {}
var _names: Array[Label] = []
var _descs: Array[Label] = []
var _costs: Array[Label] = []
var _hints: Array[Label] = []
var _flavors: Array[Label] = []   # Sprint 18 阶段二 D：三卡灰字（Data.FLAVOR["shrine/<id>"] 直查，纯只读）
var _root: Control


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	layer = 21   # 高于升级面板（20）：圣所选「残响淬炼」时先关本面板再弹升级面板
	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.theme = Assets.theme()
	_root.visible = false
	add_child(_root)

	var shade := ColorRect.new()
	shade.color = Color(0, 0, 0, 0.55)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(shade)

	# S71 票1B：圣所面板全屏背景层（进仓件＝resources/texture/bg/shrine_bg.png・三卡之下）。
	# 形制照 S70 PageArt：FULL_RECT＋EXPAND_IGNORE_SIZE＋COVERED＋mouse_filter=IGNORE・alpha 0.5（可读性由离屏复拍交主窗目视）；
	# 落点＝遮罩之上、内容（cc）之下＝子件序自然落位（构造序 shade→本层→cc・⛔ move_child）；
	# 缺件守卫＝load 不到整块不建＋一条 WARNING・面板照旧可选・⛔ ERROR・⛔ 新成员变量。
	var bg_tex = load("res://resources/texture/bg/shrine_bg.png")
	if bg_tex != null:
		var bg := TextureRect.new()
		bg.name = "ShrineArt"
		bg.texture = bg_tex
		bg.set_anchors_preset(Control.PRESET_FULL_RECT)
		bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		bg.modulate = Color(1, 1, 1, 0.5)
		bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_root.add_child(bg)
	else:
		push_warning("shrine_panel: 圣所背景图读不到＝背景层跳过・面板照旧可玩（res://resources/texture/bg/shrine_bg.png）")

	var cc := CenterContainer.new()
	cc.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(cc)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 10)
	cc.add_child(vbox)
	var title := Label.new()
	title.text = "—— 抉择圣所 · 三选其一 ——"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_color_override("font_color", Color(0.62, 0.9, 1.0))
	vbox.add_child(title)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 18)
	vbox.add_child(hb)
	for i in 3:
		var parts := _make_card(i)
		hb.add_child(parts["card"])
		_cards.append(parts["card"])
		_arts.append(parts["art"])
		_names.append(parts["name"])
		_descs.append(parts["desc"])
		_costs.append(parts["cost"])
		_hints.append(parts["hint"])
		_flavors.append(parts["flavor"])
	for i in 3:
		_ok.append(false)


func _make_card(index: int) -> Dictionary:
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(220, 220)
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.1, 0.12, 0.17, 0.97)
	sb.border_color = Color(0.35, 0.6, 0.75)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(6)
	sb.set_content_margin_all(14)
	card.add_theme_stylebox_override("panel", sb)

	# S69 票3・底图＝card 的子件 0（子件序＝绘制序 ⇒ 压在后面的 vb 之下・StyleBox 之上）。
	# 探针 _tools/spr69/p3_pc_probe.gd 现读坐实：PanelContainer 把**每枚可见子件**都 fit 到内容区
	# （两枚皆 pos=(14,14) size=(192,192)），且 min 仍由 vb 传上来（card min 保持 220×220）
	# ⇒ 插这枚不会把 VBox 顶坏。纹理缺位时置 null＝该枚不绘制（⛔ 靠 visible 翻转・避开重排时序）。
	var art := TextureRect.new()
	art.name = "CardArt"
	art.set_anchors_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	art.modulate = Color(1, 1, 1, CARD_ART_ALPHA)
	card.add_child(art)

	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 10)
	vb.alignment = BoxContainer.ALIGNMENT_CENTER
	card.add_child(vb)

	var name_l := Label.new()
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_l.add_theme_font_size_override("font_size", 20)
	name_l.add_theme_color_override("font_color", Color(0.75, 0.92, 1.0))
	vb.add_child(name_l)

	var desc := Label.new()
	desc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.custom_minimum_size = Vector2(190, 0)
	desc.add_theme_font_size_override("font_size", 14)
	vb.add_child(desc)

	var cost := Label.new()
	cost.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cost.add_theme_font_size_override("font_size", 15)
	cost.add_theme_color_override("font_color", Color(1.0, 0.85, 0.45))
	vb.add_child(cost)

	# Sprint 18 阶段二 D：熟客呼应灰字（比 desc 小两档，暗灰，恒显但查不到即隐藏）
	var flavor := Label.new()
	flavor.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	flavor.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	flavor.custom_minimum_size = Vector2(190, 0)
	flavor.add_theme_font_size_override("font_size", 11)
	flavor.add_theme_color_override("font_color", Color(0.62, 0.64, 0.70))
	flavor.visible = false
	vb.add_child(flavor)

	var hint := Label.new()
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.add_theme_font_size_override("font_size", 13)
	hint.add_theme_color_override("font_color", Color(0.7, 0.7, 0.75))
	# 撑件吃掉剩余空间：内容顶排、提示恒贴底，三卡行数不同也不再错位
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	vb.add_child(spacer)
	vb.add_child(hint)

	card.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			_pick(index))
	return {"card": card, "art": art, "name": name_l, "desc": desc, "cost": cost, "hint": hint, "flavor": flavor}


func open(offers: Array) -> void:
	if offers.is_empty():
		return
	_offers = offers
	var can_afford: Array = []
	for o in offers:
		var ok := true
		if Game.main != null and is_instance_valid(Game.main):
			ok = Game.main._shrine_affordable(o)
		can_afford.append(ok)
	for i in _cards.size():
		if i < offers.size():
			var o: Dictionary = offers[i]
			_cards[i].visible = true
			_set_card_art(i, String(o.get("id", "")))
			_names[i].text = String(o["name"])
			_descs[i].text = String(o["desc"])
			_costs[i].text = _cost_text(o)
			# D：灰字直查 FLAVOR["shrine/<id>"]；查不到 → 空文本 + 隐藏（不改卡的任何可用性）
			var fv := String(Data.FLAVOR.get("shrine/" + String(o.get("id", "")), ""))
			_flavors[i].text = fv
			_flavors[i].visible = fv != ""
			_set_state(i, i < can_afford.size() and bool(can_afford[i]))
		else:
			_cards[i].visible = false
			_arts[i].texture = null
			_flavors[i].visible = false
	_root.visible = true
	get_tree().paused = true
	# SMOKE 自动驾驶：选第一张可支付的卡（升级面板同范式；SMOKE_NO_AUTOPICK 可关闭）
	if autopilot and OS.get_environment("SMOKE_NO_AUTOPICK") == "":
		Game.safe_delay(0.5, self, true, func() -> void:
			if _root.visible:
				for i in _ok.size():
					if i < _offers.size() and _ok[i]:
						_pick(i)
						return)


## S69 票3・三族底图取数（⛔ 崩・⛔ 报 ERROR）：表外 id 或 load() 拿不到图 ⇒ texture 置 null＝该枚不绘制，
## 牌面、文案、代价、可选性一律照旧（缺件守卫＝减法，⛔ 拿别的族的图顶上）。
func _set_card_art(i: int, offer_id: String) -> void:
	var fam := String(CARD_ART_BY_ID.get(offer_id, ""))
	if fam == "":
		_arts[i].texture = null
		if OS.get_environment("SMOKE") != "":
			print("[S69P3-CARDART] 表外 offer id=「%s」⇒ 无图回退・在册键枚=%d" % [offer_id, CARD_ART_BY_ID.size()])
		return
	var path := CARD_ART_PATH_FMT % fam
	var tex = _art_tex.get(fam)
	if tex == null:
		tex = load(path)
		if tex == null:
			push_warning("shrine_panel: 圣所卡面底图读不到＝该卡不上底图・牌面照旧可玩（%s）" % path)
			return
		_art_tex[fam] = tex
	_arts[i].texture = tex


func _cost_text(o: Dictionary) -> String:
	match String(o.get("cost_kind", "")):
		"diamonds":
			return "代价：残响 -%d" % int(o["cost"])
		"max_hp":
			return "代价：生命上限 -%d" % int(o["cost"])
		"score":
			return "代价：积分 -%d" % int(o["cost"])
	return "代价：本层灾祸销账；结算加成按未赎回的层数保留"


## 置灰：代价不足的卡不可选（主侧 _on_shrine_chosen 再校验，双保险）
func _set_state(i: int, ok: bool) -> void:
	_ok[i] = ok
	_cards[i].modulate = Color(1, 1, 1, 1) if ok else Color(0.45, 0.45, 0.45, 0.75)
	_costs[i].add_theme_color_override("font_color",
		Color(1.0, 0.85, 0.45) if ok else Color(0.95, 0.45, 0.45))
	_hints[i].text = "按 %d / 点击" % (i + 1) if ok else "代价不足，不可选"


func _unhandled_input(event: InputEvent) -> void:
	if not _root.visible:
		return
	for i in 3:
		if event.is_action_pressed("card_%d" % (i + 1)) and i < _offers.size():
			get_viewport().set_input_as_handled()
			_pick(i)
			return


func _pick(i: int) -> void:
	if _offers.is_empty() or i >= _offers.size() or not _ok[i]:
		return
	_offers = []
	_root.visible = false
	# 核验 #2：先解除自身暂停再 emit——ore_upgrade 链会在 emit 内打开升级面板
	# （paused=true），emit 之后再解暂停会把它覆盖成 false，游戏在面板底下继续跑
	get_tree().paused = false
	chosen.emit(i)
