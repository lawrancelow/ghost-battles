# [i18n 第二期 D 組] 繁中／粵語「畫面文字」逐字對比（舊版都行得：唔用 LocF）
# 用法：I18N_VIS=/tmp/x.txt edtest.sh <godot目錄> vis res://tools/tests/i18n_d_vis.gd run 1500
# 繁中、粵語各行一次：村莊頂欄、名冊、商店（全部資源，逐格揀）、衣箱、圖鑑、劇情回顧、任務面板、建築卡、巡陰準備、設置；
# 每個畫面將全部可見 Label／Button／RichTextLabel／LineEdit 文字（連節點路徑）寫落檔。改造前後兩份檔應該逐字一樣。
extends RefCounted

var ok := 0
var bad := 0
var lines: Array = []

func _p(m): print("[i18nvis] ", m)
func _w(t, s: float): await t.get_tree().create_timer(s, true, false, true).timeout

func _boot(t):
	var m = null
	for i in 160:
		await _w(t, 0.5)
		m = t.get_tree().root.get_node_or_null("Main")
		if m and m.get("loading") == null and J.G.get("S") is Dictionary: break
	await _w(t, 1.0)
	return m

func _grab(t, tag: String) -> void:
	var rx = RegEx.create_from_string("\\d+:\\d\\d")   # 倒數時鐘（mm:ss）會郁：唔比
	var out = []
	for c in t.get_tree().root.find_children("*", "Control", true, false):
		if not is_instance_valid(c) or not c.is_visible_in_tree(): continue
		var s = ""
		if c is RichTextLabel: s = c.text
		elif c is Label or c is Button or c is LineEdit: s = c.text
		else: continue
		if str(s).strip_edges() == "": continue
		var p = str(c.get_path())
		p = RegEx.create_from_string("@\\w+@\\d+").sub(p, "@", true)   # 自動命名節點號碼唔比
		out.append("%s\t%s\t%s" % [tag, p.right(90), rx.sub(str(s), "mm:ss", true).c_escape()])
	out.sort()
	lines.append_array(out)
	_p("%s %d 行" % [tag, out.size()])

func _close(m) -> void:
	if m.has_method("close_sheet"): m.close_sheet()
	for nm in ["StoreView", "SettingsPanel"]:
		var v = m.get_node_or_null(nm)
		if v != null: v.queue_free()

func run(t) -> void:
	var m = await _boot(t)
	var MN = load("res://ui/menus/menus.gd")
	var first = true
	for lg in ["zh", "yue"]:
		DB.set_lang(lg)
		var LG = J.G.get("LANG") if J.G is Dictionary else null
		if LG != null: J.mc(LG, "set", [DB.lang])
		await _w(t, 0.6)
		if first:
			m._hide_title(); await _w(t, 1.0); first = false
		for i in 16:
			if m.story.cur != null: m.story.skip_scene()
			await _w(t, 0.25)
		_close(m); await _w(t, 1.0)
		m.refresh(); await _w(t, 0.5)
		await _grab(t, lg + "|village")
		var pages = [["roster", func(): MN.open_roster()], ["chest", func(): MN.open_chest()], ["codex", func(): MN.open_codex()],
			["storylog", func(): m.open_story()], ["store", func(): m.open_store()]]
		for b in ["house", "wood", "rice", "plank", "bun", "home", "altar", "store", "camp"]:
			var bb = b
			pages.append(["bld_" + b, func(): MN.open_bld(bb)])
		var QXn = t.get_tree().root.get_node_or_null("QX")
		if QXn != null and QXn.has_method("open"): pages.append(["quest", func(): QXn.open()])
		pages.append(["settings", func(): m.open_settings(false, true)])
		for pg in pages:
			pg[1].call(); await _w(t, 1.0)
			await _grab(t, lg + "|" + pg[0])
			if pg[0] == "store":
				var sv = m.get_node_or_null("StoreView")
				if sv != null and sv.has_method("select"):
					for k in ["m_wood", "m_rice", "m_plank", "m_bao", "m_shoubao", "coins", "troops"]:
						sv.select(k); await _w(t, 0.4)
						await _grab(t, lg + "|store_" + k)
			_close(m); await _w(t, 0.5)
	DB.set_lang("zh")
	var p = OS.get_environment("I18N_VIS") if OS.get_environment("I18N_VIS") != "" else "/tmp/i18n_vis.txt"
	var f = FileAccess.open(p, FileAccess.WRITE)
	for l in lines: f.store_line(l)
	f.close()
	_p("寫咗 %d 行 → %s" % [lines.size(), p])
	ok += 1
	_p("RESULT ok=%d bad=%d" % [ok, bad])
