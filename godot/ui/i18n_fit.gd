# [i18n s3] 固定闊度位（頂欄、底欄、任務掣）自動縮字：
#  外語／偽語言模式先做；字太闊就縮細，最細縮到原本 80%；再闊就截短加「…」。
#  粵語、繁中模式完全唔郁（唔改字號、唔改截字），零差異；由外語切返中文會還原。
extends Node


const MIN_K := 0.8
var items := []   # [{c: Control, w: float 或 Callable, base: int, ov: int}]
var _t := 0.0

static var _one: Node = null
static func inst() -> Node:
	if _one != null and is_instance_valid(_one): return _one
	var tree = Engine.get_main_loop() as SceneTree
	if tree == null: return null
	var n = tree.root.get_node_or_null("I18nFit")
	if n == null:
		n = load("res://ui/i18n_fit.gd").new(); n.name = "I18nFit"
		tree.root.call_deferred("add_child", n)
	_one = n
	return n

# w：最大闊度（像素），或者 Callable 回傳闊度（跟住容器變）
static func add(c: Control, w) -> void:
	var f = inst()
	if f == null or c == null: return
	var base = c.get_theme_font_size("font_size")
	var ov = int(c.text_overrun_behavior) if "text_overrun_behavior" in c else 0
	f.items.append({"c": c, "w": w, "base": base, "ov": ov, "clip": bool(c.clip_text) if "clip_text" in c else false})

func _active() -> bool: return DB.tl_on or DB.pseudo

func _process(dt: float) -> void:
	_t += dt
	if _t < 0.25: return
	_t = 0.0
	refit()

static func _shown(c: Control) -> String:
	var t: String = c.atr(c.text) if c.auto_translate_mode != Node.AUTO_TRANSLATE_MODE_DISABLED else c.text
	return t

func refit() -> void:
	var on = _active()
	var alive := []
	for it in items:
		var c: Control = it.c
		if not is_instance_valid(c): continue
		alive.append(it)
		if not on:
			if c.get_meta("i18n_fit", false):   # 由外語切返中文：還原
				c.add_theme_font_size_override("font_size", it.base)
				if "text_overrun_behavior" in c: c.text_overrun_behavior = it.ov
				if "clip_text" in c: c.clip_text = it.clip
				c.set_meta("i18n_fit", false)
			continue
		var t := _shown(c)
		if t == "": continue
		var w: float = float(it.w.call()) if it.w is Callable else float(it.w)
		if w <= 4: continue
		var font: Font = c.get_theme_font("font")
		if font == null: continue
		var need := 0.0
		for ln in t.split("\n"): need = maxf(need, font.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, it.base).x)
		var sz: int = it.base
		var cut := false
		if need > w:
			sz = maxi(int(ceil(it.base * MIN_K)), int(floor(it.base * w / need)))
			var need2 := 0.0
			for ln in t.split("\n"): need2 = maxf(need2, font.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, sz).x)
			cut = need2 > w
		if c.get_theme_font_size("font_size") != sz: c.add_theme_font_size_override("font_size", sz)
		if "text_overrun_behavior" in c:
			var want = TextServer.OVERRUN_TRIM_ELLIPSIS if cut else it.ov
			if c.text_overrun_behavior != want: c.text_overrun_behavior = want
		if "clip_text" in c and cut and not c.clip_text: c.clip_text = true
		if cut and not (c.get_parent() is Container) and c.size.x > w + 0.5: c.size.x = w
		c.set_meta("i18n_fit", true)
	items = alive
