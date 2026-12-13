extends SceneTree
# SPR44・S4-丙・G7 实机可见性采集件（编程侧・主理人 13:0x 令・裁-547 §二-2／裁-549 §三）
#
# 做什么：真实窗口里跑真实工程（res://scene/game.tscn → game_main.gd:316-317 自己 new 出 MenuScript）・
#         拍三帧 1280×720 的**合成态**（菜单还开着・CanvasLayer layer=200・bg 在 _shade 之上 UI 之下）：
#           ① live    ＝在架纹理（menu.gd:40 那枚 load() 回来的 CompressedTexture2D・⛔ 动过盘）
#           ② cand    ＝把候选件字节以 **texture 内存覆写**挂上（Image.load_from_file 走绝对路径・⛔ res://）
#           ③ live_back＝再把原纹理实例换回去・用来当**时间漂移对照**（①==③ ⇒ 两帧之差只可能是那张图）
#
# 边界（逐条对信）：⛔ 写 resources/・⛔ 落盘改 menu.gd 或任何现役脚本・⛔ 改 modulate／遮罩参数・
#                   ⛔ 调 menu.start_game()（那等于关菜单）・⛔ 截裸图（本件拍的是 viewport 合成帧）・
#                   跑完即回滚＝覆写只活在内存里・进程退出即消失・盘上唯一产出＝下面三枚 .png。

var _shots := []


func _initialize() -> void:
	_run.call_deferred()


func _md5_abs(p: String) -> String:
	var f := FileAccess.open(p, FileAccess.READ)
	if f == null:
		return "<unreadable>"
	var hc := HashingContext.new()
	hc.start(HashingContext.HASH_MD5)
	var buf: PackedByteArray = f.get_buffer(65536)
	while buf.size() > 0:
		hc.update(buf)
		buf = f.get_buffer(65536)
	f.close()
	return hc.finish().hex_encode()


func _find_bg(layer: Node) -> TextureRect:
	var stack: Array = [layer]
	while not stack.is_empty():
		var nd: Node = stack.pop_back()
		for ch in nd.get_children():
			stack.append(ch)
			if ch is TextureRect:
				var tr: TextureRect = ch
				if tr.texture != null and String(tr.texture.resource_path).ends_with("generated/cellar_bg.png"):
					return tr
	return null


func _settle() -> void:
	for _k in 8:
		await process_frame
	await RenderingServer.frame_post_draw


func _grab(tag: String, out_dir: String, stamp: String) -> void:
	await _settle()
	var img: Image = root.get_texture().get_image()
	var path := out_dir.path_join("spr44_g7_menu_%s_%s.png" % [tag, stamp])
	var e := img.save_png(path)
	print("[G7] shot tag=%s save_err=%d size=%dx%d fmt=%s -> %s" % [
		tag, e, img.get_width(), img.get_height(), img.get_format(), path])
	_shots.append(path)


func _run() -> void:
	var cand := OS.get_environment("G7_CAND")
	var out_dir := OS.get_environment("G7_OUT")
	var stamp := OS.get_environment("G7_STAMP")
	if out_dir == "":
		out_dir = "res://production/sprint-44/scene/shots"
	if stamp == "":
		stamp = "nostamp"
	DirAccess.make_dir_recursive_absolute(out_dir)
	print("[G7] os=%s・display_server=%s・cand=%s・out=%s・stamp=%s" % [
		OS.get_name(), RenderingServer.get_current_rendering_driver_name(), cand, out_dir, stamp])
	print("[G7] project viewport=%s×%s・window_pos=%s" % [
		str(ProjectSettings.get_setting("display/window/size/viewport_width")),
		str(ProjectSettings.get_setting("display/window/size/viewport_height")),
		str(root.get_position())])
	# 真实主场景＝project.godot 的 run/main_scene・⛔ 我自己拼场景
	var ps: PackedScene = load("res://scene/game.tscn")
	if ps == null:
		print("[G7] FATAL game.tscn load failed")
		quit(1)
		return
	var g: Node = ps.instantiate()
	root.add_child(g)
	await process_frame
	await process_frame
	# 找菜单那层（CanvasLayer layer=200・menu.gd:28）
	var menu_layer: Node = null
	for c in root.get_children():
		if c.get_class() == "CanvasLayer" and int(c.layer) == 200:
			menu_layer = c
	if menu_layer == null:
		for c in g.get_children():
			if c.get_class() == "CanvasLayer" and int(c.layer) == 200:
				menu_layer = c
	if menu_layer == null:
		print("[G7] FATAL menu CanvasLayer(200) not found・菜单没开・⛔ 出无菜单帧")
		quit(1)
		return
	var bg := _find_bg(menu_layer)
	if bg == null:
		print("[G7] FATAL cellar_bg TextureRect not found")
		quit(1)
		return
	var live_tex: Texture2D = bg.texture
	var shade_txt := "n/a"
	var stack: Array = [menu_layer]
	while not stack.is_empty():
		var nd: Node = stack.pop_back()
		for ch in nd.get_children():
			stack.append(ch)
			if ch is ColorRect and shade_txt == "n/a":
				shade_txt = "%s=%s" % [str(ch.get_name()), str((ch as ColorRect).color)]
				break
	print("[G7] bg node=%s・live tex=%s path=%s src_size=%s inst=%d" % [
		str(bg.get_path()), live_tex.get_class(), str(live_tex.resource_path),
		str(live_tex.get_size()), live_tex.get_instance_id()])
	print("[G7] bg modulate=%s・stretch=%d expand=%d・shade(第一枚 ColorRect)=%s" % [
		str(bg.modulate), bg.stretch_mode, bg.expand_mode, shade_txt])
	print("[G7] tree.paused=%s・menu process_mode=%s" % [str(paused), str(menu_layer.process_mode)])
	print("[G7] live res 文件 md5=%s" % _md5_abs("res://resources/texture/generated/cellar_bg.png"))

	await _grab("live", out_dir, stamp)

	if cand == "":
		print("[G7] SKIP cand（G7_CAND 未给）・只出 live 帧")
		quit(0)
		return
	var cf := FileAccess.open(cand, FileAccess.READ)
	var cbytes := 0
	if cf != null:
		cbytes = cf.get_length()
		cf.close()
	print("[G7] cand 文件 md5=%s・bytes=%d" % [_md5_abs(cand), cbytes])
	var ci: Image = Image.load_from_file(cand)
	if ci == null:
		print("[G7] FATAL Image.load_from_file 返回 null・候选件没挂上")
		quit(1)
		return
	print("[G7] cand image=%dx%d fmt=%s・alpha 最大不透明度检查 a(0,0)=%d" % [
		ci.get_width(), ci.get_height(), ci.get_format(), ci.get_pixel(0, 0).a])
	var ct := ImageTexture.create_from_image(ci)
	bg.texture = ct
	print("[G7] mounted・cand tex inst=%d・size=%s" % [ct.get_instance_id(), str(ct.get_size())])
	await _grab("cand", out_dir, stamp)

	# 时间漂移对照：把在架那枚实例换回去（ResourceCache 里同一对象）・再拍一帧
	bg.texture = live_tex
	print("[G7] restored live inst=%d・same_instance_as_before=%s" % [
		live_tex.get_instance_id(), str(bg.texture.get_instance_id() == live_tex.get_instance_id())])
	await _grab("live_back", out_dir, stamp)
	print("[G7] shots=" + ", ".join(_shots))
	print("[G7] DONE・⛔ 本件对 resources/／scripts/ 零写入・覆写只活在内存")
	quit(0)
