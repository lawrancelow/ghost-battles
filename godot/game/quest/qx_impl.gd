# 任務系統（原生）：日常任務、支線任務、任務面板（主線／支線／日常）
# 存檔放喺 JS 嗰份 S：S.dq（日常）、S.sq（支線）、S.cnt.*（計數）。同網頁版存檔互通（網頁版唔識就唔理）。
# 計量 metric()：由 S 讀數字；日常／支線步驟 = 而家數字 − 開始時嘅數字。
extends Node

var D: Dictionary = {}
var btn: Control
var dot: Control
var _t := 0.0
var _hr_said := false

func _ready() -> void:
	_add_garrison.call_deferred()
	var f = FileAccess.open("res://data/quests.json", FileAccess.READ)
	if f: D = JSON.parse_string(f.get_as_text())
	set_process(true)

# 分村（Garrison）：熱更新唔可以加 autoload，所以由 QX 開機時掛去 /root/Garrison（效果同 autoload 一樣）
func _add_garrison() -> void:
	var root = get_tree().root
	if root.get_node_or_null("Garrison") != null: return
	var sc = load("res://game/garrison/garrison.gd")
	if sc == null: return
	var g = sc.new(); g.name = "Garrison"; root.add_child(g)

const SPK := {"龐總": "npc_kpiboss", "冼小姐": "npc_hr", "Bryan": "npc_rival", "窮鬼": "n30_qionggui", "討債鬼": "n30_taozhai", "孤寒鬼": "n30_guhangui", "推磨鬼": "pg_tuimo", "賭鬼": "n30_dugui", "Pelesit": "n30_pelesit", "Polong": "n30_polong", "Hantu Raya": "n30_hanturaya", "Jenglot": "n30_jenglot", "老殭": "laojiang", "無頭鬼": "n30_wutou", "被賣鬼": "pg_songding", "白骨精": "n30_baigujing", "山魈": "n30_shanxiao", "Mae Nak": "n30_maenak", "前女友鬼": "pg_ex", "Churel": "n30_churel", "Tikbalang": "n30_tikbalang", "Pontianak": "pontianak", "自拍跌死鬼": "n30_zipai", "二房東": "pg_landlady", "中暑鬼": "n30_zhongshu", "車禍鬼": "n30_chehuo", "打機猝死鬼": "n30_daji", "唐傘妖": "n30_kasaobake", "聻": "pg_ji", "無臉鬼": "n30_nopperabo", "般若": "n30_hannya", "轆轤首": "n30_rokurokubi", "Pocong": "pocong", "窰工鬼": "npc_kiln", "收據鬼": "npc_receipt", "趕屍匠": "npc_driver", "擺渡鬼": "npc_ferry", "雜貨店伯": "npc_shop", "割膠鬼": "npc_rubber", "漁夫鬼": "npc_fisher", "苦力鬼": "npc_dock", "宵夜檔老闆": "npc_stall", "售票員鬼": "npc_ticket", "DJ": "npc_dj", "客棧掌櫃鬼": "npc_inn", "榴槤鬼": "n30_liulian", "婆婆鬼": "npc_granny", "伯伯鬼": "npc_grandpa", "總部員工鬼": "npc_hq", "投胎辦職員": "npc_clerk"}
var _spk_done := false
func _spk() -> void:
	if _spk_done or DB.D.is_empty(): return
	_spk_done = true
	var m = DB.D.get("SPEAKER_ART", {})
	for k in SPK: if not m.has(k) and Art.char_h(SPK[k]) > 0: m[k] = SPK[k]

# 舊存檔：打過第一區總監（1-3）但冇 ch1_end 標記 → 補返，回陽間／站崗／樓裡有鬼先解鎖到
func _fix_unlock() -> void:
	var S = J.G.get("S")
	if not (S is Dictionary) or not (S.get("seen") is Dictionary) or not (S.get("cleared") is Dictionary): return
	if J.t(S.cleared.get("1-3")) and not J.t(S.seen.get("ch1_end")): S.seen["ch1_end"] = true

func _pgchat() -> void:
	# 5 隻 pg 鬼嘅碎碎念：網頁版 CHAT_DATA.named 冇，由 core.json 補入（[粵, 中]）
	if DB.D.is_empty(): return
	var CD = J.G.get("CHAT_DATA")   # 匯入存檔會重開 JS，所以每次檢查
	if CD is Dictionary and CD.get("named") is Dictionary and not CD.named.has("pg_tuimo"):
		var CH: Dictionary = DB.D.get("CHATTER", {}); var LZ: Dictionary = DB.D.get("LANG_ZH", {})
		for k in CH:
			if not str(k).begins_with("pg_"): continue
			if CD.named.has(k): continue
			var arr := []
			for l in CH[k]: arr.append([l, LZ.get(l, l)])
			CD.named[k] = arr

# ---------------- 劇情節點（主線補劇情）：on = patrol_begin:<區> / village ----------------
func event(ev: String) -> void:
	var s = S(); if s == null: return
	var st = sq()
	for b in D.get("beats", []):
		var key = "beat_" + b.id
		if st.has(key) or b.on != ev or not _cond(b.get("when")): continue
		if b.get("unless") != null and _cond(b.unless): continue
		st[key] = {"done": true, "beat": true}
		play_beat(b)
		J.cl(J.G.get("save"), null, [])
		return   # 一次一場

func S():
	var s = J.G.get("S")
	return s if s is Dictionary else null

func T(a: Array) -> String:
	return DB.N(a[0] if DB.lang == "yue" else a[1])

# ---------------- 計量 ----------------
func cnt(k: String) -> float:
	var s = S(); if s == null: return 0.0
	if not s.has("cnt"): s.cnt = {}
	return J.num(s.cnt.get(k, 0.0))

static func bump(k: String, n := 1.0) -> void:
	var s = J.G.get("S")
	if not (s is Dictionary): return
	if not s.has("cnt") or not (s.cnt is Dictionary): s.cnt = {}
	s.cnt[k] = J.num(s.cnt.get(k, 0.0)) + n

func metric(m: String) -> float:
	var s = S(); if s == null: return 0.0
	var p = m.split(":")
	var k = p[0]
	if k.begins_with("cnt."): return cnt(k.substr(4))
	if k.begins_with("pt."):
		var pt = s.get("pt", {})
		return J.num(pt.get(k.substr(3), 0.0)) if pt is Dictionary else 0.0
	match k:
		"sumlv":
			var t = 0.0
			for g in s.ghosts: if g.k != "afu": t += J.num(g.lv)
			return t
		"lv": return J.num(s.lv)
		"kill": return cnt("k_" + p[1])
		"stage": return 1.0 if J.t(s.cleared.get(p[1])) else 0.0
		"seen": return 1.0 if J.t(s.seen.get(p[1])) else 0.0
		"has":
			for g in s.ghosts: if g.k == p[1]: return 1.0
			return 0.0
		"lm", "kings", "ca", "pg", "sg", "sta":
			var r = _reg(int(p[1]))
			if r.is_empty(): return 0.0
			var key = {"lm": "lm", "kings": "kings", "ca": "ca", "pg": "pg", "sg": "sg", "sta": "sta"}[k]
			var d = r.get(key, {})
			if p.size() > 2: return 1.0 if d is Dictionary and J.t(d.get(p[2])) else 0.0
			return float(d.size()) if d is Dictionary else 0.0
		"res": return J.num(s.res.get(p[1], 0.0))
		"side":
			var e = sq().get(p[1])
			return 1.0 if e is Dictionary and J.t(e.get("done")) else 0.0
	return 0.0

func _reg(ci: int) -> Dictionary:
	var s = S(); var pt = s.get("pt", {})
	if not (pt is Dictionary): return {}
	var reg = pt.get("reg", {})
	if not (reg is Dictionary): return {}
	var r = reg.get(str(ci), {})
	return r if r is Dictionary else {}

# ---------------- 日常 ----------------
func _today() -> String:
	var d = Time.get_datetime_dict_from_system()   # 玩家本地時間
	return "%04d-%02d-%02d" % [d.year, d.month, d.day]

func dq() -> Dictionary:
	var s = S()
	if not s.has("dq") or not (s.dq is Dictionary): s.dq = {"day": "", "list": [], "streak": 0.0, "bonus": false, "last_full": ""}
	var q: Dictionary = s.dq
	if q.day != _today(): _roll(q)
	if load("res://game/zone/zone_data.gd").on() and not load("res://game/zone/landmark.gd").patrol_ok():   # [outgate] 今日已派咗巡陰日常：換做村子日常（舊巡陰暫時唔開）；[landmark] 紙錢陣開咗就重開
		var have = []
		for e in q.list: have.append(str(e.id))
		for i in q.list.size():
			var x = ddef(str(q.list[i].id))
			if x.is_empty() or str(x.get("cat", "")) != "patrol" or J.t(q.list[i].get("got")): continue
			for y in D.get("daily", []):
				if str(y.cat) == "village" and not have.has(str(y.id)):
					have.append(str(y.id)); q.list[i] = {"id": y.id, "base": metric(y.m), "got": false}; break
	return q

func _roll(q: Dictionary) -> void:
	# 斷咗一日全勤就由頭計
	var yday = _day_offset(-1)
	if q.get("last_full", "") != yday and q.get("last_full", "") != _today(): q.streak = 0.0
	q.day = _today(); q.bonus = false
	var pool: Array = D.get("daily", [])
	var vil = pool.filter(func(x): return x.cat == "village")
	var pat = pool.filter(func(x): return x.cat == "patrol")
	var lv = J.num(S().lv)
	if lv < 3 or (load("res://game/zone/zone_data.gd").on() and not load("res://game/zone/landmark.gd").patrol_ok()): pat = []   # [landmark] 紙錢陣開咗：巡陰日常重開   # 未開巡陰；[outgate] 新版：舊巡陰暫時唔開，唔派巡陰日常
	var pick = []
	var rng = RandomNumberGenerator.new(); rng.seed = hash(q.day + str(J.num(S().get("uid", 0))))
	var take = func(arr: Array, n: int) -> void:
		var a = arr.duplicate()
		for i in n:
			if a.is_empty(): return
			var j = rng.randi() % a.size(); pick.append(a[j]); a.remove_at(j)
	take.call(vil, 1 if pat.size() else 2)
	take.call(pat, 2 if pat.size() else 0)
	var rest = pool.filter(func(x): return not pick.has(x) and (x.cat == "village" or pat.size()))
	take.call(rest, 1)
	q.list = []
	for x in pick: q.list.append({"id": x.id, "base": metric(x.m), "got": false})
	_hr_said = false

func _day_offset(n: int) -> String:
	var u = Time.get_unix_time_from_system() + n * 86400 + Time.get_time_zone_from_system().bias * 60
	var d = Time.get_datetime_dict_from_unix_time(int(u))
	return "%04d-%02d-%02d" % [d.year, d.month, d.day]

func ddef(id: String) -> Dictionary:
	for x in D.get("daily", []): if x.id == id: return x
	return {}

func dprog(e: Dictionary) -> Array:
	var x = ddef(e.id)
	if x.is_empty(): return [0, 1]
	return [mini(int(metric(x.m) - J.num(e.base)), int(x.n)), int(x.n)]

func daily_ready() -> int:
	var n = 0
	for e in dq().list:
		var p = dprog(e)
		if not e.got and p[0] >= p[1]: n += 1
	var q = dq()
	if not q.bonus and q.list.size() and q.list.all(func(e): return e.got): n += 1
	return n

func claim_daily(e: Dictionary) -> void:
	var p = dprog(e)
	if e.got or p[0] < p[1]: return
	e.got = true
	var x = ddef(e.id)
	var txt = J.str(J.cl(J.G.get("give"), null, [x.r]))
	Snd.play("coin"); G.toast.emit(LocF.tpl("日常完成：%s\n[b]%s[/b]") % [T(x.text), txt])
	var q = dq()
	if q.list.all(func(z): return z.got) and not q.bonus:
		q.bonus = true; q.last_full = _today(); q.streak = J.num(q.get("streak", 0)) + 1
		var b = D.daily_bonus
		var t2 = J.str(J.cl(J.G.get("give"), null, [b.r]))
		var extra = ""
		if int(q.streak) % 7 == 0: extra = LocF.s("　連續 7 日全勤：") + J.str(J.cl(J.G.get("give"), null, [b.week.r]))
		G.banner.emit("全勤！")
		G.toast.emit(LocF.tpl("今日全勤獎：[b]%s[/b]%s") % [t2, extra])
	J.cl(J.G.get("save"), null, [])

# ---------------- 支線 ----------------
func sq() -> Dictionary:
	var s = S()
	if not s.has("sq") or not (s.sq is Dictionary): s.sq = {}
	return s.sq

func sdef(id: String) -> Dictionary:
	for x in D.get("side", []): if x.id == id: return x
	return {}

func _cond(c) -> bool:
	if c == null: return true
	if c is Array:
		for m in c: if not _cond(m): return false
		return true
	var parts = String(c).split(">=")
	if parts.size() == 2: return metric(parts[0].strip_edges()) >= float(parts[1])
	return metric(String(c)) >= 1.0

func side_tick() -> void:
	var st = sq(); var busy = J.t(J.mc(J.G.get("Story"), "busy", []))
	for x in D.get("side", []):
		var e = st.get(x.id)
		if e == null:
			if _cond(x.get("when")):
				st[x.id] = {"step": 0.0, "base": _step_base(x, 0), "done": false, "new": true, "told": false}
			continue
		if e.done: continue
		if not e.get("told", true):
			if busy: continue
			e.told = true
			if x.get("start") != null:
				var sc = x.start.duplicate(); sc.title = LocF.s("支線・") + T(x.title); _story(sc); busy = true
			else: G.toast.emit("新支線：[b]%s[/b]" % T(x.title))
			continue
		var i = int(e.step); var steps: Array = x.steps
		if i >= steps.size(): continue
		var s = steps[i]
		if s.get("pay") != null: continue   # 要玩家撳「交俾佢」
		if _step_prog(x, e)[0] >= _step_prog(x, e)[1] and not busy:
			_advance(x, e)
			busy = true

func _step_base(x: Dictionary, i: int) -> float:
	var steps: Array = x.steps
	if i >= steps.size(): return 0.0
	var s = steps[i]
	if s.get("m") == null or s.get("abs", false): return 0.0
	return metric(s.m)

func _step_prog(x: Dictionary, e: Dictionary) -> Array:
	var s = x.steps[int(e.step)]
	if s.get("m") == null: return [1, 1]
	var v = metric(s.m) if s.get("abs", false) else metric(s.m) - J.num(e.base)
	return [mini(int(v), int(s.get("n", 1))), int(s.get("n", 1))]

func _advance(x: Dictionary, e: Dictionary) -> void:
	var s = x.steps[int(e.step)]
	if s.get("after") != null: _story(s.after)
	e.step = J.num(e.step) + 1
	if int(e.step) >= x.steps.size():
		e.done = true
		if x.get("end") != null: _story(x.end)
		var txt = J.str(J.cl(J.G.get("give"), null, [x.r])) if x.get("r") != null else ""
		Snd.play("coin"); G.toast.emit("支線完成：[b]%s[/b]\n%s" % [T(x.title), txt])
		if x.get("join") != null: J.cl(J.G.get("joinGhost"), null, [x.join])
	else:
		e.base = _step_base(x, int(e.step))
		var ns = x.steps[int(e.step)]
		if ns.get("before") != null: _story(ns.before)
	J.cl(J.G.get("save"), null, [])

func pay_step(x: Dictionary, e: Dictionary) -> void:
	var s = x.steps[int(e.step)]
	var c: Dictionary = s.pay
	var res = S().res
	for k in c: if J.num(res.get(k, 0)) < J.num(c[k]): G.toast.emit("唔夠：%s" % k); return
	for k in c: res[k] = J.num(res[k]) - J.num(c[k])
	_advance(x, e)

# [bryan] 一場 beat：女主有 lines_f／cg_f 就用女主版；有 diary＝之後再播一頁 Bryan 記仇簿
func play_beat(b: Dictionary, fem = null) -> void:
	var f: bool = DB.hero_female() if fem == null else bool(fem)
	var sc: Dictionary = b.story
	if f and sc.has("lines_f"):
		sc = sc.duplicate(); sc.lines = sc.lines_f
		if sc.has("cg_f"): sc.cg = sc.cg_f
	_story(sc)
	if b.get("diary") is Dictionary: _story(diary_scene(b.diary, f))

# [bryan] 記仇簿一頁：舊電視插圖（打開嘅皮簿）＋右邊空白頁寫字（框內自動縮細）
func diary_scene(dy: Dictionary, f := false) -> Dictionary:
	var t: Array = dy.get("t_f", dy.t) if f else dy.t
	var say: Array = dy.get("say", ["（Bryan 本皮面簿仔，揭開嗰頁寫住：）", "（Bryan 的皮面小本子，翻開的那頁寫著：）"])
	return {"style": "notice", "title": "Bryan 的感恩日記", "lines": [["旁白", say]], "zh": {t[0]: t[1]},
		"cg": {"0": {"k": "cg_bryanbook", "txt": [{"t": t[0], "x": 0.705, "y": 0.47, "w": 0.34, "h": 0.62, "s": 20, "c": "#24305c"}]}}}

# [bryan] 已收集嘅記仇簿頁（睇過嗰場 beat 就算；舊存檔自動補返）
func diary_pages() -> Array:
	var r = []; var st = sq()
	for b in D.get("beats", []):
		if b.get("diary") is Dictionary and st.has("beat_" + b.id): r.append({"id": b.id, "n": int(b.diary.n)})
	r.sort_custom(func(a, c): return a.n < c.n)
	return r

func diary_total() -> int:
	var n = 0
	for b in D.get("beats", []): if b.get("diary") is Dictionary: n += 1
	return n

func diary_show(id: String) -> void:
	for b in D.get("beats", []):
		if b.id == id and b.get("diary") is Dictionary: _story(diary_scene(b.diary, DB.hero_female())); return

# 劇情：{"style":"talk","bg":"village","lines":[[講者,[粵,中]],…]}
func _story(sc: Dictionary) -> void:
	var lines = []; var zh = {}
	if sc.get("zh") is Dictionary: zh.merge(sc.zh)
	for l in sc.lines:
		var txt = l[1]
		if txt is Array: zh[txt[0]] = txt[1]; txt = txt[0]
		lines.append([l[0], txt])
	if zh.size():
		J.mc(J.G.get("LANG"), "add", [zh])
		if not DB.D.has("LANG_ZH"): DB.D.LANG_ZH = {}
		DB.D.LANG_ZH.merge(zh, true)
	var o = sc.duplicate(); o.lines = lines
	J.mc(J.G.get("Story"), "queue", [o])

# ---------------- 每 0.5 秒 ----------------
func _process(dt: float) -> void:
	_t += dt
	_glow_t += dt
	if glow != null and is_instance_valid(glow) and btn != null and btn.visible:   # [p70] 有嘢做：柔和金光慢呼吸（唔閃）
		var want = 0.55 + 0.35 * sin(_glow_t * 2.2) if act_n > 0 else 0.0
		glow.modulate.a = lerpf(glow.modulate.a, want, minf(1.0, dt * 6.0))
		glow.visible = glow.modulate.a > 0.02
	_vt += dt
	if _vt >= 0.1 and btn != null and is_instance_valid(btn):
		_vt = 0.0
		var mn = get_tree().root.get_node_or_null("Main")
		if mn != null and mn.get("loading") == null: _upd_vis(mn)
	if _t < 0.5: return
	_t = 0
	var s = S()
	if s == null or not s.has("ghosts"): return
	var main = get_tree().root.get_node_or_null("Main")
	if main == null or main.get("loading") != null: return
	if btn == null or not is_instance_valid(btn): _mk_btn(main)
	# 劇情播緊時，提示改喺頂部出，唔好遮住對白
	var tq = main.get("toasts")
	if tq:
		var top = main.story != null and main.story.get("cur") != null
		tq.offset_bottom = -86 - (main.size.y * 0.62 if top else 0.0)
	_spk(); _pgchat(); _fix_unlock()
	load("res://game/offer/offer_jobs.gd").tick()   # [offer] 收工後播燒貨劇情
	dq(); side_tick()
	if btn.visible and not J.t(J.mc(J.G.get("Story"), "busy", [])) and not main.sheet.visible and not J.t(J.gp(J.G.get("Battle"), "active")): event("village")   # [mapbattle] 大地圖打緊仗唔彈劇情
	var n = daily_ready()
	for k in sq():
		var e = sq()[k]; var x = sdef(k)
		if not x.is_empty() and not e.done and (e.get("new", false) or (int(e.step) < x.steps.size() and x.steps[int(e.step)].get("pay") != null)): n += 1
	var P = J.G.get("Patrol"); var N = J.gp(P, "_nat") if P != null else null
	if N != null and (not load("res://game/zone/zone_data.gd").on() or load("res://game/zone/landmark.gd").patrol_ok()):   # [outgate] [landmark] 紙錢陣開咗：巡陰區域目標重開
		for gl in D.get("goals", []):
			if not sq().has("goal_" + gl.id) and J.t(J.cl(N.regionOpen, null, [float(gl.ci)])) and metric(gl.m) >= float(gl.n): n += 1
	badge_n = n
	var ma = main_actionable()   # [p70] 主線而家做得嘢先算（自由經營期／等考核官到唔算）
	act_n = n + (1 if ma else 0)
	dot.visible = act_n > 0
	if cnt_lbl != null: cnt_lbl.text = str(act_n) if act_n > 1 else ""
	_quest_change_toast(main)
	_upd_vis(main)

func _upd_vis(main: Node) -> void:   # [p70] 任務掣見唔見：每 0.1 秒更新（之前 0.5 秒，劇情完咗會遲半秒先出返）
	var vis = main.get("title_ov") == null and get_tree().root.get_node_or_null("Main/PtRun") == null and main.get("tab") == "village"
	if vis and main.has_method("mv_on") and main.mv_on() and main.get("mv_view") != null and not J.t(main.get("quest_side")): vis = false   # 移動村有自己目標條，任務掣會遮住升級條（[p70] 側邊任務掣唔受影響）
	if vis:
		var busy = J.t(J.mc(J.G.get("Story"), "busy", [])); var cov = J.G.get("covered")
		if busy or (cov != null and J.t(J.cl(cov, null, []))): vis = false
		else:
			for id in ["world", "scare", "battle", "gstreet", "gyard", "sports", "stn-cv", "stt-cv", "tw-root", "gtheater", "su-pick"]:
				var e = JSRun.by_id(id)
				if e != null and (" " + J.str(J.gp(e, "className")) + " ").contains(" on "): vis = false; break
			if get_tree().root.get_node_or_null("Main/ScRun") != null: vis = false
			if get_tree().root.get_node_or_null("Main/StTurf") != null or get_tree().root.get_node_or_null("Main/StStreet") != null: vis = false
	btn.visible = vis

# ---------------- 任務掣＋面板 ----------------
# [p70] 老闆 11-29 19:02：頂部主線任務條縮成側邊「任務」掣（同一般手遊一樣）——有嘢做會發亮＋紅點，撳開先睇任務
var glow: Control
var cnt_lbl: Label
var act_n := 0
var _glow_t := 0.0
var _vt := 0.0
var _last_qkey := ""
const BTN_SZ := 60.0
func _mk_btn(main: Node) -> void:
	btn = Control.new(); btn.name = "QuestSideBtn"
	btn.anchor_left = 0; btn.anchor_right = 0; btn.anchor_top = 0; btn.anchor_bottom = 0
	var top = float(main.TOP_H) + 10.0
	btn.offset_left = 6; btn.offset_right = 6 + BTN_SZ; btn.offset_top = top; btn.offset_bottom = top + BTN_SZ + 20
	btn.mouse_filter = Control.MOUSE_FILTER_STOP
	# 金光暈（喺掣後面，慢呼吸）
	glow = Control.new(); glow.mouse_filter = Control.MOUSE_FILTER_IGNORE; glow.size = Vector2(BTN_SZ, BTN_SZ); glow.modulate.a = 0.0
	glow.draw.connect(func():
		var c = Vector2(BTN_SZ, BTN_SZ) * 0.5
		for k in 10:
			var r = BTN_SZ * 0.5 + 2.0 + k * 1.6
			glow.draw_circle(c, r, Color(1.0, 0.82, 0.38, 0.075 * (1.0 - k / 10.0))))
	btn.add_child(glow)
	var frame = TextureRect.new(); frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	frame.texture = load("res://ui/kit_skin.gd").tex("fab"); frame.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; frame.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	frame.size = Vector2(BTN_SZ, BTN_SZ); btn.add_child(frame)
	var ic = TextureRect.new(); ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ic.texture = PtGfx.tex("ico_main"); ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.position = Vector2(11, 11); ic.size = Vector2(BTN_SZ - 22, BTN_SZ - 22); btn.add_child(ic)
	var lb = UIKit.label("任務", 15, Color("#fbe6d6"), "serif", 900); lb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lb.add_theme_color_override("font_outline_color", Color(0.12, 0.04, 0.03)); lb.add_theme_constant_override("outline_size", 5)
	lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; lb.position = Vector2(-6, BTN_SZ - 4); lb.size = Vector2(BTN_SZ + 12, 22); btn.add_child(lb)
	dot = Panel.new(); dot.add_theme_stylebox_override("panel", UIKit.sb(Color("#d8392b"), 10, Color("#fff3e0"), 2)); dot.size = Vector2(20, 20); dot.position = Vector2(BTN_SZ - 18, -2); dot.mouse_filter = Control.MOUSE_FILTER_IGNORE; btn.add_child(dot)
	cnt_lbl = UIKit.label("", 12, Color.WHITE, "sans", 900); cnt_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; cnt_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	cnt_lbl.size = Vector2(20, 20); cnt_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE; dot.add_child(cnt_lbl)
	btn.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			btn.accept_event()
			open("main" if main_actionable() or daily_ready() == 0 else "daily"))
	btn.visible = false
	main.add_child(btn)
	var sh = main.get("sheet")
	if sh: main.move_child(btn, sh.get_index())

# 主線而家有冇嘢「做得」：未完成、唔係自由經營期、唔係等緊考核官到；考核達標可交都算
func main_actionable() -> bool:
	var cur = J.mc(J.G.get("Quest"), "cur", [])
	if not (cur is Dictionary): return false
	if J.t(cur.get("kpi")):
		var KG = load("res://game/kpi/kpi_data.gd"); var gid = str(cur.get("gid", ""))
		if KG.dev_waiting(gid): return false
		if KG.rest_left(gid) > 0.0 and KG.target_b() == "": return false
	return true

# 新主線出現：掣旁邊冒個小提示（行 toast 排隊，唔自動開面板）
func _quest_change_toast(main: Node) -> void:
	var cur = J.mc(J.G.get("Quest"), "cur", [])
	var key = ""
	if cur is Dictionary: key = "%s|%s|%s" % [str(cur.get("t")), str(cur.get("gid", cur.get("b", cur.get("go", "")))), str(cur.get("text", "")).get_slice("\n", 0)]
	if key == _last_qkey: return
	var first = _last_qkey == ""
	_last_qkey = key
	if first or key == "" or main.get("title_ov") != null or not main.has_method("show_toast"): return
	var tx = str(cur.get("text", "")).get_slice("\n", 0)
	if J.t(cur.get("kpi")) and load("res://game/kpi/kpi_data.gd").dev_waiting(str(cur.get("gid", ""))):
		main.show_toast(tx, true)   # 自由經營期：只講一句，唔叫做嘢
	else: main.show_toast(T(["新任務：%s（撳左邊「任務」睇）", "新任務：%s（點左邊「任務」查看）"]) % tx, true)   # [p71] 中文版唔用粵語；面板開住唔疊

var badge_n := 0
func has_new() -> bool: return badge_n > 0

var tab := "main"
func open(t := "") -> void:
	if t != "": tab = t
	var main = get_tree().root.get_node_or_null("Main")
	if main == null: return
	main.open_sheet("任務", func(): open())
	var body: VBoxContainer = main.sheet_body
	var tabs = HBoxContainer.new(); tabs.add_theme_constant_override("separation", 6); body.add_child(tabs)
	for k in [["main", "主線"], ["side", "支線"], ["daily", "日常"]]:
		var b = UIKit.btn(k[1], "gold" if tab == k[0] else "", true); var kk = k[0]
		var ic = PtGfx.tex("ico_" + k[0])
		if ic: b.icon = ic; b.add_theme_constant_override("icon_max_width", 22)
		b.pressed.connect(func(): open(kk)); tabs.add_child(b)
	body.add_child(UIKit.hsep())
	match tab:
		"main": _main_tab(body)
		"side": _side_tab(body)
		"daily": _daily_tab(body)

func _main_tab(body: VBoxContainer) -> void:
	var s = S(); var Q = J.G.get("Quest"); var qs: Array = J.G.get("QUESTS")
	var qi = int(J.num(s.qi))
	var cur = J.mc(Q, "cur", [])
	if cur is Dictionary:
		var p = J.mc(Q, "progress", [cur])
		var KG = load("res://game/kpi/kpi_data.gd"); var gid = str(cur.get("gid", ""))
		var is_k = J.t(cur.get("kpi"))
		var free = is_k and KG.dev_waiting(gid)   # [p70] 自由經營期：唔數、唔催
		var can_submit = is_k and KG.turn(gid) and J.t(KG.gs(gid).get("started")) and KG.all_met(gid)
		body.add_child(UIKit.rich("[b]%s[/b]" % ("自由經營" if free else "目前主線"), 15, UIKit.INKTXT))
		var qtx = str(DB.N(load("res://game/outpost/mv_bridge.gd").quest_text(cur))).replace("\n", "\n[font_size=14][color=#6e5838]", ) + ("[/color][/font_size]" if str(load("res://game/outpost/mv_bridge.gd").quest_text(cur)).contains("\n") else "")
		var lack = load("res://game/onboard/need.gd").quest_short(cur)
		if lack != "": qtx += "\n[font_size=13][color=#9c2219]%s[/color][/font_size]" % lack.trim_prefix("（").trim_suffix("）")
		if not free: qtx += "　[color=#9c2219]%d/%d[/color]" % [int(minf(J.num(p[0]), J.num(p[1]))), int(J.num(p[1]))]
		var qr = UIKit.rich(qtx, 17, UIKit.INKTXT); qr.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY; body.add_child(qr)
		if can_submit:   # 考核全部達標：直接交
			var sub = UIKit.btn("交考核", "gold", true); sub.size_flags_horizontal = Control.SIZE_SHRINK_END
			sub.pressed.connect(func():
				var mm = get_tree().root.get_node_or_null("Main")
				mm.close_sheet(); load("res://game/kpi/kpi_ui.gd").open(mm, gid))
			body.add_child(sub)
		var go = UIKit.btn("前往", "gold", true); go.size_flags_horizontal = Control.SIZE_SHRINK_END
		go.pressed.connect(func():
			var main = get_tree().root.get_node_or_null("Main")
			main.close_sheet()
			if main.has_method("_quest_go"): main._quest_go(); return   # [onboard] 同主線條「前往」一樣
			if cur.get("go") == "roster": main.open_roster(); return
			if cur.get("go") == "gate" and load("res://game/zone/zone_data.gd").on() and main.has_method("_go_out"): main._go_out(); return   # [outgate]
			if cur.get("go") == "gate": J.mc(J.G.get("Patrol"), "openPrep", []); return
			var pp = J.mc(J.G.get("Village"), "questTarget", [])
			if pp: J.mc(J.G.get("Village"), "focus", [pp[0], pp[1]]))
		body.add_child(go)
	else: body.add_child(UIKit.rich("主線已經全部完成。", 15, UIKit.INKTXT))
	body.add_child(UIKit.hsep())
	# 巡陰主線目標：已開放嘅區
	var P = J.G.get("Patrol"); var N = J.gp(P, "_nat")
	var shown = false
	for gl in D.get("goals", []):
		if (load("res://game/zone/zone_data.gd").on() or load("res://game/rebuild/rb.gd").ever()) and not load("res://game/zone/landmark.gd").patrol_ok(): break   # [outgate] 舊巡陰區域目標：紙錢陣未開唔出 [landmark]　[p71] 荒村開局巡陰未開都唔出
		if not J.t(J.cl(N.regionOpen, null, [float(gl.ci)])): continue
		var key = "goal_" + gl.id; var got = sq().has(key)
		if got: continue
		if not shown: body.add_child(UIKit.rich("[b]巡陰主線目標[/b]", 15, UIKit.INKTXT)); shown = true
		var v = mini(int(metric(gl.m)), int(gl.n))
		var hb = HBoxContainer.new(); hb.add_theme_constant_override("separation", 8); body.add_child(hb)
		var r = UIKit.rich("%s　[color=#9c2219]%d/%d[/color]\n[color=#6e5838]獎勵：%s[/color]" % [T(gl.text), v, int(gl.n), _rtext(gl.r)], 14, UIKit.INKTXT); r.size_flags_horizontal = Control.SIZE_EXPAND_FILL; hb.add_child(r)
		if v < int(gl.n):   # [p71] 未達標：唔畫「領取」掣（之前同可領一樣紅色，誤導），顯示灰字
			var ng = UIKit.rich("[color=#8a7a62]未達成[/color]", 14, UIKit.INKDIM); ng.size_flags_vertical = Control.SIZE_SHRINK_CENTER; ng.custom_minimum_size = Vector2(64, 0); hb.add_child(ng)
			continue
		var b = UIKit.btn("領取", "gold", true); b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var gg = gl
		b.pressed.connect(func():
			sq()["goal_" + gg.id] = {"done": true, "beat": true}
			G.toast.emit("目標完成：%s\n[b]%s[/b]" % [T(gg.text), J.str(J.cl(J.G.get("give"), null, [gg.r]))]); Snd.play("coin")
			J.cl(J.G.get("save"), null, []); open())
		hb.add_child(b)
	if shown: body.add_child(UIKit.hsep())
	body.add_child(UIKit.rich("[b]已完成[/b]", 14, UIKit.INKDIM))
	for i in range(maxi(0, qi - 6), qi):
		body.add_child(UIKit.rich("[color=#6e5838]✓ %s[/color]" % J.str(qs[i].text), 13, UIKit.INKDIM))

func _side_tab(body: VBoxContainer) -> void:
	var st = sq(); var any = false
	var lst = D.get("side", []).filter(func(x): return st.has(x.id))
	lst.sort_custom(func(a, b): return (1 if st[a.id].done else 0) < (1 if st[b.id].done else 0))
	for x in lst:
		var e = st.get(x.id)
		if e == null: continue
		any = true; e.new = false
		var box = VBoxContainer.new(); box.add_theme_constant_override("separation", 3); body.add_child(box)
		var head = "[b]%s[/b]" % T(x.title) + ("　[color=#3f7a4a]完成[/color]" if e.done else "")
		box.add_child(UIKit.rich(head, 15, UIKit.INKTXT))
		if x.get("desc") != null: box.add_child(UIKit.rich(T(x.desc), 13, UIKit.INKDIM))
		if not e.done:
			var s = x.steps[int(e.step)]
			var pr = _step_prog(x, e)
			var line = "第 %d/%d 步：%s" % [int(e.step) + 1, x.steps.size(), T(s.text)]
			if s.get("pay") != null: line += "　[color=#6e5838]（%s）[/color]" % _rtext(s.pay)
			if s.get("m") != null and int(s.get("n", 1)) > 1: line += "　[color=#9c2219]%d/%d[/color]" % pr
			box.add_child(UIKit.rich(line, 14, UIKit.INKTXT))
			if s.get("pay") != null:
				var b = UIKit.btn(T(["交俾佢", "交給他"]), "gold", true)
				var xx = x; var ee = e
				b.pressed.connect(func(): pay_step(xx, ee); open()); b.size_flags_horizontal = Control.SIZE_SHRINK_END; box.add_child(b)
		body.add_child(UIKit.hsep())
	if not any: body.add_child(UIKit.rich("暫時未有支線。巡陰時打贏地頭王、發現地標，會有鬼搵你幫手。", 14, UIKit.INKDIM))

func _daily_tab(body: VBoxContainer) -> void:
	var q = dq(); var hr: Array = D.get("daily_hr", [])
	if hr.size():
		var i = (hash(q.day) % hr.size() + hr.size()) % hr.size()
		body.add_child(UIKit.rich("[b]冼小姐[/b]：%s" % T(hr[i]), 14, UIKit.INKTXT))
		body.add_child(UIKit.hsep())
	for e in q.list:
		var x = ddef(e.id)
		if x.is_empty(): continue
		var p = dprog(e)
		var hb = HBoxContainer.new(); hb.add_theme_constant_override("separation", 8); body.add_child(hb)
		var vb = VBoxContainer.new(); vb.size_flags_horizontal = Control.SIZE_EXPAND_FILL; vb.add_theme_constant_override("separation", 2); hb.add_child(vb)
		vb.add_child(UIKit.rich(("[color=#6e5838]✓ %s[/color]" if e.got else "%s") % T(x.text), 15, UIKit.INKTXT))
		var bar = ProgressBar.new(); bar.max_value = p[1]; bar.value = p[0]; bar.show_percentage = false; bar.custom_minimum_size = Vector2(0, 6)
		bar.add_theme_stylebox_override("background", UIKit.sb(Color(0, 0, 0, 0.12), 3)); bar.add_theme_stylebox_override("fill", UIKit.sb(Color("#c2362b"), 3))
		vb.add_child(bar)
		vb.add_child(UIKit.rich(LocF.tpl("[color=#6e5838]%d/%d　獎勵：%s[/color]") % [p[0], p[1], _rtext(x.r)], 12, UIKit.INKDIM))
		if e.got or p[0] < p[1]:   # [p71] 已領／未達標：灰字，唔畫似可按嘅掣
			var ng = UIKit.rich("[color=#8a7a62]%s[/color]" % LocF.s("已領" if e.got else "未達成"), 14, UIKit.INKDIM); ng.size_flags_vertical = Control.SIZE_SHRINK_CENTER; ng.custom_minimum_size = Vector2(64, 0); hb.add_child(ng)
		else:
			var b = UIKit.btn("領取", "gold", true); var ee = e
			b.pressed.connect(func(): claim_daily(ee); open()); b.size_flags_vertical = Control.SIZE_SHRINK_CENTER; hb.add_child(b)
		body.add_child(UIKit.hsep())
	var done = q.list.filter(func(e): return e.got).size()
	var brow = HBoxContainer.new(); brow.add_theme_constant_override("separation", 8); body.add_child(brow)
	var stamp = TextureRect.new(); stamp.texture = PtGfx.tex("ico_stamp"); stamp.custom_minimum_size = Vector2(44, 44)
	stamp.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; stamp.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	stamp.modulate = Color(1, 1, 1, 1.0 if q.bonus else 0.25); stamp.rotation = -0.2 if q.bonus else 0.0; stamp.pivot_offset = Vector2(22, 22)
	brow.add_child(stamp)
	var bl = UIKit.rich(LocF.tpl("全勤獎（%d/%d）：%s%s　連續全勤 %d 日（7 日有紫箱）") % [done, q.list.size(), _rtext(D.daily_bonus.r), LocF.s("　已領") if q.bonus else "", int(J.num(q.get("streak", 0)))], 13, UIKit.INKDIM)
	bl.size_flags_horizontal = Control.SIZE_EXPAND_FILL; brow.add_child(bl)

func _rtext(r: Dictionary) -> String:
	var names = {"coins": "冥幣", "exp": "好評", "buns": "壽包", "planks": "棺材板", "wood": "槐木", "rice": "糯米", "troops": "陰兵"}
	var out = []
	for k in r:
		if k == "chest": out.append(LocF.s({"g": "綠箱", "b": "藍箱", "p": "紫箱"}[r[k]]))
		else: out.append("%s %d" % [LocF.s(names.get(k, k)), int(r[k])])
	return LocF.join(out)

# 收編劇情：第一次收服名鬼（巡陰簽約／打贏地頭王）
func recruit_scene(k: String, tail: Array = []):
	var R = D.get("recruit", {})
	if not R.has(k): return null
	var G = J.G.get("GHOSTS")
	if G is Dictionary and G.has(k):
		var nm = J.str(G[k].name); var m = DB.D.get("SPEAKER_ART", {})
		if not m.has(nm) and Art.char_h(k) > 0: m[nm] = k
	var lines = []; var zh = {}
	for l in R[k] + tail:
		var txt = l[1]
		if txt is Array: zh[txt[0]] = txt[1]; txt = txt[0]
		lines.append([l[0], txt])
	if zh.size():
		J.mc(J.G.get("LANG"), "add", [zh])
		if not DB.D.has("LANG_ZH"): DB.D.LANG_ZH = {}
		DB.D.LANG_ZH.merge(zh, true)
	return {"style": "talk", "bg": "village", "lines": lines}

# 村內閒聊：雜鬼按 id 固定揀一種性格
static func fodder_pers(g: Dictionary) -> Dictionary:
	var FP: Dictionary = DB.D.get("FODDER_PERS", {})
	var k = str(g.get("k", ""))
	if not FP.has(k) or FP[k].is_empty(): return {}
	var arr: Array = FP[k]
	return arr[abs(str(g.get("id", k)).hash()) % arr.size()]

# 返回可直接 DB.L() 嘅句子 key 列表（名鬼用 CHATTER，雜鬼用性格句，冇就退返類型 CHATTER）
static func chatter_pool(g: Dictionary) -> Array:
	var k = str(g.get("k", ""))
	if DB.D.get("FODDER", {}).has(k):
		var p = fodder_pers(g)
		if not p.is_empty(): return p.lines + DB.D.CHATTER.get(k, [])
	return DB.D.get("CHATTER", {}).get(k, [])

# 測試用
func t_pay(id: String) -> void:
	var x = sdef(id); var e = sq().get(id)
	if e != null: pay_step(x, e)
func t_chat() -> void:
	for g in [{"k": "youhun", "id": 3}, {"k": "youhun", "id": 7}, {"k": "egui", "id": "a1"}, {"k": "n30_pelesit", "id": 1}, {"k": "baiwu", "id": 2}]:
		var p = fodder_pers(g); var pool = chatter_pool(g)
		print("CHAT ", g.k, " pers=", p.get("id", "-"), " enter=", DB.L(p.get("enter", "")), " n=", pool.size(), " ", DB.L(pool[0]))

func t_dump() -> void:
	for k in sq(): print("SQ ", k, " ", sq()[k])
	print("DQ ", dq())

func t_pgchat() -> void:
	var CD = J.G.get("CHAT_DATA")
	for k in ["pg_ji", "pg_ex", "n30_qionggui"]: print("PGCHAT ", k, " ", CD.named.get(k, []).size(), " ", CD.named.get(k, [[""]])[0])

# 測試：直接播某場劇情（beat id 或 side id:start/end/after<n>）
func t_play(id: String, part: String = "") -> void:
	for b in D.get("beats", []):
		if b.id == id: play_beat(b, null if part == "" else part == "f"); return
	var x = sdef(id)
	if x.is_empty(): print("t_play: no ", id); return
	if part == "end": _story(x.end)
	elif part.begins_with("after"): _story(x.steps[int(part.substr(5))].after)
	else: _story(x.start)
