extends Control

const RECIPES_PATH := "res://assets/showcase_recipes.json"

var scenes: Array[Dictionary] = []
var current_index := 0
var current_frame := 0
var frame_elapsed := 0.0
var hitstop_left := 0
var playing := true
var loop_enabled := true
var solo_audio := false
var solo_vfx := false

var background: ColorRect
var scene_list: ItemList
var preview_stage: Control
var sprite: AnimatedSprite2D
var audio_player: AudioStreamPlayer
var hitstop_marker: ColorRect
var play_button: Button
var step_button: Button
var loop_toggle: CheckButton
var audio_toggle: CheckButton
var vfx_toggle: CheckButton
var status_label: Label
var metadata_label: Label


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_build_ui()
	_load_recipes()
	select_scene(0)


func _build_ui() -> void:
	background = ColorRect.new()
	background.color = Color("#12212B")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 24)
	margin.add_theme_constant_override("margin_right", 24)
	margin.add_theme_constant_override("margin_top", 20)
	margin.add_theme_constant_override("margin_bottom", 20)
	add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 12)
	margin.add_child(column)
	column.add_child(_label("SHOWCASE  /  R114 · s438", 26, Color("#E8B260")))
	column.add_child(_label("recipe clock → contact → WAV + hitstop", 14, Color("#DCD5C4")))
	var split := HSplitContainer.new()
	split.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	split.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_child(split)
	var left := PanelContainer.new()
	left.custom_minimum_size = Vector2(270, 0)
	split.add_child(left)
	var left_column := VBoxContainer.new()
	left_column.add_theme_constant_override("separation", 8)
	left.add_child(left_column)
	scene_list = ItemList.new()
	scene_list.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scene_list.item_selected.connect(select_scene)
	left_column.add_child(scene_list)
	var right := VBoxContainer.new()
	right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right.size_flags_vertical = Control.SIZE_EXPAND_FILL
	right.add_theme_constant_override("separation", 10)
	split.add_child(right)
	var preview_panel := PanelContainer.new()
	preview_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	preview_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	right.add_child(preview_panel)
	preview_stage = Control.new()
	preview_stage.custom_minimum_size = Vector2(720, 430)
	preview_stage.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	preview_stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	preview_panel.add_child(preview_stage)
	sprite = AnimatedSprite2D.new()
	preview_stage.add_child(sprite)
	audio_player = AudioStreamPlayer.new()
	add_child(audio_player)
	hitstop_marker = ColorRect.new()
	hitstop_marker.color = Color(0.91, 0.70, 0.38, 0.22)
	hitstop_marker.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hitstop_marker.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hitstop_marker.visible = false
	preview_stage.add_child(hitstop_marker)
	var controls := HBoxContainer.new()
	controls.add_theme_constant_override("separation", 8)
	right.add_child(controls)
	play_button = Button.new()
	play_button.text = "Pause"
	play_button.pressed.connect(toggle_play)
	controls.add_child(play_button)
	step_button = Button.new()
	step_button.text = "Frame ▶"
	step_button.pressed.connect(func() -> void: step(1))
	controls.add_child(step_button)
	loop_toggle = CheckButton.new()
	loop_toggle.text = "Loop"
	loop_toggle.button_pressed = true
	loop_toggle.toggled.connect(set_loop)
	controls.add_child(loop_toggle)
	audio_toggle = CheckButton.new()
	audio_toggle.text = "Solo audio"
	audio_toggle.toggled.connect(set_solo_audio)
	controls.add_child(audio_toggle)
	vfx_toggle = CheckButton.new()
	vfx_toggle.text = "Solo VFX"
	vfx_toggle.toggled.connect(set_solo_vfx)
	controls.add_child(vfx_toggle)
	status_label = _label("", 18, Color("#E8B260"))
	right.add_child(status_label)
	metadata_label = _label("", 13, Color("#6E6960"))
	metadata_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	right.add_child(metadata_label)


func _label(text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label


func _load_recipes() -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(RECIPES_PATH))
	if data is Dictionary:
		for item in data.get("scenes", []):
			if item is Dictionary:
				scenes.append(item)
	for item in scenes:
		scene_list.add_item(String(item["id"]))


func select_scene(index: int) -> void:
	if index < 0 or index >= scenes.size():
		return
	current_index = index
	scene_list.select(index)
	audio_player.stop()
	var item := scenes[index]
	var effect_id := String(item["vfx_effect"])
	var name := effect_id.get_file()
	var vfx_path := "res://assets/effects/%s/hard/%s.tres" % [effect_id, name]
	var frames: Variant = load(vfx_path)
	if not frames is SpriteFrames:
		push_error("Showcase VFX load failed: " + vfx_path)
		return
	sprite.sprite_frames = frames as SpriteFrames
	audio_player.stream = load("res://assets/audio/%s" % String(item["audio_file"]))
	current_frame = 0
	frame_elapsed = 0.0
	hitstop_left = 0
	playing = true
	hitstop_marker.visible = false
	sprite.visible = not solo_audio
	_update_play_button()
	_update_metadata()
	_update_status()


func _physics_process(delta: float) -> void:
	if not playing:
		return
	if hitstop_left > 0:
		hitstop_left -= 1
		if hitstop_left == 0:
			hitstop_marker.visible = false
		return
	frame_elapsed += delta
	var step_duration := 1.0 / 60.0
	while frame_elapsed >= step_duration:
		frame_elapsed -= step_duration
		_advance_frame()


func _advance_frame() -> void:
	var item := scenes[current_index]
	var total := int(item["contact_frame"]) + int(item["recovery_frames"])
	var next := current_frame + 1
	if next >= total:
		if loop_enabled:
			next = 0
		else:
			next = total - 1
			playing = false
			_update_play_button()
	current_frame = next
	if current_frame == int(item["contact_frame"]):
		_trigger_contact()
	_update_vfx_frame()
	_update_status()


func _trigger_contact() -> void:
	var item := scenes[current_index]
	hitstop_left = int(item["hitstop_steps"])
	hitstop_marker.visible = true
	if not solo_vfx:
		audio_player.play()


func _update_vfx_frame() -> void:
	if sprite.sprite_frames == null:
		return
	var count := sprite.sprite_frames.get_frame_count("default")
	sprite.frame = mini(current_frame, count - 1)


func _process(_delta: float) -> void:
	_fit_sprite()
	_update_status()


func _fit_sprite() -> void:
	if sprite.sprite_frames == null:
		return
	var size := sprite.sprite_frames.get_frame_texture("default", sprite.frame).get_size()
	var fit := minf(preview_stage.size.x * 0.82 / size.x, preview_stage.size.y * 0.82 / size.y)
	sprite.scale = Vector2.ONE * maxf(fit, 0.01)
	sprite.position = preview_stage.size * 0.5


func toggle_play() -> void:
	if not playing:
		var item := scenes[current_index]
		var total := int(item["contact_frame"]) + int(item["recovery_frames"])
		if current_frame + 1 >= total:
			current_frame = 0
			_update_vfx_frame()
	playing = not playing
	if not playing:
		audio_player.stop()
	_update_play_button()


func step(direction: int) -> void:
	playing = false
	audio_player.stop()
	hitstop_left = 0
	hitstop_marker.visible = false
	var item := scenes[current_index]
	var total := int(item["contact_frame"]) + int(item["recovery_frames"])
	current_frame = posmod(current_frame + direction, total) if loop_enabled else clampi(current_frame + direction, 0, total - 1)
	if current_frame == int(item["contact_frame"]):
		_trigger_contact()
	_update_vfx_frame()
	_update_play_button()
	_update_status()


func set_loop(enabled: bool) -> void:
	loop_enabled = enabled
	loop_toggle.button_pressed = enabled


func set_solo_audio(enabled: bool) -> void:
	solo_audio = enabled
	audio_toggle.button_pressed = enabled
	if enabled:
		solo_vfx = false
		vfx_toggle.button_pressed = false
	sprite.visible = not enabled
	if enabled:
		audio_player.play()


func set_solo_vfx(enabled: bool) -> void:
	solo_vfx = enabled
	vfx_toggle.button_pressed = enabled
	if enabled:
		solo_audio = false
		audio_toggle.button_pressed = false
		sprite.visible = true
		audio_player.stop()


func _update_play_button() -> void:
	play_button.text = "Pause" if playing else "Play"


func _update_status() -> void:
	if scenes.is_empty():
		return
	var item := scenes[current_index]
	var total := int(item["contact_frame"]) + int(item["recovery_frames"])
	status_label.text = "%s · frame %03d / %03d · contact=%d sfx=%d hitstop=%d" % [
		"PLAY" if playing else "PAUSE", current_frame + 1, total, item["contact_frame"], item["sfx_frame"], hitstop_left]


func _update_metadata() -> void:
	var item := scenes[current_index]
	metadata_label.text = "scene=%s  tell=%d  contact=%d  recovery=%d  shake=%d  vfx=%s  audio=%s" % [
		item["id"], item["anticipation_frames"], item["contact_frame"], item["recovery_frames"],
		item["shake"], item["vfx_effect"], item["audio_file"]]
