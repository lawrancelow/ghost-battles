# [p60] 新手全流程版面檢查：p59 走查（荒村清雜物→修四棟→舊主線→大排檔開市）全程每 3 格抽樣，
#   所有看得見的字（浮字、名牌、木牌、區域考核字、說明框、任務條、HUD）互不重疊、完整喺畫面內（規則見 p60_audit.gd）
#   另驗：清雜物唔再飄「清掉了X！n/5」「X 可以修了」；教程出緊時撳錯位唔另外飄字（說明框閃）
# 用法：edtest.sh <godot目錄> p60lay res://tools/tests/p60_layout_test.gd all 1800　（OB_FEM=1 ＝ 女主）
extends "res://tools/tests/p59_flow_test.gd"

const AUD = preload("res://tools/tests/p60_audit.gd")
const TXA = preload("res://ui/text_avoid.gd")
var aud

func _qkey() -> String:
	var q = J.mc(J.G.get("Quest"), "cur", [])
	return OB._key(q) if q is Dictionary else "?"

func all(t) -> void:
	aud = AUD.new(); aud.tag_fn = _qkey
	aud.start(t.get_tree())
	var seen_bad = []
	var wt = {"done": false, "ok": false, "why": ""}
	var fv = func():   # 每格睇浮字：唔准有進度／「可以修」／撳錯提示（教程出緊時）
		var V = J.G.get("Village")
		if V == null: return
		for f in V.get("floats", []):
			var s = str(f.get("text", ""))
			if (s.contains("清掉了") or s.contains("清走咗") or s.contains("可以修") or s.contains("發光的雜物堆") or s.contains("發光嘅雜物堆")) and not seen_bad.has(s): seen_bad.append(s)
		var m0 = _main(t); var tu = _tut(m0) if m0 != null else null
		if not wt.done and tu != null and tu.visible and tu.shown and _qkey() == "rb_clear:house" and RB.left_of("house") > 0:
			wt.done = true
			var n0 = V.get("floats", []).size(); var k0 = tu.nudges
			RB._tap_ruin(null, "house")   # 撳鬼宅廢墟（未清完雜物）
			wt.ok = V.get("floats", []).size() == n0 and tu.nudges == k0 + 1
			wt.why = "floats %d→%d nudges %d→%d" % [n0, V.get("floats", []).size(), k0, tu.nudges]
	t.get_tree().process_frame.connect(fv)
	await super.all(t)
	t.get_tree().process_frame.disconnect(fv)
	aud.stop()
	_chk("清雜物：冇「清掉了X！n/5」「X 可以修了」「先點發光的雜物堆」世界飄字", seen_bad.is_empty(), seen_bad)
	aud.report(_chk, PFX + " ")
	aud.save_crowd("/tmp/p60lay/", PFX)
	_chk("撳錯位（教程出緊）：唔另外飄字，說明框閃一下", wt.done and wt.ok, wt.why)
	_p("RESULT ok=%d bad=%d" % [ok, bad])
