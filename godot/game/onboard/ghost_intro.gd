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

# ======================= [p84] 其餘 27 隻名鬼插曲（劇本 tools/ghost_intro/gi_src.py）=======================
# 播法：
#   ev(base)         玩家動作當下叫（斬椰、割膠、賣貨、開衣箱、派遣、清雜物、包包、開倉庫、冥幣唔夠）：
#                    得閒＋距上一個強制對白窗 45 秒＋距上一隻名鬼插曲 10 分鐘 → 即播；唔得就等下次同樣動作
#   ev(base, true)   一次性事件：唔得即播就記入 seen.gi_q，pump() 得閒再播（唔會丟）
#   pump(dt)         main._process 叫：每 2 秒查一次待播＋狀態類觸發（頭目打贏、巡邏地標、隱藏鬼、存夠 300 冥幣、酒館開張）
#   狀態類：本次開遊戲第一次檢查時已經達成嘅（舊存檔早就過咗嗰一刻）→ 記 -1 跳過，唔補播
const GAP_GI := 600.0
static var _pt := 0.0
static var _snap := false
static func _main():
	var tr = Engine.get_main_loop()
	return tr.root.get_node_or_null("Main") if tr is SceneTree else null
static func done(base: String) -> bool:
	var s = _seen(_S())
	return s.has(base) or s.has(base + "_f")
static func why_busy() -> String:   # 測試／除錯：點解而家唔播
	var m = _main()
	if m == null: return "冇 Main"
	if m.get("title_ov") != null: return "標題"
	if m.get("loading") != null: return "載入"
	if m.get_node_or_null("JoinClip") != null: return "片段"
	var st = J.G.get("Story")
	if st == null: return "冇 Story"
	if J.t(J.mc(st, "busy", [])): return "劇情"
	var Th = J.G.get("Theater")
	if Th != null and J.t(J.gp(Th, "on")): return "劇場"
	return "" if _free() else "間隔"
static func _free() -> bool:
	var m = _main()
	if m == null or m.get("title_ov") != null or m.get("loading") != null: return false
	if m.get_node_or_null("JoinClip") != null: return false
	var st = J.G.get("Story")
	if st == null or J.t(J.mc(st, "busy", [])): return false
	var Th = J.G.get("Theater")
	if Th != null and J.t(J.gp(Th, "on")): return false
	var P = load("res://game/pace/pace.gd")
	if P.on():
		if P._now() - P.last_s < P.GAP: return false
		var last = float(_seen(_S()).get("gi_last", 0.0))
		if last > 0.0 and Time.get_unix_time_from_system() - last < GAP_GI: return false
	return true
static func ev(base: String, keep := false) -> bool:
	var S = _S()
	if S.is_empty() or done(base) or not DB.D.SCENES.has(base): return false
	if _free(): _play(base); return true
	if keep:
		var q = _seen(S).get("gi_q")
		if not (q is Array): q = []; _seen(S)["gi_q"] = q
		if not q.has(base): q.append(base)
	return false
static func _play(base: String) -> void:
	var S = _S(); var seen = _seen(S)
	var id = base + "_f" if _fem(S) and DB.D.SCENES.has(base + "_f") else base
	seen[id] = 1.0; seen["gi_last"] = Time.get_unix_time_from_system()
	var q = seen.get("gi_q")
	if q is Array: q.erase(base)
	var P = load("res://game/pace/pace.gd"); P.last_s = P._now()
	J.mc(J.G.get("Story"), "queue", [id])
	if OS.has_environment("GB_TEST"): print("[gi] 播 ", id)

# 狀態類觸發：[base, 判斷]
static func _cond(base: String) -> bool:
	var S = _S()
	match base:
		"gi_taozhai": return J.num(S.get("res", {}).get("coins", 0)) >= 300.0
		"gi_jiugui": return _seen(S).has("tav_open") or _seen(S).has("tav_open_f")
		"gi_jerangkung": return _boss("1:zb_jerangkung")
		"gi_yecha": return _boss("2:zb_shanxiao")
		"gi_diaosi": return _lm(0, 10)
		"gi_wutou": return _lm(2, 17)
		"gi_laojiang": return _lm(2, 16)
		"gi_tuimo": return _hg(0)
		"gi_bunian": return _hg(1)
		"gi_guixinniang": return _hg(2)
	return false
const STATE := ["gi_taozhai", "gi_jiugui", "gi_jerangkung", "gi_yecha", "gi_diaosi", "gi_wutou", "gi_laojiang", "gi_tuimo", "gi_bunian", "gi_guixinniang"]
static func _boss(k: String) -> bool:
	var z = _S().get("zone")
	return z is Dictionary and z.get("boss") is Dictionary and J.t(z.boss.get(k))
static func _PT(): return load("res://native/patrol.gd")
static func _lm(ci: int, id: int) -> bool: return J.t(_PT().cond_ok({"t": "lm", "ci": float(ci), "id": float(id)}))
static func _hg(ci: int) -> bool: return J.t(_PT().rw_of(ci).get("hg"))
static func pump(dt: float) -> void:
	_pt += dt
	if _pt < 2.0: return
	_pt = 0.0
	var S = _S()
	if S.is_empty() or not (S.get("ghosts") is Array): return
	var m = _main()
	if m == null or m.get("title_ov") != null or m.get("loading") != null: return   # 標題畫面／載入中：存檔未定，唔好影快照
	var seen = _seen(S); var q = seen.get("gi_q")
	if not _snap:   # 舊存檔：一開遊戲已經達成（又唔喺待播）嘅狀態類 → 跳過
		_snap = true
		for b in STATE:
			if done(b) or (q is Array and q.has(b)): continue
			if _cond(b): seen[b] = -1.0
		return
	for b in STATE:
		if not done(b) and not (q is Array and q.has(b)) and _cond(b): ev(b, true); return
	if q is Array and q.size():
		for b in q.duplicate(): if done(b): q.erase(b)
		if q.size() and _free(): _play(str(q[0]))

# 動作掛鈎用
static func on_harvest(bid: String) -> void:
	var ci = ZD.ci()
	match bid:
		"b_coco":
			var h = Time.get_datetime_dict_from_system().hour
			ev("gi_pelesit" if (h >= 22 or h < 6) else "gi_genderuwo")
		"b_latex": ev("gi_jenglot")
		"b_tea": ev("gi_shanxiao")
		"b_straw":
			if ci == 2: ev("gi_hanba")
static func on_junk() -> void: ev("gi_polong" if ZD.ci() == 1 else "gi_maoshi")
static func on_sell() -> void: ev("gi_baigujing" if ZD.ci() == 2 and not done("gi_baigujing") else "gi_guhangui", true)
static func on_assign() -> void:
	match ZD.ci():
		1: ev("gi_hanturaya")
		2: ev("gi_changgui")
static func on_store() -> void:
	if ZD.ci() == 1: ev("gi_toyol")
static func on_no_coin() -> void: ev("gi_qionggui")
static func on_cost_fail(cost) -> void:
	if cost is Dictionary and cost.has("coins") and J.num(_S().get("res", {}).get("coins", 0)) < J.num(cost.coins): ev("gi_qionggui")
