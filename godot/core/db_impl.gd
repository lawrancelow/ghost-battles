# 數據表（由網頁版 JS 自動導出：tools/dump_data.js → data/core.json）＋ 對白語言 L()/Lf()
extends Node

var D = {}
var RIGS = {}
var lang = "zh"   # 'zh' 中文 | 'yue' 粵語（遊戲邏輯照舊只睇呢個；外語模式 lang＝"zh"，即先照舊得出繁中句，再喺出口查表）

func _ready() -> void:
	D = _load("res://data/core.json")
	RIGS = _load("res://data/rigs.json")
	fem_load()
	var cfg = ConfigFile.new()
	var cfg_ok = cfg.load("user://settings.cfg") == OK
	if cfg_ok: lang = cfg.get_value("ui", "dialogue_lang", "zh")
	loc_init(cfg, cfg_ok)

func _load(p: String) -> Dictionary:
	var f = FileAccess.open(p, FileAccess.READ)
	if not f: push_error("缺數據 " + p); return {}
	return JSON.parse_string(f.get_as_text())

func t(name: String) -> Variant: return D.get(name)

# 先查 LANG_ZH（用粵語原句做 key），之後先經 N() 換主角名（次序唔可以倒轉）
func L(s: Variant) -> Variant:
	if not (s is String): return s
	if foreign:   # [i18n] 外語：照中文模式揀繁中句（LANG_ZH），之後 N() 查表＋換名
		var zz = D.get("LANG_ZH", {}).get(s)
		if zz == null or zz == "": zz = s
		var out = N(s) if (not _iz.has(zz) and _iy.has(s)) else N(zz)
		if out is String and out != s: _rev_put(_revL, out, s)   # [i18n2] 切語言時重砌已顯示嘅字
		return out
	if lang != "zh":
		var y = D.get("LANG_YUE", {}).get(s)   # [opening] 中文原句嘅粵語版（story_v2.json "yue"；未填就照出中文）
		var oy = N(y if y != null and y != "" else s)
		if oy != s: _rev_put(_revL, oy, s)   # [i18n2] 只記低（切語言重砌用），輸出唔變
		return oy
	var z = D.get("LANG_ZH", {}).get(s)
	var oz = N(z if z != null and z != "" else s)
	if oz != s: _rev_put(_revL, oz, s)   # [i18n2] 只記低（切語言重砌用），輸出唔變
	return oz

func Lf(s: String, v: Dictionary = {}) -> String:
	var r: String = L(s)
	for k in v: r = r.replace("{" + k + "}", N(str(v[k])))
	if foreign or pseudo: _rev_put(_revF, r, [s, v])   # [i18n2]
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
	if foreign or pseudo: return _nf(s)   # [i18n] 外語／偽語言：先翻譯再換名
	return _n_zh(s)

# 中文／粵語原本嘅 N()：換主角名、女主版整句（一字未改，粵語、繁中行為不變）
func _n_zh(s: Variant) -> Variant:
	if not (s is String) or s == "": return s
	if s.contains("{"): s = s.replace("{主角}", "阿福").replace("{主角全名}", "陳大福")   # [opening] 文案誤寫佔位符：統一當「阿福」再換名，畫面永遠唔出花括號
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
	_nc.clear(); _nsig = ""; _fc.clear()

# 舊接口（「中文／粵語」兩個選項）：zh → 繁體中文
func set_lang(v: String) -> void:
	set_loc("yue" if v == "yue" else "zh_Hant")

# ======================= 多語言（i18n 第一期，2026-12-02） =======================
# 方案見 ghost-battles/i18n/ARCH.md 第三節：自家 JSON 語言表、原文當索引。
# - loc：zh_Hant（＝舊 zh）／yue／zh_Hans／en／ja／ko。lang 仍然只有 "zh"／"yue"，全部現有邏輯照舊。
# - 繁中、粵語：完全行返舊路（N→_n_zh），唔載入任何語言表，唔裝 Translation。
# - 外語：N()／L() 先照舊得出繁中句 → index 查 key → 取譯文（女主模式先查 key@f，再查女主版中文句嘅譯文）→ 換名；
#   查唔到就退回繁中（同中文模式一樣換名）並記入 miss（缺譯清單）。
# - 顯示層（Label／Button 等 Control 自動翻譯、Ctx.fillText、DOM 文字節點）再查一次完整句：tx()。
# - index["disp"]：程式比較用／字典鍵（internal_cmp、dict_key）只喺顯示層換，N()/L() 唔換，免得壞邏輯。
signal loc_changed(l: String)
const LOCS := ["zh_Hans", "zh_Hant", "yue", "en", "ja", "ko"]   # 設置面板次序
const LOC_NAME := {"zh_Hans": "简体中文", "zh_Hant": "繁體中文", "yue": "粵語", "en": "English", "ja": "日本語", "ko": "한국어"}
const LOC_TABLE := ["zh_Hans", "en", "ja", "ko"]   # 要查語言表嘅語言
const TR_LOCALE := {"zh_Hans": "zh_CN", "en": "en", "ja": "ja", "ko": "ko", "pseudo": "eo"}
# 主角名各語言寫法：[名, 全名, 英文名, 稱呼]（m＝男主預設、f＝女主預設）；玩家自改嘅名照用玩家寫法
const HERO_LOC := {
	"en": {"m": ["Ah Fook", "Chan Tai Fook", "Kelvin", "Young Master"], "f": ["Ah Wai", "Chan Ka Wai", "", "Miss"]},
	"ja": {"m": ["阿福", "陳大福", "ケルヴィン", "坊ちゃま"], "f": ["阿慧", "陳嘉慧", "", "お嬢さま"]},
	"ko": {"m": ["아복", "진대복", "켈빈", "도련님"], "f": ["아혜", "진가혜", "", "아가씨"]},
	"zh_Hans": {"m": ["阿福", "陈大福", "Kelvin", "少爷"], "f": ["阿慧", "陈嘉慧", "", "大小姐"]},
}
var loc := "zh_Hant"
var foreign := false     # 而家係咪查表語言（zh_Hans／en／ja／ko）
var pseudo := false      # 偽語言（自檢用）：查得到嘅句加長 60%
var loc_src := ""        # 開機語言由邊度嚟：env／cfg／migrate／existing／test／os
var miss := {}           # 缺譯：原文 → 出現次數（只記含中文字、又唔係已譯文字嘅句）
var _tt := {}            # 當前語言表 key → 譯文
var _iz := {}            # 繁中原文 → key
var _iy := {}            # 粵語原文 → key
var _disp := {}          # 只喺顯示層換嘅 key
var _out := {}           # 當前語言全部譯文（避免譯完再查一次；已譯文字唔當缺譯）
var _fc := {}            # 外語 N() 快取
var _fsig := ""
var _tables_loc := ""
var _tr_obj: Translation = null
var _tr_on := false
var _os_locale := ""
var _cjk: RegEx = null

func loc_init(cfg: ConfigFile, cfg_ok: bool) -> void:
	var l := ""
	var env = OS.get_environment("GB_LANG")
	if env in LOCS: l = env; loc_src = "env"
	elif cfg_ok and cfg.has_section_key("ui", "lang") and str(cfg.get_value("ui", "lang")) in LOCS: l = str(cfg.get_value("ui", "lang")); loc_src = "cfg"
	elif cfg_ok and cfg.has_section_key("ui", "dialogue_lang"): l = "yue" if str(cfg.get_value("ui", "dialogue_lang")) == "yue" else "zh_Hant"; loc_src = "migrate"   # 舊設定 zh＝繁中
	elif _existing_player(): l = "zh_Hant"; loc_src = "existing"   # 舊玩家（有存檔／設定）唔好因為手機語言突然變
	elif OS.get_environment("GB_TEST") != "": l = "zh_Hant"; loc_src = "test"   # 自動測試照舊用繁中
	else:
		l = loc_from_os(OS.get_locale()); loc_src = "os"
		var c2 = ConfigFile.new(); c2.load("user://settings.cfg")   # 第一次開：記低，之後唔再跟手機
		c2.set_value("ui", "lang", l); c2.set_value("ui", "dialogue_lang", "yue" if l == "yue" else "zh"); c2.save("user://settings.cfg")
	# [i18n2] 簡中／日／韓要語言包：已下載就掛上；未有（或者補丁更新咗要重下）就先用繁中，開機自動下載，好咗即時切換
	if not lp().usable(l) and not lp().mount(l):
		want_loc = l; l = "zh_Hant"
		_auto_fetch.call_deferred()
	_set_loc_raw(l)
	if foreign or _tr_on or Ctx.xl: _apply_loc(false)   # 開機：繁中／粵語乜都唔做

static func loc_from_os(os_loc: String) -> String:
	var s = os_loc.replace("-", "_")
	var lo = s.to_lower()
	if lo.begins_with("yue"): return "yue"
	if lo.begins_with("zh"):
		if lo.contains("hans") or lo.ends_with("_cn") or lo.ends_with("_sg") or lo.contains("_cn_") or lo.contains("_sg_"): return "zh_Hans"
		return "zh_Hant"   # zh_TW／zh_HK／zh_MO／zh_Hant／淨係 zh：繁中（同舊版預設一致）
	if lo.begins_with("ja"): return "ja"
	if lo.begins_with("ko"): return "ko"
	return "en"   # 英文及其他語言

func _existing_player() -> bool:
	for p in ["user://localStorage.json", "user://save.json", "user://settings.cfg"]:
		if FileAccess.file_exists(p): return true
	return false

func _set_loc_raw(l: String) -> void:
	loc = l if l in LOCS else "zh_Hant"
	lang = "yue" if loc == "yue" else "zh"
	foreign = loc in LOC_TABLE
	_fc.clear(); _fsig = ""

# 即時切換語言（設置面板）；save＝寫入 settings.cfg（ui/lang＋舊 ui/dialogue_lang，舊版本讀得返）
#   [i18n2] 簡中／日／韓語言包未下載：彈下載畫面，下載好先切（失敗／取消＝留喺而家語言）；完成發 loc_changed
func set_loc(l: String, save := true) -> void:
	if l in LOCS and not lp().usable(l) and not lp().mount(l):
		_fetch_then(l, save, false); return
	want_loc = ""
	var was = loc
	var old_rev = [_rev, _revL, _revF, _revK]
	_set_loc_raw(l)
	if save:
		var cfg = ConfigFile.new(); cfg.load("user://settings.cfg")
		cfg.set_value("ui", "lang", loc); cfg.set_value("ui", "dialogue_lang", lang); cfg.save("user://settings.cfg")
	_rev = {}; _revL = {}; _revF = {}; _revK = {}
	if was in ["zh_Hant", "yue"] and loc in ["zh_Hant", "yue"] and not pseudo: old_rev = []   # 繁中↔粵語：同改造前一樣（唔重砌），唔郁原有行為
	_apply_loc(was != loc, old_rev)

func set_pseudo(on: bool) -> void:
	pseudo = on; _fc.clear(); _fsig = ""
	_apply_loc(true)

func _apply_loc(changed: bool, old_rev: Array = []) -> void:
	if foreign or pseudo: _load_index()
	if foreign: _load_table(loc)
	else: _tt = {}; _out = {}; _tables_loc = ""
	Ctx.xl = foreign or pseudo
	Ctx.set_font_loc(loc)
	_tr_install()
	if changed and is_inside_tree():
		var root = get_tree().root
		if not old_rev.is_empty(): _relabel(root, old_rev)   # [i18n2] 已砌好嘅字（由 N()/L()/Lf()/K() 出）即時換做新語言
		root.propagate_notification(NOTIFICATION_TRANSLATION_CHANGED)
		root.propagate_notification(Control.NOTIFICATION_THEME_CHANGED)
		_redraw(root)   # Ctx 直接畫字嘅畫面重畫
		var m = root.get_node_or_null("Main")
		if m != null and m.has_method("refresh"): m.call_deferred("refresh")   # 頂欄、任務欄等由 N() 砌好嘅字重砌
		loc_changed.emit(loc)

func _read_json_br(base: String) -> Variant:
	if FileAccess.file_exists(base + ".br"):
		var b = FileAccess.get_file_as_bytes(base + ".br")
		var r = b.decompress_dynamic(-1, FileAccess.COMPRESSION_BROTLI)
		if r.size() > 0: return JSON.parse_string(r.get_string_from_utf8())
	if FileAccess.file_exists(base): return JSON.parse_string(FileAccess.get_file_as_string(base))
	push_error("[i18n] 缺語言表 " + base)
	return null

func _load_index() -> void:
	if not _iz.is_empty(): return
	var o = _read_json_br("res://data/i18n/index.json")
	if not (o is Dictionary): return
	_iz = o.get("zh", {}); _iy = o.get("yue", {})
	_disp = {}
	for k in o.get("disp", []): _disp[k] = true
	_cjk = RegEx.create_from_string("[\\x{3400}-\\x{9fff}\\x{f900}-\\x{faff}]")   # 漢字

func _load_table(l: String) -> void:
	if _tables_loc == l: return
	var o = _read_json_br("res://data/i18n/%s.json" % l)
	_tt = o if o is Dictionary else {}
	_out = {}
	for k in _tt: _out[_tt[k]] = true
	_tables_loc = l

func _tr_install() -> void:
	var on = foreign or pseudo
	if _os_locale == "": _os_locale = TranslationServer.get_locale()
	if on:
		if _tr_obj == null: _tr_obj = load("res://core/i18n_tr.gd").new()
		_tr_obj.locale = TR_LOCALE.get(loc if foreign else "pseudo", "en")
		if not _tr_on: TranslationServer.add_translation(_tr_obj); _tr_on = true
		TranslationServer.set_locale(_tr_obj.locale)
	elif _tr_on:
		TranslationServer.remove_translation(_tr_obj); _tr_on = false
		TranslationServer.set_locale(_os_locale)

func key_of(s: String) -> Variant:
	var k = _iz.get(s)
	return k if k != null else _iy.get(s)

var _recent: Array = []   # 最近交出去嘅譯文（打字機效果逐字顯示嘅半句唔當缺譯）
func _keep_recent(r: String) -> void:
	if r.length() < 2: return
	_recent.append(r)
	if _recent.size() > 48: _recent.pop_front()

func _miss_add(s: String) -> void:
	if miss.size() >= 5000 or _out.has(s) or LOC_NAME.values().has(s): return
	if _cjk == null or _cjk.search(s) == null: return   # 冇漢字（假名、韓文、英文）＝已經係譯文（或者打字機半句），唔當缺譯
	for r in _recent: if r.contains(s): return
	miss[s] = int(miss.get(s, 0)) + 1

# 偽語言：加長 60%（用返句入面嘅字循環），前後加記號方便睇到邊句冇經查表
func _pz(s: String) -> String:
	var n = int(ceil(s.length() * 0.6))
	var plain = s
	if s.contains("<") or s.contains("["): plain = RegEx.create_from_string("<[^>]*>|\\[[^\\]]*\\]").sub(s, "", true)
	if plain.length() == 0: return s
	var ext = ""
	for i in n: ext += plain[i % plain.length()]
	return "⟦" + s + ext + "⟧"

# 外語 N()：先翻譯（女主：key@f → 女主版中文句嘅譯文 → 男主版譯文），再換名
func _nf(s: String) -> String:
	if s.contains("{"): s = s.replace("{主角}", "阿福").replace("{主角全名}", "陳大福")
	var h = hero()
	var sig = "%s|%s|%s|%s|%s|%s" % [loc, pseudo, h.get("name", ""), h.get("full", ""), h.get("en", ""), h.get("sex", "")]
	if sig != _fsig: _fc.clear(); _fsig = sig
	var c = _fc.get(s)
	if c != null: return c
	var k = key_of(s)
	var r = null
	if k != null and not _disp.has(k):
		if foreign:
			if str(h.get("sex", "m")) == "f":
				r = _tt.get(k + "@f")
				if r == null:
					var fs = FEM.get(s)
					if fs != null:
						var k2 = key_of(fs)
						if k2 != null: r = _tt.get(k2)
			if r == null: r = _tt.get(k)
			if r == null: _miss_add(s)
			else: r = _rename_loc(r, h); _keep_recent(r)
		else:
			r = _pz(str(_n_zh(s)))   # 偽語言（繁中／粵語底）
	elif k == null and foreign: _miss_add(s)
	if r == null: r = _n_zh(s)   # 退回繁中：同中文模式一樣換名、女主版
	if _fc.size() > 6000: _fc.clear()
	_fc[s] = r
	if r != s: _rev_put(_rev, r, s)   # [i18n2] 切語言時重砌已顯示嘅字
	return r

func _rename_loc(r: String, h: Dictionary) -> String:
	if h.is_empty(): return r
	var f = str(h.get("sex", "m")) == "f"
	var nm = str(h.get("name", "阿福")); var full = str(h.get("full", "")); var en = str(h.get("en", ""))
	if nm == "阿福" and not f and full in ["", "陳大福"] and en in ["", "Kelvin"]: return r
	var H = HERO_LOC.get(loc)
	if H == null: return r
	var M: Array = H.m; var F: Array = H.f
	var dn = M[0] if nm == "阿福" else (F[0] if nm == "阿慧" else nm)
	if nm == "": dn = F[0] if f else M[0]
	var dfull = M[1] if full == "陳大福" else (F[1] if full == "陳嘉慧" else full)
	if full == "": dfull = dn
	var den = M[2] if en == "Kelvin" else en
	if en == "": den = dn
	r = r.replace(M[1], dfull).replace(M[2], den)
	if loc == "zh_Hans": r = r.replace("阿福哥", dn + ("姐" if f else "哥"))
	r = r.replace(M[0], dn)
	if f:
		r = r.replace(M[3], F[3])
		if loc == "en": r = r.replace("young master", "miss")
	return r

# 顯示層查表（Control 自動翻譯、Ctx.fillText、DOM 文字節點）：只查完整句
func tx(s: String) -> String:
	if not (foreign or pseudo) or s == "": return s
	var k = key_of(s)
	if k == null:
		if foreign: _miss_add(s)
		return s
	if not foreign: return _pz(s)
	var r = null
	var h = hero()
	if str(h.get("sex", "m")) == "f": r = _tt.get(k + "@f")
	if r == null: r = _tt.get(k)
	if r == null: _miss_add(s); return s
	r = _rename_loc(r, h); _keep_recent(r)
	return r

# 自檢用：而家語言表覆蓋（有幾多 key 有譯文）
func loc_stats() -> Dictionary:
	return {"loc": loc, "foreign": foreign, "pseudo": pseudo, "src": loc_src, "keys": _iz.size() + _iy.size(), "table": _tt.size(), "miss": miss.size()}


# ======================= 第二期 A 組（2026-12-02） =======================
# ---- 語言包（core/langpack.gd）----
var _lp: Node = null
var want_loc := ""       # 開機想用、但語言包未到嘅語言（下載緊；好咗即時切換）
func lp() -> Node:
	if _lp == null or not is_instance_valid(_lp):
		_lp = load("res://core/langpack.gd").new(); _lp.name = "LangPack"
		add_child(_lp)
	return _lp

func _auto_fetch() -> void:
	if want_loc == "": return
	_fetch_then(want_loc, false, true)

var _fetch_cb := Callable()
func _fetch_then(l: String, save: bool, startup: bool) -> void:
	var p = lp()
	if _fetch_cb.is_valid() and p.done.is_connected(_fetch_cb): p.done.disconnect(_fetch_cb)
	_fetch_cb = func(ll, ok):
		if ll != l: return
		if p.done.is_connected(_fetch_cb): p.done.disconnect(_fetch_cb)
		if ok: set_loc(l, save)
		else:
			want_loc = ""
			loc_changed.emit(loc)   # 設置面板等：重畫返而家語言（揀咗都冇切到）
	p.done.connect(_fetch_cb)
	p.fetch(l, startup)

# ---- 一字多義：K()（ctx key）----
# 同一句中文兩個意思（例：「關」＝開關 Off／姓關 Kwan；「快」＝文字速度 Fast／技能圖示字）：顯示位用獨立 key「ctx.<id>」，內部比較照用中文。
#   繁中／粵語：原樣回傳 zh（粵語有 yue 就用 yue），同舊寫法一樣，唔經 N()。
#   外語：ctx.<id> 譯文（女主先查 ctx.<id>@f）→ alt（意思啱嘅另一句中文）嘅譯文 → 原中文（記缺譯；寧願出中文都唔出錯義）。
#   新 id 登記入 tools/i18n/ctx_keys.json（build_tables.py 入表；翻譯組按 new_templates_A.json 譯）。
#   注意：繁中交出去嘅「關」如果之後切去外語，顯示層自動翻譯會當普通字譯（姓）——用 K() 嘅畫面切語言時要重砌（設置面板會）。
func K(id: String, zh: String, yue := "", alt := "") -> String:
	if not foreign:
		var s0 = yue if (lang == "yue" and yue != "") else zh
		return _pz(s0) if pseudo else s0
	var r = null
	var h = hero()
	if str(h.get("sex", "m")) == "f": r = _tt.get("ctx." + id + "@f")
	if r == null: r = _tt.get("ctx." + id)
	if r == null and alt != "":
		var k = key_of(alt)
		if k != null: r = _tt.get(k)
	if r == null:   # 未有譯文：出中文（加零寬字，顯示層自動翻譯唔會再將佢譯成另一個意思）
		_miss_add(zh); r = zh + KEEP_MARK
	else: r = _rename_loc(str(r), h)
	_rev_put(_revK, r, [id, zh, yue, alt])
	return r

# ---- 切語言即時刷新 ----
# 外語時 N()/L()/Lf()/K() 交出去嘅字記低「譯文 → 原本參數」；切語言時行一次成棵樹，
# Label／Button／RichTextLabel 嘅字如果係舊語言交出去嘅，就用同一組參數喺新語言再砌一次。
# （繁中、粵語交出去嘅字本身就係原文，自動翻譯會處理，唔使記；拼接成嘅長句記唔到，靠各畫面自己 refresh）
var _rev := {}
var _revL := {}
var _revF := {}
var _revK := {}
func _rev_put(m: Dictionary, out: String, src) -> void:
	if m.size() > 30000: m.clear()
	m[out] = src

func _re_text(t: String, old_rev: Array):
	if t == "": return null
	var mL: Dictionary = old_rev[1]; var mF: Dictionary = old_rev[2]; var mK: Dictionary = old_rev[3]; var mN: Dictionary = old_rev[0]
	if mK.has(t):
		var a = mK[t]
		return K(a[0], a[1], a[2], a[3])
	if mF.has(t):
		var b = mF[t]
		return Lf(b[0], b[1])
	if mL.has(t): return L(mL[t])
	if mN.has(t):
		var src = str(mN[t])
		if lang == "yue":   # 粵語：同一個 key 有粵語原文就用粵語（T(粵, 中) 寫法嘅字）
			var k = key_of(src)
			if k != null:
				if _ky.is_empty():
					for y in _iy: _ky[_iy[y]] = y
				if _ky.has(k): return N(_ky[k])
		return N(src)
	if D.get("LANG_ZH", {}).has(t): return L(t)   # 粵語模式 L(粵語原句) 交出嘅就係原句本身（冇記低）
	return null
var _ky := {}   # key → 粵語原文（切去粵語時用）

var relabel_count := 0   # 自檢用：上次切語言換咗幾多個字
func _relabel(root: Node, old_rev: Array) -> void:
	relabel_count = 0
	var empty = true
	for m in old_rev: if not (m as Dictionary).is_empty(): empty = false
	if empty: return
	var st: Array = [root]
	while not st.is_empty():
		var n: Node = st.pop_back()
		for c in n.get_children(): st.append(c)
		if n is Label or n is Button or n is RichTextLabel:
			var nt = _re_text(str(n.text), old_rev)
			if nt != null and str(nt) != str(n.text): n.text = str(nt); relabel_count += 1
		if n is Control and (n as Control).tooltip_text != "":
			var tt = _re_text((n as Control).tooltip_text, old_rev)
			if tt != null: (n as Control).tooltip_text = str(tt)

func _redraw(root: Node) -> void:
	var st: Array = [root]
	while not st.is_empty():
		var n: Node = st.pop_back()
		for c in n.get_children(): st.append(c)
		if n is CanvasItem: (n as CanvasItem).queue_redraw()
