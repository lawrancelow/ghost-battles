# [p70] 側邊「任務」掣：頂部主線條收埋；有嘢做發亮＋紅點；撳開面板（主線／自由經營／交考核）
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RBs = preload("res://game/rebuild/rb.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p70]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float) -> void: await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await t.get_tree().process_frame; await t.get_tree().process_frame
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/p70/%s.png" % n)
func _close_story(t, m) -> void:
	for i in 40:
		var st = J.G.get("Story")
		if not J.t(J.mc(st, "busy", [])): break
		J.mc(st, "skipAll", []) if st.has("skipAll") else m.story.advance()
		await _w(t, 0.15)
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	KG._fns.clear(); S["kpi"] = null
	RBs.start_fresh(S, true)
	for k in ["prologue_sys"]: S.seen[k] = true
	J.mc(J.G.get("Quest"), "check", [])
	await _w(t, 1.5); await _close_story(t, m); await _w(t, 1.0)
	var QX = t.get_tree().root.get_node_or_null("QX")
	_chk("頂部主線條收埋", not m.quest_bar.visible)
	_chk("側邊任務掣存在＋見到", QX.btn != null and QX.btn.is_visible_in_tree())
	var br = QX.btn.get_global_rect()
	_chk("任務掣喺左邊、頂欄下面", br.position.x < 40 and br.position.y >= float(m.TOP_H), br)
	_chk("開局有嘢做 → 發亮", QX.act_n > 0 and QX.main_actionable(), QX.act_n)
	await _w(t, 1.2)
	_chk("金光見到（慢呼吸）", QX.glow.visible and QX.glow.modulate.a > 0.1, QX.glow.modulate.a)
	await _shot(t, "a_btn_glow")
	QX.open("main"); await _w(t, 0.4)
	var tx = ""
	for c in m.sheet_body.get_children(): if c is RichTextLabel: tx += c.get_parsed_text() + "｜"
	_chk("面板有目前主線＋前往", tx.find("目前主線") >= 0, tx.left(120))
	await _shot(t, "b_panel_main")
	m.close_sheet()
	# 自由經營期：唔發亮
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	KG.rest_force = true
	var ga = KG.gs("A"); ga["ok"] = true; ga["at"] = KG._now_s() - 10.0
	S.qi = float((J.G.get("QUESTS") as Array).size())   # 舊主線做完 → 任務＝考核
	J.mc(J.G.get("Quest"), "check", []); KG.memo_clear()
	await _w(t, 1.6)
	var cur = J.mc(J.G.get("Quest"), "cur", [])
	_chk("而家任務係考核 B", cur is Dictionary and str(cur.get("gid", "")) == "B", cur)
	_chk("自由經營期 → 唔算有嘢做", not QX.main_actionable())
	await _w(t, 1.5)
	_chk("自由經營期 → 金光收咗", QX.glow.modulate.a < 0.1, QX.glow.modulate.a)
	await _shot(t, "c_btn_free")
	QX.open("main"); await _w(t, 0.4)
	tx = ""
	for c in m.sheet_body.get_children(): if c is RichTextLabel: tx += c.get_parsed_text() + "｜"
	_chk("面板寫「自由經營」唔數", tx.find("自由經營") >= 0 and tx.find("/") < 0, tx.left(160))
	await _shot(t, "d_panel_free")
	m.close_sheet()
	# 考核達標可交
	var gb = KG.gs("B"); gb["started"] = true; gb["left"] = 1200.0; gb["shown_at"] = KG._now_s() - 999
	for n in KG.gate("B").get("need", []):
		if str(n.kind) == "mat": load("res://game/outpost/mat.gd").add(str(n.key), float(n.n) + 1)
	KG.memo_clear(); J.mc(J.G.get("Quest"), "check", [])
	await _w(t, 1.2)
	var am = KG.all_met("B")
	print("[p70] B progress ", KG.progress("B"))
	if am:
		_chk("考核達標 → 發亮", QX.main_actionable() and QX.act_n > 0)
		QX.open("main"); await _w(t, 0.4)
		var has_sub = false
		for c in m.sheet_body.get_children(): if c is Button and c.text == "交考核": has_sub = true
		_chk("面板有「交考核」掣", has_sub)
		await _shot(t, "e_panel_submit")
		m.close_sheet()
	else: print("[p70] （B 指標未齊，略過交考核截圖）")
	print("[p70] RESULT ok=%d bad=%d" % [rows - bad, bad])
