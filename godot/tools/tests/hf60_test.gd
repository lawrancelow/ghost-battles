# [hotfix60] 新教程停用：標題畫面同村子都唔出金框／手指／說明框；主線任務條同箭頭照舊
extends RefCounted
const RB = preload("res://game/rebuild/rb.gd")
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[hf60]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	var S = J.G.get("S")
	S["ob"] = S.get("ob", {}) if S.get("ob") is Dictionary else {}
	S.seen["prologue_sys"] = true
	RB.start_fresh(S, true)
	J.mc(J.G.get("Quest"), "check", [])
	if m.get("title_ov") == null: m._show_title(false)
	await t.get_tree().create_timer(1.0).timeout
	var tu = m.get_node_or_null("OnboardTut")
	_chk("標題畫面：教程層唔顯示", tu == null or not tu.visible, tu.why if tu != null else "")
	m._hide_title()
	await t.get_tree().create_timer(1.5).timeout
	_chk("村子：教程層唔顯示", tu == null or not tu.visible, tu.why if tu != null else "")
	var qt = str(m.quest_lbl.get_parsed_text())
	_chk("主線任務條有清理雜物句", qt.find("雜物") >= 0, qt)
	var p = J.mc(J.G.get("Village"), "questTarget", [])
	_chk("村子箭頭有目標", p is Array, str(p))
	print("[hf60] RESULT ok=%d bad=%d" % [rows - bad, bad])
