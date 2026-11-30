# [p79] 村長破紙毛筆字：頂欄截圖＋放大特寫；檢查紙唔遮等級數字、唔遮好評字
extends RefCounted
const SH := "/home/claude/docs/shots/p79/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p79]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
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
	for lv in [1, 27]:
		m.lv_lbl.text = str(lv)
		await RenderingServer.frame_post_draw
		var img = t.get_viewport().get_texture().get_image()
		img.save_png(SH + "%s_top_lv%d.png" % [tag, lv])
		var cr = img.get_region(Rect2i(0, 0, 200, 110)); cr.resize(800, 440, Image.INTERPOLATE_NEAREST); cr.save_png(SH + "%s_zoom_lv%d.png" % [tag, lv])
	var cz = _find(m, "CunzhangPaper")
	_chk("村長破紙節點存在", cz != null)
	if cz != null:
		var pr = cz.get_global_rect(); var lr = m.lv_lbl.get_global_rect()
		var hp = _find(m, "HaopingTag")
		_chk("紙唔遮好評字", hp == null or not pr.grow(-6).intersects(hp.get_global_rect()), [pr, hp.get_global_rect() if hp else null])
		_chk("紙同等級數字重疊少（數字上緣以下）", pr.end.y - 10 < lr.position.y + lr.size.y * 0.45, [pr, lr])
		_chk("紙喺畫面內", t.get_viewport().get_visible_rect().encloses(pr), pr)
	print("[p79] RESULT ok=%d bad=%d" % [rows - bad, bad])
