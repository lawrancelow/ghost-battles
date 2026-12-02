# [i18n 第二期 D 組] 顯示文字小工具：整句模板、分隔符、韓文助詞、品級名、樓層名
# 原則：繁中／粵語（DB.foreign＝false 又唔係偽語言）一律「原樣」——同改之前逐字一樣，唔多唔少咁經 N()；
#       外語先用繁中模板查表（DB.N），參數入面嘅字串（鬼名、地名）亦經 DB.N 翻譯，再填值；韓文最後解助詞。
# 新模板句（表入面未有）外語會退回繁中，等翻譯組譯（清單：tools/i18n/new_templates_D.json）。
class_name LocF
extends RefCounted

static func on() -> bool: return DB.foreign or DB.pseudo

# 單句：外語查表；中文原樣
static func s(x: Variant) -> String:
	var t = str(x)
	if not on() or t == "": return t
	return ko(_tr1(t))

# 外語翻譯一句：整句有 key 就查；冇就試拆開逐段查（資料層砌好嘅字：「打工：伐木場」「【技能】說明」「雜鬼・暱稱」、多行）
static func _tr1(t: String) -> String:
	if DB.pseudo and not DB.foreign and (t.contains("%") or t.contains("{")): return "⟦" + t + "⟧"   # 偽語言：有佔位符嘅句唔加長（加長會複製 %d，之後 % 會報錯）
	if t == "" or not _has_cjk(t): return str(DB.N(t))
	if t == "阿福" or t == "阿慧":   # 主角預設名（名冊、隊伍等直接攞 g.name）：用該語言主角名（Ah Fook／아복…）
		var H = DB.HERO_LOC.get(DB.loc, {})
		if not H.is_empty(): return str(H.m[0] if t == "阿福" else H.f[0])
	var k0 = DB.key_of(t)
	if k0 != null: return DB.tx(t) if DB._disp.has(k0) else str(DB.N(t))   # 字典鍵／內部比較字（鬼名等）：N() 唔換，用顯示層譯文
	if t.contains("\n"):
		var ls = PackedStringArray()
		for ln in t.split("\n"): ls.append(_tr1(ln) if ln != "" else ln)
		return "\n".join(ls)
	if t.begins_with("【") and t.find("】") > 1:
		var j = t.find("】")
		return "【" + _tr1(t.substr(1, j - 1)) + "】" + _tr1(t.substr(j + 1))
	var i = t.find("：")
	if i > 0 and i < t.length() - 1 and DB.key_of(t.substr(0, i + 1)) != null:
		return str(DB.N(t.substr(0, i + 1))) + _tr1(t.substr(i + 1))
	if t.contains("　"):
		var sp = PackedStringArray()
		for q in t.split("　"): sp.append(_tr1(q) if q != "" else q)
		return p("　").join(sp)
	if t.contains("・"):
		var out = PackedStringArray()
		for q in t.split("・"): out.append(str(DB.N(q)) if q != "" else q)
		return "・".join(out)
	return str(DB.N(t))

# 模板（之後由呼叫者自己 % 填值）：外語查表；中文原樣。用喺各模塊自己嘅 T()/S() 出口
static func tpl(x: Variant) -> String:
	var t = str(x)
	if not on() or t == "": return t
	return _tr1(t)

# 參數：字串經 N() 翻譯（數字、已譯字照舊）
static func _arg(v: Variant) -> Variant:
	if v is String or v is StringName:
		var t = str(v)
		if t == "" or not _has_cjk(t): return t
		return _tr1(t)
	return v

static func _has_cjk(t: String) -> bool:
	for i in t.length():
		var u = t.unicode_at(i)
		if (u >= 0x3400 and u <= 0x9fff) or (u >= 0xf900 and u <= 0xfaff): return true
	return false

# 模板＋參數：args 係 Array（printf %s／%d）或 Dictionary（{k}）。中文：tpl % args 原樣；外語：先查表再填
static func f(tpl: String, args: Variant = []) -> String:
	if not on(): return _fill(tpl, args, false)
	return ko(_fill(_tr1(tpl), args, true))

# T(粵, 中) 版：中文／粵語＝DB.N(揀咗嗰句 % args)（同原本 T("…" % x, "…" % x) 一樣）；外語用中文模板查表
static func t(yue: String, zh: String, args: Variant = []) -> String:
	if not on(): return str(DB.N(_fill(yue if DB.lang == "yue" else zh, args, false)))
	return ko(_fill(_tr1(zh), args, true))

# 同上，但中文／粵語唔經 N()（原本個 T 唔換名嘅檔：garrison、kpi_data、zone_data 等）
static func t0(yue: String, zh: String, args: Variant = []) -> String:
	if not on(): return _fill(yue if DB.lang == "yue" else zh, args, false)
	return ko(_fill(_tr1(zh), args, true))

static func _fill(tpl: String, args: Variant, tr: bool) -> String:
	if args is Dictionary:
		var r = tpl
		for k in args: r = r.replace("{" + str(k) + "}", str(_arg(args[k]) if tr else args[k]))
		return r
	if args is Array:
		if (args as Array).is_empty(): return tpl
		var a: Array = []
		for v in args: a.append(_arg(v) if tr else v)
		return tpl % a
	return tpl % [_arg(args) if tr else args]

# 列舉分隔：中文原樣（sep 預設「、」）；英韓「, 」；日「、」；簡中照用 sep
static func join(arr: Variant, sep := "、") -> String:
	var a = PackedStringArray()
	for v in arr: a.append(str(v))
	return sep_for(sep).join(a)

static func sep_for(sep: String) -> String:
	if not DB.foreign: return sep
	match DB.loc:
		"en", "ko":
			if sep in ["、", "，", "；", ",", "／"]: return ", " if sep != "／" else " / "
			if sep == "・": return " · "
		"ja":
			if sep == "，": return "、"
	return sep

# 全形標點：英韓用半形加空格（「：」→ ": "、「（」→ " ("、「）」→ ")"）；中日照舊
static func p(ch: String) -> String:
	if not DB.foreign: return ch
	if DB.loc == "ja": return "、" if ch == "，" else ch
	if not (DB.loc in ["en", "ko"]): return ch
	match ch:
		"：": return ": "
		"（": return " ("
		"）": return ")"
		"，": return ", "
		"、": return ", "
		"；": return "; "
		"！": return "! "
		"｜": return " | "
		"　": return "  "
	return ch

# ---------------- 韓文助詞 ----------------
# 譯文寫法：名詞後面跟「이(가)／을(를)／은(는)／과(와)／와(과)／(으)로／(이)라／아(야)」，按前一個字有冇收音揀一個。
# 前一個字唔係韓文（英文字母等）就保留括號寫法（韓國介面通行做法）。數字按讀音。
const _JOSA := [["이(가)", "이", "가"], ["을(를)", "을", "를"], ["은(는)", "은", "는"], ["과(와)", "과", "와"], ["와(과)", "과", "와"], ["아(야)", "아", "야"], ["(이)라", "이라", "라"], ["(이)나", "이나", "나"], ["(이)랑", "이랑", "랑"], ["(이)여", "이여", "여"]]
const _NUM_BATCHIM := {"0": 1, "1": 2, "2": 0, "3": 1, "4": 0, "5": 0, "6": 1, "7": 2, "8": 2, "9": 0}   # 0 冇收音、1 有、2 ㄹ收音

static func ko(s: String) -> String:
	if DB.loc != "ko" or s.find("(") < 0: return s
	var r = s
	for j in _JOSA:
		var pat: String = j[0]
		var i = r.find(pat)
		while i > 0:
			var b = _batchim(r, i)
			if b < 0: i = r.find(pat, i + pat.length()); continue
			var rep: String = j[1] if b > 0 else j[2]
			r = r.substr(0, i) + rep + r.substr(i + pat.length())
			i = r.find(pat, i + rep.length())
	var k = r.find("(으)로")
	while k > 0:
		var b2 = _batchim(r, k)
		if b2 < 0: k = r.find("(으)로", k + 4); continue
		var rep2 = "으로" if b2 == 1 else "로"   # ㄹ收音用「로」
		r = r.substr(0, k) + rep2 + r.substr(k + 4)
		k = r.find("(으)로", k + rep2.length())
	return r

# 前一個字：-1＝唔知（唔係韓文／數字）、0＝冇收音、1＝有收音、2＝ㄹ收音
static func _batchim(s: String, i: int) -> int:
	var j = i - 1
	while j >= 0 and s[j] in ["'", "’", "\"", "”", "」", "』", "》", "〉", ")", "]", "*"]: j -= 1   # 引號、括號後面照睇引號入面最後一個字
	if j < 0: return -1
	var u = s.unicode_at(j)
	if u >= 0xAC00 and u <= 0xD7A3:
		var jong = (u - 0xAC00) % 28
		if jong == 0: return 0
		return 2 if jong == 8 else 1
	var ch = s[j]
	if _NUM_BATCHIM.has(ch): return _NUM_BATCHIM[ch]
	return -1

# ---------------- 品級名（soul_data.PINS 單字 → 顯示名）----------------
# 中文照舊出單字（凡／靈／煞／王…）；外語出 D34 品級全名（凡魂／靈鬼／煞鬼／鬼王／冥君／幽皇 經查表）
const PIN_FULL := {"凡": "凡魂", "靈": "靈鬼", "煞": "煞鬼", "王": "鬼王", "冥": "冥君", "幽": "幽皇"}
static func pin(x: Variant) -> String:
	var c = str(x)
	if not on(): return c
	return s(PIN_FULL.get(c, c))

# ---------------- 寶箱顏色（藍／紫／綠／金…）----------------
const BOX := {"綠": "綠箱", "藍": "藍箱", "紫": "紫箱", "金": "金箱", "紅": "紅箱"}
static func box(c: String) -> String:
	return s(BOX.get(c, c + "箱"))

# 寶箱＋數量：中文原樣（zh_text 可以有 %s 代顏色字）；外語「<箱名> ×n」（前面有「，」就換該語言逗號）
static func box_n(c: String, n: int, zh_text: String) -> String:
	if not on(): return (zh_text % c) if zh_text.contains("%s") else zh_text
	return (p("，") if zh_text.begins_with("，") else "") + box(c) + " ×%d" % n

# 劇情行用嘅 [粵, 中] 一對（QX.recruit_scene 等）：中文原樣；外語兩格都放譯好嘅句（L() 查唔到就原句照出）
static func pair(yue: String, zh: String, args: Variant = []) -> Array:
	if not on(): return [_fill(yue, args, false), _fill(zh, args, false)]
	var tr = f(zh, args)
	return [tr, tr]

# 品質字（藍／紫／名／主，存檔同比較用中文單字）：外語出顯示名
const QUAL := {"藍": "品質・藍", "紫": "品質・紫", "名": "品質・名", "主": "品質・主", "綠": "品質・綠"}
static func qual(q: Variant) -> String:
	var c = str(q)
	if not on() or not QUAL.has(c): return c
	return s(QUAL[c]) if DB.key_of(QUAL[c]) != null else c   # 新 key 未譯之前照出原字（同改之前一樣）

# 中文數字字串（"一二三四五六"）第 i 個：中文原樣；外語用阿拉伯數字（i 由 0 起，即 i+1）
static func cn_num(cn: String, i: int) -> String:
	if not on(): return cn[i] if i >= 0 and i < cn.length() else str(i + 1)
	return str(i + 1)

# 粵／中兩句參數唔同（例：貨品名粵語版、中文版）：
# t2 ＝ 原本 T([粵 % 粵參數, 中 % 中參數])（DB.N 揀咗嗰句）；pair2 ＝ 劇情行 [粵句, 中句]
static func t2(yue: String, ya: Variant, zh: String, za: Variant) -> String:
	if not on(): return str(DB.N(_fill(yue, ya, false) if DB.lang == "yue" else _fill(zh, za, false)))
	return f(zh, za)

static func pair2(yue: String, ya: Variant, zh: String, za: Variant) -> Array:
	if not on(): return [_fill(yue, ya, false), _fill(zh, za, false)]
	var tr = f(zh, za)
	return [tr, tr]

# 內部比較／字典鍵（dict_key、internal_cmp）嘅中文字（閒著、等級、遠程、鬼名…）：中文原樣；外語用顯示層譯文（DB.tx）。
# 注意：第一期語言表入面呢類 key 有 152 條譯者照留咗中文（見 D 組報告），要翻譯組補譯先會變外文；程式唔使再改。
static func disp(x: Variant) -> String:
	var c = str(x)
	if not on(): return c
	return DB.tx(c)

# 碎片拼接嘅收尾括號：前半段（譯文）用半形「(」就配「)」，否則照舊「）」（中文一律「）」）
static func close_for(prefix: String) -> String:
	return ")" if on() and prefix.contains("(") and not prefix.contains("（") else "）"

# 新整句模板（翻譯組未譯之前表入面冇）：中文／粵語一律用 old（即原本拼接寫法，逐字唔變）；
# 外語：模板有譯文就用整句模板，未有就照用舊碎片拼接（唔會比改之前差）。清單：tools/i18n/new_templates_D.json
static func nf(tpl: String, args: Variant, old: String) -> String:
	if not on(): return old
	if DB.key_of(tpl) != null: return f(tpl, args)
	return ko(old)
