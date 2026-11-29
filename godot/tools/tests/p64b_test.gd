# [p64b] 隨機回收雜物：三個村子狀態（開局／修好 6 棟／全村修好）各刷 3 堆，截圖逐堆睇（唔疊路、建築、名牌、擺設）
extends RefCounted
const RB = preload("res://game/rebuild/rb.gd")
const JK = preload("res://game/rebuild/junk.gd")
const SH := "/home/claude/docs/shots/p64/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p64b]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _clear(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	for i in 60:
		if not m.story.busy(): break
		m.story.skip_scene(); await t.get_tree().create_timer(0.05).timeout
	if m.has_method("close_sheet"): m.close_sheet()
func _state(t, tag: String) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	var S = J.G.S
	S["junk"] = null
	var free = 0
	var a = JK.area()
	var x = a.position.x
	while x < a.end.x:
		var y = a.position.y
		while y < a.end.y:
			if JK.ok_at(Vector2(x, y)): free += 1
			y += 20
		x += 20
	var a2 = JK.area(); var yy = a2.position.y
	var grid = []
	while yy < a2.end.y:
		var line = ""; var xx = a2.position.x
		while xx < a2.end.x: line += JK.why(Vector2(xx, yy)); xx += 16
		grid.append(line); yy += 16
	var f = FileAccess.open(SH + "grid_%s.txt" % tag, FileAccess.WRITE); f.store_string(str(a2) + "\n" + "\n".join(grid)); f.close()
	for i in 3: JK.spawn()
	_chk(tag + "：刷到雜物（村子太密時少過 3 堆都得）", JK.list().size() >= (3 if tag == "zoneA" else 1), [JK.list().size(), "村子可放點", free])
	var nv = m.get("village")
	var i = 0
	for d in JK.list():
		_chk(tag + "：唔喺路面 " + str(d.id), not JK.road_at(Vector2(J.num(d.x), J.num(d.y))))
		J.mc(J.G.get("Village"), "focus", [J.num(d.x), J.num(d.y)])
		await _clear(t)
		await t.get_tree().create_timer(0.7).timeout
		await RenderingServer.frame_post_draw
		var img = t.get_viewport().get_texture().get_image()
		img.save_png(SH + "j_%s_%d.png" % [tag, i])
		var sp = nv.world.get_global_transform_with_canvas() * Vector2(J.num(d.x), J.num(d.y))
		var r = Rect2i(int(sp.x) - 100, int(sp.y) - 130, 200, 170).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
		if r.size.x > 10 and r.size.y > 10: img.get_region(r).save_png(SH + "j_%s_%d_crop.png" % [tag, i])
		print("[p64b] ", tag, " ", d, " screen ", sp)
		i += 1
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	RB.start_fresh(S, true)
	for k in load("res://ui/name_card.gd").OPEN_DEF + RB.OPENING + ["gift_xiaozhi", "gift_xiaozhi2"]: S.seen[k] = true
	S.lv = 6.0
	JK.ON = true
	m._nav_on("village")
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	await _clear(t)
	await _state(t, "start")
	for b in ["plank", "bun"]:
		S.rb.open[b] = true; S.bld[b] = 1.0
		for k in RB.PILES[b].size(): S.rb.piles["%s_%d" % [b, k]] = 0.0
	await _state(t, "six")
	for b in RB.ALL:
		S.rb.open[b] = true; S.bld[b] = maxf(1.0, J.num(S.bld.get(b, 0)))
		for k in RB.PILES[b].size(): S.rb.piles["%s_%d" % [b, k]] = 0.0
	await _state(t, "all")
	# 資源區 A 攻佔＋考核過咗：可以放入去，位多咗
	var KG = load("res://game/kpi/kpi_data.gd"); var ZD = load("res://game/zone/zone_data.gd")
	KG.gs("A")["ok"] = true
	ZD.st().own["%d:A" % ZD.ci()] = true
	ZD.reveal_poll(true)
	print("[p64b] areas ", JK.areas())
	await _state(t, "zoneA")
	# 清一堆：回收資源
	var n0 = JK.list().size()
	var d0 = JK.list()[0]
	var r0 = S.res.duplicate()
	for k in 3: JK.hit(null, d0)
	var gain = 0.0
	for k in ["wood", "rice", "planks", "coins"]: gain += J.num(S.res.get(k, 0)) - J.num(r0.get(k, 0))
	_chk("清一堆得回收資源", JK.list().size() == n0 - 1 and gain > 0, gain)
	S["junk"] = null
	print("[p64b] RESULT ok=%d bad=%d" % [rows - bad, bad])
