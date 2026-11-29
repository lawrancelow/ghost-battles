# [p61] 序章 KPI 系統介紹改寫：第一個任務對返荒村（清鬼宅門口雜物），唔再講斬槐樹
extends RefCounted
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[kpi61]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var sc = J.G.get("SCENES").get("prologue_sys")
	var txt := ""
	for ln in sc.lines: txt += DB.L(str(ln[1])) + "\n"
	_chk("唔再提槐樹", txt.find("槐樹") < 0 and txt.find("砍") < 0)
	_chk("有講鬼宅雜物", txt.find("鬼宅門口那五堆雜物") >= 0, "")
	_chk("有講點法（每堆點三下）", txt.find("每堆點三下") >= 0)
	_chk("行數 12", sc.lines.size() == 12, sc.lines.size())
	var S = J.G.get("S")
	load("res://game/rebuild/rb.gd").start_fresh(S, true); J.mc(J.G.get("Quest"), "check", [])
	var St = m.story
	St.queue("prologue_sys")
	await t.get_tree().create_timer(1.0).timeout
	for i in 24:
		St.advance(); await t.get_tree().create_timer(0.35).timeout
		if i == 11: t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/k61/kpi_a.png")
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/k61/kpi_b.png")
	print(txt)
	print("[kpi61] RESULT ok=%d bad=%d" % [rows - bad, bad])
