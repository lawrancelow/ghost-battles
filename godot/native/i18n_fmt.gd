# [i18n 第二期 C 組] native/ 模塊共用：先查表後格式化、按語言標點
# 用法：const I = preload("res://native/i18n_fmt.gd")
#   I.f("今晚 %d 個魂%s。", [n, x])  ＝ 外語先查「今晚 %d 個魂%s。」嘅譯文再填值；繁中／粵語＝原句 % 值（逐字不變）
#   I.t("解鎖：") ＝ 外語查表；繁中／粵語原字奉還（唔經 N()，免得換名次數變）
#   I.join(arr, "、")／I.comma()／I.colon() 等：繁中／粵語永遠係原本嘅全形標點
# 唔係 native 模塊（冇 run()），唔使入 ACTIVE.txt
extends RefCounted

static func on() -> bool: return DB.foreign or DB.pseudo

static func t(s) -> String:
	var z = J.str(s)
	if z == "" or not on(): return z
	var r = J.str(DB.N(z))
	return DB.tx(z) if r == z and DB.foreign else r   # dict_key／internal 字（例：嚇法「電話」、鬼名）N() 唔換，顯示層 tx() 先有譯文

# 已填好值嘅譯文：登記做「已譯」，免得顯示層再查一次當缺譯（日文／簡中有漢字）
static func mark(s: String) -> String:
	if DB.foreign and DB._out.size() < 60000: DB._out[s] = true
	return s

static func f(tpl: String, args = []) -> String:
	if not on(): return tpl % args if (args is Array and args.size() > 0) or not (args is Array) else tpl
	var r = t(tpl)
	r = r % args if (args is Array and args.size() > 0) or not (args is Array) else r
	return mark(r)

# {名} 模板：值照填（唔再查表；要譯嘅值自己先 t()）
static func lf(tpl: String, v: Dictionary) -> String:
	var r = t(tpl)
	for k in v: r = r.replace("{" + k + "}", J.str(v[k]))
	return mark(r) if on() else r

static func _l() -> String: return DB.loc if DB.foreign else "zh"

# 列舉頓號「、」
static func dun() -> String:
	match _l():
		"en", "ko": return ", "
		_: return "、"
# 句中逗號「，」
static func comma() -> String:
	match _l():
		"en", "ko": return ", "
		"ja": return "、"
		_: return "，"
# 全形冒號「：」
static func colon() -> String:
	match _l():
		"en", "ko": return ": "
		_: return "："
# 分隔「・」
static func dot() -> String:
	match _l():
		"en": return " · "
		"zh_Hans": return "·"
		_: return "・"
# 「＋」連接
static func plus() -> String:
	match _l():
		"en", "ko": return " + "
		_: return "＋"
# 分號「；」
static func semi() -> String:
	match _l():
		"en", "ko": return "; "
		_: return "；"
# 全形括號（x）
static func paren(s: String) -> String:
	match _l():
		"en", "ko": return " (" + s + ")"
		_: return "（" + s + "）"
# 引號「x」
static func quot(s: String) -> String:
	match _l():
		"en", "ko": return "“" + s + "”"
		_: return "「" + s + "」"
# 書名號《x》（韓文用〈〉、英文用引號）
static func title(s: String) -> String:
	match _l():
		"en": return "“" + s + "”"
		"ko": return "〈" + s + "〉"
		_: return "《" + s + "》"

static func join(arr: Array, zh_sep: String) -> String:
	var sp = zh_sep
	if on():
		match zh_sep:
			"、": sp = dun()
			"，": sp = comma()
			"・": sp = dot()
			"＋": sp = plus()
			"；": sp = semi()
			"：": sp = colon()
	var a = []
	for x in arr: a.append(J.str(x))
	return sp.join(a)

# 「萬」單位：外語英韓用 K（12.3K）；日文／簡中「万」；繁中粵語唔經呢度（原本寫法不變）
static func wan(n: float, digits := 1) -> String:
	var l = _l()
	if l == "en" or l == "ko": return _trim(("%." + str(digits) + "f") % (n / 1000.0)) + "K"
	return _trim(("%." + str(digits) + "f") % (n / 10000.0)) + ("万" if l == "zh_Hans" or l == "ja" else "萬")

static func _trim(s: String) -> String:
	if s.contains("."):
		while s.ends_with("0"): s = s.substr(0, s.length() - 1)
		if s.ends_with("."): s = s.substr(0, s.length() - 1)
	return s

# 名（鬼名／物品名）：外語查表；「品種・綽號」呢類拼名逐段譯再用語言分隔號接返
static func nm(s) -> String:
	var z = J.str(s)
	if not on() or z == "": return z
	var r = t(z)
	if r != z or not z.contains("・"): return r
	var a = []
	for p in z.split("・"): a.append(t(p))
	return mark(dot().join(a))

# 單獨左括號（右括號喺譯文入面）：英韓「 (」
static func lp() -> String:
	match _l():
		"en", "ko": return " ("
		_: return "（"
