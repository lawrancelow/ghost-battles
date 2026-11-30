# [p74] 大排檔前冥幣：收買佬（倉庫總覽賣材料）＋舊存檔化寶爐「下一件」時間跟新間隔
extends RefCounted
const SV = preload("res://game/econ/store_view.gd")
const JS = preload("res://game/joss/joss.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p74]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	S.res.wood = 55.0; S.res.planks = 39.0; S.res.coins = 13.0
	_chk("槐木一級 1 冥幣／份", SV.sell_price("m_wood") == 1.0)
	_chk("棺材板二級 3 冥幣／份", SV.sell_price("m_plank") == 3.0)
	_chk("冥幣／陰兵唔賣得", SV.sell_price("coins") == 0.0 and SV.sell_price("troops") == 0.0)
	m.open_store("", ""); await t.get_tree().create_timer(0.6).timeout
	var v = m.get_node("StoreView")
	var b = v.find_child("Sell10_m_wood", true, false)
	_chk("槐木有「賣 10」掣", b != null)
	if b: b.pressed.emit()
	await t.get_tree().process_frame
	_chk("賣 10 槐木：槐木 −10、冥幣 +10", absf(J.num(S.res.wood) - 45.0) < 0.01 and absf(J.num(S.res.coins) - 23.0) < 0.01, [S.res.wood, S.res.coins])
	DirAccess.make_dir_recursive_absolute("/home/claude/docs/shots/p74")
	await t.get_tree().process_frame
	t.get_viewport().get_texture().get_image().save_png("/home/claude/docs/shots/p74/a_sell.png")
	v.queue_free()
	# 舊存檔：next 定咗 40 分鐘後
	S.bld["furnace"] = 1.0
	var j = JS.st()
	j["lvseen"] = 1.0; j.q.clear(); j["next"] = JS.now() + 40.0 * 60000.0
	JS.tick()
	var left = JS.next_left_s()
	_chk("舊存檔下一件唔會再等 40 分鐘", left >= 0.0 and left <= JS.interval_ms(1) / 1000.0 * JS.tscale() + 1.0, left)
	print("[p74] RESULT ok=%d bad=%d" % [rows - bad, bad])
