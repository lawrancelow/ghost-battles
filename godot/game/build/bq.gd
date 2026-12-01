# [p85] 建造／升級要時間（老闆 12-01：撳「建造」之後即刻變「建造中」；所有建造同升級都有進度條，唔再秒升）
#   S.bq = {建築 id: {"k": "build"/"up", "to": 目標等級, "t0": 開始(ms), "t1": 完成(ms), "src": "old"/"chain"}}
#   - 撳掣嗰下即刻扣料＋入隊；時間到先真正加等級（離線都計，上線補返）
#   - 同一棟一次只可以一件事；唔同建築可以同時起
#   - 荒村重建（搭棚修復）本身已經有計時（rb.gd fix），呢度只係幫面板顯示「建造中」＋進度條
#   - GB_TEST（自動測試）預設照舊秒起，免得舊測試要等；BQ.force = true 先開（同 PACE 一樣）
extends RefCounted

static var force := false

static func on() -> bool: return force or not OS.has_environment("GB_TEST") or OS.has_environment("GB_BQ")   # GB_BQ：測試都用真時間（一條龍驗收用）
static func S(): return J.G.get("S")
static func T(yue: String, zh: String) -> String: return DB.N(zh if DB.lang != "yue" else yue)
static func now_ms() -> float: return J.now()

static func q() -> Dictionary:
	var s = S()
	if not (s is Dictionary): return {}
	if not (s.get("bq") is Dictionary): s["bq"] = {}
	return s.bq

# ---------------- 要幾耐（秒） ----------------
# 第一次起：10 秒（資源田開墾 6 秒）；升到 L 級：5 + 4×(L−1) 秒（Lv2 9 秒、Lv5 21 秒、Lv10 41 秒、Lv20 81 秒）；鬼宅 ×1.5
static func dur(id: String, kind: String, to_lv: int, field := false) -> float:
	var s: float
	if kind == "build": s = 6.0 if field else 10.0
	else: s = 5.0 + 4.0 * float(maxi(1, to_lv) - 1)
	if id == "house": s *= 1.5
	return s

# ---------------- 狀態 ----------------
static func _rb(): return load("res://game/rebuild/rb.gd")
# 而家呢棟喺度起／升緊？回 {k, to, frac(0–1), left(秒), tot(秒)}；冇就 {}
static func busy(id: String) -> Dictionary:
	var e = q().get(id)
	if e is Dictionary:
		var tot = maxf(0.001, (J.num(e.t1) - J.num(e.t0)) / 1000.0)
		var left = maxf(0.0, (J.num(e.t1) - now_ms()) / 1000.0)
		return {"k": str(e.k), "to": int(J.num(e.to)), "left": left, "tot": tot, "frac": clampf(1.0 - left / tot, 0.0, 1.0)}
	var R = _rb()
	if R.active() and R.fixing(id):   # 荒村搭棚修復
		var tot2 = R.FIX_SEC if id in R.ORDER else R.FIX_SEC_LATER
		var left2 = R.fix_left(id)
		return {"k": "build", "to": 1, "left": left2, "tot": tot2, "frac": clampf(1.0 - left2 / tot2, 0.0, 1.0), "rb": true}
	return {}
static func is_busy(id: String) -> bool: return not busy(id).is_empty()
static func building(id: String) -> bool:   # 第一次起緊（廢墟上面搭棚、唔畫「可重建」牌）
	var e = q().get(id)
	return e is Dictionary and str(e.k) == "build"

# 開工：已經扣咗料先好叫。回 true＝入咗隊（要等）；false＝秒起（測試模式），由叫嗰邊即刻做完
static func start(id: String, kind: String, to_lv: int, src: String, field := false) -> bool:
	if not on(): return false
	var t0 = now_ms()
	q()[id] = {"k": kind, "to": float(to_lv), "t0": t0, "t1": t0 + dur(id, kind, to_lv, field) * 1000.0, "src": src}
	_snd("build")
	_save(); _refresh()
	return true

# 每 0.5 秒（Quest.check）：時間到嘅做完
static func tick() -> void:
	var s = S()
	if not (s is Dictionary) or not (s.get("bq") is Dictionary) or s.bq.is_empty(): return
	var t = now_ms(); var done := []
	for id in s.bq.keys():
		if J.num(s.bq[id].get("t1", 0)) <= t: done.append(str(id))
	for id in done: finish(id)

static func finish(id: String) -> void:
	var e = q().get(id)
	if not (e is Dictionary): return
	q().erase(id)
	var to = int(J.num(e.to)); var kind = str(e.k)
	if str(e.get("src", "old")) == "chain": _finish_chain(id, kind, to)
	else: _finish_old(id, kind, to)
	_save(); _refresh()

# 舊十棟（native/game.gd n_bld_act 嘅效果，原封搬過嚟）
static func _finish_old(id: String, kind: String, to: int) -> void:
	var s = S(); var B = J.G.get("BUILDINGS"); var nm = str(B[id].name) if B is Dictionary and B.has(id) else id
	if kind == "build":
		s.bld[id] = 1.0; _gain(15.0)
		_fxc("banner", [T("%s 起好咗！", "%s 建好了！") % nm])
		_qcheck()
		load("res://game/barracks/bk_data.gd").on_built(id)   # [barracks] 兵營第一次建成劇情
		load("res://ui/juice.gd").celebrate_banner(true)
	else:
		s.bld[id] = maxf(J.num(s.bld.get(id, 0)), float(to)); _gain(10.0 + 8.0 * float(to))
		_fxc("banner", [T("%s 升到 Lv %d", "%s 升到 Lv %d") % [nm, to]])
		_qcheck()
		load("res://ui/juice.gd").celebrate_banner(false)

# 新加工廠／資源田（chain_bld）
static func _finish_chain(id: String, kind: String, to: int) -> void:
	var CB = load("res://game/outpost/chain_bld.gd"); var CF = load("res://game/outpost/chain_field.gd")
	var s = S()
	if kind == "build":
		s.bld[id] = 1.0; _gain(15.0)
		_fxc("banner", [(T("%s 開墾好咗！可以派鬼", "%s 開墾好了！可以派鬼") if CF.is_field(id) else T("%s 起好咗！", "%s 建好了！")) % CB.bname(id)])
		load("res://ui/juice.gd").celebrate_banner(true)
	else:
		s.bld[id] = maxf(J.num(s.bld.get(id, 0)), float(to)); _gain(10.0 + 8.0 * float(to))
		_fxc("banner", [T("%s 升到 Lv %d", "%s 升到 Lv %d") % [CB.bname(id), to]])
		load("res://ui/juice.gd").celebrate_banner(false)
	_qcheck()

static func _gain(n: float) -> void:
	var f = J.G.get("gainExp")
	if f != null: J.cl(f, null, [n])
static func _qcheck() -> void:
	var Q = J.G.get("Quest")
	if Q != null: J.mc(Q, "check", [])
static func _fxc(m: String, a: Array) -> void:
	var F = J.G.get("Fx")
	if F != null: J.mc(F, m, a)
static func _snd(n: String) -> void:
	var s = J.G.get("Sound")
	if s != null: J.mc(s, "play", [n])
static func _save() -> void:
	var f = J.G.get("save")
	if f != null: J.cl(f, null, [])
static func _refresh() -> void:
	var U = J.G.get("UI")
	if U != null: J.mc(U, "refresh", [])

# ---------------- 面板：「建造中」掣＋進度條 ----------------
# body：面板 VBox；on_done：做完之後重畫面板
static func panel_row(body: Control, id: String, on_done: Callable) -> void:
	var b = busy(id)
	if b.is_empty(): return
	var bld = b.k == "build"
	var box = VBoxContainer.new(); box.add_theme_constant_override("separation", 6); box.name = "BQ_" + id
	var hb = HBoxContainer.new(); hb.add_theme_constant_override("separation", 10)
	var tx = ("[b]%s[/b]" % T("建造中", "建造中")) if bld else ("[b]%s[/b]　Lv %d → Lv %d" % [T("升級中", "升級中"), b.to - 1, b.to])
	if b.get("rb", false): tx += "\n[font_size=12]%s[/font_size]" % T("搭緊棚，撳地圖上個棚架可以快啲", "正在搭棚，點地圖上的棚架可以快一點")
	var r = UIKit.rich(tx, 14, UIKit.INKTXT); r.size_flags_horizontal = Control.SIZE_EXPAND_FILL; hb.add_child(r)
	var btn = UIKit.btn(T("建造中", "建造中") if bld else T("升級中", "升級中"), "gold"); btn.disabled = true; btn.name = "BQBtn"
	hb.add_child(btn); box.add_child(hb)
	var bar = load("res://game/build/bq_bar.gd").new(); bar.id = id; bar.on_done = on_done; bar.name = "BQBar"
	box.add_child(bar)
	body.add_child(box); body.add_child(UIKit.hsep())

# ---------------- 村地圖：建築頂上嘅進度條（nv_village._sync_statics 叫） ----------------
static func statics(nv) -> void:
	var s = S()
	if not (s is Dictionary) or not (s.get("bq") is Dictionary): return
	var R = _rb()
	for id in s.bq.keys():
		var bp = R._pos(str(id))
		if bp == Vector2.ZERO: continue
		var b = busy(str(id))
		if b.is_empty(): continue
		var bb = bp; var bd = b; var nm = str(id)
		nv._static("bq_" + nm, bp.y + 4, [int(b.frac * 60), int(b.left)], true, func(ctx): draw_bar(ctx, bb, bd))
	for k in nv.statics.keys():   # 做完咗嘅收返
		if str(k).begins_with("bq_") and not s.bq.has(str(k).substr(3)): nv._static(str(k), 0.0, 0, false, func(_c): pass)

static func draw_bar(ctx: Ctx, bp: Vector2, b: Dictionary) -> void:
	var w := 76.0; var y = bp.y - 118
	if b.k == "build":   # 第一次起：同荒村一樣搭竹棚（棚自帶進度條）
		_rb().draw_scaffold(ctx, bp, float(b.left) / maxf(0.001, float(b.tot))); y = bp.y - 108
	else:
		ctx.fillStyle = "rgba(20,12,8,.85)"; ctx.fillRect(bp.x - w / 2 - 2, y - 2, w + 4, 12)
		ctx.fillStyle = "#ffd54a"; ctx.fillRect(bp.x - w / 2, y, w * clampf(float(b.frac), 0.0, 1.0), 8)
	ctx.font = "900 14px sans-serif"; ctx.textAlign = "center"; ctx.textBaseline = "bottom"
	var lb = (T("建造中", "建造中") if b.k == "build" else T("升級中", "升級中")) + " " + _secs(float(b.left))
	ctx.lineWidth = 3; ctx.strokeStyle = "rgba(20,12,8,.9)"; ctx.strokeText(lb, bp.x, y - 3)
	ctx.fillStyle = "#ffe9a8"; ctx.fillText(lb, bp.x, y - 3)

static func _secs(left: float) -> String:
	var n = int(ceil(left))
	if n >= 60: return T("%d分%02d秒", "%d分%02d秒") % [n / 60, n % 60]
	return T("%d秒", "%d秒") % n
