# [perf] 量度：考核發展期村子每幀成本
extends RefCounted
const KG = preload("res://game/kpi/kpi_data.gd")
const RBs = preload("res://game/rebuild/rb.gd")
func _avg(t, n: int) -> Array:
	var a := 0.0; var mx := 0.0
	for i in n:
		await t.get_tree().process_frame
		var v = Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
		a += v; mx = maxf(mx, v)
	return [a / n, mx]
func _probe(label: String) -> void:
	var t0 = Time.get_ticks_usec()
	for i in 50: KG.map_target()
	var t1 = Time.get_ticks_usec()
	for i in 50: KG.rest_left(KG.active_gate())
	var t2 = Time.get_ticks_usec()
	for i in 50: KG.dev_prog(KG.active_gate())
	var t3 = Time.get_ticks_usec()
	print("[perf] %s map_target %.3fms rest_left %.3fms dev_prog %.3fms (每次)" % [label, (t1-t0)/50000.0, (t2-t1)/50000.0, (t3-t2)/50000.0])
func all(t) -> void:
	KG.memo_on = OS.get_environment("PF_MEMO") != "0"
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var S = J.G.S
	await t.get_tree().create_timer(1.0).timeout
	var r0 = await _avg(t, 240)
	print("[perf] 開局 process avg %.2fms max %.2fms" % r0)
	KG._fns.clear(); S["kpi"] = null
	RBs.start_fresh(S, true)
	for b in ["house", "wood", "rice", "furnace"]: S.rb.open[b] = true; S.bld[b] = 1.0
	KG.rest_force = true
	var ga = KG.gs("A"); ga["ok"] = true; ga["at"] = KG._now_s() - 10.0
	await t.get_tree().create_timer(1.0).timeout
	_probe("發展期B")
	var r1 = await _avg(t, 240)
	print("[perf] 發展期B process avg %.2fms max %.2fms" % r1)
	print("[perf] RESULT done")
