# [p72 joss] 化寶爐：祭品模式間隔 3→1 分鐘、每件附冥幣、離線儲 5 件
extends RefCounted
const JS = preload("res://game/joss/joss.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[joss72]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	_chk("Lv1 祭品模式 3 分鐘", absf(JS.interval_min(1) - 3.0) < 0.01, JS.interval_min(1))
	_chk("Lv10 祭品模式 1 分鐘", absf(JS.interval_min(10) - 1.0) < 0.01, JS.interval_min(10))
	_chk("離線最多 5 件", JS.cap() == 5)
	var S = J.G.S
	S.bld["furnace"] = 1.0
	S.erase("joss")
	var j = JS.st()
	j["mode"] = "gift"; j["early_n"] = 3.0
	JS.tick()
	j.q.append({"k": "n", "t": JS.now()})
	var c0 = J.num(S.res.coins)
	var r = JS.collect()
	var got = J.num(S.res.coins) - c0
	_chk("祭品模式收件有冥幣", r.get("ok", false) and got > 0, [got, r.get("rw", []).map(func(x): return x.label)])
	print("[joss72] RESULT ok=%d bad=%d" % [rows - bad, bad])
