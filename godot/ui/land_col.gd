# [land] 橫屏：原本按「畫面闊 ÷ 390」放大嘅直屏玩法（樓裡有鬼、站崗…）收做中間一條直欄，兩邊壓暗
# 唔改玩法本身：個 Control 照樣當自己係直屏，只係闊度變咗一條欄；轉返直屏即刻復原
# 冇 class_name（熱更新規矩）：load("res://ui/land_col.gd").apply(ctrl)
extends RefCounted

const RATIO := 0.62   # 欄闊 ＝ 畫面高 × RATIO（720 高 → 446 闊，同手機直屏比例差唔多）

static func is_land(c: Control) -> bool:
	var s = c.get_viewport_rect().size
	return s.x > s.y

static func apply(c: Control) -> void:
	if c == null or not is_instance_valid(c): return
	_fit(c)
	if not c.has_meta("land_col"):
		c.set_meta("land_col", true)
		c.get_viewport().size_changed.connect(func(): if is_instance_valid(c): _fit(c))
		c.tree_exiting.connect(func():
			var b = c.get_meta("land_bg", null)
			if b != null and is_instance_valid(b): b.queue_free())

static func _fit(c: Control) -> void:
	var vp = c.get_viewport_rect().size
	var bg = c.get_meta("land_bg", null)
	if vp.x > vp.y:
		var w = minf(vp.x, vp.y * RATIO)
		c.anchor_left = 0.5; c.anchor_right = 0.5; c.offset_left = -w / 2.0; c.offset_right = w / 2.0
		if bg == null or not is_instance_valid(bg):
			bg = ColorRect.new(); bg.name = str(c.name) + "_LandBg"; bg.color = Color(0.03, 0.02, 0.04, 0.92)
			bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); bg.mouse_filter = Control.MOUSE_FILTER_STOP
			var p = c.get_parent()
			if p != null: p.add_child(bg); p.move_child(bg, c.get_index())
			c.set_meta("land_bg", bg)
		bg.visible = c.visible
	else:
		c.anchor_left = 0; c.anchor_right = 1; c.offset_left = 0; c.offset_right = 0
		if bg != null and is_instance_valid(bg): bg.visible = false
