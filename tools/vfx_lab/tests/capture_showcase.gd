extends SceneTree

func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var scene: PackedScene = load("res://showcase.tscn")
	var showcase = scene.instantiate()
	root.add_child(showcase)
	await process_frame
	await physics_frame
	var out_dir := OS.get_environment("SHOWCASE_CAPTURE_DIR")
	if out_dir.is_empty():
		out_dir = "D:/Create/Game/test-1/production/sprint-42/showcase"
	DirAccess.make_dir_recursive_absolute(out_dir)
	for item in showcase.scenes:
		showcase.select_scene(showcase.scenes.find(item))
		showcase.current_frame = int(item["contact_frame"])
		showcase.playing = false
		showcase.hitstop_left = int(item["hitstop_steps"])
		showcase.hitstop_marker.visible = true
		showcase._update_vfx_frame()
		await process_frame
		await process_frame
		var image := root.get_texture().get_image()
		var path := out_dir.path_join("%s.png" % String(item["id"]))
		var result := image.save_png(path)
		print("[SHOWCASE-CAPTURE] %s save=%d size=%s" % [item["id"], result, image.get_size()])
	showcase.queue_free()
	await process_frame
	quit(0)
