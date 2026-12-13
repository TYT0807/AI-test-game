extends SceneTree
# G7 前置只读探针（S4-丙・编程侧）：确认 `--script` 模式下 autoload 单例是否可用、
# 以及 `res://scene/game.tscn` 实例化后菜单节点树是否真的建起来（menu.gd 的 bg TextureRect 找不找得到）。
# ⛔ 不改任何现役脚本・⛔ 写 resources/・⛔ 出图——只 print。

func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var names := ["Assets", "Game", "Data", "Dev", "Validate", "PhantomCameraManager"]
	for n in names:
		print("[G7PRE] autoload_singleton %s has=%s" % [n, str(Engine.has_singleton(n))])
	print("[G7PRE] root_children_at_start=%d" % root.get_child_count())
	var ps: PackedScene = load("res://scene/game.tscn")
	print("[G7PRE] game.tscn loaded=%s" % str(ps != null))
	if ps == null:
		quit(1)
		return
	var g: Node = ps.instantiate()
	root.add_child(g)
	await process_frame
	await process_frame
	print("[G7PRE] root_children_after=%d" % root.get_child_count())
	var menu_layer: Node = null
	for c in root.get_children():
		print("[G7PRE] rootchild %s :: %s" % [c.get_name(), c.get_class()])
		if c.get_class() == "CanvasLayer" and int(c.layer) == 200:
			menu_layer = c
	if menu_layer == null:
		for c in g.get_children():
			print("[G7PRE] gchild %s :: %s" % [c.get_name(), c.get_class()])
			if c.get_class() == "CanvasLayer" and int(c.layer) == 200:
				menu_layer = c
	print("[G7PRE] menu_layer_found=%s" % str(menu_layer != null))
	if menu_layer != null:
		var stack: Array = [menu_layer]
		var hits := 0
		while not stack.is_empty():
			var nd: Node = stack.pop_back()
			for ch in nd.get_children():
				stack.append(ch)
				if ch is TextureRect:
					var tr: TextureRect = ch
					var tx: Texture2D = tr.texture
					var src := "?"
					if tx != null:
						src = "%s %s %dx%d" % [tx.get_class(), tx.resource_path, tx.get_width(), tx.get_height()]
					print("[G7PRE] TextureRect %s tex=%s mod=%s" % [
						tr.get_path(), src, str(tr.modulate)])
					if tx != null and String(tx.resource_path).ends_with("cellar_bg.png"):
						hits += 1
		print("[G7PRE] cellar_bg_texturerect_hits=%d" % hits)
	print("[G7PRE] viewport_size=%s" % str(root.get_visible_rect().size))
	quit(0)
