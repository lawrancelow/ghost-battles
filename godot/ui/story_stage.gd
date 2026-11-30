# 劇情舞台（移植 Story.drawStage ＋ paintBg / SCENE.drawBg）
extends Control

const HR = preload("res://ui/hui_rig.gd")
var player
var _anim := false   # [p77] 有分件動畫角色（輝哥）就逐格重畫
var hide_acts := false   # [cg] 插圖出現時只畫背景、唔畫角色（唔好同插圖入面嘅角色重複）

func _draw() -> void:
	if player == null or player.cur == null: return
	var ctx = Ctx.new(self)
	var w = size.x; var h = size.y; var sc: Dictionary = player.cur.sc
	paint_bg(ctx, w, h, sc.get("bg", "village"))
	if sc.get("mic", false):
		var g = ctx.createRadialGradient(w * 0.5, h * 0.62, 10, w * 0.5, h * 0.62, w * 0.55); g.addColorStop(0, "rgba(255,236,190,.28)"); g.addColorStop(1, "rgba(0,0,0,.55)"); ctx.fillStyle = g; ctx.fillRect(0, 0, w, h)
	_anim = false
	if hide_acts: return
	var acts: Array = player.actors; var n = acts.size(); var spk: String = player.speaker()
	var ACE = load("res://game/soul/ace_art.gd"); ACE.dlg_begin()   # [p44] 對話：五隻用手持兵器原圖
	if acts.has("Hantu Galah") and sc.has("galah"):   # [p78] 老闆 14:07：竹篙鬼可高可矮，出場先見腳；畫喺最後面
		_galah(ctx, "n30_hantugalah", "Hantu Galah", w, h, sc, spk == "Hantu Galah")
	var others = acts.filter(func(q): return not (q == "Hantu Galah" and sc.has("galah")))
	var gal = others.size() != acts.size(); acts = others; n = acts.size()
	for i in n:
		var a: String = acts[i]
		var x = w * (0.5 if n == 1 else 0.16 + 0.68 * i / maxf(1, n - 1)); var y = h * 0.66 + ((i % 2) * 18.0 if n > 3 else 0.0)
		if gal: x = w * (0.3 if n == 1 else 0.13 + 0.36 * i / maxf(1, n - 1))   # 竹篙鬼佔右邊
		var base = 3.1 if n <= 2 else (2.7 if n == 3 else (2.3 if n == 4 else 1.9))
		var on = a == spk or (spk == "黑白無常" and (a == "白無常" or a == "黑無常"))
		var ty = DB.D.SPEAKER_ART[a]
		if ty == "npc_hui" and HR.ok():   # [p77] 紙紮輝：撥算珠＋瞇眼笑＋眨眼
			var ss = base if on else base * 0.9
			ctx.save(); ctx.globalAlpha = 1.0 if on else 0.45
			Art.shadow(ctx, x, y + (0.0 if on else 6.0) + ss, ss)
			HR.draw(ctx, x, y + (0.0 if on else 6.0), Art.char_h(ty) * ss, x > w / 2, Time.get_ticks_msec() / 1000.0)
			ctx.restore(); _anim = true
			continue
		var bs = base if on else base * 0.9
		if ty == "n30_hantugalah" and sc.has("galah"): continue   # [p78] 竹篙鬼喺下面另畫（喺其他角色後面）
		Art.draw_char(ctx, ty, x, y + (0.0 if on else 6.0), bs, {"t": 0.3, "flip": x > w / 2, "alpha": 1.0 if on else 0.45, "seed": a})
	ACE.dlg_end()

func _process(d: float) -> void:
	if _gk != "": _gt = minf(1.0, _gt + d / 1.3); _anim = _anim or _gt < 1.0
	if _anim and is_visible_in_tree(): queue_redraw()

# [p78] 竹篙鬼三態（劇本 sc.galah：行號→feet／tall／normal，向前沿用）：
#   feet＝只見兩條竹竿咁長嘅腳（上半截出畫面）；tall＝鏡頭向上搖到頭（腳伸出畫面底）；normal＝縮返正常高度
#   轉態用 1.3 秒緩動（變高／縮細），唔係即跳
var _gk := ""
var _gfrom := {}
var _gt := 1.0
func _gstate(sc: Dictionary) -> String:
	var mp: Dictionary = sc.galah; var k = "normal"; var li = int(player.li)
	for i in range(li, -1, -1):
		if mp.has(str(i)): k = str(mp[str(i)]); break
	return k
# feet：程式畫兩條竹竿咁長嘅毛腳（清晰，唔放大原圖）；tall：原圖放大到頭貼畫面頂；normal：正常大細
func _gparams(k: String, w: float, h: float, ch1: float) -> Dictionary:
	match k:
		"feet": return {"legs": 1.0, "bs": h * 1.15 / ch1, "foot": h * 1.23 + h, "x": w * 0.60}
		"tall": return {"legs": 0.0, "bs": h * 1.15 / ch1, "foot": h * 1.23, "x": w * 0.60, "pan": 1.0}
	return {"legs": 0.0, "bs": 3.1, "foot": h * 0.66, "x": w * 0.76}
func _galah(ctx, ty: String, a: String, w: float, h: float, sc: Dictionary, on: bool) -> void:
	var ch1 = Art.char_h(ty)
	var k = _gstate(sc)
	if k != _gk:
		_gfrom = _gparams(_gk if _gk != "" else k, w, h, ch1)
		_gk = k; _gt = 0.0
	var to = _gparams(k, w, h, ch1); var e = _gt * _gt * (3.0 - 2.0 * _gt)
	if _gt < 1.0: _anim = true
	var legs = lerpf(float(_gfrom.get("legs", 0.0)), float(to.get("legs", 0.0)), e)
	var gx = lerpf(float(_gfrom.x), float(to.x), e)
	# 鏡頭向上搖：腳向下滑出畫面（legs 由 1 變 0 時），原圖由上面滑落
	if legs > 0.01: _legs(ctx, w * 0.60, h, h * 0.70 + (1.0 - legs) * h * 1.1, legs)
	if legs < 0.99:
		var bs = lerpf(float(_gfrom.bs), float(to.bs), e); var fy = lerpf(float(_gfrom.foot), float(to.foot), e)
		if _gfrom.get("legs", 0.0) > 0.5 and k == "tall": fy = float(to.foot) - (1.0 - e) * h   # 由腳搖上去：頭由畫面頂落嚟
		ctx.save(); ctx.globalAlpha = 1.0 - legs
		Art.draw_char(ctx, ty, gx, fy, bs, {"t": 0.3, "flip": true, "alpha": 1.0 if (on or k != "normal") else 0.6, "seed": a})
		ctx.restore()

# 兩條好長好多毛嘅腳（竹竿咁瘦），上半截出畫面；腳上掛住幾條紗籠
func _legs(ctx, cx: float, h: float, foot: float, alpha: float) -> void:
	ctx.save(); ctx.globalAlpha = alpha
	var t = Time.get_ticks_msec() / 1000.0
	for side in [-1.0, 1.0]:
		var x0 = cx + side * 34.0; var sway = sin(t * 0.9 + side) * 3.0
		var top = -40.0; var pts = []
		for i in 13:
			var q = float(i) / 12.0; pts.append(Vector2(x0 + sway * q + side * q * 10.0, lerpf(foot, top, q)))
		# 腳身（灰白皮＋深色描邊），上粗下幼
		ctx.beginPath()
		for i in pts.size():
			var wd = lerpf(9.0, 14.0, float(i) / 12.0); var p = pts[i]
			if i == 0: ctx.moveTo(p.x - wd, p.y)
			else: ctx.lineTo(p.x - wd, p.y)
		for i in range(pts.size() - 1, -1, -1):
			var wd = lerpf(9.0, 14.0, float(i) / 12.0); var p = pts[i]
			ctx.lineTo(p.x + wd, p.y)
		ctx.closePath(); ctx.fillStyle = Color("#d9d2c6"); ctx.fill()
		ctx.strokeStyle = Color("#3d2a20"); ctx.lineWidth = 3.0; ctx.stroke()
		# 竹節一樣嘅膝頭紋
		for kn in [0.35, 0.72]:
			var p = pts[int(kn * 12)]
			ctx.strokeStyle = Color(0.24, 0.16, 0.12, 0.7); ctx.lineWidth = 2.0; ctx.beginPath(); ctx.moveTo(p.x - 11, p.y); ctx.quadraticCurveTo(p.x, p.y + 5, p.x + 11, p.y); ctx.stroke()
		# 腳毛
		ctx.strokeStyle = Color(0.2, 0.14, 0.1, 0.8); ctx.lineWidth = 1.4
		for j in 26:
			var q = 0.06 + j * 0.035; var p = pts[mini(12, int(q * 12))]; var wd = lerpf(9.0, 14.0, q)
			var sx = p.x + (side * -1.0 if j % 2 == 0 else side) * wd * 0.9
			ctx.beginPath(); ctx.moveTo(sx, p.y + (j % 3) * 4.0); ctx.lineTo(sx + (j % 2 * 2 - 1) * 6.0, p.y + (j % 3) * 4.0 - 7.0); ctx.stroke()
		# 腳掌
		ctx.fillStyle = Color("#cfc7ba"); ctx.beginPath(); ctx.ellipse(x0 + side * 6.0, foot + 2.0, 20.0, 7.0, 0.0, 0.0, TAU); ctx.fill()
		ctx.strokeStyle = Color("#3d2a20"); ctx.lineWidth = 2.5; ctx.stroke()
	# 掛喺腳上嘅紗籠（甘榜晾衫）
	var cols = [Color("#8a3b4a"), Color("#3f6a8a"), Color("#c99a3a"), Color("#4f7a4a")]
	for i in 4:
		var yy = foot - 150.0 - i * 120.0; var xx = cx + (34.0 if i % 2 == 0 else -34.0)
		var sw = sin(t * 1.3 + i) * 0.06
		ctx.save(); ctx.translate(xx, yy); ctx.rotate(sw)
		ctx.fillStyle = cols[i]; ctx.fillRect(-26, 0, 52, 62)
		ctx.strokeStyle = Color(0.15, 0.1, 0.08, 0.9); ctx.lineWidth = 2.0; ctx.strokeRect(-26, 0, 52, 62)
		ctx.strokeStyle = Color(1, 0.95, 0.8, 0.35); ctx.lineWidth = 2.0
		for r in 3: ctx.beginPath(); ctx.moveTo(-26, 14 + r * 16); ctx.lineTo(26, 14 + r * 16); ctx.stroke()
		ctx.restore()
	ctx.restore()
	_anim = true

static func paint_bg(ctx: Ctx, w: float, h: float, bg: String) -> void:
	var im = Spr.get_tex("bg_" + bg)
	if im:
		var s = maxf(w / im.get_width(), h / im.get_height()); var iw = im.get_width() * s; var ih = im.get_height() * s
		ctx.drawImage(im, (w - iw) / 2, (h - ih) / 2, iw, ih)
		var v = ctx.createLinearGradient(0, 0, 0, h); v.addColorStop(0, "rgba(10,8,14,.18)"); v.addColorStop(0.5, "rgba(10,8,14,0)"); v.addColorStop(1, "rgba(10,8,14,.32)")
		ctx.fillStyle = v; ctx.fillRect(0, 0, w, h); return
	var g = ctx.createLinearGradient(0, 0, 0, h); g.addColorStop(0, "#120f22"); g.addColorStop(1, "#2a2440"); ctx.fillStyle = g; ctx.fillRect(0, 0, w, h)
