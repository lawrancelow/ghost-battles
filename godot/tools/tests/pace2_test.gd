# [pace] 節奏實裝驗收：考核官休息期、升級對白排隊（相隔 45 秒）、開局唔出棟篤笑提示、休息期唔卡關
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const KU = preload("res://game/kpi/kpi_ui.gd")
const RB = preload("res://game/rebuild/rb.gd")
const PACE = preload("res://game/pace/pace.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[pace2]   %-46s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s): await t.get_tree().create_timer(s).timeout
func _fill(gid: String) -> void:
	for p in KG.progress(gid):
		var nd = {}
		for x in KG.gate(gid).need: if str(x.key) == p.key: nd = x
		var lack = float(p.need) - float(p.cur)
		if lack <= 0: continue
		match str(nd.kind):
			"mat": load("res://game/outpost/mat.gd").add(p.key, lack)
			"res": KG.give(p.key, lack)
			"bld": J.G.S.bld[p.key] = float(p.need)
			"fn": KG.register_metric(p.key, func(): return float(p.need))
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.5)
	var S = J.G.S
	KG.rest_force = true; PACE.force = true
	KG._fns.clear(); S["kpi"] = null
	RB.start_fresh(S, true)
	await _w(t, 1.0)
	# ① 開局唔出「冥街夜市棟篤笑今晚登台」
	var ann = false
	for c in m.toasts.get_children():
		if c.get_child_count() and str(c.get_child(0).get("text")).contains("棟篤笑"): ann = true
	_chk("荒村開局：冇「棟篤笑今晚登台」提示", not ann)
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	var Q: Array = J.G.get("QUESTS"); var qs = -1
	for i in Q.size(): if str(Q[i].get("t")) == "stage": qs = i; break
	S.qi = float(qs)
	var q = KG.cur_q(Q[qs])
	_chk("新手連串完：任務條轉做考核任務", q is Dictionary and J.t(q.get("kpi")), q)
	_chk("陳不辦休息期：約 3 分鐘", absf(KG.rest_left("A") - KG.REST_FIRST) < 3.0, KG.rest_left("A"))
	_chk("休息期：陳不辦未輪到（唔會巡查）", not KG.turn("A"))
	_chk("休息期任務條講「開季度會」同幾耐", str(q.text).contains("開完會") and str(q.text).contains("分鐘") and str(q.text).contains("民宅可住"), q.text)
	_chk("休息期：考核要嘅民宅已經可以修（預先準備）", load("res://native/game.gd").bld_unlocked("home"))
	J.mc(J.G.get("Quest"), "check", []); m.refresh(); await _w(t, 0.5)
	var qtp = J.mc(J.G.get("Village"), "questTarget", [])
	_chk("休息期：箭頭指住考核要修嘅建築（下一棟或民宅）", qtp is Array and KG.target_b() != "", [qtp, KG.target_b()])
	await RenderingServer.frame_post_draw
	DirAccess.make_dir_recursive_absolute("/home/claude/docs/shots/pace/")
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/pace/rest_bar.png")
	_chk("休息期任務條字唔切（[p70] 任務條收埋就唔計）", not m.quest_bar.visible or m.quest_lbl.get_content_height() <= m.quest_lbl.size.y + 1.0, [m.quest_lbl.get_content_height(), m.quest_lbl.size.y])
	m._kpi_go("A"); await _w(t, 0.3)
	_chk("休息期撳任務條：唔開巡查劇情", m.story.get("cur") == null)
	var NG = load("res://native/game.gd")
	KG.gs("A")["shown_at"] = J.num(KG.gs("A").shown_at) - KG.REST_FIRST - 1.0
	_chk("休息期完：陳不辦輪到", KG.turn("A"))
	KU.eat_news(m); await _w(t, 0.2)
	var arr = false
	for c in m.toasts.get_children():
		if c.get_child_count() and str(c.get_child(0).get("text")).contains("到村口"): arr = true
	for x in m._toast_q: if str(x).contains("到村口"): arr = true   # [urg] 提示一次出一個，其餘排隊
	_chk("休息期完：提示「考核官到村口」（提示，唔彈窗）", arr and m.story.get("cur") == null)
	KG.start("A"); _fill("A")
	var o = KG.submit("A")
	_chk("陳不辦達標", J.t(o.get("ok")))
	var nx = KG.active_gate()
	_chk("下一位（%s）唔會即刻嚟：要先發展新區" % nx, not KG.turn(nx) and KG.dev_waiting(nx), KG.rest_txt(nx))
	load("res://native/game.gd").join_ghost("xiaozhi")
	for g in S.ghosts:   # [urg] 派一隻鬼去竹林＋收 10 竹
		if str(g.k) != "afu": g["post"] = "b_bamboo"; break
	load("res://game/outpost/mat.gd").add("m_bamboo", 10.0)
	var CBt = load("res://game/outpost/chain_bld.gd")   # [p72] 66 起發展期仲要起好下一位考核要嘅加工廠（例如破篾棚）——測試跟返
	for p in KG.dev_prog(nx):
		if str(p.k) == "make" and not p.met:
			for b in CBt.new_blds():
				if CBt.outs(b).has(str(p.key)) and not CBt.CF.is_field(b):
					var od = str(CBt.def(b).get("old", "")); S.bld[od if od != "" else b] = 1.0; break
	_chk("[p72] 發展期條件包括起好加工廠，起好後全部達成", KG.dev_prog(nx).all(func(p): return p.met), KG.dev_prog(nx))
	_chk("發展做齊：再隔約 1 分鐘先到", not KG.turn(nx) and KG.rest_left(nx) > 0.0 and KG.rest_left(nx) <= KG.DEV_GAP + 0.5, KG.rest_left(nx))
	KG.gs(nx)["dev_at"] = J.num(KG.gs(nx).get("dev_at", 0.0)) - KG.DEV_GAP - 1.0
	_chk("1 分鐘後：%s 輪到" % nx, KG.turn(nx))
	# ② 升級對白排隊
	while m.story.get("cur") != null: m.story.skip_scene(); await _w(t, 0.1)
	PACE.q.clear(); PACE.last_s = -1e9
	S.lv = 4.0; S.exp = 0.0
	var NGm = load("res://native/game.gd")
	NGm.gain_exp(NGm.exp_need(4.0) + NGm.exp_need(5.0) + 1.0)   # 一次連升兩級（5、6 級都有獎勵對白）
	await _w(t, 0.5)
	_chk("連升兩級：第一個獎勵對白出咗", m.story.get("cur") != null, PACE.pending())
	_chk("第二個排隊（唔即刻疊住出）", PACE.pending() == 1, PACE.pending())
	m.story.skip_scene(); await _w(t, 1.0)
	_chk("第一個睇完：45 秒內第二個唔出", m.story.get("cur") == null and PACE.pending() == 1)
	PACE.last_s -= PACE.GAP + 1.0
	await _w(t, 0.5)
	_chk("45 秒後：第二個出（冇丟）", m.story.get("cur") != null and PACE.pending() == 0)
	m.story.skip_scene(); await _w(t, 0.3)
	m.open_sheet("測試面板"); PACE.push({"style": "sys", "lines": [["系統", "測試"]]}); PACE.last_s = -1e9
	await _w(t, 0.5)
	_chk("開住面板（玩家做緊嘢）：獎勵對白唔插隊", m.story.get("cur") == null and PACE.pending() == 1)
	m.close_sheet(); await _w(t, 0.5)
	_chk("閂咗面板：對白出", m.story.get("cur") != null)
	m.story.skip_scene()
	KG.rest_force = false; PACE.force = false
	print("[pace2] RESULT ok=%d bad=%d" % [rows - bad, bad])
