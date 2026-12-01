# [p73] 頂欄只得槐木／糯米／冥幣／陰兵＋「全部資源」；戰力同好評分開；主公→村長；箱子→衣箱
extends RefCounted
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p73]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await t.get_tree().process_frame; await t.get_tree().process_frame
	DirAccess.make_dir_recursive_absolute("/home/claude/docs/shots/p73")
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/p73/%s.png" % n)
func _all_text(n: Node, acc: Array) -> void:
	if n is Label and n.is_visible_in_tree(): acc.append(n.text)
	if n is Button and n.is_visible_in_tree(): acc.append(n.text)
	for c in n.get_children(): _all_text(c, acc)
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	S.res.coins = 166.0; S.res.wood = 55.0; S.res.rice = 140.0; S.res.planks = 39.0; S.res.buns = 12.0; S.res.troops = 70.0
	m.refresh(); await t.get_tree().create_timer(1.0).timeout
	_chk("頂欄只得 4 格", m.res_lbl.keys().size() == 4 and m.res_lbl.has("wood") and m.res_lbl.has("rice") and m.res_lbl.has("coins") and m.res_lbl.has("troops"), m.res_lbl.keys())
	var ab = m.find_child("AllResBtn", true, false)
	_chk("有「全部資源」掣", ab != null and ab.is_visible_in_tree())
	var tag = m.find_child("HaopingTag", true, false)
	_chk("好評條左邊有「好評」字", tag != null and tag.text == "好評")
	var pl = m.find_child("PowerLbl", true, false)
	_chk("戰力唔再疊喺好評條上", pl != null and not Rect2(pl.global_position, pl.size).intersects(Rect2(m.exp_bar.global_position, m.exp_bar.size)), [pl.global_position, m.exp_bar.global_position, m.exp_bar.size] if pl else null)
	_chk("戰力唔疊好評數字", pl != null and not Rect2(pl.global_position, pl.size).intersects(Rect2(m.exp_txt.global_position, m.exp_txt.size)))
	await _shot(t, "a_top")
	var acc = []; _all_text(m, acc)
	var j = " ".join(acc)
	_chk("畫面冇「主公」", j.find("主公") < 0)
	_chk("頂欄寫「村長」（p78 起「村長」烘焙入公告欄圖 lv_board）", j.find("村長") >= 0 or ResourceLoader.exists("res://assets/ui/kit/lv_board.webp"))
	_chk("底部導航寫「衣箱」", j.find("衣箱") >= 0 and j.find("箱子") < 0, "")
	ab.pressed.emit(); await t.get_tree().create_timer(0.6).timeout
	var sv = m.get_node_or_null("StoreView")
	_chk("撳「全部資源」開倉庫總覽", sv != null)
	await _shot(t, "b_allres")
	if sv != null:
		var acc2 = []; _all_text(sv, acc2); var j2 = " ".join(acc2)
		_chk("總覽有分級（二級＝棺材板等）", j2.find("二級") >= 0 and j2.find("三級") >= 0, "")
		sv.queue_free()
	print("[p73] RESULT ok=%d bad=%d" % [rows - bad, bad])
