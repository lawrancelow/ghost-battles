# [kpi] 區域 KPI 閘門（大排檔前大更新）：資料＋狀態＋規則。全部 static；冇 class_name、冇 autoload（熱更新規矩）
#   const KG = preload("res://game/kpi/kpi_data.gd")
# 資料：data/nat/kpi.json（tools/kpi_build.py 由文案劇本產生）。maps["<ci>"].gates = 按次序嘅考核閘門。
# 狀態：S.kpi = {"v":1, "on":bool, "g":{"<ci>:<gid>":{st,left,mods,skip,add,bribed,ok,stolen,bryan,rebribe,started}},
#               "carry_plus":0.0（拍照：下一區 +10%）, "disc":0.0, "ok_n":{boss:true}, "honest":n}
#
# 規則（設計 4.1–4.3，懲罰定「中」）：
#   閘門按次序：上一個達標，下一個先 active。資源區閘門要該區已介紹（ZD.revealed）先 active。
#   開考核（第一次撳考核牌，播「巡查」）先開始倒數 left 秒；倒數只計遊戲開住嘅時間。
#   全部指標達標 → 交考核 → 播「達標」→ 開區（zone:X → ZD.set_owned＋zone_cap 劇情；flag:X → is_open）
#   賄賂（每區一次）：牛頭收名牌（名錶／跑車）、馬面收食物（點心）
#     點心→馬面：最差嗰項指標 -20%；點心→牛頭：-10%（送錯減半）
#     名錶→牛頭：最差嗰項免考；風險 20% 馬面拍照存證 → 下一區 KPI +10%
#     跑車→牛頭：全部指標 -40%；風險 30% 老闆撞破 → 禮物充公、該區抓包後果（kpi.json caught）、下次賄賂半價
#     名牌（名錶／跑車）→馬面：失敗，禮物退回，該區 fail_add 加 KPI（同劇本台詞一致）
#     龐總（nobribe）：唔收賄賂，送包子只會記入誠信檔案
#   逾期（中）：Bryan 搶功 —— 拎走倉庫最多嗰樣資源 10%、村口掛「本月最佳員工：Bryan」橫幅、倒數重來；
#              達標時撕橫幅、追回被搶總數一半
#   開關：預設關（舊流程照舊）；vil2 新開局叫 enable()。GB_NOKPI 環境變數強制關。
#   後備指標（其他模組未登記時）：rebuilt＝村子建築 Lv≥1 數；named_hired／named_working＝名鬼數／有崗位名鬼數；
#     self_sufficient＝五種一級資源存量 ≥ 50 嘅種數
extends RefCounted

const PATH := "res://data/nat/kpi.json"
const VILLAGE_BLDS := ["house", "wood", "rice", "plank", "bun", "store", "home", "camp", "altar", "furnace"]
const STEAL_POOL := ["m_wood", "m_rice", "m_plank", "m_bamboo", "m_wellwater", "m_straw", "m_bao", "coins"]
const SELF_RES := ["m_wood", "m_rice", "m_bamboo", "m_wellwater", "m_straw"]
static var _D = null
static var _fns := {}        # 指標提供者：key → Callable() -> float（vil2／酒館登記）
static var _opens := []       # 開區回調：Callable(gid, opens)（vil2 登記：開酒館、開大排檔等）
static var rng_fn := Callable()   # 測試用：Callable() -> float（0..1）
static var _last_ms := -1
static var NEWS: Array = []   # 結果（UI 讀）：{kind, gid, ...}

static func D() -> Dictionary:
	if _D == null: reload()
	return _D
static func reload() -> void:
	var f = FileAccess.open(PATH, FileAccess.READ)
	var o = JSON.parse_string(f.get_as_text()) if f != null else null
	_D = o if o is Dictionary else {"maps": {}, "bribes": {}, "scenes": {}}
static func S():
	var s = J.G.get("S")
	return s if s is Dictionary else null
static func ZD(): return load("res://game/zone/zone_data.gd")
static func M(): return load("res://game/outpost/mat.gd")
static func ci() -> int: return ZD().ci()
static func zh() -> bool: return DB.lang != "yue"
static func _rand() -> float: return float(rng_fn.call()) if rng_fn.is_valid() else randf()

# ---------------- 開關／登記 ----------------
static func st():
	var s = S()
	if s == null: return null
	if not (s.get("kpi") is Dictionary): s["kpi"] = {"v": 1.0, "on": false, "g": {}, "carry_plus": 0.0, "disc": 0.0, "ok_n": {}, "honest": 0.0}
	var k = s.kpi
	for f in ["g", "ok_n"]: if not (k.get(f) is Dictionary): k[f] = {}
	return k
static func enable(on := true) -> void:
	var k = st()
	if k == null: return
	k["on"] = on
	if on: _migrate()
static func on_for(c: int) -> bool:
	if OS.has_environment("GB_NOKPI"): return false
	var k = st()
	if k == null or gates(c).is_empty(): return false
	if not J.t(k.get("on")) and _rb_on(): enable(true)   # 荒村開局存檔：自動開考核（vil2 唔使另外叫 enable）
	if J.t(k.get("on")): _hook()
	return J.t(k.get("on"))
static func RB(): return load("res://game/rebuild/rb.gd")
static func _rb_on() -> bool: return RB().active()   # 荒村存檔（GB_TEST 下要 S.rb.test＝1）
# 大排檔開關：KPI 開咗＝龐總總考核（flag:market）達標先開；冇 KPI ＝ 舊判斷（S.tav.stall／新手階段 ≥ 5）
static var _hooked := false
static func _hook() -> void:
	if _hooked: return
	_hooked = true
	J.G["stall_open_fn"] = Callable(load("res://game/kpi/kpi_data.gd"), "stall_open")
static func stall_open() -> bool:
	if on_for_quiet(): return is_open("market")
	var s = S()
	if s == null: return false
	var t = s.get("tav")
	if t is Dictionary and J.num(t.get("stall", 0)) > 0: return true
	return load("res://game/onboard/ob.gd").stage() >= 5
static func on_for_quiet() -> bool:   # 唔觸發 enable／hook（stall_open 內部用，避免遞歸）
	if OS.has_environment("GB_NOKPI"): return false
	var k = st()
	return k != null and J.t(k.get("on")) and not gates().is_empty()
static func on() -> bool: return on_for(ci())
static func register_metric(key: String, fn: Callable) -> void: _fns[key] = fn
static func on_open(fn: Callable) -> void: if not _opens.has(fn): _opens.append(fn)

# ---------------- 資料 ----------------
static func gates(c := -1) -> Array:
	var m = D().get("maps", {}).get(str(ci() if c < 0 else c))
	return m.get("gates", []) if m is Dictionary else []
static func gate(gid: String, c := -1) -> Dictionary:
	for g in gates(c): if str(g.id) == gid: return g
	return {}
static func gate_for_zone(zid: String, c := -1) -> String:
	for g in gates(c): if str(g.get("opens", "")) == "zone:" + zid: return str(g.id)
	return ""
static func bribe_def(tier: String) -> Dictionary: return D().get("bribes", {}).get(tier, {})
static func _k(gid: String, c := -1) -> String: return "%d:%s" % [ci() if c < 0 else c, gid]
static func gs(gid: String, c := -1) -> Dictionary:
	var k = st()
	if k == null: return {}
	var key = _k(gid, c)
	if not (k.g.get(key) is Dictionary):
		k.g[key] = {"ok": false, "started": false, "left": float(gate(gid, c).get("time", 1200)), "mods": {}, "skip": {}, "add": {}, "bribed": false, "stolen": {}, "bryan": 0.0, "rebribe": false, "plus": 0.0}
	var g = k.g[key]
	for f in ["mods", "skip", "add", "stolen"]: if not (g.get(f) is Dictionary): g[f] = {}
	return g

# ---------------- 狀態查詢（vil2／UI 用） ----------------
static func passed(gid: String, c := -1) -> bool: return J.t(gs(gid, c).get("ok"))
static func is_open(flag: String, c := -1) -> bool:   # flag:tavern／market／pang → 嗰個閘門達標未（KPI 關咗＝當開咗，舊流程照舊）
	if not on_for(ci() if c < 0 else c): return true
	for g in gates(c): if str(g.get("opens", "")) == "flag:" + flag: return passed(str(g.id), c)
	return true
static func active_gate(c := -1) -> String:   # 而家輪到邊個閘門（"" = 全部達標）
	for g in gates(c):
		if not passed(str(g.id), c): return str(g.id)
	return ""
static func active(gid: String, c := -1) -> bool:
	if not turn(gid, c): return false
	var op = str(gate(gid, c).get("opens", ""))
	if op.begins_with("zone:") and not ZD().revealed(op.substr(5), c): return false
	return true
# 輪到呢個閘門未（唔理有冇解霧）：上一個達標；第一個閘門要荒村核心四棟（鬼宅／伐木場／糯米田／化寶爐）修好先嚟巡查
static func turn(gid: String, c := -1) -> bool:
	if not on_for(ci() if c < 0 else c) or passed(gid, c) or active_gate(c) != gid: return false
	var gl = gates(c)
	if not gl.is_empty() and str(gl[0].id) == gid and _rb_on() and not _rb_core_done(): return false
	if rest_left(gid, c) > 0.0: return false   # [pace] 考核官「下季度先嚟」：上一段做完，自由經營一陣先到
	return true

# ---------------- [pace] 考核官休息期（老闆 11-29：考核唔好接連不斷） ----------------
# 第一位（陳不辦）：新手連串任務做完、任務條第一次轉做考核之後 REST_FIRST 秒；之後每位：上一位達標後 REST 秒。
# 已經開始咗嘅考核、舊存檔（冇記低時間）唔受影響；市集嘅甄好賣考核唔計（市集自己有節奏）。
const REST_FIRST := 180.0
const REST := 180.0
static var rest_force := false   # 測試：GB_TEST 下預設冇休息期（舊測試照舊），pace 測試開
static func _rest_on() -> bool: return rest_force or not OS.has_environment("GB_TEST")
static var t_add := 0.0   # 測試：快進時間（秒）
static func _now_s() -> float: return Time.get_unix_time_from_system() + t_add
static func rest_left(gid: String, c := -1) -> float:   # [p68 perf] 同一幀只計一次
	if c >= 0 or not _memo_ok(): return _rest_left(gid, c)
	var k = "rl:" + gid
	if not _dp_memo.has(k): _dp_memo[k] = _rest_left(gid, c)
	return _dp_memo[k]
static func _rest_left(gid: String, c := -1) -> float:
	if not _rest_on() or gid == "": return 0.0
	var g = gs(gid, c)
	if J.t(g.get("started")) or J.t(g.get("ok")): return 0.0
	var gd = gate(gid, c)
	if str(gd.get("boss", "")) == "zhen": return 0.0
	var gl = gates(c); var idx = -1
	for i in gl.size(): if str(gl[i].id) == gid: idx = i; break
	if idx < 0: return 0.0
	var from := 0.0; var need := REST
	if idx == 0:
		if not _rb_on() or not _rb_core_done(): return 0.0
		from = J.num(g.get("shown_at", 0.0)); need = REST_FIRST   # 由任務條第一次轉做呢個考核計（新手連串任務做完，先畀玩家自由玩一陣）
	else:
		from = J.num(gs(str(gl[idx - 1].id), c).get("at", 0.0))
		if from <= 0.0: return 0.0
		# [urg] 老闆 11-29 12:45：上一位考核完，要等新區發展到一定程度（DEV 條件）先開放下一位；做齊之後再隔 DEV_GAP 秒先到
		if not dev_met(gid, c): return maxf(1.0, need - (_now_s() - from))
		var mt = J.num(g.get("dev_at", 0.0))
		if mt <= 0.0: g["dev_at"] = _now_s(); mt = _now_s(); _save()
		return maxf(0.0, DEV_GAP - (_now_s() - mt))
	if from <= 0.0: return 0.0
	return maxf(0.0, need - (_now_s() - from))

# ---------------- [urg] 新區發展條件（下一位考核官幾時嚟） ----------------
# 鍵＝「下一位」考核嘅 id；條件同上一位開放嘅新區有關，亦係下一位考核要求嘅前置（唔要求未解鎖嘅嘢）
const DEV_GAP := 60.0
const DEV := {
	"B": {"zone": ["後山竹林", "後山竹林"], "need": [{"k": "post", "key": "b_bamboo", "n": 1, "l": ["竹林派鬼開工", "竹林派鬼開工"]}, {"k": "mat", "key": "m_bamboo", "n": 10, "l": ["後山竹", "後山竹"]}]},
	"tavern": {"zone": ["枯井巷", "枯井巷"], "need": [{"k": "post", "key": "b_well", "n": 1, "l": ["枯井派鬼打水", "枯井派鬼打水"]}, {"k": "mat", "key": "m_wellwater", "n": 8, "l": ["井水", "井水"]}]},
	"C": {"zone": ["陰間酒館", "陰間酒館"], "need": [{"k": "fn", "key": "named_hired", "n": 2, "l": ["名鬼", "名鬼"]}]},
	"final": {"zone": ["荒田禾稈場", "荒田禾稈場"], "need": [{"k": "post", "key": "b_straw", "n": 1, "l": ["禾稈場派鬼開工", "禾稈場派鬼開工"]}, {"k": "mat", "key": "m_straw", "n": 10, "l": ["禾稈", "禾稈"]}]},
	"market": {"zone": ["全村", "全村"], "need": [{"k": "fn", "key": "self_sufficient", "n": 3, "l": ["存夠 50 份嘅原料", "存夠 50 份的原料"]}]},
}
# [p68 perf] dev_prog 好重（掃鬼、掃加工廠、查區），而 active_gate／rest_left／bldUnlocked 每幀會叫幾百次
#   → 同一幀同一個 gid 只計一次（老闆 11-29 17:05 報 66 起明顯卡頓：發展期每幀叫 263 次 dev_prog）
#   測試如果同一幀內改咗狀態又即刻再問，要 memo_on = false 或者 memo_clear()
static var memo_on := not OS.has_environment("GB_TEST")   # 單元測試（同一幀改狀態即問）預設關；遊戲／一條龍／效能測試開
static var _dp_memo := {}
static var _dp_frame := -1
static func memo_clear() -> void: _dp_memo.clear()
static func _memo_ok() -> bool:
	if not memo_on: return false
	var f = Engine.get_process_frames()
	if f != _dp_frame: _dp_frame = f; _dp_memo.clear()
	return true
static func dev_prog(gid: String) -> Array:
	if not _memo_ok(): return _dev_prog(gid)
	var k = "dp:" + gid
	if not _dp_memo.has(k): _dp_memo[k] = _dev_prog(gid)
	return _dp_memo[k]
static func _dev_prog(gid: String) -> Array:   # [{l, cur, n, met, k, key}]
	var d = DEV.get(gid)
	if not (d is Dictionary): return []
	var o = []
	for nd in d.need:
		var cur := 0.0
		match str(nd.k):
			"post":
				for g in J.iter(S().get("ghosts")): if g is Dictionary and str(g.get("post", "")) == str(nd.key): cur += 1.0
			"mat": cur = M().amt(str(nd.key))
			"fn": cur = _metric(str(nd.key), "fn")
		o.append({"l": T(nd.l[0], nd.l[1]), "cur": cur, "n": float(nd.n), "met": cur >= float(nd.n) - 0.001, "k": str(nd.k), "key": str(nd.key)})
	# [p66] 下一位考核要嘅加工料（例如竹篾、竹紙）：出產建築要喺考核官嚟之前起好——
	#   之前考核官到咗先發現要升鬼宅→資源田 Lv3→起加工廠，20 分鐘根本做唔切（女主一條龍逾期）
	var CB = load("res://game/outpost/chain_bld.gd")
	for gn in gate(gid).get("need", []):
		if not (gn is Dictionary) or str(gn.get("kind", "")) != "mat": continue
		var mk = str(gn.get("key", ""))
		for b in CB.new_blds():
			if not CB.outs(b).has(mk) or CB.CF.is_field(b): continue
			if ZD().on():   # 未攻佔／未開嘅區唔要求（避免卡死）
				var zb = ZD().bid_zone(b)
				if zb != "" and not ZD().owned(zb): break
			var built = CB.lv(b) >= 1
			o.append({"l": T("起好「%s」（出%s）", "建好「%s」（出%s）") % [CB.bname(b), mname(mk)], "cur": 1.0 if built else 0.0, "n": 1.0, "met": built, "k": "make", "key": mk})
			break
	return o
# [p66] 名鬼指標（Dato' 冥「名鬼開工」）：有閒住嘅名鬼 → 帶去資源田派遣；冇 → 帶去陰間酒館招
static func fn_step(gid: String) -> Dictionary:
	var CB = load("res://game/outpost/chain_bld.gd")
	for p in progress(gid):
		if p.met or not (str(p.key) in ["named_hired", "named_working"]): continue
		var idle = false
		var GH = J.G.get("GHOSTS")
		for g in J.iter(S().get("ghosts")):
			if not (g is Dictionary) or str(g.get("k", "")) == "afu": continue
			var named = g.get("gen") is Dictionary or (GH is Dictionary and GH.has(str(g.get("k", ""))))
			if named and (g.get("post") == null or str(g.post) == ""): idle = true; break
		if str(p.key) == "named_working" and idle:
			for b in CB.new_blds():
				if CB.lv(b) >= 1 and CB.slots(b) > 0:
					var bp = _bpos(CB, b)
					if bp.x > -900: return {"p": bp, "why": T("有名鬼閒住：撳「%s」，揀佢撳「派遣」開工", "有名鬼閒著：點「%s」，選他按「派遣」開工") % CB.bname(b)}
		var ap = _bpos(CB, "altar")
		if ap.x > -900: return {"p": ap, "why": T("名鬼唔夠：去「陰間酒館」招多隻有名有姓嘅鬼", "名鬼不夠：去「陰間酒館」招一隻有名有姓的鬼")}
	return {}
# [p66] 發展期「起好加工廠」未做：帶路去要撳嗰度（鬼宅／資源田／加工廠）
static func dev_make_step(gid: String) -> Dictionary:
	if gid == "" or not dev_waiting(gid): return {}
	var CB = load("res://game/outpost/chain_bld.gd")
	for p in dev_prog(gid):
		if p.met or p.k != "make": continue
		for b in CB.new_blds():
			if CB.outs(b).has(p.key) and not CB.CF.is_field(b):
				var st = _step_for(CB, b, mname(p.key), 0)
				if not st.is_empty(): return st
	return {}
static func dev_met(gid: String, c := -1) -> bool:
	for p in dev_prog(gid): if not p.met: return false
	return true
static func dev_hint(gid: String) -> String:   # [p69] 撳「前往」先講：點樣令新區旺起嚟（唔數、唔提考核官）
	var parts = []
	for p in dev_prog(gid): if not p.met: parts.append(str(p.l))
	if parts.is_empty(): return T("新區已經好旺，等下就有消息", "新區已經很興旺，稍後就有消息")
	return T("想新區旺啲：%s", "想讓新區興旺：%s") % LocF.join(parts)
static func dev_waiting(gid: String) -> bool:   # 休息期而且新區發展未做齊
	if not DEV.has(gid) or not _rest_on(): return false
	var g = gs(gid)
	if J.t(g.get("started")) or J.t(g.get("ok")): return false
	var gl = gates(); var idx = -1
	for i in gl.size(): if str(gl[i].id) == gid: idx = i; break
	if idx <= 0 or not passed(str(gl[idx - 1].id)): return false
	return not dev_met(gid)
static func dev_target_field() -> String:   # 未做齊嘅第一項資源點（派鬼／採料）→ bid
	var gid = active_gate()
	if gid == "" or not dev_waiting(gid): return ""
	for p in dev_prog(gid):
		if p.met: continue
		if p.k == "post": return p.key
		if p.k == "mat":
			for nd in DEV[gid].need: if str(nd.k) == "post": return str(nd.key)
	return ""
static func rest_txt(gid: String) -> String:
	var who = str(gate(gid).get("boss_n", ""))
	var mins = int(round(J.num(gate(gid).get("time", 1200)) / 60.0))
	if dev_waiting(gid):   # [p69] 老闆 11-29 18:15：考核完係自由經營期，唔係下一個任務——唔列清單、唔數、唔提下一位考核官
		var d = DEV[gid]
		return T("自由經營：%s\n隨你經營，新區旺起嚟自然會有下文", "自由經營：%s\n隨你經營，新區興旺起來自然會有下文") % T(d.zone[0], d.zone[1])
	var m = int(ceil(rest_left(gid) / 60.0))
	var nd = []   # 下季度要乜：預告，畀玩家有目標慢慢準備
	for n in gate(gid).get("need", []): if n is Dictionary: nd.append("%s %d" % [str(n.get("label", "")), int(J.num(n.get("n", 0)))])
	return T("「%s」開完會約 %d 分鐘後嚟（到咗先開始計 %d 分鐘考核）\n要：%s", "「%s」開完會約 %d 分鐘後到（到了才開始計 %d 分鐘考核）\n要：%s") % [who, maxi(1, m), mins, LocF.join(nd)]
# [p61] 考核要求起嘅建築（例如陳不辦要「民宅可住」）：輪到呢個考核就當解鎖，唔使等舊主線任務（避免卡死）
static func wants_bld(id: String) -> bool:
	var gid = active_gate()
	if gid == "" or not (turn(gid) or rest_left(gid) > 0.0): return false   # [pace] 休息期都先開（玩家可以預先準備）
	for n in gate(gid).get("need", []):
		if n is Dictionary and str(n.get("kind", "")) == "bld" and str(n.get("key", "")) == id: return true
	return false
# [p64] 考核任務箭頭：未達標嘅「要起／要修」指標 → 嗰棟（或下一堆雜物）；其他 → 考核牌（門洞）
static func target_b() -> String:
	var gid = active_gate()
	if gid == "" or not (turn(gid) or rest_left(gid) > 0.0): return ""   # [pace] 休息期都指（預先準備）
	for p in progress(gid):
		if p.met: continue
		for nd in gate(gid).get("need", []):
			if str(nd.key) != str(p.key): continue
			if str(nd.kind) == "bld": return str(nd.key)
			if str(nd.key) == "rebuilt" and _rb_on():
				var b = RB().next_later()
				if b != "": return b
	return ""
static func map_target() -> Dictionary:
	var gid = active_gate()
	if gid == "": return {}
	var dms = dev_make_step(gid)   # [p66] 發展期要起加工廠：指去當下要撳嗰度
	var fb = dev_target_field()   # [urg] 發展新區：指去資源點木牌（撳開派鬼）
	if fb == "" and not dms.is_empty(): return {"p": dms.p, "kind": "bld"}
	if fb != "":
		var fd = ZD().field_def(fb)
		if fd.has("sign"): return {"p": Vector2(float(fd.sign[0]), float(fd.sign[1])), "kind": "zone", "bid": fb}
		var ns = load("res://game/outpost/chain_field.gd").nodes(fb)
		if ns.size(): return {"p": Vector2(float(ns[0].x), float(ns[0].y)), "kind": "zone", "bid": fb}
	if not turn(gid) and rest_left(gid) <= 0.0:   # 未輪到：指返荒村下一步（[pace] 休息期照指考核要嘅建築）
		var q = RB().cur_q()
		return RB().target(q) if q != null else {}
	var b = target_b()
	if b != "": return RB().target_bld(b)
	var mt = _mat_target(gid)   # [p64] 未達標材料：指出產嗰塊資源田／加工廠（已解霧先指）
	if not mt.is_empty(): return mt
	var op = str(gate(gid).get("opens", ""))
	if op.begins_with("zone:") and ZD().on():
		var zr = ZD().zrect(op.substr(5))   # 考核牌畫喺區中間（zone_view._kpi_fog：考核官頭像喺中心上 38、「點我考核」喺中心下 61）→ 箭頭指住考核官頭頂
		if zr.size != Vector2.ZERO: return {"p": zr.get_center() + Vector2(0, -70), "kind": "zone"}
	return {}
static func _mat_target(gid: String) -> Dictionary:
	var st = mat_step(gid)
	if st.is_empty(): return {}
	return {"p": st.p, "kind": "bld"}
# [p66] 未達標材料：一路追到玩家「而家要撳邊度」——出產建築未起 → 要升資源田 → 資源田等級頂咗鬼宅上限 → 去升鬼宅
#   回傳 {"b": 要撳嘅建築, "p": 位置, "why": 講俾玩家聽要做咩}；全部達標或者冇得做 → {}
static func mat_step(gid: String) -> Dictionary:
	var CB = load("res://game/outpost/chain_bld.gd")
	var fallback := {}
	for p in progress(gid):
		if p.met: continue
		var kind = ""
		for nd in gate(gid).get("need", []): if str(nd.key) == str(p.key): kind = str(nd.kind)
		if kind != "mat": continue
		var key = str(p.key); var mn = mname(key)
		var prod = ""
		for b in CB.new_blds():
			if CB.outs(b).has(key): prod = b; break
		if prod == "":   # [p70] 舊村子建築出嘅料（例如普通包子＝包子鋪 bun）：new_blds 冇佢，之前冇指路（糯婆考核）
			var ost = _old_step(CB, key, mn)
			if not ost.is_empty():
				if not J.t(ost.get("wait")): return ost
				if fallback.is_empty(): fallback = ost
			continue
		var st = _step_for(CB, prod, mn, 0)
		if st.is_empty(): continue
		if not J.t(st.get("wait")): return st   # 要玩家做嘢嘅步（升鬼宅／起加工廠）優先過「等出貨」
		if fallback.is_empty(): fallback = st
	return fallback
static func _old_step(CB, key: String, mn: String) -> Dictionary:
	for b in CB.defs():
		var d = CB.def(b); var od = str(d.get("old", ""))
		if od == "" or not CB.outs(b).has(key): continue
		var nm = CB.bname(b)
		var p = _bpos(CB, od)
		if p.x < -900:
			var POS = J.G.get("POS")
			if POS is Dictionary and POS.get(od) is Array: p = Vector2(J.num(POS[od][0]), J.num(POS[od][1]))
		if p.x < -900: return {}
		if CB.lv(b) < 1: return {"b": od, "p": p, "why": T("先修好「%s」，佢先出到%s", "先修好「%s」，它才能生產%s") % [nm, mn], "wait": false}
		if od in ["bun", "plank"]:   # [p72] 舊鋪有親手做：有料就叫玩家親手做先
			var src = "rice" if od == "bun" else "wood"
			if S().get("res") is Dictionary and J.num(S().res.get(src, 0)) >= 4.0:
				return {"b": od, "p": p, "why": T("撳「%s」→「做1份」親手做%s（想自動就派鬼）", "點「%s」→「做1份」親手做%s（想自動就派鬼）") % [nm, mn], "wait": false, "hand": true}
		var n = 0
		for g in J.iter(S().get("ghosts")): if g is Dictionary and str(g.get("post", "")) == od: n += 1
		if n == 0: return {"b": od, "p": p, "why": T("派鬼去「%s」做%s", "派鬼去「%s」生產%s") % [nm, mn], "wait": false}
		return {"b": od, "p": p, "why": T("「%s」做緊%s，等佢出貨", "「%s」正在生產%s，等它出貨") % [nm, mn], "wait": true}
	return {}
static func _bpos(CB, b: String) -> Vector2:
	if b == "house" or (_rb_on() and b in RB().ALL):
		var t = RB().target_bld(b)
		return t.p if t.has("p") else Vector2(-999, -999)
	return CB.pos(b)
static func _step_for(CB, b: String, mn: String, depth: int) -> Dictionary:
	if depth > 4: return {}
	var nm = CB.bname(b)
	if CB.lv(b) >= 1:
		var bp = _bpos(CB, b)
		if bp.x < -900: return {}
		var why = T("派鬼去「%s」做%s，等佢出貨", "派鬼去「%s」生產%s，等它出貨") % [nm, mn] if CB.workers(b).size() == 0 else T("「%s」做緊%s，等佢出貨就得", "「%s」正在生產%s，等它出貨就行") % [nm, mn]
		for ik in CB.ins(b):   # 加工：入料唔夠就追上一層
			if M().has_def(str(ik)) and M().amt(str(ik)) < 1.0:
				for pb in CB.new_blds():
					if CB.outs(pb).has(str(ik)):
						var up = _step_for(CB, pb, mname(str(ik)), depth + 1)
						if not up.is_empty(): return up
		if CB.has_method("can_hand") and CB.can_hand(b) and CB.hand_n(b) >= 1:   # [p72] 有料：第一步叫玩家親手做（派鬼係自動化）
			return {"b": b, "p": bp, "why": T("撳「%s」→「親手做」，即刻做到%s（想自動就派鬼）", "點「%s」→「親手做」，立即做出%s（想自動就派鬼）") % [nm, mn], "wait": false, "hand": true}
		return {"b": b, "p": bp, "why": why, "wait": CB.workers(b).size() > 0}
	if ZD().on():
		var zid = ZD().bid_zone(b)
		if zid != "" and not ZD().owned(zid): return {}
		var rq = ZD().shop_req(b)
		if not rq[0]:
			var rb = str(rq[1]); var need = int(rq[2])
			if CB.lv(rb) >= 1 and CB.lv(rb) >= CB.max_lv(rb):   # 資源田等級跟鬼宅：要先升鬼宅
				var hp = _bpos(CB, "house")
				if hp.x < -900: return {}
				return {"b": "house", "p": hp, "why": T("要%s就要起「%s」，佢要「%s」升到 Lv%d；資源田最高只可以升到鬼宅等級——先去升鬼宅", "要%s就要建「%s」，它要「%s」升到 Lv%d；資源田最高只能升到鬼宅等級——先去升鬼宅") % [mn, nm, CB.bname(rb), need]}
			var rp = _bpos(CB, rb)
			if rp.x < -900: return {}
			return {"b": rb, "p": rp, "why": T("要%s就要起「%s」：先將「%s」升到 Lv%d", "要%s就要建「%s」：先把「%s」升到 Lv%d") % [mn, nm, CB.bname(rb), need]}
	var bp2 = _bpos(CB, b)
	if bp2.x < -900: return {}
	return {"b": b, "p": bp2, "why": T("要%s：先起「%s」", "要%s：先建「%s」") % [mn, nm]}
static func _rb_core_done() -> bool:   # 荒村核心四棟（虛擬任務嗰四棟）全部開張
	for b in RB().ORDER: if not RB().is_open(str(b)): return false
	return true
# zone_data.cond_ok 用：KPI 開咗時，出村門外各區幾時解霧（null＝KPI 唔管，用 zones.json 原條件）
#   資源區（有閘門）：輪到佢考核或者已達標先解霧（霧上面寫考核官）
#   大排檔：龐總總考核達標先解；野外：大排檔開咗先照原條件解
static func reveal_rule(zid: String, ztype: String, c := -1):
	if not on_for(ci() if c < 0 else c): return null
	var gid = gate_for_zone(zid, c)
	if gid != "": return passed(gid, c) or turn(gid, c)
	if ztype == "market": return is_open("market", c)
	if ztype == "wild" and not is_open("market", c): return false
	return null

# ---------------- 虛擬任務（主線去到要用大排檔嘅任務、大排檔又未開：任務條改做「通過考核」） ----------------
const STALL_Q := ["sell", "guard", "stage"]
static func cur_q(main_q):
	if not on() or is_open("market"): return null
	var t = str(J.gp(main_q, "t")) if main_q is Dictionary else ""
	if main_q != null and not (t in STALL_Q): return null
	var gid = active_gate()
	if gid == "": return null
	var gsd = gs(gid)
	if J.num(gsd.get("shown_at", 0.0)) <= 0.0 and not J.t(gsd.get("started")): gsd["shown_at"] = _now_s(); _save()   # [pace]
	var gd = gate(gid)
	var who = str(gd.get("boss_n", ""))
	var tx = ""
	if rest_left(gid) > 0.0: tx = rest_txt(gid)   # [pace]
	elif not turn(gid): tx = T("繼續重建村子，等考核官嚟巡查", "繼續重建村子，等考核官來巡查")
	elif str(gd.get("opens", "")) == "flag:market": tx = T("通過龐總總考核（開過勞鬼市集）", "通過龐總總考核（開過勞鬼市集）")
	else: tx = T("通過「%s」嘅 KPI 考核", "通過「%s」的 KPI 考核") % who
	return {"t": "kpi", "kpi": true, "gid": gid, "n": 1.0, "go": "kpi:" + gid, "text": tx, "r": {}}
static func T(y: String, z: String) -> String: return y if DB.lang == "yue" else LocF.tpl(z)   # [i18n] 外語查表
static func q_progress(q) -> Array:
	var gid = str(J.gp(q, "gid"))
	if dev_waiting(gid): return [0.0, 1.0]   # [p69] 自由經營期：唔顯示進度（任務條收起數字）
	if not turn(gid): return [0.0, 1.0]
	var mc = met_count(gid)
	return [float(mc[0]), float(mc[1]) + 1.0]   # +1＝「交考核」：指標全達標仍要撳考核牌交（唔會自動完成任務）
static func gated(zid: String, c := -1) -> bool:   # 資源區由考核開（攻佔／親征都唔得）
	if not on_for(ci() if c < 0 else c): return false
	var gid = gate_for_zone(zid, c)
	return gid != "" and not passed(gid, c)

# ---------------- 指標 ----------------
static func _metric(key: String, kind: String) -> float:
	var s = S()
	if s == null: return 0.0
	match kind:
		"res": return J.num(s.get("res", {}).get(key, 0)) if s.get("res") is Dictionary else 0.0
		"mat": return M().amt(key)
		"bld": return J.num(s.get("bld", {}).get(key, 0)) if s.get("bld") is Dictionary else 0.0
	if _fns.has(key) and (_fns[key] as Callable).is_valid(): return float(_fns[key].call())
	match key:
		"rebuilt":
			if _rb_on(): return float(RB().opened_count())   # 荒村存檔：開張咗幾多棟
			var n = 0
			var b = s.get("bld") if s.get("bld") is Dictionary else {}
			for k in VILLAGE_BLDS: if J.num(b.get(k, 0)) >= 1: n += 1
			return float(n)
		"named_hired", "named_working":
			var GH = J.G.get("GHOSTS"); var n2 = 0
			for g in J.iter(s.get("ghosts")):
				if not (g is Dictionary): continue
				var named = g.get("gen") is Dictionary or (GH is Dictionary and GH.has(str(g.get("k", ""))))   # 名鬼＝設計名鬼＋酒館有名有姓嘅普通鬼
				if not named: continue
				if key == "named_working" and (g.get("post") == null or str(g.post) == ""): continue
				n2 += 1
			return float(n2)
		"self_sufficient":
			var n3 = 0
			for m in SELF_RES: if M().amt(m) >= 50.0: n3 += 1
			return float(n3)
	return 0.0
static func metric(key: String) -> float:   # 對外：一項指標而家幾多（fn 類）
	for g in gates():
		for nd in g.get("need", []): if str(nd.key) == key: return _metric(key, str(nd.kind))
	return _metric(key, "fn")
static func amt_of(key: String) -> float:   # 被搶／追回用：coins 係 S.res，其餘經 mat.gd
	if key == "coins": return _metric("coins", "res")
	return M().amt(key)
static func give(key: String, n: float) -> void:
	var s = S()
	if s == null or n == 0.0: return
	if key == "coins":
		if not (s.get("res") is Dictionary): s["res"] = {}
		s.res["coins"] = maxf(0.0, J.num(s.res.get("coins", 0)) + n)
	else:
		if n > 0: M().add(key, n)
		else: M().take({key: -n})
# 每項指標：[{key,label,cur,need,base,skip,met}]（need 已計賄賂、抓包、拍照）
static func progress(gid: String, c := -1) -> Array:   # [p68 perf] 同一幀只計一次
	if c >= 0 or not _memo_ok(): return _progress(gid, c)
	var k = "pg:" + gid
	if not _dp_memo.has(k): _dp_memo[k] = _progress(gid, c)
	return _dp_memo[k]
static func _progress(gid: String, c := -1) -> Array:
	var g = gate(gid, c); var st0 = gs(gid, c); var o = []
	var plus = J.num(st0.get("plus", 0.0))
	for i in g.get("need", []).size():
		var nd = g.need[i]; var key = str(nd.key)
		var base = float(nd.n)
		var mul = J.num(st0.mods.get(key, 1.0))
		var need = int(ceil(base * mul * (1.0 + plus) - 0.0001)) + int(J.num(st0.add.get(key, 0)))
		need = maxi(1, need)
		var sk = J.t(st0.skip.get(key))
		var cur = _metric(key, str(nd.kind))
		o.append({"key": key, "label": str(nd.label), "cur": cur, "need": need, "base": base, "skip": sk, "met": sk or cur >= need - 0.001})   # [p66] 浮點：30/30 唔好當未達標
	return o
static func all_met(gid: String, c := -1) -> bool:
	for p in progress(gid, c): if not p.met: return false
	return true
static func met_count(gid: String, c := -1) -> Array:
	var p = progress(gid, c); var n = 0
	for x in p: if x.met: n += 1
	return [n, p.size()]
static func _worst(gid: String, cut := 0.0) -> String:   # 進度最差（未達標、未免考）嗰項；cut > 0：只揀減咗之後 need 真係會少嘅
	var best = ""; var r0 = 9.0
	for p in progress(gid):
		if p.skip or p.met: continue
		if cut > 0.0 and int(ceil(float(p.need) * (1.0 - cut) - 0.0001)) >= int(p.need): continue
		var r = p.cur / maxf(1.0, p.need)
		if r < r0: r0 = r; best = p.key
	if best == "" and cut <= 0.0:
		for p in progress(gid): if not p.skip: return p.key
	return best

# ---------------- 開考核／倒數／逾期（Bryan 搶功） ----------------
static func start(gid: String) -> bool:   # 播完「巡查」叫；回 true＝第一次
	var g = gs(gid)
	if J.t(g.get("started")): return false
	g["started"] = true; g["left"] = float(gate(gid).get("time", 1200))
	if gid == "tavern" and not J.t(g.get("fee")):   # 錢不漏巡查：路費茶水費等四十二冥幣（劇本 kpi_qian_open）
		g["fee"] = minf(42.0, amt_of("coins")); give("coins", -J.num(g.fee))
	_save()
	return true
static func tick(dt := -1.0) -> void:
	if dt < 0.0:
		var now = Time.get_ticks_msec()
		dt = 0.0 if _last_ms < 0 else clampf(float(now - _last_ms) / 1000.0, 0.0, 1.0)
		_last_ms = now
	if not on(): return
	var gid = active_gate()
	if gid == "" or not active(gid): return
	var g = gs(gid)
	if not J.t(g.get("started")): return
	g["left"] = J.num(g.left) - dt
	if J.num(g.left) <= 0.0: overdue(gid)
static func overdue(gid: String) -> Dictionary:
	var g = gs(gid)
	g["left"] = float(gate(gid).get("time", 1200))   # 倒數重來
	var best = ""; var bv = 0.0
	for m in STEAL_POOL:
		var v = amt_of(m)
		if v > bv: bv = v; best = m
	var take = floorf(bv * 0.1)
	var out = {"kind": "bryan", "gid": gid, "mid": best, "n": take, "first": J.num(g.get("bryan", 0)) < 1}
	g["bryan"] = J.num(g.get("bryan", 0)) + 1.0
	if best != "" and take > 0:
		give(best, -take)
		g.stolen[best] = J.num(g.stolen.get(best, 0)) + take
	NEWS.append(out); _save()
	return out
static func banner_on(c := -1) -> bool:   # 村口「本月最佳員工：Bryan」橫幅
	if not on_for(ci() if c < 0 else c): return false
	for g in gates(c):
		var s0 = gs(str(g.id), c)
		if not J.t(s0.get("ok")) and J.num(s0.get("bryan", 0)) > 0: return true
	return false
static func stolen_txt(gid: String) -> String:
	var a = []
	for m in gs(gid).stolen: a.append("%s ×%d" % [mname(m), int(J.num(gs(gid).stolen[m]))])
	return LocF.join(a)
static func mname(m: String) -> String:
	if m == "coins": return "冥幣"
	return M().name(m)

# ---------------- 交考核 ----------------
static func submit(gid: String) -> Dictionary:
	if not active(gid): return {"ok": false, "why": "inactive"}
	if not all_met(gid): return {"ok": false, "why": "unmet"}
	var g = gs(gid)
	g["ok"] = true
	g["at"] = _now_s()   # [pace] 達標時間：下一位考核官休息期由呢度計
	var back = {}
	for m in g.stolen:   # 撕橫幅：追回一半
		var h = floorf(J.num(g.stolen[m]) * 0.5)
		if h > 0: give(m, h); back[m] = h
	var had_banner = J.num(g.get("bryan", 0)) > 0
	var gd = gate(gid)
	var k = st()
	var nx = _next_gid(gid)
	if nx != "" and J.num(k.get("carry_plus", 0.0)) > 0.0:
		gs(nx)["plus"] = J.num(k.carry_plus); k["carry_plus"] = 0.0
	var op = str(gd.get("opens", ""))
	if op.begins_with("zone:"):
		var zid = op.substr(5)
		if not ZD().owned(zid):
			ZD().set_owned(zid)
			ZD().ev("zone_cap", zid)   # 原本攻佔劇情（zs0_zone_cap_*）改由考核達標觸發
	if op == "flag:market":   # 大排檔開（存檔記住，tavern／化寶爐轉祭品模式都睇得到）
		var s = S()
		if s != null and s.get("tav") is Dictionary: s.tav["stall"] = 1
	for f in _opens: if (f as Callable).is_valid(): f.call(gid, op)
	ZD().reveal_poll(true)   # 下一區（輪到佢考核）／大排檔即刻解霧
	var egg = gid == "market" and _all_bribed_ok()
	var out = {"ok": true, "kind": "pass", "gid": gid, "opens": op, "back": back, "banner": had_banner, "egg": egg}
	NEWS.append(out); _save()
	return out
static func _next_gid(gid: String) -> String:
	var gl = gates(); var hit = false
	for g in gl:
		if hit: return str(g.id)
		if str(g.id) == gid: hit = true
	return ""
static func _all_bribed_ok() -> bool:
	var k = st()
	for b in ["chen", "he", "qian", "dato", "nuo"]: if not J.t(k.ok_n.get(b)): return false
	return true

# ---------------- 賄賂 ----------------
# tier：snack／watch／car；to：niu（牛頭）／ma（馬面）
static func bribe_cost(tier: String) -> Dictionary:
	var c = (bribe_def(tier).get("cost", {}) as Dictionary).duplicate()
	var d = J.num(st().get("disc", 0.0)) if st() != null else 0.0
	if d > 0.0: for k in c: c[k] = ceilf(J.num(c[k]) * (1.0 - d))
	var ag = active_gate()   # [market] 市集考核價錢 ×cost_mul（市集比較有錢）
	var cm = J.num(gate(ag).get("cost_mul", 1.0)) if ag != "" else 1.0
	if cm > 0.0 and cm != 1.0: for k in c: c[k] = ceilf(J.num(c[k]) * cm)
	return c
static func can_pay(cost: Dictionary) -> bool:
	for k in cost: if amt_of(str(k)) < J.num(cost[k]): return false
	return true
static func _pay(cost: Dictionary, sign := -1.0) -> void:
	for k in cost: give(str(k), sign * J.num(cost[k]))
static func can_bribe(gid: String) -> String:   # "" = 得；否則講原因
	if not active(gid): return "inactive"
	var gd = gate(gid)
	if J.t(gd.get("nobribe")): return "nobribe"
	var g = gs(gid)
	if J.t(g.get("bribed")) and not J.t(g.get("rebribe")): return "used"
	return ""
static func bribe(gid: String, tier: String, to: String) -> Dictionary:
	var why = can_bribe(gid)
	if why != "": return {"ok": false, "why": why}
	var bd = bribe_def(tier)
	if bd.is_empty(): return {"ok": false, "why": "tier"}
	var cost = bribe_cost(tier)
	if not can_pay(cost): return {"ok": false, "why": "poor"}
	var g = gs(gid); var gd = gate(gid); var k = st()
	var rebribe = J.t(g.get("rebribe"))
	g["bribed"] = true; g["rebribe"] = false
	_pay(cost)
	if J.num(k.get("disc", 0.0)) > 0.0: k["disc"] = 0.0   # 半價用咗一次
	var typ = str(bd.get("type", "food"))
	var out = {"ok": true, "kind": "bribe", "gid": gid, "tier": tier, "to": to, "boss": str(gd.boss), "res": "ok", "eff": "", "key": ""}
	# 名牌送馬面：失敗（退回、加 KPI）
	if to == "ma" and typ == "brand":
		_pay(cost, 1.0)
		for key in gd.get("fail_add", {}): g.add[key] = J.num(g.add.get(key, 0)) + J.num(gd.fail_add[key])
		out["res"] = "fail"; out["add"] = gd.get("fail_add", {})
		NEWS.append(out); _save(); return out
	var half = (to == "niu" and typ == "food")   # 送錯：效果減半
	var risk = str(bd.get("risk", "none")); var p = J.num(bd.get("p", 0.0))
	if risk == "caught" and not rebribe and _rand() < p:
		var cg = gd.get("caught", {})
		if not J.t(cg.get("lose", true)): out["kept"] = true   # 何大睡：禮物照收（反而 KPI 減半）
		for key in cg.get("add", {}): g.add[key] = J.num(g.add.get(key, 0)) + J.num(cg.add[key])
		if cg.get("mul_all") != null:
			for nd in gd.need: g.mods[str(nd.key)] = J.num(g.mods.get(str(nd.key), 1.0)) * J.num(cg.mul_all)
		if J.t(cg.get("rebribe")): g["rebribe"] = true
		k["disc"] = 0.5   # 心虛：下次賄賂半價
		out["res"] = "caught"; out["caught"] = cg
		NEWS.append(out); _save(); return out
	var v = J.num(bd.get("val", 0.2)) * (0.5 if half else 1.0)
	match str(bd.get("eff", "")):
		"cut1":
			var key1 = _worst(gid, v)
			if key1 == "": key1 = _worst(gid)
			g.mods[key1] = J.num(g.mods.get(key1, 1.0)) * (1.0 - v)
			out["eff"] = "cut1"; out["key"] = key1; out["val"] = v
		"skip1":
			var key2 = _worst(gid)
			if half: g.mods[key2] = J.num(g.mods.get(key2, 1.0)) * 0.5; out["eff"] = "cut1"; out["val"] = 0.5
			else: g.skip[key2] = true; out["eff"] = "skip1"
			out["key"] = key2
		"cutall":
			for nd in gd.need: g.mods[str(nd.key)] = J.num(g.mods.get(str(nd.key), 1.0)) * (1.0 - v)
			out["eff"] = "cutall"; out["val"] = v
	out["half"] = half
	k.ok_n[str(gd.boss)] = true
	if risk == "photo" and _rand() < p:
		k["carry_plus"] = 0.1   # 下一區 KPI +10%
		out["photo"] = true
	NEWS.append(out); _save()
	return out
static func gift_pang(gid: String) -> Dictionary:   # 龐總唔收賄賂：送一籠包子＝記入誠信檔案
	if not active(gid) or not J.t(gate(gid).get("nobribe")): return {"ok": false}
	if M().amt("m_bao") < 10.0: return {"ok": false, "why": "poor"}
	M().take({"m_bao": 10.0})
	var k = st(); k["honest"] = J.num(k.get("honest", 0)) + 1.0
	_save()
	return {"ok": true, "kind": "pang_gift"}

# ---------------- 舊存檔／開局遷移 ----------------
# 已佔領嘅資源區＝嗰個閘門（同之前全部）當達標（enable() 只係 vil2 新開局叫，舊存檔唔會開 KPI）
static func _migrate() -> void:
	var gl = gates()
	var last = -1
	for i in gl.size():
		var op = str(gl[i].get("opens", ""))
		if op.begins_with("zone:") and ZD().owned(op.substr(5)): last = i
	for i in last + 1: gs(str(gl[i].id))["ok"] = true

static func _save() -> void:
	memo_clear()   # [p68] 狀態改咗：清每幀快取
	var f = J.G.get("save")
	if f != null: J.cl(f, null, [])
