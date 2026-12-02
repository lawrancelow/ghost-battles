# [ux] 倉庫／材料總覽（冇 class_name；熱更新規矩）
# 入口：頂欄任何一格資源（撳落去）。分一級／二級／三級／四級以上／其他，每樣：庫存、每分鐘進／出、由邊度嚟、去邊度。
# 用法：var v = load("res://game/econ/store_view.gd").new(); v.focus = "buns"; main.add_child(v)
extends CanvasLayer

const SW = preload("res://game/econ/stock_watch.gd")
const M = preload("res://game/outpost/mat.gd")
const PACE = preload("res://game/econ/pace.gd")
const TABS := [["一級", 1], ["二級", 2], ["三級", 3], ["四級以上", 4], ["其他", 0]]
const RES2MID := {"wood": "m_wood", "rice": "m_rice", "planks": "m_plank", "buns": "m_shoubao", "coins": "coins", "troops": "troops", "bao": "m_bao"}
# 唔係生產鏈（RECIPES）入面嘅用途：講清楚啲貨仲會去邊
const EXTRA_USE := {
	"m_wood": ["棺材鋪做棺材板"],
	"m_rice": ["包子鋪包普通包子"],
	"m_plank": ["建築升級", "修理被襲擾的建築"],
	"m_bao": ["鬼怪升級（Lv10 前）", "招魂", "練嚇功", "嘆氣蒸籠蒸壽包"],
	"m_shoubao": ["鬼怪升級（Lv10 起）", "出擊陰兵口糧", "派宵夜", "過勞鬼市集賣錢"],
	"coins": ["建築升級", "鬼怪升級", "招魂", "過勞鬼市集台升級"],
	"troops": ["出擊（每 25 個一隊）", "守村防襲擾"],
}
const EXTRA_SRC := {"coins": ["化寶爐陽間包裹", "賣材料給紙紮輝（全部資源）", "過勞鬼市集賣貨", "打關卡", "開紫箱"], "troops": ["民宅（遊魂自願加入）"], "m_shoubao": ["嘆氣蒸籠", "綠箱"]}

var focus := ""        # 頂欄撳邊格入嚟（res 鍵）
var help_txt := ""     # 嗰格嘅說明
var tab := -1          # 舊版分頁（測試相容；新版全部分段一齊顯示）
var _root: Control
var _body: VBoxContainer
var _tabs := []
var _t := 0.0
var sel := ""          # [p85] 揀中咗嘅資源（下面詳情卡）
var _tiles := {}       # k → {pc, c, r, bar, fill}
var _pins := {}
var _sig := ""
var _alert: RichTextLabel
var _det: PanelContainer
var _det_box: VBoxContainer
var _cols := 4

# [p85] 老闆 12-01 揀「A＋C」：頂部四個大數（冥幣、陰兵、壽包、普通包子）＋紅色快不夠提示＋按生產鏈分四段嘅圖示格；撳一格，下面詳情卡（來源→用途、賣畀輝哥）
const SECS := [["原料", "一級．村長親手採或派鬼採", 1], ["加工料", "二級．工坊做", 2], ["成品", "三級以上．賣去市集／升級用", 3], ["貨幣．兵力", "", 0]]
const PINS := ["coins", "troops", "m_shoubao", "m_bao"]
const INK := Color("#3a2414")
const DIM := Color("#8a6a4a")
const KS = preload("res://ui/kit_skin.gd")

func _ready() -> void:
	load("res://game/onboard/ghost_intro.gd").on_store()   # [p84] Toyol（甘榜第一次開倉庫）
	layer = 100; name = "StoreView"
	_root = Control.new(); _root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); _root.mouse_filter = Control.MOUSE_FILTER_STOP; add_child(_root)
	var dim = ColorRect.new(); dim.color = Color(0.02, 0.01, 0.03, 0.75); dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); _root.add_child(dim)
	dim.gui_input.connect(func(e): if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: close())
	var win = PanelContainer.new(); win.name = "Win"
	win.add_theme_stylebox_override("panel", UIKit.sb(Color("#f1e3bd"), 12, Color("#6b4a2b"), 3, Vector4(12, 10, 12, 12)))
	_root.add_child(win)
	var fit = func():
		var vs = _root.size; var w = minf(vs.x - 16.0, 620.0); var h = vs.y - 120.0
		win.position = Vector2((vs.x - w) * 0.5, 60.0); win.size = Vector2(w, h)
		_cols = clampi(int((w - 24.0) / 92.0), 4, 6)
	_root.resized.connect(fit); fit.call()
	var vb = VBoxContainer.new(); vb.add_theme_constant_override("separation", 6); win.add_child(vb)
	var hb = HBoxContainer.new(); vb.add_child(hb)
	var tl = UIKit.label("全部資源", 24, Color("#3a1d10"), "serif", 900); tl.size_flags_horizontal = Control.SIZE_EXPAND_FILL; hb.add_child(tl)
	var x = UIKit.btn("✕", "gold"); x.name = "Close"; x.custom_minimum_size = Vector2(46, 42); x.pressed.connect(close); hb.add_child(x)
	if help_txt != "":
		var h = RichTextLabel.new(); h.bbcode_enabled = true; h.fit_content = true; h.text = help_txt; h.add_theme_font_size_override("normal_font_size", 14); h.add_theme_font_size_override("bold_font_size", 14)
		h.add_theme_color_override("default_color", INK); vb.add_child(h)
	var pl = PACE.label()
	if pl != "": vb.add_child(_lbl(pl, 13, Color("#2e5d55")))
	# 頂部四個大數
	var pr = HBoxContainer.new(); pr.add_theme_constant_override("separation", 6); vb.add_child(pr)
	for k in PINS:
		var pc = PanelContainer.new(); pc.name = "Pin_" + k; pc.size_flags_horizontal = Control.SIZE_EXPAND_FILL; pc.mouse_filter = Control.MOUSE_FILTER_STOP
		var ds = KS.dark(UIKit.sb(Color("#2e1c12"), 9, Color("#c9a86a"), 1, Vector4(4, 4, 4, 4))) if KS.ok() else null
		pc.add_theme_stylebox_override("panel", ds if ds != null else UIKit.sb(Color("#2e1c12"), 9, Color("#c9a86a"), 1, Vector4(4, 4, 4, 4)))
		var v2 = VBoxContainer.new(); v2.alignment = BoxContainer.ALIGNMENT_CENTER; v2.add_theme_constant_override("separation", 0); v2.mouse_filter = Control.MOUSE_FILTER_IGNORE; pc.add_child(v2)
		var ic = TextureRect.new(); ic.texture = icon_tex(k); ic.custom_minimum_size = Vector2(0, 30); ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; ic.mouse_filter = Control.MOUSE_FILTER_IGNORE; v2.add_child(ic)
		var n = UIKit.label("", 17, Color("#fff3c8"), "sans", 900); n.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; n.mouse_filter = Control.MOUSE_FILTER_IGNORE; v2.add_child(n)
		var c = UIKit.label(nm(k), 11, Color("#e8d8b8")); c.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; c.mouse_filter = Control.MOUSE_FILTER_IGNORE; v2.add_child(c)
		var kk: String = k
		pc.gui_input.connect(func(e): if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: select(kk))
		pr.add_child(pc); _pins[k] = n
	_alert = RichTextLabel.new(); _alert.bbcode_enabled = true; _alert.fit_content = true; _alert.scroll_active = false; _alert.name = "Alert"
	_alert.add_theme_font_size_override("normal_font_size", 13); _alert.add_theme_font_size_override("bold_font_size", 13); _alert.add_theme_color_override("default_color", Color("#ffe9c8"))
	_alert.add_theme_stylebox_override("normal", UIKit.sb(Color("#8a2418"), 8, Color("#ffcf8a"), 1, Vector4(8, 5, 8, 5))); vb.add_child(_alert)
	var sc = ScrollContainer.new(); sc.size_flags_vertical = Control.SIZE_EXPAND_FILL; sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED; vb.add_child(sc)
	_body = VBoxContainer.new(); _body.size_flags_horizontal = Control.SIZE_EXPAND_FILL; _body.add_theme_constant_override("separation", 4); sc.add_child(_body)
	_det = PanelContainer.new(); _det.name = "Detail"
	_det.add_theme_stylebox_override("panel", UIKit.sb(Color(1, 0.965, 0.86, 0.92), 10, Color("#c9a86a"), 1, Vector4(10, 7, 10, 8))); vb.add_child(_det)
	_det_box = VBoxContainer.new(); _det_box.add_theme_constant_override("separation", 2); _det.add_child(_det_box)
	var fk = key_of(focus) if focus != "" else ""
	sel = fk if fk != "" else "m_wood"
	_render()

func close() -> void: queue_free()
func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and e.keycode == KEY_ESCAPE: close(); get_viewport().set_input_as_handled()

func _process(dt: float) -> void:
	_t += dt
	if _t >= 1.0: _t = 0.0; _render()

static func key_of(res_key: String) -> String: return RES2MID.get(res_key, res_key)
static func nm(k: String) -> String:   # [i18n] 外語出譯名（中文原樣）
	if k == "coins": return LocF.s("冥幣")
	if k == "troops": return LocF.s("陰兵")
	return LocF.s(M.name(k))
static func tier_of(k: String) -> int:
	if k in SW.EXTRA: return 0
	return clampi(M.tier(k), 1, 4)
static func sec_of(k: String) -> int:   # [p85] 四段：一級／二級／三級以上／貨幣兵力
	var t = tier_of(k)
	return 0 if t == 0 else mini(t, 3)
func _tab_of(res_key: String) -> int:
	var t = tier_of(key_of(res_key)) if res_key != "" else 1
	for i in TABS.size(): if TABS[i][1] == t: return i
	return 0
const RES_ICON := {"m_wood": "wood", "m_rice": "rice", "m_plank": "planks", "m_shoubao": "buns", "coins": "coins", "troops": "troops"}
static func icon_tex(k: String) -> Texture2D:
	if RES_ICON.has(k):
		var t = load("res://ui/res_icon.gd").tex(RES_ICON[k], true)
		if t != null: return t
	if k == "m_bao" and ResourceLoader.exists("res://assets/ui/icons/mat_bao_128.webp"): return load("res://assets/ui/icons/mat_bao_128.webp")
	return PtGfx.tex(M.icon(k))
static func cap_of(k: String) -> float:
	if k == "troops":
		var F = J.G.get("F"); return J.num(J.mc(F, "troopCap", [])) if F != null else 0.0
	if k in SW.EXTRA: return 0.0
	return M.cap(k)

# 要顯示嘅：有庫存、有進出、或者係核心資源
static func shown(k: String) -> bool:
	if k in ["m_wood", "m_rice", "m_plank", "m_bao", "m_shoubao", "coins", "troops"]: return true
	var r = SW.rate(k)
	return SW.amt(k) >= 0.5 or r[0] > 0.01 or r[1] > 0.01

# 瓶頸：用緊（出 > 進）而且就快用完
static func bottlenecks() -> Array:
	var o = []
	for k in SW.keys():
		var r = SW.rate(k)
		if r[1] > 0.05 and r[1] > r[0] + 0.05 and SW.amt(k) < maxf(10.0, r[1] * 2.0): o.append(k)
	return o

func select(k: String) -> void:
	sel = k; Snd.play("click"); _render()

func _render() -> void:
	if _body == null: return
	var bn = bottlenecks()
	# 頂部四個大數
	for k in _pins: _pins[k].text = M.qty(floor(SW.amt(k)))
	# 快不夠提示
	if bn.size():
		var t = ""
		for k in bn.slice(0, 2):
			var r = SW.rate(k); var left = SW.amt(k) / maxf(0.01, r[1] - r[0])
			t += ("\n" if t != "" else "") + LocF.f("[b][color=#fff3c8]快不夠用：%s[/color][/b]　每分鐘 用 %s／產 %s，約 %s 後用完", [nm(k), M.qty(snappedf(r[1], 0.1)), M.qty(snappedf(r[0], 0.1)), _dur(left * 60.0)])
		t += LocF.s("\n→ 派更多鬼去生產它的地方，或先暫停用它的台。")
		_alert.text = t; _alert.visible = true
	else: _alert.visible = false
	# 分段圖示格：有冇變（顯示嘅資源）先重砌，否則淨係更新數字（唔會跳返頂）
	var ks = []
	for k in SW.keys(): if shown(k): ks.append(k)
	var sig = ",".join(ks) + "|%d" % _cols
	if sig != _sig:
		_sig = sig; _build(ks)
	for k in _tiles: _upd(k, bn.has(k))
	if not _tiles.has(sel) and not (sel in PINS): sel = "m_wood"
	_detail()

func _build(ks: Array) -> void:
	for c in _body.get_children(): c.queue_free()
	_tiles.clear()
	var hid = 0
	for k in SW.keys(): if not shown(k): hid += 1
	for si in SECS.size():
		var s = SECS[si]; var L = ks.filter(func(k): return sec_of(k) == int(s[2]))
		if L.is_empty(): continue
		var hh = HBoxContainer.new(); hh.add_theme_constant_override("separation", 6); _body.add_child(hh)
		hh.add_child(UIKit.label(str(s[0]), 16, Color("#5a2a14"), "serif", 900))
		if str(s[1]) != "":
			var sub = UIKit.label(str(s[1]), 11, DIM); sub.size_flags_vertical = Control.SIZE_SHRINK_CENTER; hh.add_child(sub)
		var g = GridContainer.new(); g.columns = _cols; g.add_theme_constant_override("h_separation", 6); g.add_theme_constant_override("v_separation", 6); _body.add_child(g)
		for k in L: g.add_child(_tile(k))
	if hid > 0: _body.add_child(_lbl(LocF.f("還有 %d 種材料未解鎖（解鎖對應建築／台後會出現）。", [hid]), 12, DIM))

func _tile(k: String) -> Control:
	var pc = PanelContainer.new(); pc.name = "Row_" + k; pc.size_flags_horizontal = Control.SIZE_EXPAND_FILL; pc.mouse_filter = Control.MOUSE_FILTER_STOP
	pc.custom_minimum_size = Vector2(0, 112)
	var v = VBoxContainer.new(); v.add_theme_constant_override("separation", 0); v.mouse_filter = Control.MOUSE_FILTER_IGNORE; pc.add_child(v)
	var ic = TextureRect.new(); ic.texture = icon_tex(k); ic.custom_minimum_size = Vector2(0, 42); ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; ic.mouse_filter = Control.MOUSE_FILTER_IGNORE; v.add_child(ic)
	var n = UIKit.label(nm(k), 12, Color("#5a3a20")); n.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; n.clip_text = true; n.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS; n.mouse_filter = Control.MOUSE_FILTER_IGNORE; v.add_child(n)
	var c = RichTextLabel.new(); c.bbcode_enabled = true; c.fit_content = true; c.scroll_active = false; c.autowrap_mode = TextServer.AUTOWRAP_OFF; c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.add_theme_font_size_override("normal_font_size", 11); c.add_theme_font_size_override("bold_font_size", 15); c.add_theme_color_override("default_color", DIM); v.add_child(c)
	var r = RichTextLabel.new(); r.bbcode_enabled = true; r.fit_content = true; r.scroll_active = false; r.autowrap_mode = TextServer.AUTOWRAP_OFF; r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.add_theme_font_size_override("normal_font_size", 11); v.add_child(r)
	var bar = Panel.new(); bar.custom_minimum_size = Vector2(0, 5); bar.mouse_filter = Control.MOUSE_FILTER_IGNORE; bar.add_theme_stylebox_override("panel", UIKit.sb(Color(0, 0, 0, 0.16), 3)); v.add_child(bar)
	var fill = Panel.new(); fill.mouse_filter = Control.MOUSE_FILTER_IGNORE; bar.add_child(fill)
	var kk: String = k
	pc.gui_input.connect(func(e): if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT: select(kk))
	_tiles[k] = {"pc": pc, "c": c, "r": r, "bar": bar, "fill": fill}
	return pc

func _upd(k: String, hot: bool) -> void:
	var T = _tiles[k]; var a = SW.amt(k); var cap = cap_of(k); var r = SW.rate(k); var net = r[0] - r[1]
	var full = cap > 0 and a >= cap - 0.5
	T.c.text = "[center][b][color=%s]%s[/color][/b]%s[/center]" % ["#b0281c" if full else "#2a160a", M.qty(floor(a)), ("[font_size=10]／%s[/font_size]" % M.qty(cap)) if cap > 0 and cap < 1e8 else ""]
	if r[0] < 0.01 and r[1] < 0.01: T.r.text = "[center][color=#a89878]—[/color][/center]"
	else: T.r.text = LocF.f("[center][color=%s]%s%s／分[/color][/center]", ["#2e7a3a" if net >= 0 else "#b0301f", "+" if net >= 0 else "−", M.qty(snappedf(absf(net), 0.1))])
	var pc: PanelContainer = T.pc; var is_sel = k == sel
	var base = KS.box("card", Vector4(4, 5, 4, 6)) if KS.ok() else null
	if base == null: base = UIKit.sb(Color(1, 0.96, 0.84, 0.5), 8, Color("#b89a52"), 1, Vector4(4, 5, 4, 6))
	pc.add_theme_stylebox_override("panel", base)
	pc.modulate = Color(1, 1, 1)
	var ring = Color("#c0301f") if hot else (Color("#e0a040") if is_sel else Color(0, 0, 0, 0))
	if not pc.has_meta("ring"):
		pc.set_meta("ring", true)
		pc.draw.connect(func():
			var rc = pc.get_meta("ring_c", Color(0, 0, 0, 0))
			if rc.a > 0.0: pc.draw_rect(Rect2(Vector2(1, 1), pc.size - Vector2(2, 2)), rc, false, 2.5))
	pc.set_meta("ring_c", ring); pc.queue_redraw()
	var bw = T.bar.size.x; var p = clampf(a / cap, 0.0, 1.0) if cap > 0 and cap < 1e8 else 0.0
	T.bar.visible = cap > 0 and cap < 1e8
	T.fill.position = Vector2.ZERO; T.fill.size = Vector2(maxf(2.0, bw * p), 5)
	T.fill.add_theme_stylebox_override("panel", UIKit.sb(Color("#c03a2a") if (net < 0 and p < 0.2) or full else Color("#4f9a44"), 3))

func _detail() -> void:
	for c in _det_box.get_children(): c.queue_free()
	var k = sel; var a = SW.amt(k); var cap = cap_of(k); var r = SW.rate(k); var net = r[0] - r[1]
	var top = HBoxContainer.new(); top.add_theme_constant_override("separation", 8); _det_box.add_child(top)
	var ic = TextureRect.new(); ic.texture = icon_tex(k); ic.custom_minimum_size = Vector2(32, 32); ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED; top.add_child(ic)
	var nl = UIKit.label(nm(k), 18, Color("#3a1d10"), "serif", 900); top.add_child(nl)
	var full = cap > 0 and a >= cap - 0.5
	var al = UIKit.label(M.qty(floor(a)) + (("／" + M.qty(cap)) if cap > 0 and cap < 1e8 else ""), 18, Color("#b0281c") if full else Color("#2b1d12"), "sans", 800); top.add_child(al)
	var rt = LocF.f("每分鐘：[color=#2e7d3a]產 +%s[/color]　[color=#b0281c]用 %s[/color]　淨 %s%s", [M.qty(snappedf(r[0], 0.1)), ("−" + M.qty(snappedf(r[1], 0.1))) if r[1] >= 0.05 else "0", "+" if net >= 0 else "−", M.qty(snappedf(absf(net), 0.1))])
	if full: rt += LocF.s("\n[color=#b0281c][b]倉庫滿了：再做也不會增加，請升級倉庫或賣掉[/b][/color]")
	_det_box.add_child(_rich(rt, 13))
	var src = _uniq(SW.sources(k) + EXTRA_SRC.get(k, [])).slice(0, 4)
	var use = _uniq(EXTRA_USE.get(k, []) + SW.uses(k)).slice(0, 5)
	var ch = ""
	if src.size(): ch += LocF.s("[color=#6e5838]來自[/color] ") + LocF.join(src.map(func(x): return LocF.s(x)))
	if use.size(): ch += ("　→　" if ch != "" else "") + LocF.s("[color=#6e5838]用途[/color] ") + LocF.join(use.map(func(x): return LocF.s(x)))
	if ch != "": _det_box.add_child(_rich(ch, 12))
	if sell_price(k) > 0.0 and a >= 1.0 and load("res://game/onboard/prestall_story.gd").hui_met():   # [p74]［p75 見過紙紮輝先有］
		var hb = HBoxContainer.new(); hb.alignment = BoxContainer.ALIGNMENT_END; hb.add_theme_constant_override("separation", 8); _det_box.add_child(hb)
		for n in [10, -1]:
			var q = minf(floor(a), 10.0) if n == 10 else floor(a)
			if n == -1 and q <= 10.0: continue
			var got = q * sell_price(k)
			var yu = load("res://game/joss/joss.gd").yue()
			var b = UIKit.btn(((("賣 %s 畀輝哥" if yu else LocF.tpl("賣 %s 給輝哥")) % M.qty(q)) if n == 10 else LocF.s("全部賣")) + LocF.tpl("（+%s 冥幣）") % M.qty(got), "", true)
			b.name = "Sell%s_%s" % [str(n), k]; b.add_theme_font_size_override("font_size", 13)
			var kk: String = k; var qq: float = q
			b.pressed.connect(func(): sell(kk, qq))
			hb.add_child(b)

static func _dur(sec: float) -> String:
	if sec < 90.0: return LocF.tpl("%d 秒") % int(maxf(1.0, sec))
	if sec < 5400.0: return LocF.tpl("%d 分鐘") % int(round(sec / 60.0))
	return LocF.tpl("%d 小時") % int(round(sec / 3600.0))

# [p74] 紙紮輝收貨：材料換冥幣（平過自己用，但前期唔使等化寶爐）。每份價錢：一級 1、二級 3、三級 6、四級以上 10
# 老闆 11-30：做成「賣小紙俾阿媽嘅無良紙紮鋪老闆」——陽間紙紮鋪喺陰間開咗收貨部，收平賣貴
const SELL_P := {1: 1.0, 2: 3.0, 3: 6.0, 4: 10.0}
# 紙紮輝（輝哥）：陽間紙紮鋪老闆，當年賣小紙俾阿福阿媽（貴價「限量版」），而家喺陰間開收貨部——收平、燒返上去再賣貴
const HUI_LINES := [
	["咁殘都攞嚟賣？算你一個冥幣一份，我當做慈善。", "這麼破也拿來賣？算你一個冥幣一份，我當做慈善。"],
	["小紙用成點呀？當年我賣俾你阿媽係限量版嚟㗎，唔包退。", "小紙用得怎樣？當年我賣給你媽的是限量版，不包退。"],
	["你阿媽成日嚟幫襯，叫佢下次買埋部紙紮冷氣，我有貨。", "你媽常常來光顧，叫她下次順便買台紙紮冷氣，我有貨。"],
	["收貨唔講價，講價唔收貨。", "收貨不講價，講價不收貨。"],
	["我收你一個冥幣，燒返上去賣十個，呢個叫環保循環。", "我收你一個冥幣，燒回去賣十個，這叫環保循環。"],
	["唔好咁望住我，我都係打工——幫自己打工。", "別這樣看著我，我也是打工的——幫自己打工。"],
	["小紙嗰對紅鞋係另外計錢㗎，你阿媽仲未找數。", "小紙那雙紅鞋是另外算錢的，你媽還沒付清。"],
	["陽間啲人燒嘢俾你，我抽少少佣，好合理啫。", "陽間的人燒東西給你，我抽一點佣金，很合理吧。"],
]
static func sell_price(k: String) -> float:
	if k in ["coins", "troops"] or k in SW.EXTRA: return 0.0
	return float(SELL_P.get(tier_of(k), 0.0))
func sell(k: String, q: float) -> void:
	q = minf(q, floor(SW.amt(k)))
	if q < 1.0: return
	if not M.take({k: q}): return
	var got = q * sell_price(k)
	var S = J.G.S
	S.res["coins"] = J.num(S.res.get("coins", 0)) + got
	load("res://game/onboard/ghost_intro.gd").on_sell()   # [p84] 孤寒鬼／白骨精（古道）
	var m = get_tree().root.get_node_or_null("Main")
	if m != null:
		var line = HUI_LINES[randi() % HUI_LINES.size()]
		var yue = load("res://game/joss/joss.gd").yue()
		if m.has_method("show_toast"): m.show_toast(("紙紮輝收咗%s ×%s → 冥幣 +%s\n[color=#ffd08a]輝哥：%s[/color]" if yue else LocF.tpl("紙紮輝收了%s ×%s → 冥幣 +%s\n[color=#ffd08a]輝哥：%s[/color]")) % [nm(k), M.qty(q), M.qty(got), str(line[0] if yue else LocF.s(line[1]))])
		if m.has_method("refresh"): m.refresh()
	_render()

static func _uniq(a: Array) -> Array:
	var o = []
	for x in a: if not o.has(x): o.append(x)
	return o
func _lbl(t: String, sz: int, c: Color) -> Label:
	var l = UIKit.label(t, sz, c); l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; return l
func _rich(t: String, sz: int) -> RichTextLabel:
	var r = RichTextLabel.new(); r.bbcode_enabled = true; r.fit_content = true; r.scroll_active = false; r.text = t
	r.add_theme_font_size_override("normal_font_size", sz); r.add_theme_font_size_override("bold_font_size", sz)
	r.add_theme_color_override("default_color", Color("#3a2414")); return r
