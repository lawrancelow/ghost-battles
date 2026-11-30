# [p78] 等級區公告欄 A：lv1／27／100 截圖；檢查唔遮好評、唔遮資源格、數字喺木牌內、三位數放得落
extends RefCounted
const SH := "/home/claude/docs/shots/p78/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p78lv]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _find(n, nm):
	if n.name == nm: return n
	for c in n.get_children():
		var r = _find(c, nm)
		if r != null: return r
	return null
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await t.get_tree().create_timer(0.8).timeout
	var tag = "F" if OS.has_environment("OB_FEM") else "M"
	var bd = _find(m, "LvBoard")
	_chk("公告欄節點存在", bd != null)
	var hp = _find(m, "HaopingTag")
	var orig = G.S.lv
	for lv in [1, 27, 100]:
		G.S.lv = lv; m.refresh()
		for i in 3: await RenderingServer.frame_post_draw
		_chk("lv%d 數字顯示正確" % lv, m.lv_lbl.text == str(lv), m.lv_lbl.text)
		var img = t.get_viewport().get_texture().get_image()
		img.save_png(SH + "%s_top_lv%d.png" % [tag, lv])
		var cr = img.get_region(Rect2i(0, 0, 225, 110)); cr.resize(900, 440, Image.INTERPOLATE_LANCZOS); cr.save_png(SH + "%s_zoom_lv%d.png" % [tag, lv])
		if bd != null:
			var br = bd.get_global_rect(); var lr = m.lv_lbl.get_global_rect()
			var fw = m.lv_lbl.get_theme_font("font").get_string_size(m.lv_lbl.text, HORIZONTAL_ALIGNMENT_LEFT, -1, m.lv_lbl.get_theme_font_size("font_size")).x
			_chk("lv%d 數字寬度放得落木牌（%.0f≤%.0f）" % [lv, fw, lr.size.x], fw <= lr.size.x)
			_chk("lv%d 數字喺公告欄內" % lv, br.encloses(lr), [br, lr])
	G.S.lv = orig; m.refresh()
	if bd != null:
		var br = bd.get_global_rect()
		_chk("唔遮好評字", hp == null or not br.intersects(hp.get_global_rect()), [br, hp.get_global_rect() if hp else null])
		var grid_l = 76.0
		_chk("唔入資源格（右邊 ≤ 76）", br.end.x <= grid_l + 0.5, br)
		_chk("喺畫面內、喺頂欄高度內", br.position.y >= 0 and br.end.y <= 102.5 and br.position.x >= 0, br)
	print("[p78lv] RESULT ok=%d bad=%d" % [rows - bad, bad])
