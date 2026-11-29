# [pace] 前期節奏體檢：新荒村存檔照玩家路徑一路玩，記低每個「打斷玩家」嘅事件同時間
# 輸出 /home/claude/meeting/pace/events.json（t＝模擬秒，q＝當時任務，act＝玩家當時做緊乜）＋ gifts（測試補嘅資源／好評，用嚟換算真實時間）
extends "res://tools/tests/qaudit_test.gd"
const RB = preload("res://game/rebuild/rb.gd")
const KG = preload("res://game/kpi/kpi_data.gd")
const KU = preload("res://game/kpi/kpi_ui.gd")
const JOSS = preload("res://game/joss/joss.gd")
const PACE = preload("res://game/pace/pace.gd")
var vclock := 0.0   # 快進：休息期／對白排隊用虛擬時間跳過（記低跳咗幾多）
var AFTER := OS.get_environment("PACE_AFTER") == "1"
var ev: Array = []
var act := "開局"
var _last := {}
var tw0 := 0
var mref = null
func _now() -> float: return float(Time.get_ticks_msec() - tw0) / 1000.0 + vclock
func _e(kind: String, what: String, forced := false) -> void:
	ev.append({"t": snappedf(_now(), 0.1), "sim": snappedf(simt, 0.1), "kind": kind, "what": what, "forced": forced, "act": act, "lv": J.num(_S().lv), "qi": _qi()})
	_p("EV %6.1f %-7s %s%s ｜在做：%s" % [_now(), kind, what, "（強制）" if forced else "", act])
func _poll() -> void:
	var m = mref
	if m == null or not is_instance_valid(m): return
	var S = _S()
	var qt = str(m.quest_lbl.get_parsed_text()) if m.get("quest_lbl") else ""
	if qt != _last.get("q", ""): _last["q"] = qt; _e("任務", qt)
	var lv = J.num(S.lv)
	if lv != J.num(_last.get("lv", lv)):
		var LU = J.G.get("LEVEL_UNLOCKS")
		var u = LU.get(str(int(lv))) if LU is Dictionary else null
		_e("升級", "升到 %d 級%s" % [int(lv), ("：" + str(u.name) + "（" + str(u.desc) + "）") if u is Dictionary else ""], u is Dictionary)
	_last["lv"] = lv
	var seen: Dictionary = S.get("seen", {})
	if _last.has("seen"):
		for k in seen: if not (_last.seen as Dictionary).has(k): _e("劇情", str(k), true)
	_last["seen"] = seen.duplicate()
	var st = m.get("story")
	if st != null and st.get("cur") != null:
		var sc = st.cur.get("sc", {}) if st.cur is Dictionary else {}
		var sid = str(st.cur.get("id", "")) + "|" + str(sc.get("title", "")) + "|" + (str(sc.lines[0][1]).left(24) if sc is Dictionary and sc.get("lines") is Array and sc.lines.size() else "")
		if sid != _last.get("story", ""): _last["story"] = sid; _e("對白窗", sid, true)
	else: _last["story"] = ""
	var sh = str(m.sheet_title.text) if m.get("sheet") != null and m.sheet.visible else ""
	if sh != _last.get("sheet", ""): _last["sheet"] = sh; if sh != "": _e("面板", sh)
	var bn = str(m.banner_lbl.text) if m.get("banner_lbl") != null and m.banner_lbl.is_visible_in_tree() else ""
	if bn != _last.get("banner", ""): _last["banner"] = bn; if bn != "": _e("橫額", bn)
	if m.get("toasts") != null:
		var n = m.toasts.get_child_count()
		for i in n:
			var c = m.toasts.get_child(i)
			if not c.has_meta("pace"):
				c.set_meta("pace", 1)
				var tx = str(c.get_child(0).get_parsed_text()) if c.get_child_count() and c.get_child(0) is RichTextLabel else "?"
				_e("提示", tx)
	var NG = load("res://native/game.gd")
	var ul = []
	for b in (J.G.get("BUILDINGS") as Dictionary): if NG.bld_unlocked(b): ul.append(b)
	if _last.has("ul"):
		for b in ul: if not b in _last.ul: _e("解鎖", RB.bname(b))
	_last["ul"] = ul
	var gk = KG.active_gate() if KG.on() else ""
	var ks = "%s|turn=%s|start=%s" % [gk, str(KG.turn(gk)) if gk != "" else "", str(J.t(KG.gs(gk).get("started"))) if gk != "" else ""]
	if ks != _last.get("kpi", ""): _last["kpi"] = ks; _e("考核", ks)
	var jc = JOSS.count() if JOSS.lv() > 0 else 0
	if jc > int(_last.get("joss", 0)): _e("包裹", "化寶爐有包裹（%d 件）" % jc)
	_last["joss"] = jc
func _w(t, s: float):
	var e = 0.0
	while e < s:
		var d = minf(0.1, s - e)
		await t.get_tree().create_timer(d).timeout
		e += d; simt += d * Engine.time_scale
		_poll()
func _act_rb(t, m, q) -> String:
	var tg = RB.target(q)
	if tg.is_empty(): return ""
	var p: Vector2 = tg.p
	var V = J.G.get("Village")
	match str(tg.kind):
		"pile":
			J.mc(V, "tap", [p.x, p.y - 4]); await _w(t, 0.6); return "撳雜物"
		"tree":
			J.mc(V, "tap", [p.x, p.y - 20])
			for j in 14:
				await _w(t, 0.5)
				if V.hero.get("target") == null and V.hero.get("act") == null: break
			return "斬樹"
		_:
			J.mc(V, "tap", [p.x, p.y - 30]); await _w(t, 0.8); return "撳廢墟／棚"
	return ""
func _kpi(t, m, gid: String) -> String:
	act = "考核：" + gid
	if not J.t(KG.gs(gid).get("started")):
		m._kpi_go(gid); await _w(t, 1.0)
		for i in 40:
			var st = m.get("story")
			if st == null or st.get("cur") == null: break
			st.advance(); await _w(t, 0.25)
		await _w(t, 0.5)
	if m.sheet.visible: m.close_sheet()
	# 補指標（記低：真玩家要自己做）
	for p in KG.progress(gid):
		if p.met or p.skip: continue
		var nd = {}
		for x in KG.gate(gid).need: if str(x.key) == p.key: nd = x
		var lack = float(p.need) - float(p.cur)
		gifts.append([_qi(), "考核指標 " + str(p.key), lack])
		match str(nd.kind):
			"mat": load("res://game/outpost/mat.gd").add(p.key, lack)
			"res": KG.give(p.key, lack)
			"bld": _S().bld[p.key] = maxf(J.num(_S().bld.get(p.key, 0)), float(p.need)); if RB.ever(): RB.st().open[p.key] = 1.0
			"fn": KG.register_metric(p.key, func(): return float(p.need))
	await _w(t, 0.5)
	KU._submit(m, gid); await _w(t, 1.0)
	for i in 60:
		var st = m.get("story")
		if st == null or st.get("cur") == null: break
		st.advance(); await _w(t, 0.2)
	return "交考核"
func all(t) -> void:
	tw0 = Time.get_ticks_msec()
	var m = await _boot(t); mref = m
	Engine.time_scale = 1.0
	var S = _S()
	S["ob"] = S.get("ob", {}) if S.get("ob") is Dictionary else {}
	S.seen["prologue_sys"] = true
	RB.start_fresh(S, true)
	J.mc(_Q(), "check", [])
	_poll()
	CTL.attach(m)
	if AFTER: KG.rest_force = true; PACE.force = true
	var last = ""; var same = 0
	var lim = int(OS.get_environment("PACE_N")) if OS.has_environment("PACE_N") else 400
	for loop in lim:
		await _skip(t, 2)
		J.mc(_Q(), "check", [])
		var q = J.mc(_Q(), "cur", [])
		if not (q is Dictionary): break
		var key = str(q.get("t")) + ":" + str(q.get("b", q.get("s", q.get("n", "")))) + ":" + str(_prog(q))
		if key == last: same += 1
		else: same = 0
		last = key
		if same > 25: _e("卡住", key); if _qi() < 60: _S()["qi"] = float(_qi() + 1); same = 0; continue
		if _qi() >= 34 or simt > 2400: break
		act = _qtext(q)
		if AFTER and PACE.pending() > 0:
			var lft = PACE.GAP - (PACE._now() - PACE.last_s)
			if lft > 0: _e("快進", "升級對白排隊，等 %d 秒（玩家照玩）" % int(lft)); vclock += lft; PACE.last_s -= lft
			await _w(t, 0.5)
		if AFTER and J.t(q.get("kpi")):
			var g0 = KG.active_gate()
			var rl = KG.rest_left(g0)
			if rl > 0.0:
				_e("休息期", "考核官「%s」休息 %d 秒：玩家自由經營" % [str(KG.gate(g0).get("boss_n", "")), int(rl)])
				vclock += rl
				var gl = KG.gates(); var idx = -1
				for i in gl.size(): if str(gl[i].id) == g0: idx = i
				if idx == 0: KG.gs(g0)["shown_at"] = J.num(KG.gs(g0).get("shown_at", 0)) - rl - 1.0
				else: KG.gs(str(gl[idx - 1].id))["at"] = J.num(KG.gs(str(gl[idx - 1].id)).get("at", 0)) - rl - 1.0
				await _w(t, 0.5)
				continue
		var how = await _act_rb(t, m, q)
		if how != "": continue
		if J.t(q.get("kpi")):
			var gid = KG.active_gate()
			if gid != "" and KG.turn(gid): await _kpi(t, m, gid); continue
			_e("等待", "考核未輪到：" + _qtext(q)); _rich()
			for b in RB.ALL: if not RB.is_open(b) and RB.cleared(b): pass
			await _w(t, 2.0); continue
		match str(q.t):
			"chop": how = await _do_field(t, m, q, "tree")
			"rice": how = await _do_field(t, m, q, "paddy")
			"craftPlank", "craftBun": how = await _do_craft(t, q)
			"build": how = await _do_build(t, q)
			"bLevel": how = await _do_blevel(t, q)
			"level": how = await _do_level(t, q)
			"assign": how = await _do_assign(t, q)
			"ghostLv": how = await _do_ghostlv(t, q)
			"recruit": how = await _do_recruit(t, q)
			"drill": how = await _do_drill(t, q)
			"feast": how = await _do_feast(t, q)
			"stage": how = await _do_stage(t, m, q)
			"sell": how = await _do_sell(t, m, q)
			"guard": how = await _do_guard(t, m, q)
			_: how = "?"
		if how == "?" or how == "": _e("未知任務", str(q))
		await _w(t, 0.3)
	var f = FileAccess.open(("/home/claude/meeting/pace/events_after.json" if AFTER else "/home/claude/meeting/pace/events.json"), FileAccess.WRITE)
	f.store_string(JSON.stringify({"events": ev, "gifts": gifts, "simt": simt, "qi": _qi(), "lv": J.num(_S().lv)}, " "))
	f.close()
	_p("RESULT ok=%d bad=%d events=%d gifts=%d simt=%d" % [ok, bad, ev.size(), gifts.size(), int(simt)])
