# [p84] 名鬼登場插曲（27 隻）：
#   1. 每隻：觸發 → 排到正確劇本（女主有 _f 就用 _f）→ 存檔記 seen → 再觸發唔重播
#   2. 劇本逐句：講者有頭像（旁白／系統除外）、字唔空；第一句、最後一句截圖
#   3. 節奏：劇情播緊時觸發唔會播；一次性事件入待播，得閒先補播（pump）
#   4. 狀態類：舊存檔一開已達成 → 跳過（-1）；之後先達成 → 播
#   5. 動作掛鈎：on_harvest／on_junk／on_sell／on_assign／on_store／on_cost_fail 揀啱邊隻
#   截圖：/home/claude/docs/shots/p84/gi_<m|f>/
# 用法：ed56.sh <godot> p84gi res://tools/tests/p84gi_test.gd all 1500（OB_FEM=1 女主）
extends RefCounted
const GI = preload("res://game/onboard/ghost_intro.gd")
const ZD = preload("res://game/zone/zone_data.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p84gi]   %-46s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
const ALL := ["gi_qionggui", "gi_danxiao", "gi_maoshi", "gi_yangui", "gi_jiugui", "gi_dugui", "gi_guhangui", "gi_taozhai", "gi_diaosi", "gi_tuimo", "gi_eguiking",
	"gi_toyol", "gi_pelesit", "gi_polong", "gi_jenglot", "gi_jerangkung", "gi_bunian", "gi_hanturaya", "gi_genderuwo",
	"gi_wutou", "gi_changgui", "gi_guixinniang", "gi_baigujing", "gi_shanxiao", "gi_yecha", "gi_hanba", "gi_laojiang"]

func _story():
	var m = Engine.get_main_loop().root.get_node_or_null("Main")
	return m.get("story") if m != null else null
func _clear(t) -> void:
	var st = _story()
	for i in 30:
		if st == null or not st.busy(): return
		st.skip_scene()
		await _w(t, 0.15)

func all(t) -> void:
	for i in 60:
		var m0 = t.get_tree().root.get_node_or_null("Main")
		if m0 and m0.get("loading") == null and J.G.get("S") is Dictionary: break
		await _w(t, 0.5)
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.5)
	var S = J.G.S
	var fem = OS.get_environment("OB_FEM") == "1"
	if fem: S.hero = {"sex": "f", "name": "阿慧", "full": "陳嘉慧", "en": "", "set": true}
	var tag = "f" if fem else "m"
	var SH = "/home/claude/docs/shots/p84/gi_%s/" % tag
	DirAccess.make_dir_recursive_absolute(SH)
	await _clear(t)
	var sa = DB.D.SPEAKER_ART
	# 1+2 逐隻
	for b in ALL:
		_chk(b + " 有劇本", DB.D.SCENES.has(b) and DB.D.SCENES.has(b + "_f"))
		if not DB.D.SCENES.has(b): continue
		var want = b + "_f" if fem else b
		for ln in DB.D.SCENES[want].lines:
			var who = str(ln[0])
			if who != "旁白" and who != "系統" and not sa.has(who): _chk("%s 講者 %s 有頭像" % [b, who], false)
			if str(ln[1]).strip_edges() == "": _chk(b + " 有空句", false)
			if fem and str(ln[1]).contains("少爺"): _chk(want + " 女主版殘留少爺", false, ln[1])
		S.seen.erase(b); S.seen.erase(b + "_f"); S.seen.erase("gi_last")
		var wb = GI.why_busy() + " done=%s has=%s Sempty=%s seen=%s" % [str(GI.done(b)), str(DB.D.SCENES.has(b)), str(GI._S().is_empty()), str(S.seen.get(b))]
		var ok = GI.ev(b)
		await t.get_tree().process_frame
		var st = _story()
		var cur = st.get("cur")
		var cid = str(cur.get("id", "")) if cur is Dictionary else ""
		_chk(b + " 觸發即播", ok and st.busy(), cid + " " + wb)
		_chk(b + " 用啱版本", S.seen.has(want), want)
		await _w(t, 1.2)
		await RenderingServer.frame_post_draw
		t.get_viewport().get_texture().get_image().save_jpg(SH + b + "_0.jpg", 0.85)
		# 跳到最後一句
		if cur is Dictionary and st.has_method("_show_line"):
			var n = DB.D.SCENES[want].lines.size()
			st.li = n - 1; st._show_line()
			await _w(t, 2.0)
			await RenderingServer.frame_post_draw
			t.get_viewport().get_texture().get_image().save_jpg(SH + b + "_9.jpg", 0.85)
		await _clear(t)
		_chk(b + " 再觸發唔重播", not GI.ev(b))
	# 3. 節奏：劇情播緊 → 唔播；一次性入待播 → pump 補播
	S.seen.erase("gi_dugui"); S.seen.erase("gi_dugui_f"); S.seen.erase("gi_last")
	_story().queue("gi_maoshi")
	await t.get_tree().process_frame
	_chk("劇情播緊：唔即播", not GI.ev("gi_dugui", true))
	_chk("一次性：入待播", S.seen.get("gi_q", []).has("gi_dugui"), S.seen.get("gi_q"))
	await _clear(t)
	GI._pt = 9.0; GI.pump(0.1)
	await t.get_tree().process_frame
	_chk("得閒 pump 補播", GI.done("gi_dugui") and not S.seen.get("gi_q", []).has("gi_dugui"))
	await _clear(t)
	S.seen.erase("gi_danxiao"); S.seen.erase("gi_danxiao_f")
	_story().queue("gi_maoshi"); await t.get_tree().process_frame
	_chk("可重複動作：唔得即播就唔入待播", not GI.ev("gi_danxiao") and not S.seen.get("gi_q", []).has("gi_danxiao"))
	await _clear(t)
	# 4. 狀態類：快照跳過 → 之後達成先播
	for b in GI.STATE: S.seen.erase(b); S.seen.erase(b + "_f")
	S.res["coins"] = 500.0
	GI._snap = false; GI._pt = 9.0; GI.pump(0.1)
	_chk("舊存檔已有 300 冥幣：跳過討債鬼", float(S.seen.get("gi_taozhai", 0)) == -1.0, S.seen.get("gi_taozhai"))
	_chk("未達成嘅唔跳過（夜叉）", not S.seen.has("gi_yecha"))
	if not (S.get("zone") is Dictionary): S["zone"] = {"v": 1.0, "own": {}, "boss": {}, "exp": null}
	if not (S.zone.get("boss") is Dictionary): S.zone["boss"] = {}
	S.zone.boss["2:zb_shanxiao"] = true
	S.seen.erase("gi_last"); GI._pt = 9.0; GI.pump(0.1); await t.get_tree().process_frame
	_chk("之後打贏亂石峽頭目：播夜叉", GI.done("gi_yecha"))
	await _clear(t)
	# 5. 動作掛鈎揀鬼
	var picks = [["on_harvest", "b_latex", 0, "gi_jenglot"], ["on_harvest", "b_tea", 2, "gi_shanxiao"], ["on_harvest", "b_straw", 2, "gi_hanba"],
		["on_junk", null, 0, "gi_maoshi"], ["on_junk", null, 1, "gi_polong"], ["on_assign", null, 1, "gi_hanturaya"], ["on_assign", null, 2, "gi_changgui"],
		["on_store", null, 1, "gi_toyol"], ["on_sell", null, 2, "gi_baigujing"], ["on_sell", null, 0, "gi_guhangui"]]
	if not (S.get("mv") is Dictionary): S["mv"] = {}
	var ci0 = S.mv.get("ci", 0)
	for p in picks:
		var b = str(p[3]); S.seen.erase(b); S.seen.erase(b + "_f"); S.seen.erase("gi_last")
		S.mv["ci"] = float(p[2])
		match str(p[0]):
			"on_harvest": GI.on_harvest(str(p[1]))
			"on_junk": GI.on_junk()
			"on_assign": GI.on_assign()
			"on_store": GI.on_store()
			"on_sell": GI.on_sell()
		await t.get_tree().process_frame
		_chk("%s(%s) 第 %d 區 → %s" % [p[0], str(p[1]), int(p[2]), b], GI.done(b))
		await _clear(t)
	S.mv["ci"] = 0.0
	S.seen.erase("gi_hanba"); S.seen.erase("gi_hanba_f"); S.seen.erase("gi_last")
	GI.on_harvest("b_straw"); await t.get_tree().process_frame
	_chk("荒村割禾稈唔播旱魃", not GI.done("gi_hanba"))
	await _clear(t)
	S.seen.erase("gi_qionggui"); S.seen.erase("gi_qionggui_f"); S.seen.erase("gi_last"); S.res["coins"] = 5.0
	GI.on_cost_fail({"wood": 1.0}); await t.get_tree().process_frame
	_chk("缺木唔係缺冥幣：唔播窮鬼", not GI.done("gi_qionggui"))
	GI.on_cost_fail({"coins": 50.0}); await t.get_tree().process_frame
	_chk("缺冥幣：播窮鬼", GI.done("gi_qionggui"))
	await _clear(t)
	S.mv["ci"] = ci0
	print("[p84gi] RESULT ok=%d bad=%d" % [rows - bad, bad])
