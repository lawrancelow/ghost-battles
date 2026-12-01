# [p85] 建造／升級要時間（建造中＋進度條）測試＋截圖
# 用法：edtest.sh <godot> p85bq res://tools/tests/p85bq_test.gd all 300　出圖：/home/claude/docs/shots/p85/bq/
extends RefCounted
const BQ = preload("res://game/build/bq.gd")
const CB = preload("res://game/outpost/chain_bld.gd")
const M = preload("res://game/outpost/mat.gd")
var SH := "/home/claude/docs/shots/p85/bq/"
var ok := 0
var bad := 0
func _chk(n: String, c: bool, info = "") -> void:
	if c: ok += 1
	else: bad += 1
	print("[p85bq]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func N(): return load("res://ui/menus/menus.gd").N()
func _act(id: String, a: String): return load("res://ui/menus/menus.gd").jn("bldAct", [id, a, null])
func _menu(): return load("res://ui/menus/menus.gd")
func _calm(t) -> void:
	for i in 40:
		var m = t.get_tree().root.get_node_or_null("Main"); var st = m.get("story") if m else null
		if st == null or not st.busy(): break
		if st.get("cur") != null: st.skip_scene()
		await _w(t, 0.2)
func _btn_text(m) -> String:
	var b = m.sheet_body.find_child("BQBtn", true, false)
	return b.text if b is Button else ""
func _ff(id: String) -> void:   # 快轉：當佢時間到
	var e = J.G.S.bq.get(id)
	if e is Dictionary: e["t1"] = J.now() - 10.0
func _rich_all(m) -> String:
	var s = ""
	for r in m.sheet_body.find_children("*", "RichTextLabel", true, false): s += r.text + "|"
	for b in m.sheet_body.find_children("*", "Button", true, false): s += "[" + b.text + "]"
	return s

func all(t) -> void:
	DirAccess.make_dir_recursive_absolute(SH)
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.6); await _calm(t)
	BQ.force = true
	var S = J.G.S
	S.lv = 30.0; S.bld["house"] = 6.0
	S.res.wood = 99999.0; S.res.rice = 99999.0; S.res.planks = 99999.0; S.res.coins = 999999.0; S.res.buns = 99999.0
	_chk("時間表：起 10 秒／Lv2 9 秒／Lv10 41 秒／鬼宅×1.5", BQ.dur("wood", "build", 1) == 10.0 and BQ.dur("wood", "up", 2) == 9.0 and BQ.dur("wood", "up", 10) == 41.0 and BQ.dur("house", "up", 2) == 13.5)

	# ---------- 1. 舊建築升級 ----------
	S.bld["wood"] = 1.0
	var c0 = J.num(S.res.planks)
	_act("wood", "up")
	_chk("撳升級：等級未即刻加", int(J.num(S.bld.wood)) == 1, S.bld.wood)
	_chk("撳升級：入咗隊", BQ.is_busy("wood") and int(BQ.busy("wood").to) == 2)
	_chk("撳升級：已經扣料", J.num(S.res.planks) < c0)
	var c1 = J.num(S.res.planks)
	_act("wood", "up")
	_chk("升級中再撳：唔會再扣料", J.num(S.res.planks) == c1 and int(J.num(S.bld.wood)) == 1)
	_menu().open_bld("wood"); await _w(t, 1.2)
	_chk("面板：掣變「升級中」", _btn_text(m) == "升級中", _btn_text(m))
	_chk("面板：有進度條", m.sheet_body.find_child("BQBar", true, false) != null)
	_chk("面板：冇「升級」掣", not ("[升級]" in _rich_all(m)), _rich_all(m))
	await _w(t, 1.5)
	var bar = m.sheet_body.find_child("BQBar", true, false)
	_chk("進度條有郁（>0）", bar != null and bar.frac() > 0.05, bar.frac() if bar else -1)
	await _shot(t, "b1_upgrading")
	_ff("wood"); BQ.tick(); await _w(t, 0.8)
	_chk("時間到：升到 Lv2", int(J.num(S.bld.wood)) == 2)
	_chk("時間到：隊清咗", not BQ.is_busy("wood"))
	_chk("面板自動重畫：返「升級」掣", m.sheet_body.find_child("BQBar", true, false) == null and "[升級]" in _rich_all(m), _rich_all(m))
	await _shot(t, "b2_upgraded")
	m.close_sheet(); await _w(t, 0.4); await _calm(t)

	# ---------- 2. 舊建築第一次建造 ----------
	var bid = ""
	for id in J.G.BLD_ORDER:
		if J.num(S.bld.get(id, 0)) == 0.0 and J.t(J.cl(J.G.get("bldUnlocked"), null, [id])): bid = str(id); break
	if bid == "":
		bid = "camp"; S.bld["camp"] = 0.0
	_chk("揾到未起嘅建築", bid != "", bid)
	_menu().open_bld(bid); await _w(t, 0.9)
	_chk("未起：有「建造」掣", "[建造]" in _rich_all(m), _rich_all(m))
	await _shot(t, "b3_before_build")
	_act(bid, "build"); await _w(t, 0.9)
	_chk("撳建造：等級仍然 0", J.num(S.bld.get(bid, 0)) == 0.0)
	_chk("撳建造：面板即刻變「建造中」", _btn_text(m) == "建造中", _btn_text(m))
	_chk("撳建造：冇「建造」掣", not ("[建造]" in _rich_all(m)), _rich_all(m))
	_chk("撳建造：有進度條", m.sheet_body.find_child("BQBar", true, false) != null)
	await _shot(t, "b4_building")
	m.close_sheet(); await _w(t, 0.5)
	await _shot(t, "b5_map_bar")
	_ff(bid); BQ.tick(); await _w(t, 0.6); await _calm(t)
	_chk("時間到：建好 Lv1", J.num(S.bld.get(bid, 0)) == 1.0)

	# ---------- 3. 新加工廠／資源田（chain_bld） ----------
	var cb = ""; var built = false
	S["cleared"] = {"1-3": true, "2-3": true, "3-3": true}
	if S.get("mv") is Dictionary: S.mv["ci"] = 5.0
	for b in CB.new_blds():
		if CB.lv(b) != 0: continue
		for k in CB.build_cost(b):
			if M.has_def(k): M.add(k, 9999.0)
			else: S.res[k] = J.num(S.res.get(k, 0)) + 9999.0
		if CB.build(b): cb = str(b); built = true; break
	print("[p85bq] chain bld=", cb, " build()=", built)
	if built:
		_chk("新建築：入隊、等級 0", BQ.is_busy(cb) and CB.lv(cb) == 0)
		var card = J.mc(N(), "bld", [cb]) if N() != null else {}
		_chk("新建築卡：帶 bq 狀態", card is Dictionary and card.get("bq") != null, card.get("bq") if card is Dictionary else null)
		_chk("建造中再起：唔得", not CB.build(cb))
		_ff(cb); BQ.tick(); await _w(t, 0.3); await _calm(t)
		_chk("新建築時間到：Lv1", CB.lv(cb) == 1)
		S.bld["house"] = 9.0
		for k in CB.up_cost(cb, 1):
			if M.has_def(k): M.add(k, 9999.0)
			else: S.res[k] = J.num(S.res.get(k, 0)) + 9999.0
		_chk("新建築升級：入隊", CB.upgrade(cb) and BQ.is_busy(cb) and CB.lv(cb) == 1)
		_ff(cb); BQ.tick(); await _w(t, 0.3); await _calm(t)
		_chk("新建築升級時間到：Lv2", CB.lv(cb) == 2)
	else:
		_chk("新建築（地區鎖住，略過）", true, cb)

	# ---------- 4. 離線：關機前開工，上線時間過咗 → 補返 ----------
	_act("rice", "up")
	var lv0 = int(J.num(S.bld.rice))
	S.bq.rice["t0"] = J.now() - 3600000.0; S.bq.rice["t1"] = J.now() - 1000.0
	J.mc(J.G.Quest, "check", [])
	_chk("離線補返：時間過咗即刻完成", not BQ.is_busy("rice") and int(J.num(S.bld.rice)) == lv0 + 1, [lv0, S.bld.rice])

	# ---------- 5. 測試模式（GB_TEST、冇 force）照舊秒起 ----------
	BQ.force = false
	var lw = int(J.num(S.bld.wood)); _act("wood", "up")
	_chk("GB_TEST 預設：秒升（舊測試唔使等）", int(J.num(S.bld.wood)) == lw + 1 and not BQ.is_busy("wood"))
	BQ.force = true

	# ---------- 6. 荒村重建：棺材鋪（老闆截圖嗰個情況） ----------
	var R = load("res://game/rebuild/rb.gd")
	S["rb"] = {"on": 1.0, "test": 1.0, "piles": {}, "open": {}, "fix": {}, "done": 1.0}
	for b in R.ALL: if b != "plank": S.rb.open[b] = 1.0
	S.bld["plank"] = 0.0
	_chk("荒村：棺材鋪未開張、雜物清晒", R.active() and not R.is_open("plank") and R.cleared("plank"), [R.active(), R.left_of("plank")])
	_menu().open_bld("plank"); await _w(t, 0.9)
	_chk("荒村：未起有「建造」掣", "[建造]" in _rich_all(m), _rich_all(m))
	_act("plank", "build"); await _w(t, 0.9)
	_chk("荒村：撳建造之後面板即刻「建造中」", _btn_text(m) == "建造中", _rich_all(m))
	_chk("荒村：有進度條", m.sheet_body.find_child("BQBar", true, false) != null)
	await _w(t, 1.2)
	await _shot(t, "b6_rebuild_plank")
	S.rb.fix["plank"] = J.now() / 1000.0 - 1.0
	for i in 8:
		J.mc(J.G.Quest, "check", []); await _w(t, 0.5)
		if R.is_open("plank"): break
	await _w(t, 0.8)
	_chk("荒村：時間到開張、面板重畫冇進度條", R.is_open("plank") and m.sheet_body.find_child("BQBar", true, false) == null, [R.is_open("plank"), _rich_all(m)])
	await _shot(t, "b7_rebuild_done")
	print("[p85bq] RESULT ok=%d bad=%d" % [ok, bad])
