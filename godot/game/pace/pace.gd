# [pace] 前期節奏（老闆 11-29：任務唔好接連不斷、擠埋一齊）
# 非玩家觸發嘅強制對白窗（升級獎勵對白）排隊：玩家手上空閒（冇劇情、冇面板、冇劇場）＋距離上一個對白窗最少 GAP 秒先出；唔會丟。
# 冇 class_name、冇 autoload（熱更新規矩）：用 load("res://game/pace/pace.gd") 叫 static func。
extends RefCounted
const GAP := 45.0
static var q: Array = []
static var last_s := -1.0e9
static var force := false   # 測試：GB_TEST 下預設即出（舊行為），pace 測試開 force 驗排隊
static var t_add := 0.0   # 測試：快進時間（秒）
static func _now() -> float: return float(Time.get_ticks_msec()) / 1000.0 + t_add
static func on() -> bool: return force or not OS.has_environment("GB_TEST")
static func push(sc) -> void:
	if not on():
		J.mc(J.G.get("Story"), "queue", [sc]); return
	q.append(sc)
static func pending() -> int: return q.size()
static func pump(main) -> void:
	if main == null: return
	var st = main.get("story")
	var busy = st != null and is_instance_valid(st) and st.has_method("busy") and st.busy()
	if busy: last_s = _now(); return   # 對白窗開緊：由佢完咗先計間隔
	if q.is_empty(): return
	if main.get("sheet") != null and main.sheet.visible: return
	if main.get("title_ov") != null or main.get("loading") != null: return
	var Th = J.G.get("Theater")
	if Th != null and J.t(J.gp(Th, "on")): return
	if _now() - last_s < GAP: return
	last_s = _now()
	J.mc(J.G.get("Story"), "queue", [q.pop_front()])
