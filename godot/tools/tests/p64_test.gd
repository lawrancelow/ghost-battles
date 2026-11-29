# [p64] 任務箭頭（考核要嘅建築／任務 go 指住廢墟）、雜物微微發光、隨機回收雜物、5／6 級對白
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RB = preload("res://game/rebuild/rb.gd")
const JK = preload("res://game/rebuild/junk.gd")
const SH := "/home/claude/docs/shots/p64/"
var bad := 0
var rows := 0
var fake_t := 100000.0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p64]   %-46s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, name: String) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	for i in 40:
		if not m.story.busy(): break
		m.story.skip_scene(); await t.get_tree().create_timer(0.08).timeout
	await t.get_tree().create_timer(0.6).timeout
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + name + ".png"); print("[p64] shot " + name)
func _focus(p) -> void:
	if p is Array: J.mc(J.G.get("Village"), "focus", [p[0], p[1]])
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	S.seen["prologue_sys"] = true
	KG._fns.clear(); S["kpi"] = null
	RB.start_fresh(S, true)
	S.seen["prologue_sys"] = true
	S["junk"] = null
	S.lv = 4.0
	for k in load("res://ui/name_card.gd").OPEN_DEF + RB.OPENING: S.seen[k] = true
	for i in 30:
		if not m.story.busy(): break
		m.story.skip_scene(); await t.get_tree().create_timer(0.1).timeout
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	# 主線去到關卡（stage）＋市集未開：任務條＝陳不辦考核
	var Q = J.G.get("QUESTS"); var qi = 7
	for i in Q.size(): if str(Q[i].get("t")) == "stage": qi = i; break
	S.qi = float(qi)
	J.mc(J.G.get("Quest"), "check", []); m.refresh() if m.has_method("refresh") else null
	var q = J.mc(J.G.get("Quest"), "cur", [])
	_chk("任務條＝陳不辦考核", q is Dictionary and str(q.get("t")) == "kpi", q.get("text") if q is Dictionary else q)
	_chk("考核輪到 A", KG.turn("A"))
	# 1) 修好建築 4/6：指住下一棟可修嘅後段建築嘅雜物
	var nb = RB.next_later()
	_chk("下一棟可修＝棺材鋪／包子鋪", nb in ["plank", "bun"], nb)
	_chk("考核目標建築＝下一棟", KG.target_b() == nb, KG.target_b())
	var p = J.mc(J.G.get("Village"), "questTarget", [])
	var e = RB._pile_of(nb)
	_chk("箭頭指住嗰棟下一堆雜物", p is Array and e != null and Vector2(p[0], p[1]).distance_to(e.p) < 1.0, [p, e.p if e != null else null])
	_chk("箭頭種類＝pile", RB.last_kind == "pile", RB.last_kind)
	_chk("雜物發光（hot）跟住考核目標", RB.cur_b() == nb, RB.cur_b())
	m._nav_on("village"); _focus(p)
	await _shot(t, "a_kpi_rebuilt_arrow")
	# 2) 修好 6 棟：剩「民宅可住」→ 指民宅雜物
	for b in ["plank", "bun"]: S.rb.open[b] = true; S.bld[b] = 1.0
	_chk("考核目標建築＝民宅", KG.target_b() == "home", KG.target_b())
	p = J.mc(J.G.get("Village"), "questTarget", [])
	var eh = RB._pile_of("home")
	_chk("箭頭指住民宅雜物", p is Array and eh != null and Vector2(p[0], p[1]).distance_to(eh.p) < 1.0, p)
	_focus(p)
	await _shot(t, "b_kpi_home_arrow")
	# 民宅雜物清晒 → 指民宅本身
	for i in RB.PILES.home.size(): S.rb.piles["home_%d" % i] = 0.0
	p = J.mc(J.G.get("Village"), "questTarget", [])
	var hp = RB._pos("home")
	_chk("清晒：箭頭指民宅（bld）", p is Array and Vector2(p[0], p[1]).distance_to(hp) < 1.0 and RB.last_kind == "bld", [p, RB.last_kind])
	await _shot(t, "c_kpi_home_ruin_arrow")
	# 前往：鏡頭去民宅、講要做咩（唔開考核卡）
	m._quest_go()
	await t.get_tree().create_timer(0.4).timeout
	_chk("前往：唔開考核卡", not (m.get("sheet") != null and is_instance_valid(m.get("sheet")) and m.sheet.visible))
	# 3) 舊主線 go 指住未開張建築（例：派人去倉庫）→ 指倉庫雜物
	var fq = {"t": "assign", "go": "store", "text": "x", "n": 1.0}
	_chk("focus_b：任務 go＝未開張倉庫", RB.focus_b(fq) == "store", RB.focus_b(fq))
	var tb = RB.target_bld("store")
	_chk("target_bld：倉庫未清＝雜物", str(tb.get("kind")) == "pile", tb)
	# 4) 隨機雜物
	_chk("B 隨機雜物預設關住", not JK.ON and not JK.enabled())
	JK.ON = true
	JK.now_fn = func(): return fake_t
	S.rb.open["home"] = true; S.bld.home = 1.0
	S["junk"] = null
	JK.tick()
	_chk("刷新計時開始（未刷）", JK.list().size() == 0 and J.num(JK.st().next) > fake_t, JK.st())
	var gap = J.num(JK.st().next) - fake_t
	_chk("間隔 3–6 分鐘", gap >= 180.0 and gap <= 360.0, gap)
	var okc = 0
	for i in 100: if JK.find_spot() != null: okc += 1
	print("[p64] area ", JK.area(), " blocks ", JK._blocks().size(), " spot_ok/100 ", okc, " zone ", load("res://game/zone/zone_data.gd").on())
	fake_t += 3600.0   # 離線一個鐘
	JK.tick()
	print("[p64] after tick ", JK.st())
	var okc2 = 0
	for i in 100: if JK.find_spot() != null: okc2 += 1
	print("[p64] spot_ok2/100 ", okc2)
	_chk("離線返嚟：最多補到 3 堆", JK.list().size() == 3, JK.list().size())
	fake_t += 3600.0; JK.tick()
	_chk("滿 3 堆唔再加", JK.list().size() == 3)
	var okpos = true
	for d in JK.list():
		var others = []
		for r in JK._blocks(): others.append(r)
		var box = Rect2(J.num(d.x) - 36, J.num(d.y) - 78, 72, 88)
		var POS = J.G.POS
		for id in POS:
			var bp = Vector2(J.num(POS[id][0]), J.num(POS[id][1]))
			var hw = 72.0 if str(id) == "house" else 52.0
			if Rect2(bp.x - hw, bp.y - 112, hw * 2, 140).intersects(box): okpos = false
		for e2 in RB.piles(): if RB.pile_rect(e2).intersects(box): okpos = false
	_chk("隨機雜物唔疊建築／名牌／任務雜物", okpos)
	_chk("隨機雜物唔搶箭頭", RB.focus_b(J.mc(J.G.get("Quest"), "cur", [])) != "junk")
	var d0 = JK.list()[0]
	_focus([d0.x, d0.y])
	await _shot(t, "d_junk")
	var nv = m.get("village")
	var ks = []
	if nv != null:
		for k in nv.statics: if str(k).begins_with("jk_"): ks.append([k, nv.statics[k].node.visible, nv.statics[k].node.position])
	if nv != null:
		var img = t.get_viewport().get_texture().get_image()
		for d in JK.list():
			var sp = nv.world.get_global_transform_with_canvas() * Vector2(J.num(d.x), J.num(d.y))
			print("[p64] junk screen ", d.id, " ", sp, " road ", JK.road_at(Vector2(J.num(d.x), J.num(d.y))))
			var r = Rect2i(int(sp.x) - 90, int(sp.y) - 120, 180, 160).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
			if r.size.x > 10 and r.size.y > 10: img.get_region(r).save_png(SH + "d_junk_crop_%s.png" % d.id)
	print("[p64] junk nodes ", ks, " cam ", J.G.Village.get("camY"), " cx ", nv.get("cam_x") if nv != null else null)
	for i in 30:
		if not m.story.busy(): break
		m.story.skip_scene(); await t.get_tree().create_timer(0.1).timeout
	var r0 = S.res.duplicate()
	print("[p64] res0 ", r0)
	var cx = J.num(d0.x); var cy = J.num(d0.y) - 10
	for i in 3: J.mc(J.G.get("Village"), "tap", [cx, cy]); await t.get_tree().create_timer(0.15).timeout
	_chk("撳 3 下清走", JK.list().size() == 2, JK.list().size())
	var gain = 0.0
	for k in ["wood", "rice", "planks", "coins"]: gain += J.num(S.res.get(k, 0)) - J.num(r0.get(k, 0))
	_chk("得到回收資源", gain > 0, [gain, S.res])
	await _shot(t, "e_junk_cleared")
	_chk("存檔有 junk", S.get("junk") is Dictionary and (S.junk.l as Array).size() == 2)
	JK.now_fn = Callable(); JK.ON = false; S["junk"] = null
	# 5) 5／6 級對白
	var LU = J.G.get("LEVEL_UNLOCKS")
	var u5 = RB.level_unlock(5, J.gp(LU, 5.0)); var u6 = RB.level_unlock(6, J.gp(LU, 6.0))
	_chk("5 級：講修嚇人訓練班", u5 != null and str(u5.lines).contains("嚇人訓練班") and str(u5.lines).contains("修") and not str(u5.lines).contains("解鎖"), u5.lines if u5 != null else null)
	_chk("6 級：唔再講解鎖化寶爐", u6 != null and not str(u6.lines).contains("解鎖化寶爐"), u6.lines if u6 != null else null)
	J.mc(J.G.get("Story"), "queue", [{"style": "sys", "lines": u5.lines + [["旁白", "解鎖：" + str(u5.desc)]]}])
	await t.get_tree().create_timer(0.6).timeout
	m.story.advance(); m.story.advance(); await t.get_tree().create_timer(0.3).timeout
	m.story.advance(); m.story.advance()
	await _shot(t, "f_lv5")
	for i in 8: m.story.advance(); await t.get_tree().create_timer(0.1).timeout
	J.mc(J.G.get("Story"), "queue", [{"style": "sys", "lines": u6.lines}])
	await t.get_tree().create_timer(0.6).timeout
	for i in 6: m.story.advance(); await t.get_tree().create_timer(0.15).timeout
	await _shot(t, "g_lv6")
	for i in 8: m.story.advance(); await t.get_tree().create_timer(0.1).timeout
	var s_old = S.rb; S.erase("rb")
	_chk("舊存檔：5 級照舊（null）", RB.level_unlock(5, J.gp(LU, 5.0)) == null)
	S["rb"] = s_old
	print("[p64] RESULT ok=%d bad=%d" % [rows - bad, bad])
