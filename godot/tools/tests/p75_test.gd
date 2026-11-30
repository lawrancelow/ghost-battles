# [p75] 紙紮輝登場：第二次收化寶爐（第一件普通包裹）播 hui_meet（女主 hui_meet_f）；見過先有賣貨掣
extends RefCounted
const PS = preload("res://game/onboard/prestall_story.gd")
const JS = preload("res://game/joss/joss.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p75]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await t.get_tree().process_frame; await t.get_tree().process_frame
	DirAccess.make_dir_recursive_absolute("/home/claude/docs/shots/p75")
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/p75/%s.png" % n)
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	var fem = OS.get_environment("OB_FEM") == "1"
	if fem: S.hero = {"sex": "f"}
	S.seen = {"op2_arrive" if not fem else "opf2_arrive": true}
	_chk("未見輝哥：唔可以賣", not PS.hui_met())
	var SC = DB.D.SCENES
	var id = "hui_meet_f" if fem else "hui_meet"
	_chk("劇情 %s 存在" % id, SC.has(id))
	# 第一次（積壓）→ 唔係輝哥
	_chk("積壓包裹唔播輝哥", PS.scene_for("joss_second") == id)
	PS.defer_joss({"ok": true, "early": true, "backlog": false})
	var st = m.story
	var ok = PS.flush_joss()
	_chk("第二次收件播紙紮輝", ok)
	await t.get_tree().create_timer(1.0).timeout
	for i in 70:
		st.advance(); await t.get_tree().create_timer(0.25).timeout
		if i in [10, 16, 22, 30, 44, 58]: await _shot(t, "%s_%02d" % [id, i])
	await t.get_tree().create_timer(1.0).timeout
	S.seen[id] = true
	_chk("見過之後可以賣", PS.hui_met())
	_chk("唔會播第二次", PS.scene_for("joss_second") == "")
	var txt = ""
	for ln in SC[id].lines: txt += DB.L(str(ln[1])) + "\n"
	print(txt)
	print("[p75] RESULT ok=%d bad=%d" % [rows - bad, bad])
