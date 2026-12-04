extends SceneTree

const DECLARED := 17

var showcase
var checked := 0
var failed := 0


func _initialize() -> void:
	_run.call_deferred()


func check(id: String, ok: bool, measured: Variant) -> void:
	checked += 1
	if not ok:
		failed += 1
	print("[SHOWCASE-S438] " + JSON.stringify({"id": id, "ok": ok, "measured": measured}))


func _run() -> void:
	var scene: PackedScene = load("res://showcase.tscn")
	check("SCENE", scene != null, {"main_scene": ProjectSettings.get_setting("application/run/main_scene", "")})
	if scene == null:
		_finish()
		return
	showcase = scene.instantiate()
	root.add_child(showcase)
	await process_frame
	await physics_frame
	check("NO-AUTOLOAD", not ProjectSettings.has_setting("autoload/Game") and not ProjectSettings.has_setting("autoload/Data"), {"autoload": false})
	check("CATALOG", showcase.scenes.size() == 3, {"scenes": showcase.scenes.size()})
	for index in range(showcase.scenes.size()):
		showcase.select_scene(index)
		await process_frame
		var item: Dictionary = showcase.scenes[index]
		check("LOAD-%d" % index, showcase.sprite.sprite_frames != null and showcase.audio_player.stream != null,
			{"id": item["id"], "vfx_effect": item["vfx_effect"], "audio": item["audio_file"]})
		check("SYNC-%d" % index, int(item["contact_frame"]) == int(item["sfx_frame"]),
			{"contact": item["contact_frame"], "sfx": item["sfx_frame"]})
	showcase.select_scene(0)
	showcase.current_frame = int(showcase.scenes[0]["contact_frame"]) - 1
	showcase.hitstop_left = 0
	showcase.playing = true
	showcase.solo_vfx = false
	var contact_ready := false
	for i in range(6):
		await physics_frame
		if showcase.hitstop_left > 0:
			contact_ready = true
			break
	check("CONTACT-AUDIO-HITSTOP", contact_ready and showcase.audio_player.playing and showcase.hitstop_left > 0 and showcase.hitstop_marker.visible,
		{"audio": showcase.audio_player.playing, "hitstop": showcase.hitstop_left, "marker": showcase.hitstop_marker.visible})
	var frozen: int = showcase.current_frame
	var frozen_vfx: int = showcase.sprite.frame
	for i in range(3):
		await physics_frame
	check("HITSTOP-FREEZE", showcase.current_frame == frozen, {"frame": showcase.current_frame})
	check("HITSTOP-VFX-FREEZE", showcase.sprite.frame == frozen_vfx, {"vfx_frame": showcase.sprite.frame})
	showcase.toggle_play()
	var paused: int = showcase.current_frame
	for i in range(3):
		await physics_frame
	check("PAUSE", not showcase.playing and not showcase.audio_player.playing and showcase.current_frame == paused,
		{"playing": showcase.playing, "audio": showcase.audio_player.playing, "frame": showcase.current_frame})
	showcase.step(1)
	check("STEP", showcase.current_frame == paused + 1, {"before": paused, "after": showcase.current_frame})
	showcase.set_solo_audio(true)
	check("SOLO-AUDIO", not showcase.sprite.visible and showcase.audio_player.playing, {"sprite": showcase.sprite.visible})
	showcase.set_solo_audio(false)
	showcase.set_solo_vfx(true)
	check("SOLO-VFX", showcase.solo_vfx and not showcase.solo_audio and showcase.sprite.visible and not showcase.audio_player.playing, {"audio": showcase.audio_player.playing, "sprite": showcase.sprite.visible})
	check("UI", showcase.scene_list != null and showcase.play_button != null and showcase.step_button != null and showcase.loop_toggle != null and showcase.audio_toggle != null and showcase.vfx_toggle != null, {"controls": 6})
	showcase.queue_free()
	await process_frame
	await process_frame
	_finish()


func _finish() -> void:
	print("[SHOWCASE-S438] done checked=%d declared=%d failed=%d coverage=%s" % [checked, DECLARED, failed, "OK" if checked == DECLARED else "MISMATCH"])
	quit(0 if failed == 0 and checked == DECLARED else 1)
