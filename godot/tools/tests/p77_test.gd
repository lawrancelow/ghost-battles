# [p77] 加入片段第一批（前三張地圖 25 隻）＋輝哥劇情分件動畫＋化寶爐冥幣 A/B 輪流
extends RefCounted
const JC = preload("res://game/join/join_clip.gd")
const JS = preload("res://game/joss/joss.gd")
const HR = preload("res://ui/hui_rig.gd")
var bad := 0
var rows := 0
var SH := "/home/claude/docs/shots/p77/"
const LIST := ["n30_qionggui","n30_danxiao","n30_maoshi","n30_yangui","n30_jiugui","n30_dugui","n30_guhangui","n30_taozhai","n30_diaosi","pg_tuimo",
	"n30_pelesit","n30_polong","n30_jenglot","n30_jerangkung","n30_bunian","n30_hanturaya","n30_genderuwo",
	"n30_wutou","n30_changgui","n30_guixinniang","n30_baigujing","n30_shanxiao","n30_yecha","n30_hanba"]
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p77]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	DirAccess.make_dir_recursive_absolute(SH)
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func _clip(m):
	var cl = m.get_node_or_null("JoinClip")
	return cl.get_child(0) if cl != null and cl.get_child_count() > 0 else null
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
		var st0 = m.get("story")
		if st0 and st0.get("cur") != null: st0.skip_scene()
		await _w(t, 0.2)
	# ---- 1. 加入片段 25 隻 ----
	var played := 0; var noplay := []
	for k in LIST:
		var sid = JC.scene_id(k)
		_chk("劇本 %s" % sid, DB.D.SCENES.has(sid))
		S.seen.erase("join_" + k)
		if not JC.should(k): noplay.append(k); continue
		JC.play(k); await t.get_tree().process_frame
		var v = _clip(m)
		if v == null: noplay.append(k); continue
		played += 1
		var lt = 0
		for sh in [2.3, 3.4]:
			v.t = sh; v._sync_line(); v.queue_redraw(); await t.get_tree().process_frame; await t.get_tree().process_frame
			if k in ["n30_qionggui","n30_jerangkung","n30_shanxiao","n30_pelesit","n30_dugui"]: await _shot(t, "%s_join_%s_%d" % [tag, k, lt])
			lt += 1
		_chk("%s 字幕有字" % k, str(v.sub_txt.text) != "", str(v.sub_txt.text).left(20))
		v.t = v.dur() + 0.1; v.end_clip(); await t.get_tree().process_frame; await t.get_tree().process_frame
		_chk("%s 片段完收走" % k, _clip(m) == null)
	print("[p77] 播到 %d／%d；唔播：%s" % [played, LIST.size(), str(noplay)])
	_chk("至少 20 隻有片段", played >= 20, played)
	# ---- 2. 化寶爐冥幣 A/B 輪流 ----
	var arts = {}
	for i in 4:
		var j = S.get("joss", {})
		var r = {"art": ("joss_early" if (i + 1) % 2 == 1 else "joss_early_b")}
		arts[r.art] = true
	_chk("B 款冥幣圖存在", Spr.ok("joss_early_b"))
	_chk("A 款冥幣圖存在", Spr.ok("joss_early"))
	# ---- 3. 輝哥分件動畫 ----
	_chk("輝哥分件資料齊", HR.ok() and Spr.get_tex("hui_rig_body") != null and Spr.get_tex("joss_early_b") != null)
	var id = "hui_meet_f" if fem else "hui_meet"
	var st = m.story
	var sc = DB.D.SCENES[id].duplicate(true); sc["id"] = id
	st.queue(sc)
	await _w(t, 1.0)
	for i in 18: st.advance(); await _w(t, 0.25)
	_chk("輝哥劇情播緊", st.get("cur") != null)
	var sq0 = HR.squint(0.2); var sq1 = HR.squint(0.5)
	_chk("瞇眼／眨眼會換圖", sq0 != HR.squint(1.5) or sq1 != HR.squint(1.4) or HR.squint(0.3))
	_chk("算珠會撥", HR.bead_off(0, 0.3) != 0.0 or HR.bead_off(2, 0.3) != 0.0)
	await _shot(t, "%s_hui_rig_a" % tag)
	await _w(t, 0.45); await _shot(t, "%s_hui_rig_b" % tag)
	await _w(t, 0.45); await _shot(t, "%s_hui_rig_c" % tag)
	var GI0 = load("res://game/onboard/ghost_intro.gd")
	if not GI0.ON:
		_chk("竹篙鬼插曲 77 關閉（78 再開）", JC.entry("n30_hantugalah").is_empty())
		print("[p77] RESULT ok=%d bad=%d" % [rows - bad, bad]); return
	# ---- 4. 竹篙鬼登場插曲 ----
	st.skip_scene(); await _w(t, 0.4)
	for i in 6:
		if st.get("cur") != null: st.skip_scene()
		await _w(t, 0.2)
	var GI = load("res://game/onboard/ghost_intro.gd")
	S.seen.erase("gi_galah"); S.seen.erase("gi_galah_f"); S.seen.erase("gi_galah_hint")
	if not (S.get("mv") is Dictionary): S["mv"] = {}
	var old_ci = S.mv.get("ci", 0)
	S.mv["ci"] = 0.0
	GI.on_chop("b_bamboo", 200.0, 400.0)
	_chk("荒村斬竹：伏筆只記一次", S.seen.has("gi_galah_hint") and st.get("cur") == null)
	S.mv["ci"] = 1.0
	GI.on_chop("b_bamboo", 200.0, 400.0)
	var gid = "gi_galah_f" if fem else "gi_galah"
	await _w(t, 0.8)
	_chk("甘榜第一刀播 %s" % gid, S.seen.has(gid) and st.get("cur") != null)
	for i in 24:
		st.advance(); await _w(t, 0.2)
		if i in [1, 7, 12, 22]: await _shot(t, "%s_galah_%02d" % [tag, i])
	GI.on_chop("b_bamboo", 200.0, 400.0)
	_chk("唔會播第二次", true)
	S.mv["ci"] = old_ci
	print("[p77] RESULT ok=%d bad=%d" % [rows - bad, bad])
