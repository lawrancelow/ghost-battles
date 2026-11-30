# [p76] 鬼第一次加入：出場片段（椰子砸死鬼樣板）
#   1. 祭壇招降椰子砸死鬼 → 播片段（JoinClip），「加入了」橫額等片段完先出
#   2. 撳畫面跳下一句；撳「跳過」即完，橫額跟住出
#   3. 存檔標記 seen.join_n30_yezi：再加入唔重播
#   4. 表冇嘅鬼（榴槤砸死鬼）加入：冇片段、冇出錯、橫額照出
#   5. 截圖：起手（椰子跌緊）、砸中、加入提示（OB_FEM=1 女主）
# 用法：edtest.sh <godot目錄> p76 res://tools/tests/p76_test.gd all 300
extends RefCounted
const JC = preload("res://game/join/join_clip.gd")
const SOUL = preload("res://game/soul/soul_data.gd")
var bad := 0
var rows := 0
var SH := "/home/claude/docs/shots/p76/"
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p76]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	DirAccess.make_dir_recursive_absolute(SH)
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png"); print("[p76] shot " + SH + n + ".png")
func _clip(m):
	var cl = m.get_node_or_null("JoinClip")
	return cl.get_child(0) if cl != null and cl.get_child_count() > 0 else null
func _owned(k: String) -> bool:
	for g in J.G.S.ghosts: if str(g.k) == k: return true
	return false
func _banner_has(m, s: String) -> bool:
	if str(m.banner_lbl.text).contains(s) and m.banner.modulate.a > 0.05: return true
	return false
func _queued(m, s: String) -> bool:
	for it in m._mq: if str(it[1]).contains(s): return true
	return false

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
	for i in 10:
		var st = m.get("story")
		if st and st.get("cur") != null: st.skip_scene()
		await _w(t, 0.2)
	_chk("資料表有椰子砸死鬼", not JC.entry("n30_yezi").is_empty())
	_chk("劇本 %s（草稿冇女主版＝同一版）" % JC.scene_id("n30_yezi"), JC.scene_id("n30_yezi") == ("join_n30_yezi_f" if DB.D.SCENES.has("join_n30_yezi_f") and fem else "join_n30_yezi"))
	JC.data().erase("n30_liulian")   # [p84] 119 隻全部有片段：測試用時臨時拎走榴槤鬼，驗「表冇嘅鬼」路徑
	_chk("表冇榴槤鬼", JC.entry("n30_liulian").is_empty())
	_chk("未加入：should = true", JC.should("n30_yezi"))
	# 1. 祭壇招降（真實入口）
	S.res["coins"] = 999999.0; S.res["buns"] = 99999.0
	if not (S.get("bld") is Dictionary): S["bld"] = {}
	S.bld["altar"] = 9.0
	SOUL.gain("n30_yezi", 999, "test")
	var cs = SOUL.summon_cost("n30_yezi"); S.res[str(cs.wish)] = 999999.0
	var r = SOUL.summon("n30_yezi")
	if r != "ok":
		print("[p76] 祭壇招降唔得（%s），改用 joinGhost 原函數" % r)
		SOUL._bypass = true; J.cl(J.G.get("joinGhost"), null, ["n30_yezi"]); SOUL._bypass = false
	await t.get_tree().process_frame
	_chk("椰子砸死鬼入咗村", _owned("n30_yezi"), r)
	var v = _clip(m)
	_chk("加入嗰刻播出場片段", v != null)
	_chk("存檔標記 seen.join_n30_yezi", S.seen.has("join_n30_yezi"))
	if v == null:
		print("[p76] RESULT ok=%d bad=%d" % [rows - bad, bad]); return
	await _w(t, 1.0)
	_chk("片段播緊：橫額未出", not _banner_has(m, "椰子砸死鬼"), m.banner_lbl.text)
	_chk("「加入了」排緊隊", _queued(m, "椰子砸死鬼") or _queued(m, "入職"), m._mq)
	_chk("字幕第一句", v.line_i == 0 and v.sub.visible, v.sub_txt.text)
	await _shot(t, "%s_0_intro" % tag)
	# 起手（椰子跌緊）、砸中
	v.t = 4.6; v._sync_line(); v.queue_redraw(); await t.get_tree().process_frame; await _shot(t, "%s_1_drop" % tag)
	v.t = 4.8; v._sync_line(); v.queue_redraw(); await t.get_tree().process_frame; await _shot(t, "%s_2_hit" % tag)
	v.t = 6.0; v._sync_line(); v.queue_redraw(); await t.get_tree().process_frame; await _shot(t, "%s_3_bump" % tag)
	_chk("砸中時字幕第二句（旁白：彩帶）", v.line_i == 1, v.sub_txt.text)
	# 2. 撳畫面 → 下一句
	var li = v.line_i
	var e = InputEventMouseButton.new(); e.button_index = MOUSE_BUTTON_LEFT; e.pressed = true
	var vs = t.get_viewport().get_visible_rect().size; e.position = vs * 0.5; e.global_position = vs * 0.5
	t.get_viewport().push_input(e, true)
	var e2 = e.duplicate(); e2.pressed = false; t.get_viewport().push_input(e2, true)
	await t.get_tree().process_frame
	_chk("撳畫面跳下一句", v.line_i == li + 1, [li, v.line_i, v.sub_txt.text])
	var who2 = v.sub_who.text
	_chk("第三句講者", who2 == "椰子砸死鬼", who2)
	await _w(t, 0.3); await _shot(t, "%s_4_line3" % tag)
	# 跳過
	var sk: Button = v.skip
	sk.emit_signal("pressed")
	await t.get_tree().process_frame; await t.get_tree().process_frame
	_chk("撳跳過：片段即完", m.get_node_or_null("JoinClip") == null)
	var got = false
	for i in 40:
		await _w(t, 0.1)
		if _banner_has(m, "椰子砸死鬼"): got = true; break
	_chk("片段完先出「加入了」橫額", got, m.banner_lbl.text)
	await _w(t, 0.15); await _shot(t, "%s_5_joined" % tag)
	# 3. 唔重播
	_chk("播過：should = false", not JC.should("n30_yezi"))
	S.ghosts = S.ghosts.filter(func(g): return str(g.k) != "n30_yezi")
	SOUL._bypass = true; J.cl(J.G.get("joinGhost"), null, ["n30_yezi"]); SOUL._bypass = false
	await t.get_tree().process_frame
	_chk("再加入：唔重播", m.get_node_or_null("JoinClip") == null and _owned("n30_yezi"))
	# 4. 表冇嘅鬼
	SOUL._bypass = true; J.cl(J.G.get("joinGhost"), null, ["n30_liulian"]); SOUL._bypass = false
	await t.get_tree().process_frame
	_chk("表冇嘅鬼：冇片段、照入村", m.get_node_or_null("JoinClip") == null and _owned("n30_liulian"))
	var got2 = false
	for i in 40:
		await _w(t, 0.1)
		if _banner_has(m, "榴槤砸死鬼") or _queued(m, "榴槤砸死鬼"): got2 = true; break
	_chk("表冇嘅鬼：橫額照出", got2, m.banner_lbl.text)
	# 5. 完整播一次（唔撳）：自己會完
	S.seen.erase("join_n30_yezi"); S.ghosts = S.ghosts.filter(func(g): return str(g.k) != "n30_yezi")
	SOUL._bypass = true; J.cl(J.G.get("joinGhost"), null, ["n30_yezi"]); SOUL._bypass = false
	var v2 = _clip(m)
	_chk("重新開（清標記）會再播", v2 != null)
	var t0 = Time.get_ticks_msec()
	for i in 160:
		await _w(t, 0.1)
		if m.get_node_or_null("JoinClip") == null: break
	var secs = (Time.get_ticks_msec() - t0) / 1000.0
	_chk("唔撳都會自己完（6–12 秒）", m.get_node_or_null("JoinClip") == null and secs >= 6.0 and secs <= 12.5, secs)
	var txt = ""
	for ln in JC.lines("n30_yezi"): txt += "%s：%s\n" % [DB.N(DB.L(str(ln[0]))), DB.L(str(ln[1]))]
	print(txt)
	print("[p76] RESULT ok=%d bad=%d" % [rows - bad, bad])
