# [p59] 牌匾／便條疊字：全部有疊字嘅插圖（加班是福 辦公室男女、流放男女、奈河一杯 酒館男女、便條）
#   × 靜態慢推／分層動態／後備平面動態／寬框（直屏、細機、寬屏）× 連續多格：
#     1. 只得一層字（冇舊式 txt Label；每塊匾一個 Polygon2D；有字嘅匾數＝資料數）
#     2. 字唔出匾／紙（量字闊、行數 × 行高 ≤ 匾貼圖內框）
#     3. 匾四角喺插圖畫面入面（唔切走）
#   另外：資料掃描——劇本入面有牌匾嘅插圖唔准再帶 txt 疊字；截圖 before/after（老闆截圖 vs 修好）
# 用法：edtest.sh <godot目錄> p59pl res://tools/tests/p59_plaque_test.gd all 600
extends "res://tools/tests/cgmotion_test.gd"

const SHP := "/tmp/p59pl/"

func _p(m): print("[p59pl] ", m)

func _keys() -> Array:
	var ks = []
	for k in CGC.plaque_data():
		if str(k).begins_with("_"): continue
		ks.append(str(k))
	ks.sort()
	return ks

# 劇本：用到有牌匾插圖嘅句子，唔准有 txt
func _data() -> void:
	var PD = CGC.plaque_data()
	var bads = []; var cnt = [0]
	var raw = JSON.parse_string(FileAccess.get_file_as_string("res://data/story_v2.json"))
	var walk = func(f, o, path):
		if o is Dictionary:
			if o.has("k") and PD.has(str(o.k)):
				cnt[0] += 1
				if o.get("txt") is Array and not (o.txt as Array).is_empty(): bads.append(path + ":" + str(o.k))
			for kk in o: f.call(f, o[kk], path + "/" + str(kk))
		elif o is Array:
			for i in o.size(): f.call(f, o[i], path + "[%d]" % i)
	walk.call(walk, raw, "")
	_chk("劇本：有牌匾嘅插圖（%d 處）唔再帶舊式 txt 疊字" % cnt[0], bads.is_empty() and cnt[0] > 0, bads)
	var gen = FileAccess.get_file_as_string("res://tools/devkit/opening_build.py")
	_chk("開場生成器唔會再寫 cg_note 嘅 txt", gen == "" or not gen.contains("\"k\": \"cg_note\", \"txt\""))

func _check_frame(cg, k: String, tag: String, want: int) -> Array:
	var errs = []
	var labels = 0; var plq = 0
	for c in cg.layer.get_children():
		if c is Label and c.name != "RvBadge" and c.visible: labels += 1
		if c is Polygon2D and str(c.name).begins_with("Plaque"): plq += 1
	if labels > 0: errs.append("%d 個舊式疊字 Label" % labels)
	if plq != want: errs.append("匾 %d≠%d" % [plq, want])
	var lr = Rect2(Vector2.ZERO, cg.layer.size)
	for c in cg.layer.get_children():
		if not (c is Polygon2D and str(c.name).begins_with("Plaque")): continue
		# 匾四角（layer 座標）喺畫面入面
		for p in c.polygon:
			var lp = c.position + p
			if not lr.grow(1.0).has_point(lp): errs.append("匾角出界 %s" % str(Vector2i(lp))); break
		# 字喺貼圖內框
		var sv: SubViewport = c.get_child(0)
		var TW = float(c.get_meta("tex_w")); var TH = float(c.get_meta("tex_h")); var fs = int(c.get_meta("font_size")); var st = str(c.get_meta("style"))
		for lb in sv.get_children():
			if not (lb is Label): continue
			var f: Font = lb.get_theme_font("font")
			var lines = lb.text.split("\n")
			var wmax = 0.0
			for ln in lines: wmax = maxf(wmax, f.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
			var lh = f.get_height(fs) + float(lb.get_theme_constant("line_spacing"))
			var hh = lh * lines.size() - float(lb.get_theme_constant("line_spacing"))
			if st == "note":
				if wmax > lb.size.x + 1.0 or lb.position.x < 0 or lb.position.x + wmax > TW + 1.0: errs.append("便條字出紙（闊 %.0f>%.0f）" % [wmax, lb.size.x])
				if hh > lb.size.y + 1.0 or lb.position.y + hh > TH + 1.0: errs.append("便條字出紙（高 %.0f>%.0f）" % [hh, lb.size.y])
			elif not bool(c.get_meta("vertical", false)):
				if wmax > TW + 1.0 or hh > TH + 1.0: errs.append("匾字出匾 %.0fx%.0f>%.0fx%.0f" % [wmax, hh, TW, TH])
	return errs

func all(t) -> void:
	DirAccess.make_dir_recursive_absolute(SHP)
	_data()
	var PD = CGC.plaque_data()
	var keys = _keys()
	_chk("有疊字嘅插圖 ≥ 7 張（辦公室男女、流放男女、酒館男女、便條）", keys.size() >= 7, keys)
	var cases = [["talk", Vector2(450, 975), "直屏"], ["talk", Vector2(390, 844), "細機"], ["talk", Vector2(1500, 844), "寬屏"], ["none", Vector2(450, 975), "冇對話框"]]
	for mode in ["static", "motion"]:
		CGM.disabled = mode == "static"
		for cs in cases:
			var pc = _mkpar(t, cs[0], cs[1]); var par: Control = pc[0]; var cg = pc[1]
			await t.get_tree().process_frame
			for k in keys:
				var want = 0
				for e in PD[k]: if e is Dictionary and str(e.get("text", "")).strip_edges() != "": want += 1
				# 用劇本原本咁樣（就算資料再帶 txt 都唔准畫第二層）
				cg.show_spec({"k": k, "txt": [{"t": "舊式疊字（唔應該出現）", "x": 0.5, "y": 0.3, "w": 0.8, "s": 20}]})
				await t.get_tree().process_frame
				if not cg.visible: _chk("%s／%s／%s：有顯示" % [mode, cs[2], k], false); continue
				var errs = []
				for i in 8:   # 連續多格：慢推／動態鏡頭郁緊
					cg._t = 1.6 * i
					if cg.mot != null: cg.mot.t = 1.3 * i
					cg._process(0.0)
					await t.get_tree().process_frame
					for e in _check_frame(cg, k, cs[2], want): if not errs.has(e): errs.append(e)
				var kind = "分層" if (cg.mot != null and cg.mot.get("warp") == null) else ("後備平面" if cg.mot != null else "靜態")
				_chk("%s／%s／%s（%s）：一層字、唔出匾、唔切" % [mode, cs[2], k, kind], errs.is_empty(), errs)
				if k == "cg_note" and cs[2] == "直屏" and mode == "motion":
					await RenderingServer.frame_post_draw
					t.get_viewport().get_texture().get_image().save_png(SHP + "note_after.png")
			par.queue_free()
			await t.get_tree().process_frame
	CGM.disabled = false
	_p("RESULT ok=%d bad=%d" % [ok, bad])
