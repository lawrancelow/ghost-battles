# [p71] 70 截圖問題：開局棟篤笑提示、巡陰目標未開唔出／未達標唔畫紅掣、中文字串、面板開住順帶通知讓位
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RBs = preload("res://game/rebuild/rb.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p71]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float) -> void: await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await t.get_tree().process_frame; await t.get_tree().process_frame
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/p71/%s.png" % n)
func _toasts(m) -> String:
	var tx = ""
	for c in m.toasts.get_children():
		if c.is_queued_for_deletion(): continue
		for r in c.get_children(): if r is RichTextLabel: tx += r.get_parsed_text() + "｜"
	return tx + "｜Q:" + "｜".join(m._toast_q) + "｜S:" + "｜".join(m._soft_q)
func _close_story(t, m) -> void:
	for i in 40:
		var st = J.G.get("Story")
		if not J.t(J.mc(st, "busy", [])): break
		m.story.advance()
		await _w(t, 0.15)
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	var SU = load("res://native/standup.gd")
	var ZDt = load("res://game/zone/zone_data.gd"); ZDt.gate_on = true   # 用真遊戲嘅閘（GB_TEST 預設唔閘，所有地標當開咗——70 截圖嘅棟篤笑／巡陰目標就係咁嚟）
	# 1) 新檔：荒村未開始（qi 0、lv 1）→ 唔預先叫人去睇棟篤笑
	S.qi = 0.0; S.lv = 1.0
	if S.get("rb") is Dictionary: S.rb["on"] = false
	var ann = J.gp(SU.st(), "ann"); if ann is Dictionary: ann.clear()
	SU._announce(); await _w(t, 0.3)
	_chk("新檔未開始：唔出棟篤笑提示", _toasts(m).find("棟篤笑") < 0, _toasts(m))
	KG._fns.clear(); S["kpi"] = null
	RBs.start_fresh(S, true)
	S.seen["prologue_sys"] = true
	J.mc(J.G.get("Quest"), "check", [])
	SU._announce()
	var seen_su = false; var all_tx = []
	for i in 60:   # 開局 30 秒：記低所有彈出提示
		await _w(t, 0.5)
		var tx = _toasts(m)
		if tx.find("棟篤笑") >= 0: seen_su = true
		for c in m.toasts.get_children():
			for r in c.get_children(): if r is RichTextLabel and not all_tx.has(r.get_parsed_text()): all_tx.append(r.get_parsed_text())
		if i == 6: await _shot(t, "a_open_3s")
		if i == 30: await _shot(t, "a_open_15s")
		await _close_story(t, m)
	_chk("荒村開局 30 秒：冇棟篤笑提示", not seen_su, all_tx)
	print("[p71] 開局 30 秒所有提示：", all_tx)
	await _shot(t, "a_open_30s")
	# 2) 任務面板：巡陰目標未開唔出
	var QX = t.get_tree().root.get_node_or_null("QX")
	QX.open("main"); await _w(t, 0.4)
	var tx = ""
	for c in m.sheet_body.get_children(): if c is RichTextLabel: tx += c.get_parsed_text() + "｜"
	_chk("主線頁：巡陰未開唔出「巡陰主線目標」", tx.find("巡陰主線目標") < 0, tx.left(200))
	var red = 0
	for c in m.sheet_body.get_children():
		if c is HBoxContainer:
			for b in c.get_children(): if b is Button and b.text == "領取": red += 1
	_chk("主線頁：冇未達標都紅色嘅「領取」", red == 0, red)
	await _shot(t, "b_panel_main")
	# 3) 面板開住：順帶通知唔疊，關咗先出
	m.show_toast("測試順帶通知", true); await _w(t, 0.3)
	_chk("面板開住：順帶通知唔出", _toasts(m).find("測試順帶通知") < 0 or _toasts(m).find("S:測試順帶通知") >= 0, _toasts(m))
	QX.open("side"); await _w(t, 0.4); await _shot(t, "c_panel_side")
	QX.open("daily"); await _w(t, 0.4)
	var bad_btn = 0
	for c in m.sheet_body.get_children():
		if c is HBoxContainer:
			for b in c.get_children(): if b is Button and b.text == "領取" and b.disabled: bad_btn += 1
	_chk("日常頁：冇灰咗但仲似掣嘅「領取」", bad_btn == 0, bad_btn)
	await _shot(t, "d_panel_daily")
	m.close_sheet(); await _w(t, 0.5)
	_chk("關面板後：順帶通知出返嚟", _toasts(m).find("測試順帶通知") >= 0, _toasts(m))
	await _shot(t, "e_after_close")
	# 已出緊嘅順帶通知：開面板即讓位
	await _w(t, 3.5)
	m.show_toast("第二條順帶通知", true); await _w(t, 0.3)
	QX.open("main"); await _w(t, 0.3)
	var live = ""
	for c in m.toasts.get_children():
		if not c.is_queued_for_deletion() and not c.has_meta("fading"):
			for r in c.get_children(): if r is RichTextLabel: live += r.get_parsed_text()
	_chk("開面板：已出緊嘅順帶通知讓位", live.find("第二條順帶通知") < 0, live)
	m.show_toast("面板內回饋提示"); await _w(t, 0.3)
	_chk("面板內動作回饋（非順帶）照出", _toasts(m).find("面板內回饋提示") >= 0, _toasts(m))
	m.close_sheet(); await _w(t, 0.3)
	# 4) 中文字串
	var old_lang = DB.lang
	DB.lang = "zh"
	var s_zh = QX.T(["新任務：%s（撳左邊「任務」睇）", "新任務：%s（點左邊「任務」查看）"]) % "X"
	DB.lang = old_lang
	_chk("中文版新任務提示唔用粵語", s_zh.find("撳") < 0 and s_zh.find("睇") < 0 and s_zh.find("查看") >= 0, s_zh)
	ZDt.gate_on = false
	print("[p71] RESULT ok=%d bad=%d" % [rows - bad, bad])
