# [i18n 第二期 D 組] 自檢：game／ui 拼接改模板、LocF 小工具、外語畫面
# 用法：bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godot目錄> i18nd res://tools/tests/i18n_d_test.gd <parse|unit|shots> 1500
#   parse：載入 game/、ui/ 全部 .gd（語法錯會報）
#   unit ：LocF 繁中／粵語「原樣」（同改之前逐字一樣）、外語查表、韓文助詞、偽語言唔爆 % 格式、任務字、品級、寶箱
#   shots：六語即時切換，截第一期同一批畫面（輸出 /home/claude/docs/qa/i18n/d/shots/），列缺譯（同第一期報告比）
extends RefCounted

var ok := 0
var bad := 0
var report := {}
const OUTD := "/home/claude/docs/qa/i18n/d/"

func _p(m): print("[i18nd] ", m)
func _ck(c: bool, msg: String) -> void:
	if c: ok += 1
	else: bad += 1; _p("BAD " + msg)
func _w(t, s: float): await t.get_tree().create_timer(s, true, false, true).timeout
func _done(mode: String) -> void:
	if not report.is_empty():
		DirAccess.make_dir_recursive_absolute(OUTD)
		var f = FileAccess.open(OUTD + "report_%s.json" % mode, FileAccess.WRITE)
		if f: f.store_string(JSON.stringify(report, " ", false)); f.close()
	_p("RESULT ok=%d bad=%d" % [ok, bad])

func _boot(t):
	var m = null
	for i in 160:
		await _w(t, 0.5)
		m = t.get_tree().root.get_node_or_null("Main")
		if m and m.get("loading") == null and J.G.get("S") is Dictionary: break
	await _w(t, 1.0)
	return m

# ---------------- parse ----------------
func parse(t) -> void:
	await _boot(t)
	var n = 0
	var fails = []
	for root in ["res://game", "res://ui"]:
		for p in _walk(root):
			if not p.ends_with(".gd"): continue
			n += 1
			var s = load(p)
			if s == null or not (s is GDScript) or not (s as GDScript).can_instantiate():
				fails.append(p)
	_ck(fails.is_empty(), "載入失敗：%s" % [fails])
	_p("parse %d 個 .gd，失敗 %d" % [n, fails.size()])
	_done("parse")

func _walk(d: String) -> Array:
	var out = []
	var da = DirAccess.open(d)
	if da == null: return out
	for f in da.get_files(): out.append(d + "/" + f)
	for sd in da.get_directories(): out.append_array(_walk(d + "/" + sd))
	return out

# ---------------- unit ----------------
func unit(t) -> void:
	await _boot(t)
	report = {"mode": "unit"}
	var h0 = (J.G.S.get("hero", {}) as Dictionary).duplicate()
	# 繁中／粵語：一律原樣（同改之前寫法逐字一樣）
	for lg in ["zh_Hant", "yue"]:
		DB.set_loc(lg, false)
		for hi in 3:
			DB.hero_apply([DB.hero_make("阿福", "m"), DB.hero_make("阿慧", "f"), DB.hero_make("小明", "m", "林小明", "Ming")][hi])
			var tag = "%s/%d" % [lg, hi]
			_ck(LocF.s("村裡的遊魂") == "村裡的遊魂", tag + " s 唔係原樣")
			_ck(LocF.f("戰力 %s", ["320"]) == "戰力 %s" % "320", tag + " f 唔係原樣")
			_ck(LocF.f("%s輸了地頭，決定跟你回落魄村。", ["阿福"]) == "%s輸了地頭，決定跟你回落魄村。" % "阿福", tag + " f 參數唔應該換名")
			var a = LocF.t("%s輸咗地頭，決定跟你返落魄村。", "%s輸了地頭，決定跟你回落魄村。", ["阿福"])
			var b = str(DB.N(("%s輸咗地頭，決定跟你返落魄村。" if DB.lang == "yue" else "%s輸了地頭，決定跟你回落魄村。") % "阿福"))
			_ck(a == b, tag + " t 唔等於原本 T(…%%…)：%s／%s" % [a, b])
			var c = LocF.t0("第 %d 張圖", "第 %d 張圖", [3])
			_ck(c == "第 %d 張圖" % 3, tag + " t0")
			_ck(LocF.t2("%s！最新款！", ["粵貨"], "%s！最新款！", ["中貨"]) == str(DB.N("粵貨！最新款！" if DB.lang == "yue" else "中貨！最新款！")), tag + " t2")
			_ck(LocF.pair("%s簽咗合約", "%s簽了合約", ["X"]) == ["X簽咗合約", "X簽了合約"], tag + " pair")
			_ck(LocF.pair2("%s粵", ["a"], "%s中", ["b"]) == ["a粵", "b中"], tag + " pair2")
			_ck(LocF.join(["甲", "乙", "丙"]) == "甲、乙、丙" and LocF.join(["甲", "乙"], "，") == "甲，乙", tag + " join")
			_ck(LocF.p("：") == "：" and LocF.p("（") == "（", tag + " p")
			_ck(LocF.pin("凡") == "凡" and LocF.qual("藍") == "藍" and LocF.disp("遠程") == "遠程", tag + " pin／qual／disp")
			_ck(LocF.box_n("紫", 1, "，%s箱 ×1") == "，紫箱 ×1" and LocF.box_n("綠", 1, "綠箱 ×1") == "綠箱 ×1", tag + " box_n")
			_ck(LocF.cn_num("一二三四五六", 2) == "三", tag + " cn_num")
			_ck(LocF.tpl("%d 分鐘") == "%d 分鐘", tag + " tpl")
			_ck(LocF.close_for("（少產 ") == "）" and LocF.close_for(" (less: ") == "）", tag + " close_for")
			_ck(LocF.f("{n} 隻{x}", {"n": 3, "x": "鬼"}) == "3 隻鬼", tag + " f 字典模板")
	DB.hero_apply(DB.hero_make("阿福", "m"))
	# 外語：查表
	for lg in ["en", "ja", "ko", "zh_Hans"]:
		DB.set_loc(lg, false)
		var pw = LocF.f("戰力 %s", ["320"])
		_ck(pw.contains("320") and pw != "戰力 320", lg + " 戰力模板冇查到：" + pw)
		_ck(LocF.s("壽包不夠") != "壽包不夠" or lg == "zh_Hans", lg + " s 冇查到")
		var lm = LocF.t("%s輸咗地頭，決定跟你返落魄村。", "%s輸了地頭，決定跟你回落魄村。", ["餓鬼"])
		_ck(not lm.contains("%s") and not lm.contains("輸了地頭"), lg + " t 冇查到：" + lm)
		if lg in ["en", "ko"]: _ck(not _cjk(lm), lg + " t 參數（鬼名）冇翻譯：" + lm)
		_ck(LocF.pin("凡") == LocF.s("凡魂"), lg + " pin 唔係品級全名")
		var bx = LocF.box_n("紫", 1, "，%s箱 ×1")
		_ck(bx.contains(LocF.s("紫箱")) and bx.ends_with("×1"), lg + " box_n：" + bx)
		_ck(LocF.cn_num("一二三四五六", 2) == "3", lg + " cn_num")
		_ck(LocF.close_for(LocF.s("（少產 ")) == (")" if LocF.s("（少產 ").contains("(") else "）"), lg + " close_for")
		var jn = LocF.join(["a", "b"])
		_ck(jn == ("a, b" if lg in ["en", "ko"] else "a、b"), lg + " join：" + jn)
		var w = LocF.s("打工：伐木場")
		if lg in ["en", "ko"]: _ck(not _cjk(w), lg + " 拆段翻譯（打工：伐木場）：" + w)
		var q = MVB_quest({"t": "assign", "n": 3})
		_ck(not q.contains("營地") and q.contains("3"), lg + " 任務字（派鬼）：" + q)
		# 偽語言唔會因為加長複製 %d 而格式化出錯
	DB.set_loc("zh_Hant", false)
	DB.set_pseudo(true)
	var ps = LocF.f("戰力 %s", ["320"])
	_ck(ps.contains("320") and ps.contains("⟦"), "偽語言 f：" + ps)
	var ps2 = LocF.tpl("%d 分鐘") % 5
	_ck(ps2.contains("5"), "偽語言 tpl：" + ps2)
	DB.set_pseudo(false)
	# 韓文助詞
	DB.set_loc("ko", false)
	var cases = {"아복이(가) 왔다": "아복이 왔다", "켈빈이(가)": "켈빈이", "소지이(가)": "소지가", "아복을(를)": "아복을", "소지을(를)": "소지를",
		"아복은(는)": "아복은", "켄은(는)": "켄은", "소지은(는)": "소지는", "마을(으)로": "마을로", "집(으)로": "집으로", "소지(으)로": "소지로",
		"‘아복’은(는)": "‘아복’은", "3이(가)": "3이", "2을(를)": "2를", "Ken이(가)": "Ken이(가)", "아복과(와)": "아복과", "소지와(과)": "소지와"}
	for k in cases: _ck(LocF.ko(k) == cases[k], "韓文助詞 %s → %s（應該 %s）" % [k, LocF.ko(k), cases[k]])
	var kf = LocF.f("%s이(가) %s을(를) 포위했어요!", ["아복", "소지"])
	_ck(kf.begins_with("아복이 소지를"), "韓文助詞（模板）：" + kf)
	DB.set_loc("zh_Hant", false)
	DB.hero_apply(h0)
	_done("unit")

func MVB_quest(q: Dictionary) -> String:
	var M = load("res://game/outpost/mv_bridge.gd")
	return M._quest_text_loc(q) if LocF.on() else M.quest_text(q)

func _cjk(s: String) -> bool:
	for i in s.length():
		var u = s.unicode_at(i)
		if u >= 0x3400 and u <= 0x9fff: return true
	return false

# ---------------- shots ----------------
func shots(t) -> void:
	var T = load("res://tools/tests/i18n_test.gd").new()
	T.OUT = OUTD + "shots/"
	DirAccess.make_dir_recursive_absolute(T.OUT)
	var m = await _boot(t)
	report = {"mode": "shots"}
	var first = true
	for lg in ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]:
		DB.miss.clear()
		DB.set_loc(lg, false); await _w(t, 0.6)
		var st = {"ovf": [], "tofu": {}, "blanks": []}
		await T._visit(t, m, lg, st, first); first = false
		var mk = DB.miss.keys()
		report[lg] = {"miss_n": mk.size(), "miss": mk.slice(0, 200), "overflow_n": st.ovf.size(), "overflow": st.ovf}
		_p("%s：缺譯／未接 %d、爆框 %d" % [lg, mk.size(), st.ovf.size()])
		for x in mk.slice(0, 30): _p("   缺 %s" % str(x).left(90))
		if lg in ["zh_Hant", "yue"]: _ck(mk.size() == 0, "%s 唔應該記缺譯" % lg)
	DB.set_loc("zh_Hant", false)
	ok += T.ok; bad += T.bad
	_done("shots")

# ---------------- all：vis（繁中粵語畫面文字，寫 $I18N_VIS）→ parse → unit → shots（一次開機，慳排隊）----------------
func all(t) -> void:
	var V = load("res://tools/tests/i18n_d_vis.gd").new()
	await V.run(t)
	ok += V.ok; bad += V.bad
	await parse(t)
	await unit(t)
	await shots(t)
	_p("ALL 完")
