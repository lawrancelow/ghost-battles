# [i18n 第二階段] 每種語言：序章系統、化寶爐重開、輝哥相遇三場截圖＋主畫面頂欄＋設置語言頁；檢查缺字（字型冇呢個字）
# 環境：GB_LANG=<zh_Hans|zh_Hant|yue|en|ja|ko>（DB 開機讀）、GB_PSEUDO=1（+60%）、OB_FEM=1（女主）、SHOT_TAG=輸出前綴
extends RefCounted
var bad := 0
var rows := 0
var OUT := "/home/claude/docs/shots/i18n_s2"
var TAG := ""
var texts := []
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[i18n]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await t.get_tree().process_frame; await t.get_tree().process_frame
	DirAccess.make_dir_recursive_absolute(OUT)
	t.get_viewport().get_texture().get_image().save_png("%s/%s_%s.png" % [OUT, TAG, n])
	# 文字記錄：所有睇得見嘅 Label／Button／RichTextLabel 嘅顯示字（零差異比對用）
	var acc := []
	_collect(t.get_tree().root, acc)
	texts.append({"shot": n, "texts": acc})
func _collect(n: Node, acc: Array) -> void:
	if n is CanvasItem and not (n as CanvasItem).is_visible_in_tree(): return
	if n is Label or n is Button or n is RichTextLabel:
		var s = str(n.get("text"))
		if s != "": acc.append(n.atr(s))
	for c in n.get_children(): _collect(c, acc)
static func _cov(f: Font, ch: String) -> bool:
	if f is FontVariation: return _cov((f as FontVariation).base_font, ch)
	if f.has_char(ch.unicode_at(0)): return true
	for fb in f.fallbacks:
		if _cov(fb, ch): return true
	return false
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	if OS.get_environment("GB_SETLANG") == "yue": DB.set_lang("yue")
	var S = J.G.S
	var fem = OS.get_environment("OB_FEM") == "1"
	if fem: S.hero = {"sex": "f"}
	var lg = str(DB.get("ui_lang")) if DB.get("ui_lang") != null else ("yue" if DB.lang == "yue" else "zh_Hant")
	TAG = OS.get_environment("SHOT_TAG") if OS.has_environment("SHOT_TAG") else (lg + ("_f" if fem else "_m"))
	print("[i18n] 語言 ", lg, " 偽語言 ", DB.get("pseudo"), " tag ", TAG)
	await t.get_tree().create_timer(1.0).timeout
	# 文字管線全量記錄（確定性，零差異比對用）：所有劇情句經 DB.L／DB.N 嘅結果＋字寬；LANG_ZH 全部鍵經 DB.L
	var pipe := {}
	var fnt = Ctx.font_res("sans-serif", 400); var fsr = Ctx.font_res("serif", 900)
	for sid in DB.D.SCENES:
		var sc = DB.D.SCENES[sid]
		if not (sc is Dictionary) or not (sc.get("lines") is Array): continue
		var arr := []
		for ln in sc.lines:
			if not (ln is Array) or ln.size() < 2: continue
			var w = str(DB.N(str(ln[0]))); var x = str(DB.L(str(ln[1])))
			arr.append([w, x, fnt.get_string_size(x, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x, fsr.get_string_size(w, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x])
		pipe[sid] = arr
	var lz := {}
	for k in DB.D.get("LANG_ZH", {}): lz[k] = str(DB.L(k))
	pipe["_LANG_ZH"] = lz
	var fp = FileAccess.open("%s/%s_pipe.json" % [OUT, TAG], FileAccess.WRITE)
	if fp: fp.store_string(JSON.stringify(pipe)); fp.close()
	await _shot(t, "00_main")
	# 缺字：語言表每個字喺 sans/serif 各字重都要有字形
	if DB.get("tl_on"):
		var miss := {}
		for wt in [[ "sans-serif", 400], ["sans-serif", 700], ["sans-serif", 900], ["serif", 700], ["serif", 900]]:
			var f = Ctx.font_res(wt[0], wt[1])
			for k in DB.TL:
				var v = str(DB.TL[k])
				for i in v.length():
					var ch = v[i]
					if ch.unicode_at(0) < 32 or ch == "⁠": continue
					if not _cov(f, ch): miss[ch] = true
		_chk("語言表冇缺字（%d 條）" % DB.TL.size(), miss.is_empty(), "".join(miss.keys()))
		_chk("語言字型有載入", not (Ctx.font_res("sans-serif", 400) as FontVariation).base_font.resource_path.begins_with("res://fonts/sans"), (Ctx.font_res("sans-serif", 400) as FontVariation).base_font)
	var SC = DB.D.SCENES
	var st = m.story
	for id0 in ["prologue_sys", "joss_reopen", "hui_meet"]:
		var id = id0 + "_f" if fem and SC.has(id0 + "_f") else id0
		if not SC.has(id): _chk("劇情 %s 存在" % id, false); continue
		st.queue(SC[id])
		await t.get_tree().create_timer(1.2).timeout
		var shots = {"prologue_sys": [1, 5, 9], "joss_reopen": [2, 8, 14], "hui_meet": [4, 12, 20, 30, 44]}[id0]
		for i in 70:
			if not st.busy(): break
			if i in shots: await _shot(t, "%s_%02d" % [id, i])
			st.advance(); await t.get_tree().create_timer(0.22).timeout
		st.skip_scene() if st.busy() else null
		await t.get_tree().create_timer(0.6).timeout
	# 頂欄（含「全部資源」掣）、全部資源頁
	await _shot(t, "90_topbar")
	if m.has_method("open_store"):
		m.open_store("", ""); await t.get_tree().create_timer(0.8).timeout
		await _shot(t, "91_store")
		var sv = m.get_node_or_null("StoreView")
		if sv != null: sv.queue_free()
		await t.get_tree().create_timer(0.3).timeout
	# 設置：劇情頁（語言選擇）
	if m.has_method("open_settings"):
		m.open_settings(false, true); await t.get_tree().create_timer(0.6).timeout
		var sp = null
		for c in m.get_children():
			if c.get_script() != null and str(c.get_script().resource_path).ends_with("settings_panel.gd"): sp = c
		print("[i18n] 設置面板 ", sp)
		if sp != null:
			sp.show_tab(2); await t.get_tree().create_timer(0.5).timeout
			await _shot(t, "92_settings")
			sp.close()
	if DB.get("tl_on") != null:
		var n = DB.tl_dump("%s/%s_missing.json" % [OUT, TAG])
		print("[i18n] 缺譯 ", n, " 條（已寫 ", OUT, "/", TAG, "_missing.json）")
	var f = FileAccess.open("%s/%s_texts.json" % [OUT, TAG], FileAccess.WRITE)
	if f: f.store_string(JSON.stringify(texts, " ")); f.close()
	print("[i18n] RESULT ok=%d bad=%d" % [rows - bad, bad])
