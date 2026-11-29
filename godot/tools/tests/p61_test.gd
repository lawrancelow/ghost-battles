# [p61] 陳不辦考核要「民宅可住」但民宅要等主線第 18 個任務先解鎖 → 卡死；「地盤」掣一閃一閃
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RBs = preload("res://game/rebuild/rb.gd")
const ZD = preload("res://game/zone/zone_data.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p61]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	var NG = load("res://native/game.gd")
	KG._fns.clear(); S["kpi"] = null
	RBs.start_fresh(S, true)
	S.qi = 0.0
	_chk("荒村開局：民宅未輪到考核前仍跟主線鎖住", not NG.bld_unlocked("home"))
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	_chk("核心四棟修好：陳不辦輪到", KG.turn("A"), KG.active_gate())
	_chk("考核要民宅 → wants_bld(home)", KG.wants_bld("home"))
	_chk("民宅解鎖（native bld_unlocked）", NG.bld_unlocked("home"))
	_chk("民宅提示唔再講「跟主線任務開放」", NG.bld_req("home") == "", NG.bld_req("home"))
	var G = J.G.get("Game")
	if G != null and G is Object and G.has_method("bldUnlocked"): _chk("民宅解鎖（game_impl bldUnlocked）", G.bldUnlocked("home"))
	_chk("倉庫（考核冇要）照舊鎖住", not NG.bld_unlocked("store"))
	# 地盤掣：連續幾幀 modulate 唔變（之前 _ob_nav_gray 同 ctl_ui 搶住改）
	var b = m.nav_btns.battle[0]
	var seen := {}
	for i in 20:
		m._ob_nav_gray()
		await t.get_tree().process_frame
		seen[str(b.modulate)] = true
	_chk("地盤掣唔再閃（20 幀 modulate 一致）", seen.size() == 1, seen.keys())
	print("[p61] RESULT ok=%d bad=%d" % [rows - bad, bad])
