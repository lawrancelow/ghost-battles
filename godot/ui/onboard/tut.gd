# [onboard] 第一章新手教程：手指＋挖洞遮罩（只亮目標）＋說明（最多 2 行，永遠唔遮住講緊嗰樣嘢）
# 規矩（老闆 11-27）：每步要玩家真係做（唔自動完成）；每步可以「跳過此步」（只係收起提示，任務照做）；冇「一鍵跳過全部」。
# 冇 class_name（熱更新）：main.gd 用 load("res://ui/onboard/tut.gd").attach(self)。
# 讓位：劇情播緊、任何彈窗／面板開咗（main.sheet、G 組彈窗佇列、其他全屏層）→ 收起，唔搶畫面。
extends Control

const OB = preload("res://game/onboard/ob.gd")
const ZD = preload("res://game/zone/zone_data.gd")
const MASK := Color(0.03, 0.02, 0.04, 0.58)
const GOLD := Color("#ffd84a")
const PAD := 10.0

var main = null
var hole := Rect2()       # 螢幕座標（目標）
var tip_rect := Rect2()   # 說明框（測試用）
var key := ""             # 當前步（任務 key）
var shown := false
var t := 0.0
var tip: PanelContainer
var tip_lbl: Label
var skip_btn: Button
var _panned := ""
static var LOG: Array = []   # 測試：[["step", key], ["skip", key]]

static func attach(m) -> Control:
	var o = m.get_node_or_null("OnboardTut")
	if o != null: return o
	o = load("res://ui/onboard/tut.gd").new()
	o.name = "OnboardTut"; o.main = m
	o.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	o.mouse_filter = Control.MOUSE_FILTER_STOP
	o.z_index = 50
	m.add_child(o)
	o._build()
	return o

func _build() -> void:
	tip = PanelContainer.new()
	var s = StyleBoxFlat.new(); s.bg_color = Color("#f4ead2"); s.border_color = Color("#8a5a2a"); s.set_border_width_all(2); s.set_corner_radius_all(8)
	s.content_margin_left = 12; s.content_margin_right = 10; s.content_margin_top = 8; s.content_margin_bottom = 8
	s.shadow_color = Color(0, 0, 0, 0.45); s.shadow_size = 6
	tip.add_theme_stylebox_override("panel", s)
	tip.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(tip)
	# [p59] 字大啲（16）；「跳過此步」放落第二行右邊，說明可以用晒成個闊度（唔會逼到出界）
	var vb = VBoxContainer.new(); vb.add_theme_constant_override("separation", 4); tip.add_child(vb)
	var hb = vb
	tip_lbl = Label.new(); tip_lbl.add_theme_font_size_override("font_size", 16); tip_lbl.add_theme_color_override("font_color", Color("#2b1d12"))
	tip_lbl.autowrap_mode = TextServer.AUTOWRAP_OFF; tip_lbl.max_lines_visible = 2; tip_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tip_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	tip_lbl.add_theme_font_override("font", UIKit.font("sans", 700))
	hb.add_child(tip_lbl)
	skip_btn = Button.new(); skip_btn.text = OB.T("跳過此步", "跳過此步"); skip_btn.focus_mode = Control.FOCUS_NONE
	skip_btn.add_theme_font_size_override("font_size", 14); skip_btn.size_flags_horizontal = Control.SIZE_SHRINK_END
	skip_btn.pressed.connect(_skip)
	hb.add_child(skip_btn)
	visible = false

func _skip() -> void:
	LOG.append(["skip", key])
	OB.tut_skip(); shown = false; visible = false

# 呢度唔擋：洞入面嘅撳擊穿過去（真動作）；洞外面擋住（只准做呢一步）
func _has_point(p: Vector2) -> bool:
	if not visible: return false
	if tip.visible and tip.get_global_rect().has_point(p + global_position): return false
	return not hole.grow(4).has_point(p)

func _gui_input(e) -> void:
	if e is InputEventMouseButton or e is InputEventScreenTouch: accept_event()

var why := ""   # 測試：點解冇顯示
func _busy() -> bool:
	why = _busy_why()
	return why != ""
func _busy_why() -> String:
	if main == null: return "main"
	var St = J.G.get("Story")
	if St != null and J.t(J.mc(St, "busy", [])): return "story"
	if J.t(J.mc(J.G.get("UI"), "modalOpen", [])): return "modal"
	if main.get("sheet") != null and main.sheet.visible: return "sheet"
	if str(main.get("tab")) != "village": return "tab"
	var pq = main.get_node_or_null("PopupQ")   # [uxui] G 組彈窗佇列（有就讓位）
	if pq != null and pq.has_method("busy") and pq.busy(): return "popupq"
	for c in main.get_children():   # 其他全屏層（揀鬼、建築卡、出擊清單…）
		if c == self or not (c is Control) or not c.visible: continue
		if c.has_meta("modal") or c.name in ["Picker", "Card", "BldCard", "SortieList", "NameCard", "Settings"]: return "layer:" + str(c.name)
	var em = main.get("mv_embed")
	if em != null and em.get("sc") != null:
		var sc = em.sc
		if sc.get("card") != null and is_instance_valid(sc.card) and sc.card.visible: return "mvcard"
		if sc.get("sheet") != null and is_instance_valid(sc.sheet) and sc.sheet.visible: return "mvsheet"
		if sc.get("picker") != null and is_instance_valid(sc.picker) and sc.picker.visible: return "mvpicker"
	return ""

func _cur_q(): return OB.cur_q()   # [p59] 同任務條同一個任務（荒村虛擬任務排頭）

# 目標（螢幕座標）
func target_rect() -> Rect2:
	var q = _cur_q()
	if q == null or main == null: return Rect2()
	var vil = main.get("village")
	var go = str(q.get("go", "")); var tt = str(q.get("t", ""))
	if tt == "stage":
		var ctl = main.get_node_or_null("CtlSortie")
		if ctl == null:
			for c in main.find_children("CtlSortie", "Button", true, false): ctl = c; break
		if ctl != null and ctl.is_visible_in_tree(): return ctl.get_global_rect().grow(6)
		var tg = ZD.stage_target()
		if tg.has("pos") and vil != null and vil.has_method("zone_w2s"): return _wr(vil, tg.pos, Vector2(150, 120))
		return Rect2()
	if go == "market" and vil != null and vil.has_method("zone_w2s"):
		var em = main.get("mv_embed"); var sim = em.sc.sim if em != null and em.get("sc") != null else null
		if tt == "guard":   # 圍欄外最近嗰隻孤魂；未出就照野外門
			if sim != null:
				for f in sim.foes:
					if f.get("ob") and f.st != "die": return _mr(em.sc, f.pos + Vector2(0, -28), Vector2(110, 110))
			return _wr(vil, ZD.front_anchor(), Vector2(220, 160))
		if sim != null and sim.st().st.has("st_shoubao"): return _mr(em.sc, sim.st_pos("st_shoubao") + Vector2(0, -20), Vector2(150, 140))   # 嘆氣蒸籠
		return _wr(vil, ZD.zrect("market").get_center(), Vector2(260, 220))
	var V = J.G.get("Village")
	if V == null or vil == null or not vil.has_method("zone_w2s"): return Rect2()
	var rt = load("res://game/rebuild/rb.gd").target(q)   # [p59] 荒村：雜物堆細框、廢墟大框、槐樹中框（同箭頭／前往同一點）
	if not rt.is_empty():
		var rp: Vector2 = rt.p
		match str(rt.kind):
			"pile": return _wr(vil, rp + Vector2(0, -14), Vector2(80, 70))
			"tree": return _wr(vil, rp + Vector2(0, -30), Vector2(110, 120))
			_: return _wr(vil, rp + Vector2(0, -40), Vector2(150, 140))
	var p = J.mc(V, "questTarget", [])
	if not (p is Array): return Rect2()
	var big = go in ["plank", "bun", "wood", "rice", "house", "store", "home", "altar"]
	return _wr(vil, Vector2(J.num(p[0]), J.num(p[1]) - (40.0 if big else 20.0)), Vector2(150, 140) if big else Vector2(110, 110))

# 大排檔（移動村場景）座標 → 螢幕
func _mr(sc, wp: Vector2, wsz: Vector2) -> Rect2:
	var c = sc.w2s(wp) + sc.get_global_rect().position
	var z = float(sc.zt.z) if sc.get("zone") and sc.get("zt") != null else 1.0
	var sz = (wsz * maxf(0.4, z)).clamp(Vector2(88, 88), size * 0.7)
	return Rect2(c - sz / 2, sz)
func _wr(vil, wp: Vector2, wsz: Vector2) -> Rect2:
	var c = vil.zone_w2s(wp) + vil.global_position
	var z = maxf(0.4, float(vil.get("sc")) if vil.get("sc") != null else 1.0)
	var sz = (wsz * z).clamp(Vector2(88, 88), size * 0.7)
	return Rect2(c - sz / 2, sz)

func _process(dt: float) -> void:
	t += dt
	if _nudge_t > 0.0: _nudge_t = maxf(0.0, _nudge_t - dt)
	var on = OB.tut_on() and not _busy()
	if not OB.tut_on(): why = "off"
	if not on:
		if visible: visible = false
		return
	var q = _cur_q()
	var k = OB._key(q)
	if k != key:
		key = k; LOG.append(["step", key])
		_panned = ""
	if _panned != key and main.has_method("_quest_go"):   # 第一次：鏡頭帶去目標
		_panned = key; main._quest_go()
		return
	hole = target_rect()
	_guard_pan(q)
	_target_pan()
	var go_tip = false
	if hole.size == Vector2.ZERO or not Rect2(Vector2.ZERO, size).intersects(hole):
		# 目標唔喺畫面（例如大排檔喺另一邊）：改為指住主線條「前往」，唔好黑晒都冇提示
		var qg = main.get("quest_go")
		if qg != null and is_instance_valid(qg) and qg.is_visible_in_tree():
			hole = qg.get_global_rect().grow(6); go_tip = true
		else:
			why = "nohole %s" % str(hole); visible = false; return
	hole = hole.intersection(Rect2(Vector2.ZERO, size))
	tip_lbl.text = OB.T("撳「前往」，帶你去做呢一步", "點「前往」，帶你去做這一步") if go_tip else OB.tip_of(q)
	_place_tip()
	visible = true; shown = true
	_toast_avoid()
	queue_redraw()

# [p59] 目標換咗（例如下一堆雜物、缺料改去斬樹）而又唔喺畫面：鏡頭帶過去（每 1.5 秒最多一次）
var _tpan_t := 0.0
var _tpan_sig := ""
func _target_pan() -> void:
	_tpan_t -= get_process_delta_time()
	if hole.size == Vector2.ZERO or _tpan_t > 0.0: return
	var q = _cur_q()
	if q == null or str(q.get("go", "")) in ["market", "roster", "gate"] or str(q.get("t", "")) in ["stage", "guard", "sell"]: return   # 呢啲有自己嘅鏡頭／前往
	var scr = Rect2(Vector2.ZERO, size).grow(-24)
	scr.position.y += float(main.TOP_H) + 40.0; scr.size.y -= float(main.TOP_H) + 40.0 + float(main.NAV_H)
	if scr.encloses(hole): _tpan_sig = ""; return
	var sig = key + "|" + str(Vector2i(hole.get_center() / 40.0))
	if sig == _tpan_sig: return
	_tpan_sig = sig; _tpan_t = 1.5
	if main.has_method("_quest_go"): main._quest_go(); hole = target_rect()
# [qa54] 守夜：孤魂喺畫面外 → 鏡頭自動移過去（每 1.2 秒最多一次），手指先出到
var _pan_t := 0.0
func _guard_pan(q) -> void:
	_pan_t -= get_process_delta_time()
	if q == null or str(q.get("t", "")) != "guard" or _pan_t > 0.0: return
	var scr = Rect2(Vector2.ZERO, size).grow(-30)
	if hole.size != Vector2.ZERO and scr.encloses(hole): return
	var em = main.get("mv_embed"); var sim = em.sc.sim if em != null and em.get("sc") != null else null
	if sim == null: return
	for f in sim.foes:
		if f.get("ob") and f.st != "die":
			if main.has_method("_cam_to"): main._cam_to(f.pos)
			_pan_t = 1.2
			hole = target_rect()
			return

# [qa54] 教程進行中：提示（toast）唔准疊住教程目標——每格揀「底（原位）」或「頂（說明框下面）」入面唔撞洞嗰個
var _toast_moved := false
func _toast_avoid() -> void:
	var ts = main.get("toasts")
	if ts == null or not is_instance_valid(ts): return
	if not visible or hole.size == Vector2.ZERO:
		if _toast_moved: _toast_avoid_reset()
		return
	var w = size.x - 24.0
	var hgt = maxf(10.0, ts.get_combined_minimum_size().y)
	var bot = size.y - 86.0
	for nm in ["CtlSortie", "CtlAct"]:   # [p59] 同 main.toast_avoid 一樣：唔壓出擊／行動掣
		var bn = main.find_child(nm, true, false)
		if bn is Control and bn.is_visible_in_tree():
			var br = bn.get_global_rect()
			if br.size.y > 0 and br.end.y > size.y * 0.5: bot = minf(bot, br.position.y - 8.0)
	var yb = bot - hgt
	var yt = maxf(float(main.TOP_H) + 52.0, tip_rect.end.y + 8.0) if tip_rect.position.y < size.y * 0.5 else float(main.TOP_H) + 52.0
	var rb = Rect2(12, yb, w, hgt); var rt = Rect2(12, yt, w, hgt)
	var hz = hole.grow(4)
	var y = yb
	if rb.intersects(hz):
		y = yt
		if rt.intersects(hz):   # 兩邊都撞：放喺洞下面或者上面嗰條空位
			y = hole.end.y + 8.0 if hole.end.y + 8.0 + hgt <= size.y - 86.0 else maxf(float(main.TOP_H) + 4.0, hole.position.y - hgt - 8.0)
	_toast_moved = true
	ts.anchor_top = 0; ts.anchor_bottom = 0
	ts.offset_top = y; ts.offset_bottom = y + hgt
	ts.grow_vertical = Control.GROW_DIRECTION_END; ts.alignment = BoxContainer.ALIGNMENT_BEGIN
func _notification(what: int) -> void:
	if what == NOTIFICATION_VISIBILITY_CHANGED and not visible and _toast_moved:
		_toast_avoid_reset()
func _toast_avoid_reset() -> void:
	var ts = main.get("toasts") if main != null else null
	_toast_moved = false
	if ts == null or not is_instance_valid(ts): return
	ts.anchor_top = 1; ts.anchor_bottom = 1; ts.offset_top = 0.0; ts.offset_bottom = -86.0   # 還原 main.gd 原本嘅位
	ts.grow_vertical = Control.GROW_DIRECTION_BEGIN; ts.alignment = BoxContainer.ALIGNMENT_END

# 說明框：揀洞嘅對面嗰邊（上／下），一定唔疊住個洞
func _place_tip() -> void:
	tip.reset_size()
	var ts = tip.get_combined_minimum_size()
	var w = minf(size.x - 24, maxf(ts.x, 260.0)); var h = ts.y
	var top_y = float(main.TOP_H) + 52.0
	var qbar = main.get("quest_bar")   # [p59] 任務條有缺料紅字會變高：說明框放喺佢實際底邊下面
	if qbar != null and is_instance_valid(qbar) and qbar.is_visible_in_tree(): top_y = maxf(top_y, qbar.get_global_rect().end.y + 6.0)
	var bot_y = size.y - float(main.NAV_H) - h - 10.0
	var above = Rect2(12, maxf(top_y, hole.position.y - h - 70), w, h)   # 洞上面（手指喺洞頂，要讓多啲位）
	var below = Rect2(12, minf(bot_y, hole.end.y + 16), w, h)
	# 先試頂（主線條下面）：底部係提示訊息（toast）出嘅位，放底會俾佢蓋住
	var cand = [Rect2(12, top_y, w, h), below, above, Rect2(12, bot_y, w, h)]
	cand.append(Rect2(12, float(main.TOP_H) + 4, w, h))   # 最後：疊喺主線條（唔係講緊嘅嘢）
	var pick = cand[cand.size() - 1]
	var avoid = _flash_rects()   # [p59] 橫幅（「X 重新開張！」）／好評泡出緊：說明框唔好疊住佢哋
	var cl = func(r: Rect2) -> bool:
		for a in avoid: if r.intersects(a): return false
		return true
	# [p60] 說明框唔遮村子名牌／木牌／區域字：先搵唔遮字嘅位（由頂向下每 24px 試），上一格個位仲得就唔郁（唔會跟鏡頭跳）
	var TXA = load("res://ui/text_avoid.gd")
	var words: Array = TXA.village_labels_screen() + TXA.rects("zone")
	var clw = func(r: Rect2) -> bool:
		for a in words:
			var ar: Rect2 = a
			if Rect2(Vector2.ZERO, size).encloses(ar) and r.intersects(ar.grow(2)): return false
		return true
	var ok_r = func(r: Rect2) -> bool: return not r.intersects(hole.grow(6)) and r.position.y >= top_y - 0.5 and r.end.y <= bot_y + h + 0.5 and cl.call(r) and clw.call(r)
	var found = false
	if _last_tip.has_area() and absf(_last_tip.size.x - w) < 1.0 and absf(_last_tip.size.y - h) < 1.0 and ok_r.call(_last_tip): pick = _last_tip; found = true
	if not found:
		var yy = top_y
		while yy <= bot_y + 0.5 and not found:
			for xx in [clampf(hole.get_center().x - w / 2, 12, size.x - w - 12), 12.0, size.x - w - 12]:
				var r = Rect2(xx, yy, w, h)
				if ok_r.call(r): pick = r; found = true; break
			yy += 24.0
	if found:
		tip.position = pick.position; tip.size = Vector2(w, h); _last_tip = pick
		tip_rect = Rect2(tip.position, tip.size.max(tip.get_combined_minimum_size()))
		if _nudge_t > 0.0: tip.position.x = clampf(pick.position.x + sin(_nudge_t * 50.0) * 6.0 * (_nudge_t / 0.5), 4, size.x - w - 4)
		return
	for r in cand:
		if not r.intersects(hole.grow(6)) and r.position.y >= 0 and r.end.y <= size.y and cl.call(r): pick = r; found = true; break
	if not found:
		for r in cand:
			if not r.intersects(hole.grow(6)) and r.position.y >= 0 and r.end.y <= size.y: pick = r; break
	pick.position.x = clampf(hole.get_center().x - w / 2, 12, size.x - w - 12)
	if pick.intersects(hole.grow(6)):
		pick.position.x = 12 if hole.get_center().x > size.x / 2 else size.x - w - 12
	if _nudge_t > 0.0:
		var nx = sin(_nudge_t * 50.0) * 6.0 * (_nudge_t / 0.5)
		pick.position.x = clampf(pick.position.x + nx, 4, size.x - w - 4)
	tip.position = pick.position; tip.size = Vector2(w, h); _last_tip = Rect2()
	tip_rect = Rect2(tip.position, tip.size.max(tip.get_combined_minimum_size()))

# [p60] 撳錯位：唔喺世界另外飄字，提示框左右震兩下＋金邊閃（同一時間只有一個主要指示）
var _nudge_t := 0.0
var _last_tip := Rect2()
static var nudges := 0   # 測試
func nudge() -> void:
	_nudge_t = 0.5; nudges += 1
	J.mc(J.G.get("Sound"), "play", ["click"])

func _flash_rects() -> Array:
	var out = []
	if main == null: return out
	for nm in ["banner", "praise_box"]:
		var n = main.get(nm)
		if n != null and is_instance_valid(n) and n is Control and n.is_visible_in_tree() and n.modulate.a > 0.05:
			out.append(n.get_global_rect().grow(4))
	return out

func _draw() -> void:
	if not visible: return
	var r = hole
	var W = size.x; var H = size.y
	draw_rect(Rect2(0, 0, W, r.position.y), MASK)
	draw_rect(Rect2(0, r.end.y, W, H - r.end.y), MASK)
	draw_rect(Rect2(0, r.position.y, r.position.x, r.size.y), MASK)
	draw_rect(Rect2(r.end.x, r.position.y, W - r.end.x, r.size.y), MASK)
	var pulse = 0.55 + 0.45 * sin(t * 5.0)
	draw_rect(r, Color(GOLD, 0.55 + 0.4 * pulse), false, 3.0)
	# 手指：由右下指入洞中心（郁吓郁吓）
	var c = r.get_center() + Vector2(10, 10)
	var off = Vector2(1, 1).normalized() * (14.0 + 8.0 * sin(t * 6.0))
	_finger(c + off)
	if _nudge_t > 0.0: draw_rect(tip_rect.grow(3), Color(GOLD, 0.5 + 0.5 * sin(_nudge_t * 30.0)), false, 3.0)

func _finger(p: Vector2) -> void:
	var sk = Color("#fbe3c4"); var ln = Color("#5a3418")
	var pts = PackedVector2Array([p, p + Vector2(10, 6), p + Vector2(30, 26), p + Vector2(44, 22), p + Vector2(54, 34), p + Vector2(46, 58), p + Vector2(22, 62), p + Vector2(12, 44), p + Vector2(4, 12)])
	draw_colored_polygon(pts, sk)
	pts.append(p)
	draw_polyline(pts, ln, 2.0, true)
	draw_circle(p + Vector2(2, 3), 5.0, Color(GOLD, 0.8))
