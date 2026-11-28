# [p60] 版面總檢（每格抽樣）：畫面上所有看得見的字互不重疊、完整喺畫面內
#   世界字：浮字（float）、建築名牌／廢墟木牌（label）、區域名牌／考核／戰力字（zone）、市集世界字（mk）
#   HUD：頂欄、底欄、任務條、教程說明框、橫幅、提示訊息、出擊掣、市集頂部牌、彈出卡（sheet）入面嘅字
#   規則：
#     A 浮字／區域字完整喺畫面入面（唔切邊）
#     B 浮字／區域字之間唔疊
#     C 浮字／區域字唔疊建築名牌／木牌
#     D 浮字／區域字唔疊 HUD（任務條、說明框、頂底欄…）
#     E 名牌／木牌之間唔疊
#     F 教程說明框唔遮名牌／木牌
#     G 彈出卡（考核卡等）入面嘅字互不重疊、完整喺卡入面、卡喺畫面入面
#   用法：var A = load(".../p60_audit.gd").new(); A.start(tree, "tag")；A.tag = "步驟"；完咗 A.stop(); A.report(chk_fn)
extends RefCounted

const TA = preload("res://ui/text_avoid.gd")
const MKLC = preload("res://tools/tests/mk_layout_chk.gd")
var tree: SceneTree
var tag := ""
var every := 3
var _n := 0
var frames := 0
var bad := {}      # 規則 -> [次數, 例子(最多 6), {步: 次}]
var crowd := {}    # 場景 -> [最多字數, 圖]
var on := false
var scene := "village"
var tag_fn := Callable()
var _mk_prev := {}
var _mkb_prev := {}
var _hud_prev := {}
var hud_blip := 0
var mk_blip := 0   # 市集一格遲（頂部牌啱啱變）：記數，唔當錯

func start(t: SceneTree, tg := "") -> void:
	tree = t; tag = tg; on = true
	if not tree.process_frame.is_connected(_tick): tree.process_frame.connect(_tick)
func stop() -> void:
	on = false
	if tree != null and tree.process_frame.is_connected(_tick): tree.process_frame.disconnect(_tick)

func _add(rule: String, ex: String) -> void:
	if not bad.has(rule): bad[rule] = [0, [], {}]
	var b: Array = bad[rule]
	b[0] = int(b[0]) + 1
	if (b[1] as Array).size() < 6 and not ((b[1] as Array).has(ex)): (b[1] as Array).append(ex)
	b[2][tag] = int(b[2].get(tag, 0)) + 1

func _tick() -> void:
	if not on: return
	_n += 1
	if _n % every != 0: return
	if tag_fn.is_valid(): tag = str(tag_fn.call())
	sample()

static func _main():
	var ml = Engine.get_main_loop()
	return ml.root.get_node_or_null("Main") if ml is SceneTree else null

func _r(r: Rect2) -> String: return "(%d,%d %dx%d)" % [int(r.position.x), int(r.position.y), int(r.size.x), int(r.size.y)]

# 今格可見嘅世界字（畫面座標）：[[Rect2, 字, kind]]
func world_texts() -> Array:
	var o = []
	var m = _main()
	if m == null: return o
	var vil = m.get("village")
	var vil_on = vil != null and vil.is_visible_in_tree()
	if not vil_on: return o
	for k in ["float", "zone", "camp"]:
		for e in TA.log.get(k, []): o.append([e[0], str(e[1]), k])
	var lb = TA.village_labels()   # 名牌：用當前鏡頭即時計（同遊戲避位用嘅一樣）
	var ls = TA.village_labels_screen()
	for i in mini(lb.size(), ls.size()):
		if (ls[i] as Rect2).size.y < 8.0: continue   # 縮到好細嘅名牌：睇唔清，唔當字
		o.append([ls[i], str(lb[i][1]), "label"])
	return o

func sample() -> void:
	var m = _main()
	if m == null: return
	frames += 1
	var scr = Rect2(Vector2.ZERO, m.get_viewport_rect().size)
	var ws = world_texts()
	var hud = TA.hud()
	var tu = m.get_node_or_null("OnboardTut")
	var tip_on = tu != null and tu.visible and bool(tu.get("shown"))
	var modal = _modal(m)
	var dyn = []; var lab = []
	for e in ws:
		if e[2] == "label": lab.append(e)
		else: dyn.append(e)
	var sc0 = m.get("mv_view")   # 市集（合一地圖頂段）：用市集自己嘅版面總檢＋同村子世界字互相唔疊
	var mk = []
	if modal == null and sc0 != null and is_instance_valid(sc0) and sc0.is_visible_in_tree() and "mk_log" in sc0 and TA.mk_hud_on():
		sc0.mk_log = true
		for it in sc0.mk_txt_log:
			if str(it[0]).strip_edges() != "" and scr.intersects(it[1]): mk.append([it[1], str(it[0]), "mk"])
		var cur = {}
		for x in MKLC.bad(sc0):   # 市集世界字係「上一格頂部牌位」避讓：頂部牌啱啱出／搬嗰 1 格會遲一格。連續兩次抽樣都仲疊先算（≥4 格＝睇得到）
			var kx = str(x).get_slice("[", 0); cur[kx] = true
			if _mk_prev.has(kx): _add("M 市集版面（mk_layout_chk）", str(x))
			else: mk_blip += 1
		_mk_prev = cur
		var cur2 = {}
		for a in mk:   # 市集世界字同地圖字互相用上一格位避讓：同 M 一樣，連續兩次抽樣都疊先算
			for b in dyn + lab:
				if (a[0] as Rect2).intersection(b[0]).get_area() > 4.0:
					var kk = "%s|%s" % [a[1], b[1]]; cur2[kk] = true
					if _mkb_prev.has(kk): _add("B 浮字／區域字互疊", "市集「%s」×%s「%s」" % [a[1], b[2], b[1]])
					else: mk_blip += 1
		_mkb_prev = cur2
	if modal == null:   # 彈出卡蓋住世界：世界字唔計
		for i in dyn.size():
			var a = dyn[i]; var ra: Rect2 = a[0]
			if not scr.encloses(ra): _add("A 字出畫面／切邊", "%s「%s」%s" % [a[2], a[1], _r(ra)])
			for j in range(i + 1, dyn.size()):
				var b = dyn[j]
				if ra.intersects(b[0]) and ra.intersection(b[0]).get_area() > 4.0: _add("B 浮字／區域字互疊", "「%s」×「%s」" % [a[1], b[1]])
			for b in lab:
				if ra.intersects(b[0]) and ra.intersection(b[0]).get_area() > 4.0: _add("C 字疊名牌／木牌", "%s「%s」×名牌「%s」" % [a[2], a[1], b[1]])
			for h in hud:
				if ra.intersects(h) and ra.intersection(h).get_area() > 4.0:
					if _hud_prev.has(_r(h)): _add("D 字疊 HUD／提示框", "%s「%s」%s × HUD%s" % [a[2], a[1], _r(ra), _r(h)])
					else: hud_blip += 1   # HUD（橫幅、說明框）啱啱先出／搬：字下一格先讓得到（再下次抽樣仲疊先算錯）
		for i in lab.size():
			for j in range(i + 1, lab.size()):
				if (lab[i][0] as Rect2).intersection(lab[j][0]).get_area() > 4.0: _add("E 名牌互疊", "「%s」×「%s」" % [lab[i][1], lab[j][1]])
			if tip_on and (lab[i][0] as Rect2).intersection(tu.tip_rect).get_area() > 4.0 and scr.encloses(lab[i][0]):
				_add("F 說明框遮名牌", "「%s」" % lab[i][1])
	else:
		_card(modal, scr)
	_hud_prev = {}
	for h in hud: _hud_prev[_r(h)] = true
	var sc = scene + ("_card" if modal != null else "")
	var n = dyn.size() + lab.size() + mk.size() + (20 if modal != null else 0)
	if not crowd.has(sc) or n > int(crowd[sc][0]): crowd[sc] = [n, m.get_viewport().get_texture().get_image(), tag]

func _modal(m):
	var sh = m.get("sheet")
	if sh != null and is_instance_valid(sh) and sh.is_visible_in_tree(): return sh
	return null

func _leaves(n: Node, out: Array) -> void:
	for c in n.get_children():
		if not (c is Control) or not c.is_visible_in_tree(): continue
		if c is Label and str(c.text).strip_edges() != "": out.append(c)
		elif c is RichTextLabel and str(c.get_parsed_text()).strip_edges() != "": out.append(c)
		elif c is Button and str(c.text).strip_edges() != "": out.append(c)
		_leaves(c, out)

func _clip_of(c: Control) -> Rect2:   # 捲動框入面：睇得到嘅範圍
	var p = c.get_parent()
	while p != null:
		if p is ScrollContainer: return (p as Control).get_global_rect()
		p = p.get_parent()
	return Rect2(-1e6, -1e6, 2e6, 2e6)

func _card(sh: Control, scr: Rect2) -> void:
	var sr = sh.get_global_rect()
	if not scr.grow(1).encloses(sr): _add("G 彈出卡出畫面", _r(sr))
	var L = []
	_leaves(sh, L)
	var vis = []
	for c in L:
		var r: Rect2 = c.get_global_rect()
		if c is Label and c.autowrap_mode == TextServer.AUTOWRAP_OFF and c.clip_text == false:
			var f = c.get_theme_font("font"); var fs = c.get_theme_font_size("font_size")
			var lw = 0.0
			for ln in str(c.text).split("\n"): lw = maxf(lw, f.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
			if lw > r.size.x + 2.0: _add("G 卡內字出框", "「%s」字闊%d>框%d" % [str(c.text).left(16), int(lw), int(r.size.x)])
		var cl = _clip_of(c)
		if not cl.grow(1).encloses(r): continue   # 捲動中切開：正常
		if not sr.grow(1).encloses(r): _add("G 卡內字出卡", "「%s」%s" % [_txt(c).left(16), _r(r)])
		vis.append([r, _txt(c), c])
	for i in vis.size():
		for j in range(i + 1, vis.size()):
			var a = vis[i]; var b = vis[j]
			if (a[2] as Node).is_ancestor_of(b[2]) or (b[2] as Node).is_ancestor_of(a[2]): continue
			if (a[0] as Rect2).intersection(b[0]).get_area() > 6.0: _add("G 卡內字互疊", "「%s」×「%s」" % [str(a[1]).left(14), str(b[1]).left(14)])

func _txt(c) -> String:
	if c is RichTextLabel: return str(c.get_parsed_text())
	return str(c.text)

func report(chk: Callable, pfx := "") -> void:
	print("[p60audit] %s 抽樣 %d 格" % [pfx, frames])
	for rule in ["A 字出畫面／切邊", "B 浮字／區域字互疊", "C 字疊名牌／木牌", "D 字疊 HUD／提示框", "E 名牌互疊", "F 說明框遮名牌", "G 彈出卡出畫面", "G 卡內字出框", "G 卡內字出卡", "G 卡內字互疊", "M 市集版面（mk_layout_chk）"]:
		var b = bad.get(rule, [0, [], {}])
		chk.call("%s版面 %s（抽樣 %d 格）" % [pfx, rule, frames], int(b[0]) == 0, "%d 次 %s 步驟:%s" % [int(b[0]), str(b[1]), str(b[2]).left(300)])
	chk.call("%s版面：有抽樣到" % pfx, frames > 0, frames)
	if hud_blip > 0: print("[p60audit] %s HUD 啱啱出／搬嗰格未讓：%d 次（下一格已讓開）" % [pfx, hud_blip])
	if mk_blip > 0: print("[p60audit] %s 市集頂部牌變位嗰格遲一格：%d 次（下一格已避開）" % [pfx, mk_blip])

func save_crowd(dir: String, pfx: String) -> Array:
	DirAccess.make_dir_recursive_absolute(dir)
	var out = []
	for sc in crowd:
		var im = crowd[sc][1]
		if im == null: continue
		var fn = dir + "%s_crowd_%s.jpg" % [pfx, sc]
		(im as Image).save_jpg(fn, 0.86); out.append(fn)
		print("[p60audit] crowd %s n=%d step=%s → %s" % [sc, int(crowd[sc][0]), str(crowd[sc][2]), fn])
	return out
