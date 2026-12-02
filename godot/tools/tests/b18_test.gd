# [i18n 第二期 B 組] 陽間街（street）／樓裡有鬼（tower、tower_unit、tower_lift）／站崗（station）文字自檢
# 用法：bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godot目錄> <tag> res://tools/tests/b18_test.gd <dump|shots> 1500
#   dump：同一劇本（固定種子）行樓裡有鬼（大樓＋入屋＋故事／結算面板）＋陽間街地盤（地圖、地盤、起設備卡、派鬼卡、有名鬼卡）＋站崗面板，
#         收集全部畫出嚟（Recorder）／DOM 入面嘅字，寫去 $B18_OUT/<語言>.txt（預設 /tmp/b18/）。改前改後對比：繁中、粵語要逐字一樣。
#   unit：tower_i18n 函數（繁中粵語原樣、樓層名按語言生成冇撞名、模板填值、分隔符、萬→K）
#   shots：六種語言（繁中、粵語、簡中、英、日、韓）逐個畫面截圖 /home/claude/docs/qa/i18n/b/，
#          英韓畫出嚟嘅字唔可以有漢字（照留嘅 dict_key 除外）；簡中日文列缺譯；全部列「未翻譯模板（等翻譯組）」。
extends RefCounted

var ok := 0
var bad := 0
var OUT := "/home/claude/docs/qa/i18n/b/"
var report := {}
var _cjk: RegEx = null

func _p(m): print("[b18] ", m)
func _ck(c: bool, msg: String) -> void:
	if c: ok += 1
	else: bad += 1; _p("BAD " + msg)
func _w(t, s: float): await t.get_tree().create_timer(s, true, false, true).timeout
func _main(t): return t.get_tree().root.get_node_or_null("Main")
func _done() -> void:
	if not report.is_empty():
		var f = FileAccess.open(OUT + "report_%s.json" % report.get("mode", "x"), FileAccess.WRITE)
		if f: f.store_string(JSON.stringify(report, " ", false)); f.close()
	_p("RESULT ok=%d bad=%d" % [ok, bad])

func _boot(t):
	var m = null
	for i in 160:
		await _w(t, 0.5)
		m = _main(t)
		if m and m.get("loading") == null and J.G.get("S") is Dictionary: break
	await _w(t, 1.0)
	if m and m.has_method("_hide_title"): m._hide_title()
	for i in 16:
		if m and m.story.cur != null: m.story.skip_scene()
		await _w(t, 0.2)
	return m

func _has_cjk(s: String) -> bool:
	if _cjk == null: _cjk = RegEx.create_from_string("[\\x{3400}-\\x{9fff}\\x{f900}-\\x{faff}]")
	return _cjk.search(s) != null

# ---------- 收字 ----------
func _rec_strs(rec, out: Array, depth := 0) -> void:
	if rec == null or depth > 6: return
	for c in rec.cmds:
		if c[0] == 7: out.append(str(c[3]))
		elif c[0] == 11: _rec_strs(c[1], out, depth + 1)
func _dom_strs(el, out: Array, depth := 0) -> void:
	if el == null or depth > 60 or not (el is El): return
	if el.tagName == "#TEXT":
		var s = str(el.props.get("textContent", "")).strip_edges()
		if s != "": out.append(s)
	if el.rec != null: _rec_strs(el.rec, out)
	for c in el.children: _dom_strs(c, out, depth + 1)
func _dom_all(out: Array) -> void:
	var b = J.gp(J.G.document, "body")
	_dom_strs(b, out)
func _q(sel: String): return J.S_document_("querySelector", [sel])
func _rmq(sel: String) -> void:
	var el = _q(sel)
	if el != null: J.mc(el, "remove", [])

func _set_lang(lg: String) -> void:
	if DB.has_method("set_loc"): DB.set_loc(lg, false)
	else: DB.set_lang("yue" if lg == "yue" else "zh")
	var LG = J.G.get("LANG")
	if LG != null: J.mc(LG, "set", [DB.lang])

# ---------- 樓裡有鬼：固定種子劇本（同 xc_l3 一樣嘅撳法），每 20 格收 HUD／入屋畫面／飄字／對白 ----------
func _tw_cap(X, U, out: Array, f: int) -> void:
	var r = Recorder.new(); var c = Ctx.new(r)
	J.cl(X.hudDraw, null, [c])
	var a: Array = []
	_rec_strs(r, a)
	if U != null and J.t(J.cl(J.gp(U, "on"), null, [])):
		var r2 = Recorder.new(); var c2 = Ctx.new(r2)
		J.cl(J.gp(U, "drawN"), null, [c2, 390.0, 844.0])
		_rec_strs(r2, a)
	var G = J.cl(J.gp(X, "G"), null, [])
	for fl in G.floats: a.append("float:" + J.str(fl.t))
	for h in G.res: if h.get("say") is String and J.num(h.get("sayT")) > 0: a.append("say:" + str(h.say))
	for h in G.guards: if h.get("say") is String and J.num(h.get("sayT")) > 0: a.append("say:" + str(h.say))
	for q in G.get("quests", []): a.append("quest:" + J.str(q.t))
	var seen := {}
	for s in a:
		if seen.has(s) or not _has_cjk(s) and not s.begins_with("float:"): continue
		seen[s] = true; out.append("%d|%s" % [f, s])

func _tower(out: Array) -> void:
	var TW = J.gp(J.G.window, "TW"); var X = J.gp(J.G.window, "TWX"); var U = J.gp(J.G.window, "UNIT")
	var S0 = J.G.S.duplicate(true)
	for cs in [[12345.0, "flat"], [99.0, "shop"]]:
		J.G["S"] = S0.duplicate(true)
		seed(int(cs[0]) * 3 + 11)
		J.mc(TW, "ng", [cs[0], cs[1]])
		var dt = 0.05
		for f in 3800:
			var G = J.cl(J.gp(X, "G"), null, [])
			if J.t(G.get("over")): break
			var ai = int(J.num(G.active)); var g = G.gh[ai]
			if G.get("choice") is Array and f % 7 == 0: J.mc(TW, "choose", [float(f % 3)])
			if f % 45 == 5:
				var hs = []
				for r in G.res: if J.str(r.state) == "home": hs.append(r)
				if hs.size(): var r = hs[(f / 45) % hs.size()]; J.mc(TW, "goto", [float(ai), r.unit.id])
			if f % 50 == 30: J.mc(TW, "press", ["scare"])
			if f % 131 == 60: J.mc(TW, "press", ["inv"])
			if f % 77 == 40:
				var A = J.mc(TW, "ctx", [])
				if A != null: out.append("%d|ctx:%s" % [f, J.str(J.gp(A, "t"))])
				J.mc(TW, "act", [])
			if f % 210 == 100: J.mc(TW, "press", ["gh" + str((f / 210) % 3)])
			if f % 10 == 3 and J.num(g.energy) >= 100 and not J.t(g.home): J.mc(TW, "ult", [float(ai)])
			if f % 97 == 50: J.mc(TW, "tap", [float(60 + (f * 37) % 270), float(140 + (f * 53) % 420)])
			if f == 1200: J.mc(TW, "press", ["story"])
			if f == 1260: J.mc(TW, "press", ["closeStory"])
			if f == 2600:
				var pid = ""
				for k in G.nodes: if J.str(G.nodes[k].kind) == "portal": pid = k
				J.mc(TW, "goto", [float(ai), pid])
			if f > 2600 and f % 20 == 0: J.mc(TW, "gate", [])
			if f == 3500: J.mc(TW, "doll", [])
			J.cl(X.step, null, [1.0, dt])
			if f % 20 == 0 or f == 1201: _tw_cap(X, U, out, f)
		var G2 = J.cl(J.gp(X, "G"), null, [])
		if not J.t(G2.get("over")): J.mc(TW, "end", ["gate"])
		_tw_cap(X, U, out, 9999)
	J.G["S"] = S0

# ---------- 陽間街 ----------
func _street(t, out: Array, tag: String, shots: bool) -> void:
	var ST = J.G.get("Street")
	if ST == null: out.append("street:none"); return
	J.mc(ST, "open", []); await _w(t, 1.2)
	var a: Array = []; _dom_all(a); for s in a: if _has_cjk(s): out.append("map|" + s)
	if shots: await _shot(t, tag + "_s1map")
	J.mc(ST, "close", []); await _w(t, 0.4)
	var Tf = ST.Turf; J.mc(Tf, "open", ["office"]); Tf.q.t = 30.0; await _w(t, 1.5)
	a = []; _dom_all(a); for s in a: if _has_cjk(s): out.append("turf|" + s)
	if shots: await _shot(t, tag + "_s2turf")
	# 空格：起設備卡
	var built = []
	for i in J.len(Tf.lay.posts):
		if J.gp(Tf.sd.posts, float(i)) != null: continue
		J.mc(Tf, "pickRole", [float(i)]); await _w(t, 0.3)
		a = []; _dom_strs(_q("#stt-pick"), a); for s in a: if _has_cjk(s): out.append("pick%d|%s" % [i, s])
		if shots and built.is_empty(): await _shot(t, tag + "_s3build")
		var bt = J.S_document_("querySelector", ["#stt-pick [data-r]"])
		if bt != null: J.cl(J.gp(bt, "onclick"), bt, [{}]); built.append(i)
		_rmq("#stt-pick")
		if built.size() >= 2: break
	for p in J.iter(Tf.sd.posts):
		if p is Dictionary: p["build"] = 0.0
	# 有設備格：升級／派鬼加持卡
	for i in built:
		J.mc(Tf, "pickRole", [float(i)]); await _w(t, 0.3)
		a = []; _dom_strs(_q("#stt-pick"), a); for s in a: if _has_cjk(s): out.append("card%d|%s" % [i, s])
		if shots and i == built[0]: await _shot(t, tag + "_s4card")
		var bt = J.S_document_("querySelector", ["#stt-pick [data-st]"])
		if bt != null and i == built[0]: J.cl(J.gp(bt, "onclick"), bt, [{}]); await _w(t, 0.2)
		_rmq("#stt-pick")
	if built.size():
		J.mc(Tf, "pickRole", [float(built[0])]); await _w(t, 0.3)
		a = []; _dom_strs(_q("#stt-pick"), a); for s in a: if _has_cjk(s): out.append("card_staffed|" + s)
		if shots: await _shot(t, tag + "_s5staffed")
		_rmq("#stt-pick")
	# 有名鬼卡
	J.mc(Tf, "specialPick", []); await _w(t, 0.3)
	a = []; _dom_strs(_q("#stt-pick"), a); for s in a: if _has_cjk(s): out.append("special|" + s)
	if shots: await _shot(t, tag + "_s6special")
	_rmq("#stt-pick")
	# 放人入場：等一陣睇飄字、HUD
	J.mc(Tf, "enter", [true]); await _w(t, 3.0)
	a = []; _dom_all(a)
	for s in a: if _has_cjk(s): out.append("play|" + s)
	if shots: await _shot(t, tag + "_s7play")
	J.mc(Tf, "close", []); await _w(t, 0.5)
	# 地盤收入 toast 等（直接叫 HTML 出口）
	var Stn = J.G.get("Station")
	if Stn != null:
		out.append("stn|" + str(J.mc(Stn, "entryHTML", [])))
		out.append("stn|" + str(J.mc(Stn, "panelHTML", [])))

# ---------- dump ----------
func dump(t) -> void:
	var dir = OS.get_environment("B18_OUT") if OS.get_environment("B18_OUT") != "" else "/tmp/b18/"
	if not dir.ends_with("/"): dir += "/"
	DirAccess.make_dir_recursive_absolute(dir)
	await _boot(t)
	var langs = OS.get_environment("B18_LANGS").split(",") if OS.get_environment("B18_LANGS") != "" else PackedStringArray(["zh_Hant", "yue"])
	for lg in langs:
		_set_lang(lg); await _w(t, 0.3)
		var out: Array = []
		# 樓裡有鬼標題頁
		var X = J.gp(J.G.window, "TWX")
		_tower(out)
		await _street(t, out, lg, false)
		var f = FileAccess.open(dir + lg + ".txt", FileAccess.WRITE)
		for s in out: f.store_line(str(s).c_escape())
		f.close()
		_p("%s：%d 行 → %s%s.txt" % [lg, out.size(), dir, lg])
		ok += 1
	_set_lang("zh_Hant")
	_done()

# ---------- shots ----------
func _shot(t, name: String) -> void:
	var m = _main(t)
	for k in 20:
		if m == null or m.story.cur == null: break
		m.story.skip_scene(); await _w(t, 0.25)
	for i in 3: await t.get_tree().process_frame
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(OUT + name + ".png")

func _tower_shots(t, tag: String, out: Array) -> void:
	var Tw = J.G.get("Tower"); var TW = J.gp(J.G.window, "TW"); var X = J.gp(J.G.window, "TWX"); var U = J.gp(J.G.window, "UNIT")
	J.mc(Tw, "open", []); await _w(t, 1.2)
	await _shot(t, tag + "_t1title")
	var r = Recorder.new(); var c = Ctx.new(r); J.cl(X.draw, null, [c]); _rec_strs(r, out)
	seed(4242)
	J.mc(TW, "ng", [12345.0, "flat"]); await _w(t, 7.0)
	await _shot(t, tag + "_t2play")
	var G = J.cl(J.gp(X, "G"), null, [])
	r = Recorder.new(); c = Ctx.new(r); J.cl(X.hudDraw, null, [c]); _rec_strs(r, out)
	for q in G.get("quests", []): out.append(J.str(q.t))
	G["toast"] = G.get("gpMsg") if G.get("gpMsg") != null else G.get("toast"); G["toastT"] = 5.0
	# 入屋：搵一戶住戶，鬼直接入去
	var g = G.gh[int(J.num(G.active))]
	for un in G.units:
		if J.t(J.cl(J.gp(U, "canEnter"), null, [g, un])):
			J.cl(J.gp(U, "enterFromDoor"), null, [g, un]); break
	await _w(t, 2.0)
	if J.t(J.cl(J.gp(U, "on"), null, [])):
		await _shot(t, tag + "_t3unit")
		r = Recorder.new(); c = Ctx.new(r); J.cl(J.gp(U, "drawN"), null, [c, 390.0, 844.0]); _rec_strs(r, out)
		J.cl(J.gp(U, "exit"), null, ["leave"]); await _w(t, 0.5)
	for fl in G.floats: out.append(J.str(fl.t))
	J.mc(TW, "press", ["story"]); await _w(t, 0.8)
	await _shot(t, tag + "_t4story")
	r = Recorder.new(); c = Ctx.new(r); J.cl(X.hudDraw, null, [c]); _rec_strs(r, out)
	J.mc(TW, "press", ["closeStory"]); await _w(t, 0.3)
	J.mc(TW, "end", ["doll"]); await _w(t, 0.8)
	await _shot(t, tag + "_t5over")
	r = Recorder.new(); c = Ctx.new(r); J.cl(X.hudDraw, null, [c]); _rec_strs(r, out)
	J.mc(Tw, "close", []); await _w(t, 0.8)

func shots(t) -> void:
	DirAccess.make_dir_recursive_absolute(OUT)
	var m = await _boot(t)
	report = {"mode": "shots"}
	if J.G.S.get("res") is Dictionary: J.G.S.res["coins"] = 99999.0
	for lg in ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]:
		_set_lang(lg); await _w(t, 0.5)
		DB.miss.clear()
		var out: Array = []
		await _tower_shots(t, lg, out)
		await _street(t, out, lg, true)
		var Stn = J.G.get("Station")
		if Stn != null:
			J.mc(Stn, "openPanel", []); await _w(t, 1.0)
			_dom_all(out)
			await _shot(t, lg + "_st1panel")
			if m and m.has_method("close_sheet"): m.close_sheet()
			await _w(t, 0.4)
		var cjk: Array = []
		var seen := {}
		for s0 in out:
			var s = str(s0)
			if s.begins_with("stn|"): continue   # 站崗 HTML 原文（畫面上逐個 DOM 文字節點查表，下面 openPanel 已收 DOM 字）
			for pre in ["map|", "turf|", "card_staffed|", "special|", "play|", "stn|"]: s = s.trim_prefix(pre)
			if s.find("|") > 0 and s.substr(0, s.find("|")).begins_with("pick") or s.begins_with("card"): s = s.substr(s.find("|") + 1)
			if DB.foreign: s = DB.tx(s)   # 收嘅係未畫之前嘅原字（飄字、對白、任務）：畫字時 crText／Ctx 會再經顯示層查表
			if seen.has(s): continue
			seen[s] = true
			if _has_cjk(s): cjk.append(s)
		var mk = DB.miss.keys()
		report[lg] = {"lines": seen.size(), "cjk_n": cjk.size(), "cjk": cjk.slice(0, 300), "miss_n": mk.size(), "miss": mk.slice(0, 300)}
		_p("%s：收字 %d 句、含漢字 %d、缺譯（DB.miss）%d" % [lg, seen.size(), cjk.size(), mk.size()])
		if lg in ["en", "ko"]:
			for s in cjk.slice(0, 40): _p("   漢字 " + s)
		if lg in ["zh_Hant", "yue"]: _ck(mk.size() == 0, "%s 唔應該有缺譯" % lg)
	_set_lang("zh_Hant")
	_done()

# ---------- unit ----------
func unit(t) -> void:
	var I = load("res://native/tower_i18n.gd")
	await _boot(t)
	var flat = ["地庫", "地下", "一樓", "二樓", "三樓", "四樓", "五樓", "六樓", "七樓", "八樓", "九樓", "十樓", "天台"]
	var exp = {
		"en": ["Basement", "Ground Floor", "1st Floor", "2nd Floor", "3rd Floor", "4th Floor", "5th Floor", "6th Floor", "7th Floor", "8th Floor", "9th Floor", "10th Floor", "Rooftop"],
		"ja": ["地下", "1階", "2階", "3階", "4階", "5階", "6階", "7階", "8階", "9階", "10階", "11階", "屋上"],
		"ko": ["지하", "1층", "2층", "3층", "4층", "5층", "6층", "7층", "8층", "9층", "10층", "11층", "옥상"],
		"zh_Hans": ["地库", "地下", "一楼", "二楼", "三楼", "四楼", "五楼", "六楼", "七楼", "八楼", "九楼", "十楼", "天台"]}
	_ck(I.floor_no("十一樓") == 11 and I.floor_no("二十樓") == 20 and I.floor_no("十樓") == 10 and I.floor_no("茶水間") == -99, "floor_no 中文數字")
	for lg in ["zh_Hant", "yue"]:
		_set_lang(lg)
		for f in flat: _ck(I.floor_name(f) == f, "%s 樓層名原樣 %s" % [lg, f])
		_ck(I.F("搵返{floor}伯伯嘅{thing}", {"floor": [I.floor_name("三樓")], "thing": "老花鏡"}) == "搵返三樓伯伯嘅老花鏡", lg + " 模板拼法＝改前")
		_ck(I.F("{a}{b}", {"a": "{b}", "b": "x"}) == "{b}x", lg + " 參數唔再當模板")
		_ck(I.join(["甲", "乙"]) == "甲、乙" and I.join(["甲", "乙"], "／") == "甲／乙", lg + " join 原樣")
		_ck(I.gap() == "　" and I.colon() == "：", lg + " 全形標點原樣")
		_ck(I.big(15000.0, "萬") == "1.5萬" and I.big(999.0, "萬") == "999", lg + " 萬原樣")
		_ck(I.S("鬼力") == "鬼力", lg + " S() 原樣")
	for lg in ["en", "ja", "ko", "zh_Hans"]:
		_set_lang(lg)
		var got = []
		for f in flat: got.append(I.floor_name(f))
		_ck(got == exp[lg], "%s 樓層名 %s" % [lg, str(got)])
		var uniq = {}
		for x in got: uniq[x] = 1
		_ck(uniq.size() == flat.size(), lg + " 樓層名冇撞名")
		var q = I.F("嚇走{floor}拍門嘅收數佬", {"floor": [got[3]]})
		_ck(q.contains(got[3]) and not q.contains("嚇走"), lg + " 模板查表＋樓層名 " + q)
		var wan = "万" if lg == "zh_Hans" else "萬"
		_ck(I.big(15000.0, wan) == ("1.5万" if lg == "zh_Hans" else "15.0K"), lg + " 萬→K " + I.big(15000.0, wan))
		if lg in ["en", "ko"]: _ck(I.join(["a", "b"]) == "a, b" and I.colon() == ": ", lg + " 英韓分隔符")
		_p("%s：%s" % [lg, q])
	_set_lang("zh_Hant")
	_done()
