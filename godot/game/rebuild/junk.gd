# [p64] 村子隨機雜物（老闆 11-29）：不定時喺已開放嘅村子範圍刷一堆雜物，撳 3 下清走，得「回收資源」
#   每 3–6 分鐘刷 1 堆；同時最多 3 堆；離線返嚟最多補到 3 堆；位置唔疊建築、名牌、樹、田、道路中線、其他雜物
#   存檔：S.junk = {"l": [{id, x, y, kind, left}], "next": 秒, "n": 累計編號}
#   唔搶任務箭頭（questTarget 唔理呢度）；同樣微微發光（rb.draw_pile，hot=false）
extends RefCounted

static var ON := true   # [p64] 隨機回收雜物：擺位（避路面、建築、名牌、擺設、地標、區牌）同能見度已用截圖驗收（docs/shots/p64/j_*）
const MAXN := 3
const GLOW := 1.8   # 隨機雜物：描邊光比一般未清雜物明少少（夜色地面都睇到）
const GAP_MIN := 180.0
const GAP_MAX := 360.0
const HITS := 3
const KINDS := ["rubble", "coffin", "coffin"]   # 雜草堆、泥堆太暗睇唔到，唔用；爛木堆最易認，出多啲
# 回收資源：[資源, 最少, 最多]（再按村長等級放大：×(1 + 0.12×(等級−1))，最多 ×3）
const LOOT := {"weed": [["rice", 3, 6], ["coins", 4, 8]], "rubble": [["coins", 6, 12], ["wood", 3, 5]], "coffin": [["wood", 4, 7], ["planks", 1, 3]], "paper": [["coins", 5, 10], ["planks", 1, 2]]}

static var _rng := RandomNumberGenerator.new()
static var now_fn := Callable()   # 測試：假時間（秒）

static func RB(): return load("res://game/rebuild/rb.gd")
static func ZD(): return load("res://game/zone/zone_data.gd")
static func S():
	var s = J.G.get("S")
	return s if s is Dictionary else null
static func T(y: String, z: String) -> String: return y if DB.lang == "yue" else z
static func _now() -> float: return float(now_fn.call()) if now_fn.is_valid() else J.now() / 1000.0

static func st() -> Dictionary:
	var s = S()
	if s == null: return {}
	if not (s.get("junk") is Dictionary): s["junk"] = {"l": [], "next": 0.0, "n": 0.0}
	var j: Dictionary = s.junk
	if not (j.get("l") is Array): j["l"] = []
	return j
static func list() -> Array: return st().get("l", [])

# 開放未：荒村重建開始咗（或者舊存檔）＋唔喺開場劇情
static func enabled() -> bool:
	if not ON: return false
	var s = S()
	if s == null: return false
	if not J.t(J.gp(s.get("seen", {}), "prologue_sys")): return false
	if RB().ever() and not RB().is_open("house"): return false   # 荒村：鬼宅修好之前唔刷（專心做主線）
	return true

# 每 0.5 秒（Quest.check）
static func tick() -> void:
	if not enabled(): return
	var j = st(); var t = _now()
	if J.num(j.get("next", 0)) <= 0.0: j["next"] = t + _gap(); return
	if t < J.num(j.next): return
	var n_due = 1 + int(floor((t - J.num(j.next)) / ((GAP_MIN + GAP_MAX) / 2.0)))   # 離線：過咗幾多個間隔
	var added = 0
	for i in mini(n_due, MAXN - list().size()):
		if spawn(): added += 1
	j["next"] = t + _gap()
	if added > 0: _dirty()
static func _gap() -> float: return _rng.randf_range(GAP_MIN, GAP_MAX)

# ---------------- 搵位 ----------------
static func area() -> Rect2:   # 主範圍（村子）
	if ZD().on():
		var r = ZD().zrect("village")
		if r.size != Vector2.ZERO: return r.grow(-24)
	return Rect2(24, 150, 342, 980)
static func areas() -> Array:   # 村子＋已解霧、已攻佔／考核開咗嘅資源區（村子解霧、重建越多，放得越闊）
	var o = [area()]
	if ZD().on():
		var KG = load("res://game/kpi/kpi_data.gd")
		for z in ZD().of_type("res"):
			var zid = str(z.id)
			if ZD().revealed(zid) and ZD().owned(zid) and not KG.gated(zid): o.append(ZD().rect(z.rect).grow(-24))
	return o
static func _in_areas(p: Vector2) -> String:
	for a in areas():
		if (a as Rect2).has_point(p) and (a as Rect2).has_point(p + Vector2(0, -70)):
			return ZD().zone_at(p) if ZD().on() else "village"
	return ""
static func _blocks() -> Array:   # 唔准疊嘅範圍（世界座標）
	var o := []
	var POS = J.G.get("POS")
	if POS is Dictionary:
		for id in POS:
			var p = Vector2(J.num(POS[id][0]), J.num(POS[id][1]))
			o.append(bld_rect(str(id), p))   # 建築／廢墟＋腳邊名牌木牌
	for k in ["TREE_POS", "PADDY_POS"]:
		var a = J.G.get(k)
		if a is Array:
			for e in a: o.append(Rect2(J.num(e[0]) - 26, J.num(e[1]) - 70, 52, 80))
	for e in RB().piles(): o.append(RB().pile_rect(e).grow(10))
	for e in list(): o.append(_rect(e).grow(14))
	if ZD().on():
		for rd in ZD().cur().get("roads", []):
			var r = ZD().rect(rd)
			if r.size.x > r.size.y: o.append(Rect2(r.position.x, r.get_center().y - 14, r.size.x, 28))   # 道路中線（兩邊行人位可以放）
			else: o.append(Rect2(r.get_center().x - 14, r.position.y, 28, r.size.y))
	if ZD().on():   # 村子擺設（長凳、木頭車、圍欄、晾衫竹、石頭…）；草花唔計
		for e in load("res://game/zone/zone_view.gd")._all_props():
			var k = str(e[0])
			if k == "proc:grass" or k == "proc:flowers": continue
			var w = maxf(30.0, float(e[3])); var x = float(e[1]); var y = float(e[2])
			o.append(Rect2(x - w / 2, y - w * 0.7, w, w * 0.7 + 6))
	if ZD().on():   # 地標（紙錢陣、小廟、亭…）整幅圖
		var LM = load("res://game/zone/landmark.gd")
		for z in LM.zones_of():
			var lm = str(z.get("lm", ""))
			if lm != "": o.append(LM.art_rect(lm).grow(10))
	if ZD().on():   # 區名牌（頂中間）、「二級廠：暫無」牌（右下）、考核／攻佔門洞
		for z in ZD().zones():
			var r = ZD().rect(z.rect)
			o.append(Rect2(r.get_center().x - 150, r.position.y - 6, 300, 66))
			if J.t(z.get("nofac")): o.append(Rect2(r.end.x - 230, r.end.y - 80, 240, 80))
			if z.get("door") is Dictionary: o.append(ZD().rect(z.door.get("vis", z.door.get("rect"))).grow(50))
	var nv = _nv()
	if nv != null and nv.has_method("extras"):   # 公告板、投胎辦事處
		for e in nv.extras():
			var w2 = maxf(60.0, float(e[3])); o.append(Rect2(float(e[1]) - w2 / 2 - 6, float(e[2]) - w2 * 1.1, w2 + 12, w2 * 1.1 + 14))
	var DC = J.G.get("DECOR")   # 燈柱、蕉樹、稻草人…
	if DC is Array:
		for d in DC: o.append(Rect2(J.num(d[1]) - 20, J.num(d[2]) - 60, 40, 66))
	var CBm = load("res://game/outpost/chain_bld.gd")   # 後院拓展建築／資源田
	for b in CBm.shown():
		if CBm.CF.is_field(b):
			for n in CBm.CF.nodes(b): o.append(Rect2(J.num(n.x) - 26, J.num(n.y) - 50, 52, 56))
			var sp = CBm.CF.sign_pos(b); o.append(Rect2(sp.x - 50, sp.y - 30, 100, 40))
			continue
		var p2 = CBm.pos(b); o.append(Rect2(p2.x - 56, p2.y - 110, 112, 140))
	return o
static func bld_rect(id: String, p: Vector2) -> Rect2:   # 建築圖＋腳邊名牌（世界座標）
	var hw = 60.0 if id == "house" else 44.0
	var up = 120.0 if id == "house" else 92.0
	return Rect2(p.x - hw, p.y - up, hw * 2, up + 32.0)
static func box_of(p: Vector2) -> Rect2: return Rect2(p.x - 28, p.y - 40, 56, 46)   # 雜物圖本身
static func float_box(p: Vector2) -> Rect2: return Rect2(p.x - 44, p.y - 96, 88, 50)   # 頭頂跳字（回收 +n）
static func _nv():
	var ml = Engine.get_main_loop()
	var m = ml.root.get_node_or_null("Main") if ml is SceneTree else null
	return m.get("village") if m != null else null
static func ok_at(p: Vector2, blocks := []) -> bool:
	if blocks.is_empty(): blocks = _blocks()
	var zid = _in_areas(p)
	if zid == "": return false
	var box = box_of(p)
	for r in blocks: if box.intersects(r): return false
	var POS = J.G.get("POS"); var fb = float_box(p)   # 跳字唔准蓋名牌
	if POS is Dictionary:
		for id in POS:
			var bp = Vector2(J.num(POS[id][0]), J.num(POS[id][1]))
			if Rect2(bp.x - 56, bp.y - 6, 112, 44).intersects(fb): return false
	if ZD().on():   # 只准喺村子或者已開資源區（地標區唔放）
		var zt = str(ZD().zone(ZD().zone_at(p)).get("type", ""))
		if zt != "village" and zt != "res": return false
	for o in [Vector2.ZERO, Vector2(-18, 0), Vector2(18, 0), Vector2(0, -16), Vector2(-12, -26), Vector2(12, -26)]:   # 以畫面為準：雜物整堆都唔可以掂到路面（淺色泥路）
		if road_at(p + o): return false
	var V = J.G.get("Village")
	if V != null and J.t(J.mc(V, "hitTest", [p.x, p.y])): return false
	return true
static func why(p: Vector2) -> String:   # 除錯：點解呢點唔放得
	if _in_areas(p) == "": return "a"
	var box = box_of(p)
	var POS = J.G.get("POS")
	for id in POS: if bld_rect(str(id), Vector2(J.num(POS[id][0]), J.num(POS[id][1]))).intersects(box): return "b"
	for e in RB().piles(): if RB().pile_rect(e).grow(10).intersects(box): return "p"
	for o in [Vector2.ZERO, Vector2(-18, 0), Vector2(18, 0), Vector2(0, -16), Vector2(-12, -26), Vector2(12, -26)]:
		if road_at(p + o): return "r"
	return "." if ok_at(p) else "x"
static func find_spot() -> Variant:
	var blocks = _blocks(); var al = areas()
	for i in 300:
		var a: Rect2 = al[_rng.randi() % al.size()]
		var p = Vector2(_rng.randf_range(a.position.x + 40, a.end.x - 40), _rng.randf_range(a.position.y + 80, a.end.y - 10))
		if ok_at(p, blocks): return p
	return null

static func spawn() -> bool:
	if list().size() >= MAXN: return false
	var p = find_spot()
	if p == null: return false
	var j = st(); j["n"] = J.num(j.get("n", 0)) + 1.0
	list().append({"id": "j%d" % int(j.n), "x": (p as Vector2).x, "y": (p as Vector2).y, "kind": KINDS[_rng.randi() % KINDS.size()], "left": float(HITS)})
	return true

# 路：地面圖縮細（等於模糊）後光度 > 95/255 ＝ 泥路（村子地圖嘅路係淺色）
const ROAD_LUM := 84.0 / 255.0   # 路邊漸變位都當路（玩家睇落係路）
const GSCALE := 0.25
static var _gimg: Image = null
static var _gkey := "~"
static func _ground() -> Image:
	var key = ""; var paths = []
	if ZD().on():
		var m = ZD().cur(); key = str(m.get("ground", ""))
		paths = ["res://assets/img/%s_a.webp" % key, "res://assets/img/%s_b.webp" % key]
	else:
		key = "village_ground"; paths = ["res://assets/img/village_ground.webp"]
	if key == _gkey: return _gimg
	_gkey = key; _gimg = null
	var parts = []
	for pth in paths:
		if not ResourceLoader.exists(pth): return null
		var tx = load(pth)
		if tx == null: return null
		var im: Image = tx.get_image()
		if im == null: return null
		if im.is_compressed(): im.decompress()
		im.resize(maxi(1, int(im.get_width() * GSCALE)), maxi(1, int(im.get_height() * GSCALE)), Image.INTERPOLATE_BILINEAR)
		parts.append(im)
	if parts.size() == 1: _gimg = parts[0]
	else:
		var w = parts[0].get_width(); var h = parts[0].get_height() + parts[1].get_height()
		var full = Image.create(w, h, false, parts[0].get_format())
		full.blit_rect(parts[0], Rect2i(0, 0, w, parts[0].get_height()), Vector2i.ZERO)
		full.blit_rect(parts[1], Rect2i(0, 0, w, parts[1].get_height()), Vector2i(0, parts[0].get_height()))
		_gimg = full
	return _gimg
static func road_at(p: Vector2) -> bool:
	var im = _ground()
	if im == null: return false
	var ws = ZD().world_size() if ZD().on() else Vector2(390, 1130)
	var x = int(p.x / ws.x * im.get_width()); var y = int(p.y / ws.y * im.get_height())
	var sum = 0.0; var n = 0
	for dy in range(-2, 3):
		for dx in range(-2, 3):
			var xx = clampi(x + dx, 0, im.get_width() - 1); var yy = clampi(y + dy, 0, im.get_height() - 1)
			var c = im.get_pixel(xx, yy); sum += 0.299 * c.r + 0.587 * c.g + 0.114 * c.b; n += 1
	return sum / float(n) > ROAD_LUM

# ---------------- 畫／撳 ----------------
static func _e(d: Dictionary) -> Dictionary:   # 轉做 rb.draw_pile 用嘅格式
	return {"id": "jk_" + str(d.id), "b": "junk", "kind": str(d.kind), "p": Vector2(J.num(d.x), J.num(d.y)), "left": J.num(d.left)}
static func _rect(d: Dictionary) -> Rect2: return RB().pile_rect(_e(d))
static func statics(nv) -> void:   # 冇再畫嘅節點 nv_village 會自動收埋（used＝false）
	if not ON: return
	for d in list():
		var e = _e(d)
		nv._static("jk_" + str(d.id), (e.p as Vector2).y, [e.left], true, func(ctx): _draw(ctx, e, nv.t))
	if not RB().active():   # 荒村以外：清完塵煙由呢度畫
		var now = Time.get_ticks_msec()
		for id in RB()._gone.keys():
			var g = RB()._gone[id]
			if now - int(g.t) > 600: RB()._gone.erase(id); continue
			nv._static("rbg_" + id, (g.p as Vector2).y, now, true, func(ctx): RB()._draw_puff(ctx, g.p, float(now - int(g.t)) / 600.0))
static func _draw(ctx: Ctx, e: Dictionary, tt: float) -> void:   # 腳底淡金光暈（慢呼吸、唔閃）＋雜物圖（描邊光）
	var p: Vector2 = e.p
	var k = 0.5 + 0.5 * sin(tt * 1.6 + float(str(e.id).hash() % 5))
	ctx.fillStyle = "rgba(255,214,110,%.2f)" % (0.12 + 0.06 * k); ctx.beginPath(); ctx.ellipse(p.x, p.y + 1, 36, 11, 0, 0, TAU); ctx.fill()
	RB().draw_pile(ctx, e, tt, false, true, GLOW)
static func _dirty() -> void: J.mc(J.G.get("UI"), "refresh", [])

static func tap(village, x: float, y: float) -> bool:
	if not ON: return false
	var p = Vector2(x, y)
	for d in list():
		if not _rect(d).has_point(p): continue
		hit(village, d); return true
	return false
static func mult() -> float:
	var s = S(); var lv = J.num(s.get("lv", 1)) if s != null else 1.0
	return minf(3.0, 1.0 + 0.12 * maxf(0.0, lv - 1.0))
static func hit(village, d: Dictionary) -> void:
	var e = _e(d)
	RB()._hit_t[str(e.id)] = Time.get_ticks_msec()
	d["left"] = J.num(d.left) - 1.0
	if village != null: J.mc(village, "walkTo", [J.num(d.x) + 18, J.num(d.y) + 4, null])
	J.mc(J.G.get("Sound"), "play", ["chop" if str(d.kind) in ["coffin", "weed"] else "click"])
	if J.num(d.left) > 0:
		_float(J.num(d.x), J.num(d.y) - 26, T("回收中…", "回收中…"), "#e8d8b0"); return
	load("res://game/onboard/ghost_intro.gd").on_junk()   # [p84] 冒失鬼（荒村）／Polong（甘榜）
	# 清完：回收資源
	var s = S(); var got = []; var m = mult()
	var RN = J.G.get("RES_NAMES")
	for lt in LOOT.get(str(d.kind), []):
		var n = float(roundi(_rng.randi_range(int(lt[1]), int(lt[2])) * m))
		if n <= 0: continue
		s.res[lt[0]] = J.num(s.res.get(lt[0], 0)) + n
		got.append("%s +%d" % [str(RN.get(lt[0], lt[0])) if RN is Dictionary else str(lt[0]), int(n)])
	J.mc(J.G.get("Sound"), "play", ["coin"])
	RB()._gone[str(e.id)] = {"t": Time.get_ticks_msec(), "p": e.p, "kind": e.kind}
	list().erase(d)
	for i in got.size(): _float(J.num(d.x), J.num(d.y) - 26 - 18 * i, got[i])   # 「槐木 +n」：資源圖示飛去頂欄
	_float(J.num(d.x), J.num(d.y) - 30 - 18 * got.size(), T("回收完成！", "回收完成！"), "#ffd54a")
	J.cl(J.G.get("save"), null, [])
	_dirty()
static func _float(x: float, y: float, txt: String, col := "#ffe9a8") -> void: J.mc(J.G.get("Fx"), "float", [x, y, txt, col])
