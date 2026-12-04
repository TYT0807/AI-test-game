extends SceneTree

const DECLARED := 15

var lab
var checked := 0
var failed := 0


func _initialize() -> void:
	_run.call_deferred()


func check(id: String, ok: bool, measured: Variant) -> void:
	checked += 1
	if not ok:
		failed += 1
	print("[VFX-S434] " + JSON.stringify({"id": id, "ok": ok, "measured": measured}))


func _run() -> void:
	var scene: PackedScene = load("res://main.tscn")
	check("SCENE", scene != null, {"main_scene": ProjectSettings.get_setting("application/run/main_scene", "")})
	if scene == null:
		_finish()
		return
	lab = scene.instantiate()
	root.add_child(lab)
	await process_frame
	await physics_frame
	if lab.current_frames == null:
		check("LOAD-FAILFAST", false, {"reason": "initial SpriteFrames missing"})
		_finish()
		return
	check("NO-AUTOLOAD", not ProjectSettings.has_setting("autoload/Game") and not ProjectSettings.has_setting("autoload/Data"), {"autoload": false})
	check("CATALOG", lab.effects.size() == 3, {"effects": lab.effects.size()})
	var expected := [58, 28, 75]
	for index in range(lab.effects.size()):
		lab.select_effect(index)
		await process_frame
		if lab.current_frames == null:
			check("LOAD-FAILFAST-%d" % index, false, {"id": lab.effects[index]["id"]})
			_finish()
			return
		check("LOAD-%d" % index, lab.current_frames != null and lab.current_frames.get_frame_count("default") == expected[index], {
			"id": lab.effects[index]["id"], "frames": lab.current_frames.get_frame_count("default") if lab.current_frames != null else -1})

	lab.select_effect(0)
	lab.current_frame = 0
	lab.frame_elapsed = 0.0
	lab.playing = true
	for i in range(6):
		await physics_frame
	check("PLAY", lab.current_frame > 0, {"frame": lab.current_frame})
	lab.playing = false
	var paused: int = lab.current_frame
	for i in range(6):
		await physics_frame
	check("PAUSE", lab.current_frame == paused, {"frame": lab.current_frame})
	lab.step(1)
	check("STEP", lab.current_frame == paused + 1, {"before": paused, "after": lab.current_frame})

	lab.loop_enabled = false
	lab.current_frame = lab.current_frames.get_frame_count("default") - 1
	lab.frame_elapsed = 0.0
	lab.playing = true
	for i in range(4):
		await physics_frame
	check("LOOP-OFF", lab.current_frame == lab.current_frames.get_frame_count("default") - 1 and not lab.playing, {
		"frame": lab.current_frame, "playing": lab.playing})
	lab.loop_enabled = true
	lab.current_frame = lab.current_frames.get_frame_count("default") - 1
	lab.frame_elapsed = 0.0
	lab.playing = true
	for i in range(4):
		await physics_frame
	check("LOOP-ON", lab.current_frame != lab.current_frames.get_frame_count("default") - 1, {"frame": lab.current_frame})

	lab._on_background_selected(1)
	check("BACKGROUND", lab.background.color == Color("#12212B"), {"color": lab.background.color.to_html()})
	var export_path := "user://s434_export_probe.png"
	var global_path := ProjectSettings.globalize_path(export_path)
	if FileAccess.file_exists(export_path):
		DirAccess.remove_absolute(global_path)
	var result: int = lab.export_frame(export_path)
	var image := Image.load_from_file(global_path) if FileAccess.file_exists(export_path) else null
	var expected_size: Vector2 = lab.current_frames.get_frame_texture("default", lab.current_frame).get_size()
	check("EXPORT", result == OK and image != null and image.get_size() == Vector2i(expected_size), {
		"result": result, "exists": FileAccess.file_exists(export_path), "size": image.get_size() if image != null else Vector2.ZERO,
		"expected": expected_size})
	check("METADATA", "frames=58" in lab.metadata_label.text and "commit=" in lab.metadata_label.text, {"text": lab.metadata_label.text})
	check("UI", lab.effect_list != null and lab.play_button != null and lab.step_back_button != null and lab.step_forward_button != null and lab.loop_toggle != null and lab.background_option != null and lab.export_button != null, {"controls": 7})
	lab.queue_free()
	await process_frame
	await process_frame
	_finish()


func _finish() -> void:
	print("[VFX-S434] done checked=%d declared=%d failed=%d coverage=%s" % [checked, DECLARED, failed, "OK" if checked == DECLARED else "MISMATCH"])
	quit(0 if failed == 0 and checked == DECLARED else 1)
