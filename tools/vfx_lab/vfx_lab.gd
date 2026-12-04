extends Control

const MANIFEST_PATH := "res://assets/manifest.json"
const BACKGROUND_COLORS := {
	"warm": Color("#211E1B"),
	"cool": Color("#12212B"),
	"gray": Color("#2A2A2E"),
}

var manifest: Dictionary = {}
var effects: Array[Dictionary] = []
var current_index := 0
var current_frames: SpriteFrames
var current_frame := 0
var frame_elapsed := 0.0
var playing := true
var loop_enabled := true
var background_kind := "warm"

var background: ColorRect
var effect_list: ItemList
var preview_stage: Control
var sprite: AnimatedSprite2D
var play_button: Button
var step_back_button: Button
var step_forward_button: Button
var loop_toggle: CheckButton
var background_option: OptionButton
var export_button: Button
var frame_status: Label
var metadata_label: Label
var export_dialog: FileDialog


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_build_ui()
	_load_manifest()
	_populate_effects()
	select_effect(0)


func _build_ui() -> void:
	background = ColorRect.new()
	background.name = "Background"
	background.color = BACKGROUND_COLORS[background_kind]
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

	var header := _make_label("VFX LAB  /  R114 · s434", 26, Color("#E8B260"))
	column.add_child(header)
	var subheader := _make_label("Pixelfx → hard palette → SpriteFrames  |  preview only", 14, Color("#DCD5C4"))
	column.add_child(subheader)

	var split := HSplitContainer.new()
	split.size_flags_vertical = Control.SIZE_EXPAND_FILL
	split.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_child(split)

	var left_panel := PanelContainer.new()
	left_panel.custom_minimum_size = Vector2(270, 0)
	split.add_child(left_panel)
	var left_column := VBoxContainer.new()
	left_column.add_theme_constant_override("separation", 8)
	left_panel.add_child(left_column)
	left_column.add_child(_make_label("EFFECTS", 13, Color("#96744C")))
	effect_list = ItemList.new()
	effect_list.size_flags_vertical = Control.SIZE_EXPAND_FILL
	effect_list.item_selected.connect(_on_effect_selected)
	left_column.add_child(effect_list)

	var right_column := VBoxContainer.new()
	right_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	right_column.add_theme_constant_override("separation", 10)
	split.add_child(right_column)

	var preview_panel := PanelContainer.new()
	preview_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	preview_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_column.add_child(preview_panel)
	preview_stage = Control.new()
	preview_stage.custom_minimum_size = Vector2(720, 430)
	preview_stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	preview_stage.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	preview_panel.add_child(preview_stage)
	sprite = AnimatedSprite2D.new()
	sprite.name = "Sprite"
	preview_stage.add_child(sprite)

	var controls := HBoxContainer.new()
	controls.add_theme_constant_override("separation", 8)
	right_column.add_child(controls)
	play_button = Button.new()
	play_button.text = "Pause"
	play_button.pressed.connect(toggle_play)
	controls.add_child(play_button)
	step_back_button = Button.new()
	step_back_button.text = "◀ Frame"
	step_back_button.pressed.connect(func() -> void: step(-1))
	controls.add_child(step_back_button)
	step_forward_button = Button.new()
	step_forward_button.text = "Frame ▶"
	step_forward_button.pressed.connect(func() -> void: step(1))
	controls.add_child(step_forward_button)
	loop_toggle = CheckButton.new()
	loop_toggle.text = "Loop"
	loop_toggle.button_pressed = loop_enabled
	loop_toggle.toggled.connect(set_loop)
	controls.add_child(loop_toggle)
	background_option = OptionButton.new()
	background_option.add_item("Warm · 暖", 0)
	background_option.add_item("Cool · 冷", 1)
	background_option.add_item("Gray · 灰", 2)
	background_option.item_selected.connect(_on_background_selected)
	controls.add_child(background_option)
	export_button = Button.new()
	export_button.text = "Export PNG"
	export_button.pressed.connect(_open_export_dialog)
	controls.add_child(export_button)

	frame_status = _make_label("", 18, Color("#E8B260"))
	right_column.add_child(frame_status)
	metadata_label = _make_label("", 13, Color("#6E6960"))
	metadata_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	right_column.add_child(metadata_label)

	export_dialog = FileDialog.new()
	export_dialog.access = FileDialog.ACCESS_FILESYSTEM
	export_dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	export_dialog.filters = PackedStringArray(["*.png ; PNG image"])
	export_dialog.current_file = "vfx-frame.png"
	export_dialog.file_selected.connect(_on_export_selected)
	add_child(export_dialog)


func _make_label(text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label


func _load_manifest() -> void:
	var text := FileAccess.get_file_as_string(MANIFEST_PATH)
	if text.is_empty():
		push_error("VFX manifest missing")
		return
	manifest = JSON.parse_string(text)
	for item in manifest.get("effects", []):
		if item is Dictionary:
			effects.append(item)


func _populate_effects() -> void:
	effect_list.clear()
	for item in effects:
		effect_list.add_item(String(item.get("id", "unnamed")))


func select_effect(index: int) -> void:
	if index < 0 or index >= effects.size():
		return
	current_index = index
	var item := effects[index]
	var effect_id := String(item["id"])
	var name := effect_id.get_file()
	var path := "res://assets/effects/%s/hard/%s.tres" % [effect_id, name]
	var loaded: Variant = load(path)
	if not loaded is SpriteFrames:
		push_error("SpriteFrames load failed: " + path)
		return
	current_frames = loaded as SpriteFrames
	var count := current_frames.get_frame_count("default")
	if count != int(item.get("frames", -1)):
		push_error("Frame count mismatch: " + effect_id)
		return
	sprite.sprite_frames = current_frames
	current_frame = 0
	frame_elapsed = 0.0
	playing = true
	effect_list.select(index)
	_update_play_button()
	_update_metadata()
	_update_frame_status()
	_fit_sprite()


func _physics_process(delta: float) -> void:
	if not playing or current_frames == null:
		return
	frame_elapsed += delta
	var count := current_frames.get_frame_count("default")
	while frame_elapsed > 0.0:
		var duration := maxf(current_frames.get_frame_duration("default", current_frame), 0.001)
		if frame_elapsed < duration:
			break
		frame_elapsed -= duration
		if current_frame + 1 < count:
			current_frame += 1
		elif loop_enabled:
			current_frame = 0
		else:
			current_frame = count - 1
			frame_elapsed = 0.0
			playing = false
			_update_play_button()
			break
	sprite.frame = current_frame


func _process(_delta: float) -> void:
	_fit_sprite()
	_update_frame_status()


func toggle_play() -> void:
	if current_frames == null:
		return
	if not playing and not loop_enabled and current_frame + 1 >= current_frames.get_frame_count("default"):
		current_frame = 0
		frame_elapsed = 0.0
	playing = not playing
	_update_play_button()


func step(direction: int) -> void:
	if current_frames == null:
		return
	playing = false
	var count := current_frames.get_frame_count("default")
	current_frame = posmod(current_frame + direction, count) if loop_enabled else clampi(current_frame + direction, 0, count - 1)
	frame_elapsed = 0.0
	sprite.frame = current_frame
	_update_play_button()
	_update_frame_status()


func set_loop(enabled: bool) -> void:
	loop_enabled = enabled
	loop_toggle.button_pressed = enabled


func _on_background_selected(index: int) -> void:
	match index:
		0: background_kind = "warm"
		1: background_kind = "cool"
		2: background_kind = "gray"
	background.color = BACKGROUND_COLORS[background_kind]


func _on_effect_selected(index: int) -> void:
	select_effect(index)


func _update_play_button() -> void:
	play_button.text = "Pause" if playing else "Play"


func _fit_sprite() -> void:
	if current_frames == null or preview_stage == null:
		return
	var texture := current_frames.get_frame_texture("default", current_frame)
	var frame_size := texture.get_size()
	if frame_size.x <= 0.0 or frame_size.y <= 0.0:
		return
	var fit := minf(preview_stage.size.x * 0.82 / frame_size.x, preview_stage.size.y * 0.82 / frame_size.y)
	sprite.scale = Vector2.ONE * maxf(fit, 0.01)
	sprite.position = preview_stage.size * 0.5


func _update_frame_status() -> void:
	if current_frames == null:
		return
	var count := current_frames.get_frame_count("default")
	var state := "PLAY" if playing else "PAUSE"
	frame_status.text = "%s  ·  frame %03d / %03d  ·  %s" % [state, current_frame + 1, count, effects[current_index]["id"]]


func _update_metadata() -> void:
	var item := effects[current_index]
	var source: Dictionary = item.get("source", {})
	var sheet: Array = item.get("sheet", [0, 0])
	var seed := int(manifest.get("seed", 0))
	metadata_label.text = "effect=%s  frames=%d  sheet=%d×%d  seed=%d  commit=%s  license=%s" % [
		item.get("id", ""), int(item.get("frames", 0)), int(sheet[0]), int(sheet[1]), seed,
		source.get("commit", manifest.get("source", {}).get("commit", "")), source.get("license", "MIT")]


func _open_export_dialog() -> void:
	export_dialog.popup_centered(Vector2i(760, 520))


func _on_export_selected(path: String) -> void:
	var result := export_frame(path)
	frame_status.text = "EXPORT %s  ·  %s" % ["OK" if result == OK else "FAILED", path]


func export_frame(path: String) -> Error:
	if current_frames == null:
		return ERR_UNCONFIGURED
	var texture := current_frames.get_frame_texture("default", current_frame)
	var image: Image
	if texture is AtlasTexture:
		var atlas_texture := texture as AtlasTexture
		image = atlas_texture.atlas.get_image().get_region(Rect2i(atlas_texture.region))
	else:
		image = texture.get_image()
	if image == null:
		return ERR_CANT_CREATE
	var dir := ProjectSettings.globalize_path(path.get_base_dir())
	DirAccess.make_dir_recursive_absolute(dir)
	return image.save_png(path)
