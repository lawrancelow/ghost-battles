# [p76] 出場片段畫面：舞台（背景＋道具＋鬼 mesh）＋字幕框＋跳過掣
#  時間軸 beats（data/ghost_join.json）：
#    walk  {x0,x1,dur}                    行入場（腳底 x）
#    pose  {pose,p0,p1,dur}               戰鬥／動畫姿勢（idle/faint/down/hurt/air/cast…），pt 由 p0 去 p1
#    move  {dur}                          播該鬼戰鬥專屬招式一次（對空氣）
#    pop   {text,hy,dur,col}              頭頂彈字
#    zzz   {dur}                          瞓覺 Zzz
#    scan  {dur,every}                    左望右望（每 every 秒轉一次身）
#    drop  {piece,from,dur,hy,dx}         道具跌落頭：piece = coconut／streamer（歡迎彩帶）；from = palm（樹頂）／sky（畫面頂）
#    bonk  {text,hy,dx,confetti}          砸中：爆光＋彈字＋震鏡（confetti＝彩紙散開）
#    bump  {hy,dx}                        頭頂起個大包（之後一直喺度）
#    stars {dur,hy}                       暈圈
#    line  {i}                            字幕換第 i 句（劇本 scenes[join_<鬼>]）
#    size  {s0,s1,dur}                    [p78] 鬼嘅大細由 s0 變到 s1（竹篙鬼：先見腳，之後縮返正常）
#    end  （entry.end 秒）                片段完
#  條目冇 beats：用預設演出（行入場→出一次專屬招→逐句字幕），方便草稿成批匯入
extends Control

const W := 390.0
const H := 560.0
const FOOT := 452.0

var k := ""
var E := {}
var L := []
var t := 0.0
var beats := []
var line_i := -1
var _fin := false
var sub: PanelContainer
var sub_who: Label
var sub_txt: RichTextLabel
var skip: Button
var hint: Label
var _sc := 1.0
var _off := Vector2.ZERO

var _still := false   # [p84] 冇骨架：立繪整身演出
func setup(key: String, e: Dictionary, lines: Array) -> void:
	k = key; E = e; L = lines
	_still = load("res://game/join/join_clip.gd").still(k)
	beats = (e.get("beats", []) as Array).duplicate(true)
	if beats.is_empty(): _default_beats()
	beats.sort_custom(func(a, b): return float(a.t) < float(b.t))

# 預設演出：行入場 1.6 秒 → 有專屬招就出一次 → 每句字幕 2.6 秒；總長 6–12 秒
func _default_beats() -> void:
	E = E.duplicate(); E["x"] = float(E.get("x", 170))
	beats = [{"t": 0.0, "do": "walk", "x0": -60.0, "x1": float(E.x), "dur": 1.6}]
	if BtMoves.has(k) or _still: beats.append({"t": 1.8, "do": "move"})
	var n = L.size()
	for i in n: beats.append({"t": 0.3 + i * 2.6, "do": "line", "i": i})
	if not E.has("end"): E["end"] = clampf(0.3 + n * 2.6 + 0.5, 6.0, 12.0)

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); mouse_filter = Control.MOUSE_FILTER_STOP
	actor = Actor.new(); actor.v = self; actor.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT); actor.mouse_filter = Control.MOUSE_FILTER_IGNORE; add_child(actor)
	sub = PanelContainer.new(); sub.add_theme_stylebox_override("panel", UIKit.sb(Color(0.08, 0.06, 0.06, 0.88), 10, Color("#c9a86a"), 2, Vector4(14, 10, 14, 12)))
	sub.mouse_filter = Control.MOUSE_FILTER_IGNORE; add_child(sub)
	var vb = VBoxContainer.new(); vb.add_theme_constant_override("separation", 2); sub.add_child(vb)
	sub_who = UIKit.label("", 16, Color("#ffd27a"), "sans", 900); vb.add_child(sub_who)
	sub_txt = RichTextLabel.new(); sub_txt.bbcode_enabled = true; sub_txt.fit_content = true; sub_txt.scroll_active = false; sub_txt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub_txt.add_theme_font_override("normal_font", UIKit.font("sans", 700)); sub_txt.add_theme_font_size_override("normal_font_size", 18)
	sub_txt.add_theme_color_override("default_color", Color("#fff3e0")); sub_txt.mouse_filter = Control.MOUSE_FILTER_IGNORE; vb.add_child(sub_txt)
	sub.visible = false
	skip = UIKit.btn(DB.L("跳過 ▶▶"), "", true); skip.focus_mode = Control.FOCUS_NONE; skip.custom_minimum_size = Vector2(96, 40); skip.name = "SkipBtn"
	skip.pressed.connect(func(): end_clip()); add_child(skip)
	hint = UIKit.label(DB.L("撳一下：下一句"), 12, Color(1, 1, 1, 0.55), "sans", 400); hint.mouse_filter = Control.MOUSE_FILTER_IGNORE; add_child(hint)
	_layout()
	get_viewport().size_changed.connect(func(): _layout(); queue_redraw())

func _layout() -> void:
	var vs = get_viewport_rect().size
	_sc = minf(vs.x / W, vs.y * 0.86 / H); _off = Vector2((vs.x - W * _sc) * 0.5, maxf(0.0, (vs.y - H * _sc) * 0.32))
	var sw = minf(vs.x - 24, W * _sc - 16)
	sub.position = Vector2((vs.x - sw) * 0.5, _off.y + H * _sc - 8); sub.size = Vector2(sw, 0); sub.custom_minimum_size = Vector2(sw, 84)
	skip.position = Vector2(vs.x - 108, _off.y + 10)
	hint.position = Vector2((vs.x - 140) * 0.5, sub.position.y + 100)

func dur() -> float: return float(E.get("end", 10.0))

var frames := 0
var prof := [0, 0, 0, 0, 0, 0]
var actor: Control
var real_ms := 0
func _process(dt: float) -> void:
	if _fin: return
	t += dt; frames += 1
	_sync_line()
	if t >= dur(): end_clip(); return
	actor.queue_redraw()
	hint.position.y = sub.position.y + maxf(100.0, sub.size.y + 10.0)   # [p84] 字幕兩行時提示跟住落，唔好俾字幕框遮住

func _sync_line() -> void:
	var want = -1
	for b in beats: if str(b.do) == "line" and float(b.t) <= t: want = int(b.i)
	if want != line_i:
		line_i = want
		if want >= 0 and want < L.size():
			var ln = L[want]; sub.visible = true
			sub_who.text = str(DB.N(DB.L(str(ln[0])))); sub_txt.text = _stage_dir(str(DB.L(str(ln[1]))))
		else: sub.visible = false

# （舞台指示）用細灰字
static func _stage_dir(x: String) -> String:
	var re = RegEx.new(); re.compile("（[^）]*）")
	return re.sub(x.replace("[", "[lb]"), "[color=#b8a890][font_size=15]$0[/font_size][/color]", true)

# 撳畫面：跳去下一句（冇下一句就完）
func _gui_input(ev: InputEvent) -> void:
	if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		accept_event(); next_line()
	elif ev is InputEventScreenTouch and ev.pressed: accept_event(); next_line()
func next_line() -> void:
	for b in beats:
		if str(b.do) == "line" and float(b.t) > t + 0.05: t = float(b.t); _sync_line(); return
	end_clip()

func end_clip() -> void:
	if _fin: return
	_fin = true
	if OS.has_environment("GB_TEST"): print("[join] 片段完：t=%.2f 幀=%d 平均 %.1f fps　靜態層畫 %d 次（背景 %dus 椰樹 %dus）　動態層每幀 鬼 %dus 特效 %dus" % [t, frames, frames / maxf(0.01, t), prof[5], prof[0] / maxi(1, prof[5]), prof[1] / maxi(1, prof[5]), prof[2] / maxi(1, prof[4]), prof[3] / maxi(1, prof[4])])
	load("res://game/join/join_clip.gd").finish(get_parent())

# ---------------- 畫 ----------------
func s_now() -> float:   # [p78] size 拍子：鬼嘅大細按時間變（smoothstep）
	var b = _last("size")
	if b == null: return float(E.get("s", 1.5))
	var q = clampf((t - float(b.t)) / maxf(0.01, float(b.get("dur", 1.0))), 0.0, 1.0); q = q * q * (3.0 - 2.0 * q)
	return lerpf(float(b.s0), float(b.s1), q)
func _active(name: String) -> Array:
	var o = []
	for b in beats: if str(b.do) == name and float(b.t) <= t: o.append(b)
	return o
func _last(name: String):
	var a = _active(name)
	return a[a.size() - 1] if a.size() else null

func actor_x() -> float:
	var x = float(E.get("x", 200.0))
	for b in _active("walk"):
		var p = clampf((t - float(b.t)) / maxf(0.01, float(b.get("dur", 1.0))), 0, 1)
		x = lerpf(float(b.x0), float(b.x1), p)
	return x
func walking() -> bool:
	for b in _active("walk"): if t < float(b.t) + float(b.get("dur", 1.0)): return true
	return false
func pose_now() -> Array:
	var b = _last("pose")
	if b == null: return ["idle", 0.0]
	var p = clampf((t - float(b.t)) / maxf(0.01, float(b.get("dur", 0.5))), 0, 1)
	return [str(b.pose), lerpf(float(b.get("p0", 0.0)), float(b.get("p1", 1.0)), p)]
func scan_flip() -> bool:
	for b in _active("scan"):
		var p = t - float(b.t)
		if p < float(b.get("dur", 2.0)): return int(floor(p / float(b.get("every", 0.5)))) % 2 == 0
	return false
func shake() -> float:
	var b = _last("bonk")
	if b == null: return 0.0
	var p = t - float(b.t)
	return sin(p * 60) * 6 * maxf(0, 1 - p / 0.35) if p < 0.35 else 0.0

# 靜態層（自己）：暗底＋背景＋道具（椰樹）＋框；只喺開場／轉畫面大細先重畫（椰樹一次 ~19ms，唔可以每幀畫）
func _draw() -> void:
	var vs = get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, vs), Color(0.03, 0.02, 0.04, 0.94))
	var ctx = BtCtx.new(self)
	ctx.save(); ctx.setTransform(_sc, 0, 0, _sc, _off.x, _off.y)
	ctx.save(); ctx.beginPath(); ctx.rect(0, 0, W, H); ctx.clip()
	var u0 = Time.get_ticks_usec()
	var pb = J.G.get("paintBg")
	if pb != null: J.cl(pb, null, [ctx, W, H, str(E.get("bg", "kampung")), 0.0])
	else: ctx.fillStyle = Color("#1c2430"); ctx.fillRect(0, 0, W, H)
	ctx.fillStyle = Color(0.9, 0.82, 0.6, 0.22); ctx.fillRect(0, FOOT, W, H - FOOT)   # 沙地
	var u1 = Time.get_ticks_usec()
	for pr in E.get("props", []): _prop(ctx, pr, 1.0)
	prof[0] += u1 - u0; prof[1] += Time.get_ticks_usec() - u1; prof[5] += 1
	ctx.restore(); ctx.restore()
	draw_rect(Rect2(_off, Vector2(W, H) * _sc), Color("#c9a86a"), false, 2.0)

class Actor extends Control:
	var v
	func _draw() -> void: v._draw_actor(self)

# 動態層：鬼＋特效＋樹頂椰子；每幀重畫
func _draw_actor(cv: Control) -> void:
	var ctx = BtCtx.new(cv)
	ctx.save(); ctx.setTransform(_sc, 0, 0, _sc, _off.x + shake() * _sc, _off.y)
	ctx.save(); ctx.beginPath(); ctx.rect(-8, 0, W + 16, H); ctx.clip()
	var s = s_now(); var ch = (load("res://game/join/join_clip.gd").still_h(k) if _still else Art.char_h(k)) * s
	var u2 = Time.get_ticks_usec()
	if _has_palm():
		var top = _palm_top(); var dropped = _last("drop") != null
		for i in 3:
			if i == 1 and dropped: continue
			_coco(ctx, top.x - 13 + i * 13, top.y + 12 + (i % 2) * 6, 13.0, 0.3 * i)
	var x = actor_x(); var pn = pose_now()
	var hy = FOOT - ch * float(E.get("head", 0.9))
	var o = {"pose": pn[0], "pt": pn[1], "t": t, "flip": scan_flip(), "enemy": false, "alpha": 1.0, "rot": 0.0, "walk": walking()}
	if walking(): o.pose = "move"
	var mv = _last("move")
	ctx.save()
	if _still:
		_draw_still(ctx, x, FOOT, s, o, mv)
	elif mv != null and t < float(mv.t) + BtMoves.TE / 0.7:
		var tau = (t - float(mv.t)) * 0.7
		var ph = ["windup", tau / BtMoves.TW] if tau < BtMoves.TW else (["strike", (tau - BtMoves.TW) / BtMoves.TS] if tau < BtMoves.TW + BtMoves.TS else ["recover", minf(1, (tau - BtMoves.TW - BtMoves.TS) / BtMoves.TR)])
		o.pose = ph[0]; o.pt = ph[1]; o["tdx"] = 90.0
		BtMoves.draw(ctx, k, x, FOOT, s, o)
	else:
		var st = _last("stars")
		if st != null and t < float(st.t) + float(st.get("dur", 3.0)) and pn[0] == "idle":   # 暈：左搖右擺
			ctx.translate(x, FOOT); ctx.rotate(sin(t * 5.0) * 0.07); ctx.translate(-x, -FOOT)
		var lg = _galah_legs_k()   # [p79] 竹篙鬼加入片段：大個嗰陣先見老闆生成嗰對腳，縮細時淡出換返全身
		var GL = load("res://game/onboard/galah_legs.gd")
		if lg < 1.0 and k == "n30_hantugalah" and GL.body_ok(): GL.body(ctx, x, FOOT, Art.char_h(k) * s, 1.0 - lg, t)   # [p80] 縮細後換 KS08 新全身
		elif lg < 1.0: Art.draw_char(ctx, k, x, FOOT, s, _alpha_o(o, 1.0 - lg))
		if lg > 0.0: load("res://game/onboard/galah_legs.gd").draw(ctx, x, FOOT, -60.0, 16.0, lg, t)
	ctx.restore()
	var u3 = Time.get_ticks_usec()
	_fx(ctx, x, hy, ch, s)
	prof[2] += u3 - u2; prof[3] += Time.get_ticks_usec() - u3; prof[4] += 1
	ctx.restore(); ctx.restore()

# [p84] 立繪整身演出：行＝一跳一跳＋左右擺；待機＝呼吸＋飄；出招＝後仰蓄力→前衝放大→收返；張望＝反轉
const STILL_TW := 0.45
const STILL_TS := 0.30
const STILL_TR := 0.55
func _draw_still(ctx: Ctx, x: float, y: float, s: float, o: Dictionary, mv) -> void:
	var img = PtGfx.tex(k)
	if img == null: return
	var H = load("res://game/join/join_clip.gd").still_h(k) * s; var Wd = H * float(img.get_width()) / float(img.get_height())
	var tt = float(o.t); var r = 0.0; var dx = 0.0; var dy = -(3.0 + sin(tt * 2.4) * 3.0) * s
	var sy = 1.0 + sin(tt * 2.2) * 0.025; var sx = 1.0 - (sy - 1.0) * 0.5
	if bool(o.get("walk")): r += sin(tt * 9.0) * 0.08; dy -= absf(sin(tt * 9.0)) * 5.0 * s
	var fl = bool(o.get("flip"))
	if mv != null:
		var tau = tt - float(mv.t); var dir = -1.0 if fl else 1.0
		if tau >= 0.0 and tau < STILL_TW:
			var p = tau / STILL_TW; r -= 0.14 * p * dir; dx -= 10.0 * s * p * dir; sx *= 1.0 + 0.06 * p; sy *= 1.0 - 0.06 * p
		elif tau >= STILL_TW and tau < STILL_TW + STILL_TS:
			var p = (tau - STILL_TW) / STILL_TS; var e = sin(p * PI * 0.5)
			r += 0.12 * e * dir; dx += (-10.0 + 40.0 * e) * s * dir; sx *= 1.0 + 0.1 * e; sy *= 1.0 + 0.1 * e
		elif tau >= STILL_TW + STILL_TS and tau < STILL_TW + STILL_TS + STILL_TR:
			var p = (tau - STILL_TW - STILL_TS) / STILL_TR; var e = 1.0 - p * p * (3.0 - 2.0 * p)
			r += 0.12 * e * dir; dx += 30.0 * e * s * dir; sx *= 1.0 + 0.1 * e; sy *= 1.0 + 0.1 * e
	ctx.save()
	ctx.globalAlpha *= 0.45; ctx.fillStyle = Color(0, 0, 0); ctx.beginPath(); ctx.ellipse(x + dx, y + 1.0 * s, Wd * 0.32, 4.0 * s, 0, 0, TAU); ctx.fill()
	ctx.restore()
	ctx.save(); ctx.translate(x + dx, y + dy); ctx.rotate(r)
	if fl: ctx.scale(-sx, sy)
	else: ctx.scale(sx, sy)
	ctx.drawImage(img, -Wd / 2.0, -H, Wd, H)
	ctx.restore()

func _galah_legs_k() -> float:   # 1＝全腳；s 由 7.2 縮到 1.7 期間 3.0→2.2 交叉淡化
	if k != "n30_hantugalah" or not load("res://game/onboard/galah_legs.gd").ok(): return 0.0
	return clampf((s_now() - 2.2) / 0.8, 0.0, 1.0)
func _alpha_o(o: Dictionary, a: float) -> Dictionary:
	var r = o.duplicate(); r["alpha"] = float(o.get("alpha", 1.0)) * a; return r
func _has_palm() -> bool:
	for pr in E.get("props", []): if str(pr.get("kind", "")) == "palm": return true
	return false

func _prop(ctx: Ctx, pr: Dictionary, s: float) -> void:
	match str(pr.get("kind", "")):
		"palm": _palm(ctx, float(pr.get("x", 280)), FOOT, float(pr.get("h", 250)))

# 椰樹：彎樹幹（一節節，蠟筆描邊）＋羽狀葉（主脈＋細葉）＋一串椰子（用鬼部件 coconut）
func _trunk(x: float, h: float) -> Array:
	var n = 14; var pts = []
	for i in n + 1:
		var q = float(i) / n; pts.append(Vector2(x + sin(q * 1.5) * 46 * q - q * q * 10, FOOT - q * h))
	return pts
func _palm(ctx: Ctx, x: float, y: float, h: float) -> void:
	var pts = _trunk(x, h); var n = pts.size() - 1
	ctx.save(); ctx.globalAlpha *= 0.96
	ctx.fillStyle = Color(0, 0, 0, 0.22); ctx.beginPath(); ctx.ellipse(x, FOOT + 2, 34, 7, 0, 0, TAU); ctx.fill()
	for i in n:
		var a = pts[i]; var b = pts[i + 1]; var w0 = lerpf(17, 9, float(i) / n); var w1 = lerpf(17, 9, float(i + 1) / n)
		ctx.fillStyle = Color("#6b5038") if i % 2 == 0 else Color("#5d4430"); ctx.beginPath()
		ctx.moveTo(a.x - w0, a.y + 1); ctx.lineTo(b.x - w1 - 1.5, b.y); ctx.lineTo(b.x + w1 + 1.5, b.y); ctx.lineTo(a.x + w0, a.y + 1); ctx.closePath(); ctx.fill()
		ctx.fillStyle = Color(1, 0.9, 0.7, 0.10); ctx.beginPath(); ctx.moveTo(a.x - w0 * 0.2, a.y); ctx.lineTo(b.x - w1 * 0.2, b.y); ctx.lineTo(b.x + w1 * 0.6, b.y); ctx.lineTo(a.x + w0 * 0.6, a.y); ctx.closePath(); ctx.fill()
		ctx.strokeStyle = Color(0.16, 0.1, 0.06, 0.85); ctx.lineWidth = 1.6; ctx.beginPath(); ctx.moveTo(b.x - w1 - 1.5, b.y); ctx.quadraticCurveTo(b.x, b.y + 3, b.x + w1 + 1.5, b.y); ctx.stroke()
	ctx.strokeStyle = Color(0.16, 0.1, 0.06, 0.9); ctx.lineWidth = 2.0
	for sd in [-1.0, 1.0]:
		ctx.beginPath()
		for i in n + 1:
			var w = lerpf(17, 9, float(i) / n) * sd; var p = pts[i] + Vector2(w, 0)
			if i == 0: ctx.moveTo(p.x, p.y)
			else: ctx.lineTo(p.x, p.y)
		ctx.stroke()
	var top = pts[n]; var sway = 0.0
	# 葉：後排深色、前排淺色
	for layer in 2:
		for i in 7:
			var an = -PI * 1.02 + i * PI * 0.34 + sway + layer * 0.17
			_frond(ctx, top, an, 108.0 - layer * 14 - (i % 2) * 10, Color("#2e4d38") if layer == 0 else Color("#3f6a45"), i * 13.0 + layer * 7)
	ctx.restore()
func _frond(ctx: Ctx, o: Vector2, an: float, L: float, col: Color, seed: float) -> void:
	var droop = 0.55
	var pts = []
	for j in 11:
		var q = float(j) / 10.0; var a2 = an + droop * q * q * (1.0 if cos(an) >= 0 else -1.0) * (1.0 if sin(an) < 0 else 0.4)
		pts.append(o + Vector2(cos(an), sin(an)) * L * q + Vector2(0, q * q * L * 0.28))
	ctx.strokeStyle = col.darkened(0.35); ctx.lineWidth = 2.2; ctx.beginPath(); ctx.moveTo(pts[0].x, pts[0].y)
	for p in pts: ctx.lineTo(p.x, p.y)
	ctx.stroke()
	for j in range(1, 10, 1 if L > 0 else 1):
		var p = pts[j]; var d = (pts[j + 1] - pts[j - 1]).normalized(); var nrm = Vector2(-d.y, d.x)
		var ll = L * 0.26 * sin(float(j) / 10.0 * PI) + 4
		for sd in [-1.0, 1.0]:
			var tip = p + nrm * sd * ll + d * ll * 0.55 + Vector2(0, ll * 0.45)
			ctx.strokeStyle = col if sd > 0 else col.darkened(0.15); ctx.lineWidth = 4.2 - j * 0.25; ctx.lineCap = "round"
			ctx.beginPath(); ctx.moveTo(p.x, p.y); ctx.quadraticCurveTo(p.x + nrm.x * sd * ll * 0.6, p.y + nrm.y * sd * ll * 0.6, tip.x, tip.y); ctx.stroke()

# 椰子：啡綠色橢圓＋高光＋三點（唔用鬼身上嗰個開咗嘅椰青，遠睇唔清）
func _coco(ctx: Ctx, x: float, y: float, sz: float, rot: float) -> void:
	ctx.save(); ctx.translate(x, y); ctx.rotate(rot)
	ctx.fillStyle = Color("#7a5a2e"); ctx.strokeStyle = Color("#2a1a0c"); ctx.lineWidth = 1.8
	ctx.beginPath(); ctx.ellipse(0, 0, sz, sz * 0.86, 0, 0, TAU); ctx.fill(); ctx.stroke()
	ctx.fillStyle = Color("#9a7a3e"); ctx.beginPath(); ctx.ellipse(-sz * 0.25, -sz * 0.3, sz * 0.45, sz * 0.28, -0.5, 0, TAU); ctx.fill()
	ctx.fillStyle = Color("#3a2410")
	for i in 3: ctx.beginPath(); ctx.arc(sz * 0.42 + (i - 1) * sz * 0.16, sz * 0.12 + (i % 2) * sz * 0.14, sz * 0.08, 0, TAU); ctx.fill()
	ctx.restore()

func _palm_top() -> Vector2:
	for pr in E.get("props", []):
		if str(pr.get("kind", "")) == "palm":
			var tr = _trunk(float(pr.get("x", 280)), float(pr.get("h", 250)))
			return tr[tr.size() - 1]
	return Vector2(actor_x(), -40)

func _fx(ctx: Ctx, x: float, hy: float, ch: float, s: float) -> void:
	var S = {"tt": t, "H": ch, "fw": 1.0}
	for b in _active("pop"):
		BtN30.pop(ctx, S, x, FOOT - ch * float(b.get("hy", 1.1)), DB.L(str(b.text)), 0.16 * ch * float(b.get("k", 1.0)), b.get("col", "#ffe066"), float(b.t), float(b.get("dur", 0.8)))
	for b in _active("zzz"):
		var p = t - float(b.t); var d = float(b.get("dur", 1.5))
		if p < d:
			for i in 3:
				var q = fmod(p * 0.9 + i * 0.33, 1.0)
				ctx.save(); ctx.globalAlpha *= sin(q * PI); ctx.fillStyle = Color("#e8f0ff"); ctx.font = "900 %dpx sans-serif" % int(10 + q * 14); ctx.textAlign = "center"
				ctx.fillText("Z", x + 18 + q * 30, FOOT - ch * float(b.get("hy", 0.55)) - q * 50); ctx.restore()
	for b in _active("drop"):
		var p = (t - float(b.t)) / maxf(0.05, float(b.get("dur", 0.5)))
		var hit = Vector2(x + float(b.get("dx", 4.0)), FOOT - ch * float(b.get("hy", 0.9)))
		var pc = str(b.get("piece", "coconut"))
		var top = _palm_top() + Vector2(0, 14) if str(b.get("from", "palm")) == "palm" and _has_palm() else Vector2(hit.x, -40)
		if p < 1.0:
			var k2 = BtMoves.ei(clampf(p, 0, 1)); var pos = top.lerp(hit, k2)
			if pc == "streamer": _streamer(ctx, pos.x, pos.y, 1.5, k2 * 3.0)
			else: _coco(ctx, pos.x, pos.y, 15.0, k2 * 4.0)
			BtMoves.speed(ctx, pos.x, pos.y - 24, 0, -1, 40, 14, clampf(p, 0, 1), "rgba(255,255,255,.7)", 800, 3)
		elif pc == "streamer":
			var q = (t - float(b.t) - float(b.get("dur", 0.5)))
			_ribbons(ctx, hit, q)
		elif p < 1.0 + 0.9 / float(b.get("dur", 0.5)):   # 彈開跌落地
			var q = (p - 1.0) * float(b.get("dur", 0.5)) / 0.9
			var pos = Vector2(hit.x + q * 46, hit.y - sin(q * PI) * 40 + q * q * (FOOT - hit.y - 10)); _coco(ctx, pos.x, pos.y, 15.0, 4 + q * 9)
		else: _coco(ctx, hit.x + 46, FOOT - 12, 15.0, 2.3)
	for b in _active("bonk"):
		var p = t - float(b.t); var hp = Vector2(x + float(b.get("dx", 4.0)), FOOT - ch * float(b.get("hy", 0.9)))
		if p < 0.15: BtMoves.burst(ctx, hp.x, hp.y, 0.4 * ch, 1 - p / 0.15, "#fff0c0", 805, 10)
		BtN30.pop(ctx, S, hp.x + 30, hp.y - 20, DB.L(str(b.get("text", "咚！"))), 0.3 * ch, "#ffe066", float(b.t), 0.6)
		if b.get("confetti", false): _confetti(ctx, hp, p)
	var bp = _last("bump")
	if bp != null:
		var p = clampf((t - float(bp.t)) / 0.25, 0, 1); var r = (0.06 * ch) * BtMoves.eback(p)
		var c = Vector2(x + float(bp.get("dx", 4.0)), FOOT - ch * float(bp.get("hy", 0.95)))
		var pn = pose_now()
		if pn[0] == "idle" or pn[0] == "hurt":
			ctx.fillStyle = Color("#f2a0a8"); ctx.strokeStyle = Color("#7a2a30"); ctx.lineWidth = 1.6
			ctx.beginPath(); ctx.ellipse(c.x, c.y, r * 1.1, r * 0.9, 0, PI, TAU); ctx.closePath(); ctx.fill(); ctx.stroke()
			ctx.fillStyle = Color(1, 1, 1, 0.6); ctx.beginPath(); ctx.ellipse(c.x - r * 0.35, c.y - r * 0.5, r * 0.25, r * 0.15, -0.4, 0, TAU); ctx.fill()
	for b in _active("stars"):
		var p = t - float(b.t); var d = float(b.get("dur", 3.0))
		if p < d: BtN30.stars(ctx, x + 4, FOOT - ch * float(b.get("hy", 1.02)), 0.22 * ch, t, minf(1.0, (d - p) / 0.4))

# 歡迎彩帶：一團彩色紙卷（未散）
const RIB := ["#e8524a", "#f2c14e", "#4fa3e0", "#6cc070", "#c77ad6", "#ff9a3c"]
func _streamer(ctx: Ctx, x: float, y: float, sc: float, rot: float) -> void:
	ctx.save(); ctx.translate(x, y); ctx.rotate(rot); ctx.scale(sc, sc)
	for i in 6:
		var an = i * TAU / 6.0
		ctx.strokeStyle = Color(RIB[i]); ctx.lineWidth = 4.5; ctx.lineCap = "round"; ctx.beginPath()
		ctx.moveTo(0, 0); ctx.quadraticCurveTo(cos(an) * 14 + 6, sin(an) * 14 - 6, cos(an + 0.6) * 20, sin(an + 0.6) * 20); ctx.stroke()
	ctx.fillStyle = Color("#f2c14e"); ctx.strokeStyle = Color("#5a3a10"); ctx.lineWidth = 1.6
	ctx.beginPath(); ctx.arc(0, 0, 9, 0, TAU); ctx.fill(); ctx.stroke()
	ctx.restore()
# 散開嘅彩帶：幾條由頭頂垂落、再慢慢跌落地
func _ribbons(ctx: Ctx, hit: Vector2, q: float) -> void:
	for i in 6:
		var x0 = hit.x + (i - 2.5) * 9; var fall = minf(1.0, q / (1.2 + i * 0.15))
		var y0 = lerpf(hit.y - 4, FOOT - 3, BtMoves.ei(fall)); var L = lerpf(34 + (i % 3) * 10, 6, fall)
		ctx.strokeStyle = Color(RIB[i]); ctx.lineWidth = 3.5; ctx.lineCap = "round"; ctx.beginPath(); ctx.moveTo(x0, y0)
		for j in 6:
			var yy = y0 + L * j / 5.0; ctx.lineTo(x0 + sin(j * 1.6 + i + q * 3) * 5, minf(FOOT - 1, yy))
		ctx.stroke()
# 彩紙：由砸中點噴開，落地停低
func _confetti(ctx: Ctx, hp: Vector2, p: float) -> void:
	if p < 0: return
	for i in 26:
		var an = -PI * 0.5 + (BtMoves.rnd(i * 3.1) - 0.5) * 2.6; var sp = 70 + BtMoves.rnd(i * 7.7) * 90
		var tt = minf(p, 2.2)
		var px = hp.x + cos(an) * sp * tt * 0.6; var py = hp.y + sin(an) * sp * tt + 90 * tt * tt
		py = minf(py, FOOT - 2 - BtMoves.rnd(i) * 6)
		ctx.save(); ctx.translate(px, py); ctx.rotate(p * 6 + i); ctx.fillStyle = Color(RIB[i % RIB.size()]); ctx.fillRect(-3, -1.5, 6, 3); ctx.restore()
