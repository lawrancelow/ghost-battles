# [p85] 市集第 4–6 章新攤上架：逐章逐街截圖（攤位全開；Lv1／Lv25／Lv100 三段外觀各一張）＋版面檢查
# 用法：edtest.sh <godot> p85mk res://tools/tests/p85mk_shots.gd all 900　出圖：/home/claude/docs/shots/p85/mk/
extends RefCounted
const ZD = preload("res://game/zone/zone_data.gd")
const MK = preload("res://game/market/mk_data.gd")
const MKO = preload("res://game/market/mk_ops.gd")
const MD = preload("res://game/outpost/mv_data.gd")
const PF = preload("res://tools/tests/paddyfix_test.gd")
const MKOU = preload("res://game/market/mk_ops_ui.gd")
var SH := "/home/claude/docs/shots/p85/mk/"
var ok := 0
var bad := 0
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func all(t) -> void:
	DirAccess.make_dir_recursive_absolute(SH)
	var m = await PF.new()._boot(t)
	ZD.gate_on = false
	var sc = m.mv_view; var sim = sc.sim; var nv = m.village; var cam = nv.zone_cam()
	sc.hud_k = 1.0
	MK.st()["test"] = 1
	load("res://game/kpi/kpi_data.gd").enable(false)
	sim.market_street("food"); await _w(t, 2.0)
	for c in [3, 4, 5]:
		sim.st().ci = float(c); MK._mt = {}; MKO.price_refresh(true)
		for street in ["food", "cloth", "weapon", "acc", "lux"]:
			MK.set_open(street, true)
			sim.market_street(street)
			MKOU._title = {"st": street, "t0": -99.0}; await _w(t, 0.3)
			var L = MK.sids_on(c, street)
			for lv in [1.0, 25.0, 100.0]:
				for sid in L: sim.sst(sid)["unlocked"] = true; sim.sst(sid).lv = lv
				if L.size():
					var mid = Vector2((sim.st_pos(L[0]).x - 70.0 + float(sim.L.counter_x1) + 30.0) / 2.0, sim.st_pos(L[0]).y + 40.0)
					cam.z = nv.size.x / 390.0 * 0.66; cam.vel = Vector2.ZERO; cam.center_on(mid)
				sc.queue_redraw()
				await _w(t, 0.6)
				await RenderingServer.frame_post_draw
				var fn = "c%d_%s_lv%d" % [c + 1, street, int(lv)]
				t.get_viewport().get_texture().get_image().save_jpg(SH + fn + ".jpg", 0.85)
				var b = load("res://tools/tests/mk_layout_chk.gd").bad(sc)
				if b.is_empty(): ok += 1
				else: bad += 1; print("[p85mk] <<< 唔對 版面 %s %s" % [fn, str(b)])
			print("[p85mk] 第 %d 章 %s：%s" % [c + 1, street, str(L)])
	print("[p85mk] RESULT ok=%d bad=%d" % [ok, bad])
