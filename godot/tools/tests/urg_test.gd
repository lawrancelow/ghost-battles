# [urg] 老闆 11-29 12:45 急件：頂欄冥幣、化寶爐前期 90 秒一件、考核官等新區發展做齊先嚟、派遣掣、等待期字眼
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RBs = preload("res://game/rebuild/rb.gd")
const JS = preload("res://game/joss/joss.gd")
const SH := "/home/claude/docs/shots/urg/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[urg]   %-46s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	# 1 頂欄冥幣
	var cell = m.res_lbl.coins.get_parent()
	var tag = cell.get_node_or_null("CoinTag")
	_chk("頂欄冥幣格有「冥幣」字", tag != null and tag.text == "冥幣")
	S.res.coins = 12345.0; m.refresh()
	await t.get_tree().create_timer(1.2).timeout
	var lb = m.res_lbl.coins
	_chk("冥幣數字唔切字（5 位）", lb.get_minimum_size().x <= lb.size.x + 0.5, [lb.get_minimum_size().x, lb.size.x])
	await _shot(t, "topbar")
	# 2 化寶爐
	_chk("前期（市集未開）模式", JS.early())
	_chk("前期 90 秒一件", absf(JS.interval_ms(1) * JS.tscale() - 90000.0) < 1.0, JS.interval_ms(1))
	_chk("前期離線最多儲 5 件", JS.cap() == 5)
	_chk("介面講「90 秒」", JS.interval_txt(1).find("90") >= 0, JS.interval_txt(1))
	# 3 考核開放條件
	KG._fns.clear(); S["kpi"] = null
	RBs.start_fresh(S, true)
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	KG.rest_force = true
	var ga = KG.gs("A"); ga["ok"] = true; ga["at"] = KG._now_s() - 10.0
	_chk("A 達標後輪到 B", KG.active_gate() == "B")
	_chk("B：竹林未發展 → 等緊（dev_waiting）", KG.dev_waiting("B"))
	_chk("B：未到（turn=false）", not KG.turn("B"))
	var tx = KG.rest_txt("B")
	_chk("[p69] 任務條講「自由經營：後山竹林」，唔列清單唔數", tx.find("自由經營") >= 0 and tx.find("後山竹林") >= 0 and tx.find("/") < 0, tx)
	_chk("[p69] 自由經營期唔提下一位考核官", tx.find(str(KG.gate("B").get("boss_n", "@@"))) < 0, tx)
	_chk("[p69] 前往提示講點樣令新區旺", KG.dev_hint("B").find("竹林") >= 0, KG.dev_hint("B"))
	var mt = KG.map_target()
	_chk("箭頭指去竹林木牌", mt.get("kind", "") == "zone" and str(mt.get("bid", "")) == "b_bamboo", mt)
	var qp = KG.q_progress({"gid": "B"})
	_chk("[p69] 自由經營期任務條唔數（進度 0/1 但收起）", qp == [0.0, 1.0], qp)

	# 派一隻鬼去竹林＋10 竹
	var NG = load("res://native/game.gd")
	NG.join_ghost("xiaozhi"); NG.join_ghost("tianhua")
	var g0 = null
	for g in S.ghosts: if g.k != "afu": g0 = g; break
	if g0 == null: g0 = S.ghosts[0]
	g0["post"] = "b_bamboo"
	load("res://game/outpost/mat.gd").add("m_bamboo", 10.0)
	_chk("做齊：dev_met", KG.dev_met("B"))
	var rl = KG.rest_left("B")
	_chk("做齊後再隔約 60 秒先到", rl > 50.0 and rl <= 60.0, rl)
	var tx2 = KG.rest_txt("B")
	_chk("等待期字眼講明到咗先計 20 分鐘", tx2.find("到了才開始計 20 分鐘") >= 0 or tx2.find("到咗先開始計 20 分鐘") >= 0, tx2)
	KG.t_add += 61.0
	_chk("隔 60 秒：何大睡到（turn）", KG.turn("B"))
	KG.t_add -= 61.0
	for k in ["tavern", "C", "final", "market"]: _chk("%s 有發展條件" % k, KG.DEV.has(k) and KG.dev_prog(k).size() > 0)
	KG.rest_force = false
	# 4 派遣掣
	J.mc(J.G.get("UI"), "close", [])
	S.bld["bun"] = 1.0
	load("res://ui/menus/menus.gd").open_pick("bun", "bun")
	await t.get_tree().create_timer(0.6).timeout
	var n = _count_named(t.get_tree().root, "DispatchBtn")
	_chk("派人名單每行有「派遣」掣", n >= 1, n)
	await _shot(t, "pick_bun")
	print("[urg] RESULT ok=%d bad=%d" % [rows - bad, bad])
func _count_named(nd: Node, nm: String) -> int:
	var c = 1 if nd.name.begins_with(nm) and nd.is_visible_in_tree() else 0
	for ch in nd.get_children(): c += _count_named(ch, nm)
	return c
