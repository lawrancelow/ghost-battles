# [p85] 建築面板嘅進度條：每格自己讀 BQ.busy(id) 郁；做完叫 on_done 重畫面板
extends Control

var id := ""
var on_done := Callable()
var _fired := false
var _last := -1.0

func _ready() -> void:
	custom_minimum_size = Vector2(0, 30); size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _BQ(): return load("res://game/build/bq.gd")

func _process(_dt: float) -> void:
	var b = _BQ().busy(id)
	if b.is_empty():
		if not _fired:
			_fired = true
			if on_done.is_valid(): on_done.call_deferred()
		return
	var f = snappedf(float(b.frac), 0.002)
	if f != _last: _last = f; queue_redraw()

func frac() -> float:
	var b = _BQ().busy(id)
	return 1.0 if b.is_empty() else float(b.frac)

func _draw() -> void:
	var b = _BQ().busy(id)
	var fr = 1.0 if b.is_empty() else float(b.frac)
	var r = Rect2(Vector2(0, 4), Vector2(size.x, size.y - 8))
	draw_style_box(UIKit.sb(Color(0.17, 0.11, 0.07, 0.88), 6, Color("#6a4a2a"), 2), r)
	if fr > 0.0:
		var fill = Rect2(r.position + Vector2(3, 3), Vector2(maxf(0.0, (r.size.x - 6) * fr), r.size.y - 6))
		draw_style_box(UIKit.sb(Color("#e0a92e"), 4), fill)
		draw_rect(Rect2(fill.position, Vector2(fill.size.x, fill.size.y * 0.4)), Color(1, 0.93, 0.6, 0.35))
	var left = 0.0 if b.is_empty() else float(b.left)
	var tx = _BQ().T("完成！", "完成！") if b.is_empty() else (_BQ().T("仲要 %s", "還要 %s") % _BQ()._secs(left)) + "　%d%%" % int(fr * 100)
	var fn = UIKit.font("sans", 700); var fs = 15
	var tw = fn.get_string_size(tx, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var p = Vector2((size.x - tw) / 2.0, r.position.y + r.size.y / 2.0 + fs * 0.36)
	draw_string_outline(fn, p, tx, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0.12, 0.07, 0.04))
	draw_string(fn, p, tx, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color("#fff3cf"))
