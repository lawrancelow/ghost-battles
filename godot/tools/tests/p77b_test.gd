# [p77b] 老闆 14:39 定稿：化寶爐冇專屬圖包裹＝衣箱／紅衣袋／藍衣袋輪流（原版封條）
extends RefCounted
const SH := "/home/claude/docs/shots/p77b/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p77b]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await t.get_tree().create_timer(0.6).timeout
	var Jo = load("res://game/joss/joss.gd")
	for k in Jo.PARCELS: _chk("%s 入咗 Spr" % k, Spr.ok(k))
	var seen = {}
	for n in 6: seen[Jo.parcel_art({"art": ""}, n)] = true
	_chk("冇圖包裹三款輪流", seen.size() == 3, seen.keys())
	_chk("有專屬圖照用專屬圖", Jo.parcel_art({"art": "joss_ma00"}, 1) == "joss_ma00")
	_chk("連續兩個唔同款", Jo.parcel_art({}, 4) != Jo.parcel_art({}, 5))
	var JU = load("res://game/joss/joss_ui.gd")
	var rw = [{"k": "coins", "n": 30.0, "label": "冥幣 +30", "icon": load("res://ui/res_icon.gd").path("coins")}]
	for i in 3:
		var r = {"ok": true, "sender": "媽", "item": "紙紮衣物", "shape": "box", "art": Jo.parcel_art({}, i), "text": "天冷了，燒幾件衫俾你，記得著。——媽", "rw": rw, "more": 0}
		var u = JU.Unbox.new(); u.name = "JossUnbox"; m.add_child(u); u.setup(r)
		await t.get_tree().create_timer(3.2).timeout
		await _shot(t, "unbox_%d_%s" % [i, r.art])
		u.queue_free(); await t.get_tree().process_frame
	# 真實派信：連續收 3 封冇圖嘅，三款都出
	print("[p77b] RESULT ok=%d bad=%d" % [rows - bad, bad])
