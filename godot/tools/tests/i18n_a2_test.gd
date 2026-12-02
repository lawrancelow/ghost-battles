# [i18n2] 多語言第二期 A 組自檢（基建收尾）
# 用法：bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godot目錄> <tag> res://tools/tests/i18n_a2_test.gd all 900
#   K()（一字多義獨立 key）、切語言即時刷新（N/L/Lf/K 交出去嘅字）、按語言換圖（Dato' 金匾）、語言包（編輯器＝已有檔）、
#   開機畫面細表＋開機小字庫字形、泰文／天城文後備、標題主掣疊字＋Logo 副題（即時切換）、設置開關／文字速度、
#   截圖：標題／設置／開機畫面／語言包下載畫面（進度、失敗）／金匾 × 六語 → /home/claude/docs/qa/i18n2A/
extends RefCounted

var ok := 0
var bad := 0
var OUT := "/home/claude/docs/qa/i18n2A/"
const PF = preload("res://game/settings/prefs.gd")

func _p(m): print("[i18n2A] ", m)
func _ck(c: bool, msg: String) -> void:
	if c: ok += 1
	else: bad += 1; _p("BAD " + msg)
func _w(t, s: float): await t.get_tree().create_timer(s, true, false, true).timeout
func _main(t): return t.get_tree().root.get_node_or_null("Main")

func _boot(t):
	var m = null
	for i in 160:
		await _w(t, 0.5)
		m = _main(t)
		if m and m.get("loading") == null and J.G.get("S") is Dictionary: break
	await _w(t, 1.0)
	return m

func _shot(t, name: String) -> void:
	var m = _main(t)
	if m != null and m.get("toasts") != null:
		for c in m.toasts.get_children(): c.visible = false
	for i in 3: await t.get_tree().process_frame
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(OUT + name + ".png")
	_p("shot " + name)

func _cfg_lang(l: String) -> void:
	var c = ConfigFile.new(); c.load("user://settings.cfg")
	if l == "":
		if c.has_section_key("ui", "lang"): c.erase_section_key("ui", "lang")
	else: c.set_value("ui", "lang", l)
	c.save("user://settings.cfg")

func all(t) -> void:
	DirAccess.make_dir_recursive_absolute(OUT)
	var m = await _boot(t)
	var root = t.get_tree().root
	# ---------- K() ----------
	DB.set_loc("zh_Hant", false)
	_ck(DB.K("toggle_off", "關") == "關" and DB.K("toggle_on", "開") == "開", "繁中 K() 唔係原字")
	_ck(PF.speed_names() == PF.SPEED_NAME, "繁中文字速度名唔同舊版 %s" % [PF.speed_names()])
	DB.set_loc("yue", false)
	_ck(DB.K("toggle_off", "關") == "關" and DB.K("idle_tag", "閒著", "閒住") == "閒住", "粵語 K() 唔啱")
	var want = {"en": ["Off", "On", "Normal"], "ja": ["オフ", "オン", "ふつう"], "ko": ["끔", "켬", "보통"], "zh_Hans": ["关", "开", "中"]}
	for lg in want:
		DB.set_loc(lg, false)
		var got = [DB.K("toggle_off", "關"), DB.K("toggle_on", "開"), DB.K("speed_mid", "中")]
		_ck(got == want[lg], "%s K() %s（應該 %s）" % [lg, got, want[lg]])
		_ck(DB.tx(DB.K("toggle_off", "關")) == DB.K("toggle_off", "關"), "%s 顯示層再譯咗 K() 結果" % lg)
	DB.set_loc("en", false)
	var fb = DB.K("no_such_ctx", "關")
	_ck(fb == "關" + DB.KEEP_MARK, "未登記 ctx 應該出中文＋零寬字：%s" % fb)
	_ck(DB.tx(fb) == fb, "未登記 ctx 嘅中文俾自動翻譯譯咗（會變姓 Kwan）：%s" % DB.tx(fb))
	_ck(DB.N("關") == "Kwan", "共用 key「關」（姓）應該照舊：%s" % DB.N("關"))
	# ---------- 切語言即時刷新 ----------
	DB.set_loc("en", false)
	var zh = "開始新遊戲"
	var yk = ""
	for k in DB.D.get("LANG_ZH", {}):   # 搵一句粵語原句（有中文版、有英文譯文）
		var zz = str(DB.D.LANG_ZH[k])
		if k != zz and DB.key_of(zz) != null and DB.L(k) != zz and str(k).length() > 4: yk = str(k); break
	var l1 = Label.new(); l1.text = DB.N(zh); root.add_child(l1)
	var l2 = Label.new(); l2.text = DB.L(yk); root.add_child(l2)
	var l3 = Button.new(); l3.text = DB.K("toggle_off", "關"); root.add_child(l3)
	var l4 = Label.new(); l4.text = DB.Lf("開始新遊戲", {}); root.add_child(l4)
	_ck(l1.text == "Start New Game" and l3.text == "Off", "英文起點唔啱 %s／%s" % [l1.text, l3.text])
	DB.set_loc("ja", false); await _w(t, 0.2)
	_ck(l1.text == DB.N(zh) and l1.text != "Start New Game", "N() 字冇刷新做日文：%s" % l1.text)
	_ck(l2.text == DB.L(yk), "L() 字冇刷新：%s" % l2.text)
	_ck(l3.text == "オフ", "K() 字冇刷新：%s" % l3.text)
	_ck(l4.text == DB.Lf("開始新遊戲", {}), "Lf() 字冇刷新：%s" % l4.text)
	_ck(DB.relabel_count >= 4, "relabel_count %d" % DB.relabel_count)
	DB.set_loc("yue", false); await _w(t, 0.2)
	_ck(l2.text == DB.L(yk), "切粵語：L() 應該出粵語原句 %s／%s" % [l2.text, DB.L(yk)])
	_ck(l1.text == zh and l3.text == "關", "切粵語：%s／%s" % [l1.text, l3.text])
	DB.set_loc("ko", false); await _w(t, 0.1)
	DB.set_loc("zh_Hant", false); await _w(t, 0.2)
	_ck(l1.text == zh and l2.text == DB.L(yk) and l3.text == "關", "切返繁中冇還原：%s／%s／%s" % [l1.text, l2.text, l3.text])
	for n in [l1, l2, l3, l4]: n.queue_free()
	# ---------- 按語言換圖 ----------
	for lg in ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]:
		DB.set_loc(lg, false)
		var k = Spr.key_for("cg_dato_plaque")
		var exp = ("cg_dato_plaque@" + lg) if lg in ["en", "ja", "ko"] else "cg_dato_plaque"
		_ck(k == exp, "%s 金匾圖鍵 %s（應該 %s）" % [lg, k, exp])
		var tx: Texture2D = Spr.get_tex("cg_dato_plaque")
		_ck(tx != null and tx.resource_path.contains(exp + "."), "%s 金匾圖載唔到 %s" % [lg, tx.resource_path if tx else "null"])
		if lg in ["en", "ja", "ko", "zh_Hant"]:
			var trx = TextureRect.new(); trx.texture = tx; trx.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); trx.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; trx.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			var cl = CanvasLayer.new(); cl.layer = 127; cl.add_child(trx); root.add_child(cl)
			await _w(t, 0.2); await _shot(t, "dato_" + lg); cl.queue_free()
	# ---------- 語言包（編輯器：檔已經喺度） ----------
	DB.set_loc("zh_Hant", false)
	for lg in ["zh_Hans", "ja", "ko", "en", "zh_Hant", "yue"]: _ck(DB.lp().usable(lg), "編輯器 %s 應該唔使下載" % lg)
	_ck(DB.lp().need_bytes("ja") == 0, "編輯器 ja need_bytes")
	# ---------- 開機畫面細表、開機小字庫 ----------
	var LO = load("res://ui/launch.gd")
	var ov = LO.Overlay.new()
	ov._loc = "zh_Hant"; _ck(ov._bt("檢查更新中…") == "檢查更新中…", "繁中開機字變咗")
	ov._loc = "yue"; _ck(ov._bt("下載更新中…（更新 %d）") == "下載更新中…（更新 %d）", "粵語開機字變咗")
	ov._loc = "ja"; _ck(ov._bt("檢查更新中…") == "アップデートを確認中…", "日文開機字：%s" % ov._bt("檢查更新中…"))
	ov._loc = "en"; _ck(ov._bt("重試") == "Retry", "英文開機字")
	var LP = load("res://core/langpack.gd")
	var tc = load("res://fonts/sans_k.otf")
	for lg in ["zh_Hans", "ja", "ko"]:
		var bfp = "res://fonts/i18n/boot/%s/sans_k.woff2" % lg
		_ck(ResourceLoader.exists(bfp), "冇開機小字庫 %s" % bfp)
		if not ResourceLoader.exists(bfp): continue
		var bf: Font = load(bfp)
		var lack := ""
		for tbl in [ov.BOOT, LP.BOOT]:
			for z in tbl:
				var s = str(tbl[z].get(lg, ""))
				for i in s.length():
					var c = s.unicode_at(i)
					if c <= 32: continue
					if not bf.has_char(c) and not tc.has_char(c) and not lack.contains(s[i]): lack += s[i]
		_ck(lack == "", "%s 開機字型缺字：%s" % [lg, lack])
	ov.free()
	# ---------- 泰文、天城文後備 ----------
	for sc in [["thai", "ห"], ["deva", "स"]]:
		var p = "res://fonts/i18n/%s/sans_r.woff2" % sc[0]
		_ck(ResourceLoader.exists(p) and (load(p) as Font).has_char(sc[1].unicode_at(0)), "冇 %s 後備字型" % sc[0])
	DB.set_loc("en", false)
	var fe = Ctx.font_res("sans-serif", 400)
	var chain = []
	if fe is FontVariation:
		for f2 in (fe.base_font as Font).fallbacks: chain.append(f2.resource_path)
	_ck(chain.any(func(x): return x.contains("/thai/")) and chain.any(func(x): return x.contains("/deva/")), "英文字型後備冇泰文／天城文：%s" % [chain])
	DB.set_loc("zh_Hant", false)
	var fz = Ctx.font_res("sans-serif", 400)
	_ck(fz is FontVariation and ((fz.base_font as Font).fallbacks.size() == 1), "繁中字型後備唔應該變：%s" % [(fz.base_font as Font).fallbacks.size() if fz is FontVariation else -1])
	# ---------- 標題 ----------
	for lg in ["zh_Hant", "yue", "zh_Hans", "en", "ja", "ko"]:
		DB.set_loc(lg, false); await _w(t, 0.3)
		var tv = load("res://ui/title/title_view.gd").new(); tv.host = m; tv.fresh = false; m.add_child(tv)
		await _w(t, 2.6)
		var tb: TextureButton = tv.btn_new as TextureButton
		var foreign = lg in ["zh_Hans", "en", "ja", "ko"]
		var tp = tb.texture_normal.resource_path if tb else ""
		_ck(tp.contains("btn_blank2") == foreign and (foreign or tp.contains("btn_new2")), "%s 主掣圖 %s" % [lg, tp])
		var txt = tb.get_node_or_null("Txt") if tb else null
		_ck((txt != null) == foreign, "%s 主掣疊字 %s" % [lg, txt])
		if txt: _ck(DB.tx(str(txt.text)) == DB.N("開始新遊戲") or str(txt.text) == DB.N("開始新遊戲"), "%s 疊字唔係譯文 %s" % [lg, txt.text])
		var sub = tv.find_child("LogoSub", true, false)
		_ck((sub != null) == (lg in ["en", "ko"]), "%s Logo 副題 %s" % [lg, sub])
		await _shot(t, "title_" + lg)
		tv.queue_free(); await _w(t, 0.3)
	# 標題開住切語言（即時）
	DB.set_loc("zh_Hant", false)
	var tv2 = load("res://ui/title/title_view.gd").new(); tv2.host = m; tv2.fresh = false; m.add_child(tv2)
	await _w(t, 2.6)
	DB.set_loc("en", false); await _w(t, 0.6)
	_ck((tv2.btn_new as TextureButton).texture_normal.resource_path.contains("btn_blank2") and tv2.find_child("LogoSub", true, false) != null, "標題即時切英文冇換主掣／副題")
	await _shot(t, "title_live_en")
	DB.set_loc("zh_Hant", false); await _w(t, 0.6)
	_ck((tv2.btn_new as TextureButton).texture_normal.resource_path.contains("btn_new2") and tv2.find_child("LogoSub", true, false) == null, "標題即時切返繁中冇還原")
	# 設置：開關、文字速度
	for lg in ["zh_Hant", "en", "ja", "ko", "zh_Hans"]:
		DB.set_loc(lg, false); await _w(t, 0.3)
		(tv2.btn_set as BaseButton).pressed.emit(); await _w(t, 0.7)
		var sp = m.get_node_or_null("SettingsPanel")
		_ck(sp != null, "設置開唔到")
		if sp == null: continue
		sp.show_tab(2); await _w(t, 0.5)
		var texts = []
		for b in sp.find_children("*", "Button", true, false): texts.append(DB.tx(str(b.text)))
		var w2 = {"zh_Hant": ["關", "開", "中", "即時"], "en": ["Off", "On", "Normal", "Instant"], "ja": ["オフ", "オン", "ふつう", "瞬間"], "ko": ["끔", "켬", "보통", "즉시"], "zh_Hans": ["关", "开", "中", "即时"]}[lg]
		for x in w2: _ck(texts.has(x), "%s 設置劇情頁冇「%s」：%s" % [lg, x, texts])
		_ck(not texts.has("Kwan") and not texts.has("関"), "%s 設置仲有姓「關」" % lg)
		# 文字速度：外語放標題下面成行，每粒掣夠闊（唔好壓扁）；繁中照舊 50 闊放右邊
		var ss = sp.find_child("SpeedSeg", true, false)
		_ck((ss != null) == (lg != "zh_Hant"), "%s 文字速度版面唔啱（SpeedSeg=%s）" % [lg, ss != null])
		if ss != null:
			for b in ss.get_children(): _ck(b.size.x >= 60, "%s 文字速度掣太窄 %s：%.0f" % [lg, DB.tx(str(b.text)), b.size.x])
		await _shot(t, "set_story_" + lg)
		# 設置開住切語言：本頁即時重砌
		if lg == "en":
			DB.set_loc("ko", false); await _w(t, 0.6)
			var t2 = []
			for b in sp.find_children("*", "Button", true, false): t2.append(DB.tx(str(b.text)))
			_ck(t2.has("끔"), "設置開住切韓文冇重砌：%s" % [t2])
			DB.set_loc("en", false); await _w(t, 0.4)
		sp.close(); await _w(t, 0.4)
	tv2.queue_free(); await _w(t, 0.3)
	# ---------- 語言包下載畫面（截圖：進度、失敗） ----------
	for lg in ["zh_Hans", "ja", "ko"]:
		DB.set_loc("zh_Hant", false)
		var lp = DB.lp()
		lp._show(lg, true); await _w(t, 0.3)
		lp._ui_prog(0.42, 2300000, 5400000); await _w(t, 0.2)
		await _shot(t, "langpack_%s_prog" % lg)
		lp._ui_fail(lg, "0/404", true); await _w(t, 0.2)
		await _shot(t, "langpack_%s_fail" % lg)
		lp._hide(); await _w(t, 0.2)
	# ---------- 開機畫面（passive：只顯示）各語言 ----------
	for lg in ["zh_Hant", "zh_Hans", "en", "ja", "ko"]:
		_cfg_lang(lg)
		var o2 = LO.Overlay.new(); o2.passive = true; o2.name = "GBLoadTest"; root.add_child(o2)
		await _w(t, 0.6)
		_ck(o2._loc == lg, "開機畫面語言 %s（應該 %s）" % [o2._loc, lg])
		o2.text(o2._bt("下載更新中…（更新 %d）") % 90); o2.detail("12.3 / 101.0 MB" + o2._bt("　%s MB/秒") % "2.50" + o2._bt("　約 %s") % (o2._bt("%d 秒") % 40))
		await _w(t, 0.3)
		await _shot(t, "launch_" + lg)
		o2.queue_free(); await _w(t, 0.2)
	_cfg_lang("")
	DB.set_loc("zh_Hant", false)
	_p("RESULT ok=%d bad=%d" % [ok, bad])
