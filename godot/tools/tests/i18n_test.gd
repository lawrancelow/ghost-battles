# [i18n] 多語言第一期自檢
# 用法：bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godot目錄> i18n res://tools/tests/i18n_test.gd <unit|shots|pseudo|cmp> 1500
#   unit：語言代碼／系統語言預設／舊設定遷移、查表（N、L、Lf、顯示層 tx）、主角換名、女主 key@f、printf 模板、
#         語言表冇空白、全部譯文用字喺字型鏈有字形（方格缺字）、切返繁中／粵語結果同切換前逐句一樣
#   shots：六種語言即時切換（唔重開），每種截 標題／設置（聲音、劇情語言頁）／村莊／對白，列缺譯、方格缺字、空白、爆框
#   pseudo：繁中底＋偽語言（查得到嘅句加長 60%），同一批畫面截圖＋爆框清單
#   cmp：改造前後對比用（舊版都行得）：繁中、粵語同一批畫面截圖，輸出去 $I18N_SHOTS（預設 /tmp/i18n_cmp/）
extends RefCounted

var ok := 0
var bad := 0
var OUT := "/home/claude/docs/qa/i18n/"
var report := {}
const PF = preload("res://game/settings/prefs.gd")

func _p(m): print("[i18n] ", m)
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
	return m

# 截圖：凍結動畫（time_scale 0）先影，減少前後對比雜訊
func _shot(t, name: String) -> void:
	var m = _main(t)
	if m != null and m.get("toasts") != null:
		for c in m.toasts.get_children(): c.visible = false
	Engine.time_scale = 0.0
	for i in 3: await t.get_tree().process_frame
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(OUT + name + ".png")
	Engine.time_scale = 1.0
	_p("shot " + name)

# ---------------- unit ----------------
func unit(t) -> void:
	DirAccess.make_dir_recursive_absolute(OUT)
	await _boot(t)
	report = {"mode": "unit"}
	# 語言代碼、系統語言
	_ck(DB.LOCS == ["zh_Hans", "zh_Hant", "yue", "en", "ja", "ko"], "語言代碼唔啱")
	_ck(DB.loc == "zh_Hant" and DB.lang == "zh" and not DB.foreign, "測試開機（GB_TEST）應該係繁中 %s/%s" % [DB.loc, DB.loc_src])
	var osm = {"zh_CN": "zh_Hans", "zh_SG": "zh_Hans", "zh_Hans_CN": "zh_Hans", "zh_TW": "zh_Hant", "zh_HK": "zh_Hant", "zh_Hant_HK": "zh_Hant", "zh": "zh_Hant",
		"yue_HK": "yue", "ja_JP": "ja", "ja": "ja", "ko_KR": "ko", "en_US": "en", "en_MY": "en", "ms_MY": "en", "fr": "en"}
	for k in osm: _ck(DB.loc_from_os(k) == osm[k], "系統語言 %s → %s（應該 %s）" % [k, DB.loc_from_os(k), osm[k]])
	# 舊設定遷移
	var cases = [[{"dialogue_lang": "zh"}, "zh_Hant"], [{"dialogue_lang": "yue"}, "yue"], [{"lang": "ja", "dialogue_lang": "zh"}, "ja"], [{"lang": "xx", "dialogue_lang": "yue"}, "yue"]]
	for c in cases:
		var cfg = ConfigFile.new()
		for kk in c[0]: cfg.set_value("ui", kk, c[0][kk])
		DB.loc = "zh_Hant"
		var env0 = OS.get_environment("GB_LANG")
		DB.loc_init(cfg, true)
		_ck(DB.loc == c[1] and DB.lang == ("yue" if c[1] == "yue" else "zh"), "遷移 %s → %s（應該 %s）" % [c[0], DB.loc, c[1]])
	DB.set_loc("zh_Hant", false)
	# 繁中／粵語基準：揀 3000 句（index 入面）記低 N()／L() 結果
	var idx = DB._read_json_br("res://data/i18n/index.json")
	_ck(idx is Dictionary and idx.zh.size() > 20000, "index 載入唔到")
	var keys: Array = idx.zh.keys()
	var sample: Array = []
	for i in range(0, keys.size(), maxi(1, keys.size() / 3000)): sample.append(keys[i])
	var yk: Array = idx.yue.keys(); var ysample: Array = []
	for i in range(0, yk.size(), maxi(1, yk.size() / 1000)): ysample.append(yk[i])
	var base := {}
	for lg in ["zh_Hant", "yue"]:
		DB.set_loc(lg, false)
		var a = []
		for s in sample: a.append(DB.N(s)); a.append(DB.L(s))
		for s in ysample: a.append(DB.L(s))
		base[lg] = a
	# 外語
	var hero0 = (J.G.S.get("hero", {}) as Dictionary).duplicate()
	var cov := {}
	for lg in DB.LOC_TABLE:
		DB.set_loc(lg, false)
		_ck(DB.foreign and DB.lang == "zh" and DB._tt.size() > 20000, "%s 語言表載入唔到 %d" % [lg, DB._tt.size()])
		var empty = 0; var hit = 0; var miss0 = 0
		for k in DB._tt: if str(DB._tt[k]).strip_edges() == "": empty += 1
		_ck(empty == 0, "%s 有 %d 句空白譯文" % [lg, empty])
		for s in sample:
			var k = idx.zh[s]
			var want = DB._tt.get(k)
			if k in idx.disp: continue
			var got = DB.N(s)
			if want == null: miss0 += 1; _ck(got == DB._n_zh(s), "%s 缺譯退回繁中唔啱 %s" % [lg, s])
			else: hit += 1; if got != want: _ck(false, "%s N() 冇用譯文：%s → %s（應該 %s）" % [lg, s, got, want]); break
		cov[lg] = {"sample_hit": hit, "sample_miss": miss0}
		# L()：粵語原句（LANG_ZH）都要查得到
		var lz = DB.D.get("LANG_ZH", {})
		var lhit = 0; var ltot = 0
		for y in lz.keys().slice(0, 400):
			var z = lz[y]
			if not (z is String) or not idx.zh.has(z): continue
			var k = idx.zh[z]
			if k in idx.disp or not DB._tt.has(k): continue
			ltot += 1; if DB.L(y) == DB._tt[k]: lhit += 1
		_ck(ltot > 0 and lhit == ltot, "%s L(粵語原句) 查表 %d/%d" % [lg, lhit, ltot])
		# 顯示層
		var s0 = sample[7]; var k0 = idx.zh[s0]
		if DB._tt.has(k0): _ck(DB.tx(s0) == DB._tt[k0], "%s tx() 冇查表" % lg)
		_ck(DB.tx("12345") == "12345" and DB.tx("") == "", "%s tx() 非句子應該原樣" % lg)
		# Control 自動翻譯（TranslationServer）
		var lb = Label.new(); lb.text = s0; t.get_tree().root.add_child(lb)
		await t.get_tree().process_frame
		_ck(lb.tr(s0) == DB.tx(s0), "%s Label 自動翻譯冇接上" % lg)
		lb.queue_free()
		# 字型：全部譯文用字喺字型鏈有字形（五個角色）
		var chars := {}
		for v in DB._tt.values():
			for ch in str(v): chars[ch] = true
		var tofu := {}
		for fam in [["sans-serif", 400], ["sans-serif", 700], ["sans-serif", 900], ["serif", 700], ["serif", 900]]:
			var f: Font = Ctx.font_res(fam[0], fam[1])
			for ch in chars:
				var u = ch.unicode_at(0)
				if u < 0x20 or ch in [" ", "　", "\n", "\t", "​", "⁠", "️", "‍"]: continue
				if not f.has_char(u): tofu[ch] = true
		var tl = tofu.keys()
		report["tofu_" + lg] = "".join(tl)
		_p("%s 譯文用字 %d，字型鏈冇字形 %d：%s" % [lg, chars.size(), tl.size(), "".join(tl.slice(0, 80))])
		# 日文主字型係 JP 版（唔可以借 TC）
		var fr: Font = Ctx.font_res("sans-serif", 400)
		var base_name = ""
		if fr is FontVariation and fr.base_font != null: base_name = fr.base_font.resource_path
		_ck(base_name.contains("/i18n/%s/" % ("latin" if lg == "en" else lg)), "%s 主字型唔啱：%s" % [lg, base_name])
		# 主角名：預設男主唔換；女主預設、自改名
		J.G.S["hero"] = DB.hero_make("阿福", "m")
		var H = DB.HERO_LOC[lg]
		var smp = ""
		for s in sample:
			var k = idx.zh[s]
			if s.contains("阿福") and not s.contains("陳大福") and not s.contains("阿福哥") and DB._tt.has(k) and str(DB._tt[k]).contains(H.m[0]) and not (k in idx.disp): smp = s; break
		if smp != "":
			_ck(DB.N(smp) == DB._tt[idx.zh[smp]], "%s 預設男主唔應該換名" % lg)
			DB.hero_apply(DB.hero_make("小明", "m"))
			var r1 = DB.N(smp)
			_ck(r1.contains("小明") and not r1.contains(H.m[0]), "%s 自改名冇換：%s" % [lg, r1])
			DB.hero_apply(DB.hero_make("阿慧", "f"))
			var r2 = DB.N(smp)
			_ck(r2.contains(H.f[0]) and not r2.contains(H.m[0]), "%s 女主預設名冇換：%s" % [lg, r2])
		# 女主：key@f（日文 quest_f）／女主版中文句嘅譯文
		DB.hero_apply(DB.hero_make("阿慧", "f"))
		var fhit = 0
		for k in DB._tt.keys():
			if not k.ends_with("@f"): continue
			var bk = k.substr(0, k.length() - 2)
			var z0 = ""
			for z in idx.zh: if idx.zh[z] == bk: z0 = z; break
			if z0 != "" and not (bk in idx.disp):
				_ck(DB.N(z0) == DB._rename_loc(DB._tt[k], DB.hero()), "%s 女主冇用 key@f：%s" % [lg, z0]); fhit += 1
			if fhit >= 3: break
		if lg == "ja": _ck(fhit >= 3, "日文女主 key@f 測唔到")
		var fem_n = 0
		for male in DB.FEM:
			var fk = DB.key_of(DB.FEM[male]); var mk = DB.key_of(male)
			if fk != null and mk != null and DB._tt.has(fk) and not DB._tt.has(mk + "@f") and not (mk in idx.disp):
				_ck(DB.N(male) == DB._rename_loc(DB._tt[fk], DB.hero()), "%s 女主版句冇用女主譯文：%s" % [lg, male]); fem_n += 1
			if fem_n >= 3: break
		J.G.S["hero"] = hero0; DB.hero_apply(hero0)
		# printf 模板：先查表後格式化
		var pf_n = 0
		for s in sample:
			var k = idx.zh[s]
			if not DB._tt.has(k) or (k in idx.disp): continue
			if s.count("%d") == 1 and s.count("%") == 1:
				var r = DB.N(s) % [7]
				_ck(r.contains("7") and r == str(DB._tt[k]) % [7], "%s printf 模板 %s" % [lg, s]); pf_n += 1
				if pf_n >= 5: break
		# Lf 整句模板
		DB._iz["測試模板：還差 {n} 個{thing}"] = "ui.zz_test_lf"; DB._tt["ui.zz_test_lf"] = "<{thing}> need {n} more"
		var nk = ""
		for z in idx.zh:
			if str(idx.zh[z]).begins_with("names_ghost.") and DB._tt.has(idx.zh[z]) and not (idx.zh[z] in idx.disp): nk = z; break
		var lf = DB.Lf("測試模板：還差 {n} 個{thing}", {"n": 3, "thing": nk})
		_ck(lf == "<%s> need 3 more" % DB._tt[idx.zh[nk]], "%s Lf 模板（語序、參數名翻譯）：%s" % [lg, lf])
		DB._iz.erase("測試模板：還差 {n} 個{thing}"); DB._tt.erase("ui.zz_test_lf")
		_ck(DB.Lf("未登記模板 {n}", {"n": 5}) == "未登記模板 5", "%s Lf 冇譯文退回繁中" % lg)
	report["cov_sample"] = cov
	# Lf 繁中、粵語照舊
	DB.set_loc("zh_Hant", false)
	_ck(DB.Lf("還差 {n} 個", {"n": 2}) == "還差 2 個", "繁中 Lf 唔啱")
	# 切返繁中／粵語：逐句同切換前一樣
	for lg in ["zh_Hant", "yue"]:
		DB.set_loc(lg, false)
		_ck(not DB.foreign and DB._tt.is_empty() and not DB._tr_on, "%s 仲掛住外語表" % lg)
		var a = []
		for s in sample: a.append(DB.N(s)); a.append(DB.L(s))
		for s in ysample: a.append(DB.L(s))
		var diff = 0
		for i in a.size(): if a[i] != base[lg][i]: diff += 1
		_ck(diff == 0, "%s 切換後結果變咗 %d 句" % [lg, diff])
		_ck(DB.tx(sample[3]) == sample[3], "%s 顯示層唔應該查表" % lg)
		var fr: Font = Ctx.font_res("sans-serif", 400)
		_ck(fr is FontVariation and fr.base_font.resource_path == "res://fonts/sans_r.otf", "%s 字型冇換返繁中原字型" % lg)
	# 偽語言
	DB.set_loc("zh_Hant", false); DB.set_pseudo(true)
	var s9 = ""
	for s in sample: if s.length() >= 6 and not (idx.zh[s] in idx.disp): s9 = s; break
	_ck(DB.N(s9).length() >= int(s9.length() * 1.6), "偽語言冇加長：%s" % DB.N(s9))
	DB.set_pseudo(false)
	_ck(DB.N(s9) == base["zh_Hant"][sample.find(s9) * 2], "偽語言關咗冇還原")
	# 存設定：寫 ui/lang＋舊 ui/dialogue_lang
	var lang0 = DB.loc
	DB.set_loc("ko", true)
	var c2 = ConfigFile.new(); c2.load("user://settings.cfg")
	_ck(str(c2.get_value("ui", "lang", "")) == "ko" and str(c2.get_value("ui", "dialogue_lang", "")) == "zh", "存設定唔啱")
	DB.set_lang("yue"); c2.load("user://settings.cfg")
	_ck(DB.loc == "yue" and str(c2.get_value("ui", "lang", "")) == "yue" and str(c2.get_value("ui", "dialogue_lang", "")) == "yue", "舊接口 set_lang(yue) 唔啱")
	DB.set_lang("zh"); _ck(DB.loc == "zh_Hant", "舊接口 set_lang(zh) 應該係繁中")
	report["miss_runtime"] = DB.miss.size()
	_done()

# ---------------- 畫面巡查 ----------------
func _disp(c, txt: String) -> String:
	if c.auto_translate_mode == Node.AUTO_TRANSLATE_MODE_DISABLED or not DB.has_method("tx"): return txt
	return DB.tx(txt)

# 爆框：可見 Label／Button 顯示文字（經查表）寬過自己（冇自動換行、冇截字設定）、或者出咗畫面
func _overflow(t, scr: String, out: Array) -> void:
	var vr = Rect2(Vector2.ZERO, t.get_viewport().get_visible_rect().size)
	var root = t.get_tree().root
	for c in root.find_children("*", "Control", true, false):
		if not is_instance_valid(c) or not c.is_visible_in_tree(): continue
		if not (c is Label or c is Button): continue
		var txt = str(c.text)
		if txt.strip_edges() == "": continue
		var shown = _disp(c, txt)
		var r: Rect2 = c.get_global_rect()
		if r.size.x <= 1 or r.size.y <= 1: continue
		var gx = c.get_global_transform().get_scale().x
		var f: Font = c.get_theme_font("font"); var fs = c.get_theme_font_size("font_size")
		var wrap = c is Label and (c as Label).autowrap_mode != TextServer.AUTOWRAP_OFF
		var w = 0.0
		for ln in shown.split("\n"): w = maxf(w, f.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
		w *= gx
		var avail = r.size.x
		if c is Button: avail -= 8 * gx
		var why = ""
		if not wrap and w > avail + 2: why = ("縮字後仍截尾 " if c.clip_text else "") + "字寬 %.0f > 框 %.0f" % [w, avail]
		elif r.end.x > vr.end.x + 1 or r.position.x < -1: why = "出畫面 x %.0f..%.0f" % [r.position.x, r.end.x]
		if why != "": out.append({"screen": scr, "node": str(c.get_path()).right(70), "text": shown.left(40), "why": why, "k": scr + "|" + txt.left(40)})

# 方格缺字＋空白：可見文字逐字查字型鏈
func _glyphs(t, scr: String, tofu: Dictionary, blanks: Array) -> void:
	for c in t.get_tree().root.find_children("*", "Control", true, false):
		if not is_instance_valid(c) or not c.is_visible_in_tree(): continue
		if not (c is Label or c is Button or c is RichTextLabel): continue
		var txt = str(c.get_parsed_text() if c is RichTextLabel else c.text)
		if txt.strip_edges() == "": continue
		var shown = _disp(c, txt)
		if shown.strip_edges() == "": blanks.append([scr, txt.left(30)]); continue
		var f: Font = c.get_theme_font("normal_font" if c is RichTextLabel else "font")
		for ch in shown:
			var u = ch.unicode_at(0)
			if u < 0x21 or u in [0x3000, 0x200b, 0x2060, 0xfe0f, 0x200d, 0xa0]: continue
			if not f.has_char(u): tofu[ch] = scr

func _close_all(m) -> void:
	if m.has_method("close_sheet"): m.close_sheet()
	for nm in ["StoreView", "SettingsPanel"]:
		var v = m.get_node_or_null(nm)
		if v != null: v.queue_free()

func _scenes() -> Array:
	var cands: Array = []
	for e in DB.D.SCENE_ORDER:
		for id in e[1]: cands.append(str(id))
	return cands

func _visit(t, m, tag: String, stats: Dictionary, first: bool) -> void:
	var ovf: Array = stats.ovf; var tofu: Dictionary = stats.tofu; var blanks: Array = stats.blanks
	# 標題（每種語言新開一個）
	var tv = load("res://ui/title/title_view.gd").new(); tv.host = m; tv.fresh = true; m.add_child(tv)
	await _w(t, 2.4)
	await _shot(t, tag + "_1title"); _overflow(t, "title", ovf); _glyphs(t, "title", tofu, blanks)
	(tv.btn_set as BaseButton).pressed.emit(); await _w(t, 0.7)
	var sp = m.get_node_or_null("SettingsPanel")
	if sp:
		for i in [0, 2]:
			sp.show_tab(i); await _w(t, 0.5)
			await _shot(t, tag + "_2set%d" % i); _overflow(t, "settings%d" % i, ovf); _glyphs(t, "settings%d" % i, tofu, blanks)
		if DB.has_method("set_loc"):
			var g = sp.find_child("LangGrid", true, false)
			_ck(g != null and g.get_child_count() == 6, "設置冇六個語言選項")
			if g:
				var names = []
				for b in g.get_children(): names.append(str(b.text))
				_ck(names == ["简体中文", "繁體中文", "粵語", "English", "日本語", "한국어"], "語言選項唔係各用本身語言：%s" % [names])
		sp.close(); await _w(t, 0.4)
	tv.queue_free(); await _w(t, 0.3)
	# 村莊
	if first:
		m._hide_title(); await _w(t, 1.0)
	for i in 16:
		if m.story.cur != null: m.story.skip_scene()
		await _w(t, 0.25)
	_close_all(m)
	await _w(t, 1.2)
	await _shot(t, tag + "_3village"); _overflow(t, "village", ovf); _glyphs(t, "village", tofu, blanks)
	# 對白
	PF.set_text_speed(3)
	for sid in _scenes().slice(0, 30):
		m.story.queue(sid); await _w(t, 0.5)
		if m.story.cur == null: continue
		if m.story.wa != null or m.story.cur.sc.lines.size() < 3: m.story.skip_scene(); await _w(t, 0.3); continue
		await _w(t, 1.2)
		await _shot(t, tag + "_4dialog"); _overflow(t, "dialog", ovf); _glyphs(t, "dialog", tofu, blanks)
		while m.story.cur != null: m.story.skip_scene(); await _w(t, 0.2)
		break
	# 名冊、商店、寶箱、圖鑑（DOM／原生頁）
	var MN = load("res://ui/menus/menus.gd")
	for pg in [["6roster", func(): MN.open_roster()], ["7store", func(): m.open_store()], ["8chest", func(): MN.open_chest()], ["9codex", func(): MN.open_codex()]]:
		pg[1].call(); await _w(t, 1.2)
		await _shot(t, tag + "_" + pg[0]); _overflow(t, pg[0], ovf); _glyphs(t, pg[0], tofu, blanks)
		_close_all(m)
		await _w(t, 0.5)
	# 劇情回顧頁
	m.open_story(); await _w(t, 0.8)
	await _shot(t, tag + "_5storylog"); _overflow(t, "storylog", ovf); _glyphs(t, "storylog", tofu, blanks)
	m.close_sheet(); await _w(t, 0.4)
	PF.reset_defaults(); PF.save()

func shots(t) -> void:
	OUT = "/home/claude/docs/qa/i18n/shots/"
	DirAccess.make_dir_recursive_absolute(OUT)
	var m = await _boot(t)
	report = {"mode": "shots"}
	var first = true
	var base_tofu := {}; var base_ovf := {}
	for lg in ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]:
		DB.miss.clear()
		DB.set_loc(lg, false); await _w(t, 0.6)
		var st = {"ovf": [], "tofu": {}, "blanks": []}
		await _visit(t, m, lg, st, first); first = false
		var mk = DB.miss.keys()
		# 繁中本身已有嘅（例如 ▸ 繁中子集冇、靠系統字型）唔計；爆框只計比繁中多出嚟嘅
		if lg == "zh_Hant":
			base_tofu = st.tofu.duplicate()
			for o in st.ovf: base_ovf[o.k] = true
		var new_tofu = []
		for ch in st.tofu: if not base_tofu.has(ch): new_tofu.append(ch)
		var new_ovf = []
		for o in st.ovf: if not base_ovf.has(o.k): new_ovf.append(o)
		report[lg] = {"miss_n": mk.size(), "miss": mk.slice(0, 80), "tofu_all": "".join(st.tofu.keys()), "tofu_new": "".join(new_tofu), "blank": st.blanks, "overflow_n": new_ovf.size(), "overflow": new_ovf}
		_p("%s：缺譯／未接 %d、方格缺字（繁中冇嘅）%d、空白 %d、爆框（比繁中多）%d" % [lg, mk.size(), new_tofu.size(), st.blanks.size(), new_ovf.size()])
		for o in new_ovf.slice(0, 12): _p("   爆框 %s｜%s｜%s" % [o.screen, o.text, o.why])
		for x in mk.slice(0, 12): _p("   缺 %s" % x)
		if lg in ["zh_Hant", "yue"]: _ck(mk.size() == 0, "%s 唔應該記缺譯" % lg)
		_ck(st.blanks.is_empty(), "%s 有空白字 %s" % [lg, st.blanks])
		_ck(new_tofu.is_empty(), "%s 有方格缺字：%s" % [lg, "".join(new_tofu)])
	DB.set_loc("zh_Hant", false)
	_done()

func pseudo(t) -> void:
	OUT = "/home/claude/docs/qa/i18n/pseudo/"
	DirAccess.make_dir_recursive_absolute(OUT)
	var m = await _boot(t)
	report = {"mode": "pseudo"}
	DB.set_pseudo(true); await _w(t, 0.5)
	var st = {"ovf": [], "tofu": {}, "blanks": []}
	await _visit(t, m, "pseudo", st, true)
	report["overflow_n"] = st.ovf.size(); report["overflow"] = st.ovf
	_p("偽語言爆框 %d 處" % st.ovf.size())
	for o in st.ovf.slice(0, 40): _p("  %s｜%s｜%s｜%s" % [o.screen, o.text, o.why, o.node])
	DB.set_pseudo(false)
	_done()

# 改造前後對比（舊版都行得）：繁中、粵語
func cmp(t) -> void:
	OUT = OS.get_environment("I18N_SHOTS") if OS.get_environment("I18N_SHOTS") != "" else "/tmp/i18n_cmp/"
	if not OUT.ends_with("/"): OUT += "/"
	DirAccess.make_dir_recursive_absolute(OUT)
	var m = await _boot(t)
	var first = true
	for lg in ["zh", "yue"]:
		DB.set_lang(lg)
		var LG = J.G.get("LANG") if J.G is Dictionary else null
		if LG != null: J.mc(LG, "set", [DB.lang])
		await _w(t, 0.6)
		var st = {"ovf": [], "tofu": {}, "blanks": []}
		await _visit(t, m, lg, st, first); first = false
	DB.set_lang("zh")
	_done()

# ---------------- 改造前後：文字層逐句對比（舊版都行得） ----------------
# 全部底本句（index 繁中＋粵語＋LANG_ZH 粵語原句）喺 繁中／粵語 × 男主預設／女主預設／自改名 跑 N()、L()、Lf()，寫入 $I18N_DUMP
func textdump(t) -> void:
	await _boot(t)
	var p = OS.get_environment("I18N_DUMP") if OS.get_environment("I18N_DUMP") != "" else "/tmp/i18n_dump.txt"
	var idx = JSON.parse_string(FileAccess.get_file_as_string("/home/claude/wt/i18n/godot/tools/i18n/tables/index.json"))
	var strs: Array = idx.zh.keys() + idx.yue.keys() + (DB.D.get("LANG_ZH", {}) as Dictionary).keys()
	var f = FileAccess.open(p, FileAccess.WRITE)
	var S = J.G.S; var h0 = (S.get("hero", {}) as Dictionary).duplicate()
	var heroes = [DB.hero_make("阿福", "m"), DB.hero_make("阿慧", "f"), DB.hero_make("小明", "m", "林小明", "Ming")]
	var n = 0
	for lg in ["zh", "yue"]:
		DB.set_lang(lg)
		for hi in heroes.size():
			DB.hero_apply(heroes[hi])
			for s in strs:
				f.store_line("%s|%d|%s\t%s\t%s\t%s" % [lg, hi, s.c_escape(), str(DB.N(s)).c_escape(), str(DB.L(s)).c_escape(), str(DB.Lf(s, {"n": 3})).c_escape()]); n += 1
	DB.hero_apply(h0); DB.set_lang("zh")
	f.close()
	_p("textdump %d 行 → %s" % [n, p])
	ok += 1
	_done()

# ---------------- 改造前後：字形逐點對比（舊版都行得） ----------------
# 五個字型角色＋預設主題字型＋Ctx.fillText，用固定文字（繁中、粵語、標點、數字、英文）畫滿幾版，影相；全靜態，前後應該逐點一樣
class _TextPage extends Control:
	var lines: Array = []
	func _draw() -> void:
		var ctx = Ctx.new(self)
		var y = 20.0
		for i in lines.size():
			var fam = ["16px sans-serif", "bold 16px sans-serif", "900 16px sans-serif", "bold 16px serif", "900 16px serif"][i % 5]
			ctx.font = fam; ctx.fillStyle = "#f4ecd4"; ctx.textBaseline = "top"
			ctx.fillText(str(lines[i]), 6, y); y += 22

func glyphs(t) -> void:
	await _boot(t)
	OUT = OS.get_environment("I18N_SHOTS") if OS.get_environment("I18N_SHOTS") != "" else "/tmp/i18n_glyph/"
	if not OUT.ends_with("/"): OUT += "/"
	DirAccess.make_dir_recursive_absolute(OUT)
	if OS.get_environment("I18N_RAWFONT") != "":   # 診斷：Ctx 用返 FontFile（唔經 FontVariation）
		for fam in [["sans-serif", 400], ["sans-serif", 700], ["sans-serif", 900], ["serif", 700], ["serif", 900]]: Ctx.font_res(fam[0], fam[1])
		for k in Ctx._fonts.keys(): if Ctx._fonts[k] is FontVariation: Ctx._fonts[k] = Ctx._fonts[k].base_font
		if OS.get_environment("I18N_RAWFONT") == "2":
			for k in Ctx._fonts.keys():
				var ff = Ctx._fonts[k]
				if ff is FontFile and ff.resource_path.ends_with(".otf"): var fb: Array[Font] = [load("res://fonts/emoji.ttf")]; ff.fallbacks = fb
		Ctx._fcache.clear()
	var idx = JSON.parse_string(FileAccess.get_file_as_string("/home/claude/wt/i18n/godot/tools/i18n/tables/index.json"))
	var zs: Array = idx.zh.keys(); var ys: Array = idx.yue.keys()
	var pick: Array = []
	for i in range(0, zs.size(), maxi(1, zs.size() / 120)): pick.append(str(zs[i]).replace("\n", " ").left(24))
	for i in range(0, ys.size(), maxi(1, ys.size() / 60)): pick.append(str(ys[i]).replace("\n", " ").left(24))
	pick.append("０１２３ 0123456789 ABCxyz ，。！？：；「」『』（）…—～·★●▲ Kelvin 冥幣 x2.5 +15%")
	var cl = CanvasLayer.new(); cl.layer = 120; t.get_tree().root.add_child(cl)
	var bg = ColorRect.new(); bg.color = Color(0.08, 0.07, 0.1); bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); cl.add_child(bg)
	var per = 38; var page = 0
	for start in range(0, pick.size(), per):
		var box = VBoxContainer.new(); box.position = Vector2(4, 4); box.add_theme_constant_override("separation", 0); cl.add_child(box)
		var chunk = pick.slice(start, start + per)
		for i in chunk.size():
			var l: Label
			if i % 6 == 5: l = Label.new(); l.text = chunk[i]   # 預設主題字型（project.godot custom_font）
			else: l = UIKit.label(chunk[i], 15, Color("#f4ecd4"), "serif" if i % 6 >= 3 else "sans", [400, 700, 900, 700, 900][i % 6])
			box.add_child(l)
		await t.get_tree().process_frame; await t.get_tree().process_frame
		await RenderingServer.frame_post_draw
		t.get_viewport().get_texture().get_image().save_png(OUT + "lbl_%02d.png" % page)
		box.queue_free()
		var tp = _TextPage.new(); tp.lines = chunk; tp.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); cl.add_child(tp)
		await t.get_tree().process_frame; await t.get_tree().process_frame
		await RenderingServer.frame_post_draw
		t.get_viewport().get_texture().get_image().save_png(OUT + "ctx_%02d.png" % page)
		tp.queue_free(); page += 1
	cl.queue_free()
	_p("glyph pages %d" % page); ok += 1
	_done()


# 開機就係某語言（GB_LANG=en 等）：唔經即時切換，睇村莊／對白有冇殘留繁中（分辨「切換後未刷新」同「真係未接」）
func fresh(t) -> void:
	OUT = "/home/claude/docs/qa/i18n/fresh/"
	DirAccess.make_dir_recursive_absolute(OUT)
	var m = await _boot(t)
	report = {"mode": "fresh_" + DB.loc}
	_ck(DB.loc == OS.get_environment("GB_LANG") and DB.loc_src == "env", "GB_LANG 開機語言唔啱 %s/%s" % [DB.loc, DB.loc_src])
	var st = {"ovf": [], "tofu": {}, "blanks": []}
	await _visit(t, m, "fresh_" + DB.loc, st, true)
	var mk = DB.miss.keys()
	report["miss_n"] = mk.size(); report["miss"] = mk.slice(0, 120); report["overflow"] = st.ovf
	_p("%s 開機：缺譯／未接 %d、爆框 %d" % [DB.loc, mk.size(), st.ovf.size()])
	for x in mk.slice(0, 40): _p("   缺 %s" % x)
	_done()

# 效能：繁中模式 N()／L() 同 Ctx 量字（舊版都行得），比較改造前後
func bench(t) -> void:
	await _boot(t)
	var idx = JSON.parse_string(FileAccess.get_file_as_string("/home/claude/wt/i18n/godot/tools/i18n/tables/index.json"))
	var ks: Array = idx.zh.keys().slice(0, 4000)
	DB.set_lang("zh")
	var res = {}
	for rep in 3:
		var t0 = Time.get_ticks_usec()
		for r in 10:
			for s in ks: DB.N(s); DB.L(s)
		var t1 = Time.get_ticks_usec()
		var cv = Control.new(); t.get_tree().root.add_child(cv)
		var ctx = Ctx.new(cv); ctx.font = "bold 14px sans-serif"
		for r in 5:
			for s in ks: ctx.measureText(s)
		var t2 = Time.get_ticks_usec(); cv.queue_free()
		res["NL_ms_%d" % rep] = (t1 - t0) / 1000.0; res["measure_ms_%d" % rep] = (t2 - t1) / 1000.0
	_p("bench %s" % [res]); ok += 1
	_done()
