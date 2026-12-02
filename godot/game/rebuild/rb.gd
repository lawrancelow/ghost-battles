# [rebuild] 荒村重建（大排檔前大更新 P1；設計：docs/PreStall_Design_v1.md）
# 冇 class_name、冇 autoload（熱更新規矩）：用 load("res://game/rebuild/rb.gd") 叫 static func。
#
# 做咩：
#  1. 新存檔（真玩家；GB_TEST 下要 S.rb.test＝1 先開）開局：鬼宅、伐木場、糯米田全部係廢墟（S.bld = 0）。
#  2. 每棟周圍散落雜物堆（雜草、瓦礫、破棺材、紙紮殘骸）：撳幾下清走，每下跳資源字＋音效，清完一堆金光。
#  3. 三步重建：① 清理周圍雜物 ② 交少量材料修復（搭棚 4 秒，撳棚架每下 -1 秒）③ 開張（外觀變新＋大字）。
#  4. 虛擬任務（排喺正式主線 QUESTS 之前，唔郁 S.qi）：清理鬼宅 → 修復鬼宅 → 清理伐木場 → 修復 → 清理糯米田 → 修復；做完先入正式主線。
#  5. 開場劇情接口：OPENING（地府→孟婆湯→流放→荒村）佔位文本，文案組 story_v1.md 交咗再換。
#  6. 舊存檔：S.rb 冇 on ＝ 完全唔受影響。
extends RefCounted

const ORDER := ["house", "wood", "rice", "furnace"]   # 虛擬任務帶住修（化寶爐排第 4：前期冥幣來源）
const LATER := ["plank", "bun", "store", "home", "altar", "camp"]   # 跟舊建造流程（建築卡「建造」）：要先清雜物，起完搭棚再開張
const ALL := ORDER + LATER
# 每棟雜物堆：相對建築位置（x, y 偏移）同款式
const PILES := {
	"house": [[-62, 18, "weed"], [58, 22, "rubble"], [-34, 46, "coffin"], [30, 52, "paper"], [0, 74, "lantern"]],
	"wood": [[-40, 26, "weed"], [36, 30, "rubble"], [-12, 54, "coffin"], [44, -10, "weed"]],
	"rice": [[-38, 26, "weed"], [40, 24, "paper"], [8, 52, "rubble"], [-44, -8, "weed"]],
	"furnace": [[-26, 22, "paper"], [24, 26, "rubble"], [0, 46, "lantern"]],
	"plank": [[-40, 24, "coffin"], [38, 26, "rubble"], [0, 48, "weed"]],
	"bun": [[-38, 24, "weed"], [40, 26, "paper"], [0, 48, "rubble"]],
	"store": [[-44, 24, "rubble"], [42, 28, "coffin"], [0, 50, "weed"]],
	"home": [[-38, 24, "weed"], [36, 26, "rubble"]],
	"altar": [[-36, 24, "paper"], [36, 26, "lantern"], [0, 46, "weed"]],
	"camp": [[-38, 24, "rubble"], [38, 26, "weed"]],
}
const HITS := 3
const FIX_SEC := 4.0
const FIX_SEC_LATER := 8.0
const COST := {"house": {}, "wood": {"coins": 6.0}, "rice": {"wood": 6.0}, "furnace": {"wood": 10.0, "coins": 10.0}}
# 舊建造流程（BUILDINGS.build）在荒村存檔的修復費（設計 v1 第十一節）；冇列嘅照舊
const LATER_COST := {"home": {"planks": 30.0}, "store": {"planks": 40.0}, "altar": {"planks": 30.0, "coins": 40.0}}
const DROP := {"weed": ["rice", 1.0, 2.0], "rubble": ["coins", 1.0, 2.0], "coffin": ["wood", 1.0, 3.0], "paper": ["coins", 1.0, 2.0], "lantern": ["coins", 2.0, 3.0]}
const PILE_NAME := {"weed": ["雜草堆", "雜草堆"], "rubble": ["碎石堆", "碎石堆"], "coffin": ["爛木堆", "破木堆"], "paper": ["泥堆", "土堆"], "lantern": ["亂石堆", "亂石堆"]}   # [p59] 名同畫面一致（用過審前景素材 fg_*）
const OPENING := ["rb_op_hall", "rb_op_soup", "rb_op_exile", "rb_op_arrive"]
# 睡著的名鬼：倉庫瓦礫底下挖出椰子砸死鬼（理由見設計 v1 3.3）
const SLEEPER := {"pile": "store_0", "k": "n30_yezi", "scene": "rb_sleeper"}

static func bname(b: String) -> String:
	var B = J.G.get("BUILDINGS")
	if B is Dictionary and B.get(b) is Dictionary: return J.str(B[b].get("name", b))
	return b

static func S():
	var s = J.G.get("S")
	return s if s is Dictionary else null
static func yue() -> bool: return DB.lang == "yue"
static func T(y: String, z: String) -> String: return y if yue() else z

static func st() -> Dictionary:
	var s = S()
	if s == null: return {}
	var r = s.get("rb")
	return r if r is Dictionary else {}

static func ever() -> bool: return J.t(st().get("on"))   # 呢個存檔用新荒村開局（做完都係）

static func active() -> bool:   # 荒村存檔、重建仲有嘢做（10 棟未開齊）
	var r = st()
	if not J.t(r.get("on")): return false
	if OS.has_environment("GB_TEST") and not J.t(r.get("test")): return false
	return true
static func on() -> bool: return active() and not J.t(st().get("done"))   # 虛擬任務階段（ORDER 四棟）

# ================= 對外接口（kpi／opening／tavern／juice 用）=================
# opened_count()：村子 10 棟（BLD_ORDER）已開張幾多棟；vitality()：生氣值 0–1（＝開張比例，畫面亮度／遊魂數量可跟）
# all_lit()：全村點燈咗未；listen(fn)：fn.call(kind, arg) — kind：open（開張，arg＝建築 id）／relic（舊物件 id）／lit（全村點燈）
# J.G["rb_opening"]（Array）：opening 組可換開場場景 id 次序；未設就用 OPENING
static var _ls: Array = []
static func listen(fn: Callable) -> void: if not (fn in _ls): _ls.append(fn)
static func _emit(kind: String, arg) -> void:
	for f in _ls: if f.is_valid(): f.call(kind, arg)
static func opened_count() -> int:
	var s = S(); var n := 0
	if s == null: return 0
	# [rebuild3] 只數荒村 10 棟（ALL）：BLD_ORDER 執行時會被兵營等後加建築加長（變 11），會令生氣值頂位得 10/11、全村點燈永遠等唔到
	for b in ALL: if J.num(s.bld.get(b, 0)) > 0 and not holds(str(b)): n += 1
	return n
static func vitality() -> float: return float(opened_count()) / float(ALL.size())
static func all_lit() -> bool: return J.t(st().get("lit"))

# ================= 存檔 =================
static func fresh_state() -> Dictionary:
	var piles := {}
	for b in ALL:
		for i in PILES[b].size(): piles["%s_%d" % [b, i]] = float(HITS)
	return {"on": 1.0, "piles": piles, "fix": {}, "open": {}, "found": 0.0, "done": false}

static func migrate(s, fresh: bool) -> void:
	if s == null or not fresh: return
	if OS.has_environment("GB_TEST") or OS.has_environment("GB_NORB"): return   # 其他測試照舊；rebuild_test 自己開（start_fresh）
	start_fresh(s)

static func start_fresh(s: Dictionary, test := false) -> void:
	s["rb"] = fresh_state()
	if test: s.rb["test"] = 1.0
	for b in ALL: s.bld[b] = 0.0
	if not (s.get("cnt") is Dictionary): s["cnt"] = {}

# ================= 雜物堆 =================
static func _pos(b: String) -> Vector2:
	var P = J.G.get("POS")
	if P is Dictionary and P.has(b): return Vector2(float(P[b][0]), float(P[b][1]))
	return Vector2.ZERO

# [rebuild4] 廢墟腳邊木牌（相對建築位置）；同 nv_village 畫嘅一樣（名、解鎖條件）
static func sign_rect(b: String) -> Rect2:
	var can = J.t(J.cl(J.G.get("bldUnlocked"), null, [b]))
	var rq = "" if can else str(load("res://native/game.gd").bld_req(b))
	var r: Rect2 = Art.ruin_sign_rect(b, bname(b), rq, can)
	return r
# 雜物堆位置（相對建築）：避開腳邊木牌——同木牌打橫重疊就推去牌嘅左右，喺牌正下方就推落牌底
const PILE_HW := 23.0   # 雜物圖半闊
const PILE_UP := 30.0   # 雜物圖由落腳點向上幾高
static func pile_off(b: String, i: int) -> Vector2:
	var e = PILES[b][i]; var o = Vector2(float(e[0]), float(e[1]))
	if not Spr.ok(b + "_ruin"): return o
	_solve()
	return _lay.get("%s_%d" % [b, i], o)
# [p59] 全村一齊排：每堆雜物（闊 PILE_W 嘅圖）唔疊其他堆、唔壓任何木牌；撞到就喺原位附近搵最近嘅空位
static var _lay := {}
static var _lay_sig := ""
const PILE_BOX_H := 44.0
static func _box(c: Vector2, sz: Vector2) -> Rect2: return Rect2(c.x - sz.x / 2 - 4, c.y - sz.y - 2, sz.x + 8, sz.y + 10)
static func _solve() -> void:
	var signs := []
	var sig := ""
	for b in ALL:
		var r = sign_rect(b); r.position += _pos(b); signs.append(r.grow(4)); sig += str(r)
		if Spr.ok(b + "_ruin"):   # 廢墟屋身都唔准壓：撳屋身＝撳廢墟，唔會誤清雜物
			var ro: Rect2 = Art.ruin_opaque(b); ro.position += _pos(b); signs.append(ro.grow(2))
	if sig == _lay_sig and not _lay.is_empty(): return
	_lay_sig = sig; _lay = {}
	var placed := []
	for b in ALL:
		var bp = _pos(b)
		for i in PILES[b].size():
			var o = Vector2(float(PILES[b][i][0]), float(PILES[b][i][1]))
			var psz = _pile_size({"id": "%s_%d" % [b, i], "b": b, "kind": PILES[b][i][2]})
			var best = o
			var found = false
			for ring in 24:
				var cands = [o] if ring == 0 else []
				if ring > 0:
					for k in 12:
						var a = PI / 2 + k * TAU / 12.0   # 由正下方開始轉
						cands.append(o + Vector2(cos(a) * 1.4, sin(a)) * (10.0 * ring))
				for c in cands:
					var bx = _box(bp + c, psz)
					var hit = false
					for r in signs: if bx.intersects(r): hit = true; break
					if not hit:
						for r in placed: if bx.intersects(r): hit = true; break
					if not hit: best = c; found = true; break
				if found: break
			placed.append(_box(bp + best, psz))
			_lay["%s_%d" % [b, i]] = best

static func piles() -> Array:   # [{id, b, kind, p: Vector2, left}]
	var out := []
	if not active(): return out
	var r = st(); var pl = r.get("piles", {})
	for b in ALL:
		var bp = _pos(b)
		for i in PILES[b].size():
			var id = "%s_%d" % [b, i]
			var left = J.num(pl.get(id, 0))
			if left <= 0: continue
			var e = PILES[b][i]
			out.append({"id": id, "b": b, "kind": e[2], "p": bp + pile_off(b, i), "left": left})
	return out

static func left_of(b: String) -> int:
	var n := 0
	var pl = st().get("piles", {})
	for i in PILES[b].size(): if J.num(pl.get("%s_%d" % [b, i], 0)) > 0: n += 1
	return n

static func cleared(b: String) -> bool: return left_of(b) == 0
# [rebuild2] 廢墟前景雜草密度 0.1–1（剩幾多堆雜物）；冇荒村（舊存檔未起嘅地盤）＝0.6
static func weed_k(b: String) -> float:
	if not active() or not PILES.has(b): return 0.6
	return 0.1 + 0.9 * float(left_of(b)) / float(maxi(1, PILES[b].size()))
static func is_open(b: String) -> bool: return J.t(st().get("open", {}).get(b))
static func fixing(b: String) -> bool: return st().get("fix", {}).has(b)
static func fix_left(b: String) -> float: return maxf(0.0, J.num(st().get("fix", {}).get(b, 0)) - J.now() / 1000.0)

# ================= 撳 =================
# 回 true ＝ 食咗呢下（唔再行舊撳邏輯）
static func tap(village, x: float, y: float) -> bool:
	if not active(): return false
	var p = Vector2(x, y)
	var best = null; var bd := 1e9   # [p59] 只計撳中雜物堆個圖（唔再 30px 圓圈：撳鬼宅本身唔會清到雜物）
	for e in piles():
		if not pile_rect(e).has_point(p): continue
		var d = (e.p as Vector2).distance_to(p + Vector2(0, 10))
		if d < bd: bd = d; best = e
	if best != null: _hit_pile(village, best); return true
	var hk = J.mc(village, "hitTest", [x, y]) if village != null else null   # [p66] 撳中樹／稻田就斬樹割稻：廢墟範圍唔好食咗（之前包子鋪廢墟遮住旁邊槐樹，箭頭指住棵樹都斬唔到）
	var on_crop = hk is Dictionary and str(hk.get("kind", "")) in ["tree", "paddy"]
	for b in ALL:
		if is_open(b): continue
		var bp = _pos(b)
		var hw = 30.0 if b == "furnace" else 46.0
		var on_sign = false   # [rebuild4] 撳腳邊木牌＝撳廢墟
		if Spr.ok(b + "_ruin") and not fixing(b):
			var sr = sign_rect(b); on_sign = Rect2(sr.position + bp, sr.size).grow(3.0).has_point(p)
		if not on_sign and (on_crop or not (absf(x - bp.x) < hw and y > bp.y - 90 and y < bp.y + 14)): continue
		if b in ORDER:
			if not on(): continue
			_tap_ruin(village, b); return true
		if fixing(b): _speed(b); return true   # 後段：搭緊棚撳加快
		if not cleared(b):
			_float(bp.x, bp.y - 70, T("周圍啲雜物仲未清（剩 %d 堆）", "周圍的雜物還沒清（剩 %d 堆）") % left_of(b), "#e8d8b0"); return true
		return false   # 清咗：行舊流程（彈建築卡、撳「建造」）
	return false

static func _speed(b: String) -> void:
	var bp = _pos(b); var f = st().fix; f[b] = J.num(f[b]) - 1.0
	_snd("click"); _float(bp.x + randf_range(-26.0, 26.0), bp.y - 92, T("加快！", "加快！"), "#ffe9a8")   # [rebuild2] 唔好同「搭棚修復中」疊埋

# 舊建造流程鈎（native/game.gd n_bld_act、chain_bld.build、ui/main.gd 都叫）：回 true ＝ 荒村接手（唔好再行舊嘅「建好了」）
static func build_hook(b: String) -> bool:
	if not active() or not (b in ALL) or is_open(b): return false
	var bp = _pos(b)
	if b in ORDER:
		_float(bp.x, bp.y - 70, T("清走周圍雜物，再撳廢墟修復", "清掉周圍雜物，再點廢墟修復"), "#e8d8b0"); return true
	if fixing(b): return true
	if not cleared(b):
		_float(bp.x, bp.y - 70, T("周圍啲雜物仲未清（剩 %d 堆）", "周圍的雜物還沒清（剩 %d 堆）") % left_of(b), "#e8d8b0"); return true
	var B = J.G.get("BUILDINGS"); var c = B[b].get("build") if B is Dictionary and B.get(b) is Dictionary else {}
	if c is Dictionary and not c.is_empty():
		if not J.t(J.cl(J.G.get("canPay"), null, [c])): return true
		J.cl(J.G.get("pay"), null, [c])
	st().fix[b] = J.now() / 1000.0 + FIX_SEC_LATER
	_snd("build"); _float(bp.x, bp.y - 70, T("搭棚修復中…", "搭棚修復中…"), "#ffe9a8")
	return true

static func _float(x: float, y: float, txt: String, col := "#ffe9a8") -> void: J.mc(J.G.get("Fx"), "float", [x, y, txt, col])
static func _snd(n: String) -> void: J.mc(J.G.get("Sound"), "play", [n])
static func _banner(t: String) -> void: J.mc(J.G.get("Fx"), "banner", [t])

static func _hit_pile(village, e: Dictionary) -> void:
	var s = S(); var pl = st().piles
	_hit_t[str(e.id)] = Time.get_ticks_msec()
	var left = J.num(pl.get(e.id, 0)) - 1.0
	pl[e.id] = left
	if village != null: J.mc(village, "walkTo", [(e.p as Vector2).x + 18, (e.p as Vector2).y + 4, null])
	var dr = DROP.get(e.kind, ["coins", 1.0, 1.0])
	var amt = float(randi_range(int(dr[1]), int(dr[2])))
	s.res[dr[0]] = J.num(s.res.get(dr[0], 0)) + amt
	var RN = J.G.get("RES_NAMES")
	var rn = str(RN.get(dr[0], dr[0])) if RN is Dictionary else str(dr[0])
	_snd("chop" if e.kind in ["coffin", "weed"] else "click")
	_float((e.p as Vector2).x, (e.p as Vector2).y - 26, "+%d %s" % [int(amt), rn])
	load("res://game/onboard/ob.gd").bump("rb_hit")
	if left <= 0:
		_snd("coin")
		var b = str(e.b)
		var n = PILES[b].size(); var done = n - left_of(b)
		_float((e.p as Vector2).x, (e.p as Vector2).y - 46, T("清走咗%s！%d/%d", "清掉了%s！%d/%d") % [PILE_NAME[e.kind][0 if yue() else 1], done, n], "#ffd54a")
		_gone[str(e.id)] = {"t": Time.get_ticks_msec(), "p": e.p, "kind": e.kind}   # 清完：塵煙散開動畫
		if str(e.id) == SLEEPER.pile: _sleeper()
		elif randf() < 0.1: _relic(e.p)
		if cleared(b): _float(_pos(b).x, _pos(b).y - 100, T("%s 可以修喇", "%s 可以修了") % bname(b), "#9fe3a0")
	J.mc(J.G.get("Quest"), "check", [])
	J.mc(J.G.get("UI"), "refresh", [])

# 村史館：前任村長留低嘅舊物件（每件一次；集齊有獎）。文案組可改 RELICS 文字
const RELICS := [   # [id, 名（粵）, 名（中）, 說明（粵）, 說明（中）]；文案組可改
	["clock", "生鏽打卡鐘", "生鏽打卡鐘", "指針停喺兩點四十七分。", "指針停在兩點四十七分。"],
	["diary", "前任村長日記殘頁", "前任村長日記殘頁", "「第三百日：KPI 又加咗。」", "「第三百天：KPI 又加了。」"],
	["mahjong", "缺咗一隻嘅麻雀", "缺了一張的麻將", "缺嗰隻係紅中。", "缺的那張是紅中。"],
	["badge", "地府員工證", "地府員工證", "相片位置係一片空白。", "照片的位置是一片空白。"],
	["abacus", "崩齒算盤", "缺珠算盤", "撥嚟撥去都係負數。", "怎麼撥都是負數。"],
	["lantern", "褪色燈籠", "褪色燈籠", "上面寫住「落魄村」三個字。", "上面寫著「落魄村」三個字。"],
	["teacup", "崩口茶杯", "缺口茶杯", "杯底刻住一個「孟」字。", "杯底刻著一個「孟」字。"],
	["seal", "生鏽公章", "生鏽公章", "印出嚟係「已批」。", "蓋出來是「已批」。"],
]
const RELIC_REWARD := {"coins": 200.0, "exp": 60.0}
static func relics() -> Array: return st().get("relics", []) if st().get("relics") is Array else []
static func relic_name(e: Array) -> String: return e[1] if yue() else e[2]
static func relic_desc(e: Array) -> String: return e[3] if yue() else e[4]
static func _relic(p: Vector2) -> void:   # 10% 挖到舊物件（未有嘅先出）
	var r = st()
	if not (r.get("relics") is Array): r["relics"] = []
	var have: Array = r.relics; var left = []
	for e in RELICS: if not (e[0] in have): left.append(e)
	if left.is_empty(): return
	var e = left[randi() % left.size()]
	have.append(e[0]); r["found"] = float(have.size())
	_snd("gong")
	_float(p.x, p.y - 66, T("挖到舊物件：%s（村史館 %d/%d）", "挖到舊物件：%s（村史館 %d/%d）") % [relic_name(e), have.size(), RELICS.size()], "#c9a6ff")
	_note("toast", "<b>%s</b><br>%s" % [relic_name(e), relic_desc(e)])
	if have.size() == RELICS.size():
		var txt = J.str(J.cl(J.G.get("give"), null, [RELIC_REWARD]))
		_note("banner", T("村史館集齊！", "村史館集齊！")); _note("toast", txt)
	_emit("relic", e[0])

# ================= 提示排隊（唔好同劇情／彈窗／其他提示疊埋）=================
static var _notes: Array = []
static var _note_t := -99.0
const NOTE_GAP := 3.0   # 等上一個提示收埋先出下一個（唔好兩張疊住）
static func _note(kind: String, text: String) -> void: _notes.append([kind, text])
static func notes_left() -> int: return _notes.size()
static func _busy() -> bool:
	if J.t(J.mc(J.G.get("Story"), "busy", [])): return true
	var UI = J.G.get("UI")
	return UI != null and J.t(J.mc(UI, "modalOpen", []))
static func flush_notes() -> void:
	if _notes.is_empty() or _busy(): return
	var now = Time.get_ticks_msec() / 1000.0
	if now - _note_t < NOTE_GAP: return
	_note_t = now
	var n = _notes.pop_front()
	if n[0] == "banner": _banner(n[1])
	else: J.mc(J.G.get("Fx"), "toast", [n[1]])

# ================= 睡著的名鬼 =================
static func _sleeper() -> void:
	var r = st()
	if J.t(r.get("sleeper")): return
	r["sleeper"] = 1.0
	var k: String = SLEEPER.k
	var GH = J.G.get("GHOSTS")
	var own = false
	for g in S().ghosts: if J.str(g.get("k")) == k: own = true
	if not (GH is Dictionary) or not GH.has(k) or own: return
	add_scenes()
	_snd("gong")
	var p = _pos("store")
	_float(p.x, p.y - 80, T("瓦礫下面有鼻鼾聲……", "瓦礫底下有鼾聲……"), "#c9a6ff")
	J.mc(J.G.get("Story"), "queue", [SLEEPER.scene, func(_t, _a): _join_direct(k); _emit("sleeper", k); return null])

# [rebuild3] 劇情直接入村：魂魄系統（soul_data）會攔 joinGhost，改成「送魂魄、去祭壇簽約」——
#   但挖出椰子鬼嗰陣祭壇仲係廢墟，玩家根本簽唔到，劇情又講咗佢「決定留低幫手」。所以學祭壇招降（summon）咁繞過攔截，再補返魂魄系統嘅記錄。
const SOUL_PATH := "res://game/soul/soul_data.gd"
static func _join_direct(k: String) -> void:
	var SD = load(SOUL_PATH) if ResourceLoader.exists(SOUL_PATH) else null
	if SD != null: SD.set("_bypass", true)
	J.cl(J.G.get("joinGhost"), null, [k])
	if SD == null: return
	SD.set("_bypass", false)
	var o = SD.st() if SD.has_method("st") else null
	var g = SD.ghost(k) if SD.has_method("ghost") else null
	if o is Dictionary and g != null:
		if o.get("got") is Dictionary: o.got[k] = 1.0
		if o.get("seen") is Dictionary: o.seen[k] = 1.0
		if o.get("rk") is Dictionary and o.rk.get(k) == null: o.rk[k] = 0.0
		if SD.has_method("apply_stats"): SD.apply_stats(g)

static func _tap_ruin(village, b: String) -> void:
	var bp = _pos(b)
	if fixing(b): _speed(b); return   # 搭緊棚：撳一下快 1 秒
	if not _turn(b):
		_float(bp.x, bp.y - 70, T("先修好%s", "先修好%s") % bname(_next_b()), "#e8d8b0"); return
	if not cleared(b):
		_float(bp.x, bp.y - 70, T("先撳周圍發光嘅雜物堆（剩 %d 堆）", "先點周圍發光的雜物堆（剩 %d 堆）") % left_of(b), "#e8d8b0"); return
	var c: Dictionary = COST[b]
	for k in c:
		if J.num(S().res.get(k, 0)) < J.num(c[k]):
			var RN = J.G.get("RES_NAMES")
			_float(bp.x, bp.y - 70, T("修復要 %s %d（而家 %d）", "修復需要 %s %d（現有 %d）") % [str(RN.get(k, k)) if RN is Dictionary else k, int(c[k]), int(J.num(S().res.get(k, 0)))], "#ff9a9a")
			return
	for k in c: S().res[k] = J.num(S().res[k]) - J.num(c[k])
	st().fix[b] = J.now() / 1000.0 + FIX_SEC
	_snd("build")
	_float(bp.x, bp.y - 70, T("搭棚修復中…", "搭棚修復中…"), "#ffe9a8")
	if village != null: J.mc(village, "walkTo", [bp.x + 30, bp.y + 6, null])

static func _turn(b: String) -> bool: return _next_b() == b
static func _next_b() -> String:
	for b in ORDER: if not is_open(b): return b
	return ""

# ================= 每 0.5 秒（Quest.check） =================
static func tick() -> void:
	flush_notes()
	_lit_check()
	if not active(): return
	_costs()
	guard()
	var f: Dictionary = st().fix
	for b in f.keys():
		if fix_left(b) <= 0: _open(b)

static func holds(k: String) -> bool: return active() and k in ALL and not is_open(k)

# 荒村期間：ORDER 未開張一律 0（mv_bridge.sync 會拉鬼宅，已跳過 holds；呢度係保險）；
#   LATER 有其他路徑（冇經 build_hook）起咗 → 當開張（唔扣返、唔重複搭棚）
static func guard() -> void:
	var s = S(); var op = st().get("open", {})
	for b in ALL:
		if J.t(op.get(b)) or fixing(b): continue
		if J.num(s.bld.get(b, 0)) == 0.0: continue
		if b in ORDER: s.bld[b] = 0.0
		else: op[b] = 1.0; _emit("open", b)
	for b in st().get("fix", {}): if not (b in ORDER) and J.num(s.bld.get(b, 0)) != 0.0: s.bld[b] = 0.0

static var _cost0 := {}
static func _costs() -> void:   # 荒村存檔：後段修復費（只改一次；存原值）
	var B = J.G.get("BUILDINGS")
	if not (B is Dictionary): return
	for b in LATER_COST:
		if B.get(b) is Dictionary and B[b].get("build") != LATER_COST[b]:
			if not _cost0.has(b): _cost0[b] = B[b].get("build")
			B[b]["build"] = LATER_COST[b].duplicate()

static func _lit_check() -> void:   # 全村 10 棟開張：全村點燈（一次）
	if not ever() or all_lit(): return
	if vitality() < 1.0: return
	st()["lit"] = 1.0
	_snd("gong"); _note("banner", T("全村點燈！落魄村活返嚟喇！", "全村點燈！落魄村活過來了！"))
	_emit("lit", null)

static func _open(b: String) -> void:
	var s = S(); var r = st()
	r.fix.erase(b); r.open[b] = 1.0
	s.bld[b] = maxf(1.0, J.num(s.bld.get(b, 0)))
	_snd("levelUp")
	_note("banner", T("%s 重開！", "%s 重新開張！") % bname(b))
	var bp = _pos(b)
	_float(bp.x, bp.y - 120, "✦ ✦ ✦", "#ffd54a")
	J.cl(J.G.get("gainExp"), null, [15.0])
	_emit("open", b)
	if b in ORDER and _next_b() == "": r["done"] = true; _note("banner", T("荒村重建第一步完成！", "荒村重建第一步完成！"))
	J.mc(J.G.get("Quest"), "check", [])
	J.mc(J.G.get("UI"), "refresh", [])

# ================= 虛擬任務 =================
static func cur_q():
	if not on(): return null
	var b = _next_b()
	if b == "": return null
	if not cleared(b):
		var n = PILES[b].size()
		return {"t": "rb_clear", "b": b, "n": float(n), "rb": true, "go": b, "text": T("清理%s周圍：撳發光嘅雜物堆", "清理%s周圍：點發光的雜物堆") % bname(b), "r": {"exp": 8.0}}
	return {"t": "rb_fix", "b": b, "n": 1.0, "rb": true, "go": b, "text": T("修復%s（撳廢墟）", "修復%s（點廢墟）") % bname(b), "r": {"exp": 15.0}}

# ================= [p59] 新手指示：荒村步驟嘅「要撳邊樣」同「點講」（任務條、手指、金框、箭頭同一個目標） =================
# 修復缺料：{k, have, need}；唔缺＝{}
static func lack(b: String) -> Dictionary:
	var c: Dictionary = COST.get(b, {})
	for k in c:
		var h = J.num(S().res.get(k, 0))
		if h < J.num(c[k]): return {"k": k, "have": h, "need": J.num(c[k])}
	return {}
static func _later_build(q) -> String:   # 舊主線「起 X」（X 係荒村後段建築、未開張）→ X；否則 ""
	if not (q is Dictionary) or str(q.get("t", "")) != "build" or not active(): return ""
	var b = str(q.get("b", ""))
	return b if b in LATER and not is_open(b) else ""
static func _pile_of(b: String):   # 呢棟仲未清嘅第一堆
	for e in piles(): if str(e.b) == b: return e
	return null
static func _pile_drop(res: String):   # 掉某種資源嘅雜物堆（任何一棟）
	for e in piles(): if str(DROP.get(e.kind, ["", 0, 0])[0]) == res: return e
	return null
static func _tree():   # 仲有木嘅槐樹（冇就 null）
	var TP = J.G.get("TREE_POS"); var s = S()
	if not (TP is Array) or not (s.get("trees") is Array): return null
	for j in mini(TP.size(), s.trees.size()):
		if J.num(s.trees[j]) > 0: return Vector2(J.num(TP[j][0]), J.num(TP[j][1]))
	return null
# 目標：{p: Vector2（世界座標落腳點）, kind: pile／bld／tree}；唔關荒村事＝{}
static func target(q) -> Dictionary:
	if not (q is Dictionary): return {}
	var t = str(q.get("t", "")); var b = str(q.get("b", ""))
	if t == "rb_clear":
		var e = _pile_of(b)
		return {"p": e.p, "kind": "pile"} if e != null else {"p": _pos(b), "kind": "bld"}
	if t == "rb_fix":
		if fixing(b) or is_open(b): return {"p": _pos(b), "kind": "bld"}
		var l = lack(b)
		if not l.is_empty():
			if str(l.k) == "wood":
				var tp = _tree()
				if tp != null: return {"p": tp, "kind": "tree"}
			var e2 = _pile_drop(str(l.k))
			if e2 != null: return {"p": e2.p, "kind": "pile"}
		return {"p": _pos(b), "kind": "bld"}
	var lb = _later_build(q)
	if lb != "" and not cleared(lb) and not fixing(lb):
		var e3 = _pile_of(lb)
		if e3 != null: return {"p": e3.p, "kind": "pile"}
	return {}
static func _res_name(k: String) -> String:
	var RN = J.G.get("RES_NAMES")
	return str(RN.get(k, k)) if RN is Dictionary else k
static func _cost_txt(b: String) -> String:
	var c: Dictionary = COST.get(b, {})
	if c.is_empty(): return T("唔使材料", "不需材料")
	var a = []
	for k in c: a.append("%s %d" % [_res_name(k), int(c[k])])
	return LocF.join(a)
# 說明（最多 2 行，每行 ≤ 18 字）；唔關荒村事＝""
static func tip(q) -> String:
	if not (q is Dictionary): return ""
	var t = str(q.get("t", "")); var b = str(q.get("b", ""))
	if t == "rb_clear":
		var n = PILES[b].size()
		return T("撳金框入面發光嘅雜物堆，每堆撳 3 下\n已清 %d／%d 堆，清晒就修得%s", "點金框裡發光的雜物堆，每堆點 3 下\n已清 %d／%d 堆，清完就能修復%s") % [n - left_of(b), n, bname(b)]
	if t == "rb_fix":
		if fixing(b): return T("搭緊棚修%s：撳棚架快啲\n仲有 %d 秒", "正在搭棚修%s：點棚架加快\n還要 %d 秒") % [bname(b), ceili(fix_left(b))]
		var l = lack(b)
		if not l.is_empty():
			var tg = target(q); var kd = str(tg.get("kind", ""))
			var where = T("先去斬槐樹（金框嗰棵）", "先去砍槐樹（金框那棵）") if kd == "tree" else (T("撳金框嗰堆雜物搵返", "點金框那堆雜物來湊") if kd == "pile" else T("繼續清雜物、做貨搵返", "繼續清雜物、做貨來湊"))
			return T("修%s要%s %d（而家 %d）\n%s", "修%s需要%s %d（現有 %d）\n%s") % [bname(b), _res_name(str(l.k)), int(l.need), int(l.have), where]
		return T("撳金框入面嘅%s廢墟，開始修復\n要：%s", "點金框裡的%s廢墟，開始修復\n需要：%s") % [bname(b), _cost_txt(b)]
	var lb = _later_build(q)
	if lb != "":
		if fixing(lb): return T("搭緊棚起%s：撳棚架快啲\n仲有 %d 秒", "正在搭棚蓋%s：點棚架加快\n還要 %d 秒") % [bname(lb), ceili(fix_left(lb))]
		if not cleared(lb):
			var n2 = PILES[lb].size()
			return T("先清%s周圍發光嘅雜物堆（每堆 3 下）\n已清 %d／%d 堆", "先清%s周圍發光的雜物堆（每堆 3 下）\n已清 %d／%d 堆") % [bname(lb), n2 - left_of(lb), n2]
	return ""

static func progress(q) -> Array:
	var t = str(J.gp(q, "t"))
	if t == "rb_clear":
		var b = str(q.b); var n = PILES[b].size()
		return [float(n - left_of(b)), float(n)]
	if t == "rb_fix":
		return [1.0 if is_open(str(q.b)) else 0.0, 1.0]
	return []

static func complete(q) -> void:
	var txt = J.str(J.cl(J.G.get("give"), null, [q.get("r", {})]))
	_snd("coin")
	J.mc(J.G.get("Fx"), "toast", [T("任務完成：%s<br><b>%s</b>", "任務完成：%s<br><b>%s</b>") % [str(q.text), txt]])
	J.cl(J.G.get("save"), null, [])
	J.mc(J.G.get("UI"), "refresh", [])

# [p64] 升級解鎖對白：荒村存檔入面 5 級（嚇人訓練班係要修嘅廢墟）、6 級（化寶爐早已修好）要改講法；舊存檔照舊（回 null）
static func level_unlock(lv: int, u):
	if not ever() or not (u is Dictionary): return null
	if lv == 5:
		return {"name": u.get("name", ""), "desc": T("行得快啲；嚇人訓練班嘅廢墟修得喇", "移動速度提升；可以修復嚇人訓練班"), "lines": [
			["系統", T("【練壞跑步機】：飄移速度提升！嚇人訓練班嗰堆廢墟都修得喇——清走周圍雜物就開得工～", "【練壞跑步機】：飄移速度提升！嚇人訓練班的廢墟也能修了——清掉周圍的雜物就能動工～")],
			["阿福", T("我生前 gym 會籍供咗三年，一次都冇去過。", "我生前 gym 會籍繳了三年，一次都沒去過。")]]}
	if lv == 6:
		return {"name": u.get("name", ""), "desc": T("陽間包裹入面嘅冥幣，跟村長等級多少少", "陽間包裹裡的冥幣，隨村長等級多一點"), "lines": [
			["系統", T("【一指點金】：化寶爐親早就修好咗喇～今次嘅升級獎勵係……陽間包裹入面嘅冥幣，跟村長等級加多少少！", "【一指點金】：化寶爐親早就修好了～這次的升級獎勵是……陽間包裹裡的冥幣，跟著村長等級加一點點！")],
			["阿福", T("即係人工加咗兩蚊。", "就是加薪兩塊錢。")],
			["系統", T("係「調整薪酬結構」呀親～", "是「優化薪酬結構」哦親～")]]}
	return null

# ================= 畫（nv_village._sync_statics 叫） =================
const PCOL := {"weed": Color("#3d4a2a"), "rubble": Color("#5a5048"), "coffin": Color("#5a3a24"), "paper": Color("#8a7a5a"), "lantern": Color("#8a2a22")}
static func statics(nv) -> void:
	if not active(): return
	guard()
	var cb = cur_b()
	for e in piles():
		var ee = e; var hot = str(e.b) == cb
		nv._static("rb_" + str(e.id), (e.p as Vector2).y, [e.left, hot], true, func(ctx): draw_pile(ctx, ee, nv.t, hot))
	var now = Time.get_ticks_msec()
	for id in _gone.keys():
		var g = _gone[id]
		if now - int(g.t) > 600: _gone.erase(id); nv._static("rbg_" + id, (g.p as Vector2).y, 0, false, func(_c): pass); continue
		nv._static("rbg_" + id, (g.p as Vector2).y, now, true, func(ctx): _draw_puff(ctx, g.p, float(now - int(g.t)) / 600.0))
	for b in ALL:
		if fixing(b):
			var bp = _pos(b); var tot = FIX_SEC if b in ORDER else FIX_SEC_LATER
			nv._static("rbf_" + b, bp.y + 2, [int(fix_left(b) * 4)], true, func(ctx): draw_scaffold(ctx, bp, fix_left(b) / tot))

# [p59] 每堆雜物：用過審前景素材（雜草／碎石／泥堆／爛木），獨立一個、睇得見；
#   而家要清嗰棟（hot）嘅：腳底金色呼吸光圈＋頭頂閃光掌印＋剩幾下（3 粒點）；撳中會震；清完塵煙散開
const PILE_SPR := {"weed": ["fg_g1", "fg_g2", "fg_g3", "fg_g4"], "rubble": ["fg_r1", "fg_r2", "fg_r3", "fg_r4"], "coffin": ["zp_woodpile"], "paper": ["fg_d1", "fg_d2", "fg_d3", "fg_d4"], "lantern": ["fg_r2", "fg_r4"]}
const PILE_W := 70.0
static var _hit_t := {}
static var _gone := {}
static var _ptex := {}
static func cur_b() -> String:   # 而家任務要清嗰棟（荒村四棟；後段「起 X」；[p64] 考核要嘅建築、任務 go 指住未開張嘅建築）
	var q = J.mc(J.G.get("Quest"), "cur", [])
	return focus_b(q)
static func focus_b(q) -> String:
	if not (q is Dictionary) or not active(): return ""
	var t = str(q.get("t", ""))
	if t == "rb_clear" or t == "rb_fix": return str(q.b)
	var lb = _later_build(q)
	if lb != "": return lb
	if t == "kpi": return str(load("res://game/kpi/kpi_data.gd").target_b())
	var go = str(q.get("go", ""))
	if go in ALL and not is_open(go): return go
	return ""
# [p64] 任何「要去某棟（未開張）」嘅目標：搭緊棚／清晒＝建築本身；未清＝下一堆雜物
static var last_kind := ""   # questTarget 最後一次指住咩（pile／bld／tree／zone）：箭頭高度用
static func target_bld(b: String) -> Dictionary:
	var bp = _pos(b)
	if bp == Vector2.ZERO: return {}
	if not active() or not (b in ALL) or is_open(b) or fixing(b) or cleared(b): return {"p": bp, "kind": "bld"}
	var e = _pile_of(b)
	return {"p": e.p, "kind": "pile"} if e != null else {"p": bp, "kind": "bld"}
# [p64] 下一棟可以修嘅後段建築（「修好建築 N 棟」考核用）：搭緊棚＞清咗一半＞排頭；要已解鎖
static func next_later() -> String:
	var ok := []
	for b in LATER:
		if is_open(b): continue
		if not J.t(J.cl(J.G.get("bldUnlocked"), null, [b])): continue
		ok.append(b)
	for b in ok: if fixing(b): return b
	for b in ok: if left_of(b) < PILES[b].size(): return b
	return ok[0] if not ok.is_empty() else ""
static func _pile_tex(e: Dictionary):
	var a: Array = PILE_SPR.get(str(e.kind), [])
	if a.is_empty(): return null
	var i = int(str(e.id).get_slice("_", 1)) if str(e.id).contains("_") else 0
	var key = str(a[(i + str(e.b).length()) % a.size()])
	if Spr.ok(key): return Spr.get_tex(key)
	if not _ptex.has(key):   # fg_* 唔喺 spr 清單（Art.fg 都係咁直接載）
		var pth = "res://assets/spr/%s.webp" % key
		_ptex[key] = load(pth) if ResourceLoader.exists(pth) else null
	return _ptex[key]
static func _pile_size(e: Dictionary) -> Vector2:
	var tex = _pile_tex(e)
	var w = PILE_W
	return Vector2(w, w * float(tex.get_height()) / float(tex.get_width())) if tex != null else Vector2(w, 28.0)
# 撳得中嘅範圍（世界座標）：圖嘅範圍再大少少
static func pile_rect(e: Dictionary) -> Rect2:
	var sz = _pile_size(e); var p: Vector2 = e.p
	return Rect2(p.x - sz.x / 2, p.y - sz.y + 4, sz.x, sz.y).grow(6)
static func draw_pile(ctx: Ctx, e: Dictionary, tt: float, hot: bool, glow := true, gk := 1.0) -> void:
	var p: Vector2 = e.p; var left = int(e.left)
	var slow = 0.5 + 0.5 * sin(tt * 1.6 + float(str(e.id).hash() % 5))
	var dt = float(Time.get_ticks_msec() - int(_hit_t.get(str(e.id), -99999))) / 1000.0
	var shake = sin(dt * 60.0) * 3.0 * (1.0 - dt / 0.3) if dt < 0.3 else 0.0
	var pulse = 0.5 + 0.5 * sin(tt * 4.0 + float(str(e.id).hash() % 7))
	var tex = _pile_tex(e)
	var sz = _pile_size(e)
	if hot:   # 腳底呼吸光圈（淡金，唔遮住堆嘢）
		ctx.fillStyle = "rgba(255,216,74,%.2f)" % (0.10 + 0.12 * pulse); ctx.beginPath(); ctx.ellipse(p.x, p.y + 1, sz.x * 0.55 + 4 * pulse, 12 + 2 * pulse, 0, 0, TAU); ctx.fill()
		ctx.strokeStyle = "rgba(255,226,110,%.2f)" % (0.6 + 0.4 * pulse); ctx.lineWidth = 2.4; ctx.beginPath(); ctx.ellipse(p.x, p.y + 1, sz.x * 0.55 + 4 * pulse, 12 + 2 * pulse, 0, 0, TAU); ctx.stroke()
	if tex != null:
		var r = Rect2(p.x - sz.x / 2 + shake, p.y - sz.y + 4, sz.x, sz.y)
		ctx.ci.draw_set_transform_matrix(ctx.T)
		if hot or glow:   # 金色描邊發光（夜晚都睇得清輪廓）；[p64] 其他未清雜物：淡淡一層、慢慢呼吸（唔閃）
			var gc = Color(1.0, 0.86, 0.35, 0.35 + 0.35 * pulse) if hot else Color(1.0, 0.86, 0.4, minf(0.7, (0.16 + 0.08 * slow) * gk))
			for d in [Vector2(-2, 0), Vector2(2, 0), Vector2(0, -2), Vector2(0, 2), Vector2(-1.5, -1.5), Vector2(1.5, -1.5)]:
				ctx.ci.draw_texture_rect(tex, Rect2(r.position + d, r.size), false, Color(gc.r * 4.0, gc.g * 4.0, gc.b * 4.0, gc.a))
		var br = 1.35 if hot else ((1.2 + 0.1 * (gk - 1.0)) if glow else 1.1)   # 提亮：唔好同夜色地面撈埋
		ctx.ci.draw_texture_rect(tex, r, false, ctx._mod() * Color(br, br, br * 0.95, 1.0))
		ctx.ci.draw_set_transform_matrix(Transform2D.IDENTITY)
	else:
		_pile_fallback(ctx, str(e.kind), p + Vector2(shake, 0), left)
	if hot:   # 頭頂閃光＋剩幾下
		var top = p.y - sz.y - 4
		var gy = top - 10.0 - 4.0 * pulse
		ctx.fillStyle = "rgba(255,236,150,%.2f)" % (0.6 + 0.4 * pulse)
		var sr = 9.0 + 3.0 * pulse   # 四角閃光
		ctx.beginPath(); ctx.moveTo(p.x, gy - 7 - sr); ctx.lineTo(p.x + 3, gy - 7); ctx.lineTo(p.x, gy - 7 + sr); ctx.lineTo(p.x - 3, gy - 7); ctx.closePath(); ctx.fill()
		ctx.beginPath(); ctx.moveTo(p.x - sr, gy - 7); ctx.lineTo(p.x, gy - 10); ctx.lineTo(p.x + sr, gy - 7); ctx.lineTo(p.x, gy - 4); ctx.closePath(); ctx.fill()
		for k in HITS:   # 3 粒點：實心＝仲要撳
			var dx = (k - (HITS - 1) / 2.0) * 9.0
			ctx.fillStyle = "#ffd54a" if k < left else "rgba(40,30,20,.55)"
			ctx.beginPath(); ctx.arc(p.x + dx, top + 8, 3.2, 0, TAU); ctx.fill()
			ctx.strokeStyle = "#3a2400"; ctx.lineWidth = 1.0; ctx.beginPath(); ctx.arc(p.x + dx, top + 8, 3.2, 0, TAU); ctx.stroke()
static func _draw_puff(ctx: Ctx, p: Vector2, f: float) -> void:   # 清完：塵煙散開
	for k in 7:
		var a = k * TAU / 7.0
		var r = 6.0 + 26.0 * f
		ctx.fillStyle = "rgba(200,180,140,%.2f)" % (0.55 * (1.0 - f))
		ctx.beginPath(); ctx.arc(p.x + cos(a) * r, p.y - 10 + sin(a) * r * 0.45, 7.0 * (1.0 - f * 0.5), 0, TAU); ctx.fill()
static func _pile_fallback(ctx: Ctx, kind: String, p: Vector2, left: int) -> void:
	var k = 0.55 + 0.15 * left
	var c: Color = PCOL.get(kind, Color("#555"))
	ctx.fillStyle = "rgba(0,0,0,.28)"; ctx.beginPath(); ctx.ellipse(p.x, p.y + 2, 20 * k, 6 * k, 0, 0, TAU); ctx.fill()
	ctx.fillStyle = "#" + c.to_html(false); ctx.beginPath(); ctx.ellipse(p.x, p.y - 6 * k, 18 * k, 11 * k, 0, 0, TAU); ctx.fill()
	ctx.fillStyle = "#" + c.lightened(0.25).to_html(false); ctx.beginPath(); ctx.ellipse(p.x - 5 * k, p.y - 11 * k, 9 * k, 6 * k, 0, 0, TAU); ctx.fill()
	ctx.strokeStyle = "#" + c.darkened(0.35).to_html(false); ctx.lineWidth = 1.6
	for i in 5:
		var a = -2.5 + i * 0.5
		ctx.beginPath(); ctx.moveTo(p.x + (i - 2) * 6 * k, p.y - 6 * k); ctx.lineTo(p.x + (i - 2) * 6 * k + cos(a) * 10 * k, p.y - 6 * k + sin(a) * 12 * k); ctx.stroke()

static func _fix_b(bp: Vector2) -> String:
	for b in ALL: if _pos(b) == bp: return b
	return ""
static func draw_scaffold(ctx: Ctx, bp: Vector2, frac: float) -> void:
	var key = _fix_b(bp) + "_repair"   # 美術 B 組：修復中（竹棚＋帆布）
	if Spr.ok(key):
		var b = _fix_b(bp); var w = float(Art.BW.get(b, 100)); var sd = ALL.find(b) + 3
		Art.seat(ctx, bp.x, bp.y + 1, w, sd)   # [rebuild2] 同完成版一樣接地：泥地、後景、斜投影、前景（加木料磚堆）
		Art.seat_back(ctx, bp.x, bp.y + 1, w, sd)
		Art.cast(ctx, key, bp.x, bp.y + 2, w)
		Art.put(ctx, key, bp.x, bp.y + 6, w)
		Art.scaffold_front(ctx, bp.x, bp.y + 1, w, sd)
	else:
		ctx.strokeStyle = "#a07a4a"; ctx.lineWidth = 3
		for i in 4:
			var x = bp.x - 45 + i * 30
			ctx.beginPath(); ctx.moveTo(x, bp.y + 4); ctx.lineTo(x, bp.y - 90); ctx.stroke()
		for j in 3:
			var y = bp.y - 20 - j * 30
			ctx.beginPath(); ctx.moveTo(bp.x - 50, y); ctx.lineTo(bp.x + 50, y); ctx.stroke()
	# 進度條
	ctx.fillStyle = "rgba(20,12,8,.8)"; ctx.fillRect(bp.x - 34, bp.y - 108, 68, 8)
	ctx.fillStyle = "#ffd54a"; ctx.fillRect(bp.x - 33, bp.y - 107, 66 * clampf(1.0 - frac, 0, 1), 6)

# ================= 開場劇情接口（佔位；文案組 story_v1.md 交咗再換文本） =================
const SC := {
	"rb_op_hall": {"style": "story", "bg": "hq", "lines": [["白無常", "（佔位）到喇，老細喺入面等緊你。", "（佔位）到了，老闆在裡面等你。"]]},
	"rb_op_soup": {"style": "story", "bg": "road", "lines": [["孟婆", "（佔位）飲咗碗湯先，乖。", "（佔位）先把這碗湯喝了，乖。"]]},
	"rb_op_exile": {"style": "story", "bg": "hq", "lines": [["地府老闆", "（佔位）你咁鍾意揀飲揀食，就去落魄村做村長！", "（佔位）你這麼挑嘴，就去落魄村當村長！"]]},
	"rb_op_arrive": {"style": "story", "bg": "village", "lines": [["旁白", "（佔位）落魄村……全村都係廢墟。", "（佔位）落魄村……整條村都是廢墟。"]]},
	"rb_sleeper": {"style": "talk", "bg": "village", "lines": [
		["旁白", "瓦礫下面傳嚟一陣鼻鼾聲。", "瓦礫底下傳來一陣鼾聲。"],
		["椰子砸死鬼", "……唔好嘈，俾我瞓多五分鐘。", "……別吵，讓我再睡五分鐘。"],
		["阿福", "你喺度瞓咗幾耐？", "你在這裡睡了多久？"],
		["椰子砸死鬼", "由個椰子跌落嚟嗰陣開始。", "從那顆椰子掉下來的時候開始。"],
		["阿福", "村子要重建，你識做啲咩？", "村子要重建，你會做什麼？"],
		["椰子砸死鬼", "瞓覺。仲有，揀邊棵樹底下最唔安全。", "睡覺。還有，分辨哪棵樹底下最不安全。"],
		["旁白", "椰子砸死鬼伸咗個懶腰，決定留低幫手。", "椰子砸死鬼伸了個懶腰，決定留下來幫忙。"]]},
}
static var _scn_done := false
static func add_scenes() -> void:
	if _scn_done: return
	_scn_done = true
	var SCN = DB.D.get("SCENES"); var JS = J.G.get("SCENES")
	var ZH = DB.D.get("LANG_ZH")
	if not (ZH is Dictionary): ZH = {}; DB.D["LANG_ZH"] = ZH
	var add = {}
	for id in SC:
		var src: Dictionary = SC[id]
		var lines = []
		for l in src.lines:
			lines.append([l[0], l[1]]); add[l[1]] = l[2]
			if not ZH.has(l[1]): ZH[l[1]] = l[2]
		var sc = {"style": src.style, "bg": src.get("bg", "village"), "lines": lines}
		if SCN is Dictionary and not SCN.has(id): SCN[id] = sc
		if JS is Dictionary and JS != SCN and not JS.has(id): JS[id] = sc.duplicate(true)
	var LANG = J.G.get("LANG")
	if LANG != null: J.mc(LANG, "add", [add])

# 序章睇完（prologue_sys）之後，未入荒村前播開場四段（只播一次）
static var _op_q := false
static func opening_due() -> bool:
	if not on() or _op_q: return false
	var s = S(); var seen = s.get("seen", {})
	# [opening] 正式劇本已入序章（name_card 開場列表：op2_*／opf2_* 喺 prologue_sys 之前），睇過就唔再播佔位四段
	if J.t(J.gp(seen, "op2_arrive")) or J.t(J.gp(seen, "opf2_arrive")): return false
	var ids = J.G.get("rb_opening") if J.G.get("rb_opening") is Array and not (J.G.get("rb_opening") as Array).is_empty() else OPENING
	return J.t(J.gp(seen, "prologue_sys")) and not J.t(J.gp(seen, str(ids.back())))
static func queue_opening() -> void:
	add_scenes(); _op_q = true
	var St = J.G.get("Story")
	var ids = J.G.get("rb_opening") if J.G.get("rb_opening") is Array else OPENING
	for id in ids: J.mc(St, "queue", [id])
