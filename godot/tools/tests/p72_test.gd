# [p72] 開局出村門「未開放」提示框被頂欄切走半截 → 牌移低、提示改為撳門先出
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RBs = preload("res://game/rebuild/rb.gd")
const ZV = preload("res://game/zone/zone_view.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p72]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float) -> void: await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await t.get_tree().process_frame; await t.get_tree().process_frame
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/p72/%s.png" % n)
func _toasts(m) -> String:
	var tx = ""
	for c in m.toasts.get_children():
		if c.is_queued_for_deletion(): continue
		for r in c.get_children(): if r is RichTextLabel: tx += r.get_parsed_text() + "｜"
	return tx
func _close_story(t, m) -> void:
	for i in 40:
		if not J.t(J.mc(J.G.get("Story"), "busy", [])): break
		m.story.advance(); await _w(t, 0.15)
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	var ZDt = load("res://game/zone/zone_data.gd"); ZDt.gate_on = true   # 用真遊戲嘅閘
	KG._fns.clear(); S["kpi"] = null
	RBs.start_fresh(S, true)
	S.seen["prologue_sys"] = true
	J.mc(J.G.get("Quest"), "check", [])
	m._nav_on("village")
	for i in 60:
		await _w(t, 0.5)
		if i == 6: await _shot(t, "a_open_3s")
		if i == 30: await _shot(t, "a_open_15s")
		await _close_story(t, m)
	await _shot(t, "a_open_30s")
	m.village.queue_redraw(); await _w(t, 0.3)
	_chk("出村門未開：門上仍有「未開放」牌", ZV.fog_log.has(["gate_lock", "market"]))
	# 牌嘅螢幕位置唔可以喺頂欄後面
	var gp = ZV.gate_pos() - Vector2(0, ZV.GATE_PLATE_UP)
	var V = m.village
	var sp = V.get_global_transform_with_canvas() * gp if V.has_method("get_global_transform_with_canvas") else gp
	var top_h = m.top_bar.get_global_rect().end.y if m.get("top_bar") != null else 0.0
	print("[p72] 牌螢幕 y=", sp.y, " 頂欄底 y=", top_h)
	# 撳出村門 → 出提示
	var tp = ZV.gate_pos() + Vector2(0, -60)
	var ok = ZV.tap(m, tp)
	await _w(t, 0.4)
	_chk("撳出村門：出「出村門未開放…」提示", ok and _toasts(m).find("出村門") >= 0, _toasts(m))
	await _shot(t, "b_gate_tap")
	var QX = t.get_tree().root.get_node_or_null("QX")
	QX.open("main"); await _w(t, 0.5)
	await _shot(t, "c_panel_main")
	QX.close() if QX.has_method("close") else m.close_sheet()
	print("[p72] RESULT ok=%d bad=%d" % [rows - bad, bad])
