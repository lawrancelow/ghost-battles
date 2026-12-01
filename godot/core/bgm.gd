# [p87] 真 BGM（老闆 12-01 喺 BGM 驗收清單通過嘅曲，Mac 本地生成：ACE-Step／Stable Audio 3／MiniMax Music 3）
#   一般 BGM：每章 2–3 首做歌單；入村時隨機揀一首開始，每首播完交叉淡入下一首（唔重複上一首）
#   戰鬥：15 首隨機（唔連續重複）；打王（關卡 boss）：2 首
#   回陽間嚇人：調皮詭異 3 首
#   劇情／辦公室場景：照舊用合成氛圍（唔同對白搶）
# 由 snd_impl.gd 嘅 set_mode 叫；冇曲檔就交返合成音樂（return false）
extends Node

const DIR := "res://assets/bgm/"
const XF := 2.5   # 交叉淡入秒數
var cfg := {}
var _a: AudioStreamPlayer
var _b: AudioStreamPlayer
var _cur: AudioStreamPlayer
var _list: Array = []
var _last := ""
var _now := ""
var _switching := false
var _rng := RandomNumberGenerator.new()
var _poll: Timer
var lin := 0.55
var _tw := {}   # 每個 player 嘅淡入淡出 tween（換曲前要 kill，唔係舊嘅淡出會停咗新曲）

func _fade(p: AudioStreamPlayer, to_db: float, sec: float, stop_after := false) -> void:
	if _tw.has(p) and _tw[p] and _tw[p].is_valid(): _tw[p].kill()
	var tw = create_tween(); tw.tween_property(p, "volume_db", to_db, sec)
	if stop_after: tw.tween_callback(p.stop)
	_tw[p] = tw

func setup(parent: Node, bus: String) -> void:
	_rng.randomize()
	var f = FileAccess.open("res://data/bgm.json", FileAccess.READ)
	if f: cfg = JSON.parse_string(f.get_as_text())
	if not (cfg is Dictionary): cfg = {}
	_a = AudioStreamPlayer.new(); _a.bus = bus; parent.add_child(_a)
	_b = AudioStreamPlayer.new(); _b.bus = bus; parent.add_child(_b)
	_poll = Timer.new(); _poll.wait_time = 0.5; _poll.autostart = true; parent.add_child(_poll)
	_poll.timeout.connect(_tick)

func _stream(id: String):
	var p = DIR + id + ".ogg"
	if not ResourceLoader.exists(p): return null
	var s = load(p)
	if s is AudioStreamOggVorbis: s.loop = false
	return s

# 現時章節（0 起計）：打通咗第 N 章 boss 關（"N-3"）就算過咗嗰章
func chapter() -> int:
	var S = J.G.get("S")
	var n := 0
	if S is Dictionary and S.get("cleared") is Dictionary:
		for i in range(1, 7):
			if S.cleared.has("%d-3" % i): n = i
	return clampi(n, 0, 5)

func pool_for(mode: String) -> Array:
	match mode:
		"village": return (cfg.get("chapters", []) as Array)[chapter()] if chapter() < (cfg.get("chapters", []) as Array).size() else []
		"battle": return cfg.get("battle", [])
		"boss": return cfg.get("boss", [])
		"scare": return cfg.get("scare", [])
	return []

# 開始某模式嘅歌單；冇曲回 false
func start(mode: String) -> bool:
	var L = pool_for(mode)
	var ok = []
	for id in L: if ResourceLoader.exists(DIR + str(id) + ".ogg"): ok.append(str(id))
	if ok.is_empty(): stop(); return false
	_list = ok
	_play(_pick(), 1.5)
	return true

func _pick() -> String:
	if _list.size() == 1: return _list[0]
	var c = _list.filter(func(x): return x != _now and x != _last)
	if c.is_empty(): c = _list.filter(func(x): return x != _now)
	return c[_rng.randi() % c.size()]

func _play(id: String, fade: float) -> void:
	var st = _stream(id)
	if st == null: return
	var nxt = _b if _cur == _a else _a
	var old = _cur
	if _tw.has(nxt) and _tw[nxt] and _tw[nxt].is_valid(): _tw[nxt].kill()
	nxt.stop(); nxt.stream = st; nxt.volume_db = -50.0; nxt.play()
	_fade(nxt, linear_to_db(lin), fade)
	if old and old.playing: _fade(old, -60.0, fade, true)
	_last = _now; _now = id; _cur = nxt; _switching = false

func stop(fade := 1.2) -> void:
	_list = []; _now = ""
	for p in [_a, _b]:
		if p and p.playing: _fade(p, -60.0, fade, true)
	_cur = null

func playing() -> bool: return _cur != null and _cur.playing and not _list.is_empty()
func now() -> String: return _now

func _tick() -> void:
	if _list.is_empty() or _cur == null or _switching: return
	var st = _cur.stream
	if st == null: return
	var left = st.get_length() - _cur.get_playback_position()
	if left <= XF or not _cur.playing:
		_switching = true
		_play(_pick(), XF)
