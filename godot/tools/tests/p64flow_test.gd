# [p64flow] 上線前驗收（LINES.md「上線前驗收」）：新檔一條龍到市集開張（KPI「龐總」考核過咗＝市集開張）
# 用法：edtest.sh <godot目錄> p64flow res://tools/tests/p64flow_test.gd all 3000　（OB_FEM=1 ＝ 女主）
#   荒村（跟箭頭撳雜物／廢墟／樹）→ 舊主線（qaudit 玩家途徑）→ 考核（跟箭頭修建築；指標達標開考核卡交考核）→ … → 龐總考核過（市集開張）
#   每個彈窗（劇情／橫額／卡）、每次任務切換、每次箭頭目標改變都截圖：/home/claude/docs/qa/p64b/<M|F>/NNN_*.jpg
#   每步驗：村子任務有箭頭（questTarget）；箭頭唔指隨機雜物；隨機雜物唔疊任務目標；卡住 → BAD
#   資源／非建築指標（材料、冥幣、名鬼數）唔夠：測試補（記低 gifts），唔係完成任務
extends "res://tools/tests/qaudit_test.gd"

const RB = preload("res://game/rebuild/rb.gd")
const JK = preload("res://game/rebuild/junk.gd")
const KG = preload("res://game/kpi/kpi_data.gd")
const KU = preload("res://game/kpi/kpi_ui.gd")
var SH := "/home/claude/docs/qa/p64b/M/"
var PFX := "M"
var nshot := 0
var seen_story := {}
var steps := []
var junk_cleared := 0

func _p(m): print("[p64flow] ", m)

func _shot(t, name: String) -> void:
	DirAccess.make_dir_recursive_absolute(SH)
	await RenderingServer.frame_post_draw
	nshot += 1
	t.get_viewport().get_texture().get_image().save_jpg(SH + "%03d_%s.jpg" % [nshot, name.replace(":", "_").replace("/", "_").replace("|", "_")], 0.84)

# 彈窗：劇情／sheet／PopupQ／Theater 先截圖再關（每個劇情場景截第一頁）
func _popups(t, m) -> void:
	for i in 60:
		var busy = false
		var st = m.get("story")
		if st != null and st.get("cur") != null:
			busy = true
			var id = str(st.cur.get("id", ""))
			var k = id if id != "" else "anon_%s" % str(st.cur.sc.get("lines", [[""]])[0]).substr(0, 24)
			if not seen_story.has(k):
				seen_story[k] = true
				await _w(t, 0.5)
				if st.has_method("advance"): st.advance()   # 打字完先截
				await _w(t, 0.2)
				await _shot(t, "story_" + (id if id != "" else "sys"))
			st.skip_scene()
		var Th = J.G.get("Theater")
		if Th != null and J.t(J.gp(Th, "on")): busy = true; await _shot(t, "theater"); J.mc(Th, "close", [true])
		var pq = m.get_node_or_null("PopupQ")
		if pq != null and pq.has_method("busy") and pq.busy():
			busy = true; await _shot(t, "popup")
			if pq.has_method("close_all"): pq.close_all()
		if m.get("sheet") != null and m.sheet.visible:
			busy = true; await _shot(t, "sheet"); m.close_sheet()
		if J.t(J.mc(J.G.get("UI"), "modalOpen", [])): busy = true; await _shot(t, "modal"); J.mc(J.G.get("UI"), "close", [])
		if not busy: return
		await _w(t, 0.15)

func _tap(p: Vector2) -> void: J.mc(J.G.get("Village"), "tap", [p.x, p.y])
func _wait_hero(t) -> void:
	var V = J.G.get("Village")
	for j in 16:
		await _w(t, 0.4)
		if V.hero.get("target") == null and V.hero.get("act") == null: break

# 跟一個地圖目標做嘢（rb.target／KG.map_target 格式）
func _act_target(t, tg: Dictionary, b := "") -> String:
	if tg.is_empty(): return ""
	var p: Vector2 = tg.p
	match str(tg.kind):
		"pile": _tap(p + Vector2(0, -6)); await _w(t, 0.12); return "撳雜物"
		"tree": _tap(p + Vector2(0, -20)); await _wait_hero(t); return "斬樹"
		"zone": return "考核牌"
		_:
			if b != "" and b in RB.ALL and not RB.is_open(b) and not RB.fixing(b) and RB.cleared(b) and not (b in RB.ORDER):
				_rich(); var r = _bld(b, "build"); await _w(t, 0.5); return "建築卡「建造」%s" % str(r)
			_tap(p + Vector2(0, -30)); await _w(t, 0.3); return "撳廢墟／棚"

func _kpi_step(t, m, q) -> String:
	var gid = str(q.gid)
	if not KG.turn(gid):
		var rq = RB.cur_q()
		if rq != null: return await _act_target(t, RB.target(rq), str(rq.get("b", "")))
		await _w(t, 1.0)
		return "等考核官"
	var tb = KG.target_b()
	if tb != "":
		return await _act_target(t, RB.target_bld(tb), tb)
	if KG.all_met(gid):
		m._kpi_go(gid); await _w(t, 0.6); await _popups(t, m)
		m._kpi_go(gid); await _w(t, 0.6)
		await _shot(t, "kpi_card_" + gid)
		var r = KG.submit(gid); m.close_sheet()
		await _w(t, 0.5)
		return "交考核 %s" % str(r)
	# 非建築指標：補（記低）
	for p in KG.progress(gid):
		if p.met: continue
		var nd = {}
		for x in KG.gate(gid).need: if str(x.key) == str(p.key): nd = x
		var lack = float(p.need) - float(p.cur)
		match str(nd.get("kind", "")):
			"mat": load("res://game/outpost/mat.gd").add(str(p.key), lack); gifts.append([_qi(), "考核材料 " + str(p.key), lack])
			"res": KG.give(str(p.key), lack); gifts.append([_qi(), "考核資源 " + str(p.key), lack])
			"fn":
				if str(p.key) == "rebuilt": continue
				var need = float(p.need); KG.register_metric(str(p.key), func(): return need); gifts.append([_qi(), "考核指標 " + str(p.key), need])
			"bld": pass
	return "補考核指標"

func _junk_check(t, m, key: String) -> void:
	if not JK.ON: return
	if JK.list().size() < 3 and randf() < 0.25: JK.spawn()
	var qt = J.mc(J.G.get("Village"), "questTarget", [])
	if qt is Array:
		var tp = Vector2(J.num(qt[0]), J.num(qt[1]))
		for d in JK.list():
			var jp = Vector2(J.num(d.x), J.num(d.y))
			_chk("%s：箭頭唔指隨機雜物" % key, jp.distance_to(tp) > 30.0, [jp, tp])
			_chk("%s：隨機雜物唔疊任務目標" % key, not JK.box_of(jp).grow(6).has_point(tp), [jp, tp])
	for d in JK.list():
		var jp2 = Vector2(J.num(d.x), J.num(d.y))
		_chk("%s：隨機雜物唔喺路面" % key, not JK.road_at(jp2), jp2)

func _clear_one_junk(t, m) -> void:
	if JK.list().is_empty(): return
	var d = JK.list()[0]
	J.mc(J.G.get("Village"), "focus", [J.num(d.x), J.num(d.y)])
	await _w(t, 0.6)
	await _shot(t, "junk_before")
	var jp = Vector2(J.num(d.x), J.num(d.y) - 10)
	var r0 = 0.0
	for k in ["wood", "rice", "planks", "coins"]: r0 += J.num(_S().res.get(k, 0))
	for k in 3: _tap(jp); await _w(t, 0.25)
	await _w(t, 0.2)
	await _shot(t, "junk_cleared")
	var r1 = 0.0
	for k in ["wood", "rice", "planks", "coins"]: r1 += J.num(_S().res.get(k, 0))
	_chk("撳 3 下清走隨機雜物、得回收資源", not JK.list().has(d) and r1 > r0, [r0, r1])
	junk_cleared += 1

func all(t) -> void:
	var fem = OS.get_environment("OB_FEM") == "1"
	PFX = "F" if fem else "M"
	SH = "/home/claude/docs/qa/p64b/%s/" % PFX
	var m = await _boot(t)
	KG.memo_on = true   # [p68] 一條龍用遊戲實際嘅每幀快取
	CTL.attach(m)
	var S = _S()
	if fem: S["hero"] = DB.hero_make("阿珍", "f")
	S["ob"] = S.get("ob", {}) if S.get("ob") is Dictionary else {}
	S.ob["test"] = 1.0
	S.seen["prologue_sys"] = true
	RB.start_fresh(S, true)
	J.mc(_Q(), "check", [])
	await _popups(t, m)
	await _shot(t, "start")
	var last = ""; var same = 0; var lastp = ""; var seen := {}
	var loops = int(OS.get_environment("FLOW_N")) if OS.has_environment("FLOW_N") else 2500
	var market_ok = false
	for loop in loops:
		await _popups(t, m)
		J.mc(_Q(), "check", [])
		if KG.is_open("market"): market_ok = true; break
		var q = J.mc(_Q(), "cur", [])
		if not (q is Dictionary): break
		var tt = str(q.get("t", ""))
		var key = "%s:%s" % [tt, str(q.get("b", q.get("gid", q.get("s", ""))))]
		var qt = J.mc(J.G.get("Village"), "questTarget", [])
		var sub = key + "|" + RB.last_kind + ("|" + str(Vector2i(int(J.num(qt[0])), int(J.num(qt[1])))) if qt is Array else "|none")
		var pr = str(_prog(q)) + sub + str(RB.fixing(str(q.get("b", "")))) + str(KG.met_count(str(q.gid)) if tt == "kpi" else "")
		if pr == lastp: same += 1
		else: same = 0
		lastp = pr
		if same > 60: _chk("「%s」推得郁" % key, false, "STUCK %s" % pr); break
		if not seen.has(sub):
			seen[sub] = true
			var bar = str(m.quest_lbl.get_parsed_text()) + " " + str(m.quest_prog.text)
			var village_task = tt.begins_with("rb_") or tt == "kpi" or tt in ["chop", "rice", "build", "bLevel", "craftPlank", "craftBun"]
			if village_task and not (qt is Array) and tt == "kpi":   # 考核：仲有地圖目標（建築／材料出產地／考核牌）就一定要有箭頭；冇（例如要名鬼數、冥幣，或者全部達標而考核牌唔喺地圖）＝用任務條「前往」開考核卡
				var maponly = false
				for pp in KG.progress(str(q.gid)):
					if pp.met: continue
					for nd in KG.gate(str(q.gid)).need: if str(nd.key) == str(pp.key) and str(nd.kind) in ["bld", "mat"]: maponly = true
				_chk("%s：有地圖目標就有箭頭" % key, not maponly, bar)
				_p("  %s：冇地圖目標（任務條前往→考核卡）" % key)
			elif village_task: _chk("%s：有箭頭" % key, qt is Array, bar)
			if qt is Array: J.mc(J.G.get("Village"), "focus", [J.num(qt[0]), J.num(qt[1])]); await _w(t, 0.5)
			_junk_check(t, m, key)
			steps.append([key, RB.last_kind, bar])
			_p("STEP %s｜箭頭 %s｜%s" % [key, RB.last_kind if qt is Array else "冇", bar])
			await _shot(t, sub.substr(0, 40))
		if loop % 120 == 60 and junk_cleared < 3: await _clear_one_junk(t, m)
		var how = ""
		if tt.begins_with("rb_"): how = await _act_target(t, RB.target(q), str(q.get("b", "")))
		elif tt == "kpi": how = await _kpi_step(t, m, q)
		else:
			var lb = RB._later_build(q)
			if lb != "" and not RB.cleared(lb): how = await _act_target(t, RB.target(q), lb)
			else:
				match tt:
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
		if how == "?": _chk("「%s」有玩家途徑" % key, false, str(q)); break
		if same > 20 and same % 10 == 0: _rich()
		if RB.fixing(str(q.get("b", ""))): await _w(t, 0.5)
	await _popups(t, m)
	await _shot(t, "end")
	_chk("走到市集開張（龐總考核過）", market_ok, "qi=%d gate=%s" % [_qi(), KG.active_gate()])
	_chk("清過隨機雜物", junk_cleared >= 1 or not JK.ON, junk_cleared)
	_p("FLOW %s 截圖 %d 張 → %s" % [PFX, nshot, SH])
	for s in steps: _p("  %s｜%s｜%s" % s)
	for g in gifts: _p("  gift Q%s %s %s" % [str(g[0]), str(g[1]), str(g[2])])
	_p("RESULT ok=%d bad=%d" % [ok, bad])
