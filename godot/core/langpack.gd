# [i18n2] 語言包（程序組第二期 A 組，2026-12-02）
# 簡中／日／韓嘅字型（Noto CJK SC／JP／KR 子集）同語言表好大，唔入補丁（補丁上限 100MiB）；
# 揀呢三種語言時先由同補丁一樣嘅更新來源（version.json 同一個目錄）下載該語言包（每語一個 pck），掛上之後同入包嘅檔一模一樣。
# 英文（拉丁字型＋表）細，直接入補丁；繁中／粵語唔使下載。
#
# - 補丁入面 res://data/i18n/packs.json＝{"packs": {loc: {"file", "md5", "size"}}}（打包工具 tools/i18n/mk_langpacks.py 寫）。
# - 已下載嘅記喺 user://lang/state.json＝{loc: {"file", "md5"}}；md5 同 packs.json 一樣先掛（補丁更新咗、語言包改咗就重下）。
# - 編輯器／底包已經有齊檔（ResourceLoader 搵到）＝唔使下載。
# - 下載中顯示進度（MB、百分比）；失敗可以重試；開機自動下載失敗＝先用繁中（DB 處理）。
# 熱更新：冇 class_name；DB 用 load("res://core/langpack.gd").new()。只用引擎類＋Ctx 字型（字型都喺補丁入面）。
extends Node

const DIR := "user://lang"
const DEFAULT_URL := "https://lawrancelow.github.io/ghost-battles/godot-update/version.json"
const PACK_LOCS := ["zh_Hans", "ja", "ko", "en"]   # [統籌 12-02] 英文都改下載（補丁上限）

signal done(loc: String, ok: bool)

var packs := {}          # packs.json 嘅 packs
var mounted := {}        # loc → md5（今次開機已掛）
var busy := ""           # 下載緊邊個語言
var last_err := ""
var _http: HTTPRequest = null
var _entry := {}
var _ui: CanvasLayer = null
var _t_last := 0
var _b_last := 0
var _cancel_txt := ""

func _ready() -> void:
	var p = "res://data/i18n/packs.json"
	if FileAccess.file_exists(p):
		var o = JSON.parse_string(FileAccess.get_file_as_string(p))
		if o is Dictionary and o.get("packs") is Dictionary: packs = o.packs

# 呢個語言而家用唔用得（唔使下載／已掛）
func usable(loc: String) -> bool:
	if not (loc in PACK_LOCS): return true
	if mounted.has(loc): return true
	return _have_files(loc)

func _have_files(loc: String) -> bool:
	return FileAccess.file_exists("res://data/i18n/%s.json.br" % loc) and ResourceLoader.exists("res://fonts/i18n/%s/sans_r.woff2" % ("latin" if loc == "en" else loc))

func _state() -> Dictionary:
	var p = DIR + "/state.json"
	if not FileAccess.file_exists(p): return {}
	var o = JSON.parse_string(FileAccess.get_file_as_string(p))
	return o if o is Dictionary else {}

func _save_state(o: Dictionary) -> void:
	DirAccess.make_dir_recursive_absolute(DIR)
	var f = FileAccess.open(DIR + "/state.json", FileAccess.WRITE)
	if f: f.store_string(JSON.stringify(o)); f.close()

# 已下載、版本啱：掛上（開機／切語言時叫）。回傳而家用唔用得
func mount(loc: String) -> bool:
	if usable(loc): return true
	var want = packs.get(loc)
	if not (want is Dictionary): return false
	var st = _state().get(loc)
	if not (st is Dictionary) or str(st.get("md5", "")) != str(want.get("md5", "")): return false
	var fp = DIR + "/" + str(st.get("file", ""))
	if not FileAccess.file_exists(fp): return false
	if not ProjectSettings.load_resource_pack(fp, true):
		push_warning("[langpack] 掛唔到 " + fp); return false
	mounted[loc] = str(want.md5)
	print("[langpack] mounted ", loc, " ", fp)
	return _have_files(loc)

# 呢個語言要下載幾多（bytes；0＝唔使）
func need_bytes(loc: String) -> int:
	if usable(loc): return 0
	var want = packs.get(loc)
	return int(want.get("size", 0)) if want is Dictionary else 0

func _url() -> String:
	var u = OS.get_environment("GB_UPDATE_URL")
	return u if u != "" else DEFAULT_URL

# 下載＋掛上（顯示進度畫面）。完成發 done(loc, ok)。startup＝開機自動（失敗掣寫「先用繁體中文」）
func fetch(loc: String, startup := false) -> void:
	if usable(loc) or mount(loc):
		done.emit(loc, true); return
	if busy != "": return
	var want = packs.get(loc)
	if not (want is Dictionary) or str(want.get("file", "")) == "":
		last_err = "nopack"; _show(loc, startup); _fail(loc, "nopack", startup); return
	busy = loc; _entry = want
	_cancel_txt = "zh_Hant" if startup else "cancel"
	_show(loc, startup)
	_start(loc, startup)

func _start(loc: String, startup: bool) -> void:
	DirAccess.make_dir_recursive_absolute(DIR)
	var tmp = DIR + "/dl_%s.tmp" % loc
	if FileAccess.file_exists(tmp): DirAccess.remove_absolute(tmp)
	_http = HTTPRequest.new(); _http.use_threads = true; _http.download_chunk_size = 1 << 17; _http.timeout = 0
	_http.download_file = tmp
	add_child(_http)
	var url = _url().get_base_dir() + "/" + str(_entry.file)
	print("[langpack] download ", url)
	_t_last = Time.get_ticks_msec(); _b_last = 0
	_http.request_completed.connect(func(result, code, _hd, _body): _dl_done(loc, startup, result, code))
	if _http.request(url, ["User-Agent: GhostBattles", "Cache-Control: no-cache"]) != OK:
		_http.queue_free(); _http = null; _fail(loc, "req", startup)

func _process(_dt: float) -> void:
	if _http == null or not is_instance_valid(_http) or busy == "": return
	var got = _http.get_downloaded_bytes()
	var size = int(_entry.get("size", 0))
	if size <= 0: size = maxi(_http.get_body_size(), 1)
	var now = Time.get_ticks_msec()
	if got != _b_last: _b_last = got; _t_last = now
	elif now - _t_last > 30000:   # 30 秒冇新數據：當斷線
		_http.cancel_request(); var h = _http; _http = null; h.queue_free(); _fail(busy, "timeout", _cancel_txt == "zh_Hant"); return
	_ui_prog(float(got) / float(size), got, size)

func _dl_done(loc: String, startup: bool, result: int, code: int) -> void:
	var h = _http; _http = null
	if h: h.queue_free()
	var tmp = DIR + "/dl_%s.tmp" % loc
	if result != HTTPRequest.RESULT_SUCCESS or code != 200:
		_fail(loc, "%d/%d" % [result, code], startup); return
	_ui_prog(1.0, int(_entry.get("size", 0)), int(_entry.get("size", 0)))
	var md5 = await _md5(tmp)
	if md5 != str(_entry.md5):
		DirAccess.remove_absolute(tmp); _fail(loc, "md5", startup); return
	var fn = str(_entry.file).get_file()
	var dst = DIR + "/" + fn
	if FileAccess.file_exists(dst): DirAccess.remove_absolute(dst)
	DirAccess.rename_absolute(tmp, dst)
	var st = _state()
	var old = st.get(loc)
	if old is Dictionary and str(old.get("file", "")) != fn and FileAccess.file_exists(DIR + "/" + str(old.get("file", ""))):
		DirAccess.remove_absolute(DIR + "/" + str(old.file))   # 舊版語言包（未掛，可以刪）
	st[loc] = {"file": fn, "md5": md5}
	_save_state(st)
	busy = ""
	if not mount(loc):
		_fail(loc, "mount", startup); return
	_hide()
	print("[langpack] ready ", loc)
	done.emit(loc, true)

func _md5(path: String) -> String:
	var f = FileAccess.open(path, FileAccess.READ)
	if f == null: return ""
	var hc = HashingContext.new(); hc.start(HashingContext.HASH_MD5)
	var tt = Time.get_ticks_msec()
	while f.get_position() < f.get_length():
		hc.update(f.get_buffer(1 << 20))
		if Time.get_ticks_msec() - tt > 30:
			await get_tree().process_frame; tt = Time.get_ticks_msec()
	f.close()
	return hc.finish().hex_encode()

func _fail(loc: String, why: String, startup: bool) -> void:
	print("[langpack] failed ", loc, " ", why)
	last_err = why; busy = ""
	_ui_fail(loc, why, startup)

# 自動測試／開發：唔顯示畫面直接取消
func cancel() -> void:
	if _http != null and is_instance_valid(_http): _http.cancel_request(); _http.queue_free(); _http = null
	var l = busy; busy = ""
	_hide()
	if l != "": done.emit(l, false)

# ================= 下載畫面（只用引擎類；字：繁中字型＋該語言開機小字庫） =================
# 表由 tools/i18n/build_boot.py 由語言表生成（翻譯組譯文；未譯嘅用 prog_extra.json 暫譯），唔好手改。build_fonts.py 由呢個表抽字做 fonts/i18n/boot/<loc>/。
# <boot-table>
const BOOT := {
	"下載失敗，請檢查網絡": {
		"en": "Download failed. Check your connection.",
		"ja": "ダウンロードに失敗しました。通信環境を確認してください",
		"ko": "다운로드에 실패했어요. 네트워크를 확인해 주세요",
		"zh_Hans": "下载失败，请检查网络"
	},
	"下載語言包": {
		"en": "Downloading language pack",
		"ja": "言語パックをダウンロード中",
		"ko": "언어 팩 다운로드 중",
		"zh_Hans": "正在下载语言包"
	},
	"先用繁體中文": {
		"en": "Use 繁體中文 for now",
		"ja": "ひとまず繁體中文で遊ぶ",
		"ko": "일단 중국어 번체(繁體中文)로 하기",
		"zh_Hans": "先用繁体中文"
	},
	"取消": {
		"en": "Cancel",
		"ja": "キャンセル",
		"ko": "취소",
		"zh_Hans": "取消"
	},
	"這個版本沒有這種語言": {
		"en": "This language isn't available in this version.",
		"ja": "このバージョンではこの言語を利用できません",
		"ko": "이 버전에서는 이 언어를 쓸 수 없어요",
		"zh_Hans": "这个版本没有这种语言"
	},
	"重試": {
		"en": "Retry",
		"ja": "再試行",
		"ko": "다시 시도",
		"zh_Hans": "重试"
	}
}
# </boot-table>

# 下載畫面用目標語言（字型：繁中字型＋目標語言開機小字庫，一定顯示得到）
func _bt(zh: String, loc: String) -> String:
	if loc == "zh_Hant" or loc == "yue": return zh
	var m = BOOT.get(zh)
	return str(m.get(loc, zh)) if m is Dictionary else zh

var _lbl_t: Label
var _lbl_d: Label
var _bar_bg: Panel
var _bar: Panel
var _btns: HBoxContainer
var _loc := ""

# 目標語言字型（繁中字型做底，缺字用該語言開機小字庫；英文用拉丁字型）
func _font(loc: String, role := "sans_b") -> Font:
	var tc: Font = load("res://fonts/%s.otf" % role)
	var fv := FontVariation.new(); fv.base_font = tc
	var bp = "res://fonts/i18n/boot/%s/%s.woff2" % [loc, role]
	if ResourceLoader.exists(bp): fv.base_font = load(bp)   # 該語言字形先（日文唔借繁中字形）
	var fb: Array[Font] = [tc]
	var ln = "res://fonts/i18n/langnames/%s.woff2" % role
	if ResourceLoader.exists(ln): fb.append(load(ln))
	fv.fallbacks = fb
	return fv

func _sb(bg: Color, r: int, bc := Color(0, 0, 0, 0), bw := 0) -> StyleBoxFlat:
	var s = StyleBoxFlat.new(); s.bg_color = bg; s.set_corner_radius_all(r); s.anti_aliasing = true
	if bw > 0: s.border_color = bc; s.set_border_width_all(bw)
	return s

func _lab(sz: int, col: Color, f: Font) -> Label:
	var l = Label.new(); l.add_theme_font_override("font", f); l.add_theme_font_size_override("font_size", sz)
	l.add_theme_color_override("font_color", col); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l

func _show(loc: String, _startup: bool) -> void:
	_loc = loc
	if _ui == null:
		_ui = CanvasLayer.new(); _ui.name = "LangPackUI"; _ui.layer = 126
		get_tree().root.add_child.call_deferred(_ui)
		var root = Control.new(); root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); root.mouse_filter = Control.MOUSE_FILTER_STOP
		root.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED; _ui.add_child(root)
		var dim = ColorRect.new(); dim.color = Color(0.03, 0.02, 0.04, 0.78); dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); root.add_child(dim)
		var pn = PanelContainer.new(); pn.name = "Win"
		pn.anchor_left = 0.08; pn.anchor_right = 0.92; pn.anchor_top = 0.38; pn.anchor_bottom = 0.38
		var ps = _sb(Color("#f1e3bd"), 14, Color("#6b4a2b"), 3); ps.content_margin_left = 18; ps.content_margin_right = 18; ps.content_margin_top = 16; ps.content_margin_bottom = 16
		pn.add_theme_stylebox_override("panel", ps); root.add_child(pn)
		var vb = VBoxContainer.new(); vb.add_theme_constant_override("separation", 10); pn.add_child(vb)
		_lbl_t = _lab(19, Color("#2b1d12"), _font(loc, "sans_k")); vb.add_child(_lbl_t)
		_bar_bg = Panel.new(); _bar_bg.custom_minimum_size = Vector2(0, 22); _bar_bg.add_theme_stylebox_override("panel", _sb(Color("#3a2e26"), 11, Color("#8a7358"), 2)); vb.add_child(_bar_bg)
		_bar = Panel.new(); _bar.position = Vector2(3, 3); _bar.size = Vector2(0, 16); _bar.add_theme_stylebox_override("panel", _sb(Color("#bb3427"), 8)); _bar_bg.add_child(_bar)
		_lbl_d = _lab(14, Color("#6e5838"), _font(loc, "sans_b")); vb.add_child(_lbl_d)
		_btns = HBoxContainer.new(); _btns.alignment = BoxContainer.ALIGNMENT_CENTER; _btns.add_theme_constant_override("separation", 12); vb.add_child(_btns)
	for c in _btns.get_children(): c.queue_free()
	_btns.visible = false
	var nm = str(DB.LOC_NAME.get(loc, loc))
	_lbl_t.add_theme_font_override("font", _font(loc, "sans_k")); _lbl_d.add_theme_font_override("font", _font(loc, "sans_b"))
	_lbl_t.text = "%s\n%s" % [_bt("下載語言包", loc), nm]
	_lbl_d.text = ""; _bar_bg.visible = true; _bar.size.x = 0

func _ui_prog(f: float, got: int, size: int) -> void:
	if _ui == null or _bar_bg == null: return
	_bar.size = Vector2(maxf(0.0, _bar_bg.size.x - 6) * clampf(f, 0, 1), _bar_bg.size.y - 6)
	_lbl_d.text = "%.1f / %.1f MB　%d%%" % [got / 1048576.0, size / 1048576.0, int(clampf(f, 0, 1) * 100)]

func _btn(txt: String, main: bool, loc: String, cb: Callable) -> void:
	var b = Button.new(); b.text = txt; b.focus_mode = Control.FOCUS_NONE; b.custom_minimum_size = Vector2(120, 44)
	b.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	b.add_theme_font_override("font", _font(loc, "sans_k")); b.add_theme_font_size_override("font_size", 16)
	var c = Color("#bb3427") if main else Color("#3a2e26")
	b.add_theme_stylebox_override("normal", _sb(c, 10, Color("#e0c9a0"), 2)); b.add_theme_stylebox_override("hover", _sb(c.lightened(0.1), 10, Color("#e0c9a0"), 2))
	b.add_theme_stylebox_override("pressed", _sb(c.darkened(0.2), 10, Color("#e0c9a0"), 2)); b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	for k in ["font_color", "font_hover_color", "font_pressed_color"]: b.add_theme_color_override(k, Color("#fbf1dc"))
	b.pressed.connect(cb); _btns.add_child(b)

func _ui_fail(loc: String, why: String, startup: bool) -> void:
	if _ui == null: _show(loc, startup)
	_bar_bg.visible = false
	_lbl_d.text = "%s（%s）" % [_bt("這個版本沒有這種語言", loc) if why == "nopack" else _bt("下載失敗，請檢查網絡", loc), why]
	for c in _btns.get_children(): c.queue_free()
	if why != "nopack": _btn(_bt("重試", loc), true, loc, func(): fetch(loc, startup))
	_btn(_bt("先用繁體中文", loc) if startup else _bt("取消", loc), why == "nopack", loc, func():
		_hide(); done.emit(loc, false))
	_btns.visible = true

func _hide() -> void:
	if _ui != null and is_instance_valid(_ui): _ui.queue_free()
	_ui = null; _lbl_t = null; _lbl_d = null; _bar = null; _bar_bg = null; _btns = null
