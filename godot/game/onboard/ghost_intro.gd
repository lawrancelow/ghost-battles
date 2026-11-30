# [p77] 名鬼登場插曲（設計文案組 ghost_intro 方案；老闆 11:38 全部通過；民俗按傳說核查過）
#  竹篙鬼 Hantu Galah：
#   荒村（ci 0）後山竹林第一次斬竹：竹林深處閃過一對長腳（p78）＋浮字「……aduh。」（只此一次，唔開劇情）
#   甘榜（ci 1）竹林第一刀：播 gi_galah（女主 gi_galah_f）；劇情框忙就等下一刀
const ZD = preload("res://game/zone/zone_data.gd")
static func _S():
	var s = J.G.get("S")
	return s if s is Dictionary else {}
static func _seen(S) -> Dictionary:
	if not (S.get("seen") is Dictionary): S["seen"] = {}
	return S.seen
static func _fem(S) -> bool:
	var h = S.get("hero")
	return h is Dictionary and str(h.get("sex", "")) == "f"
const ON := true   # [p78] 老闆 14:07 補設定：身高會變、先見腳（劇本 sc.galah 控制 feet／tall／normal）
static func on_chop(bid: String, x: float, y: float, V = null) -> void:
	if not ON or bid != "b_bamboo": return
	var S = _S()
	if S.is_empty(): return
	var seen = _seen(S); var ci = ZD.ci()
	if ci == 0 and not seen.has("gi_galah_hint") and not seen.has("gi_galah") and not seen.has("gi_galah_f"):
		seen["gi_galah_hint"] = 1.0
		if V is Dictionary: V["gfeet"] = {"x": x + 38.0, "y": y + 6.0, "t0": Time.get_ticks_msec()}   # [p78] 伏筆：竹林深處閃過一對好長嘅腳（nv_village 畫）
		var fx = J.G.get("Fx")
		if fx != null:
			J.mc(fx, "float", [x, y - 120.0, DB.L("（竹林深處，兩條好長好長嘅腳一閃而過）"), "#8a96aa"])
			J.mc(fx, "float", [x, y - 96.0, DB.L("竹林深處：……aduh。"), "#b8c4d8"])
		return
	if ci == 1 and not seen.has("gi_galah") and not seen.has("gi_galah_f"):
		var st = J.G.get("Story")
		if st == null or J.t(J.mc(st, "busy", [])): return
		var id = "gi_galah_f" if _fem(S) and DB.D.SCENES.has("gi_galah_f") else "gi_galah"
		if not DB.D.SCENES.has(id): return
		seen[id] = 1.0
		J.mc(st, "queue", [id])
