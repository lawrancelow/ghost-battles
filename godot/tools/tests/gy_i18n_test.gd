# [i18n 第二期 C 組] 亂葬崗推理公平：六語窮舉驗證
# 用法：bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godot目錄> gyi18n res://tools/tests/gy_i18n_test.gd <same|gen|prop> 1500
#   same：繁中、粵語下新版 gen() 同改前（tools/tests/_gy_old.gd＝aa7e270 版）逐個盤面一樣（JSON 全等），顯示版就係原物件
#   gen ：六語（現行語言表；新專用 key 未譯時退回共用 key）大量隨機盤面：
#         ① 中文線索獨立暴力解（solve 全列舉）唯一＝答案；② 顯示後：姓／職業／祭品／年代一對一、全部線索句互不相同、
#         冇殘留 {佔位}；③ 碑文包含關係：盤面上每座墳嘅碑文 × 全部 14 職業 46 個『』碎片，「譯文碎片在譯文碑文」⇔ 中文（大細楷都查）
#         ④ 記錄外語盤面因顯示撞字被換走嘅比例（同繁中同種子比 tries）
#   prop：同 gen，但先注入 new_templates_C.json 入面嘅建議譯法（模擬翻譯組交貨後），預期 0 撞字、0 換盤
extends RefCounted

var ok := 0
var bad := 0
var OUT := "/home/claude/docs/qa/i18n/prog2_c/"
const GY = preload("res://native/graveyard.gd")
const LOCS := ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]
const N_SEEDS := 160          # 每夜種子數
const NIGHTS := [1, 2, 3, 4, 5, 6, 8, 10, 14]   # 涵蓋四個難度（1–2：3 魂 3 墳；3–4：4/4；5–7：4/5；8+：5/5）

var CJK: RegEx
func _p(m): print("[gyi18n] ", m)
func _ck(c: bool, msg: String) -> void:
	if c: ok += 1
	else:
		bad += 1
		if bad < 60: _p("BAD " + msg)

func _boot(t):
	for i in 160:
		await t.get_tree().create_timer(0.5, true, false, true).timeout
		var m = t.get_tree().root.get_node_or_null("Main")
		if m and m.get("loading") == null and J.G.get("S") is Dictionary: break
	CJK = RegEx.create_from_string("[\\x{3400}-\\x{9fff}\\x{f900}-\\x{faff}]")
	DirAccess.make_dir_recursive_absolute(OUT)

func _seeds() -> Array:
	var r = RandomNumberGenerator.new(); r.seed = 20261202
	var a = []
	for i in N_SEEDS: a.append(float(1 + r.randi_range(0, 2000000000)))
	return a

# ---------------- same ----------------
func same(t) -> void:
	await _boot(t)
	var OLD = load("res://tools/tests/_gy_old.gd")
	var n = 0
	for loc in ["zh_Hant", "yue"]:
		DB.set_loc(loc, false)
		for night in NIGHTS:
			for sd in _seeds():
				var a = GY.gen(night, sd); var b = OLD.gen(night, sd)
				_ck(JSON.stringify(a) == JSON.stringify(b), "%s 夜%d 種子%d 盤面唔同" % [loc, night, sd])
				_ck(is_same(GY.localize(a), a), "%s 顯示版唔係原物件" % loc)
				for s in a.souls:
					for i in s.lines.size(): _ck(GY.line_d(s.clues[i], s.lines[i]) == s.lines[i], "%s 線索句變咗 %s" % [loc, s.lines[i]])
				for g in a.graves: _ck(GY.name_d(g.name) == g.name and GY.job_d(g.job) == g.job and GY.off_d(g.off) == g.off, "%s 名／職業／祭品變咗" % loc)
				n += 1
	# 方位牌、分隔號、引號、逗號：中文逐字同原本
	DB.set_loc("zh_Hant", false)
	var labs = {"A": "上排・左側", "B": "上排・右側", "C": "正中間", "D": "下排・左側・牌坊旁", "E": "下排・右側"}
	for k in labs: _ck(GY._guide_lab(k, GY.GY_SPOTS[k]) == labs[k], "方位牌 %s＝%s" % [k, GY._guide_lab(k, GY.GY_SPOTS[k])])
	_ck(GY.sep() == "・" and GY.quot("x") == "「x」" and GY.comma() == "，", "中文標點")
	_p("same 盤面 %d" % n)
	_p("RESULT ok=%d bad=%d" % [ok, bad])

# ---------------- gen / prop ----------------
func gen(t) -> void:
	await _boot(t)
	await _run(t, false)

func prop(t) -> void:
	await _boot(t)
	await _run(t, true)

func _inject(loc: String) -> int:
	var f = FileAccess.open("res://tools/i18n/new_templates_C.json", FileAccess.READ)
	if f == null: return 0
	var arr = JSON.parse_string(f.get_as_text())
	var n = 0
	for e in arr:
		var pr = e.get("proposed", {})
		if not (pr is Dictionary) or not pr.has(loc): continue
		var k = "prop." + str(n)
		DB._iz[e.zh_hant] = k; DB._tt[k] = pr[loc]; DB._out[pr[loc]] = true
		n += 1
	DB._fc.clear()
	return n

func _run(t, use_prop: bool) -> void:
	var rep = {"mode": "prop" if use_prop else "gen", "langs": {}}
	var zh_tries = {}
	var all_frags = []   # [職業, 碑文, 碎片]：同一職業另一句碑文嘅碎片唔會同盤出現（職業一盤唔重複），唔使比
	for j in GY.GY_JOBS: for e in GY.GY_JOBS[j].ep: for q in e[1]: all_frags.append([j, e[0], q])
	for loc in LOCS:
		DB.set_loc(loc, false)
		var ninj = _inject(loc) if use_prop and DB.foreign else 0
		var st = {"boards": 0, "unique": 0, "lines": 0, "swapped": 0, "residue_cjk": 0, "residue_samples": [], "brace": 0, "injected": ninj, "fail_gen": 0, "pairs": 0}
		for night in NIGHTS:
			for sd in _seeds():
				var p = GY.gen(night, sd)
				if p.is_empty(): st.fail_gen += 1; _ck(false, "%s gen 失敗" % loc); continue
				st.boards += 1
				var key = "%d|%d" % [night, sd]
				if loc == "zh_Hant": zh_tries[key] = p.tries
				elif zh_tries.has(key) and p.tries != zh_tries[key]: st.swapped += 1
				# ① 獨立暴力解
				var n = p.souls.size(); var clues = []
				var truth = []
				for s in p.souls:
					truth.append(int(s.grave))
					for c in s.clues: clues.append(c)
				var sols = GY.solve(n, p.graves, clues, 0)
				var uq = sols.size() == 1
				if uq: for i in n: if int(sols[0][i]) != truth[i]: uq = false
				_ck(uq, "%s 夜%d 種子%d 唔係唯一解（%d 個解）" % [loc, night, sd, sols.size()])
				if uq: st.unique += 1
				# ② 顯示
				var d = GY.localize(p)
				var seen = {}
				var cat_ok = true
				for gi in p.graves.size():
					var g = p.graves[gi]; var gd = d.graves[gi]
					var items = [["sn", J.str(g.name).substr(0, 1), GY.sn_d(J.str(g.name).substr(0, 1))], ["job", g.job, gd.job], ["off", g.off, gd.off]]
					for it in items:
						var kk = it[0] + "|" + J.str(it[2]).to_lower()
						if seen.has(kk) and seen[kk] != it[1]: cat_ok = false; _ck(false, "%s 顯示撞咗：%s %s/%s → %s" % [loc, it[0], seen[kk], it[1], it[2]])
						seen[kk] = it[1]
					_ck(J.str(gd.name).begins_with(GY.sn_d(J.str(g.name).substr(0, 1))), "%s 墓碑名唔係姓開頭 %s" % [loc, gd.name])
				# 年代（盤面出現嘅年代）
				var decs = {}
				for g in p.graves:
					var dz = int(floor((J.num(g.death) - J.num(g.birth)) / 10.0))
					var dd = GY.dec_d(dz).to_lower()
					if decs.has(dd) and decs[dd] != dz: cat_ok = false; _ck(false, "%s 年代撞咗 %s" % [loc, dd])
					decs[dd] = dz
				var ls = {}
				for si in n:
					var s = d.souls[si]
					for li in s.lines.size():
						var l = J.str(s.lines[li]); st.lines += 1
						_ck(not ls.has(l), "%s 線索句重複：%s" % [loc, l]); ls[l] = 1
						if l.contains("{") or l.contains("}"): st.brace += 1; _ck(false, "%s 殘留佔位符：%s" % [loc, l])
						if loc in ["en", "ko"] and CJK.search(l) != null:
							st.residue_cjk += 1
							if st.residue_samples.size() < 8 and not st.residue_samples.has(l): st.residue_samples.append(l)
				# ③ 碑文包含關係（盤面全部碑文 × 全部碎片）
				for g in p.graves:
					var E = J.str(DB.N(g.ep)) if DB.foreign or DB.pseudo else J.str(g.ep)
					for fq in all_frags:
						if fq[0] == g.job and fq[1] != g.ep: continue
						var q = fq[2]
						var Q = J.str(DB.N(q)) if DB.foreign or DB.pseudo else q
						var a = J.str(g.ep).contains(q)
						st.pairs += 1
						_ck(E.contains(Q) == a and E.to_lower().contains(Q.to_lower()) == a, "%s 碑文包含關係唔一致：%s / %s" % [loc, E, Q])
				_ck(cat_ok, "%s 一對一" % loc)
		rep.langs[loc] = st
		_p("%s：盤面 %d、唯一解 %d、線索句 %d、碑文對 %d、換盤 %d、英韓漢字殘留句 %d、殘留佔位 %d、gen 失敗 %d、注入建議譯 %d" % [loc, st.boards, st.unique, st.lines, st.pairs, st.swapped, st.residue_cjk, st.brace, st.fail_gen, ninj])
		if st.residue_samples.size() > 0: _p("  殘留例：" + " ｜ ".join(st.residue_samples))
		# 樣本盤面（第 5 夜第一個種子）顯示文字
		var sp = GY.localize(GY.gen(5, _seeds()[0]))
		var smp = []
		for gi in sp.graves.size(): smp.append("%s｜%s｜%s｜%s" % [sp.graves[gi].name, sp.graves[gi].job, sp.graves[gi].ep, sp.graves[gi].off])
		for s in sp.souls: for l in s.lines: smp.append("%s %s" % [s.tag, l])
		st["sample"] = smp
	DB.set_loc("zh_Hant", false)
	var f = FileAccess.open(OUT + "gy_%s.json" % rep.mode, FileAccess.WRITE)
	if f: f.store_string(JSON.stringify(rep, " ", false)); f.close()
	_p("RESULT ok=%d bad=%d" % [ok, bad])
