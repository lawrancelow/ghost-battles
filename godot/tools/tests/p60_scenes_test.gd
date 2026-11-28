# [p60] 版面總檢套落其他畫面：跑現有測試（市集截圖、M2 截圖、分區野外、KPI 考核卡）期間每 4 格抽樣（規則見 p60_audit.gd）
# 用法：edtest.sh <godot目錄> p60scn res://tools/tests/p60_scenes_test.gd market|m2|wild|kpi 1200
extends RefCounted

const AUD = preload("res://tools/tests/p60_audit.gd")
var ok := 0
var bad := 0
func _chk(name: String, cond: bool, extra = "") -> void:
	if cond: ok += 1
	else: bad += 1; print("[p60scn] BAD ", name, "　", extra)

func _wrap(t, path: String, meth: String, scene: String) -> void:
	var a = AUD.new(); a.scene = scene; a.every = 4
	var qk = func():
		var m = t.get_tree().root.get_node_or_null("Main")
		var sh = m.get("sheet_title") if m != null else null
		return str(sh.text) if sh != null and is_instance_valid(sh) and sh.is_visible_in_tree() else str(m.get("tab")) if m != null else "?"
	a.tag_fn = qk
	a.start(t.get_tree())
	var x = load(path).new()
	await x.call(meth, t)
	a.stop()
	a.report(_chk, scene + " ")
	a.save_crowd("/tmp/p60lay/", scene)
	print("[p60scn] RESULT ok=%d bad=%d" % [ok, bad])

func market(t) -> void: await _wrap(t, "res://tools/tests/market_ui_shots.gd", "all", "market")
func m2(t) -> void: await _wrap(t, "res://tools/tests/market_m2_shots.gd", "all", "m2")
func wild(t) -> void: await _wrap(t, "res://tools/tests/zone_test.gd", "all", "wild")
func kpi(t) -> void: await _wrap(t, "res://tools/tests/kpi_test.gd", "all", "kpi")
