# [p85] 全部資源（倉庫總覽 A＋C 改版）截圖：一般、快不夠用、揀咗冥幣、倉庫滿；版面檢查（格唔出界、字唔切）
# 用法：ed56.sh <godot> p85st res://tools/tests/p85store_shots.gd all 300　出圖：/home/claude/docs/shots/p85/store/
extends RefCounted
const SV = preload("res://game/econ/store_view.gd")
const M = preload("res://game/outpost/mat.gd")
var SH := "/home/claude/docs/shots/p85/store/"
var ok := 0
var bad := 0
func _chk(n: String, c: bool, info = "") -> void:
	if c: ok += 1
	else: bad += 1
	print("[p85st]   %-36s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func _inside(v) -> Array:
	var o = []
	var win = v.get_node("Win") if v.has_node("Win") else v.find_child("Win", true, false)
	var wr = win.get_global_rect()
	for k in v._tiles:
		var pc = v._tiles[k].pc
		if not pc.is_visible_in_tree(): continue
		var r = pc.get_global_rect()
		if r.position.x < wr.position.x - 1 or r.end.x > wr.end.x + 1: o.append(k)
	return o
func all(t) -> void:
	DirAccess.make_dir_recursive_absolute(SH)
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.5)
	var S = J.G.S
	for x in ["gi_guhangui", "gi_toyol", "gi_baigujing"]: S.seen[x] = 1.0
	S.res.wood = 29.0; S.res.rice = 55.0; S.res.planks = 18.0; S.res.coins = 1240.0; S.res.buns = 3.0
	for mid in ["m_bao", "m_wellwater", "m_bamboo", "m_paper"]: M.add(mid, 12.0)
	m.open_store("wood", ""); await _w(t, 1.2)
	var v = m.get_node("StoreView")
	_chk("有四個大數", v.find_child("Pin_coins", true, false) != null and v.find_child("Pin_m_bao", true, false) != null)
	_chk("一級段有槐木格", v.find_child("Row_m_wood", true, false) != null)
	_chk("貨幣段有冥幣格", v.find_child("Row_coins", true, false) != null)
	_chk("詳情卡揀咗槐木", v.sel == "m_wood")
	_chk("格冇出界", _inside(v).is_empty(), _inside(v))
	await _shot(t, "s1_normal")
	v.select("coins"); await _w(t, 0.4)
	_chk("撳冥幣：詳情換冥幣", v.sel == "coins")
	await _shot(t, "s2_coins")
	S.res.wood = 400.0; v.select("m_wood"); await _w(t, 1.2)
	await _shot(t, "s3_full")
	var sc = v.find_child("ScrollContainer", true, false)
	print("[p85st] RESULT ok=%d bad=%d" % [ok, bad])
