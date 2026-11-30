# 數據表（由網頁版 JS 自動導出：tools/dump_data.js → data/core.json）＋ 對白語言 L()/Lf()
extends Node

var D = {}
var RIGS = {}
var lang = "zh"   # 'zh' 中文 | 'yue' 粵語（舊有判斷全部照用；外語模式＝"zh"，即係用繁中句再查語言表）
# ---------------- [i18n] 介面語言（六個）：zh_Hans 简体中文｜zh_Hant 繁體中文｜yue 粵語｜en｜ja｜ko ----------------
# 粵語、繁中完全照舊（唔載語言表、唔掛 Translation）；其餘語言喺出口（N()、Label/Button 自動翻譯、canvas fillText）用「繁中原句」查 data/i18n/<語言>.json
const UI_LANGS := ["zh_Hans", "zh_Hant", "yue", "en", "ja", "ko"]
const UI_LANG_NAME := {"zh_Hans": "简体中文", "zh_Hant": "繁體中文", "yue": "粵語", "en": "English", "ja": "日本語", "ko": "한국어"}
const TL_LANGS := ["zh_Hans", "en", "ja", "ko"]
# 主角預設名喺各語言嘅寫法 [男, 女]（女主名待各語言小組確認：暫定）
const HERO_LOC := {"zh_Hans": ["阿福", "阿慧"], "en": ["Ah Fook", "Ah Wai"], "ja": ["阿福", "阿慧"], "ko": ["아복", "아혜"]}
var ui_lang := "zh_Hant"
var TL := {}          # 繁中原句 → 譯文
var TLF := {}         # 女主版譯文（同男主唔同先有）
var tl_on := false
var _tlc := {}        # 譯文快取（主角／語言一變就清）
var _tl_vals := {}    # 已經係譯文嘅字串（避免二次查表當缺譯）
var TL_MISS := {}     # 缺譯清單：繁中句 → 次數
var TLP := {}         # [i18n s3] 句型模板：繁中模板（{0}{1}…）→ 譯文模板
var _tpl_idx := {}    # 模板索引：首字 → [{re, holes, tgt}]；"" ＝ 以變數開頭嘅模板
var pseudo := false   # +60% 長度測試模式
var _ts_tr: Translation = null
signal ui_lang_changed(code)

func _ready() -> void:
	D = _load("res://data/core.json")
	RIGS = _load("res://data/rigs.json")
	fem_load()
	var cfg = ConfigFile.new()
	if cfg.load("user://settings.cfg") == OK:
		lang = cfg.get_value("ui", "dialogue_lang", "zh")
		ui_lang = str(cfg.get_value("ui", "lang", "yue" if lang == "yue" else "zh_Hant"))
		pseudo = bool(cfg.get_value("ui", "pseudo", false))
	if OS.has_environment("GB_LANG"): ui_lang = OS.get_environment("GB_LANG")   # 測試用
	if OS.has_environment("GB_PSEUDO"): pseudo = OS.get_environment("GB_PSEUDO") == "1"
	if not UI_LANGS.has(ui_lang): ui_lang = "zh_Hant"
	lang = "yue" if ui_lang == "yue" else "zh"
	_tl_load()

func _load(p: String) -> Dictionary:
	var f = FileAccess.open(p, FileAccess.READ)
	if not f: push_error("缺數據 " + p); return {}
	return JSON.parse_string(f.get_as_text())

func t(name: String) -> Variant: return D.get(name)

# 先查 LANG_ZH（用粵語原句做 key），之後先經 N() 換主角名（次序唔可以倒轉）
func L(s: Variant) -> Variant:
	if not (s is String): return s
	if lang != "zh":
		var y = D.get("LANG_YUE", {}).get(s)   # [opening] 中文原句嘅粵語版（story_v2.json "yue"；未填就照出中文）
		return N(y if y != null and y != "" else s)
	var z = D.get("LANG_ZH", {}).get(s)
	return N(z if z != null and z != "" else s)

func Lf(s: String, v: Dictionary = {}) -> String:
	var r: String = L(s)
	for k in v: r = r.replace("{" + k + "}", N(str(v[k])))
	return r

# ---------------- 主角名／性別：顯示時替換（2026-11-18 大改版 A 線） ----------------
# 存檔 S.hero = {"name":"阿福","full":"陳大福","en":"Kelvin","sex":"m","set":false}；冇呢欄／阿福＋男 → N() 原句奉還
# 劇本、對照表、內部鍵（SPEAKER_ART、qx.SPK、ART3、whatsapp who=="阿福"）全部照用「阿福」，只喺出口換
const HERO_M := {"name": "阿福", "full": "陳大福", "en": "Kelvin", "sex": "m", "set": false}
const HERO_F := {"name": "阿慧", "full": "陳嘉慧", "en": "", "sex": "f", "set": false}
const NAME_MAX := 6
const NAME_BAD := "{}[]<>%|\\\"'`=&;"
# 含有呢啲字嘅名唔收（會連環替換，或者撞內部講者鍵）
const NAME_RESERVED := ["阿福", "陳大福", "Kelvin", "少爺", "大小姐", "旁白", "系統", "內文", "我"]
var FEM := {}          # data/fem.json：{原句（粵語原句或中文版）: 女版句}，整句換
var _fem_sub: Array = []   # 長句 key（≥8 字），HTML 等整段文字入面逐句換用
var _nc := {}          # 已換結果快取（主角資料一變就清）
var _nsig := ""

func fem_load() -> void:
	FEM = {}; _fem_sub = []
	if FileAccess.file_exists("res://data/fem.json"):
		var o = _load("res://data/fem.json")
		if o is Dictionary:
			for k in o:
				if str(k).begins_with("_"): continue   # _note 之類註解欄
				if o[k] is String and o[k] != "": FEM[str(k)] = o[k]
	for k in FEM: if k.length() >= 8: _fem_sub.append(k)
	_fem_sub.sort_custom(func(a, b): return a.length() > b.length())
	_nc.clear(); _nsig = ""

# 而家個主角（native：J.G.S；後備模式：G.S）。冇就回 {}
func hero() -> Dictionary:
	var S = J.G.get("S")
	if not (S is Dictionary) or not S.has("hero"):
		var g = get_node_or_null("/root/G")
		S = g.S if g != null else null
	if S is Dictionary and S.get("hero") is Dictionary: return S.hero
	return {}

func hero_female() -> bool: return str(hero().get("sex", "m")) == "f"

func N(s: Variant) -> Variant:
	if not (s is String) or s == "": return s
	if s.contains("{"): s = s.replace("{主角}", "阿福").replace("{主角全名}", "陳大福")   # [opening] 文案誤寫佔位符：統一當「阿福」再換名，畫面永遠唔出花括號
	if tl_on or pseudo: return _N_tl(s)
	return _N_zh(s)

func _N_zh(s: String) -> String:
	var h = hero()
	if h.is_empty(): return s
	var f = str(h.get("sex", "m")) == "f"
	var nm = str(h.get("name", "阿福"))
	if nm == "阿福" and not f and str(h.get("full", "")) in ["", "陳大福"] and str(h.get("en", "")) in ["", "Kelvin"]: return s   # [namefix] 只改全名／英文名都要換
	if nm == "": nm = HERO_F.name if f else HERO_M.name
	var full = str(h.get("full", "")); if full == "": full = nm
	var en = str(h.get("en", "")); if en == "": en = nm
	var sig = "%s|%s|%s|%s" % [nm, full, en, f]
	if sig != _nsig: _nc.clear(); _nsig = sig
	var c = _nc.get(s)
	if c != null: return c
	var r: String = s
	if f:
		var w = FEM.get(s)
		if w != null: r = w
		else:
			for k in _fem_sub:
				if r.length() > k.length() and r.contains(k): r = r.replace(k, FEM[k])
	r = r.replace("陳大福", full).replace("阿福哥", nm + ("姐" if f else "哥")).replace("Kelvin", en).replace("阿福", nm)
	if f: r = r.replace("少爺", "大小姐")
	if _nc.size() > 6000: _nc.clear()
	_nc[s] = r
	return r

# 唔換名：場景本身指緊「另一個阿福」（例如嚇人玩法保安阿伯手機入面嘅舊同事阿福，女線唔應該識女主）
# 喺「阿」同「福」之間插零寬字（U+2060 WORD JOINER），顯示一樣，N() 唔會再認到
const KEEP_MARK := "\u2060"
func keep(s: Variant) -> Variant:
	if not (s is String): return s
	return s.replace("陳大福", "陳大" + KEEP_MARK + "福").replace("阿福", "阿" + KEEP_MARK + "福")

# 名字驗證（B 線改名卡用）：kind = "name"（名／稱呼）| "full"（全名）| "en"（英文名，可留空）
# 回傳 "" = 合格；否則係顯示俾玩家睇嘅原因（跟對白語言）
func name_check(s: String, kind := "name") -> String:
	var t = s.strip_edges()
	var yue = lang == "yue"
	if kind == "en" and t == "": return ""
	if t == "": return "名唔可以留空" if yue else "名字不能留空"
	var mx = 16 if kind == "en" else NAME_MAX
	if t.length() > mx: return ("最多 %d 個字" if yue else "最多 %d 個字") % mx
	for i in t.length():
		var ch = t[i]
		if NAME_BAD.contains(ch) or ch.unicode_at(0) < 32: return ("唔可以用「%s」" if yue else "不能使用「%s」") % ch
	if kind == "en":
		for i in t.length():
			var u = t.unicode_at(i)
			if u > 126: return "英文名只可以用英文字母" if yue else "英文名只能用英文字母"
	for w in NAME_RESERVED:
		if t.contains(w) and not (kind != "name" and w == "我"): return ("「%s」係保留字，換個名啦" if yue else "「%s」是保留字，請換個名字") % w
	return ""

func name_ok(s: String, kind := "name") -> bool: return name_check(s, kind) == ""

# 砌一份 hero（未驗證嘅欄位會用預設）；sex "m"/"f"
func hero_make(name: String, sex := "m", full := "", en := "") -> Dictionary:
	var dflt = HERO_F if sex == "f" else HERO_M
	var base = dflt.duplicate()
	var n = name.strip_edges(); var fu = full.strip_edges(); var e = en.strip_edges()
	if n != "" and name_ok(n): base.name = n
	var renamed = str(base.name) != str(dflt.name)
	if fu != "" and name_ok(fu, "full"): base.full = fu
	elif renamed: base.full = base.name          # 改咗名又冇俾全名：全名都用個名（唔會出「陳大福」）
	if e != "" and name_ok(e, "en"): base.en = e
	elif renamed: base.en = ""                   # 英文名留空 → N() 用返個名
	base.set = true
	return base

# 寫入存檔：S.hero，同步名冊入面 id=="afu" 嗰隻嘅 name（名冊、佩戴、站崗日誌讀 g.name）
func hero_apply(h: Dictionary, S = null) -> void:
	if S == null: S = J.G.get("S")
	if not (S is Dictionary):
		var g = get_node_or_null("/root/G")
		S = g.S if g != null else null
	if not (S is Dictionary): return
	S["hero"] = h.duplicate()
	for gh in S.get("ghosts", []):
		if gh is Dictionary and str(gh.get("id", "")) == "afu": gh["name"] = str(h.get("name", "阿福"))
	_nc.clear(); _nsig = ""

func set_lang(v: String) -> void:   # 舊接口：中文／粵語
	set_ui_lang("yue" if v == "yue" else "zh_Hant")

func set_ui_lang(v: String) -> void:
	if not UI_LANGS.has(v): v = "zh_Hant"
	ui_lang = v; lang = "yue" if v == "yue" else "zh"
	var cfg = ConfigFile.new(); cfg.load("user://settings.cfg")
	cfg.set_value("ui", "dialogue_lang", lang); cfg.set_value("ui", "lang", ui_lang); cfg.save("user://settings.cfg")
	_tl_load()
	var LG = J.G.get("LANG") if J.G is Dictionary else null
	if LG != null: J.mc(LG, "set", [lang])
	ui_lang_changed.emit(ui_lang)

func set_pseudo(on: bool) -> void:
	pseudo = on
	var cfg = ConfigFile.new(); cfg.load("user://settings.cfg"); cfg.set_value("ui", "pseudo", on); cfg.save("user://settings.cfg")
	_tl_load()

# ---------------- [i18n] 語言表 ----------------
func _tl_load() -> void:
	TL = {}; TLF = {}; TLP = {}; _tpl_idx = {}; _tlc.clear(); _tl_vals = {}; _nc.clear(); _nsig = ""
	tl_on = TL_LANGS.has(ui_lang)
	if tl_on:
		var p = "res://data/i18n/%s.json" % ui_lang
		var o = _load(p) if FileAccess.file_exists(p) else {}
		if o is Dictionary:
			if o.get("t") is Dictionary: TL = o.t
			if o.get("f") is Dictionary: TLF = o.f
			if o.get("p") is Dictionary: TLP = o.p
		if ui_lang == "ko":   # 韓文按「詞」斷行：音節之間插 U+2060（同 KEEP_MARK 一樣唔顯示），只會喺空格換行
			for k in TL: TL[k] = _ko_keep(str(TL[k]))
			for k in TLF: TLF[k] = _ko_keep(str(TLF[k]))
		for k in TLP: TLP[k] = _ko_keep(str(TLP[k])) if ui_lang == "ko" else str(TLP[k])
		_tpl_build()
		for k in TL: _tl_vals[TL[k]] = true
		for k in TLF: _tl_vals[TLF[k]] = true
	_ts_apply()
	Ctx.fonts_relang()

# Label／Button 等節點嘅自動翻譯（Godot auto_translate）：只喺外語／偽語言模式先掛上
func _ts_apply() -> void:
	if _ts_tr != null: TranslationServer.remove_translation(_ts_tr); _ts_tr = null
	if tl_on or pseudo:
		_ts_tr = load("res://core/i18n_tr.gd").new()
		var loc = {"zh_Hans": "zh_CN", "en": "en", "ja": "ja", "ko": "ko"}.get(ui_lang, "zh_TW")
		_ts_tr.locale = loc
		TranslationServer.add_translation(_ts_tr)
		TranslationServer.set_locale(loc)
	else:
		TranslationServer.set_locale("zh_TW")

static func _has_cjk(s: String) -> bool:
	for i in s.length():
		var u = s.unicode_at(i)
		if (u >= 0x3400 and u <= 0x9FFF) or (u >= 0x3040 and u <= 0x30FF) or (u >= 0xAC00 and u <= 0xD7A3): return true
	return false

# 查表（唔換名）：女主先查女主表；冇就查 FEM 女版繁中句；再冇就男主表。查唔到回 null
func _tl_get(s: String, f: bool):
	if f:
		var r = TLF.get(s)
		if r != null: return r
		var w = FEM.get(s)
		if w != null:
			r = TLF.get(w); if r == null: r = TL.get(w)
			if r != null: return r
	return TL.get(s)

func _miss(s: String) -> void:
	if _tl_vals.has(s) or not _has_cjk(s): return
	if TL_MISS.size() < 20000: TL_MISS[s] = int(TL_MISS.get(s, 0)) + 1

func _pad(s: String) -> String:
	if s.begins_with("［"): return s
	var n = int(ceil(s.length() * 0.6))
	if _has_cjk(s): return "［" + s + "〇".repeat(n) + "］"
	return "［" + s + " ~".repeat(int(ceil(n / 2.0))) + "］"   # 拉丁字母：加長用「 ~」，同真譯文一樣有空格可以換行

# 外語出口：查到譯文 → 換主角名（各語言預設名 → 玩家改嘅名）；查唔到 → 退返繁中（照舊換名），記缺譯
func _N_tl(s: String) -> String:
	var h = hero(); var f = str(h.get("sex", "m")) == "f"
	var sig = "%s|%s|%s" % [ui_lang, str(h), pseudo]
	if sig != _nsig: _tlc.clear(); _nc.clear(); _nsig = sig
	var c = _tlc.get(s)
	if c != null: return c
	var r = null
	if tl_on:
		if s == "阿福": r = _hero_loc(h, f)
		else:
			r = _tl_get(s, f)
			if r == null and not TLP.is_empty(): r = _tl_tpl(s, f, 0)   # [i18n s3] 拼接句／printf 句：按句型模板
			if r != null: r = _rename(str(r), h, f)
	if r == null:
		if tl_on: _miss(s)
		r = _N_zh_raw(s, h)
	if pseudo: r = _pad(r)
	if _tlc.size() > 6000: _tlc.clear()
	_tlc[s] = r
	return r

func _hero_loc(h: Dictionary, f: bool) -> String:
	var loc = HERO_LOC.get(ui_lang, ["阿福", "阿慧"])
	var nm = str(h.get("name", ""))
	if nm != "" and nm != "阿福" and nm != "阿慧": return nm   # 玩家自己改咗名：用佢個名
	return loc[1] if f else loc[0]

func _rename(r: String, h: Dictionary, f: bool) -> String:
	var loc = HERO_LOC.get(ui_lang, ["阿福", "阿慧"])
	var want = _hero_loc(h, f)
	var base: String = _ko_keep(loc[0]) if ui_lang == "ko" else loc[0]
	if want != loc[0] and r.contains(base): r = r.replace(base, want)
	if ui_lang == "zh_Hans" or ui_lang == "ja":   # 漢字寫法同繁中一樣：照用繁中嗰套（陳大福、阿福哥、少爺）
		var full = str(h.get("full", ""))
		if full != "" and full != "陳大福": r = r.replace("陈大福", full)
		r = _N_zh_raw(r, h)
	return r

# 繁中換名（唔經快取、唔查表）：_N_zh 嘅本體
func _N_zh_raw(s: String, h: Dictionary) -> String:
	if h.is_empty(): return s
	var save_sig = _nsig; var save_c = _nc
	_nc = {}; var r = _N_zh(s); _nc = save_c; _nsig = save_sig
	return r


# ---------------- [i18n s3] 句型模板 ----------------
# 程式拼接嘅句（"把" + 名 + "從" + 地 + "趕走了！"、"好評 %s/%s" % [...]）到出口時已經係整句，逐字查唔中。
# 語言表 "p"：繁中模板 → 譯文模板（{0}{1}… 係變數，譯文可以調次序）。匹配到就拆出變數、逐個再查表，再填入譯文。
# 只喺外語模式行（粵語／繁中唔載入語言表，呢度唔會行）。
static func _re_esc(t: String) -> String:
	var o := ""
	for ch in t:
		if "\\^$.|?*+()[]{}/".contains(ch): o += "\\" + ch
		else: o += ch
	return o

func _tpl_build() -> void:
	_tpl_idx = {}
	var rx_h := RegEx.new(); rx_h.compile("\\{(\\d+)\\}")
	for k in TLP:
		var src := str(k)
		var ms = rx_h.search_all(src)
		if ms.is_empty(): continue
		var pat := "^"; var holes := []; var pos := 0
		for i in ms.size():
			var m = ms[i]
			pat += _re_esc(src.substr(pos, m.get_start() - pos).replace("｛", "{").replace("｝", "}"))
			pat += "(.+)" if (i == ms.size() - 1 and m.get_end() == src.length()) else "(.+?)"
			holes.append(int(m.get_string(1))); pos = m.get_end()
		pat += _re_esc(src.substr(pos).replace("｛", "{").replace("｝", "}")) + "$"
		var re := RegEx.new()
		if re.compile(pat) != OK: continue
		var head := "" if ms[0].get_start() == 0 else src.substr(0, 1)
		if not _tpl_idx.has(head): _tpl_idx[head] = []
		_tpl_idx[head].append({"re": re, "holes": holes, "tgt": str(TLP[k]), "n": src.length()})
	for h in _tpl_idx: _tpl_idx[h].sort_custom(func(a, b): return a.n > b.n)   # 長模板（字面多）優先

func _tl_tpl(s: String, f: bool, depth: int):
	if s == "" or depth > 2: return null
	var cands: Array = _tpl_idx.get(s.substr(0, 1), []) + _tpl_idx.get("", [])
	for c in cands:
		var m = c.re.search(s)
		if m == null: continue
		var out: String = c.tgt
		for i in c.holes.size():
			var a: String = m.get_string(i + 1)
			if _has_cjk(a):
				var t = _tl_get(a, f)
				if t == null: t = _tl_tpl(a, f, depth + 1)
				if t != null: a = str(t)
			out = out.replace("{%d}" % int(c.holes[i]), a)
		return out
	return null

# Label／Button 自動翻譯同 canvas 畫字用：整句查表（唔記入快取 _tlc 以外嘅嘢）
func tr_ui(s: String) -> String:
	if s == "" or not (tl_on or pseudo): return s
	if _tl_vals.has(s): return _pad(s) if pseudo else s
	if not _has_cjk(s): return _pad(s) if pseudo and s.strip_edges() != "" and not s.is_valid_float() else s
	return _N_tl(s)

# 缺譯清單寫檔（自檢／QA 用）
func tl_dump(path := "user://i18n_missing.json") -> int:
	var f = FileAccess.open(path, FileAccess.WRITE)
	if f: f.store_string(JSON.stringify({"lang": ui_lang, "n": TL_MISS.size(), "miss": TL_MISS}, " ")); f.close()
	return TL_MISS.size()

# ---------------- [i18n] 語言字型下載（主包唔帶 fonts/l10n；揀咗語言先下載去 user://l10n/<語言>/） ----------------
const L10N_URL := "https://lawrancelow.github.io/ghost-battles/godot-update/l10n/%s/%s.otf.bin"
var _l10n_busy := {}
func l10n_files(lg: String) -> Array:
	return ["sans_r", "sans_b", "sans_k"] if lg == "en" else ["sans_r", "sans_b", "sans_k", "serif_b", "serif_k"]

func l10n_fetch(lg: String) -> void:
	if _l10n_busy.has(lg) or not is_inside_tree(): return
	var need := []
	for f in l10n_files(lg):
		if Ctx.l10n_path(lg, f) == "": need.append(f)
	if need.is_empty(): return
	_l10n_busy[lg] = need.size()
	DirAccess.make_dir_recursive_absolute("user://l10n/%s" % lg)
	for f in need:
		var h = HTTPRequest.new(); h.timeout = 60.0; add_child(h)
		var dst = "user://l10n/%s/%s.otf.bin" % [lg, f]
		h.download_file = dst + ".tmp"
		h.request_completed.connect(func(result, code, _hd, _b):
			h.queue_free()
			if result == HTTPRequest.RESULT_SUCCESS and code == 200: DirAccess.rename_absolute(dst + ".tmp", dst)
			else: DirAccess.remove_absolute(dst + ".tmp"); push_warning("語言字型下載失敗 %s %s (%s/%s)" % [lg, f, result, code])
			_l10n_busy[lg] = int(_l10n_busy[lg]) - 1
			if int(_l10n_busy[lg]) <= 0:
				_l10n_busy.erase(lg)
				Ctx.fonts_relang())
		h.request(L10N_URL % [lg, f])

static func _ko_keep(t: String) -> String:
	var o := ""
	for i in t.length():
		var u = t.unicode_at(i)
		if i > 0 and u >= 0xAC00 and u <= 0xD7A3:
			var p = t.unicode_at(i - 1)
			if p >= 0xAC00 and p <= 0xD7A3: o += "\u2060"
		o += t[i]
	return o
