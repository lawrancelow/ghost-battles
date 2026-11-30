# [p78] 竹篙鬼重做（老闆 14:07：可高可矮、出場先見腳）：插曲 feet→tall→feet→tall→normal；荒村伏筆閃過一對腳；加入片段先出腳、尾段縮返正常
extends RefCounted
const JC = preload("res://game/join/join_clip.gd")
const CF = preload("res://game/outpost/chain_field.gd")
var bad := 0
var rows := 0
var SH := "/home/claude/docs/shots/p81/"
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p78g]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	DirAccess.make_dir_recursive_absolute(SH)
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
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
	var st = m.get("story")
	for i in 10:
		if st and st.get("cur") != null: st.skip_scene()
		await _w(t, 0.2)
	var GI = load("res://game/onboard/ghost_intro.gd")
	_chk("竹篙鬼插曲已開（78）", GI.ON)
	_chk("加入片段有竹篙鬼條目", not JC.entry("n30_hantugalah").is_empty())
	var gid = "gi_galah_f" if fem else "gi_galah"
	_chk("%s 有 galah 分段（先見腳）" % gid, DB.D.SCENES[gid].get("galah", {}).get("0", "") == "feet")
	S.seen.erase("gi_galah"); S.seen.erase("gi_galah_f"); S.seen.erase("gi_galah_hint")
	if not (S.get("mv") is Dictionary): S["mv"] = {}
	var old_ci = S.mv.get("ci", 0)
	# ---- 荒村伏筆：閃過一對腳 ----
	S.mv["ci"] = 0.0
	var V = m.village.get("V") if m.village != null else null
	var nd = CF.nodes("b_bamboo")[0] if CF.nodes("b_bamboo").size() else {"x": 300.0, "y": 1290.0}
	if m.village != null and m.village.has_method("zone_cam") and m.village.zone_cam() != null: m.village.zone_cam().center_on(Vector2(float(nd.x), float(nd.y) - 140.0))
	await _w(t, 0.3)
	GI.on_chop("b_bamboo", float(nd.x), float(nd.y), V)
	_chk("荒村斬竹：伏筆記一次、唔開劇情", S.seen.has("gi_galah_hint") and st.get("cur") == null)
	_chk("荒村伏筆：腳出現（V.gfeet）", V is Dictionary and V.has("gfeet"))
	await _w(t, 0.7); await _shot(t, "%s_galah_hint_feet" % tag)
	await _w(t, 1.6)
	_chk("伏筆 1.8 秒後消失", not (V is Dictionary and V.has("gfeet")))
	# ---- 甘榜插曲 ----
	S.mv["ci"] = 1.0
	GI.on_chop("b_bamboo", 200.0, 400.0)
	await _w(t, 0.8)
	_chk("甘榜第一刀播 %s" % gid, S.seen.has(gid) and st.get("cur") != null)
	var stage = st.get("stage")
	var want = {1: "feet", 5: "tall", 7: "feet", (11 if fem else 10): "tall", (24 if fem else 23): "normal"}
	var names = {1: "1_feet", 5: "2_tall_neck", 7: "3_feet_again", (11 if fem else 10): "4_tall_talk", (24 if fem else 23): "5_normal"}
	var ks = want.keys(); ks.sort()
	for li in ks:
		var guard = 0
		while int(st.li) < li and st.get("cur") != null and guard < 200:
			st.advance(); await _w(t, 0.12); guard += 1
		await _w(t, 1.6)
		var k = stage._gk if stage != null else ""
		_chk("第 %d 句：%s" % [li, want[li]], k == want[li], [k, st.li])
		await _shot(t, "%s_galah_%s" % [tag, names[li]])
	st.skip_scene(); await _w(t, 0.4)
	GI.on_chop("b_bamboo", 200.0, 400.0); await _w(t, 0.3)
	_chk("唔會播第二次", st.get("cur") == null)
	S.mv["ci"] = old_ci
	# ---- 加入片段：先出腳、尾段縮返正常 ----
	var JCe = JC.entry("n30_hantugalah")
	var has_size = false
	for b in JCe.get("beats", []): if str(b.do) == "size": has_size = true
	_chk("加入片段有 size 拍子（縮返正常）", has_size and float(JCe.get("s", 0)) >= 6.0)
	if S.seen is Dictionary: S.seen.erase("join_n30_hantugalah")
	_chk("加入片段開始播", JC.play("n30_hantugalah"))
	await _w(t, 1.2); await _shot(t, "%s_galah_join_feet" % tag)
	await _w(t, 7.0); await _shot(t, "%s_galah_join_normal" % tag)
	print("[p78g] RESULT ok=%d bad=%d" % [rows - bad, bad])
