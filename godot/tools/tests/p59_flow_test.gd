# [p59] 第一章新手指示走查（荒村重建→舊主線→大排檔開市）
# 用法：edtest.sh <godot目錄> p59flow res://tools/tests/p59_flow_test.gd all 1500　（OB_FEM=1 ＝ 女主）
#   全程只撳「教程手指指住嗰樣嘢」（同任務條「前往」／村子箭頭同一個目標），唔畀資源（荒村部分），直到「賣貨」任務（大排檔開市）
#   每一步驗：
#     1. 任務條、說明、手指、金框、箭頭講同一樣嘢：任務目標（questTarget）喺金框入面；說明提到嗰棟建築
#     2. 同一時間得一個主指示：教程出緊 → 村子黃箭頭唔畫；舊教程（QUESTS[qi]）唔會另外出
#     3. 說明 ≤ 2 行、每行唔出框、唔遮目標、喺畫面入面；字 ≥ 16
#     4. 每步做得完（唔會卡）；跳過此步之後仲有箭頭指路、仲做得完
#   截圖：/tmp/p59flow/{M,F}_NN_步驟.jpg
extends "res://tools/tests/qaudit_test.gd"

const OB = preload("res://game/onboard/ob.gd")
const RB = preload("res://game/rebuild/rb.gd")
const SH := "/tmp/p59flow/"
var PFX := "M"
var nshot := 0
var steps := []   # [key, 任務條, 說明]
var clear_shots := {}

func _p(m): print("[p59flow] ", m)

func _tut(m): return m.get_node_or_null("OnboardTut")
func _unblock(t, m) -> void:
	for i in 30:
		await _skip(t, 2)
		var md = J.t(J.mc(J.G.get("UI"), "modalOpen", []))
		var lay = false
		for c in m.get_children():
			if c is Control and c.visible and c.name in ["Picker", "Card", "BldCard", "NameCard"]: lay = true; c.visible = false
		if md: J.mc(J.G.get("UI"), "close", [])
		if m.get("sheet") != null and m.sheet.visible: m.close_sheet()
		var pq = m.get_node_or_null("PopupQ")
		var pqb = pq != null and pq.has_method("busy") and pq.busy()
		if pqb and pq.has_method("close_all"): pq.close_all()
		elif pqb:
			for c in pq.get_children(): if c is Control: c.visible = false
		if not md and not lay and not pqb and not _story_busy(m): return
		await _w(t, 0.2)

func _screen_of(m, wp: Vector2) -> Vector2:
	var vil = m.village
	return vil.zone_w2s(wp) + vil.global_position

func _shot(t, name: String) -> void:
	DirAccess.make_dir_recursive_absolute(SH)
	await RenderingServer.frame_post_draw
	nshot += 1
	var fn = SH + "%s_%02d_%s.jpg" % [PFX, nshot, name]
	t.get_viewport().get_texture().get_image().save_jpg(fn, 0.86)
	_p("shot " + fn)

# 驗呢一刻嘅指示（回 true ＝ 教程有顯示）
func _verify(t, m, q, tag: String, want_tut := true) -> bool:
	var tu = _tut(m)
	for rnd in 4:   # [p60] 劇情啱啱喺最後先出（例如包子鋪開張後媽媽燒紙紮人）：睇完再等多輪
		for i in 60:
			if tu != null and tu.visible: break
			if tu != null and (tu.why == "story" or tu.why == "modal" or tu.why.begins_with("layer") or tu.why == "popupq" or tu.why == "sheet"): await _unblock(t, m)   # 劇情／彈窗讓位：好似玩家咁睇完／閂咗先
			await _w(t, 0.1)
		await _w(t, 0.25)
		if tu == null or tu.visible or not (tu.why == "story" or tu.why == "modal" or tu.why.begins_with("layer") or tu.why == "popupq" or tu.why == "sheet"): break
	var vis = tu != null and tu.visible
	var key = OB._key(q)
	if want_tut: _chk("%s：教程有顯示" % tag, vis, "why=%s" % (tu.why if tu != null else "冇"))
	if not vis: return false
	# 同一個任務：教程用嘅＝任務條用嘅
	_chk("%s：教程任務＝任務條任務（%s）" % [tag, key], OB._key(tu._cur_q()) == OB._key(J.mc(_Q(), "cur", [])), OB._key(tu._cur_q()))
	var qt = J.mc(J.G.get("Village"), "questTarget", [])
	if qt is Array and tu.tip_lbl.text.find("前往") < 0:
		var sp = _screen_of(m, Vector2(J.num(qt[0]), J.num(qt[1])))
		_chk("%s：任務目標喺金框入面" % tag, tu.hole.grow(12).has_point(sp), "目標%s 框%s" % [str(Vector2i(sp)), str(tu.hole)])
		var scr = Rect2(Vector2.ZERO, tu.size)
		_chk("%s：金框喺畫面入面" % tag, scr.encloses(tu.hole) and tu.hole.size.x >= 60, str(tu.hole))
	var vil = m.village
	_chk("%s：教程出緊 → 村子箭頭收埋（得一個指示）" % tag, vil._tut_on(), "")
	var txt: String = tu.tip_lbl.text
	_chk("%s：說明唔係空" % tag, txt.strip_edges() != "", txt)
	var bt = _bar_text(m)
	if bt.contains("缺") and tu.tip_lbl.text.find("前往") < 0:
		_chk("%s：任務條講缺料 → 說明都講缺料（唔會一個講清雜物一個講缺料）" % tag, txt.contains("差"), "%s／%s" % [bt, txt])
	if str(q.get("t", "")).begins_with("rb_"):
		_chk("%s：說明講明係邊棟（%s）" % [tag, RB.bname(str(q.b))], txt.contains(RB.bname(str(q.b))), txt)
	# 字唔出框：每行字闊 ≤ 說明字框闊
	var f = tu.tip_lbl.get_theme_font("font"); var fs = tu.tip_lbl.get_theme_font_size("font_size")
	var wmax = 0.0
	for ln in txt.split("\n"): wmax = maxf(wmax, f.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
	_chk("%s：說明 ≤ 2 行、每行唔出框（%.0f ≤ %.0f）" % [tag, wmax, tu.tip_lbl.size.x], txt.split("\n").size() <= 2 and wmax <= tu.tip_lbl.size.x + 1.0, txt)
	_chk("%s：說明字 ≥ 16" % tag, fs >= 16, fs)
	_chk("%s：說明框唔遮金框、喺畫面入面" % tag, not tu.tip_rect.intersects(tu.hole) and Rect2(Vector2.ZERO, tu.size).encloses(tu.tip_rect), "tip=%s hole=%s" % [str(tu.tip_rect), str(tu.hole)])
	var qb: Rect2 = m.quest_bar.get_global_rect()
	_chk("%s：說明框唔疊任務條" % tag, not qb.intersects(tu.tip_rect), "bar=%s tip=%s" % [str(qb), str(tu.tip_rect)])
	_chk("%s：任務條字唔切（內容高 %.0f ≤ %.0f）" % [tag, m.quest_lbl.get_content_height(), m.quest_lbl.size.y], m.quest_lbl.get_content_height() <= m.quest_lbl.size.y + 1.0, _bar_text(m))
	_chk("%s：金框唔疊任務條" % tag, not qb.intersects(tu.hole) or tu.tip_lbl.text.find("前往") >= 0, "bar=%s hole=%s" % [str(qb), str(tu.hole)])
	for fr in tu._flash_rects():
		_chk("%s：說明框唔疊橫幅／好評泡" % tag, not fr.intersects(tu.tip_rect), "flash=%s tip=%s" % [str(fr), str(tu.tip_rect)])
	var sb = tu.skip_btn
	_chk("%s：「跳過此步」喺說明框入面" % tag, tu.tip.get_global_rect().grow(1).encloses(sb.get_global_rect()), str(sb.get_global_rect()))
	return true

func _bar_text(m) -> String: return str(m.quest_lbl.get_parsed_text()) + " " + str(m.quest_prog.text)

# 照教程手指撳（荒村目標）
func _act_rb(t, m, q) -> String:
	var tg = RB.target(q)
	if tg.is_empty(): return ""
	var p: Vector2 = tg.p
	var V = J.G.get("Village")
	match str(tg.kind):
		"pile":
			J.mc(V, "tap", [p.x, p.y - 4]); await _w(t, 0.12); return "撳雜物"
		"tree":
			J.mc(V, "tap", [p.x, p.y - 20])
			for j in 14:
				await _w(t, 0.5)
				if V.hero.get("target") == null and V.hero.get("act") == null: break
			return "斬樹"
		_:
			J.mc(V, "tap", [p.x, p.y - 30]); await _w(t, 0.3); return "撳廢墟／棚"
	return ""

# 雜物堆：每堆獨立（圖唔疊）、唔壓木牌、有圖（過審前景素材）
func _layout() -> void:
	var ps = RB.piles()
	_chk("荒村開局雜物堆數量", ps.size() == 32, ps.size())
	var noimg = []; var ov = []; var onsign = []
	for i in ps.size():
		var a = ps[i]
		if RB._pile_tex(a) == null: noimg.append(a.id)
		var ra = RB.pile_rect(a).grow(-6)
		var sr = RB.sign_rect(str(a.b)); sr.position += RB._pos(str(a.b))
		if ra.intersects(sr): onsign.append(a.id)
		for j in range(i + 1, ps.size()):
			if ra.intersects(RB.pile_rect(ps[j]).grow(-6)): ov.append("%s/%s" % [a.id, ps[j].id])
	_chk("每堆雜物都有圖（fg_* 過審素材）", noimg.is_empty(), noimg)
	_chk("雜物堆彼此分開（圖唔疊）", ov.is_empty(), ov)
	_chk("雜物堆唔壓住建築木牌", onsign.is_empty(), onsign)

func all(t) -> void:
	var fem = OS.get_environment("OB_FEM") == "1"
	PFX = "F" if fem else "M"
	var m = await _boot(t)
	var S = _S()
	if fem: S["hero"] = DB.hero_make("阿珍", "f")
	S["ob"] = S.get("ob", {}) if S.get("ob") is Dictionary else {}
	S.ob["test"] = 1.0
	S.seen["prologue_sys"] = true
	RB.start_fresh(S, true)
	J.mc(_Q(), "check", [])
	await _unblock(t, m)
	_layout()
	# 撳鬼宅本身（廢墟身、屋頂、木牌）唔會清到雜物（以前 30px 圓圈：亂撳鬼宅都 +1）
	var hp = RB._pos("house"); var l0 = RB.left_of("house"); var h0 = str(RB.st().piles)
	var sr = RB.sign_rect("house")
	for d in [Vector2(0, -30), Vector2(0, -60), Vector2(0, -90), Vector2(20, -10), Vector2(-20, -10), sr.get_center()]:
		for k in 3: J.mc(J.G.get("Village"), "tap", [hp.x + d.x, hp.y + d.y])
	_chk("撳鬼宅本身（屋身／屋頂／木牌）唔算清雜物", RB.left_of("house") == l0 and str(RB.st().piles) == h0, "%d→%d" % [l0, RB.left_of("house")])
	var Q: Array = J.G.get("QUESTS")
	var i_sell = -1
	for i in Q.size(): if str(Q[i].get("t")) == "sell": i_sell = i; break
	var last_key = ""; var same = 0; var last_prog = ""; var seen_keys := {}
	var skip_tested = false
	for loop in 900:
		await _unblock(t, m)
		J.mc(_Q(), "check", [])
		var q = J.mc(_Q(), "cur", [])
		if not (q is Dictionary): break
		if str(q.get("t")) == "sell" or J.t(q.get("kpi")) or _qi() >= i_sell: break
		var key = OB._key(q)
		var pr = str(_prog(q)) + str(RB.lack(str(q.get("b", ""))) if str(q.get("t")) == "rb_fix" else "") + str(RB.fixing(str(q.get("b", ""))))
		if key == last_key and pr == last_prog: same += 1
		else: same = 0
		last_key = key; last_prog = pr
		if same > 40: _chk("「%s」推得郁" % key, false, "STUCK %s" % pr); break
		var tag = "%s %s" % [PFX, key]
		var first = not seen_keys.has(key)
		var sub = "%s|%s" % [key, str(RB.target(q).get("kind", ""))] + ("|fix" if RB.fixing(str(q.get("b", ""))) else "")
		if not seen_keys.has(sub):
			seen_keys[sub] = true; seen_keys[key] = true
			var shown = await _verify(t, m, q, tag, true)
			var tu = _tut(m)
			var tip = tu.tip_lbl.text.replace("\n", "／") if tu != null and shown else "（冇教程）"
			steps.append([key, _bar_text(m), tip])
			_p("STEP %-14s｜任務條：%s｜說明：%s" % [key, _bar_text(m), tip])
			await _shot(t, sub.replace(":", "_").replace("|", "_"))
		# 跳過此步之後：仲有箭頭、仲做得完（試一次：伐木場清雜物）
		if not skip_tested and key == "rb_clear:wood":
			skip_tested = true
			var tu2 = _tut(m)
			if tu2 != null and tu2.visible:
				tu2._skip(); await _w(t, 0.3)
				_chk("跳過此步：教程收埋", not tu2.visible)
				_chk("跳過此步：村子箭頭接手指路（任務目標仲喺度）", not m.village._tut_on() and J.mc(J.G.get("Village"), "questTarget", []) is Array)
				await _shot(t, "skip_arrow")
		if key == "rb_clear:house":   # 清理雜物每一步：清咗幾多堆就截一張（之前）＋撳第一下之後（震＋飄字）
			var nc = RB.PILES.house.size() - RB.left_of("house")
			if not clear_shots.has(nc):
				clear_shots[nc] = true
				await _w(t, 0.3)
				await _shot(t, "clear_house_%d" % nc)
				var how0 = await _act_rb(t, m, q)
				await _w(t, 0.15)
				await _shot(t, "clear_house_%d_hit" % nc)
				continue
		var how = await _act_rb(t, m, q)
		if how == "":
			var ff = 0
			match str(q.t):
				"chop": how = await _do_field(t, m, q, "tree")
				"rice": how = await _do_field(t, m, q, "paddy")
				"craftPlank", "craftBun": how = await _do_craft(t, q)
				"build": how = await _do_build(t, q)
				"bLevel": how = await _do_blevel(t, q)
				"level": how = await _do_level(t, q)
				"assign": how = await _do_assign(t, q)
				_: how = "?"; ff = 1
			if ff: _chk("「%s」有玩家途徑" % key, false, str(q)); break
			await _skip(t, 3)
		if RB.fixing(str(q.get("b", ""))):
			await _w(t, 0.4)
	_chk("走到「賣貨」（大排檔開市）", _qi() >= i_sell, "qi=%d sell=%d" % [_qi(), i_sell])
	_chk("荒村四棟修完", J.t(RB.st().get("done")))
	_p("FLOW %s：" % PFX)
	for s in steps: _p("  %-14s｜%s｜%s" % s)
	_p("RESULT ok=%d bad=%d" % [ok, bad])
