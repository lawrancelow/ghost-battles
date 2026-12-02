# [i18n 第二期 B 組] street／tower／tower_unit／tower_lift／station 共用：整句模板、按語言分隔符、萬→K、港式樓層名按語言生成
# 原則：
# - 繁中／粵語（DB.foreign、DB.pseudo 都係 false）：照舊拼字，出嚟嘅字同改前逐字一樣（模板＝原本拼接嘅字面）。
# - 外語／偽語言：先查成句模板（語序由譯文決定），再填參數；參數係中文（鬼名、樓層名、物件名…）就逐個經 DB.N() 翻譯。
# - 模板未有譯文（翻譯組未譯）：拆返模板字面碎片逐段查表（＝改前嘅拼法），唔會成句退回中文。
# 新模板句登記喺 tools/i18n/new_templates_B.json，交翻譯組按四語譯。
extends RefCounted

static var _cjk: RegEx = null

static func xl() -> bool: return DB.foreign or DB.pseudo

static func has_cjk(s: String) -> bool:
	if _cjk == null: _cjk = RegEx.create_from_string("[\\x{3400}-\\x{9fff}\\x{f900}-\\x{faff}]")
	return _cjk.search(s) != null

# 填 {k}：由左至右掃一次（參數值入面就算有花括號都唔會再當模板）
static func fill(t: String, a: Dictionary) -> String:
	if a.is_empty() or not t.contains("{"): return t
	for k in a: if a[k] is Array: a = _unwrap(a); break
	var out := ""; var i := 0; var n := t.length()
	while i < n:
		var c = t[i]
		if c == "{":
			var j = t.find("}", i + 1)
			if j > i:
				var k = t.substr(i + 1, j - i - 1)
				if a.has(k): out += str(a[k]); i = j + 1; continue
		out += c; i += 1
	return out

static func _unwrap(a: Dictionary) -> Dictionary:
	var b := {}
	for k in a: b[k] = (str(a[k][0]) if a[k].size() else "") if a[k] is Array else a[k]
	return b

# 參數：中文字串經 N() 翻譯（外語）；數字等原樣；[x]＝已經翻譯好／唔使翻譯（原樣填）
static func arg(v) -> String:
	if v is Array: return str(v[0]) if v.size() else ""
	var s = v if v is String else J.str(v)
	if s != "" and has_cjk(s):
		var r = str(DB.N(s))
		if r == s and DB.foreign and DB.key_of(s) != null: r = DB.tx(s)   # 只喺顯示層翻譯嘅 key（怕／不怕、職業字等 dict_key）
		return r
	return s

static func _translated(src: String) -> bool:
	if not DB.foreign: return true   # 偽語言：N() 已經加長／標記
	var k = DB.key_of(src)
	var tt = DB.get("_tt")   # 第一期 db_impl 嘅當前語言表（A 組如改名，呢度要跟）
	return k != null and (tt == null or (tt as Dictionary).has(k))

# 模板未有譯文：按 {k} 切開，字面碎片逐段查表（同改前一樣嘅拼法）
static func _pieces(t: String) -> String:
	var out := ""; var lit := ""; var i := 0; var n := t.length()
	while i < n:
		if t[i] == "{":
			var j = t.find("}", i + 1)
			if j > i:
				out += _piece(lit); lit = ""
				out += t.substr(i, j - i + 1); i = j + 1; continue
		lit += t[i]; i += 1
	return out + _piece(lit)

static var _pc := {}
static func _piece(s: String) -> String:
	if s == "" or not has_cjk(s): return s
	if DB.key_of(s) != null: return str(DB.N(s))
	var ck = DB.loc + "|" + s
	if _pc.has(ck): return _pc[ck]
	var r = str(DB.N(s))
	var st = s.strip_edges()
	if st != s and DB.key_of(st) != null:
		var a = s.find(st)
		r = s.substr(0, a) + str(DB.N(st)) + s.substr(a + st.length())
	else:
		# 由左至右揀最長嘅已知碎片（例如「伯伯嘅」＝「伯伯」＋「嘅」）；拆唔晒就照用原文
		var out := ""; var i := 0; var n := s.length(); var okk := true
		while i < n:
			var hit := 0
			for L in range(n - i, 0, -1):
				var sub = s.substr(i, L)
				if DB.key_of(sub) != null: hit = L; break
			if hit > 0: out += str(DB.N(s.substr(i, hit))); i += hit
			elif not has_cjk(s[i]): out += s[i]; i += 1
			else: okk = false; break
		if okk: r = out
	if _pc.size() > 2000: _pc.clear()
	_pc[ck] = r
	return r

# 外語：src＝模板繁中原文（查表用），tr＝模板已查表結果
static func fx(src: String, tr: String, a: Dictionary) -> String:
	if not _translated(src): tr = _pieces(src)
	var b := {}
	for k in a: b[k] = arg(a[k])
	var r = fill(tr, b)
	if DB.foreign and DB.has_method("_keep_recent"): DB._keep_recent(r)   # 顯示層 tx() 再見到呢句唔當缺譯
	return r

# 樓裡有鬼（字串係粵語原句、冇 T()）：繁中／粵語原樣拼；外語查整句模板
static func F(t: String, a: Dictionary = {}) -> String:
	if not xl(): return fill(t, a)
	return fx(t, str(DB.N(t)), a)

# 單句（冇參數）外語即刻查表（例如之後會再拼埋其他字、或者會畀程式截字）
static func S(t: String) -> String:
	if not xl(): return t
	return str(DB.N(t))

# 全形空格（HUD 分段）：中日「　」，英韓兩個半形空格
static func gap() -> String:
	return "  " if xl() and DB.loc in ["en", "ko"] else "　"

# 全形冒號：中日「：」，英韓「: 」
static func colon() -> String:
	return ": " if xl() and DB.loc in ["en", "ko"] else "："

# 名單分隔：中日「、」，英韓「, 」
static func sep() -> String:
	return ", " if DB.loc in ["en", "ko"] else "、"
# 斜線分隔：中日「／」，英韓「/」
static func slash() -> String:
	return " / " if DB.loc in ["en", "ko"] else "／"

static func join(a: Array, s: String = "、") -> String:
	if not xl(): return s.join(a)
	var b: Array = []
	for x in a: b.append(arg(x))
	if s == "、": return sep().join(b)
	if s == "／": return slash().join(b)
	return s.join(b)

# 大數：中文「1.5萬」；英日韓「15.0K」（萬唔係英日韓嘅單位）
static func big(v: float, wan: String) -> String:
	if v < 10000: return J.str(v)
	if DB.foreign and DB.loc != "zh_Hans": return J.str(J.mc(v / 1000.0, "toFixed", [1.0])) + "K"
	return J.str(J.mc(v / 10000.0, "toFixed", [1.0])) + wan

# ---------- 樓層名（BLD.levels 港式計法：地庫／地下／一樓…十樓／天台）----------
# 日韓譯文「地下」「一樓」都係 1階／1층（撞名），所以外語唔查表，按位置用當地計法生成：
#   英：Basement／Ground Floor／1st Floor…／Rooftop（英式，同港式一樣）
#   日：地下／1階（地下）／2階（一樓）…／屋上　　韓：지하／1층／2층…／옥상（地面層＝1，一樓＝2）
#   簡中：地库／地下／一楼…／天台（照港式／大馬寫法，冇撞名）
# 字面用 \u 寫（唔好畀 extract.py 當成介面字／internal_cmp 抽出嚟）。繁中／粵語原字奉還。回傳值已翻譯，做模板參數時用 [x] 包住（唔好再經 N()）。
const _CNUM := {"\u4e00": 1, "\u4e8c": 2, "\u4e09": 3, "\u56db": 4, "\u4e94": 5, "\u516d": 6, "\u4e03": 7, "\u516b": 8, "\u4e5d": 9, "\u5341": 10}
static func _cn_int(s: String) -> int:
	if s.is_valid_int(): return int(s)
	if s == "": return -1
	if s.length() == 1: return int(_CNUM.get(s, -1))
	var i = s.find("\u5341")
	if i < 0: return -1
	var a = 1 if i == 0 else int(_CNUM.get(s.substr(0, i), -1))
	var b = 0 if i == s.length() - 1 else int(_CNUM.get(s.substr(i + 1), -1))
	return -1 if a < 0 or b < 0 else a * 10 + b
# 港式樓層名 → 位置：-1 地庫、0 地下、n＝n 樓、100 天台；認唔到＝-99
static func floor_no(s: String) -> int:
	if s == "\u5730\u5eab": return -1
	if s == "\u5730\u4e0b": return 0
	if s == "\u5929\u53f0": return 100
	if s.ends_with("\u6a13"): var n = _cn_int(s.substr(0, s.length() - 1)); return n if n > 0 else -99
	return -99
static func _ord(n: int) -> String:
	var t = "th"
	if n % 100 < 11 or n % 100 > 13: t = {1: "st", 2: "nd", 3: "rd"}.get(n % 10, "th")
	return str(n) + t
static func floor_name(s0) -> String:
	var s = J.str(s0)
	if not xl(): return s
	if not DB.foreign: return str(DB.N(s))   # 偽語言
	var n = floor_no(s); var L = DB.loc; var r = ""
	if n == -99: r = str(DB.N(s))
	elif L == "en": r = "Basement" if n == -1 else ("Ground Floor" if n == 0 else ("Rooftop" if n == 100 else _ord(n) + " Floor"))
	elif L == "ja": r = "\u5730\u4e0b" if n == -1 else ("\u5c4b\u4e0a" if n == 100 else str(n + 1) + "\u968e")
	elif L == "ko": r = "지하" if n == -1 else ("옥상" if n == 100 else str(n + 1) + "층")
	else: r = s.replace("\u6a13", "\u697c").replace("\u5730\u5eab", "\u5730\u5e93")
	if DB.has_method("_keep_recent"): DB._keep_recent(r)
	return r
