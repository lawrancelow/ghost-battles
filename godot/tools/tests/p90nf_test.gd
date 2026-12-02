# [p90] 12 隻死因鬼無腳版（鬼尾骨架）：戰鬥＋加入片段截圖
# 用法：NF_G=0..2 ed56big.sh <godot> p90nf res://tools/tests/p90nf_test.gd all 600　出圖：/home/claude/docs/shots/p90/nf/g*/
extends RefCounted
const JC = preload("res://game/join/join_clip.gd")
const ALL := ["n30_chehuo", "n30_daji", "n30_diansi", "n30_dongsi", "n30_liulian", "n30_shedu", "n30_shidu", "n30_xiaosi", "n30_xiasi", "n30_yesi", "n30_yezi", "n30_zipai"]
var KS: Array = []
var SH := "/home/claude/docs/shots/p90/nf/"
var ok := 0
var bad := 0
func _chk(n: String, c: bool, info = "") -> void:
	if c: ok += 1
	else: bad += 1
	print("[p90nf]   %-36s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func _calm(t) -> void:
	for i in 30:
		var m = t.get_tree().root.get_node_or_null("Main"); var st = m.get("story") if m else null
		if st == null or not st.busy(): break
		if st.get("cur") != null: st.skip_scene()
		await _w(t, 0.2)

func all(t) -> void:
	var grp = int(OS.get_environment("NF_G")) if OS.has_environment("NF_G") else 0
	KS = ALL.slice(grp * 4, grp * 4 + 4)
	SH = SH + "g%d/" % grp
	DirAccess.make_dir_recursive_absolute(SH)
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.6); await _calm(t)
	var RIG = J.gp(J.G.get("MeshAnim"), "RIG")
	for k in KS:
		_chk(k + " 有骨架", RIG is Dictionary and RIG.has(k))
	# ---- 加入片段：每隻 4 個時刻 ----
	var S = J.G.S
	if not (S.get("seen") is Dictionary): S["seen"] = {}
	for k in KS:
		S.seen.erase("join_" + k)
		var okp = JC.play(k)
		_chk(k + " 片段播到", okp)
		if not okp: continue
		await t.get_tree().process_frame
		var cl = m.get_node_or_null("JoinClip"); var v = cl.get_child(0) if cl else null
		if v == null: continue
		var d = v.dur()
		for i in 4:
			v.t = d * (0.12 + 0.24 * i); v._sync_line(); v.actor.queue_redraw()
			await t.get_tree().process_frame; await t.get_tree().process_frame
			await _shot(t, "join_%s_%d" % [k, i])
		v.end_clip(); await _w(t, 0.2)
	await _calm(t)
	# ---- 戰鬥：五隻一齊出擊 ----
	var AC = load("res://game/rts/ab_card.gd")
	S["team"] = [S.team[0] if S.team.size() else null, null, null, null, null, null]
	for i in KS.size():
		var g0 = (S.ghosts[0] as Dictionary).duplicate(true)
		g0["id"] = "nf90_%d" % i; g0["k"] = KS[i]; g0["q"] = "名"; g0["name"] = KS[i]; g0["post"] = null; g0["lv"] = 8
		S.ghosts.append(g0)
	var order = range(KS.size())
	for i in KS.size(): AC.put_slot(i + 1, "nf90_%d" % order[i])
	J.mc(J.G.get("Battle"), "start", [1, 2, null]); await _w(t, 1.0)
	var n = 0
	for u in J.G.get("Battle").units: if u is Dictionary and str(u.get("k", "")).begins_with("n30_"): n += 1
	_chk("戰鬥：無腳鬼上場", n >= 3, n)
	var chars = m.find_children("*", "BtChar", true, false)
	_chk("戰鬥：有 BtChar", chars.size() > 0, chars.size())
	var lay = chars[0].get_parent() if chars.size() else null
	var vs = t.get_viewport().get_visible_rect().size
	for i in 24:
		await _w(t, 0.22)
		await _shot(t, "zoom_%02d" % i)
	J.G.get("Battle")["active"] = false
	print("[p90nf] RESULT ok=%d bad=%d" % [ok, bad])
