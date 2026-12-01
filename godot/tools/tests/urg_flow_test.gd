# [qa64] 上線前驗收（老闆 11-29 12:16：佢每次重新開檔玩，驗收要詳細、負責）
# 新檔（荒村開局）→ 清雜物修四棟 → 舊主線新手連串 → 6 位考核官（含休息期）→ 龐總 → 市集開張 → 甄好賣第一個考核卡
# 用法：edtest.sh <godot目錄> <tag> res://tools/tests/qa64_flow_test.gd all 3000　（OB_FEM=1 ＝ 女主）
# 原則：只做玩家做得到嘅嘢（任務條「前往」、箭頭目標、建築卡按鈕、派鬼、酒館招募），等待用「快進時間」
#   （KG.t_add／PACE.t_add＋NG.produce＋KG.tick，等同玩家放住遊戲等）；真係拎唔到先「補料」並記低（＝問題）
# 每個彈窗、任務切換、考核卡都截圖：/home/claude/docs/qa/urg/<M|F>_NNN_*.jpg；事件時間軸印 [qa64] EV
extends "res://tools/tests/qaudit_test.gd"

const RB = preload("res://game/rebuild/rb.gd")
const KG = preload("res://game/kpi/kpi_data.gd")
const KU = preload("res://game/kpi/kpi_ui.gd")
const PACE = preload("res://game/pace/pace.gd")
const CB = preload("res://game/outpost/chain_bld.gd")
const CM = preload("res://game/outpost/mat.gd")
const TV = preload("res://game/tavern/tavern.gd")
var SH := "/home/claude/docs/qa/urg/"
var PFX := "M"
var nshot := 0
var t0 := 0
var events := []     # [sim, kind, text, shot]
var issues := []     # [級別, 描述, shot]
var last_bar := ""
var last_story = null
var seen_toast := {}
var fills := []      # 補料（拎唔到）＝問題
var last_shot := ""

func _p(m): print("[qa64] ", m)
var dev_seen := {}
func sim() -> float: return float(Time.get_ticks_msec() - t0) / 1000.0 + KG.t_add
func _fmt(s: float) -> String: return "%02d:%02d" % [int(s) / 60, int(s) % 60]
func _NG(): return load("res://native/game.gd")

func _shot(t, name: String) -> String:
	DirAccess.make_dir_recursive_absolute(SH)
	await RenderingServer.frame_post_draw
	nshot += 1
	var fn = "%s_%03d_%s.jpg" % [PFX, nshot, name.replace("/", "_").replace(":", "_").replace(" ", "_").left(40)]
	t.get_viewport().get_texture().get_image().save_jpg(SH + fn, 0.85)
	last_shot = fn
	return fn

func _ev(kind: String, text: String, shot := "") -> void:
	events.append([sim(), kind, text, shot])
	_p("EV %s %-6s %s %s" % [_fmt(sim()), kind, text.replace("\n", "／").left(90), shot])

func _issue(lvl: String, text: String, shot := "") -> void:
	issues.append([lvl, text, shot])
	_p("ISSUE [%s] %s %s" % [lvl, text, shot])

# 快進：玩家放住遊戲等 secs 秒
func adv(t, secs: float) -> void:
	var left = secs
	while left > 0.0:
		var d = minf(60.0, left)
		KG.t_add += d; PACE.t_add += d
		_NG().produce(d)
		KG.tick(d)
		left -= d
	if TV.now_override > 0: TV.now_override += secs * 1000.0
	var JS = load("res://game/joss/joss.gd")
	JS.now_override = (JS.now_override if JS.now_override > 0 else Time.get_unix_time_from_system() * 1000.0) + secs * 1000.0
	await _w(t, 0.05)

# 睇住畫面：劇情、面板、提示、彈窗 → 記低＋截圖＋好似玩家咁睇完／閂咗
func _watch(t, m, keep_sheet := false) -> void:
	for i in 40:
		var did = false
		var st = m.story
		if st.get("cur") != null:
			var cur = st.cur
			if cur != last_story:
				last_story = cur
				await _w(t, 0.6)
				var sc: Dictionary = cur.sc
				var l0 = ""
				if sc.get("lines") is Array and sc.lines.size(): l0 = str(sc.lines[0][1]) if sc.lines[0] is Array else str(sc.lines[0])
				var id = str(cur.get("id", "")); if id == "": id = str(sc.get("title", "（無名）"))
				var fn = await _shot(t, "story_" + id)
				_ev("劇情", "%s｜%s" % [id, DB.L(l0)], fn)
			st.skip_scene(); did = true
		var Th = J.G.get("Theater")
		if Th != null and J.t(J.gp(Th, "on")):
			var fn2 = await _shot(t, "theater")
			_ev("劇場", "", fn2); J.mc(Th, "close", [true]); did = true
		var pq = m.get_node_or_null("PopupQ")
		if pq != null and pq.has_method("busy") and pq.busy():
			var fn3 = await _shot(t, "popup")
			_ev("彈窗", _texts(pq).left(80), fn3)
			if pq.has_method("close_all"): pq.close_all()
			else:
				for c in pq.get_children(): if c is Control: c.visible = false
			did = true
		if J.t(J.mc(J.G.get("UI"), "modalOpen", [])):
			var fn4 = await _shot(t, "modal")
			_ev("視窗", "", fn4); J.mc(J.G.get("UI"), "close", []); did = true
		if not keep_sheet and m.get("sheet") != null and m.sheet.visible:
			var fn5 = await _shot(t, "sheet")
			_ev("面板", _texts(m.sheet).left(80), fn5); m.close_sheet(); did = true
		for c in m.toasts.get_children():
			var tx = _texts(c)
			if tx != "" and not seen_toast.has(tx):
				seen_toast[tx] = true
				var fn6 = await _shot(t, "toast")
				_ev("提示", tx, fn6)
				for bn in [["棺材鋪", "plank"], ["包子鋪", "bun"], ["民宅", "home"], ["倉庫", "store"]]:
					if (tx.contains("先建" + bn[0]) or tx.contains("先起" + bn[0])) and J.num(_S().bld.get(bn[1], 0)) >= 1:
						_issue("錯誤", "提示叫玩家「先建%s」但%s已經起咗：%s" % [bn[0], bn[0], tx], fn6)
		for c in m.get_children():
			if c is Control and c.visible and c.name in ["Picker", "Card", "BldCard", "NameCard"]:
				var fn7 = await _shot(t, str(c.name)); _ev("層", str(c.name), fn7); c.visible = false; did = true
		if not did: return
		await _w(t, 0.25)

func _texts(n: Node) -> String:
	var a = []
	for c in n.find_children("*", "Label", true, false): if c.visible and str(c.text).strip_edges() != "": a.append(str(c.text))
	for c in n.find_children("*", "RichTextLabel", true, false): if c.visible: a.append(str(c.get_parsed_text()))
	return "｜".join(a).replace("\n", "／")

func _bar(m) -> String: return str(m.quest_lbl.get_parsed_text()) + " " + str(m.quest_prog.text)

# 任務條轉咗：截圖＋查切字、箭頭
func _bar_check(t, m) -> void:
	m.refresh(); await _w(t, 0.15)
	var b = _bar(m)
	if b == last_bar: return
	last_bar = b
	var fn = await _shot(t, "bar")
	var qt = J.mc(J.G.get("Village"), "questTarget", [])
	_ev("任務", b + ("　箭頭%s" % str(Vector2i(int(J.num(qt[0])), int(J.num(qt[1])))) if qt is Array else "　（冇箭頭）"), fn)
	if m.quest_bar.visible and m.quest_lbl.get_content_height() > m.quest_lbl.size.y + 1.0: _issue("觀感", "任務條字被切：%s" % b, fn)
	var QXn = t.get_tree().root.get_node_or_null("QX")   # [p70] 側邊任務掣：村子分頁要見到
	if QXn != null and QXn.btn != null and not QXn.btn.visible: await _w(t, 0.3)   # 劇情／提示啱啱完：等一陣先判
	if QXn != null and m.get("tab") == "village" and m.story.get("cur") == null and not J.t(J.mc(J.G.get("Story"), "busy", [])) and not m.sheet.visible and QXn.btn != null and not QXn.btn.visible: _issue("錯誤", "村子冇側邊任務掣：%s" % b, fn)
	var q = J.mc(_Q(), "cur", [])
	var needs_tap = q is Dictionary and (str(q.get("t", "")).begins_with("rb_") or (J.t(q.get("kpi")) and KG.target_b() != ""))
	if needs_tap and not (qt is Array): _issue("錯誤", "要撳村子嘢嘅任務冇箭頭：%s" % b, fn)

# 照箭頭撳（荒村目標）
func _act_target(t, tg: Dictionary) -> String:
	if tg.is_empty(): return ""
	var p: Vector2 = tg.p
	var V = J.G.get("Village")
	match str(tg.get("kind", "")):
		"pile": J.mc(V, "tap", [p.x, p.y - 4]); await _w(t, 0.12); return "撳雜物"
		"tree":
			J.mc(V, "tap", [p.x, p.y - 20])
			for j in 14:
				await _w(t, 0.5)
				if V.hero.get("target") == null and V.hero.get("act") == null: break
			return "斬樹"
		"zone": return ""
		_:
			J.mc(V, "tap", [p.x, p.y - 30]); await _w(t, 0.3)
			await _watch(t, _main(t))
			return "撳廢墟／棚"
	return ""

# 覆寫 qaudit 嘅 _rich（佢會直接畀 3000 資源）：改做「時間過咗 2 分鐘」（玩家等產出），唔送嘢
var waited := 0.0
func _rich() -> void:
	for i in 2:
		KG.t_add += 60.0; PACE.t_add += 60.0
		_NG().produce(60.0); KG.tick(60.0)
	waited += 120.0

# 親手做：唔夠料就照任務條／箭頭去斬樹／割稻（玩家做法），夠先撳「親手做」
func _do_craft(t, q) -> String:
	var b = "plank" if str(q.t) == "craftPlank" else "bun"
	var src = "wood" if b == "plank" else "rice"
	var V = J.G.get("Village"); var m = _main(t)
	for k in 60:
		if _prog(q)[0] >= _prog(q)[1]: break
		if J.num(_S().res.get(src, 0)) < 4.0:
			m.refresh(); await _w(t, 0.1)
			var bt = _bar(m)
			if not bt.contains("缺"): _issue("錯誤", "親手做唔夠%s，任務條冇講缺料：%s" % [src, bt], await _shot(t, "craft_nolack"))
			var qt = J.mc(V, "questTarget", [])
			if qt is Array:
				J.mc(V, "tap", [J.num(qt[0]), J.num(qt[1]) - (20.0 if src == "wood" else 0.0)])
				for j in 14:
					await _w(t, 0.5)
					if V.hero.get("target") == null and V.hero.get("act") == null: break
			if J.num(_S().res.get(src, 0)) < 4.0: await adv(t, 20.0)
			continue
		_bld(b, "craft", 1)
		for j in 20:
			await _w(t, 0.5)
			if V.hero.get("target") == null and V.hero.get("act") == null: break
		if b == "bun": await _w(t, 3.0)
	return "親手做（唔夠料就斬樹／割稻）"

# 玩家搵一樣資源：槐木斬樹、糯米割稻、棺材板／普通包子親手做、冥幣等
var _hand_dbg := 0
func _hand(t, kind: String) -> bool:
	var V = J.G.get("Village"); var S = _S()
	if J.t(J.mc(J.G.get("Story"), "busy", [])): await _watch(t, _main(t))   # [p66] 玩家會先睇完對白先再斬樹
	var arr = S.trees if kind == "tree" else S.paddy
	for j in arr.size():
		if J.num(arr[j]) > 0:
			var p = J.cl(J.G.get("_pos_of"), null, []) if false else null
			var P = J.G.get("TREE_POS") if kind == "tree" else J.G.get("PADDY_POS")
			var tx = J.num(P[j][0]); var ty = J.num(P[j][1]) - (20.0 if kind == "tree" else 0.0)
			J.mc(V, "tap", [tx, ty])
			if V.hero.get("target") == null and _hand_dbg < 6:
				_hand_dbg += 1
				var m0 = _main(t)
				_p("DBG tap %s#%d 冇反應：story=%s modal=%s sheet=%s hit=%s rbtap?=%s junk=%s" % [kind, j, str(J.mc(J.G.get("Story"), "busy", [])), str(J.mc(J.G.get("UI"), "modalOpen", [])), str(m0.sheet.visible), str(J.mc(V, "hitTest", [tx, ty])), str(RB.active()), str(_S().get("junk"))])
			for k in 14:
				await _w(t, 0.5)
				if V.hero.get("target") == null and V.hero.get("act") == null: break
			return true
	return false
func _earn(t, k: String, need: float) -> bool:
	var R = _S().res
	for i in 160:
		var have = J.num(R.get(k, 0)) if k != "bao" else CM.amt("m_bao")
		if have >= need: return true
		match k:
			"wood": if not await _hand(t, "tree"): await adv(t, 30.0)
			"rice": if not await _hand(t, "paddy"): await adv(t, 30.0)
			"planks", "bao":
				var src = "wood" if k == "planks" else "rice"
				if J.num(R.get(src, 0)) < 4.0: await _earn(t, src, 4.0)
				_bld("plank" if k == "planks" else "bun", "craft", 1)
				var V = J.G.get("Village")
				for j in 20:
					await _w(t, 0.5)
					if V.hero.get("target") == null and V.hero.get("act") == null: break
				if need - J.num(R.get(k, 0)) > 12.0: await adv(t, 120.0)   # [p66] 差好多：好似玩家放住等鬼做（崗位產出），唔係淨係親手做
			"coins":
				var JS = load("res://game/joss/joss.gd")
				if J.num(_S().bld.get("furnace", 0)) >= 1 and JS.count() > 0: await _collect_joss(t)
				else: await adv(t, 60.0)
			_: await adv(t, 60.0)
	return false
# 化寶爐收包裹（玩家撳爐 → 開包畫面 →「收好」）
var joss_shots := 0
func _collect_joss(t) -> void:
	var m = _main(t)
	load("res://game/joss/joss_ui.gd").open_next(); await _w(t, 0.8)
	if joss_shots < 4:
		joss_shots += 1
		var fn = await _shot(t, "joss")
		_ev("包裹", _texts(m).left(100), fn)
	for k in 6:
		var hit = false
		for b in m.find_children("*", "Button", true, false):
			if b.is_visible_in_tree() and str(b.text) == "收好": b.pressed.emit(); hit = true; break
		await _w(t, 0.4)
		if not hit: break
# 夠錢夠料先：玩家斬樹／割稻／親手做／等產出
func _afford(t, c: Dictionary) -> bool:
	for k in c: if not await _earn(t, str(k), J.num(c[k])): return false
	return J.t(J.cl(J.G.get("canPay"), null, [c]))
const BQ = preload("res://game/build/bq.gd")   # [p85]
func _bqwait(t, bid: String) -> void:   # 建造／升級中：等到完成（最多 3 分鐘）
	var n := 0
	while BQ.is_busy(bid) and n < 360:
		await _w(t, 0.5); n += 1
	if BQ.is_busy(bid): _issue("錯誤", "%s 建造／升級等咗 3 分鐘都未完成" % bid)

func _do_blevel(t, q) -> String:
	var b = str(q.b); var how = "建築卡「升級」"
	var F = J.G.get("F")
	for k in 30:
		if _prog(q)[0] >= _prog(q)[1]: break
		var tb = b
		if b != "house" and J.num(_S().bld.get(b, 0)) >= J.num(_S().bld.get("house", 1)): tb = "house"; how = "先升鬼宅再升" + b
		var c = J.mc(F, "upCost", [tb, J.num(_S().bld.get(tb, 0))])
		if c is Dictionary and not await _afford(t, c): _issue("卡關", "升 %s 搵唔夠料 %s" % [tb, str(c)], last_shot); break
		_bld(tb, "up"); await _w(t, 0.5); await _bqwait(t, tb); await _watch(t, _main(t))
	return how

# 後段建築（舊主線「起 X」／考核要嘅建築）：清雜物 → 撳廢墟彈建築卡 →「建造」→ 搭棚
func _later(t, m, b: String) -> String:
	if RB.is_open(b): return "已開"
	if RB.fixing(b):
		var bp = RB._pos(b); J.mc(J.G.get("Village"), "tap", [bp.x, bp.y - 30]); await _w(t, 0.4); return "撳棚加快"
	if not RB.cleared(b):
		return await _act_target(t, RB.target_bld(b))
	var B = J.G.get("BUILDINGS"); var c = B[b].get("build") if B.get(b) is Dictionary else {}
	if c is Dictionary and not c.is_empty() and not await _afford(t, c):
		_issue("卡關", "起 %s 唔夠料：要 %s" % [RB.bname(b), str(c)], last_shot); return "唔夠料"
	var bp2 = RB._pos(b)
	for tr in 3:   # [p66] 玩家撳嗰下啱啱彈劇情（升級對白排隊彈出）：睇完再撳過
		await _watch(t, m)
		J.mc(J.G.get("Village"), "tap", [bp2.x, bp2.y - 30]); await _w(t, 0.5)
		if m.sheet.visible: break
	var fn = await _shot(t, "card_" + b)
	_ev("建築卡", "%s｜%s" % [RB.bname(b), (_texts(m.sheet) if m.sheet.visible else "（冇彈卡）").left(100)], fn)
	if not m.sheet.visible: _issue("錯誤", "清晒雜物撳 %s 廢墟冇彈建築卡" % RB.bname(b), fn)
	m.close_sheet()
	_bld(b, "build"); await _w(t, 0.5)
	if not RB.fixing(b) and not RB.is_open(b): _issue("錯誤", "%s 撳「建造」之後冇搭棚" % RB.bname(b), fn)
	return "建築卡「建造」"

func _free_ghost(bid := ""):
	for g in _S().ghosts:
		if str(g.k) == "afu": continue
		if g.get("post") == null or str(g.post) == "": return g
	return null

# 拎材料（玩家途徑：起採集／加工建築 → 派鬼 → 等）
func _producer(key: String) -> String:
	for bid in CB.new_blds():
		if CB.outs(bid).has(key): return bid
	return ""
func _get_mat(t, m, key: String, need: float, depth := 0) -> bool:
	if CM.has_def(key) and CM.amt(key) >= need: return true
	var rk = CM.res_key(key) if CM.has_def(key) else ""
	if key == "coins": rk = "coins"
	if key == "m_bao": rk = "bao"   # [p70] 普通包子：舊包子鋪（親手包／派鬼）出，唔係新建築
	if rk != "": return await _earn(t, rk if rk != "m_bao" else "bao", need)
	var bid = _producer(key)
	if bid == "": _issue("錯誤", "搵唔到出 %s 嘅建築" % key); return false
	if CB.lv(bid) < 1:
		var zl = CB.zone_lock(bid)
		if zl != "":
			var rq = load("res://game/zone/zone_data.gd").shop_req(bid)
			if rq[0] or depth > 3: _ev("備註", "%s 未開（%s）" % [CB.bname(bid), zl]); return false
			_ev("玩家", "%s 未開：%s → 升 %s" % [CB.bname(bid), zl, CB.bname(str(rq[1]))])
			for k in 6:
				if CB.lv(str(rq[1])) >= int(rq[2]): break
				if CB.lv(str(rq[1])) >= CB.max_lv(str(rq[1])):   # [p66] 資源田頂咗鬼宅等級：跟遊戲指示（任務條「前往」）去升鬼宅
					if not await _up_house(t, m): return false
					continue
				var uc = CB.up_cost(str(rq[1]), CB.lv(str(rq[1])))
				for ck in uc: if not await _get_mat(t, m, str(ck), J.num(uc[ck]), depth + 1): return false
				if not CB.upgrade(str(rq[1])) and not BQ.is_busy(str(rq[1])): _issue("錯誤", "升唔到 %s（%s）" % [CB.bname(str(rq[1])), str(uc)]); return false
				await _bqwait(t, str(rq[1]))   # [p85] 升級要時間：等佢升完
				_ev("玩家", "升 %s → Lv%d" % [CB.bname(str(rq[1])), CB.lv(str(rq[1]))])
			if CB.zone_lock(bid) != "": _issue("錯誤", "升完仍然起唔到 %s：%s" % [CB.bname(bid), CB.zone_lock(bid)]); return false
		var c = CB.build_cost(bid)
		for ck in c:
			if not await _get_mat(t, m, str(ck), J.num(c[ck]), depth + 1): return false
		if not CB.build(bid) and not BQ.is_busy(bid): _issue("錯誤", "起唔到 %s（%s）" % [CB.bname(bid), str(c)]); return false
		await _bqwait(t, bid)   # [p85] 建造要時間
		_ev("玩家", "起 %s" % CB.bname(bid))
		await _watch(t, m)
	if CB.can_hand(bid) and CM.amt(key) < need:   # [p72] 玩家親手做（跟「前往」：有料就親手做）
		var per = J.num(CB.outs(bid).get(key, 1.0))
		var times = int(ceil((need - CM.amt(key)) / maxf(0.01, per)))
		for ik in CB.ins(bid):
			if not await _get_mat(t, m, str(ik), J.num(CB.ins(bid)[ik]) * times, depth + 1): break
		J.mc(J.G.get("UI"), "openBuilding", [bid]); await _w(t, 0.5)
		var fh = await _shot(t, "hand_" + bid)
		var a1 = CM.amt(key)
		for k in times: CB.act(bid, "hand", 1)
		await _w(t, 0.3)
		var fh2 = await _shot(t, "hand_done_" + bid)
		m.close_sheet()
		_ev("玩家", "親手做 %s ×%d：%s %.0f → %.0f" % [CB.bname(bid), times, CM.name(key), a1, CM.amt(key)], fh2)
		if CM.amt(key) <= a1: _issue("錯誤", "親手做 %s 冇出貨" % CB.bname(bid), fh)
		if CM.amt(key) >= need: return true
	if CB.workers(bid).size() == 0:
		var g = _free_ghost()
		if g == null: g = await _get_ghost(t, m)
		if g == null:   # 玩家會由其他崗位調鬼過嚟
			for x in _S().ghosts:
				if str(x.k) != "afu" and x.get("post") != null and str(x.post) != bid and str(x.post) != "bun": g = x; break
		if g != null and CB.assign(bid, g.id): _ev("玩家", "派 %s 去 %s" % [str(g.get("name", g.k)), CB.bname(bid)])
		elif g == null: _issue("待查", "冇鬼可以派去 %s" % CB.bname(bid))
	for ik in CB.ins(bid):   # 加工：入料都要有
		if CM.amt(str(ik)) < 5.0 and depth < 3: await _get_mat(t, m, str(ik), 10.0, depth + 1)
	var a0 = CM.amt(key)
	for k in 90:
		if CM.amt(key) >= need: return true
		await adv(t, 60.0)
		if k == 20 and CM.amt(key) <= a0:
			_issue("待查", "%s 等咗 20 分鐘冇產出（%s，崗位 %d 人，入料 %s）" % [key, CB.bname(bid), CB.workers(bid).size(), str(CB.starved(bid))]); break
	return CM.amt(key) >= need

func _up_house(t, m) -> bool:
	var gid = KG.active_gate()
	var st = (KG.dev_make_step(gid) if KG.dev_waiting(gid) else KG.mat_step(gid)) if gid != "" else {}
	m._quest_go(); await _w(t, 0.5)
	var fn = await _shot(t, "go_house")
	_ev("前往", "材料指示：%s" % str(st.get("why", "（冇）")), fn)
	if str(st.get("b", "")) != "house": _issue("錯誤", "資源田頂咗上限但「前往」冇帶去鬼宅：%s" % str(st), fn); return false
	var h0 = J.num(_S().bld.get("house", 1))
	var c = J.mc(J.G.get("F"), "upCost", ["house", h0])
	if c is Dictionary and not await _afford(t, c): _issue("卡關", "升鬼宅搵唔夠料 %s" % str(c), fn); return false
	_bld("house", "up"); await _w(t, 0.5); await _bqwait(t, "house"); await _watch(t, m)
	if J.num(_S().bld.get("house", 1)) <= h0: _issue("錯誤", "升鬼宅失敗", fn); return false
	_ev("玩家", "升 鬼宅 → Lv%d" % int(J.num(_S().bld.get("house", 1))))
	return true

func _get_ghost(t, m):
	if not TV.on(): return null
	var lst = TV.refresh(false)
	for i in (lst as Array).size():
		var c = TV.can_recruit(i)
		if J.t(c.get("ok")):
			var r = TV.recruit(i)
			if J.t(r.get("ok")): _ev("玩家", "酒館招募 %s" % str(r.get("name", ""))); await _watch(t, m); return _free_ghost()
	return null

func _fill_one(gid: String, key: String, kind: String, lack: float) -> void:
	match kind:
		"mat": CM.add(key, lack)
		"res": KG.give(key, lack)
		"bld": _S().bld[key] = 1.0
		"fn": KG.register_metric(key, func(): return 999.0)
	fills.append("%s %s +%s" % [gid, key, lack])
	_issue("待查", "考核 %s「%s」玩家途徑拎唔到 → 補料 %s" % [gid, key, lack])

# 考核：做指標
func _do_gate(t, m, gid: String) -> void:
	for p in KG.progress(gid):
		if p.met: continue
		var kind = ""
		for nd in KG.gate(gid).need: if str(nd.key) == p.key: kind = str(nd.kind)
		var lack = float(p.need) - float(p.cur)
		if kind == "bld" or str(p.key) == "rebuilt": continue   # 箭頭帶路（target_b）
		var ok2 = false
		match kind:
			"mat": ok2 = await _get_mat(t, m, str(p.key), float(p.need))
			"res": ok2 = await _get_mat(t, m, str(p.key), float(p.need))
			"fn":
				match str(p.key):
					"named_hired":
						for k in 8:
							if KG.metric("named_hired") >= float(p.need): break
							if await _get_ghost(t, m) == null: await adv(t, 120.0)
						ok2 = KG.metric("named_hired") >= float(p.need)
					"named_working":
						for g in _S().ghosts:
							if KG.metric("named_working") >= float(p.need): break
							var named = g.get("gen") is Dictionary or (J.G.get("GHOSTS") as Dictionary).has(str(g.get("k", "")))
							if not named or str(g.k) == "afu" or (g.get("post") != null and str(g.post) != ""): continue
							for bid in ["b_bamboo", "b_well", "b_straw", "b_paper", "b_strip", "b_rope", "b_wood", "b_rice", "b_plank", "b_bun"]:
								if CB.lv(bid) < 1 or CB.slots(bid) <= 0: continue
								var full = CB.workers(bid).size() >= CB.slots(bid)
								if full:   # [p66] 玩家會將普通鬼調走、換名鬼上（「派遣」會頂替第一個）
									var w0 = CB.workers(bid)[0]
									if w0.get("gen") is Dictionary or (J.G.get("GHOSTS") as Dictionary).has(str(w0.get("k", ""))): continue
								if CB.assign(bid, g.id):
									_ev("玩家", "派名鬼去 %s%s" % [CB.bname(bid), "（頂替普通鬼）" if full else ""]); break
						for k2 in 8:   # [p66] 冇閒住嘅名鬼：跟「前往」去酒館招多隻再派
							if KG.metric("named_working") >= float(p.need): break
							var fs = KG.fn_step(gid)
							m._quest_go(); await _w(t, 0.4)
							if k2 == 0:
								var ffs = await _shot(t, "fn_go_" + gid)
								_ev("前往", "名鬼指示：%s" % str(fs.get("why", "（冇）")), ffs)
								if fs.is_empty(): _issue("錯誤", "名鬼開工唔夠但前往冇指示", ffs)
							var ng = await _get_ghost(t, m)
							if ng == null: await adv(t, 120.0); continue
							for bid in ["b_bamboo", "b_well", "b_straw", "b_paper", "b_strip", "b_rope"]:
								if CB.lv(bid) < 1 or CB.slots(bid) <= 0: continue
								if CB.workers(bid).size() >= CB.slots(bid):   # [p66] 滿咗：只頂替普通鬼，唔好踢走名鬼
									var w1 = CB.workers(bid)[0]
									if str(w1.get("k", "")) == "afu" or w1.get("gen") is Dictionary or (J.G.get("GHOSTS") as Dictionary).has(str(w1.get("k", ""))): continue
								if CB.assign(bid, ng.id): _ev("玩家", "派新招名鬼去 %s" % CB.bname(bid)); break
						ok2 = KG.metric("named_working") >= float(p.need)
					"self_sufficient":
						ok2 = true
						for mk in KG.SELF_RES: if not await _get_mat(t, m, mk, 50.0): ok2 = false
					_: ok2 = false
		if not ok2:
			var pr2 = KG.progress(gid).filter(func(x): return x.key == p.key)[0]
			if not pr2.met: _fill_one(gid, str(p.key), kind, float(pr2.need) - float(pr2.cur))

func _press_submit(t, m, gid: String) -> bool:
	m._quest_go(); await _w(t, 0.5)
	await _watch(t, m, true)
	if not m.sheet.visible: KU.open(m, gid); await _w(t, 0.4); await _watch(t, m, true)
	var fn = await _shot(t, "kpicard_" + gid)
	_ev("考核卡", _texts(m.sheet).left(120), fn)
	for b in m.sheet.find_children("*", "Button", true, false):
		if str(b.text) == "交考核":
			if b.disabled: _issue("錯誤", "%s 指標達標但「交考核」掣唔撳得" % gid, fn); m.close_sheet(); return false
			b.pressed.emit(); await _w(t, 0.6)
			await _watch(t, m)
			return KG.passed(gid)
	_issue("錯誤", "%s 考核卡搵唔到「交考核」掣" % gid, fn); m.close_sheet(); return false

func all(t) -> void:
	var fem = OS.get_environment("OB_FEM") == "1"
	PFX = "F" if fem else "M"
	var m = await _boot(t)
	KG.memo_on = true   # [p68] 一條龍用遊戲實際嘅每幀快取
	t0 = Time.get_ticks_msec()
	var S = _S()
	if fem: S["hero"] = DB.hero_make("阿珍", "f")
	KG.rest_force = true; PACE.force = true
	S["ob"] = S.get("ob", {}) if S.get("ob") is Dictionary else {}
	S.seen["prologue_sys"] = true
	for sid in load("res://ui/name_card.gd").opening(S): S.seen[sid] = true   # 開場已睇完（開場另有 opening_test 驗）
	KG._fns.clear(); S["kpi"] = null
	RB.start_fresh(S, true)
	J.mc(_Q(), "check", [])
	await _watch(t, m)
	var tut = m.get_node_or_null("OnboardTut")
	_chk("新教程金框層唔出", tut == null or not tut.visible)
	var last_key = ""; var same = 0; var last_pr = ""
	var rest_seen := {}
	var Q: Array = J.G.get("QUESTS")
	var stop_why = ""
	for loop in 2500:
		await _watch(t, m)
		PACE.pump(m)
		J.mc(_Q(), "check", [])
		await _bar_check(t, m)
		var q = J.mc(_Q(), "cur", [])
		if KG.is_open("market"):
			var g2 = KG.active_gate()
			if g2 != "" and str(KG.gate(g2).get("boss", "")) == "zhen":
				m._quest_go(); await _w(t, 0.5); await _watch(t, m, true)
				if not m.sheet.visible: KU.open(m, g2); await _w(t, 0.5); await _watch(t, m, true)
				var fnz = await _shot(t, "zhen_" + g2)
				_ev("考核卡", "甄好賣 %s｜%s" % [g2, _texts(m.sheet).left(100)], fnz)
				m.close_sheet()
				stop_why = "到甄好賣第一個考核"; break
		if not (q is Dictionary): stop_why = "冇任務"; break
		var key = "%s:%s:%s" % [str(q.get("t")), str(q.get("b", q.get("gid", ""))), str(q.get("n", ""))]
		var pr = str(_prog(q)) + str(RB.fixing(str(q.get("b", "")))) + str(KG.progress(str(q.get("gid", ""))) if J.t(q.get("kpi")) else "") + str(KG.rest_left(str(q.get("gid", ""))) > 0 if J.t(q.get("kpi")) else "")
		if key == last_key and pr == last_pr: same += 1
		else: same = 0
		last_key = key; last_pr = pr
		if same > 60:
			var fnx = await _shot(t, "stuck")
			_issue("卡關", "「%s」推唔郁：%s" % [key, _bar(m)], fnx); stop_why = "卡關 " + key; break
		var tq = str(q.get("t", ""))
		if tq.begins_with("rb_"):
			await _act_target(t, RB.target(q))
			if RB.fixing(str(q.get("b", ""))): await _w(t, 0.4)
			continue
		if J.t(q.get("kpi")):
			var gid = str(q.gid)
			var rl = KG.rest_left(gid)
			if KG.dev_waiting(gid):   # [urg] 發展新區：玩家睇任務條、撳前往、派鬼去資源點、等收料
				if not dev_seen.has(gid):
					dev_seen[gid] = true
					var fb0 = await _shot(t, "dev_bar_" + gid)
					_ev("發展", "%s｜%s" % [gid, _bar(m)], fb0)
					m._quest_go(); await _w(t, 0.6)
					var fb1 = await _shot(t, "dev_go_" + gid)
					var mt = KG.map_target()
					_ev("前往", "%s 箭頭 %s" % [gid, str(mt)], fb1)
					if mt.is_empty() and KG.dev_target_field() != "": _issue("錯誤", "%s 發展期冇箭頭" % gid, fb1)
				var did = false
				for p in KG.dev_prog(gid):
					if p.met: continue
					if p.k == "post":
						if CB.lv(p.key) < 1:
							var c0 = CB.build_cost(p.key)
							for ck in c0: await _get_mat(t, m, str(ck), J.num(c0[ck]))
							if CB.build(p.key): await _bqwait(t, str(p.key)); _ev("玩家", "起 %s" % CB.bname(p.key))
						var g = _free_ghost()
						if g == null: g = await _get_ghost(t, m)
						if g == null:
							for x in _S().ghosts:
								if str(x.k) != "afu" and x.get("post") != null and str(x.post) != p.key: g = x; break
						if g != null:
							load("res://ui/menus/menus.gd").open_pick(p.key, p.key); await _w(t, 0.6)
							var fpk = await _shot(t, "dev_pick_" + p.key)
							var pressed = false
							for b in m.get_tree().root.find_children("DispatchBtn*", "Button", true, false):
								if b.is_visible_in_tree() and not b.disabled: b.pressed.emit(); pressed = true; break
							await _w(t, 0.5)
							if not pressed: _issue("錯誤", "派人名單冇「派遣」掣（%s）" % p.key, fpk); CB.assign(p.key, g.id)
							_ev("玩家", "撳「派遣」派鬼去 %s" % CB.bname(p.key), fpk)
							J.mc(J.G.get("UI"), "close", []); m.close_sheet()
						did = true; break
					elif p.k == "mat":
						await adv(t, 30.0); did = true; break
					elif p.k == "make":   # [p66] 跟「前往」指示：鬼宅→資源田→起加工廠
						var dms = KG.dev_make_step(gid)
						m._quest_go(); await _w(t, 0.5)
						if not dev_seen.has(gid + "_mk"):
							dev_seen[gid + "_mk"] = true
							var fmk = await _shot(t, "dev_make_" + gid)
							_ev("前往", "%s 發展期要起加工廠：%s" % [gid, str(dms.get("why", "（冇指示）"))], fmk)
							if dms.is_empty(): _issue("錯誤", "%s 發展期要起加工廠但冇指示" % gid, fmk)
						await _get_mat(t, m, p.key, 1.0)
						did = true; break
					elif p.k == "fn":
						if p.key == "named_hired":
							if await _get_ghost(t, m) == null: await adv(t, 120.0)
						else:
							for mk in KG.SELF_RES: await _get_mat(t, m, mk, 50.0)
						did = true; break
				if not did: await adv(t, 10.0)
				continue
			if rl > 0.0:
				if not rest_seen.has(gid):
					rest_seen[gid] = true
					_ev("休息", "%s 休息期 %.0f 秒" % [gid, rl])
					if gid == "A": _chk("%s 休息期約 3 分鐘" % gid, rl > (60.0 if OS.has_environment("GB_BQ") else 150.0) and rl <= 181.0, rl)   # [p85] GB_BQ：機械人等建造用咗休息期時間
					else: _chk("%s 發展做齊後約 1 分鐘到" % gid, rl > 0.0 and rl <= 61.0, rl)
				var tb = KG.target_b()
				if tb != "" and not RB.is_open(tb):
					await _later(t, m, tb)
				else: await adv(t, minf(30.0, rl + 1.0))
				continue
			if not KG.turn(gid):
				await adv(t, 20.0); continue
			var g = KG.gs(gid)
			if not J.t(g.get("started")):
				_ev("玩家", "撳任務條（%s）" % gid)
				m._quest_go(); await _w(t, 0.5)
				var tb2 = KG.target_b()
				if tb2 != "" and not RB.is_open(tb2):
					await _watch(t, m); await _later(t, m, tb2); continue
				await _watch(t, m, true)
				if m.sheet.visible:
					var fn = await _shot(t, "kpi_open_" + gid)
					_ev("考核卡", _texts(m.sheet).left(120), fn); m.close_sheet()
				if not J.t(KG.gs(gid).get("started")):
					_issue("錯誤", "撳任務條之後 %s 考核冇開始" % gid, last_shot); KU.open(m, gid); await _watch(t, m)
				continue
			var tb3 = KG.target_b()
			if tb3 != "" and not RB.is_open(tb3):
				await _later(t, m, tb3)
				if RB.fixing(tb3): await _w(t, 0.5)
				continue
			if not KG.all_met(gid):
				await _do_gate(t, m, gid)
				continue
			var ok3 = await _press_submit(t, m, gid)
			_ev("考核", "%s 交考核 → %s" % [gid, "過" if ok3 else "唔過"])
			if not ok3: stop_why = "交唔到 " + gid; break
			continue
		# 舊主線（新手連串）
		var lb = RB._later_build(q)
		if lb != "":
			_ev("玩家", "主線起 %s → %s" % [RB.bname(lb), await _later(t, m, lb)])
			continue
		var how2 = ""
		match tq:
			"chop": how2 = await _do_field(t, m, q, "tree")
			"rice": how2 = await _do_field(t, m, q, "paddy")
			"craftPlank", "craftBun": how2 = await _do_craft(t, q)
			"build": how2 = await _do_build(t, q)
			"bLevel": how2 = await _do_blevel(t, q)
			"level": how2 = await _do_level(t, q)
			"assign": how2 = await _do_assign(t, q)
			"ghostLv": how2 = await _do_ghostlv(t, q)
			"recruit": how2 = await _do_recruit(t, q)
			"drill": how2 = await _do_drill(t, q)
			"stage": how2 = await _do_stage(t, m, q)
			"sell": how2 = await _do_sell(t, m, q)
			_:
				_issue("卡關", "任務「%s」測試冇玩家途徑：%s" % [tq, _bar(m)], last_shot); stop_why = "冇途徑 " + tq; break
		_ev("玩家", "%s → %s" % [tq, how2])
		await adv(t, 5.0)
	_p("STOP %s（%s）" % [stop_why, _fmt(sim())])
	# 彈窗間隔：相鄰兩個強制劇情（非玩家撳出嚟）相隔
	var prev = -1e9; var tight = []
	for e in events:
		if e[1] in ["劇情", "劇場", "彈窗"]:
			if e[0] - prev < 45.0: tight.append("%s→%s %.0f秒 %s" % [_fmt(prev), _fmt(e[0]), e[0] - prev, str(e[2]).left(30)])
			prev = e[0]
	_p("TIGHT %d" % tight.size())
	for x in tight: _p("  TIGHT " + x)
	_p("FILLS %s" % str(fills))
	for i in issues: _p("  ISSUE [%s] %s %s" % i)
	_chk("走到甄好賣第一個考核", stop_why == "到甄好賣第一個考核", stop_why)
	_chk("冇卡關", issues.filter(func(x): return x[0] == "卡關").is_empty())
	_p("RESULT ok=%d bad=%d issues=%d fills=%d shots=%d" % [ok, bad, issues.size(), fills.size(), nshot])
