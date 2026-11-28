extends RefCounted
# [p60] 畫面文字統一避位：村子／市集／野外世界飄字、建築名牌、廢墟木牌、區域考核字，
#   同提示框、任務條、頂欄、底欄、出擊掣、橫幅、提示訊息（toast）互不重疊、唔出畫面邊。
#   放唔落：換位（上下左右試）；試晒都唔得：今格唔畫（延後），唔准縮細字。
#   全部用畫面座標比較（世界座標用 CanvasItem.get_global_transform_with_canvas() 轉）。

const PAD := 2.0
static var log: Dictionary = {}    # 測試：kind -> [[Rect2 畫面, 文字]]（今格畫咗嘅）
static var held: Dictionary = {}   # 測試：kind -> 今格因為冇位延後咗幾多個
static var _hf := -1
static var _hc: Array = []

static func reset(kind: String) -> void:
	log[kind] = []; held[kind] = 0
static func rec(kind: String, r: Rect2, s: String) -> void:
	if not log.has(kind): log[kind] = []
	(log[kind] as Array).append([r, s])
static func hold(kind: String) -> void: held[kind] = int(held.get(kind, 0)) + 1
static func rects(kind: String) -> Array:
	var o = []
	for e in log.get(kind, []): o.append(e[0])
	return o

static func _main():
	var ml = Engine.get_main_loop()
	return ml.root.get_node_or_null("Main") if ml is SceneTree else null

static func _vis(n) -> bool:   # 淡入緊（透明度 0 起）都當佔位：唔好等佢出咗先發現疊住
	return n != null and is_instance_valid(n) and n is Control and n.is_visible_in_tree()

# 畫面上嘅 HUD／提示佔位（每格算一次）
static var _btns: Array = []
static func hud() -> Array:   # 每次即時計（唔好快取：教程說明框同一格入面會搬位）
	var f = Engine.get_process_frames()
	_hc = []
	var m = _main()
	if m == null: return _hc
	var vs: Vector2 = m.get_viewport_rect().size
	_hc.append(Rect2(0, 0, vs.x, float(m.TOP_H)))   # 頂欄（等級、資源）
	_hc.append(Rect2(0, vs.y - float(m.NAV_H), vs.x, float(m.NAV_H)))   # 底欄
	for nm in ["quest_bar", "banner", "praise_box"]:
		var n = m.get(nm)
		if _vis(n): _hc.append((n as Control).get_global_rect())
	var tb = m.get("toasts")
	if _vis(tb):
		for ch in tb.get_children():
			if _vis(ch): _hc.append((ch as Control).get_global_rect())
	var tu = m.get_node_or_null("OnboardTut")
	if tu != null and tu.visible and bool(tu.get("shown")):
		var tr: Rect2 = tu.get("tip_rect")
		if tr.has_area(): _hc.append(Rect2(tr.position, tr.size + Vector2(0, 26)))   # 說明框換步可能變兩行（高一行）：預留
	if f - _hf > 30 or _hf < 0:   # 掣嘅節點每 30 格搵一次
		_hf = f; _btns = []
		for nm in ["CtlSortie", "CtlAct"]:
			var b0 = m.find_child(nm, true, false)
			if b0 != null: _btns.append(b0)
	for b in _btns:
		if _vis(b): _hc.append((b as Control).get_global_rect())
	if mk_hud_on():   # 市集頂部牌：真係有畫先計（淡出咗嘅舊位唔計）
		var MKUI = load("res://game/market/mk_fun_ui.gd")
		for q in MKUI.hud_rects: _hc.append(q)
		var MKOU = load("res://game/market/mk_ops_ui.gd")
		if float(MKOU.hud_bot) > 0.0: _hc.append(Rect2(0, 0, vs.x, float(MKOU.hud_bot)))
		for q in load("res://game/zone/zone_view.gd").cov: _hc.append(q)
	return _hc

# 村子名牌／木牌嘅畫面矩形（即時計，跟當前鏡頭）
static func village_labels_screen() -> Array:
	var m = _main()
	var vil = m.get("village") if m != null else null
	if vil == null or not vil.is_visible_in_tree() or vil.get("top_ui") == null: return []
	var xf: Transform2D = (vil.top_ui as CanvasItem).get_global_transform_with_canvas()
	var o = []
	for e in village_labels(): o.append(xf * (e[0] as Rect2))
	return o

static func mk_hud_on() -> bool:
	var m = _main()
	var sc = m.get("mv_view") if m != null else null
	if sc == null or not is_instance_valid(sc) or not sc.is_visible_in_tree(): return false
	if not load("res://game/market/mk_data.gd").active(): return false
	return not bool(sc.get("embed")) or float(sc.get("hud_k")) > 0.01

# 市集世界字（上一格）畫面位：地圖字讓佢
static func mk_words() -> Array:
	var m = _main()
	var sc = m.get("mv_view") if m != null else null
	if sc == null or not is_instance_valid(sc) or not sc.is_visible_in_tree(): return []
	var o = []
	for q in sc.get("_mk_tw") if sc.get("_mk_tw") is Array else []: o.append((q as Rect2).grow(6.0))
	return o

# 睇得清嘅村子名牌（畫面高 ≥ 8px；縮到好細嘅名牌唔算字）
static func village_labels_readable() -> Array:
	var o = []
	for r in village_labels_screen():
		if (r as Rect2).size.y >= 8.0: o.append(r)
	return o

static func screen() -> Rect2:
	var m = _main()
	if m == null: return Rect2(0, 0, 1e6, 1e6)
	return Rect2(Vector2.ZERO, m.get_viewport_rect().size)

static func free_at(sr: Rect2, obst: Array, bounds: Rect2) -> bool:
	if not bounds.encloses(sr): return false
	for q in obst:
		if sr.intersects((q as Rect2).grow(PAD)): return false
	return true

# 試位：回 Vector2（畫面位移）；冇位回 null
static func fit(sr: Rect2, obst: Array, bounds: Rect2, moves: Array):
	for mv in moves:
		if free_at(Rect2(sr.position + mv, sr.size), obst, bounds): return mv
	return null

static func moves_float(w: float, h: float) -> Array:   # 飄字：先原位，再上移、左右、落移（細步，唔會飄遠）
	var o = []
	for dy in [0.0, -h * 0.9, -h * 1.8, h * 0.9, -h * 2.7, h * 1.8, -h * 3.6, h * 2.7]:
		for dx in [0.0, -(w * 0.55 + 8.0), w * 0.55 + 8.0, -(w + 16.0), w + 16.0]: o.append(Vector2(dx, dy))
	return o

static func moves_block(h: float, step := 24.0, n := 10) -> Array:   # 區域字塊：上下推
	var o = [Vector2.ZERO]
	for i in range(1, n + 1):
		o.append(Vector2(0, step * i)); o.append(Vector2(0, -step * i))
	return o

# 村子建築名牌／廢墟木牌（世界座標）：同 Art 畫嘅位一樣
static func village_labels() -> Array:   # [[Rect2 世界, 名]]
	var out = []
	var POS = J.G.get("POS"); var S = J.G.get("S"); var B = J.G.get("BUILDINGS"); var ORD = J.G.get("BLD_ORDER")
	if not (POS is Dictionary) or not (S is Dictionary) or not (B is Dictionary) or ORD == null: return out
	var RB = load("res://game/rebuild/rb.gd")
	for id in ORD:
		if not POS.has(id) or B.get(id) == null: continue
		var p = Vector2(float(POS[id][0]), float(POS[id][1]))
		var lv = S.get("bld", {}).get(id, 0)
		var nm = J.str(B[id].name)
		if J.t(lv):
			var r = Art.label_rect(str(id), p.x, p.y, nm)
			if r.has_area(): out.append([r, nm])
		elif Spr.ok(str(id) + "_ruin") and not RB.fixing(str(id)):
			var can = J.t(J.cl(J.G.get("bldUnlocked"), null, [id]))
			var rq = "" if can else str(load("res://native/game.gd").bld_req(id))
			var sr: Rect2 = Art.ruin_sign_rect(str(id), nm, rq, can)
			out.append([Rect2(sr.position + p, sr.size), nm])
	return out
