# [p78] 箱子換衣箱造型（綠／藍／紫），衣箱面板截圖
extends RefCounted
const SH := "/home/claude/docs/shots/p78/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p78c]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await t.get_tree().create_timer(0.6).timeout
	for k in ["g", "b", "p"]: _chk("chest_yx_%s 入咗 Spr" % k, Spr.ok("chest_yx_" + k) and Spr.get_tex("chest_yx_" + k) != null)
	var S = J.G.get("S"); S.chests.g = 3; S.chests.b = 2; S.chests.p = 1
	var Mn = load("res://ui/menus/menus.gd")
	Mn.open_chest(); await t.get_tree().create_timer(0.8).timeout
	await _shot(t, "chest_panel")
	var n = 0
	var stack = [m]
	while stack.size():
		var x = stack.pop_back()
		for c in x.get_children(): stack.append(c)
		if x.get_script() != null and str(x.get_class()) == "Control" and x.get("k") != null and x.has_method("_draw") and x.custom_minimum_size == Vector2(72, 60):
			n += 1
			var r = x.get_global_rect(); var vp = t.get_viewport().get_visible_rect()
			_chk("箱圖 %s 喺畫面內唔切" % x.k, vp.encloses(r), r)
	_chk("三款箱都有圖示", n == 3, n)
	Mn.close_hook() if Mn.has_method("close_hook") else null
	print("[p78c] RESULT ok=%d bad=%d" % [rows - bad, bad])
