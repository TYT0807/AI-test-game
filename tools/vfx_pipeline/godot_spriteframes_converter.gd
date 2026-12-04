extends Node2D

func _convert(name: String) -> SpriteFrames:
	var json_text := FileAccess.get_file_as_string("res://%s.json" % name)
	var data: Dictionary = JSON.parse_string(json_text)
	var texture: Texture2D = load("res://%s.png" % name)
	var frames := SpriteFrames.new()
	for item in data["frames"]:
		var rect: Dictionary = item["frame"]
		var atlas := AtlasTexture.new()
		atlas.atlas = texture
		atlas.region = Rect2i(int(rect["x"]), int(rect["y"]), int(rect["w"]), int(rect["h"]))
		frames.add_frame("default", atlas, float(item.get("duration", 33)) / 1000.0)
	var err := ResourceSaver.save(frames, "res://%s.tres" % name)
	if err != OK:
		push_error("SAVE_FAILED %s err=%d" % [name, err])
	return frames

func _ready() -> void:
	for name in ["heavy-cleave", "crit-hit", "coin-collect"]:
		var converted: SpriteFrames = _convert(name)
		var loaded = load("res://%s.tres" % name)
		if loaded == null or loaded.get_frame_count("default") != converted.get_frame_count("default"):
			push_error("ROUNDTRIP_FAILED " + name)
			get_tree().quit(1)
			return
		print("[PIXELFX-GODOT] %s frames=%d roundtrip=OK" % [name, loaded.get_frame_count("default")])
	get_tree().quit(0)
