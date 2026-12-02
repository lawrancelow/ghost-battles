# [i18n] 外語字太長自動縮字（ARCH 第三節：最多縮到原本 80%，再長就截尾加「…」）
# 用法：UIKit.fit(ctrl)；掛一個細節點喺 Button／Label 下面，換語言（NOTIFICATION_TRANSLATION_CHANGED）同改尺寸時重計。
# 繁中／粵語：全部屬性還原做掛上去之前嘅值，版面同改造前一樣。
extends Node

var base_size := 0
var min_ratio := 0.8
var expand := false      # 外語時撐滿父 BoxContainer（例如標題畫面小按鈕入面嘅字）
var _orig := {}

func _ready() -> void:
	var c = get_parent()
	_orig = {"clip": c.clip_text, "overrun": c.text_overrun_behavior, "flags": c.size_flags_horizontal}
	if c is Label: _orig["align"] = c.horizontal_alignment
	c.resized.connect(_refit)
	_refit.call_deferred()

func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_inside_tree(): _refit.call_deferred()

func _refit() -> void:
	var c = get_parent()
	if not is_instance_valid(c) or not (c is Control): return
	var on = Ctx.xl and c.auto_translate_mode != Node.AUTO_TRANSLATE_MODE_DISABLED
	if not on:
		if c.clip_text != _orig.clip: c.clip_text = _orig.clip
		if c.text_overrun_behavior != _orig.overrun: c.text_overrun_behavior = _orig.overrun
		if c.size_flags_horizontal != _orig.flags: c.size_flags_horizontal = _orig.flags
		if c is Label and c.horizontal_alignment != _orig.align: c.horizontal_alignment = _orig.align
		if c.get_theme_font_size("font_size") != base_size: c.add_theme_font_size_override("font_size", base_size)
		return
	c.clip_text = true; c.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	if expand:
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if c is Label: c.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var shown: String = DB.tx(str(c.text))
	var f: Font = c.get_theme_font("font")
	var avail: float = c.size.x
	if c is Button:
		var sb: StyleBox = c.get_theme_stylebox("normal")
		if sb != null: avail -= sb.get_margin(SIDE_LEFT) + sb.get_margin(SIDE_RIGHT)
	var fs = base_size
	if avail > 4 and f != null:
		var w = 0.0   # [i18n D] 多行字（升級\n冥幣 50）逐行量，唔好當一行
		for ln in shown.split("\n"): w = maxf(w, f.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, base_size).x)
		if w > avail: fs = maxi(int(floor(base_size * avail / w)), int(ceil(base_size * min_ratio)))
	if c.get_theme_font_size("font_size") != fs: c.add_theme_font_size_override("font_size", fs)
