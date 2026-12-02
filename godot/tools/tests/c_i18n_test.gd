# [i18n 第二期 C 組] native 其餘模塊：截圖＋殘留＋繁中粵語不變（文字傾印）
# 用法：bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godot目錄> ci18n res://tools/tests/c_i18n_test.gd <mode> 1800
#   parse：載入 C 組範圍全部 native/*.gd（語法）＋ i18n_fmt 各函數喺六語下嘅輸出（繁中粵語＝原字／原標點）
#   shots：六語各開一次：村莊（獎勵 toast）、亂葬崗（線索／規矩／墓碑卡／結算）、冥街夜市、運動會、樓裡有鬼、巡陰新鬼圖鑑等，
#          截圖＋記低畫面上（Control 顯示字、DOM 文字、Ctx 畫字缺譯）仲有漢字嘅字（英韓）／缺譯（日簡）
#   dump：繁中、粵語下同一批畫面嘅文字傾印（DOM innerHTML 文字＋可見 Control 原字＋亂葬崗題目），寫去 $CI18N_DUMP（預設 /tmp/ci18n_dump.json）
#         喺改前版本（0104eec）同改後各跑一次，再用 cmp 比較：逐字一樣先算過
extends RefCounted

var ok := 0
var bad := 0
var OUT := "/home/claude/docs/qa/i18n/prog2_c/"
var CJK: RegEx
var rep := {}

func _p(m): print("[ci18n] ", m)
func _ck(c: bool, msg: String) -> void:
	if c: ok += 1
	else: bad += 1; _p("BAD " + msg)
func _w(t, s: float): await t.get_tree().create_timer(s, true, false, true).timeout
func _main(t): return t.get_tree().root.get_node_or_null("Main")

func _boot(t):
	for i in 160:
		await _w(t, 0.5)
		var m = _main(t)
		if m and m.get("loading") == null and J.G.get("S") is Dictionary: break
	await _w(t, 1.0)
	CJK = RegEx.create_from_string("[\\x{3400}-\\x{9fff}\\x{f900}-\\x{faff}]")
	DirAccess.make_dir_recursive_absolute(OUT)
	var S = J.G.get("S")
	# 固定亂葬崗題目（同一晚、同一種子）同資源，畫面可重現
	S["yard"] = {"night": 5.0, "seed": 424242.0, "best": 0.0, "rested": [], "seen": 1.0}
	S.res["coins"] = 5000.0

func _skip_story(t) -> void:
	for k in 8:
		await _w(t, 0.4)
		var st = _main(t).get("story")
		if st and st.get("cur") != null: st.skip_scene()

func _shot(t, name: String) -> void:
	var m = _main(t)
	if m != null and m.get("toasts") != null:
		pass
	for i in 3: await t.get_tree().process_frame
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(OUT + name + ".png")

# 畫面上顯示緊嘅字（Control：顯示時會經 TranslationServer 自動翻譯，所以用 translate 之後嘅字）
func _controls(t) -> Array:
	var out = []
	for nd in t.get_tree().root.find_children("*", "Control", true, false):
		if not nd.is_visible_in_tree(): continue
		var s = ""
		if nd is Label or nd is Button: s = nd.text
		elif nd is RichTextLabel: s = nd.text
		else: continue
		if s == "": continue
		var shown = s
		if nd.auto_translate_mode != Node.AUTO_TRANSLATE_MODE_DISABLED: shown = String(TranslationServer.translate(s))
		out.append([str(nd.get_path()).substr(0, 120), s, shown])
	return out

func _dom(sel: String) -> String:
	var e = JSRun.query(sel, null)
	if e is El: return e._text()
	return ""

func _close_all(t) -> void:
	for n in ["Graveyard", "GhostStreet", "Sports", "Scare"]:
		var o = J.G.get(n)
		if o is Dictionary and J.t(o.get("active")):
			if n == "Scare": J.mc(o, "finish", [true])
			elif o.get("close") != null: J.mc(o, "close", [])
	await _w(t, 0.6)
	var bk = JSRun.query("#sc-back", null)   # 樓裡有鬼結算頁：撳「回村子」
	if bk is El and bk.props.get("onclick") != null: J.cl(bk.props.onclick, bk, [{}])
	for n in ["ScEnd", "GyEnd", "GyPanel"]:
		var c = _main(t).get_node_or_null(n) if _main(t) else null
		if c: c.queue_free()
	var sh = JSRun.query("#sheet", null)
	if J.G.get("UI") is Dictionary: J.mc(J.G.get("UI"), "close", [])
	await _w(t, 0.3)

# ---------------- 畫面 ----------------
func _screens() -> Array:
	return ["village", "gyard", "gyard_rules", "gyard_grave", "gyard_end", "gstreet", "sports", "scare"]

func _open(t, scr: String) -> String:
	var G = J.G
	match scr:
		"village":
			J.cl(G.get("give"), null, [{"coins": 30.0, "exp": 5.0, "chest": "g"}])
			J.mc(G.get("Fx"), "toast", ["開箱：" + J.str(J.cl(G.get("give"), null, [{"coins": 1.0}]))])
			await _w(t, 0.6)
			return ""
		"gyard":
			J.mc(G.Graveyard, "open", []); await _skip_story(t); await _w(t, 1.0)
			return "#gyard"
		"gyard_rules":
			var Y = G.Graveyard; Y["view"] = {"k": "rules"}; Y["guide"] = true; J.mc(Y, "renderPanel", []); await _w(t, 0.8)
			return "#gyard"
		"gyard_grave":
			var Y = G.Graveyard; Y["guide"] = false
			J.mc(Y, "place", [0.0, 1.0]); await _w(t, 0.8)
			return "#gyard"
		"gyard_end":
			var Y = G.Graveyard; J.mc(Y, "finish", [true, float(Y.souls.size())]); await _w(t, 1.2)
			return "#gyard"
		"gstreet":
			J.mc(G.get("GhostStreet"), "open", []); await _skip_story(t); await _w(t, 1.5)
			return "#gstreet"
		"sports":
			J.mc(G.get("Sports"), "open", []); await _skip_story(t); await _w(t, 1.2)
			return "#sports"
		"scare":
			J.mc(G.get("Scare"), "start", ["office", ["afu", "eguiking", "toyol"]]); await _skip_story(t); await _w(t, 2.0)
			return "#scare"
	return ""

func _residue(loc: String, scr: String, ctl: Array, dom: String, miss0: Dictionary) -> Dictionary:
	var r = {"ctl": [], "dom": [], "miss": []}
	var fo = loc in ["en", "ko"]
	for c in ctl:
		if fo and CJK.search(c[2]) != null and not c[2].contains("①"): r.ctl.append(c[2].substr(0, 80))
	if fo:
		for ln in dom.split("\n"):
			if CJK.search(ln) != null: r.dom.append(ln.strip_edges().substr(0, 80))
	for k in DB.miss:
		if not miss0.has(k): r.miss.append(str(k).substr(0, 80))
	return r

func shots(t) -> void:
	await _boot(t)
	rep = {"mode": "shots", "langs": {}}
	for loc in ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]:
		DB.set_loc(loc, false)
		await _w(t, 0.8)
		var L = {}
		for scr in _screens():
			var miss0 = DB.miss.duplicate()
			var sel = await _open(t, scr)
			await _shot(t, "%s_%s" % [loc, scr])
			var ctl = _controls(t)
			var dom = _dom(sel) if sel != "" else ""
			var r = _residue(loc, scr, ctl, dom, miss0)
			L[scr] = r
			_p("%s %s：英韓漢字 Control %d、DOM %d；新缺譯 %d" % [loc, scr, r.ctl.size(), r.dom.size(), r.miss.size()])
			if not scr.begins_with("gyard") or scr == "gyard_end": await _close_all(t)
		rep.langs[loc] = L
		await _close_all(t)
	DB.set_loc("zh_Hant", false)
	var f = FileAccess.open(OUT + "report_c_shots.json", FileAccess.WRITE)
	if f: f.store_string(JSON.stringify(rep, " ", false)); f.close()
	_p("RESULT ok=%d bad=%d" % [ok, bad])

func dump(t) -> void:
	await _boot(t)
	var D = {}
	for loc in ["zh_Hant", "yue"]:
		if DB.has_method("set_loc"): DB.set_loc(loc, false)
		else: DB.set_lang("yue" if loc == "yue" else "zh")
		await _w(t, 0.8)
		J.G.S["yard"] = {"night": 5.0, "seed": 424242.0, "best": 0.0, "rested": [], "seen": 1.0}   # 每種語言同一題
		J.G.S.res["coins"] = 5000.0
		var num = RegEx.create_from_string("^[0-9 ./:–\\-]*$")
		for scr in _screens():
			var sel = await _open(t, scr)
			var ctl = []
			for c in _controls(t):
				if num.search(c[1]) == null: ctl.append(c[1])   # 只比字（節點路徑 @id、資源數字會因時序唔同）
			ctl.sort()
			var e = {"dom": _dom(sel) if sel != "" else "", "ctl": ctl}
			if scr.begins_with("gyard"):
				var Y = J.G.Graveyard
				e["p"] = JSON.stringify(Y.get("p"))
				e["end"] = JSON.stringify([Y.get("_endRows"), Y.get("_endInfo")]) if scr == "gyard_end" else ""
			D["%s/%s" % [loc, scr]] = e
			_p("dump %s %s ctl=%d dom=%d" % [loc, scr, ctl.size(), e.dom.length()])
			if not scr.begins_with("gyard") or scr == "gyard_end": await _close_all(t)
		await _close_all(t)
	var path = OS.get_environment("CI18N_DUMP") if OS.get_environment("CI18N_DUMP") != "" else "/tmp/ci18n_dump.json"
	var f = FileAccess.open(path, FileAccess.WRITE)
	if f: f.store_string(JSON.stringify(D, " ", true)); f.close()
	_p("RESULT ok=%d bad=%d" % [ok, bad])

# ---------------- parse ----------------
func parse(t) -> void:
	await _boot(t)
	var skip = ["street.gd", "tower.gd", "tower_unit.gd", "station.gd", "tower_lift.gd"]
	var d = DirAccess.open("res://native")
	for fn in d.get_files():
		if not fn.ends_with(".gd") or fn in skip: continue
		var s = load("res://native/" + fn)
		_ck(s != null and s.can_instantiate(), "載入失敗 " + fn)
	var I = load("res://native/i18n_fmt.gd")
	for loc in ["zh_Hant", "yue"]:
		DB.set_loc(loc, false)
		_ck(I.t("解鎖：") == "解鎖：" and I.f("好評 +%s", ["3"]) == "好評 +3" and I.join(["a", "b"], "、") == "a、b" and I.dot() == "・" and I.paren("x") == "（x）" and I.quot("x") == "「x」" and I.lp() == "（" and I.comma() == "，" and I.nm("餓鬼・阿強") == "餓鬼・阿強", "%s 原字原標點" % loc)
	for loc in ["en", "ko", "ja", "zh_Hans"]:
		DB.set_loc(loc, false)
		var a = I.f("好評 +%s", ["3"])
		_ck(a != "好評 +3" and a.contains("3"), "%s 模板先查表 %s" % [loc, a])
		_ck(I.t("解鎖：") != "解鎖：" or loc == "zh_Hans", "%s 碎片查表" % loc)
		_p("%s：%s ｜ %s ｜ %s ｜ %s" % [loc, a, I.t("解鎖："), I.join(["a", "b"], "、"), I.wan(123456.0)])
	DB.set_loc("zh_Hant", false)
	_p("RESULT ok=%d bad=%d" % [ok, bad])
