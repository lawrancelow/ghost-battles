# 原生改寫：street.js（陽間街／站崗嚇人）——分段做（L3）
# 未完成、未列入 ACTIVE.txt。分段方法：run() 先載轉譯版（jsgen/street.gd）攞齊全部全局，
# 再用原生版逐段覆蓋（轉譯版入面叫 CrUI／DevFx 都係經 J.G 搵，所以覆蓋咗即刻生效），每段對照過先做下一段；
# 全部段落完成之後先拎走轉譯版、加入 ACTIVE.txt。
#   第一段：__stDC、CrUI（蠟筆面板／進度條／手寫字）  ✓
#   第二段：DevFx（設備色框、待機動畫、鬼影現身）  ✓（對照 803/0）
#   第三段：Street 資料、地盤／路線、名氣、離線收益、地圖 ← 而家
#   第四段：Turf（地盤場景、路人、Bryan 一夥、建設）
extends RefCounted

static var _tr_keep: Array = []

# ---------------- 第一段：__stDC ----------------
static func stDC(c, k, x, y, s, o) -> void:
	var nd = J.G.get("__nat_drawChar")
	if nd != null: J.cl(nd, null, [c, k, x, y, s, o if o != null else {}])
	else: J.mc(J.G.get("ART"), "drawChar", [c, k, x, y, s, o])

# ---------------- 第一段：CrUI ----------------
const CR_COL := {"bone": "217,201,168", "red": "163,48,42", "rust": "192,106,44", "violet": "138,111,176", "gold": "217,164,65"}
static func cr_hs(n: float) -> float:
	var x = sin(n * 91.7 + 13.1) * 43758.5453; return x - floor(x)
# 抖邊多邊形（seed 固定，唔會閃）
static func cr_rough(c, x: float, y: float, w: float, h: float, seed_v: float, j: float) -> void:
	var n = maxi(3, int(J.round((w + h) / 26))); var pts = []; var k = 0
	for i in n: pts.append([x + w * i / n, y, k]); k += 1
	for i in n: pts.append([x + w, y + h * i / n, k]); k += 1
	for i in n: pts.append([x + w - w * i / n, y + h, k]); k += 1
	for i in n: pts.append([x, y + h - h * i / n, k]); k += 1
	c.beginPath()
	for i in pts.size():
		var q = pts[i]; var px = q[0] + (cr_hs(seed_v + q[2]) - 0.5) * j; var py = q[1] + (cr_hs(seed_v + q[2] + 0.5) - 0.5) * j
		if i: c.lineTo(px, py)
		else: c.moveTo(px, py)
	c.closePath()
static func _o(o, k, d = null):
	var v = J.gp(o, k) if o != null else null
	return v if J.t(v) else d
# 面板：深色紙底＋斜線排線＋兩層蠟筆邊
static func cr_panel(c, x: float, y: float, w: float, h: float, o) -> void:
	var seed_v = J.num(_o(o, "seed", x * 7 + y * 3)); var ck = _o(o, "col", "bone"); var col = CR_COL[ck] if CR_COL.has(J.str(ck)) else J.gp(o, "col"); var U = J.num(_o(o, "U", 1.0))
	c.save(); cr_rough(c, x, y, w, h, seed_v, 2.2 * U); c.fillStyle = _o(o, "fill", "rgba(26,18,22,0.9)"); c.fill(); c.save(); c.clip(); c.strokeStyle = "rgba(235,215,185,0.05)"; c.lineWidth = 1
	var k = -h
	while k < w: c.beginPath(); c.moveTo(x + k, y + h); c.lineTo(x + k + h * 0.8, y); c.stroke(); k += 6 * U
	c.restore()
	c.lineJoin = "round"; c.strokeStyle = "rgba(" + J.str(col) + ",0.95)"; c.lineWidth = 2.6 * U; cr_rough(c, x, y, w, h, seed_v + 3, 2.6 * U); c.stroke()
	c.strokeStyle = "rgba(" + J.str(col) + ",0.45)"; c.lineWidth = 1.2 * U; cr_rough(c, x + 1.5 * U, y + 1.5 * U, w - 3 * U, h - 3 * U, seed_v + 9, 2.4 * U); c.stroke(); c.restore()
# 進度條：蠟筆塗色（斜紋）＋粗糙框
static func cr_bar(c, x: float, y: float, w: float, h: float, k: float, col1, col2, U0) -> void:
	var U = J.num(U0) if J.t(U0) else 1.0
	c.save(); cr_rough(c, x, y, w, h, x + y, 1.4 * U); c.fillStyle = "rgba(0,0,0,0.65)"; c.fill()
	if k > 0:
		c.save(); cr_rough(c, x, y, w * minf(1.0, k), h, x + y + 1, 1.2 * U); c.clip(); var g = c.createLinearGradient(x, 0, x + w, 0); g.addColorStop(0, col1); g.addColorStop(1, col2 if J.t(col2) else col1); c.fillStyle = g; c.fillRect(x - 2, y - 2, w + 4, h + 4)
		c.strokeStyle = "rgba(0,0,0,0.25)"; c.lineWidth = 1.2 * U
		var q = x - h
		while q < x + w: c.beginPath(); c.moveTo(q, y + h); c.lineTo(q + h, y); c.stroke(); q += 4 * U
		c.restore()
	c.strokeStyle = "rgba(217,201,168,0.7)"; c.lineWidth = 1.4 * U; cr_rough(c, x, y, w, h, x + y + 5, 1.6 * U); c.stroke(); c.restore()
# 手寫感字：黑描邊＋輕微陰影
static func cr_text(c, s, x: float, y: float, o) -> void:
	c.save(); c.font = _o(o, "font", "bold 12px sans-serif"); c.textAlign = _o(o, "align", "left"); c.lineJoin = "round"; c.lineWidth = J.num(_o(o, "lw", 3.5)); c.strokeStyle = "rgba(8,4,6,0.95)"
	c.strokeText(s, x + 1, y + 1); c.strokeText(s, x, y); c.fillStyle = _o(o, "col", "#eadbbf"); c.fillText(s, x, y); c.restore()

static func mk_crui() -> Dictionary:
	return {
		"panel": func(_t, a): cr_panel(J.arg(a, 0), J.num(J.arg(a, 1)), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.num(J.arg(a, 4)), J.arg(a, 5)); return null,
		"bar": func(_t, a): cr_bar(J.arg(a, 0), J.num(J.arg(a, 1)), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.num(J.arg(a, 4)), J.num(J.arg(a, 5)), J.arg(a, 6), J.arg(a, 7), J.arg(a, 8)); return null,
		"text": func(_t, a): cr_text(J.arg(a, 0), J.arg(a, 1), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.arg(a, 4)); return null,
		"rough": func(_t, a): cr_rough(J.arg(a, 0), J.num(J.arg(a, 1)), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.num(J.arg(a, 4)), J.num(J.arg(a, 5)), J.num(J.arg(a, 6))); return null,
		"COL": CR_COL.duplicate(),
	}

# ---------------- 第二段：DevFx（設備色框、待機動畫、鬼由設備現身）----------------
# 注意：網頁版 Math.sin 等別名（const sn = Math.sin）喺轉譯版係 null（J.G.Math 係空）——原生跟網頁版用真正 sin/cos；
# createImageData 冇 → 雜訊畫布係空白；
# shadowBlur／shadowColor／lineDashOffset 寫落 Ctx 冇效果，唔寫。
const FX_COL := {"trap": "255,74,74", "puzzle": "190,116,255", "slow": "64,228,206", "scare": "255,150,46", "aura": "196,228,255", "throw": "255,214,64"}
const FX_HEX := {"trap": "#ff4a4a", "puzzle": "#be74ff", "slow": "#40e4ce", "scare": "#ff962e", "aura": "#c4e4ff", "throw": "#ffd640"}
const FX_KEY := {"trap": ["crack", "box"], "puzzle": ["ring", "screen"], "slow": ["pool", "pond"], "scare": ["locker", "wardrobe"], "aura": ["tv", "tube"], "throw": ["basket", "cupboard"]}
const FX_DUR := 1.25
static var MK = null
static var mx = null
static var NZ = null
static var EM = null
static func sm(k: float) -> float: return 0.0 if k <= 0 else (1.0 if k >= 1 else k * k * (3 - 2 * k))
static func bk(k: float) -> float:
	k = maxf(0.0, minf(1.0, k)); var s = 2.2; return 1 + (s + 1) * pow(k - 1, 3) + s * pow(k - 1, 2)
static func outK(p) -> float:
	if p == null: return 0.0
	var q = J.num(p)
	return 0.0 if q < 0.1 else (sm((q - 0.1) / 0.26) if q < 0.36 else (1.0 if q < 0.7 else (1 - sm((q - 0.7) / 0.24) if q < 0.94 else 0.0)))
static func actK(p) -> float:
	if p == null: return 0.0
	var q = J.num(p)
	return sm(q / 0.12) if q < 0.12 else (1.0 if q < 0.8 else (1 - sm((q - 0.8) / 0.2) if q < 1 else 0.0))
static func fx_hs(n: float) -> float:
	var x = sin(n * 127.1 + 311.7) * 43758.5453; return x - floor(x)
static func fx_mk(W: float, H: float):
	if not J.t(MK): MK = J.S_document_("createElement", ["canvas"]); mx = J.mc(MK, "getContext", ["2d"])
	if J.num(J.gp(MK, "width")) < W + 2 or J.num(J.gp(MK, "height")) < H + 2:
		J.sp(MK, "width", maxf(J.num(J.gp(MK, "width")), W + 2)); J.sp(MK, "height", maxf(J.num(J.gp(MK, "height")), H + 2))
	mx.setTransform(1, 0, 0, 1, 0, 0); mx.globalCompositeOperation = "source-over"; mx.globalAlpha = 1; mx.filter = "none"; mx.clearRect(0, 0, W + 2, H + 2); return mx
static func fx_put(c, W: float, H: float) -> void: c.drawImage(MK, 0, 0, W, H, 0, 0, W, H)
static func fx_noise() -> Array:
	if NZ != null: return NZ
	NZ = []
	for n in 4:
		var cv = J.S_document_("createElement", ["canvas"]); J.sp(cv, "width", 64.0); J.sp(cv, "height", 48.0); var x = J.mc(cv, "getContext", ["2d"])
		var d = J.mc(x, "createImageData", [64.0, 48.0])   # Ctx 冇 → null（轉譯版一樣），迴圈唔行
		var L = J.num(J.gp(J.gp(d, "data"), "length"))
		var i = 0
		while i < L:
			var v = (30 + randf() * 60) if randf() < 0.5 else (170 + randf() * 85); var dd = J.gp(d, "data"); J.sp(dd, i, v); J.sp(dd, i + 1, v); J.sp(dd, i + 2, v + 8); J.sp(dd, i + 3, 255.0); i += 4
		J.mc(x, "putImageData", [d, 0.0, 0.0]); NZ.append(cv)
	return NZ
static func fx_poly(x, P: Array, W: float, H: float) -> void:
	x.beginPath()
	for j in P.size():
		if j: x.lineTo(P[j][0] * W, P[j][1] * H)
		else: x.moveTo(P[j][0] * W, P[j][1] * H)
	x.closePath()
static func fx_piece(x, im, W: float, H: float, r: Array, ax: float, ay: float, sx: float, sy: float, rot: float, dx: float, dy: float) -> void:
	var u0 = r[0]; var v0 = r[1]; var u1 = r[2]; var v1 = r[3]
	x.save(); x.translate(ax * W + dx, ay * H + dy)
	if rot: x.rotate(rot)
	x.scale(sx, sy); x.translate(-ax * W, -ay * H)
	x.drawImage(im, u0 * W, v0 * H, (u1 - u0) * W, (v1 - v0) * H, u0 * W, v0 * H, (u1 - u0) * W, (v1 - v0) * H); x.restore()
static func fx_baseExcept(x, im, W: float, H: float, rects: Array) -> void:
	x.save(); x.beginPath(); x.rect(0, 0, W, H)
	for r in rects: x.rect(r[0] * W, r[1] * H, (r[2] - r[0]) * W, (r[3] - r[1]) * H)
	x.clip(); x.drawImage(im, 0, 0); x.restore()
static func fx_stripsH(x, im, W: float, H: float, v0: float, v1: float, n: int, fn: Callable) -> void:
	var y0 = v0 * H; var hh = (v1 - v0) * H / n
	x.drawImage(im, 0, 0, W, y0, 0, 0, W, y0)
	if v1 < 1: x.drawImage(im, 0, v1 * H, W, H - v1 * H, 0, v1 * H, W, H - v1 * H)
	for j in n:
		var sy = y0 + j * hh; x.drawImage(im, 0, sy, W, hh, fn.call((sy + hh / 2) / H), sy, W, hh + 0.6)
static func fx_stripsV(x, im, W: float, H: float, n: int, fn: Callable) -> void:
	var ww = W / n
	for j in n:
		var sx = j * ww; x.drawImage(im, sx, 0, ww, H, sx, fn.call((sx + ww / 2) / W), ww + 0.6, H)
static func fx_blob(c, x: float, y: float, r: float, col: String, a: float) -> void:
	if a <= 0.004: return
	var g = c.createRadialGradient(x, y, 0, x, y, r); g.addColorStop(0, "rgba(" + col + "," + J.str(a) + ")"); g.addColorStop(1, "rgba(" + col + ",0)"); c.fillStyle = g; c.beginPath(); c.arc(x, y, r, 0, 7); c.fill()
# 通用鬼影（冇加持時用）
static func fx_shade(c, x: float, y: float, Hh: float, o: Dictionary) -> void:
	c.save(); c.globalAlpha *= 1.0 if o.get("alpha") == null else maxf(0.0, minf(1.0, J.num(o.alpha))); c.translate(x, y)
	if J.t(o.get("rot")): c.translate(0, -Hh * 0.35); c.rotate(J.num(o.rot)); c.translate(0, Hh * 0.35)
	if J.t(o.get("flip")): c.scale(-1, 1)
	var t = J.num(o.get("t")) if J.t(o.get("t")) else 0.0; var w = Hh * 0.34; var g = c.createLinearGradient(0, -Hh, 0, 0); g.addColorStop(0, "rgba(14,10,26,0.96)"); g.addColorStop(0.65, "rgba(22,14,38,0.86)"); g.addColorStop(1, "rgba(30,20,52,0)")
	c.fillStyle = g; c.beginPath(); c.moveTo(-w * 0.42, -Hh * 0.66); c.quadraticCurveTo(-w * 1.0, -Hh * 0.32, -w * 0.72 + sin(t * 5) * w * 0.08, -Hh * 0.02)
	for j in range(1, 5): c.lineTo(-w * 0.72 + j * w * 0.36, -Hh * 0.02 + sin(t * 6 + j * 1.7) * Hh * 0.05 - (j % 2) * Hh * 0.06)
	c.quadraticCurveTo(w * 1.0, -Hh * 0.32, w * 0.42, -Hh * 0.66); c.closePath(); c.fill(); c.strokeStyle = "rgba(170,140,235,0.55)"; c.lineWidth = maxf(1.0, Hh * 0.018); c.stroke()
	c.fillStyle = "rgba(14,10,26,0.97)"; c.beginPath(); c.ellipse(0, -Hh * 0.78, w * 0.44, Hh * 0.16, 0, 0, 7); c.fill(); c.stroke(); fx_blob(c, 0, -Hh * 0.62, w * 0.9, "120,90,200", 0.12)
	var rc = J.num(o.get("reach")) if J.t(o.get("reach")) else 0.0
	if rc > 0:
		c.strokeStyle = "rgba(16,11,30,0.93)"; c.lineWidth = Hh * 0.075; c.lineCap = "round"
		for s in [-1.0, 1.0]: c.beginPath(); c.moveTo(s * w * 0.36, -Hh * 0.6); c.quadraticCurveTo(s * w * (0.8 + rc * 0.3), -Hh * (0.62 + rc * 0.12), s * w * (0.6 + rc * 0.6), -Hh * (0.46 + rc * 0.36 + sin(t * 9 + s) * 0.03)); c.stroke()
	var bl = 0.15 if sin(t * 1.3 + x) > 0.97 else 1.0; fx_blob(c, -w * 0.16, -Hh * 0.79, Hh * 0.07, "160,225,255", 0.5)
	fx_blob(c, w * 0.16, -Hh * 0.79, Hh * 0.07, "160,225,255", 0.5); c.fillStyle = "rgba(225,246,255,0.98)"
	for s in [-1.0, 1.0]: c.beginPath(); c.ellipse(s * w * 0.16, -Hh * 0.79, w * 0.075, Hh * 0.022 * bl, 0, 0, 7); c.fill()
	c.restore()
static func fx_vx(k):
	var S = J.G.get("SPR"); var im = J.gp(S, k) if S != null else null
	return im if (J.t(im) and J.t(J.gp(im, "naturalWidth"))) else null
static func fx_vxDraw(c, im, x: float, y: float, Hh: float, o) -> void:
	if not J.t(im): return
	if o == null: o = {}
	var a = 1.0 if o.get("alpha") == null else J.num(o.alpha)
	if a <= 0.01: return
	var h = Hh; var w = h * J.num(J.gp(im, "naturalWidth")) / J.num(J.gp(im, "naturalHeight"))
	c.save(); c.globalAlpha *= minf(1.0, a); c.translate(x, y)
	if J.t(o.get("rot")): c.rotate(J.num(o.rot))
	c.scale((-1.0 if J.t(o.get("flip")) else 1.0) * (J.num(o.sx) if J.t(o.get("sx")) else 1.0), J.num(o.sy) if J.t(o.get("sy")) else 1.0)
	c.drawImage(im, -w * (0.5 if o.get("ax") == null else J.num(o.ax)), -h * (1.0 if o.get("ay") == null else J.num(o.ay)), w, h); c.restore()
static func fx_shadeArt(c, x: float, y: float, Hh: float, o: Dictionary, p0) -> bool:
	var A = fx_vx("vfx_ghost_rise"); var B = fx_vx("vfx_ghost_lunge"); var C = fx_vx("vfx_ghost_smoke")
	if not J.t(A) or not J.t(B) or not J.t(C): return false
	var p = 0.5 if p0 == null else J.num(p0)
	var al = 1.0 if o.get("alpha") == null else J.num(o.alpha); var fl = J.t(o.get("flip")); var H2 = Hh * 1.12; var t = J.num(o.get("t")) if J.t(o.get("t")) else 0.0
	var wA = 1.0 if p < 0.36 else (1 - sm((p - 0.36) / 0.06) if p < 0.42 else 0.0)
	var wB = 0.0 if p < 0.36 else (sm((p - 0.36) / 0.06) if p < 0.42 else (1.0 if p < 0.68 else (1 - sm((p - 0.68) / 0.06) if p < 0.74 else 0.0)))
	var wC = 0.0 if p < 0.68 else (sm((p - 0.68) / 0.06) if p < 0.74 else 1.0)
	var rise = sm(minf(1.0, p / 0.3)); var lun = sm(maxf(0.0, minf(1.0, (p - 0.36) / 0.3))); var fade = 1.0 if p < 0.74 else 1 - sm((p - 0.74) / 0.26)
	var wob = sin(t * 7) * 0.03; var sg = 1.0 if fl else -1.0
	if wA > 0: fx_vxDraw(c, A, x, y, H2 * (0.55 + 0.45 * rise), {"alpha": al * wA, "sx": 0.85 + 0.15 * rise, "rot": wob, "flip": fl})
	if wB > 0: fx_vxDraw(c, B, x + sg * Hh * 0.18 * lun, y - Hh * 0.05 * lun, H2 * (1 + 0.14 * lun), {"alpha": al * wB, "rot": sg * 0.1 * lun + wob, "flip": fl})
	if wC > 0: fx_vxDraw(c, C, x + sg * Hh * 0.2, y - Hh * 0.18 * (1 - fade), H2 * (1 + 0.25 * (1 - fade)), {"alpha": al * wC * fade, "flip": fl})
	return true
# 1. 類型色框
static func fx_frame(c, role, x0: float, y0: float, w: float, h: float, t: float, i: float, trig: float, U: float) -> void:
	var col = FX_COL.get(J.str(role))
	if col == null: return
	var br = minf(1.6, 0.62 + 0.22 * sin(t * 2.3 + i * 1.3) + trig * 0.95); var pd = 4 * U
	var R = [x0 - pd, y0 - pd, w + pd * 2, h + pd * 2, minf(w, h) * 0.2]
	c.save(); var cx = x0 + w / 2; var cy = y0 + h * 0.66; var g = c.createRadialGradient(cx, cy, 2, cx, cy, w * 0.66)
	g.addColorStop(0, "rgba(" + col + "," + J.str(0.26 * br) + ")"); g.addColorStop(1, "rgba(" + col + ",0)"); c.fillStyle = g; c.beginPath(); c.ellipse(cx, cy, w * 0.66, h * 0.4, 0, 0, 7); c.fill()
	_rr(c, R); c.fillStyle = "rgba(" + col + "," + J.str(0.08 * br) + ")"; c.fill()
	for la in [[10 * U, 0.09], [5.5 * U, 0.2], [2.2 * U, 0.78]]: c.strokeStyle = "rgba(" + col + "," + J.str(minf(1.0, la[1] * br)) + ")"; c.lineWidth = la[0]; _rr(c, R); c.stroke()
	if trig > 0.05: c.strokeStyle = "rgba(255,255,255," + J.str(0.7 * trig) + ")"; c.lineWidth = 1.5 * U; _rr(c, R); c.stroke()
	c.restore()
static func _rr(c, R: Array) -> void: c.beginPath(); c.roundRect(R[0], R[1], R[2], R[3], R[4])   # Ctx 有 roundRect（轉譯版 if (c.roundRect) 係真）
# 現身計時（唔寫入存檔）
static func fx_emerge(p, t: float):
	if EM == null: EM = JSMap.new()
	var s = EM._js_get([p])
	if s == null: s = {"fx": null, "t0": -9.0}; EM._js_set([p, s])
	var pf = J.gp(p, "fx")
	if J.t(pf) and not J.seq(pf, s.fx):
		s["fx"] = pf
		if t - J.num(s.t0) > FX_DUR * 0.85: s["t0"] = t
	var k = (t - J.num(s.t0)) / FX_DUR
	return k if (k >= 0 and k < 1) else null
static func fx_trigOf(p, t: float) -> float:
	var k = fx_emerge(p, t)
	return maxf(maxf((1 - k / 0.4) if (k != null and k < 0.4) else 0.0, 0.6 if J.t(J.gp(p, "win")) else 0.0), 0.4 if J.gp(p, "anim") != null else 0.0)

# 2＋3. 設備待機動態＋鬼現身；E = { p:現身進度 0~1 或 null, k:加持鬼 key 或 null, sc:鬼嘅世界縮放 }
static func _fxG(Z: Dictionary, lx: float, ly: float, s: float, op0: Dictionary) -> void:
	var E = Z.E
	if not J.t(E): return
	var op = {"t": Z.t, "alpha": 1.0}; op.merge(op0, true)
	if J.num(op.alpha) <= 0.01: return
	var c = Z.c; var ART = J.G.get("ART")
	if J.t(J.gp(E, "k")) and ART != null and J.t(J.gp(ART, "drawChar")):
		var o2 = {"shadow": false}; o2.merge(op, true)
		J.cl(J.G.get("__stDC"), null, [c, J.gp(E, "k"), lx, ly, J.num(J.gp(E, "sc")) * s / Z.f * 0.78, o2]); return
	if not fx_shadeArt(c, lx, ly, Z.gh * s, op, Z.p): fx_shade(c, lx, ly, Z.gh * s, op)
static func _jt(rat: float) -> float: return (randf() - 0.5) * 1.6 * rat if rat != 0 else 0.0
static func fx_draw(c, im, role, sz, dx: float, dy: float, dw: float, dh: float, t: float, i: float, E) -> void:
	var W = J.num(J.gp(im, "naturalWidth")); var H = J.num(J.gp(im, "naturalHeight")); var f = dw / W
	var kl = FX_KEY.get(J.str(role), []); var key = kl[1 if J.seq(sz, 2.0) else 0] if kl.size() else null; var sd = i * 1.7 + (0.9 if J.seq(sz, 2.0) else 0.0)
	if key == null: c.drawImage(im, dx, dy, dw, dh); return
	var p = J.gp(E, "p") if (J.t(E) and J.gp(E, "p") != null) else null; var pn = J.num(p) if p != null else 0.0
	var o = outK(p); var a = actK(p); var gh = 52 * J.num(J.gp(E, "sc")) / f if J.t(E) else H * 0.8
	var Z = {"c": c, "E": E, "p": p, "f": f, "gh": gh, "t": t}
	c.save(); c.translate(dx, dy); c.scale(f, f)
	var x
	match key:
		"crack":
			x = fx_mk(W, H); x.drawImage(im, 0, 0)
			var grip = 1 + 0.035 * (0.5 + 0.5 * sin(t * 2.4 + sd)) + (0.03 * absf(sin(t * 22)) if sin(t * 0.9 + sd) > 0.8 else 0.0) + a * 0.08
			fx_piece(x, im, W, H, [0.44, 0.36, 0.76, 0.64], 0.47, 0.6, grip, grip, -0.03 * (grip - 1) * 10, 0, 0); fx_put(c, W, H)
			c.save(); c.globalCompositeOperation = "lighter"; fx_blob(c, 0.55 * W, 0.47 * H, 0.2 * W, "255,40,30", 0.1 + 0.06 * sin(t * 3 + sd) + a * 0.35); c.restore()
			for j in 4:
				var ph = fmod(t * 0.32 + j / 4.0 + fx_hs(sd + j) * 0.2, 1.0); fx_blob(c, (0.52 + sin(ph * 5 + j) * 0.05) * W, (0.44 - ph * 0.42) * H, (0.05 + ph * 0.09) * W, "190,190,200", (1 - ph) * ph * 4 * 0.28)
			for j in 2:
				var an = t * 0.55 + j * 3.1 + sd; var lift = (0.5 + 0.5 * sin(t * 1.7 + j * 2)) * 0.14 + a * 0.2
				c.save(); c.translate((0.52 + cos(an) * 0.34) * W, (0.52 + sin(an) * 0.18 - lift) * H); c.rotate(sin(t * 2.1 + j) * 0.8); c.scale(1, 0.55 + 0.45 * absf(cos(t * 3 + j)))
				c.fillStyle = "rgba(216,196,150,0.92)"; c.fillRect(-0.05 * W, -0.028 * H, 0.1 * W, 0.056 * H); c.fillStyle = "rgba(170,40,32,0.85)"; c.fillRect(-0.016 * W, -0.016 * H, 0.032 * W, 0.032 * H); c.restore()
			if o > 0:
				var ly = 0.56 * H; c.save(); c.beginPath(); c.rect(-W, -H * 4, W * 3, H * 4 + ly); c.clip()
				_fxG(Z, 0.54 * W + sin(t * 7) * 0.01 * W, ly + gh * (1 - o) * 0.95, 1, {"pose": "strike" if o > 0.85 else "windup", "pt": o, "alpha": minf(1.0, o * 2.5), "reach": o, "rot": sin(t * 6) * 0.05 * o, "atk": o > 0.8}); c.restore()
				for j in 6:
					var k2 = fmod(pn * 3 + j / 6.0, 1.0); c.fillStyle = "rgba(150,140,130," + J.str((1 - k2) * o) + ")"; c.fillRect((0.4 + fx_hs(j) * 0.3) * W + sin(j * 3) * k2 * 30, ly - k2 * 0.3 * H, 4, 4)
		"box":
			var LID = [[0.03, 0.29], [0.13, 0.17], [0.86, 0.04], [0.92, 0.13], [0.44, 0.33], [0.4, 0.42], [0.05, 0.38]]
			var bump = pow(maxf(0.0, sin(t * 1.6 + sd)), 8); var lift = bump * 0.03 * H + a * 0.2 * H + (sin(pn * 40) * (1 - pn) * 0.02 * H if a > 0 else 0.0); var rot = -(bump * 0.04 + a * 0.22)
			x = fx_mk(W, H); x.save(); fx_poly(x, LID, W, H); x.rect(W, 0, -W, H); x.clip(); x.drawImage(im, 0, 0); x.restore()
			x.save(); fx_poly(x, LID, W, H); x.clip(); fx_poly(x, [[0.1, 0.3], [0.44, 0.31], [0.42, 0.43], [0.09, 0.41]], W, H); x.fillStyle = "rgba(10,12,9,1)"; x.fill(); x.restore()
			var EY = [[0.39, 0.47, 0.45, 0.45], [0.53, 0.5, 0.59, 0.49], [0.6, 0.35, 0.66, 0.36], [0.69, 0.44, 0.75, 0.45]]
			for j in EY.size():
				var e = EY[j]; var bl = sin(t * 0.8 + j * 2.3 + sd) > 0.93 or (a > 0 and pn < 0.15)
				if bl:
					x.fillStyle = "rgba(8,9,7,0.88)"
					for k2 in [0, 2]: x.beginPath(); x.ellipse(e[k2] * W, e[k2 + 1] * H, 0.022 * W, 0.016 * H, 0, 0, 7); x.fill()
			x.save(); fx_poly(x, LID, W, H); x.restore()
			x.save(); x.translate(0.4 * W, 0.4 * H - lift); x.rotate(rot); x.translate(-0.4 * W, -0.4 * H); fx_poly(x, LID, W, H); x.clip(); x.drawImage(im, 0, 0); x.restore(); fx_put(c, W, H)
			c.save(); c.globalCompositeOperation = "lighter"
			for j in EY.size():
				if sin(t * 0.8 + j * 2.3 + sd) > 0.93: continue
				var e = EY[j]; var gl = 0.25 + 0.15 * sin(t * 3 + j); fx_blob(c, e[0] * W, e[1] * H, 0.035 * W, "210,255,150", gl); fx_blob(c, e[2] * W, e[3] * H, 0.035 * W, "210,255,150", gl)
			c.restore()
			if o > 0:
				c.save(); c.beginPath(); c.moveTo(-W, -4 * H); c.lineTo(2 * W, -4 * H); c.lineTo(2 * W, 0.3 * H); c.lineTo(0.95 * W, 0.3 * H); c.lineTo(0.68 * W, 0.56 * H); c.lineTo(0.05 * W, 0.45 * H); c.lineTo(-W, 0.45 * H); c.closePath(); c.clip()
				var sp = bk(minf(1.0, o * 1.1)); _fxG(Z, 0.56 * W, 0.56 * H + gh * (1 - sp) * 0.9, 1, {"pose": "strike", "pt": minf(1.0, o), "alpha": minf(1.0, o * 3), "reach": o, "rot": sin(t * 9) * 0.06 * o, "atk": true}); c.restore()
		"ring":
			x = fx_mk(W, H); fx_stripsV(x, im, W, H, 18, func(u): return sin(t * 2.4 - u * 6.283 + sd) * 0.012 * H * (1 + a)); fx_put(c, W, H)
			c.save(); c.strokeStyle = "rgba(200,150,255," + J.str(0.22 + 0.1 * sin(t * 2) + a * 0.4) + ")"; c.lineWidth = 2; c.setLineDash([7, 9]); c.beginPath(); c.ellipse(0.5 * W, 0.56 * H, 0.27 * W, 0.15 * H, 0, 0, 7); c.stroke(); c.restore()
			for j in 3:
				var an = t * 0.9 + j * 2.094 + sd; c.fillStyle = "rgba(232,214,180," + J.str(0.55 + 0.3 * sin(an * 2)) + ")"; c.save(); c.translate((0.5 + cos(an) * 0.32) * W, (0.52 + sin(an) * 0.2 - 0.06) * H); c.rotate(an * 2); c.fillRect(-3, -2, 6, 4); c.restore()
			if p != null:
				var fl = maxf(0.0, 1 - absf(pn - 0.12) / 0.12); c.save(); c.globalCompositeOperation = "lighter"; fx_blob(c, 0.5 * W, 0.72 * H, 0.16 * W, "255,240,255", fl * 0.7); c.restore()
				for j in 8:
					var k2 = minf(1.0, pn * 2.2); var an = j * 0.785; c.fillStyle = "rgba(236,218,184," + J.str(1 - k2) + ")"; c.fillRect(0.5 * W + cos(an) * k2 * 0.3 * W, 0.72 * H + sin(an) * k2 * 0.2 * H - k2 * 0.1 * H, 5, 4)
				_fxG(Z, 0.5 * W, 0.93 * H, 0.55 + 0.45 * o, {"pose": "strike" if o > 0.7 else "cast", "pt": o, "alpha": minf(1.0, o * 2), "reach": o, "rot": sin(t * 8) * 0.04})
		"screen":
			if o > 0:
				var lean = sin(minf(1.0, o) * 1.57); _fxG(Z, 0.36 * W + lean * 0.06 * W, minf(0.62 * H, 0.06 * H + gh * 0.62) + gh * (1 - o) * 0.85, 1, {"pose": "cast", "pt": o, "alpha": 1.0, "rot": -0.22 * lean, "reach": o * 0.6})
			x = fx_mk(W, H); fx_stripsH(x, im, W, H, 0, 0.98, 14, func(v): return sin(t * 1.5 + sd) * (1 - v) * (0.012 + a * 0.02) * W)
			var sx = (fmod(t * 0.18 + fx_hs(sd), 1.6) - 0.3) * W
			x.save(); x.globalCompositeOperation = "source-atop"
			var g = x.createRadialGradient(sx, 0.45 * H, 2, sx, 0.45 * H, 0.16 * W); g.addColorStop(0, "rgba(10,6,16,0.55)"); g.addColorStop(1, "rgba(10,6,16,0)"); x.fillStyle = g; x.beginPath(); x.ellipse(sx, 0.45 * H, 0.11 * W, 0.3 * H, 0, 0, 7); x.fill(); x.fillStyle = "rgba(10,6,16,0.45)"; x.beginPath(); x.arc(sx, 0.2 * H, 0.045 * W, 0, 7); x.fill()
			x.restore(); fx_put(c, W, H)
		"pool", "pond":
			var pool = key == "pool"; var HA = [[0.28, 0, 0.5, 0.27], [0.64, 0, 0.88, 0.32]] if pool else null
			x = fx_mk(W, H)
			if pool:
				x.save(); x.beginPath(); x.rect(0, 0, W, H)
				for r in HA: x.rect(r[0] * W, r[1] * H, (r[2] - r[0]) * W, (r[3] - r[1]) * H)
				x.clip(); fx_stripsH(x, im, W, H, 0.3, 1, 16, func(v): return sin(t * 2.2 + v * 34 + sd) * 0.006 * W); x.restore()
				for j in HA.size():
					var r = HA[j]; var ph = fmod(t * 0.22 + j * 0.5 + fx_hs(sd + j), 1.0)
					var dn = (0.0 if ph < 0.5 else (sm((ph - 0.5) / 0.15) if ph < 0.65 else (1.0 if ph < 0.85 else 1 - sm((ph - 0.85) / 0.15)))) * (0.75 + a * 0.25)
					x.save(); x.beginPath(); x.rect(r[0] * W, -H, (r[2] - r[0]) * W, H + r[3] * H); x.clip(); x.drawImage(im, r[0] * W, 0, (r[2] - r[0]) * W, r[3] * H + 0.06 * H, r[0] * W + sin(t * 3 + j) * 1.2, dn * r[3] * H * 1.05, (r[2] - r[0]) * W, r[3] * H + 0.06 * H); x.restore()
			else:
				fx_stripsH(x, im, W, H, 0.05, 0.98, 18, func(v): return sin(t * 2 + v * 30 + sd) * 0.006 * W)
				fx_piece(x, im, W, H, [0.56, 0.2, 0.76, 0.46], 0.68, 0.44, 1 + 0.04 * (0.5 + 0.5 * sin(t * 2.2 + sd)), 1 + 0.05 * (0.5 + 0.5 * sin(t * 2.2 + sd)), sin(t * 1.4) * 0.03, 0, 0)
				fx_piece(x, im, W, H, [0.32, 0.46, 0.52, 0.72], 0.4, 0.7, 1 + 0.04 * (0.5 + 0.5 * sin(t * 2.6 + sd + 2)), 1 + 0.05 * (0.5 + 0.5 * sin(t * 2.6 + sd + 2)), sin(t * 1.1 + 1) * 0.03, 0, 0)
			fx_put(c, W, H)
			var RP = [[0.39, 0.3], [0.76, 0.35], [0.55, 0.62]] if pool else [[0.68, 0.44], [0.42, 0.7], [0.62, 0.62]]
			c.save()
			for j in RP.size():
				var q = RP[j]
				for n in 2:
					var ph = fmod(t * 0.6 + j * 0.37 + n * 0.5, 1.0); var rr = 0.03 + ph * 0.12; c.strokeStyle = "rgba(150,230,225," + J.str(0.45 * (1 - ph)) + ")"; c.lineWidth = 1.5; c.beginPath(); c.ellipse(q[0] * W, q[1] * H, rr * W, rr * W * 0.38, 0, 0, 7); c.stroke()
			c.restore()
			if p != null:
				var cx2 = (0.55 if pool else 0.5) * W; var ly = (0.6 if pool else 0.62) * H
				for n in 3:
					var ph = fmod(minf(1.0, pn * 1.5 + n * 0.2), 1.0); c.strokeStyle = "rgba(160,240,235," + J.str(0.8 * (1 - ph)) + ")"; c.lineWidth = 2.5; c.beginPath(); c.ellipse(cx2, ly, (0.06 + ph * 0.3) * W, (0.06 + ph * 0.3) * W * 0.36, 0, 0, 7); c.stroke()
				if o > 0:
					c.save(); c.beginPath(); c.rect(-W, -4 * H, 3 * W, 4 * H + ly); c.clip(); _fxG(Z, cx2, ly + gh * (1 - o) * 0.95, 1, {"pose": "strike" if o > 0.8 else "cast", "pt": o, "alpha": minf(1.0, o * 2), "reach": o, "rot": sin(t * 4) * 0.05}); c.restore()
					for j in 7:
						var k2 = fmod(pn * 2.5 + j / 7.0, 1.0); c.fillStyle = "rgba(170,235,230," + J.str((1 - k2) * o) + ")"; c.beginPath(); c.arc(cx2 + (fx_hs(j + 3) - 0.5) * 0.3 * W, ly - sin(k2 * 3.14) * 0.22 * H, 2.5, 0, 7); c.fill()
		"locker":
			var DR = [0.585, 0.06, 0.84, 0.955]; var hx = 0.84 * W; var idle = 0.06 + 0.07 * (0.5 + 0.5 * sin(t * 0.9 + sd)) + (0.12 if sin(t * 0.37 + sd) > 0.85 else 0.0)
			var op = minf(0.9, idle + a * 0.85 + (sin(pn * 60) * 0.05 if (a > 0 and pn < 0.25) else 0.0))
			x = fx_mk(W, H); fx_baseExcept(x, im, W, H, [DR])
			x.fillStyle = "rgb(8,7,9)"; x.fillRect(DR[0] * W - 1, (DR[1] + 0.025) * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1] - 0.05) * H)
			var ex = 0.62 * W + (op - 0.1) * 0.06 * W; var ey = 0.41 * H; var bl = 0.15 if sin(t * 0.7 + sd) > 0.95 else 1.0; var lk = sin(t * 0.9 + sd * 2) * 0.012 * W
			if o <= 0:
				x.fillStyle = "rgba(235,225,200,0.95)"; x.beginPath(); x.ellipse(ex, ey, 0.03 * W, 0.016 * H * bl, 0, 0, 7); x.fill(); x.fillStyle = "rgb(30,10,8)"; x.beginPath(); x.arc(ex + lk, ey, 0.012 * W * minf(1.0, bl * 2), 0, 7); x.fill(); x.fillStyle = "rgba(255,90,60,0.9)"; x.beginPath(); x.arc(ex + lk, ey, 0.005 * W, 0, 7); x.fill()
			fx_put(c, W, H)
			if o > 0:
				var fall = sm(minf(1.0, o * 1.2)); _fxG(Z, 0.56 * W + fall * 0.05 * W, 0.93 * H + fall * 0.05 * H, 0.85 + 0.2 * o, {"pose": "strike" if o > 0.6 else "windup", "pt": o, "alpha": minf(1.0, o * 3), "rot": -fall * 0.3 + sin(t * 10) * 0.04, "reach": o, "atk": true})
			c.save(); c.translate(hx, 0); c.scale(1 - op, 1); c.translate(-hx, 0); c.drawImage(im, DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H, DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H)
			c.fillStyle = "rgba(0,0,0," + J.str(op * 0.45) + ")"; c.fillRect(DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H); c.restore()
		"wardrobe":
			var DR = [0.495, 0.135, 0.805, 0.83]; var hx = 0.805 * W; var shk = (sin(t * 40) * 0.8 if sin(t * 0.6 + sd) > 0.82 else 0.0) + (sin(t * 50) * 1.5 if (a > 0 and pn < 0.2) else 0.0)
			var op = sm(minf(1.0, a * 1.0)) * 0.55 * minf(1.0, pn * 2.2)
			x = fx_mk(W, H)
			if op > 0.01: fx_baseExcept(x, im, W, H, [DR]); x.fillStyle = "rgb(12,7,5)"; x.fillRect(DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H)
			else: x.drawImage(im, 0, 0)
			fx_put(c, W, H)
			if o > 0: c.save(); c.beginPath(); c.rect(DR[0] * W, -2 * H, (DR[2] - DR[0]) * W, 2 * H + DR[3] * H); c.clip(); _fxG(Z, 0.6 * W, 0.9 * H, 1, {"pose": "cast", "pt": o, "alpha": 1.0, "rot": -0.15 * o, "reach": o * 0.7, "flip": true}); c.restore()
			c.save(); c.translate(hx + shk, 0); c.scale(1 - op, 1); c.translate(-hx, 0); c.drawImage(im, DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H, DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H)
			if op > 0.01: c.fillStyle = "rgba(0,0,0," + J.str(op * 0.4) + ")"; c.fillRect(DR[0] * W, DR[1] * H, (DR[2] - DR[0]) * W, (DR[3] - DR[1]) * H)
			c.restore()
			var gl = 0.35 + 0.3 * (0.5 + 0.5 * sin(t * 2.2 + sd)) + a * 0.5; c.save(); c.globalCompositeOperation = "lighter"; c.lineCap = "round"
			var CL = [[[0.4, 0.27], [0.25, 0.55]], [[0.76, 0.25], [0.6, 0.53]]]
			for j in CL.size():
				if j == 1 and op > 0.05: continue
				var L = CL[j]
				for n in 3:
					var ox = (n - 1) * 0.045 * W; var sk = shk if j else 0.0; c.strokeStyle = "rgba(255," + J.str(110 + n * 20) + ",60," + J.str(gl * 0.55) + ")"; c.lineWidth = 5; c.beginPath(); c.moveTo(L[0][0] * W + ox + sk, L[0][1] * H + n * 4); c.lineTo(L[1][0] * W + ox + sk, L[1][1] * H + n * 4); c.stroke(); c.strokeStyle = "rgba(255,200,150," + J.str(gl * 0.5) + ")"; c.lineWidth = 1.5; c.stroke()
			c.restore()
		"tv":
			var SC = [0.17, 0.33, 0.67, 0.73]; var NZs = fx_noise(); var nz = NZs[int(floor(t * 18)) % 4]; var face = (1 if sin(t * 0.45 + sd) > 0.94 else 0) + (1 if (p != null and pn < 0.12) else 0)
			x = fx_mk(W, H); x.drawImage(im, 0, 0)
			x.save(); x.beginPath(); x.rect(SC[0] * W, SC[1] * H, (SC[2] - SC[0]) * W, (SC[3] - SC[1]) * H); x.clip()
			x.globalAlpha = 0.42 + a * 0.4; x.drawImage(nz, fmod(t * 37, 1.0) * -10, fmod(t * 53, 1.0) * -8, (SC[2] - SC[0]) * W + 12, (SC[3] - SC[1]) * H + 10); x.globalAlpha = 1; x.translate(SC[0] * W, SC[1] * H)
			var by = fmod(t * 0.5 + sd, 1.0) * (SC[3] - SC[1]) * H; x.fillStyle = "rgba(220,240,255,0.16)"; x.fillRect(0, by, W, 0.04 * H)
			if face:
				var fx = (SC[2] - SC[0]) * W / 2 + sin(t * 40) * 2; var fy = (SC[3] - SC[1]) * H * 0.48; x.globalAlpha = 0.55; x.fillStyle = "rgba(225,232,236,1)"; x.beginPath(); x.ellipse(fx, fy, 0.09 * W, 0.12 * H, 0, 0, 7); x.fill(); x.fillStyle = "rgba(10,10,14,1)"
				x.beginPath(); x.ellipse(fx - 0.035 * W, fy - 0.02 * H, 0.016 * W, 0.022 * H, 0, 0, 7); x.ellipse(fx + 0.035 * W, fy - 0.02 * H, 0.016 * W, 0.022 * H, 0, 0, 7); x.fill(); x.beginPath(); x.ellipse(fx, fy + 0.06 * H, 0.02 * W, 0.03 * H, 0, 0, 7); x.fill()
			x.restore(); fx_put(c, W, H)
			c.save(); c.globalCompositeOperation = "lighter"; fx_blob(c, 0.42 * W, 0.53 * H, 0.32 * W, "170,210,255", 0.08 + 0.05 * sin(t * 17) + a * 0.2); c.restore()
			for j in 3:
				var ph = fmod(t * 0.25 + j / 3.0 + fx_hs(sd + j) * 0.3, 1.0); fx_blob(c, (0.5 + sin(ph * 4 + j) * 0.12) * W, (0.8 + ph * 0.12) * H, (0.06 + ph * 0.06) * W, "200,240,240", (1 - ph) * 0.22)
			if o > 0:
				var inS = pn < 0.42; var q = minf(1.0, pn / 0.42) if pn < 0.42 else 1.0
				c.save()
				if inS: c.beginPath(); c.rect(SC[0] * W, SC[1] * H, (SC[2] - SC[0]) * W, (SC[3] - SC[1]) * H); c.clip()
				var s2 = (0.3 + 0.12 * q) if inS else (0.42 + 0.58 * minf(1.0, (pn - 0.42) / 0.2) * o); var gx = 0.42 * W; var gy = (SC[3] - 0.02) * H if inS else SC[3] * H + (0.24 * H) * minf(1.0, (pn - 0.42) / 0.2) * o
				_fxG(Z, gx, gy, s2, {"pose": "cast" if inS else "strike", "pt": o, "alpha": q if inS else maxf(0.15, o), "rot": 0.0 if inS else 0.5 * o, "reach": o, "atk": not inS}); c.restore()
		"tube":
			var f1 = ((0.25 if int(floor(t * 14)) % 2 else 1.0) if sin(t * 0.7 + sd) > 0.9 else 1.0)
			var f2 = 0.04 if (p != null and pn > 0.06 and pn < 0.34) else (((0.3 if int(floor(t * 18)) % 2 else 1.0)) if (p != null and pn < 0.5) else 1.0)
			var fl = f1 * f2
			x = fx_mk(W, H); fx_stripsH(x, im, W, H, 0.44, 1, 14, func(v): return sin(t * 1.6 - v * 9 + sd) * 0.012 * W * (v - 0.4) * 2)
			if fl < 1: x.save(); x.globalCompositeOperation = "source-atop"; x.fillStyle = "rgba(8,10,14," + J.str((1 - fl) * 0.8) + ")"; x.fillRect(0.18 * W, 0.17 * H, 0.74 * W, 0.27 * H); x.restore()
			fx_put(c, W, H)
			c.save(); c.globalCompositeOperation = "lighter"
			for ty in [0.245, 0.37]: fx_blob(c, 0.55 * W, ty * H, 0.36 * W, "200,255,240", 0.13 * fl + 0.03 * sin(t * 30) * fl)
			c.restore()
			for j in 4:
				var ph = fmod(t * 0.2 + j / 4.0 + fx_hs(sd + j) * 0.2, 1.0); fx_blob(c, (0.3 + j * 0.15 + sin(ph * 3 + j) * 0.06) * W, (0.48 + ph * 0.45) * H, (0.07 + ph * 0.07) * W, "210,245,240", (1 - ph) * ph * 4 * 0.2)
			if p != null and pn > 0.06 and pn < 0.34: c.save(); c.globalAlpha = 0.55 * minf(1.0, (pn - 0.06) * 10); fx_blob(c, 0.5 * W, 0.6 * H, 0.8 * W, "0,0,6", 0.7); c.restore()
			if o > 0: _fxG(Z, 0.52 * W, 1.04 * H, 1, {"pose": "strike" if o > 0.7 else "cast", "pt": o, "alpha": (0.35 if pn < 0.34 else 1.0) * minf(1.0, o * 1.6) * (0.5 if (fl < 0.5 and pn > 0.34) else 1.0), "reach": o * 0.8})
		"basket", "cupboard":
			var bas = key == "basket"
			if bas and o > 0: _fxG(Z, 0.48 * W, 0.62 * H - o * 0.1 * H, 1, {"pose": "cast", "pt": o, "alpha": o, "reach": o})
			var rat = (1.0 if sin(t * 0.8 + sd) > 0.85 else 0.0) + a * 1.5
			x = fx_mk(W, H)
			if bas:
				fx_baseExcept(x, im, W, H, [[0.43, 0, 0.77, 0.25]]); var j1 = _jt(rat); var j2 = _jt(rat); var j3 = _jt(rat)
				fx_piece(x, im, W, H, [0.16, 0.35, 0.8, 0.6], 0.48, 0.6, 1.01, 1.01, 0, j1, j2 - absf(j3)); fx_put(c, W, H)
				var bob = sin(t * 1.8 + sd) * 0.03 * H - a * 0.22 * H - (sin(minf(1.0, pn) * 3.14) * 0.05 * H if p != null else 0.0); c.save(); c.translate(0.6 * W, 0.12 * H + bob); c.rotate(sin(t * 1.3 + sd) * 0.08 + a * sin(t * 9) * 0.25); c.translate(-0.6 * W, -0.12 * H); c.drawImage(im, 0.43 * W, 0, 0.34 * W, 0.25 * H, 0.43 * W, 0, 0.34 * W, 0.25 * H); c.restore()
			else:
				var DG = [0.14, 0.11, 0.42, 0.63]; var hx = 0.15 * W; var dop = minf(0.6, (0.08 if sin(t * 0.5 + sd) > 0.88 else 0.0) + a * 0.55)
				var FLY = a > 0.02
				if dop > 0.01 or FLY:
					fx_baseExcept(x, im, W, H, [DG, [0.65, 0.11, 0.84, 0.31], [0.71, 0.35, 0.99, 0.57]] if FLY else [DG]); x.fillStyle = "rgb(16,12,9)"
					if dop > 0.01: x.fillRect(DG[0] * W, DG[1] * H, (DG[2] - DG[0]) * W, (DG[3] - DG[1]) * H)
					if FLY: x.fillRect(0.65 * W, 0.11 * H, 0.19 * W, 0.2 * H); x.fillRect(0.71 * W, 0.35 * H, 0.14 * W, 0.22 * H)
				else: x.drawImage(im, 0, 0)
				var a1 = _jt(rat); var a2 = _jt(rat); fx_piece(x, im, W, H, [0.41, 0.19, 0.56, 0.34], 0.48, 0.33, 1.03, 1.03, 0, a1, a2)
				var b1 = _jt(rat); var b2 = _jt(rat); fx_piece(x, im, W, H, [0.44, 0.47, 0.67, 0.63], 0.55, 0.62, 1.03, 1.03, 0, b1, b2); fx_put(c, W, H)
				if o > 0: _fxG(Z, 0.5 * W, 1.0 * H, 1, {"pose": "cast", "pt": o, "alpha": o * 0.95, "reach": o})
				c.save(); c.translate(hx, 0); c.scale(1 - dop, 1); c.translate(-hx, 0); c.drawImage(im, DG[0] * W, DG[1] * H, (DG[2] - DG[0]) * W, (DG[3] - DG[1]) * H, DG[0] * W, DG[1] * H, (DG[2] - DG[0]) * W, (DG[3] - DG[1]) * H); c.restore()
				var RR = [[0.65, 0.11, 0.84, 0.31, 0.74, 0.2, 0.0], [0.71, 0.35, 0.99, 0.57, 0.85, 0.46, 1.6]]
				for j in 2:
					var r = RR[j]; var bob = sin(t * 1.7 + sd + r[6]) * 0.02 * H - a * (0.16 + j * 0.06) * H
					c.save(); c.translate(r[4] * W, r[5] * H + bob); c.rotate(sin(t * 1.2 + r[6]) * 0.07 + a * sin(t * 8 + j) * 0.3); c.scale(1.04, 1.04); c.translate(-r[4] * W, -r[5] * H); c.drawImage(im, r[0] * W, r[1] * H, (r[2] - r[0]) * W, (r[3] - r[1]) * H, r[0] * W, r[1] * H, (r[2] - r[0]) * W, (r[3] - r[1]) * H); c.restore()
			if p != null and pn < 0.85:
				for j in 4:
					var k2 = minf(1.0, pn * 1.6); var sx = ((0.3 + j * 0.13) if bas else (0.45 + j * 0.08)) * W; var sy = (0.45 if bas else 0.4) * H - sin(k2 * 2.6) * (0.3 + fx_hs(j) * 0.2) * H
					c.save(); c.translate(sx + (j - 1.5) * k2 * 18, sy); c.rotate(k2 * (j + 1) * 3); c.fillStyle = "rgba(236,226,204,0.95)"; c.strokeStyle = "rgba(60,80,120,0.9)"; c.lineWidth = 1.5; c.beginPath(); c.ellipse(0, 0, 0.05 * W, 0.022 * H, 0, 0, 7); c.fill(); c.stroke(); c.restore()
			for j in 2:
				var ph = fmod(t * 0.3 + j / 2.0, 1.0); fx_blob(c, (0.55 if bas else 0.75) * W + sin(ph * 6 + j) * 0.06 * W, ((0.3 if bas else 0.25) - ph * 0.25) * H, (0.04 + ph * 0.05) * W, "170,240,220", (1 - ph) * ph * 4 * 0.22)
	c.restore()

static func mk_devfx() -> Dictionary:
	return {"COL": FX_COL.duplicate(), "HEX": FX_HEX.duplicate(), "KEY": FX_KEY.duplicate(true), "DUR": FX_DUR,
		"frame": func(_t, a): fx_frame(J.arg(a, 0), J.arg(a, 1), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.num(J.arg(a, 4)), J.num(J.arg(a, 5)), J.num(J.arg(a, 6)), J.num(J.arg(a, 7)), J.num(J.arg(a, 8)), J.num(J.arg(a, 9))); return null,
		"draw": func(_t, a): fx_draw(J.arg(a, 0), J.arg(a, 1), J.arg(a, 2), J.arg(a, 3), J.num(J.arg(a, 4)), J.num(J.arg(a, 5)), J.num(J.arg(a, 6)), J.num(J.arg(a, 7)), J.num(J.arg(a, 8)), J.num(J.arg(a, 9)), J.arg(a, 10)); return null,
		"emerge": func(_t, a): return fx_emerge(J.arg(a, 0), J.num(J.arg(a, 1))),
		"trigOf": func(_t, a): return fx_trigOf(J.arg(a, 0), J.num(J.arg(a, 1))),
		"shade": func(_t, a): fx_shade(J.arg(a, 0), J.num(J.arg(a, 1)), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.arg(a, 4)); return null,
		"shadeArt": func(_t, a): return fx_shadeArt(J.arg(a, 0), J.num(J.arg(a, 1)), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.arg(a, 4), J.arg(a, 5)),
		"vx": func(_t, a): return fx_vx(J.arg(a, 0)),
		"vxDraw": func(_t, a): fx_vxDraw(J.arg(a, 0), J.arg(a, 1), J.num(J.arg(a, 2)), J.num(J.arg(a, 3)), J.num(J.arg(a, 4)), J.arg(a, 5)); return null,
	}

# ---------------- 第三段：Street 資料、地盤／路線、名氣、離線收益 ----------------
# 數據（KIND、DEV、SQUAD、ELITE、BSK、LAYOUT、OG、ROLE、DATA4、PANO、PEOPLE、CREW、SITES…）由 data/nat/street.json 讀
# （由 street.js 第 257–592 行嘅字面常數用 node 輸出；改原 JS 之後要重新輸出）。
# 行為跟 tools/jsgd/patches.js 打過補丁嘅版本（__nat_stStreet／__nat_stStreetEnd、_n 匯出）。
static var D: Dictionary = {}
static var SQ: Dictionary = {}       # Street 匯出物件（Turf 未改寫之前用轉譯版）
static var _added: Dictionary = {}
static func G(n: String): return J.G.get(n)
static func has(n: String) -> bool: return J.typeof_(J.G.get(n)) != "undefined"
static func S_(): return J.G.get("S")
static func T(yue, zh) -> String:
	var y = J.str(yue)
	if has("LANG") and not _added.has(y): J.mc(G("LANG"), "add", [{y: zh}]); _added[y] = true
	var Wn = G("window")
	if Wn != null and J.t(J.gp(Wn, "L")): return J.str(DB.N(J.str(J.S_window_("L", [y]))))
	return J.str(DB.N(y))
static func now_ms() -> float: return J.num(J.S_Date_("now", []))
# [i18n] 整句模板：原本 T(已代入數值嘅成句)，或者 T(碎片)＋數值＋T(碎片)。繁中／粵語拼出嚟同改前一樣；外語查整句模板
const I18 = preload("res://native/tower_i18n.gd")
# （叫 TT：抽字工具 extract.py 認得 TT("粵", "中", …) 係一對，key 用中文）；frag＝true：原本係碎片拼接（數值唔經 N()）
static func TT(yue: String, zh: String, a: Dictionary, frag := false) -> String:
	if not I18.xl(): return I18.fill(T(yue, zh), a) if frag else T(I18.fill(yue, a), I18.fill(zh, a))
	return I18.fx(zh, T(yue, zh), a)
# 崗位名（內部「牆位3」／「路位3」）：顯示時按語言出
static func posN(spot) -> String:
	var s = J.str(J.gp(spot, "n"))
	if not I18.xl(): return s
	# 「牆位」「路位」用 \u 寫、獨立一行（唔好畀 extract.py 將佢哋標成 internal_cmp）
	var pre = s.substr(0, 2); var isW = pre == "\u7246\u4f4d"; var auto = s.length() >= 3 and s.substr(2).is_valid_int() and (isW or pre == "\u8def\u4f4d")
	if auto: return I18.F("牆位{n}" if isW else "路位{n}", {"n": s.substr(2)})   # 自動生成嘅格名
	return I18.S(s)   # 地圖資料嘅格名（茶水間牆…）
static func pick(a: Array):
	var r = randf()
	return a[int(floor(r * a.size()))] if a.size() else null
static func load_data() -> void:
	if D.size(): return
	var f = FileAccess.open("res://data/nat/street.json", FileAccess.READ)
	D = JSON.parse_string(f.get_as_text())

static func hpMul(lv: float) -> float:
	var P = [[1.0, 1.0], [10.0, 2.55], [24.0, 11.6], [50.0, 198.0]]
	for i in P.size() - 1:
		if lv <= P[i + 1][0]:
			var a = P[i][0]; var va = P[i][1]; var b = P[i + 1][0]; var vb = P[i + 1][1]
			return va * pow(vb / va, (lv - a) / (b - a))
	return 198.0 * pow(1.12, lv - 50)
static func coinOf(lv: float, cap: float) -> float:
	return J.round(13 * pow(1.035, (cap + (lv - cap) * J.num(D.HOT.overRwd) if lv > cap else lv) - 1))
static func _tbl(A: Array, d: float, gr: float) -> float:
	if d < A.size(): return J.num(J.gp(A, maxf(1.0, d)))
	return J.num(A[A.size() - 1]) * pow(gr, d - A.size() + 1)
static func hpP(d: float) -> float: return _tbl(D.HPP, d, 1.096)
static func coP(d: float) -> float: return _tbl(D.COP, d, 1.035)
static func bsk(k): var b = D.BSK.get(J.str(k)); return b if b != null else D.BSK["_"]
static func _grow(g) -> float: return J.num(J.mc(G("GP"), "grow", [g])) if J.t(g) else 1.0
static func bossK(g) -> float:
	var q = _grow(g); return 1 + 4.5 * (q - 1) if q <= 4.0 / 3 else 2.5 + 2 * (q - 4.0 / 3)
static func bossDmg(g) -> float: return J.num(D.BOSS_DMG) * bossK(g)
static func bossCD(g) -> float: return J.num(D.BOSS_CD) / sqrt(_grow(g))
static func staffOf(g, named) -> Dictionary:
	var m = J.num(J.mc(G("GP"), "mul", [g])); var nm = 1.15 if J.t(named) else 1.0; var a = 1 + 0.3 * pow(m, 1.5)
	return {"atk": a * nm, "hp": a * nm, "cd": pow(0.9, m) * (0.89 if J.t(named) else 1.0), "named": 1.0 if J.t(named) else 0.0, "m": m, "pw": J.mc(G("GP"), "pow", [g])}
static func staffTxt(M) -> String:
	var a = {"atk": J.str(J.mc(J.gp(M, "atk"), "toFixed", [2.0])), "cd": J.str(J.mc(J.gp(M, "cd"), "toFixed", [2.0]))}
	return TT("驚嚇 ×{atk}・回靈 ×{cd}", "驚嚇 ×{atk}・回靈 ×{cd}", a)

# ---- 地盤佈局 ----
static func layGet(k):
	var ks = J.str(k)
	return gridLay(ks) if J.t(D.OG.get(ks)) else D.LAYOUT.get(ks)
static func layOf(def, room):
	var rs = J.gp(def, "rooms"); var ri = room if J.t(room) else 0.0
	var k = J.gp(J.gp(rs, ri), "lay") if (J.t(rs) and J.t(J.gp(rs, ri))) else J.gp(def, "lay")
	return layGet(k if J.t(k) else "lobby")
static func gridLay(key: String):
	var Gd = D.OG[key]
	if J.t(Gd.get("lay")): return Gd.lay
	var cw = 1.0 / 6; var ch = 0.1; var x0 = 0.0; var y0 = 0.0
	var at = func(cx: float, cy: float) -> Array: return [x0 + (cx + 0.5) * cw, y0 + (cy + 0.5) * ch]
	var data: String = Gd.data
	var ty = func(cx: float, cy: float) -> float: return 0.0 if (cx < 0 or cy < 0 or cx > 5 or cy > 9) else float(data[int(cy) * 6 + int(cx)].to_int())
	var walk = func(cx, cy) -> bool: var v = ty.call(cx, cy); return v == 3.0 or v == 4.0
	var sx = J.num(Gd.start[0]); var sy = J.num(Gd.start[1]); var ex = J.num(Gd.exit[0]); var ey = J.num(Gd.exit[1])
	var kf = func(x, y) -> String: return J.str(x) + "," + J.str(y)
	var prev = {}; var q = [[sx, sy]]; prev[kf.call(sx, sy)] = null
	while q.size():
		var c0 = q.pop_front(); var x = c0[0]; var y = c0[1]
		if x == ex and y == ey: break
		for dd in [[0, -1], [1, 0], [0, 1], [-1, 0]]:
			var nx = x + dd[0]; var ny = y + dd[1]
			if walk.call(nx, ny) and not prev.has(kf.call(nx, ny)): prev[kf.call(nx, ny)] = [x, y]; q.append([nx, ny])
	var cells = []; var c = [ex, ey]
	while c != null: cells.push_front(c); c = prev.get(kf.call(c[0], c[1]))
	var path = []
	for cc in cells: path.append(at.call(cc[0], cc[1]))
	var s0 = at.call(sx + J.num(Gd.start[2]) * 0.9, sy + J.num(Gd.start[3]) * 0.9); var e0 = at.call(ex + J.num(Gd.exit[2]) * 0.9, ey + J.num(Gd.exit[3]) * 0.9)
	path.push_front(s0); path.append(e0)
	var posts = []; var ni = 0
	for y in 10:
		for x in 6:
			var t = ty.call(x, y)
			if t == 2.0 or t == 4.0:
				var pp = at.call(x, y); ni += 1
				posts.append({"x": pp[0], "y": pp[1], "h": 1.0 if t == 2.0 else 0.0, "n": ("牆位" if t == 2.0 else "路位") + str(ni), "cell": [float(x), float(y)]})
	Gd["lay"] = {"bg": Gd.bg, "path": path, "posts": posts, "grid": {"cw": cw, "ch": ch, "x0": x0, "y0": y0, "ty": func(_t, a): return ty.call(J.num(J.arg(a, 0)), J.num(J.arg(a, 1)))}, "max": Gd.max}
	return Gd.lay

static func _d2(a, b) -> float: var dx = J.num(a[0]) - J.num(b[0]); var dy = (J.num(a[1]) - J.num(b[1])) * 1.5; return sqrt(dx * dx + dy * dy)
# 穩定排序（JS Array.sort 係穩定嘅；Godot sort_custom 唔係）
static func _ssort(a: Array, key: Callable) -> Array:
	var o = a.duplicate()
	for i in range(1, o.size()):
		var v = o[i]; var kv = key.call(v); var j = i - 1
		while j >= 0 and key.call(o[j]) > kv: o[j + 1] = o[j]; j -= 1
		o[j + 1] = v
	return o
static func floorGraph(F: Array, block: Array, dL: float, dR: float, entry) -> Dictionary:
	var gx = 0.055; var gy = 0.0367
	var B2 = []
	for r in block: B2.append([J.num(r[0]) - 0.035, J.num(r[1]) - 0.025, J.num(r[2]) + 0.035, J.num(r[3]) + 0.025])
	var inF = func(x: float, y: float) -> bool:
		var inn = false
		for r in F:
			if x >= J.num(r[0]) and x <= J.num(r[2]) and y >= J.num(r[1]) and y <= J.num(r[3]): inn = true; break
		if not inn: return false
		for r in B2:
			if x > r[0] and x < r[2] and y > r[1] and y < r[3]: return false
		return true
	var nodes = {}; var adj = {}
	var i = 0
	while (i + 0.5) * gx < 1:
		var j = 0
		while (j + 0.5) * gy < 1:
			var x = (i + 0.5) * gx; var y = (j + 0.5) * gy
			if inF.call(x, y): nodes["g%d_%d" % [i, j]] = [x, y]
			j += 1
		i += 1
	nodes["E"] = entry if J.t(entry) else [0.0, dL]; nodes["X"] = [1.0, dR]
	var ks = nodes.keys()
	for a in ks: adj[a] = []
	for ii in ks.size():
		for jj in range(ii + 1, ks.size()):
			var a = ks[ii]; var b = ks[jj]; var A = nodes[a]; var B = nodes[b]; var door = a == "E" or a == "X" or b == "E" or b == "X"; var dd = _d2(A, B)
			if dd < (0.075 if door else 0.079) and (door or inF.call((J.num(A[0]) + J.num(B[0])) / 2, (J.num(A[1]) + J.num(B[1])) / 2)): adj[a].append(b); adj[b].append(a)
	var dist = {"X": 0.0}; var q = ["X"]
	while q.size():
		q = _ssort(q, func(k): return dist[k])
		var a = q.pop_front()
		for b in adj[a]:
			var nd = dist[a] + _d2(nodes[a], nodes[b])
			if not dist.has(b) or nd < dist[b] - 1e-9: dist[b] = nd; q.append(b)
	var edges = {}
	for a in ks:
		if a == "X" or not dist.has(a): continue
		var nx = []
		for b in adj[a]:
			if dist.has(b) and dist[b] < dist[a] - 0.025: nx.append(b)
		nx = _ssort(nx, func(k): return dist[k])
		if nx.size(): edges[a] = [nx[0]] + nx if nx.size() > 1 else nx
	var seen = {"E": true}; var stk = ["E"]
	while stk.size():
		var a = stk.pop_back()
		for b in edges.get(a, []):
			if not seen.has(b): seen[b] = true; stk.append(b)
	for k in ks:
		if not seen.has(k): nodes.erase(k); edges.erase(k)
	return {"nodes": nodes, "edges": edges, "dist": dist}
static func procSpec(P) -> Dictionary:
	var dL = J.num(J.gp(P, "dL")); var dR = J.num(J.gp(P, "dR")); var a = minf(dL, 0.5); var b = maxf(dL, 0.5); var c = minf(dR, 0.5); var d = maxf(dR, 0.5)
	var F = [[0.0, dL - 0.07, 0.32, dL + 0.07], [0.18, a - 0.07, 0.32, b + 0.07], [0.18, 0.26, 0.82, 0.74], [0.68, c - 0.07, 0.82, d + 0.07], [0.68, dR - 0.07, 1.0, dR + 0.07]]
	var Sd = [[0.40, 0.43, 0.60, 0.57]]
	var props = [{"k": "boxes", "t": "s", "x0": 0.24, "y0": 0.62, "x1": 0.32, "y1": 0.67}, {"k": "puddle", "t": "p", "x0": 0.70, "y0": 0.48, "x1": 0.78, "y1": 0.52}, {"k": "wire", "t": "e", "x0": 0.72, "y0": 0.29, "x1": 0.78, "y1": 0.32}, {"k": "cart", "t": "s", "x0": 0.66, "y0": 0.64, "x1": 0.75, "y1": 0.69}]
	var slots = [{"n": "上牆燈箱", "x": 0.38, "y": 0.235, "h": 1.0, "s": 1.0}, {"n": "上牆喉管", "x": 0.62, "y": 0.235, "h": 1.0, "s": 1.0}, {"n": "下牆凹位", "x": 0.5, "y": 0.765, "h": 1.0, "s": 2.0}, {"n": "控制台", "x": 0.5, "y": 0.5, "h": 1.0, "s": 2.0},
		{"n": "上通道", "x": 0.5, "y": 0.345, "h": 0.0, "s": 1.0}, {"n": "下通道", "x": 0.5, "y": 0.655, "h": 0.0, "s": 1.0}, {"n": "入口走廊", "x": 0.12, "y": dL, "h": 0.0, "s": 1.0}, {"n": "出口走廊", "x": 0.9, "y": dR, "h": 0.0, "s": 1.0}]
	var obs = [{"k": "console", "t": "w", "x0": Sd[0][0], "y0": Sd[0][1], "x1": Sd[0][2], "y1": Sd[0][3]}]
	return {"F": F, "S": Sd, "props": props, "slots": slots, "obs": obs}
static func _asg(base: Dictionary, srcs: Array) -> Dictionary:
	for o in srcs:
		if o is Dictionary: for k in o: base[k] = o[k]
	return base
static func longLay(_rooms, unlocked, rn, sid):
	var PP: Array = D.PANO.get(J.str(sid), D.PANO.flat); var n = PP.size(); var u = int(minf(n, J.num(unlocked)))
	var posts = []; var nodes = {}; var edges = {}; var hide = J.new_("Set", []); var obs = []; var stairs = []; var tm = 0.0
	var ROOMG = D.DATA4.rooms
	for r in PP.size():
		var P = PP[r]; var N; var Ed; var P0; var O0; var PR0
		if J.t(J.gp(P, "proc")) or J.t(J.gp(P, "floors")):
			var sp
			if J.t(J.gp(P, "proc")): sp = procSpec(P)
			else:
				var sol = J.gp(P, "solids") if J.t(J.gp(P, "solids")) else []; var ob2 = []
				for s2 in sol: ob2.append({"k": "wall", "t": "w", "x0": s2[0], "y0": s2[1], "x1": s2[2], "y1": s2[3]})
				sp = {"F": P.floors, "S": sol, "props": J.gp(P, "props") if J.t(J.gp(P, "props")) else [], "slots": J.gp(P, "slots") if J.t(J.gp(P, "slots")) else [], "obs": ob2}
			var blk = sp.S.duplicate()
			for o in sp.props:
				if J.str(J.gp(o, "t")) == "s": blk.append([o.x0, o.y0, o.x1, o.y1])
			var g = floorGraph(sp.F, blk, J.num(J.gp(P, "dL")), J.num(J.gp(P, "dR")), J.gp(P, "entry")); N = g.nodes; Ed = g.edges; P0 = sp.slots; O0 = sp.obs; PR0 = sp.props; P["_sp"] = sp
		else:
			var R0 = ROOMG[J.str(P.room)]; N = R0.nodes; Ed = R0.edges; P0 = R0.posts; O0 = R0.get("obs", []) if J.t(R0.get("obs")) else []; PR0 = R0.get("props") if J.t(R0.get("props")) else []
		tm += P0.size()
		if r >= u: continue
		var rs = str(r)
		for k in N: nodes[rs + k] = [J.num(N[k][0]) + r, N[k][1]]
		for k in Ed:
			var to = []
			for t in Ed[k]: to.append(rs + J.str(t))
			edges[rs + k] = to
		for pp in P0: posts.append(_asg({"s": 1.0, "d": 0.0}, [pp, {"x": J.num(pp.x) + r, "room": float(r), "kind": "niche" if J.t(J.gp(pp, "h")) else "pad"}]))
		for o in O0: obs.append(_asg({}, [o, {"x0": J.num(o.x0) + r, "x1": J.num(o.x1) + r, "room": float(r), "bg": 1.0}]))
		for o in PR0: obs.append(_asg({}, [o, {"x0": J.num(o.x0) + r, "x1": J.num(o.x1) + r, "room": float(r), "prop": 1.0}]))
		if r > 0:
			var xa = nodes[str(r - 1) + "X"]; var eb = nodes[rs + "E"]
			if absf(J.num(xa[1]) - J.num(eb[1])) > 0.02:
				nodes[rs + "~a"] = [r - 0.02, xa[1]]; nodes[rs + "~b"] = [r + 0.02, eb[1]]; edges[str(r - 1) + "X"] = [rs + "~a"]; edges[rs + "~a"] = [rs + "~b"]; edges[rs + "~b"] = [rs + "E"]
				stairs.append({"x": float(r), "y0": xa[1], "y1": eb[1]})
			else: edges[str(r - 1) + "X"] = [rs + "E"]
	var last = str(u - 1) + "X"; nodes["OUT"] = [J.num(nodes[last][0]) + 0.03, nodes[last][1]]; edges[last] = ["OUT"]
	var preds = {}
	for a in edges:
		for b in edges[a]:
			if not preds.has(b): preds[b] = []
			preds[b].append(a)
	var nv = minf(n, u + 1); var names = []; var rooms = []
	for r in PP.size():
		var P = PP[r]; var nm = J.gp(P, "n")
		if not J.t(nm) and J.t(rn): nm = J.gp(rn, r)
		if not J.t(nm) and J.t(J.gp(P, "room")) and ROOMG.has(J.str(P.room)): nm = ROOMG[J.str(P.room)].get("n")
		names.append(nm if J.t(nm) else ["", ""])
		rooms.append(P.room if J.t(J.gp(P, "room")) else "~" + str(r))
	return {"long": true, "pano": true, "panels": PP, "rooms": rooms, "unlocked": float(u), "posts": posts, "nodes": nodes, "edges": edges, "preds": preds, "hide": hide, "obs": obs, "corrs": [], "stairs": stairs, "start": "0E", "last": last, "worldW": nv, "worldH": 1.0, "nv": nv, "rx": func(_t, a): return J.arg(a, 0), "tm": tm, "names": names}
# NextSet 等概率隨機（同一點寫兩次 = 加權）
static func route(L) -> Array:
	var pts = []; var k = J.gp(L, "start"); var prev = null; var g = 0
	while J.t(k) and g < 600:
		g += 1
		pts.append({"p": J.gp(J.gp(L, "nodes"), k), "k": k, "hide": J.t(prev) and J.t(J.mc(J.gp(L, "hide"), "has", [J.str(prev) + ">" + J.str(k)]))})
		var nx = J.gp(J.gp(L, "edges"), k)
		if not J.t(nx) or J.len(nx) == 0: break
		prev = k; k = pick(nx)
	return pts

# ---- 存檔／鬼 ----
static func st():
	var S = S_()
	if not J.t(J.gp(S, "stnPosts")):
		var sst = J.gp(S, "street")
		if J.t(sst) and J.t(J.gp(sst, "sites")):
			var l = J.gp(sst, "last"); var rt = J.gp(sst, "rate")
			J.sp(S, "stnPosts", {"sites": J.gp(sst, "sites"), "last": l if J.t(l) else now_ms(), "rate": rt if J.t(rt) else 0.0})
		else: J.sp(S, "stnPosts", {"sites": {}, "last": now_ms(), "rate": 0.0})
	return J.gp(S, "stnPosts")
static func site(id, room = null):
	var key = J.str(id) + "#" + J.str(room) if J.t(room) else J.str(id); var sites = J.gp(st(), "sites")
	if not J.t(J.gp(sites, key)): J.sp(sites, key, {"lv": 1.0, "maxLv": 1.0, "hot": 0.0, "combo": 0.0, "scared": 0.0, "leaked": 0.0, "coins": 0.0, "posts": [], "unlocked": 1.0, "lost": 0.0, "bosses": [], "modCur": 0.9})
	return J.gp(sites, key)
static func CHAR_H_OK(k) -> bool:
	var ART = G("ART")
	if J.t(J.gp(ART, "hasRig")) and J.t(J.mc(ART, "hasRig", [k])): return true
	return has("Puppet") and J.t(J.mc(G("Puppet"), "has", [k]))
static func ghost(id):
	if typeof(id) == TYPE_STRING and id.begins_with("dev:"):
		var r = id.substr(4); return {"id": id, "k": D.DEVK.get(r), "name": T(D.DEVN[r][0], D.DEVN[r][1]), "dev": r}
	for g in J.iter(J.gp(S_(), "ghosts")):
		if J.seq(J.gp(g, "id"), id): return g
	return null
static func typesOf(k) -> Array:
	if has("Rework"):
		var t = J.mc(G("Rework"), "typesOf", [k])
		if J.t(t) and J.len(t) > 0: return J.iter(t)
	var SG = G("SCARE_GHOSTS"); var g = J.gp(SG, k) if has("SCARE_GHOSTS") else null
	if J.t(g): return J.iter(J.gp(g, "types")) if J.t(J.gp(g, "types")) else [J.gp(g, "type")]
	return [D.W.keys()[(J.str(k).length() * 7) % 8]]
static func gType(g) -> String:
	for t in typesOf(J.gp(g, "k")):
		if J.t(D.KIND.get(J.str(t))): return J.str(t)
	return "shadow"
static func power(g) -> float:
	var v = J.num(J.mc(G("Station"), "power", [g])) if has("Station") else 40.0
	return v if (is_finite(v) and v > 0) else 40.0
static func freeGhosts() -> Array:
	var nw = now_ms(); var out = []
	for g in J.iter(J.gp(S_(), "ghosts")):
		if J.str(J.gp(g, "k")) != "afu" and not J.t(J.gp(g, "post")) and not J.cmp(J.gp(g, "tiredUntil"), nw, ">"): out.append(g)
	return out
static func save_() -> void: if has("save"): J.cl(G("save"), null, [])

# ---- 名氣 ----
static func addHot(sd, v: float, def) -> String:
	var HOT = D.HOT
	if v > 0:
		J.sp(sd, "combo", J.num(J.gp(sd, "combo")) + 1)
		var cb = J.num(J.gp(sd, "combo"))
		if cb > HOT.comboStart: J.sp(sd, "hot", J.num(J.gp(sd, "hot")) + minf(fmod(cb - HOT.comboStart, 3) + 1, HOT.comboMax))
	else: J.sp(sd, "combo", 0.0)
	J.sp(sd, "hot", J.num(J.gp(sd, "hot")) + v)
	var need = HOT.up * (HOT.overMul if J.num(J.gp(sd, "lv")) >= J.num(J.gp(def, "cap")) else 1.0); var msg = ""
	if J.num(J.gp(sd, "hot")) >= need:
		J.sp(sd, "lv", J.num(J.gp(sd, "lv")) + 1); J.sp(sd, "maxLv", maxf(J.num(J.gp(sd, "maxLv")), J.num(J.gp(sd, "lv")))); J.sp(sd, "hot", 0.0)
		var lv = J.str(J.gp(sd, "lv")); msg = TT("傳說愈傳愈勁！路人難度升到 Lv{lv}", "傳說越傳越廣！路人難度升到 Lv{lv}", {"lv": lv})
	if J.num(J.gp(sd, "hot")) <= HOT.down:
		var lv0 = J.num(J.gp(sd, "lv"))
		if lv0 > 1 and lv0 > J.num(J.gp(sd, "maxLv")) - HOT.minGap:
			J.sp(sd, "lv", lv0 - 1); J.sp(sd, "hot", HOT.downStart); var lv = J.str(J.gp(sd, "lv"))
			msg = TT("漏人太多，傳說冷咗，難度跌返 Lv{lv}", "漏掉太多人，傳說冷了，難度降回 Lv{lv}", {"lv": lv})
		else: J.sp(sd, "hot", HOT.down)
	return msg

# ---- 陽間街地圖（Godot 由原生外殼 game/station/st_street.gd 畫；DOM 版留低對照）----
static func _q(sel: String): return J.cl(G("$"), null, [sel])
static func openStreet() -> void:
	var Wn = G("window")
	if J.t(J.gp(Wn, "Policy")) and J.t(J.gp(G("Policy"), "firstEnter")): J.mc(G("Policy"), "firstEnter", ["station"])
	offline()
	if has("__nat_stStreet") and J.t(J.cl(G("__nat_stStreet"), null, [])): return
	var el = _q("#st-street")
	if not J.t(el):
		el = J.S_document_("createElement", ["section"]); J.sp(el, "id", "st-street"); J.mc(J.gp(G("document"), "body"), "appendChild", [el])
	var src = J.gp(G("SPR_SRC"), "st_street") if has("SPR_SRC") else null
	if not J.t(src): src = ""
	var h = "<div class=\"sts-top\"><button class=\"sts-back\" id=\"sts-back\">◀ " + T("返陰間", "回陰間") + "</button><b>" + T("陽間街・站崗", "陽間街・站崗") + "</b><span>" + TT("村莊發展收入 +{n}/分", "村莊發展收入 +{n}/分", {"n": J.str(devTotalRate())}, true) + "</span></div>"
	var GP = G("GP"); var myGP = J.mc(GP, "top", [3.0])
	h += "<div class=\"sts-gp\">" + T("你最強三隻鬼平均", "你最強三隻鬼平均") + " " + J.str(J.mc(GP, "tag", [myGP, 0.0])) + "　<small>" + T("紅字＝鬼力未夠，返村升級先", "紅字＝鬼力不足，先回村升級") + "</small></div>"
	h += "<div class=\"sts-map\" style=\"background-image:url('" + J.str(src) + "')\">"
	for d in D.SITES:
		var sd = site(d.id); var held = 0; var lost = 0
		for p in J.iter(J.gp(sd, "posts")):
			if J.t(p) and J.gp(p, "g") != null: held += 1
			if J.t(p) and J.t(J.gp(p, "b")): lost += 1
		var sub
		if held or J.t(J.gp(sd, "scared")): sub = "Lv" + J.str(J.gp(sd, "lv")) + "・" + TT("嚇走{n}", "嚇走{n}", {"n": J.str(J.gp(sd, "scared"))}, true) + ("・<i>" + TT("Bryan 佔{n}", "Bryan 佔{n}", {"n": str(lost)}, true) + "</i>" if lost else "")
		else: sub = T("未有鬼站崗", "還沒有鬼站崗")
		var nd = J.mc(GP, "turfNeed", [J.gp(sd, "lv")]); var lowN = J.cmp(myGP, nd, "<")
		h += "<button class=\"sts-plate " + ("" if J.t(d.real) else "wip") + " " + ("war" if lost else "") + "\" data-site=\"" + J.str(d.id) + "\" style=\"left:" + J.str(J.num(d.x) * 100) + "%;top:" + J.str(J.num(d.y) * 100) + "%\"><b>" + T(d.n, d.zh) + "</b><small>" + J.str(sub) + "</small><small class=\"gp-need " + ("gp-low" if lowN else "gp-ok") + "\">" + T("建議鬼力", "建議鬼力") + " " + J.str(nd) + "</small></button>"
	for xy in D.RESERVED:
		h += "<button class=\"sts-plate res\" data-res=\"1\" style=\"left:" + J.str(J.num(xy[0]) * 100) + "%;top:" + J.str(J.num(xy[1]) * 100) + "%\"><b>" + T("保留地", "保留地") + "</b><small>" + T("敬請期待", "敬請期待") + "</small></button>"
	h += "<button class=\"sts-plate gate\" id=\"sts-gate\" style=\"left:" + J.str(J.num(D.GATE[0]) * 100) + "%;top:" + J.str(J.num(D.GATE[1]) * 100) + "%\"><b>" + T("返村", "回村") + "</b></button></div>"
	h += "<p class=\"sts-tip\">" + T("撳地盤入去派鬼站崗。嚇得愈多，傳說愈響，路人就愈難嚇；頂得住就係穩定收入。", "點地盤進去派鬼站崗。嚇得越多，傳說越響，路人就越難嚇；撐得住就是穩定收入。") + "</p>"
	J.sp(el, "innerHTML", h); J.mc(J.gp(el, "classList"), "add", ["on"]); J.mc(J.gp(J.gp(G("document"), "body"), "classList"), "add", ["st-on"])
	var t0 = J.num(J.S_performance_("now", [])); var gc = func() -> bool: return J.num(J.S_performance_("now", [])) - t0 < 450
	for b in J.iter(J.mc(el, "querySelectorAll", [".sts-plate[data-site]"])):
		J.sp(b, "onclick", func(_t = null, _a = null): if not gc.call(): J.mc(J.gp(SQ, "Turf"), "open", [J.gp(J.gp(b, "dataset"), "site")]))
	for b in J.iter(J.mc(el, "querySelectorAll", [".sts-plate[data-res]"])):
		J.sp(b, "onclick", func(_t = null, _a = null): J.mc(G("Fx"), "toast", [T("呢塊地仲未開發，遲啲再嚟", "這塊地還沒開發，晚點再來")]))
	J.sp(_q("#sts-back"), "onclick", func(_t = null, _a = null):
		if gc.call(): return
		closeStreet()
		if has("World"): J.mc(G("World"), "open", []))
	J.sp(_q("#sts-gate"), "onclick", func(_t = null, _a = null): if not gc.call(): closeStreet())
static func closeStreet() -> void:
	if has("__nat_stStreetEnd"): J.cl(G("__nat_stStreetEnd"), null, [])
	var el = _q("#st-street")
	if J.t(el): J.mc(J.gp(el, "classList"), "remove", ["on"]); J.sp(el, "innerHTML", "")
	J.mc(J.gp(J.gp(G("document"), "body"), "classList"), "remove", ["st-on"])
	save_()
	if has("UI") and J.t(J.gp(G("UI"), "refresh")): J.mc(G("UI"), "refresh", [])

# ---- 本關冥幣（sd.wal，經 Turf.sd）＋村莊發展收入（佔領度 ≥50%）----
static func _tsd():
	var Tf = J.gp(SQ, "Turf"); return J.gp(Tf, "sd") if J.t(Tf) else null
static func mk_wal() -> Dictionary:
	return {"__getters": {"v": func(_t, _a): var sd = _tsd(); return (J.num(J.gp(sd, "wal")) if J.t(J.gp(sd, "wal")) else 0.0) if J.t(sd) else 0.0},
		"__setters": {"v": func(_t, a): var sd = _tsd(); if J.t(sd): J.sp(sd, "wal", maxf(0.0, J.round(J.num(J.arg(a, 0))))); return null}}
static func occOf(sd):
	var h = J.gp(sd, "occH") if J.t(sd) else null
	if not J.t(h) or J.len(h) < J.num(D.OCC_MIN): return null
	var a = 0.0
	for x in J.iter(h): a += J.num(x)
	return a / J.len(h)
static func occPush(sd, v) -> void:
	if not J.t(J.gp(sd, "occH")): J.sp(sd, "occH", [])
	var h = J.gp(sd, "occH"); h.append(1.0 if J.t(v) else 0.0)
	var N = int(D.OCC_N)
	if h.size() > N:
		var cut = h.size() - N
		for i in cut: h.pop_front()
static func devRate(sd) -> float:
	var o = occOf(sd)
	if o == null or o < J.num(D.OCC_LINE): return 0.0
	var any = false
	for p in J.iter(J.gp(sd, "posts")):
		if J.t(p) and J.t(J.gp(p, "role")): any = true; break
	if not any: return 0.0
	var ml = J.gp(sd, "maxLv")
	return maxf(1.0, J.round((4 + 3 * (J.num(ml) if J.t(ml) else 1.0)) * (0.5 + o)))
static func devTotalRate() -> float:
	var sites = J.gp(st(), "sites"); var r = 0.0
	for k in J.keys(sites): r += devRate(J.gp(sites, k))
	return r
static func devTick(showToast) -> float:
	var s = st(); var nw = now_ms()
	if not J.t(J.gp(s, "devT")): J.sp(s, "devT", nw); return 0.0
	var mins = minf(480.0, (nw - J.num(J.gp(s, "devT"))) / 60000.0)
	if mins < 1: return 0.0
	var got = 0.0; var sites = J.gp(s, "sites")
	for k in J.keys(sites):
		var sd = J.gp(sites, k); var r = devRate(sd)
		if r > 0:
			var g = floorf(r * mins); J.sp(sd, "devGot", (J.num(J.gp(sd, "devGot")) if J.t(J.gp(sd, "devGot")) else 0.0) + g); got += g
	J.sp(s, "devT", nw)
	if got > 0:
		var res = J.gp(S_(), "res"); var c0 = J.gp(res, "coins"); J.sp(res, "coins", (J.num(c0) if J.t(c0) else 0.0) + got)
		var ds = J.gp(s, "devSum"); J.sp(s, "devSum", (J.num(ds) if J.t(ds) else 0.0) + got)
		if J.t(showToast) or mins >= 3:
			var m = TT("地盤發展收入：村莊冥幣 +{n}（{m} 分鐘）", "地盤發展收入：村莊冥幣 +{n}（{m} 分鐘）", {"n": J.str(got), "m": J.str(J.round(mins))})
			if has("Fx"): J.mc(G("Fx"), "toast", [m])
		if has("UI") and J.t(J.gp(G("UI"), "refresh")) and not J.t(J.gp(J.gp(SQ, "Turf"), "on")): J.mc(G("UI"), "refresh", [])
		save_()
	return got
static func offline() -> void: J.sp(st(), "last", now_ms()); devTick(true); save_()
static func mk_street(Turf) -> Dictionary:
	var _n = {"RESERVED": D.RESERVED, "GATE": D.GATE, "devTotalRate": func(_t, _a): return devTotalRate(), "occOf": func(_t, a): return occOf(J.arg(a, 0)),
		"devRate": func(_t, a): return devRate(J.arg(a, 0)), "DEV": D.DEV, "KIND": D.KIND, "CELL": D.CELL, "PX": D.PX, "PPL": D.PPL,
		"ghost": func(_t, a): return ghost(J.arg(a, 0)), "gType": func(_t, a): return gType(J.arg(a, 0)), "CHAR_H_OK": func(_t, a): return CHAR_H_OK(J.arg(a, 0)), "WAL": mk_wal()}
	return {"_n": _n, "TUNE": D.TUNE, "open": func(_t, _a): openStreet(); return null, "close": func(_t, _a): closeStreet(); return null, "Turf": Turf,
		"site": func(_t, a): return site(J.arg(a, 0), J.arg(a, 1)), "st": func(_t, _a): return st(), "hpMul": func(_t, a): return hpMul(J.num(J.arg(a, 0))),
		"coinOf": func(_t, a): return coinOf(J.num(J.arg(a, 0)), J.num(J.arg(a, 1))), "addHot": func(_t, a): return addHot(J.arg(a, 0), J.num(J.arg(a, 1)), J.arg(a, 2)),
		"HOT": D.HOT, "SITES": D.SITES, "KIND": D.KIND}

# ---------------- 第四段：Turf（逐組方法覆蓋喺轉譯版 Turf 物件上；this＝Turf 字典）----------------
# 4a：幾何／路線／鏡頭／經濟小工具
static func _or(v, d): return v if J.t(v) else d
static func Rr(a: float, b: float) -> float: return a + randf() * (b - a)
static func _iw() -> float: return J.num(J.G.get("innerWidth"))
static func _ih() -> float: return J.num(J.G.get("innerHeight"))
static func _hyp(x: float, y: float) -> float: return sqrt(x * x + y * y)
static func _devL(role, sz): return J.gp(J.gp(D.DEV, role), _or(sz, 1.0))
static func tf_P(T, x: float, y: float) -> Array:
	var b = J.gp(T, "box"); return [J.num(J.gp(b, "x")) + x * J.num(J.gp(b, "w")), J.num(J.gp(b, "y")) + y * J.num(J.gp(b, "h"))]
static func tf_buildPath(T) -> void:
	var segs = []; J.sp(T, "segs", segs); var Ln = 0.0; var lay = J.gp(T, "lay")
	if J.t(J.gp(lay, "long")):
		var pts = []; var k = J.gp(lay, "start"); var gd = 0
		while J.t(k) and gd < 80:
			gd += 1; pts.append(J.gp(J.gp(lay, "nodes"), k)); var nx = J.gp(J.gp(lay, "edges"), k); k = J.gp(nx, 0.0) if J.t(nx) else nx
		J.sp(lay, "path", pts)
	var PA = J.gp(lay, "path")
	for i in J.len(PA) - 1:
		var A = J.gp(PA, i); var B = J.gp(PA, i + 1); var ax = J.num(A[0]); var ay = J.num(A[1]); var bx = J.num(B[0]); var by = J.num(B[1]); var d = _hyp(bx - ax, (by - ay) * 1.5)
		segs.append({"ax": ax, "ay": ay, "bx": bx, "by": by, "d": d, "s": Ln}); Ln += d
	J.sp(T, "len", Ln)
static func tf_at(T, t: float) -> Array:
	var segs = J.gp(T, "segs")
	for g in segs:
		if t <= g.s + g.d: var k = (t - g.s) / g.d; return [g.ax + (g.bx - g.ax) * k, g.ay + (g.by - g.ay) * k]
	var z = segs[segs.size() - 1]; return [z.bx, z.by]
static func tf_dist(a, b) -> float: return _hyp(J.num(J.gp(a, 0.0)) - J.num(J.gp(b, 0.0)), (J.num(J.gp(a, 1.0)) - J.num(J.gp(b, 1.0))) * 1.5)
static func tf_mkRoute(T, w, pts0):
	var pts = pts0 if J.t(pts0) else route(J.gp(T, "lay"))
	var j
	if J.gp(w, "j") != null: j = J.num(J.gp(w, "j"))
	else: j = Rr(-0.02, 0.02); J.sp(w, "j", j)
	var segs = []; J.sp(w, "segs", segs); var L0 = 0.0
	var Jf = func(q) -> Array:
		var k = J.str(J.gp(q, "k")); var pp = J.gp(q, "p")
		if k.contains("~in") or k.contains("OUT") or k.contains("@"): return [J.num(J.gp(pp, 0.0)), J.num(J.gp(pp, 1.0))]
		return [J.num(J.gp(pp, 0.0)) + j, J.num(J.gp(pp, 1.0)) + j * 0.6]
	var n = J.len(pts)
	for i in n - 1:
		var A = Jf.call(J.gp(pts, i)); var B = Jf.call(J.gp(pts, i + 1)); var d = _hyp(B[0] - A[0], (B[1] - A[1]) * 1.5)
		if d == 0: d = 1e-6
		var q1 = J.gp(pts, i + 1); var q2 = J.gp(pts, i + 2) if i + 2 < n else null
		segs.append({"ax": A[0], "ay": A[1], "bx": B[0], "by": B[1], "d": d, "s": L0, "hide": J.gp(q1, "hide"), "k": J.gp(q1, "k"), "nk": J.gp(q2, "k") if J.t(q2) else null}); L0 += d
	J.sp(w, "len", L0); return w
static func tf_wp(T, w, dt = null) -> Array:
	if J.seq(J.gp(w, "gone"), "run") and J.t(J.gp(w, "runPath")): return J.mc(T, "runPos", [w])
	var t = J.num(J.gp(w, "t")) + (J.num(dt) if J.t(dt) else 0.0); var S2 = J.gp(w, "segs"); if not J.t(S2): S2 = J.gp(T, "segs")
	for g in J.iter(S2):
		if t <= J.num(J.gp(g, "s")) + J.num(J.gp(g, "d")):
			var k = maxf(0.0, (t - J.num(J.gp(g, "s"))) / J.num(J.gp(g, "d"))); var ax = J.num(J.gp(g, "ax")); var ay = J.num(J.gp(g, "ay"))
			return [ax + (J.num(J.gp(g, "bx")) - ax) * k, ay + (J.num(J.gp(g, "by")) - ay) * k]
	var z = J.gp(S2, J.len(S2) - 1); return [J.gp(z, "bx"), J.gp(z, "by")]
static func tf_camStep(T) -> void:
	var C = J.gp(T, "cam")
	if not J.t(C): C = {"z": 1.5, "x": 0.5, "y": 0.6, "tx": 0.5, "ty": 0.6, "user": 0.0}; J.sp(T, "cam", C)
	var nw = J.num(J.S_performance_("now", [])); var I = J.gp(T, "intro"); var L = J.gp(T, "lay")
	if J.t(I) and J.t(L) and J.t(J.gp(L, "nodes")):
		var lt = J.gp(I, "lt"); J.sp(I, "t", J.num(J.gp(I, "t")) + minf(0.05, (nw - (J.num(lt) if J.t(lt) else nw)) / 1000)); J.sp(I, "lt", nw)
		if J.cmp(J.gp(C, "user"), J.gp(I, "u0"), ">") and J.t(J.gp(I, "u0")): J.sp(T, "intro", null)
		else:
			J.sp(I, "u0", _or(J.gp(I, "u0"), _or(J.gp(C, "user"), 1.0)))
			var nodes = J.gp(L, "nodes"); var pts = [J.gp(nodes, "0E"), J.gp(nodes, J.gp(L, "last")), J.gp(nodes, "0E")]
			var k = minf(1.0, J.num(J.gp(I, "t")) / 8); var sg = 0 if k < 0.55 else 1; var f = (k - 0.55) / 0.45 if sg else k / 0.55; var e = f * f * (3 - 2 * f); var A = pts[sg]; var B = pts[sg + 1]
			J.sp(C, "z", 1.0); var cx = J.num(A[0]) + (J.num(B[0]) - J.num(A[0])) * e; var cy = J.num(A[1]) + (J.num(B[1]) - J.num(A[1])) * e
			J.sp(C, "x", cx); J.sp(C, "tx", cx); J.sp(C, "y", cy); J.sp(C, "ty", cy); J.mc(T, "camClamp", [])
			if k >= 1: J.sp(T, "intro", null); J.sp(C, "user", nw)
			return
	if nw - J.num(J.gp(C, "user")) > 3500 and J.t(J.gp(C, "focus")): J.sp(C, "tx", J.gp(J.gp(C, "focus"), 0.0)); J.sp(C, "ty", J.gp(J.gp(C, "focus"), 1.0))
	var kk = 0.08; J.sp(C, "x", J.num(J.gp(C, "x")) + (J.num(J.gp(C, "tx")) - J.num(J.gp(C, "x"))) * kk); J.sp(C, "y", J.num(J.gp(C, "y")) + (J.num(J.gp(C, "ty")) - J.num(J.gp(C, "y"))) * kk); J.mc(T, "camClamp", [])
static func _box(T):
	var b = J.gp(T, "box"); return b if J.t(b) else {"w": _ih() * 1.2, "h": _ih() * 1.8}
static func _wwh(T) -> Array:
	var L = J.gp(T, "lay"); var WW = J.gp(L, "worldW") if J.t(L) else null; var WH = J.gp(L, "worldH") if J.t(L) else null
	return [J.num(WW) if J.t(WW) else 1.0, J.num(WH) if J.t(WH) else 1.0]
static func tf_zFit(T) -> float:
	var b = _box(T); var w2 = _wwh(T); return minf(1.0, minf(_iw() / (w2[0] * J.num(J.gp(b, "w"))), _ih() / (w2[1] * J.num(J.gp(b, "h")))))
static func tf_camClamp(T) -> void:
	var C = J.gp(T, "cam"); var b = _box(T); var zf = J.num(J.mc(T, "zFit", [])); J.sp(C, "z", maxf(zf, minf(1.5, J.num(J.gp(C, "z")))))
	var z = J.num(J.gp(C, "z")); var hx = (_iw() / 2) / (J.num(J.gp(b, "w")) * z); var hy = (_ih() / 2) / (J.num(J.gp(b, "h")) * z); var w2 = _wwh(T)
	var cl = func(v, h: float, M: float) -> float: return M / 2 if h * 2 >= M else maxf(h, minf(M - h, J.num(v)))
	J.sp(C, "x", cl.call(J.gp(C, "x"), hx, w2[0])); J.sp(C, "tx", cl.call(J.gp(C, "tx"), hx, w2[0])); J.sp(C, "y", cl.call(J.gp(C, "y"), hy, w2[1])); J.sp(C, "ty", cl.call(J.gp(C, "ty"), hy, w2[1]))
static func _cam(T):
	var C = J.gp(T, "cam"); return C if J.t(C) else {"z": 1.0, "x": 0.5, "y": 0.5}
static func tf_toScreen(T, px: float, py: float) -> Array:
	var C = _cam(T); var b = J.gp(T, "box"); var bx = J.num(J.gp(b, "x")); var by = J.num(J.gp(b, "y")); var bw = J.num(J.gp(b, "w")); var bh = J.num(J.gp(b, "h")); var z = J.num(J.gp(C, "z"))
	return [bx + bw / 2 + (px - (bx + J.num(J.gp(C, "x")) * bw)) * z, by + bh / 2 + (py - (by + J.num(J.gp(C, "y")) * bh)) * z]
static func tf_toScene(T, sx: float, sy: float) -> Array:
	var C = _cam(T); var b = J.gp(T, "box"); var bx = J.num(J.gp(b, "x")); var by = J.num(J.gp(b, "y")); var bw = J.num(J.gp(b, "w")); var bh = J.num(J.gp(b, "h")); var z = J.num(J.gp(C, "z"))
	return [(sx - bx - bw / 2) / z + bx + J.num(J.gp(C, "x")) * bw, (sy - by - bh / 2) / z + by + J.num(J.gp(C, "y")) * bh]
static func tf_focusOn(T, x, y) -> void:
	if not J.t(J.gp(T, "cam")): J.mc(T, "camStep", [])
	J.sp(J.gp(T, "cam"), "focus", [x, y])
static func tf_upCost(T, p) -> float:
	var lvs = J.gp(_devL(J.gp(p, "role"), J.gp(p, "sz")), "lv"); var lv = J.num(_or(J.gp(p, "lv"), 1.0)); var nx = J.gp(lvs, lv)
	return J.num(J.gp(nx, 0.0)) if (J.t(nx) and lv < J.num(J.mc(T, "lvCap", []))) else INF
static func tf_stats(_T, g, spot, lv: float) -> Dictionary:
	var ty = gType(g); var K = D.KIND[ty]; var h = J.t(J.gp(spot, "h"))
	var fit = 1.2 if ((J.t(K.get("ground")) and not h) or (J.t(K.get("high")) and h)) else 1.0
	var v = power(g) * J.num(K.mul) * fit * J.num(D.TUNE.dmg) * (1 + 0.25 * (lv - 1))
	return {"ty": ty, "K": K, "scare": J.round(v), "cd": J.mc(J.num(K.cd) * pow(0.92, lv - 1), "toFixed", [2.0])}
static func tf_fixPosts(T) -> void:
	var sd = J.gp(T, "sd"); var LP = J.gp(J.gp(T, "lay"), "posts"); var posts = J.gp(sd, "posts")
	while J.len(posts) < J.len(LP): posts.append(null)
	var out = []
	for i in posts.size():
		var p = posts[i]
		if J.t(p) and J.t(J.gp(p, "role")) and J.t(J.gp(LP, i)):
			var s1 = _or(J.gp(J.gp(LP, i), "s"), 1.0)
			J.sp(p, "sz", s1); J.sp(p, "spent", _or(J.gp(p, "spent"), J.gp(J.gp(J.gp(_devL(J.gp(p, "role"), s1), "lv"), 0.0), 0.0))); out.append(p)
		else: out.append(p if (J.t(p) and J.t(J.gp(p, "role"))) else null)
	J.sp(sd, "posts", out)
static func tf_lvCap(T) -> float: return 3.0 + (2.0 if J.num(J.gp(J.gp(T, "sd"), "unlocked")) >= 3 else 0.0)
static func tf_incomeCap(T) -> float: var RM = D.ROOM_MAXLV; return J.num(RM[int(minf(RM.size(), J.num(J.gp(J.gp(T, "sd"), "unlocked")))) - 1])
static func tf_mod(T) -> float: return maxf(0.9, minf(1.05, J.num(_or(J.gp(J.gp(T, "sd"), "modCur"), 0.9)))) * J.num(_or(J.gp(T, "modMax"), 1.0))
static func tf_unit(T) -> float: return floorf(13 * coP(minf(J.num(J.gp(J.gp(T, "sd"), "lv")), J.num(J.mc(T, "incomeCap", [])))) * 1.15)
static func tf_build(T) -> float:
	var sd = J.gp(T, "sd"); var TM = J.num(J.gp(J.gp(T, "lay"), "tm")); var blt = []
	for p in J.iter(J.gp(sd, "posts")):
		if J.t(p) and J.t(J.gp(p, "role")) and not (J.cmp(J.gp(p, "build"), 0.0, ">") and J.num(_or(J.gp(p, "lv"), 1.0)) == 1): blt.append(p)
	var up = 0.0; var stf = 0
	for p in blt:
		up += (J.num(_or(J.gp(p, "lv"), 1.0)) - 1) * 0.875
		if J.gp(p, "staff") != null: stf += 1
	var v = (blt.size() * 1.5 + up) / (5 * TM) * 0.6 + stf / TM * 0.4
	var bs = J.gp(sd, "bosses")
	if J.t(bs) and J.len(bs) > 0:
		var g = ghost(J.gp(bs, 0.0)); v += 0.1 + minf(0.15, ((J.num(J.mc(G("GP"), "grow", [g])) if J.t(g) else 1.0) - 1) * 0.2)
	return J.round(v * 1000) / 10
static func tf_rect(_T, spot) -> Array:
	var s2 = J.seq(J.gp(spot, "s"), 2.0); var dd = J.t(J.gp(spot, "d")); var CELL = J.num(D.CELL)
	var w = CELL * (2.0 if s2 and not dd else 1.0); var h = CELL * (2.0 if s2 and dd else 1.0) / 1.5; var x = J.num(J.gp(spot, "x")); var y = J.num(J.gp(spot, "y"))
	return [x - w / 2, y - h / 2, x + w / 2, y + h / 2]
static func tf_rdist(T, pt, spot) -> float:
	var r = J.mc(T, "rect", [spot]); var px = J.num(J.gp(pt, 0.0)); var py = J.num(J.gp(pt, 1.0))
	var dx = maxf(maxf(J.num(r[0]) - px, 0.0), px - J.num(r[2])); var dy = maxf(maxf(J.num(r[1]) - py, 0.0), py - J.num(r[3])); return _hyp(dx, dy * 1.5)
static func tf_wseg(_T, w):
	var t = maxf(0.0, J.num(J.gp(w, "t"))); var segs = J.gp(w, "segs")
	for g in J.iter(segs):
		if t <= J.num(J.gp(g, "s")) + J.num(J.gp(g, "d")): return g
	return J.gp(segs, J.len(segs) - 1)
static func tf_runPos(T, w) -> Array:
	var P0 = J.gp(w, "runPath"); var left = minf(J.num(J.gp(w, "runT")), 1.5) * J.num(J.gp(w, "spd")) * 1.8; var n = J.len(P0)
	for i in n - 1:
		var A = J.gp(P0, i); var B = J.gp(P0, i + 1); var d = tf_dist(A, B)
		if left <= d:
			var k = left / d; return [J.num(A[0]) + (J.num(B[0]) - J.num(A[0])) * k, J.num(A[1]) + (J.num(B[1]) - J.num(A[1])) * k]
		left -= d
	return J.gp(P0, n - 1).duplicate()
static func tf_alive(T, w) -> bool: return not J.t(J.gp(w, "gone")) and J.num(J.gp(w, "t")) > 0 and not J.t(J.gp(J.mc(T, "wseg", [w]), "hide"))
static func tf_staffMul(T, p):
	var g = ghost(J.gp(p, "staff")) if J.gp(p, "staff") != null else null
	if not J.t(g): return {"atk": 1.0, "cd": 1.0, "hp": 1.0}
	return staffOf(g, J.t(J.mc(J.gp(T, "SPECIAL"), "includes", [J.gp(g, "k")])))
static func tf_devK(_T, p):
	var g = ghost(J.gp(p, "staff")) if J.gp(p, "staff") != null else null
	return J.gp(g, "k") if J.t(g) else J.gp(J.gp(D.DEV, J.gp(p, "role")), "k")
# 4b：路人生成／命中／嚇走／漏人
static func _pnow() -> float: return J.num(J.S_performance_("now", []))
static func _walAdd(Tf, v: float) -> void:
	var sd = J.gp(Tf, "sd")
	if J.t(sd): J.sp(sd, "wal", maxf(0.0, J.round((J.num(J.gp(sd, "wal")) if J.t(J.gp(sd, "wal")) else 0.0) + v)))
static func _toast(m) -> void: if has("Fx"): J.mc(G("Fx"), "toast", [m])
static func _walkInit(w) -> void:
	w["t"] = 0.0; w["stay"] = 0.0; w["block"] = 0.0; w["fear"] = 0.0; w["slowM"] = 1.0; w["slowT"] = 0.0; w["hist"] = []; w["seed"] = randf() * 9
static func tf_newWalker(Tf, eliteId):
	var sd = J.gp(Tf, "sd"); var w: Dictionary; var PX = J.num(D.PX)
	if J.t(eliteId):
		var E = null
		for e in D.ELITE:
			if J.seq(J.gp(e, "id"), eliteId): E = e; break
		var d = J.num(J.gp(sd, "lv")); var hp = J.round(J.num(E.hp) * hpP(d) * tf_mod(Tf) * 1.25)
		w = {"el": E, "crew": {"n": T(E.n, E.zh), "tag": J.gp(E, "tag")}, "spr": J.gp(E, "spr")}
		w["n"] = T(E.n, E.zh); w["hp"] = hp; w["max"] = hp; w["d"] = d; w["spd"] = J.num(E.spd) * PX * 1.8; w["award"] = J.gp(E, "award")
	else:
		var tw = 0.0
		for q in D.PEOPLE: tw += J.num(q.w)
		tw *= randf(); var p = null
		for q in D.PEOPLE:
			tw -= J.num(q.w)
			if tw <= 0: p = q; break
		if p == null: p = D.PEOPLE[0]
		var r = randf() * 80; var fl = -3.0 if r < 15 else (-2.0 if r < 25 else (-1.0 if r < 32 else 0.0))
		var d = maxf(1.0, J.num(J.gp(sd, "lv")) + fl)
		var hp = J.round(Rr(75, 100) * J.num(p.hp) * hpP(d) * tf_mod(Tf) * 1.25 * (0.8 if J.num(J.gp(sd, "panic")) > 0 else 1.0))
		w = {"p": p, "spr": J.gp(p, "spr"), "tint": J.gp(p, "tint"), "n": T(p.n, p.zh), "hp": hp, "max": hp, "d": d}
		w["spd"] = Rr(100, 110) * J.num(p.spd) * PX * 1.8; w["award"] = 13.0; w["tr"] = J.gp(p, "trait"); w["tT"] = Rr(2, 6)
		if J.seq(J.gp(p, "trait"), "couple"):
			var hp2 = J.round(hp * Rr(0.85, 1.15)); var PA = D.PARTNER
			w["mate"] = {"p": p, "spr": J.gp(PA, "spr"), "tint": J.gp(PA, "tint"), "n": T(PA.n, PA.zh), "hp": hp2, "max": hp2, "d": d, "spd": w.spd, "award": 13.0, "tr": "couple", "tT": 9.0}
	_walkInit(w)
	J.mc(Tf, "mkRoute", [w, null])
	if J.t(w.get("mate")):
		var m = w.mate; _walkInit(m); var sg = []
		for g in J.iter(w.segs): var g2 = g.duplicate(); g2["ax"] = J.num(g.ax) + 0.02; g2["bx"] = J.num(g.bx) + 0.02; sg.append(g2)
		m["segs"] = sg; m["len"] = w.len; m["mate"] = w; m["j"] = w.get("j")
	return w
static func tf_float(Tf, x, y, s, col) -> void: J.gp(Tf, "fx").append({"x": x, "y": y, "s": s, "col": col, "t": 0.0})
const DFX_DUR := {"trap": 1.4, "puzzle": 1.0, "slow": 1.0, "scare": 1.25, "aura": 1.1, "throw": 0.6}
static func tf_hitFx(Tf, w, k) -> void:
	if not J.t(J.gp(Tf, "dfx")): J.sp(Tf, "dfx", [])
	var L = J.gp(Tf, "dfx"); var lim = 0.7 if (k == "aura" or k == "slow" or k == "puzzle") else 0.25
	for e in L:
		if is_same(e.w, w) and J.seq(e.k, k) and J.num(e.t) < lim: return
	if L.size() > 70: L.pop_front()
	L.append({"k": k, "w": w, "t": 0.0, "dur": DFX_DUR.get(J.str(k), 0.8), "seed": randf() * 9})
static func _buf(w, b: String) -> bool: return J.t(J.gp(w, "el")) and J.seq(J.gp(J.gp(w, "el"), "buf"), b)
static func tf_hit(Tf, w, dmg, o) -> void:
	o = o if J.t(o) else {}; dmg = J.num(dmg)
	if J.t(J.gp(w, "gone")) or J.num(J.gp(w, "hp")) <= 0: return
	var pos = tf_wp(Tf, w); var x = J.num(pos[0]); var y = J.num(pos[1]); var PX = J.num(D.PX); var ws = J.iter(J.gp(Tf, "walkers"))
	if not J.t(J.gp(o, "force")) and _buf(w, "dodge") and randf() < 0.3:
		if not J.t(J.gp(o, "aura")): tf_float(Tf, x, y - 0.06, T("閃避", "閃避"), "#9cf")
		return
	if not J.t(J.gp(o, "force")):
		if _buf(w, "tough"): dmg *= 0.7
		var au = _buf(w, "aura")
		if not au:
			for q in ws:
				if not is_same(q, w) and _buf(q, "aura") and tf_alive(Tf, q) and tf_dist(tf_wp(Tf, q), [x, y]) < 200 * PX: au = true; break
		if au: dmg *= 0.85
	if J.num(J.gp(w, "target")) > 0: dmg *= 1.5
	var tr = J.gp(w, "tr")
	if J.t(J.gp(o, "aura")):
		if J.seq(tr, "runner"): dmg *= 0.5
		elif J.seq(tr, "phone") or J.seq(tr, "walkdel"): dmg *= 0.75
	if J.t(J.gp(o, "aura")) or J.t(J.gp(o, "force")):
		for q in ws:
			if J.seq(J.gp(q, "tr"), "durian") and tf_alive(Tf, q) and tf_dist(tf_wp(Tf, q), [x, y]) < 120 * PX: dmg *= 0.7; break
	if J.seq(tr, "drunk") and J.t(J.gp(o, "fright")): o = o.duplicate(); o["fright"] = 0.0
	var SQT = D.SQ_TUNE
	if J.t(J.gp(w, "sq")) and not J.t(J.gp(o, "force")) and J.num(SQT.armor) > 0: dmg = maxf(dmg * 0.25, dmg - J.num(w.max) * J.num(SQT.armor))
	if J.t(J.gp(w, "sq")) and J.num(J.gp(w, "film")) > 0 and (J.seq(J.gp(o, "src"), "aura") or (J.t(J.gp(o, "aura")) and not J.t(J.gp(o, "force")))):
		if not J.t(J.gp(w, "filmSay")) or _pnow() - J.num(w.filmSay) > 2500:
			w["filmSay"] = _pnow(); tf_float(Tf, x, y - 0.07, T("拍緊片，唔覺凍！", "拍緊片，不覺得冷！"), "#ffb0d0")
		return
	if has("StnFoes"): dmg = J.num(J.mc(G("StnFoes"), "onHit", [w, dmg, o, Tf]))
	w["hp"] = J.num(w.hp) - dmg
	if not J.t(J.gp(o, "aura")) or J.num(w.hp) <= 0: w["react"] = 0.6; J.mc(Tf, "say", [w, false])
	if not J.t(J.gp(o, "aura")): tf_float(Tf, x, y - 0.06, "-" + J.str(J.round(dmg)), "#ffd45a" if J.t(J.gp(o, "force")) else "#fff")
	if J.t(J.gp(o, "fear")): w["fear"] = 0.5
	if J.t(J.gp(o, "src")): tf_hitFx(Tf, w, J.gp(o, "src"))
	var fr = J.gp(o, "fright")
	if J.t(fr) and J.num(w.hp) > 0 and not (J.num(J.gp(w, "stay")) > 0): w["stay"] = 2.0 if (fr is bool) else fr
	if J.num(w.hp) <= 0: tf_scared(Tf, w)
static func tf_scared(Tf, w) -> void:
	var sd = J.gp(Tf, "sd"); var pos = tf_wp(Tf, w); w["gone"] = "run"; w["runT"] = 0.0
	var hs = J.iter(J.gp(w, "hist")); var tail = hs.slice(maxi(0, hs.size() - 5)); tail.reverse(); w["runPath"] = [pos] + tail
	J.mc(Tf, "say", [w, true]); var parts = J.gp(Tf, "parts")
	for j in 5: parts.append({"kind": "coin", "x": J.num(pos[0]) + Rr(-0.03, 0.03), "y": J.num(pos[1]) - 0.05, "life": 0.9 + j * 0.08, "k": -j * 0.08})
	var cap = tf_incomeCap(Tf); var wd = J.num(J.gp(w, "d"))
	var coin = floorf(J.num(w.award) * coP(cap if wd > cap else minf(J.num(sd.lv), cap)) * 1.15 * (0.8 if J.num(J.gp(sd, "badPress")) > 0 else 1.0))
	J.sp(sd, "scared", J.num(J.gp(sd, "scared")) + 1); occPush(sd, 1); J.sp(sd, "jar", J.num(J.gp(sd, "jar")) + 1)
	if fmod(J.num(sd.jar), 40.0) == 0:
		var bonus = tf_unit(Tf) * 20; _walAdd(Tf, bonus); _toast(TT("收集罐滿咗！冥幣 +{n}", "收集罐滿了！冥幣 +{n}", {"n": J.str(bonus)}))
	_walAdd(Tf, coin); J.sp(sd, "coins", J.num(J.gp(sd, "coins")) + coin); J.sp(Tf, "rateAcc", J.num(J.gp(Tf, "rateAcc")) + coin)
	tf_float(Tf, pos[0], J.num(pos[1]) - 0.09, TT("嚇走！冥幣+{n}", "嚇跑！冥幣+{n}", {"n": J.str(coin)}), "#7dffb0")
	var m = addHot(sd, J.num(D.HOT.add), J.gp(Tf, "def")); if m != "": _toast(m)
	var tr = J.gp(w, "tr")
	if J.seq(tr, "couple") and J.t(J.gp(w, "mate")) and tf_alive(Tf, w.mate):
		var mt = w.mate; tf_hit(Tf, mt, J.num(mt.max) * 0.45, {"force": true})
		if not J.t(J.gp(mt, "gone")): mt["back"] = J.num(D.CELL) * 2.5; mt["say"] = {"s": T("等埋我呀！", "等等我啊！"), "t": 1.4}
	if J.seq(tr, "groceries"):
		J.mc(Tf, "addTrace", ["veg", pos[0], pos[1], 80.0, 7.0, {"by": "auntie"}]); J.mc(Tf, "cap", [T("啲餸跌晒落地！", "菜全掉在地上！"), pos[0], J.num(pos[1]) - 0.14, {"col": "#b8f0a0", "size": 13.0, "style": "pop", "font": "sans-serif"}])
	if J.seq(tr, "rider"): J.mc(Tf, "addTrace", ["bowl", pos[0], pos[1], 90.0, 6.0, {"by": "rider"}])
	if J.seq(tr, "walkdel"):
		J.mc(Tf, "addTrace", ["bowl", pos[0], pos[1], 90.0, 6.0, {"by": "rider"}]); J.mc(Tf, "cap", [T("份外賣跌咗落地！", "外送掉在地上了！"), pos[0], J.num(pos[1]) - 0.14, {"col": "#ffd0a0", "size": 13.0, "style": "pop", "font": "sans-serif"}])
	if J.t(J.gp(w, "sq")): J.mc(Tf, "sqMember", [w, "run"])
static func tf_leak(Tf, w) -> void:
	var sd = J.gp(Tf, "sd"); J.sp(sd, "leaked", J.num(J.gp(sd, "leaked")) + 1); occPush(sd, 0); J.sp(sd, "leakAcc", J.num(J.gp(sd, "leakAcc")) + 1)
	if J.num(sd.leakAcc) >= 4: J.sp(sd, "leakAcc", 0.0); J.sp(sd, "modCur", maxf(0.9, J.num(_or(J.gp(sd, "modCur"), 0.9)) - 0.06))
	var m = addHot(sd, J.num(D.HOT.leak), J.gp(Tf, "def")); var L = J.gp(Tf, "lay"); var nd = J.gp(J.gp(L, "nodes"), J.gp(L, "last"))
	tf_float(Tf, J.num(nd[0]) - 0.08, J.num(nd[1]) - 0.04, T("漏咗一個…名氣 −18", "漏掉一個…名氣 −18"), "#ff8a8a")
	if m != "": _toast(m); J.mc(Tf, "gpWarn", ["drop", T("漏人太多，路人膽量跌咗級", "漏掉太多人，路人膽量降級了")])
	if J.t(J.gp(w, "sq")): J.mc(Tf, "sqMember", [w, "out"])
const TF_4B := {"newWalker": 1, "float": 4, "hitFx": 2, "hit": 3, "scared": 1, "leak": 1}

# 4c：特殊路人組（網紅組／探險組）邏輯；橫額／帖文／相（DOM、畫布）仍用轉譯版 sqBanner／sqShot／sqPost
static func _wn(k): var Wn = G("window"); return J.gp(Wn, k) if Wn != null else null
static func tf_sqWaveDone(Tf) -> void:
	var sd = J.gp(Tf, "sd"); J.sp(Tf, "waveNo", J.num(J.gp(Tf, "waveNo")) + 1)
	if J.t(J.gp(Tf, "sqPlan")): return
	var cd = J.gp(Tf, "sqCD"); J.sp(Tf, "sqCD", (1.0 if cd == null else J.num(cd)) - 1)
	var ok = []
	for k in D.SQUAD:
		if J.num(J.gp(sd, "lv")) >= J.num(D.SQUAD[k].minLv): ok.append(k)
	var force = _wn("SQ_FORCE")
	if ok.is_empty() or J.num(J.gp(Tf, "sqCD")) > 0 or randf() > (1.0 if J.t(force) else 0.45): return
	var kind = force if (J.t(force) and D.SQUAD.has(J.str(force))) else pick(ok)
	J.sp(Tf, "sqPlan", {"kind": kind, "wave": J.num(J.gp(Tf, "waveNo")) + 2}); J.sp(Tf, "sqCD", 3.0)
	var S0 = D.SQUAD[J.str(kind)]; var nm = T(S0.n[0], S0.n[1])
	_toast(TT("⚠ 今晚有{nm}嚟踩場！再過一組就到，快啲執好設備！", "⚠ 今晚有{nm}來踩場！再過一組就到，快點佈置好設備！", {"nm": [nm]}))
	J.mc(Tf, "sqBanner", [TT("今晚有{nm}嚟踩場！", "今晚有{nm}來踩場！", {"nm": [nm]}), T("再過一組就到・佢哋難嚇又識避設備", "再過一組就到・他們難嚇又會避開設備"), S0.tag])
static func _chk(p) -> float:
	var PX = J.num(D.PX); var CELL = J.num(D.CELL)
	if J.seq(J.gp(p, "role"), "slow"): return 1.2 * CELL
	var c = J.gp(_devL(J.gp(p, "role"), J.gp(p, "sz")), "check")
	var v = J.num(c) * PX if c != null else 0.0
	return v if v != 0 else CELL
static func tf_sqMake(Tf, kind):
	var S0 = D.SQUAD[J.str(kind)]; var sd = J.gp(Tf, "sd"); var L = J.gp(Tf, "lay"); var best = null; var bs = 1e9; var SQT = D.SQ_TUNE; var PX = J.num(D.PX)
	var posts = []; var SP = J.iter(J.gp(sd, "posts"))
	for i in SP.size():
		var p = SP[i]
		if J.t(p) and J.t(J.gp(p, "role")) and not (J.num(J.gp(p, "build")) > 0): posts.append([p, J.gp(J.gp(L, "posts"), float(i))])
	for k in int(J.num(SQT.routes)):
		var pts = route(L); var sc = 0
		for q in pts:
			for ps in posts:
				if tf_rdist(Tf, J.gp(q, "p"), ps[1]) <= _chk(ps[0]): sc += 1
		if sc < bs: bs = sc; best = pts
	var sq = {"kind": kind, "mem": [], "scared": 0.0, "leaked": 0.0, "done": false, "cheerT": 2.0}
	var altK = []
	for m in S0.members:
		if J.t(J.gp(m, "alt")): altK.append(m)
	var altPick = pick(altK) if altK.size() else null; var mems = []
	for m in S0.members:
		if not J.t(J.gp(m, "alt")) or is_same(m, altPick) or J.t(_wn("SQ_ALL")): mems.append(m)
	for j in mems.size():
		var m = mems[j]; var w = tf_newWalker(Tf, null); var hp = J.round(J.num(w.max) * J.num(SQT.hp[J.str(kind)]))
		w["sq"] = sq; w["sqRole"] = m; w["sqAcc"] = J.gp(m, "acc"); w["spr"] = J.gp(m, "spr"); w["tint"] = null; w["p"] = {"id": "sq", "n": "", "acc": null}; w["tr"] = ""; w["mate"] = null
		w["n"] = T(S0.n[0], S0.n[1]) + "・" + T(m.r[0], m.r[1]); w["hp"] = hp; w["max"] = hp; w["award"] = J.round(J.num(w.award) * 3); w["j"] = (j - (mems.size() - 1) / 2.0) * 0.016
		w["film"] = 0.0; w["filmT"] = Rr(1, 5); w["spd"] = Rr(102, 106) * PX * 1.8
		tf_mkRoute(Tf, w, best); sq.mem.append(w)
	return sq
static func tf_sqWalk(Tf, w, dt) -> bool:
	var sq = J.gp(w, "sq"); dt = J.num(dt)
	if not J.t(sq) or J.t(J.gp(w, "gone")): return false
	w["rushM"] = 1.0; var PX = J.num(D.PX); var SQT = D.SQ_TUNE
	if J.num(J.gp(w, "film")) > 0: w["film"] = J.num(w.film) - dt
	else:
		w["filmT"] = J.num(J.gp(w, "filmT")) - dt
		if J.num(w.filmT) <= 0 and (J.seq(sq.kind, "influencer") or J.seq(J.gp(w, "sqAcc"), "cam")): w["film"] = 3.0; w["filmT"] = Rr(6, 9)
	if J.num(J.gp(w, "cheerCD")) > 0: w["cheerCD"] = J.num(w.cheerCD) - dt
	else:
		w["cheerCD"] = 2.6; var mates = []
		for q in J.iter(sq.mem):
			if not is_same(q, w) and tf_alive(Tf, q) and J.num(q.hp) < J.num(q.max) * 0.9 and tf_dist(tf_wp(Tf, q), tf_wp(Tf, w)) < 150 * PX: mates.append(q)
		if mates.size() and tf_alive(Tf, w):
			for q in mates: q["hp"] = minf(J.num(q.max), J.num(q.hp) + J.num(q.max) * J.num(SQT.cheer))
			var nw = _pnow()
			if not (J.num(J.gp(sq, "cheerF")) > nw):
				sq["cheerF"] = nw + 4000; var xy = tf_wp(Tf, w); var pc = J.str(J.round(J.num(SQT.cheer) * 100))
				tf_float(Tf, xy[0], J.num(xy[1]) - 0.08, TT("隊友打氣 +{n}%", "隊友打氣 +{n}%", {"n": pc}), "#9ef0b0")
			if not J.t(J.gp(w, "say")) and randf() < 0.5:
				var used = {}
				for q in J.iter(J.gp(Tf, "walkers")):
					if J.t(J.gp(q, "say")): used[J.str(J.gp(q.say, "s"))] = true
				var o = []
				for c2 in D.SQ_CHEER:
					if not used.has(T(c2[0], c2[1])): o.append(c2)
				if o.size(): var c3 = pick(o); w["say"] = {"s": T(c3[0], c3[1]), "t": 1.3}
	if not tf_alive(Tf, w) or J.num(J.gp(w, "stay")) > 0 or J.num(J.gp(w, "block")) > 0: return false
	var sd = J.gp(Tf, "sd"); var cur = tf_wp(Tf, w); var ahead = tf_wp(Tf, w, 110 * PX); var wait = false; var rush = false
	var SP = J.iter(J.gp(sd, "posts"))
	for i in SP.size():
		var p = SP[i]
		if not J.t(p) or not J.t(J.gp(p, "role")) or J.num(J.gp(p, "build")) > 0: continue
		var role = J.str(p.role)
		if role == "slow" or role == "aura" or role == "puzzle": continue
		var s = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), float(i)); var DL = _devL(p.role, J.gp(p, "sz")); var chk = J.num(J.gp(DL, "check")) * PX
		if chk == 0 or tf_rdist(Tf, ahead, s) > chk or tf_rdist(Tf, cur, s) <= chk: continue
		var L0 = J.gp(J.gp(DL, "lv"), J.num(_or(J.gp(p, "lv"), 1.0)) - 1)
		var ready = J.num(J.gp(p, "cd")) >= J.num(L0[3]) * J.num(J.gp(J.mc(Tf, "staffMul", [p]), "cd")) * 0.8 and not J.t(J.gp(p, "win")) and J.gp(p, "anim") == null
		var blocked = has("StnFoes") and J.t(J.mc(G("StnFoes"), "blocks", [p]))
		if ready and not blocked:
			if not J.t(J.gp(w, "waited")): w["waited"] = {}
			var wv = J.num(J.gp(w.waited, float(i)))
			if wv < J.num(SQT.wait): J.sp(w.waited, float(i), wv + dt); wait = true
		else: rush = true
	if wait:
		if not J.t(J.gp(w, "say")) and randf() < dt * 0.6: w["say"] = {"s": T("等陣，嗰度有古怪……", "等一下，那裡有古怪……"), "t": 1.2}
		return true
	if rush:
		w["rushM"] = SQT.rush
		if not J.t(J.gp(w, "rushSay")): w["rushSay"] = 1.0; var xy = tf_wp(Tf, w); tf_float(Tf, xy[0], J.num(xy[1]) - 0.1, T("趁冷卻衝！", "趁冷卻衝！"), "#ffb060")
	return false
static func tf_sqMember(Tf, w, how) -> void:
	var sq = J.gp(w, "sq")
	if not J.t(sq) or J.t(J.gp(sq, "done")): return
	if J.seq(how, "run"): sq["scared"] = J.num(sq.scared) + 1
	else: sq["leaked"] = J.num(sq.leaked) + 1
	if J.num(sq.scared) + J.num(sq.leaked) < J.len(sq.mem): return
	sq["done"] = true; tf_sqEnd(Tf, sq, w)
static func tf_sqEnd(Tf, sq, last) -> void:
	var sd = J.gp(Tf, "sd"); var S0 = D.SQUAD[J.str(sq.kind)]; var win = J.num(sq.scared) > J.num(sq.leaked); var mem = J.iter(sq.mem); var dk = 0.0
	for q in mem: dk += minf(1.0, maxf(0.0, (J.num(q.max) - maxf(0.0, J.num(q.hp))) / J.num(q.max)))
	dk /= mem.size(); var smooth = not win and dk < 0.25
	if not J.t(J.gp(sd, "sqLog")): J.sp(sd, "sqLog", {"win": 0.0, "lose": 0.0, "exposed": 0.0})
	var lg = J.gp(sd, "sqLog"); var res = "win" if win else ("exposed" if smooth else "lose")
	J.sp(lg, res, J.num(J.gp(lg, res)) + 1); var kr = J.str(sq.kind) + "_" + res; J.sp(lg, kr, J.num(J.gp(lg, kr)) + 1)
	var pos = tf_wp(Tf, last); var def = J.gp(Tf, "def"); var siteN = T(J.gp(def, "n"), J.gp(def, "zh"))
	var shot = J.mc(Tf, "sqShot", [pos, win, sq])
	if win:
		var v = J.round(5 + (1 - minf(1.0, J.num(sq.leaked) / mem.size())) * 3); var m = addHot(sd, v, def); J.sp(sd, "panic", 120.0)
		var bonus = tf_unit(Tf) * 12; _walAdd(Tf, bonus); J.sp(sd, "coins", J.num(J.gp(sd, "coins")) + bonus)
		J.sp(Tf, "slowmo", 0.9); J.sp(Tf, "flash", 0.3); J.sp(Tf, "shake", 0.4)
		J.mc(Tf, "cap", [T("嚇爆！", "嚇爆！"), pos[0], J.num(pos[1]) - 0.12, {"col": "#ff3b2f", "size": 40.0, "style": "pop", "font": "serif"}])
		var s1 = TT("傳說名氣 +{v}・冥幣 +{n}", "傳說名氣 +{v}・冥幣 +{n}", {"v": J.str(v), "n": J.str(bonus)}); tf_float(Tf, pos[0], J.num(pos[1]) - 0.05, s1, "#ffd45a")
		if m != "": _toast(m)
	else:
		var v = -10.0 if smooth else -6.0; var m = addHot(sd, v, def); J.sp(sd, "badPress", 120.0)
		var s1 = TT("傳說名氣 {v}", "傳說名氣 {v}", {"v": J.str(v)}); tf_float(Tf, pos[0], J.num(pos[1]) - 0.05, s1, "#ff8a8a")
		if m != "": _toast(m); J.mc(Tf, "gpWarn", ["drop", T("嚇唔走成隊人，路人膽量跌咗級", "嚇不走整隊人，路人膽量降級了")])
	J.F_setTimeout([func(_t, _a): J.mc(Tf, "sqPost", [sq, win, smooth, shot, siteN]); return null, 900.0 if win else 300.0])
const TF_4C := {"sqWaveDone": 0, "sqMake": 1, "sqWalk": 2, "sqMember": 2, "sqEnd": 2}

# 4d：每格邏輯 tick（裝置循環 devTick／排隊／Boss／痕跡／障礙／路人特效仍經方法表呼叫）
static func tf_tick(Tf, dt) -> void:
	dt = J.num(dt); var sd = J.gp(Tf, "sd"); var L = J.gp(Tf, "lay"); var LP = J.gp(L, "posts"); var parts = J.gp(Tf, "parts"); var SP = J.iter(J.gp(sd, "posts"))
	J.mc(Tf, "queueTick", [dt])
	for i in SP.size():
		var p = SP[i]
		if J.t(p) and J.num(J.gp(p, "build")) > 0:
			p["build"] = J.num(p.build) - dt
			if randf() < dt * 8:
				var P0 = J.gp(LP, float(i)); var x = J.num(P0.x) + Rr(-0.04, 0.04); var y = J.num(P0.y) + Rr(-0.02, 0.03); var vx = Rr(-0.03, 0.03); var vy = Rr(-0.08, -0.03)
				parts.append({"x": x, "y": y, "vx": vx, "vy": vy, "life": 0.9, "kind": "smoke"})
			if J.num(p.build) <= 0: p["build"] = 0.0; _toast(T("建造完成！", "建造完成！"))
	J.mc(Tf, "bossTick", [dt]); J.mc(Tf, "traceTick", [dt]); J.mc(Tf, "obsTick", [dt])
	if has("StnFoes"): J.mc(G("StnFoes"), "update", [dt, Tf])
	SP = J.iter(J.gp(sd, "posts"))
	for i in SP.size():
		var p = SP[i]
		if J.t(p) and J.t(J.gp(p, "role")) and not (J.num(J.gp(p, "build")) > 0) and J.t(J.gp(LP, float(i))): J.sp(Tf, "_foeRole", p.role); J.mc(Tf, "devTick", [float(i), p, dt])
	J.sp(Tf, "_foeRole", "throw")
	var keep = []
	for s in J.iter(J.gp(Tf, "shots")):
		s["t"] = J.num(s.t) + dt / J.num(s.dur)
		if J.num(s.t) >= 1:
			var hs = []
			for w in J.iter(J.gp(Tf, "walkers")):
				if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), s.to) <= J.num(s.eff): hs.append(w)
			for w in hs: tf_hit(Tf, w, s.atk, {"src": "throw"})
			for j in 10:
				var vx = Rr(-0.18, 0.18); var vy = Rr(-0.3, -0.06); parts.append({"x": s.to[0], "y": J.num(s.to[1]) - 0.03, "vx": vx, "vy": vy, "life": 0.7, "kind": "shard"})
		else: keep.append(s)
	J.sp(Tf, "shots", keep)
	for p in J.iter(J.gp(sd, "posts")):
		if J.t(p) and J.t(J.gp(p, "fx")):
			p.fx["t"] = J.num(p.fx.t) + dt
			if J.num(p.fx.t) > 1.1: p["fx"] = null
	for p in J.iter(J.gp(sd, "posts")):
		if J.t(p) and J.num(J.gp(p, "auraOn")) > 0: p["auraOn"] = J.num(p.auraOn) - dt
	for e in J.iter(_or(J.gp(Tf, "dfx"), [])): e["t"] = J.num(e.t) + dt
	if J.num(J.gp(sd, "panic")) > 0: J.sp(sd, "panic", J.num(sd.panic) - dt)
	if J.num(J.gp(sd, "badPress")) > 0: J.sp(sd, "badPress", J.num(sd.badPress) - dt)
	var pk = []
	for q in J.iter(parts):
		q["life"] = J.num(q.life) - dt
		if J.seq(J.gp(q, "kind"), "coin"): q["k"] = minf(1.0, J.num(J.gp(q, "k")) + dt * 1.4)
		else: q["x"] = J.num(q.x) + J.num(q.vx) * dt; q["y"] = J.num(q.y) + J.num(q.vy) * dt; q["vy"] = J.num(q.vy) + 0.35 * dt
		if J.num(q.life) > 0: pk.append(q)
	J.sp(Tf, "parts", pk); parts = pk
	for w in J.iter(J.gp(Tf, "walkers")):
		if J.num(J.gp(w, "react")) > 0: w["react"] = J.num(w.react) - dt
		if J.num(J.gp(w, "frost")) > 0: w["frost"] = J.num(w.frost) - dt
		if J.num(J.gp(w, "fear")) > 0: w["fear"] = J.num(w.fear) - dt
		if J.t(J.gp(w, "say")):
			w.say["t"] = J.num(w.say.t) - dt
			if J.num(w.say.t) <= 0: w["say"] = null
	J.sp(Tf, "shake", maxf(0.0, J.num(J.gp(Tf, "shake")) - dt)); J.sp(Tf, "flash", maxf(0.0, J.num(J.gp(Tf, "flash")) - dt))
	if randf() < dt * 3:
		var SP2 = J.iter(J.gp(sd, "posts")); var q = -1
		for i in SP2.size():
			if J.t(SP2[i]) and J.num(J.gp(SP2[i], "auraOn")) > 0: q = i; break
		if q >= 0:
			var P0 = J.gp(LP, float(q)); var x = J.num(P0.x) + Rr(-0.1, 0.1); var y = J.num(P0.y) + Rr(-0.02, 0.1); var vx = Rr(-0.04, 0.04); var vy = Rr(-0.05, -0.01)
			parts.append({"x": x, "y": y, "vx": vx, "vy": vy, "life": 1.4, "kind": "mist"})
	var CELL = J.num(D.CELL)
	for w in J.iter(J.gp(Tf, "walkers")):
		var gone = J.gp(w, "gone")
		if J.seq(gone, "suck"): w["suckT"] = J.num(J.gp(w, "suckT")) + dt; continue
		if J.seq(gone, "run"): w["runT"] = J.num(J.gp(w, "runT")) + dt; continue
		if J.t(J.gp(w, "sq")) and tf_sqWalk(Tf, w, dt): continue
		if J.t(J.mc(Tf, "walkerFx", [w, dt])): continue
		if J.num(J.gp(w, "spin")) > 0: w["spin"] = J.num(w.spin) - dt; continue
		if J.num(J.gp(w, "stay")) > 0: w["stay"] = J.num(w.stay) - dt; continue
		if J.num(J.gp(w, "block")) > 0: w["block"] = J.num(w.block) - dt; continue
		if J.num(J.gp(w, "back")) > 0:
			var sb = J.num(w.spd) * 1.3 * dt; w["t"] = maxf(0.01, J.num(w.t) - sb); w["back"] = J.num(w.back) - sb; w["rev"] = 0.3; continue
		if J.num(J.gp(w, "rev")) > 0: w["rev"] = J.num(w.rev) - dt
		var sg = tf_wseg(Tf, w); var hide = J.t(sg) and J.t(J.gp(sg, "hide"))
		var sp = J.num(w.spd) * (4.0 if hide else 1.0) * (J.num(w.slowM) if J.num(J.gp(w, "slowT")) > 0 else 1.0) * J.num(_or(J.gp(w, "rushM"), 1.0))
		w["slowT"] = J.num(J.gp(w, "slowT")) - dt
		if J.num(w.slowT) <= 0: w["slowM"] = 1.0
		w["t"] = J.num(w.t) + sp * dt
		if J.num(w.t) > 0 and not hide:
			var pos = tf_wp(Tf, w); var h = J.gp(w, "hist"); var lp = h[h.size() - 1] if h.size() else null
			if not J.t(lp) or tf_dist(lp, pos) >= CELL:
				h.append(pos)
				if h.size() > 6: h.pop_front()
		if J.num(w.t) >= J.num(w.len): w["gone"] = "out"; tf_leak(Tf, w)
	J.sp(Tf, "_foeRole", null); var wk = []
	for w in J.iter(J.gp(Tf, "walkers")):
		var g = J.gp(w, "gone")
		if not (J.seq(g, "out") or (J.seq(g, "run") and J.num(J.gp(w, "runT")) > 2.0) or (J.seq(g, "suck") and J.num(J.gp(w, "suckT")) > 1.1)): wk.append(w)
	J.sp(Tf, "walkers", wk); var fk = []
	for f in J.iter(J.gp(Tf, "fx")):
		f["t"] = J.num(f.t) + dt
		if J.num(f.t) < 1.2: fk.append(f)
	J.sp(Tf, "fx", fk)
	var s0 = st(); var nw = now_ms()
	if J.num(J.gp(s0, "box")) < 1 and nw - J.num(J.gp(s0, "boxAt")) >= 20 * 60000: J.sp(s0, "box", 1.0)
	if J.gp(s0, "tapE") == null: J.sp(s0, "tapE", 100.0)
	if J.num(J.gp(s0, "tapE")) < 100 and nw - J.num(J.gp(s0, "tapAt")) >= 300000: J.sp(s0, "tapE", J.num(s0.tapE) + 1); J.sp(s0, "tapAt", now_ms())
	J.sp(Tf, "rateT", J.num(J.gp(Tf, "rateT")) + dt)
	if J.num(Tf.rateT) >= 60:
		var r0 = J.gp(s0, "rate"); J.sp(s0, "rate", J.num(r0) * 0.6 + J.num(J.gp(Tf, "rateAcc")) * 0.4 if J.t(r0) else J.gp(Tf, "rateAcc")); J.sp(Tf, "rateAcc", 0.0); J.sp(Tf, "rateT", 0.0); J.sp(s0, "last", now_ms()); save_()
const TF_4D := {"tick": 1}

# 4e：排隊／放行／裝置循環（devTick、fire、鬼打牆 puzzleTick）／視線 los
static func tf_los(Tf, a, b2) -> bool:
	for o in J.iter(_or(J.gp(J.gp(Tf, "lay"), "obs"), [])):
		if not J.seq(J.gp(o, "t"), "s"): continue
		var r = [J.num(o.x0) + 0.01, J.num(o.y0) + 0.008, J.num(o.x1) - 0.01, J.num(o.y1) - 0.008]
		for i in range(1, 12):
			var k = i / 12.0; var x = J.num(a[0]) + (J.num(b2[0]) - J.num(a[0])) * k; var y = J.num(a[1]) + (J.num(b2[1]) - J.num(a[1])) * k
			if x > r[0] and x < r[2] and y > r[1] and y < r[3]: return false
	return true
static func tf_queueTick(Tf, dt) -> void:
	dt = J.num(dt); var q = J.gp(Tf, "q"); var sd = J.gp(Tf, "sd"); var n = 3 + minf(3.0, J.num(sd.unlocked) - 1)
	var stt = J.str(q.st)
	if stt == "gap":
		q["t"] = J.num(q.t) - dt
		if J.num(q.t) <= 0:
			q["st"] = "form"; q["n"] = n; q["made"] = 0.0; q["t"] = 0.0; q["list"] = []
			var plan = J.gp(Tf, "sqPlan")
			if J.t(plan) and J.num(J.gp(Tf, "waveNo")) + 1 >= J.num(plan.wave):
				var sq = tf_sqMake(Tf, plan.kind); J.sp(Tf, "sqPlan", null); q["list"] = sq.mem.duplicate(); q["n"] = float(q.list.size()); q["made"] = q.n; q["sq"] = sq; q["st"] = "ready"; q["t"] = 90.0
				var S0 = D.SQUAD[J.str(sq.kind)]
				J.mc(Tf, "sqBanner", [TT("{nm}到咗門口！", "{nm}到門口了！", {"nm": J.str(S0.n[1]) if DB.lang == "zh" else J.str(S0.n[0])}), T("撳「進入」放佢哋入嚟，或者等 90 秒", "點「進入」放他們進來，或等 90 秒"), S0.tag])
	elif stt == "form":
		q["t"] = J.num(q.t) - dt
		if J.num(q.t) <= 0 and J.num(q.made) < J.num(q.n):
			q["t"] = 0.5; q["made"] = J.num(q.made) + 1; var el = null
			if J.num(J.gp(Tf, "eliteT")) <= 0:
				var ok = []
				for e in D.ELITE:
					if J.num(J.gp(sd, "scared")) >= J.num(e.rep): ok.append(e)
				if ok.size(): el = pick(ok).id; J.sp(Tf, "eliteT", Rr(75, 125))
			var nw = tf_newWalker(Tf, el)
			if not J.t(el) and has("StnFoes"):
				var fid = J.mc(G("StnFoes"), "roll", [sd.lv, q])
				if J.t(fid): J.mc(G("StnFoes"), "decorate", [nw, fid])
			q.list.append(nw)
			if J.t(nw.get("mate")) and J.num(q.made) < J.num(q.n): q["made"] = J.num(q.made) + 1; q.list.append(nw.mate)
		if J.num(q.made) >= J.num(q.n) and J.num(q.t) <= 0: q["st"] = "ready"; q["t"] = 90.0
	elif stt == "ready":
		q["t"] = J.num(q.t) - dt
		if J.num(q.t) <= 0: tf_release(Tf, false)
	J.sp(Tf, "eliteT", J.num(J.gp(Tf, "eliteT")) - dt)
static func tf_release(Tf, manual) -> bool:
	var q = J.gp(Tf, "q"); var stt = J.str(q.st)
	if stt != "ready" and not (J.t(manual) and stt == "form" and J.num(q.made) > 0): return false
	var tt = 0.0; var ls = J.iter(q.list); var W = J.gp(Tf, "walkers")
	for i in ls.size():
		var w = ls[i]
		if J.seq(J.gp(w, "tr"), "couple") and J.t(J.gp(w, "mate")) and i > 0 and is_same(ls[i - 1], w.mate): w["t"] = J.num(ls[i - 1].t) - 0.025
		else: tt -= 0.07; w["t"] = tt
		W.append(w)
	var n = ls.size(); var sd = J.gp(Tf, "sd"); J.sp(sd, "modCur", minf(1.05, J.num(_or(J.gp(sd, "modCur"), 0.9)) + 0.01)); var E = J.gp(J.gp(J.gp(Tf, "lay"), "nodes"), "0E")
	var ns = J.str(n)
	tf_float(Tf, J.num(E[0]) + 0.15, J.num(E[1]) - 0.2, TT("放咗 {n} 個人入嚟！", "放了 {n} 個人進來！", {"n": ns}) if J.t(manual) else TT("等足 90 秒，{n} 個人自己行入嚟", "等滿 90 秒，{n} 個人自己走進來", {"n": ns}), "#ffe9b0")
	q["st"] = "gap"; q["t"] = 8.0; q["list"] = []; q["made"] = 0.0; q["sq"] = null; tf_sqWaveDone(Tf); J.mc(Tf, "focusOn", [E[0], J.num(E[1]) - 0.3]); return true
static func _foeMul(p) -> float: return J.num(J.mc(G("StnFoes"), "devMul", [p])) if has("StnFoes") else 1.0
static func _pfx(Tf, p, type, tp, aura := false) -> Dictionary:
	var o = {"t": 0.0, "v": 0.0 if randf() < 0.5 else 1.0, "type": type, "k": tf_devK(Tf, p), "tx": tp[0], "ty": tp[1]}
	if aura: o["aura"] = true
	return o
static func tf_devTick(Tf, i, p, dt) -> void:
	dt = J.num(dt)
	if J.num(J.gp(p, "stun")) > 0: p["stun"] = J.num(p.stun) - dt; return
	if has("StnFoes") and J.t(J.mc(G("StnFoes"), "blocks", [p])): return
	var PX = J.num(D.PX); var CELL = J.num(D.CELL); var Dv = J.gp(D.DEV, p.role); var S0 = _devL(p.role, J.gp(p, "sz")); var lvi = J.num(_or(J.gp(p, "lv"), 1.0))
	var L0 = J.gp(J.gp(S0, "lv"), lvi - 1); var M = J.mc(Tf, "staffMul", [p]); var spot = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), J.num(i)); var role = J.str(p.role)
	var amb = (role == "scare" or role == "trap") and J.t(J.mc(Tf, "ambush", [i]))
	var rd = func(w): return tf_rdist(Tf, tf_wp(Tf, w), spot)
	var live = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if tf_alive(Tf, w): live.append(w)
	var atk = J.num(L0[2]) * J.num(M.atk) * (1.3 if amb else 1.0) * _foeMul(p); var reload = J.num(L0[3]) * J.num(M.cd)
	if role == "puzzle": tf_puzzleTick(Tf, i, p, L0, S0, live, rd, atk, M, dt); return
	if role == "slow":
		var R1 = J.num(J.gp(J.gp(S0, "area"), lvi - 1)) * CELL * 0.85; var on = []
		for w in live:
			if rd.call(w) <= R1: on.append(w)
		for w in on: w["slowM"] = minf(J.num(w.slowM) if J.num(J.gp(w, "slowT")) > 0 else 1.0, 1 - J.num(L0[5]) * _foeMul(p)); w["slowT"] = 0.5; w["frost"] = 0.4
		p["auraOn"] = 0.6 if on.size() else J.gp(p, "auraOn")
		p["cd"] = J.num(J.gp(p, "cd")) + dt
		if on.size() and J.num(p.cd) >= reload:
			p["cd"] = 0.0
			for w in on: tf_hit(Tf, w, atk, {"fear": 1.0, "src": "slow"})
			if not J.t(J.gp(p, "fx")): p["fx"] = _pfx(Tf, p, "light", tf_wp(Tf, on[0]), true)
		return
	if J.t(J.gp(p, "win")):
		p.win["t"] = J.num(p.win.t) - dt; var eff = J.num(S0.eff) * PX
		for w in live:
			if not J.t(J.mc(p.win.hit, "has", [w])) and rd.call(w) <= eff:
				J.mc(p.win.hit, "add", [w]); tf_hit(Tf, w, atk, {"fear": 1.0, "aura": 1.0, "src": "aura"} if role == "aura" else {"fright": true, "src": p.role})
		if J.num(p.win.t) <= 0: p["win"] = null; p["cd"] = 0.0
		return
	if J.gp(p, "anim") != null:
		p["anim"] = J.num(p.anim) - dt
		if J.num(p.anim) <= 0:
			p["anim"] = null
			if role == "throw": tf_fire(Tf, i, p, atk, S0, live); p["cd"] = 0.0
			else: p["win"] = {"t": maxf(1.0, J.num(S0.dl)) / 60.0, "hit": J.new_("Set", [])}
		return
	p["cd"] = J.num(J.gp(p, "cd")) + dt
	if J.num(p.cd) < reload: return
	var chk = J.num(S0.check) * PX; var inC = []
	for w in live:
		if rd.call(w) <= chk and ((role != "scare" and role != "throw") or tf_los(Tf, [spot.x, spot.y], tf_wp(Tf, w))): inC.append(w)
	if inC.is_empty():
		if role == "scare":
			for w in live:
				if rd.call(w) <= chk: p["blind"] = 0.5; break
		return
	p["anim"] = J.num(S0.dd) / 60.0; var tg = _ssort(inC, func(w): return -J.num(w.t))[0]; var tp = tf_wp(Tf, tg)
	if role == "aura":
		p["auraOn"] = 1.0; p["flo"] = J.num(J.gp(p, "flo")) - reload
		if J.num(p.flo) <= 0 and not J.t(J.gp(p, "fx")): p["flo"] = Rr(3.5, 5.5); p["fx"] = _pfx(Tf, p, "cold", tp, true)
		return
	p["fx"] = _pfx(Tf, p, J.gp(Dv, "kind"), tp)
	if amb: tf_float(Tf, spot.x, J.num(spot.y) - 0.1, T("埋伏！驚嚇 ×1.3", "埋伏！驚嚇 ×1.3"), "#ffb060")
	if role != "throw": J.mc(Tf, "focusOn", [spot.x, spot.y])
	if role == "scare": J.sp(Tf, "shake", 0.28); J.sp(Tf, "flash", 0.18)
static func tf_fire(Tf, i, p, atk, S0, live) -> void:
	var spot = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), J.num(i)); var seen = []; var walking = []
	for w in live:
		if tf_los(Tf, [spot.x, spot.y], tf_wp(Tf, w)): seen.append(w)
	for w in seen:
		if not (J.num(J.gp(w, "stay")) > 0) and not (J.num(J.gp(w, "block")) > 0): walking.append(w)
	var src = walking if walking.size() else seen
	if src.is_empty(): randf(); return
	var tg = pick(src)
	var to = tf_wp(Tf, tg, 100 * J.num(D.PX))
	J.gp(Tf, "shots").append({"from": [spot.x, J.num(spot.y) - 0.05], "to": to, "t": 0.0, "dur": 0.55, "eff": J.num(S0.eff) * J.num(D.PX), "atk": atk})
	p["fx"] = _pfx(Tf, p, "paper", tf_wp(Tf, tg))
const PZ_SAY := [["又行返嚟呢度？", "又走回這裡？"], ["出口喺邊呀？", "出口在哪啊？"], ["明明行緊直路……", "明明走著直路……"], ["我哋係咪兜緊圈？", "我們是不是在繞圈？"]]
static func tf_puzzleTick(Tf, i, p, L0, S0, live, rd, atk, M, dt) -> void:
	var spot = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), J.num(i)); var mx = J.num(L0[1]) * J.num(M.hp); var fi = J.num(i)
	if J.gp(p, "ph") == null: p["ph"] = mx
	var chk = J.num(S0.check) * J.num(D.PX); var inR = []
	for w in live:
		if rd.call(w) <= chk: inR.append(w)
	if J.num(J.gp(p, "solved")) > 0:
		p["solved"] = J.num(p.solved) - dt
		for w in inR:
			var pz = J.gp(w, "pzIn")
			if not J.seq(J.gp(w, "pzSkip"), fi) and (not J.t(pz) or not J.seq(J.gp(pz, "i"), fi)): w["pzIn"] = {"i": fi, "t": w.t}
		for w in live:
			if J.seq(J.gp(w, "pzSkip"), fi) and rd.call(w) > chk: w["pzSkip"] = null
		if J.num(p.solved) <= 0:
			p["solved"] = 0.0; p["ph"] = mx; var n = 0
			for w in live:
				var pz = J.gp(w, "pzIn")
				if J.t(pz) and J.seq(J.gp(pz, "i"), fi):
					if rd.call(w) <= chk: w["t"] = pz.t; w["block"] = 0.3; w["pulled"] = 1.2; n += 1
					w["pzIn"] = null
			var ns = J.str(n)
			tf_float(Tf, spot.x, J.num(spot.y) - 0.07, TT("鬼打牆重新圍返！{n} 個人又兜返轉頭", "鬼打牆重新圍起！{n} 個人又繞回頭", {"n": ns}) if n else T("鬼打牆重新圍返！", "鬼打牆重新圍起！"), "#c084ff")
		return
	if inR.is_empty(): return
	for w in inR:
		w["block"] = 0.15; w["puz"] = fi; w["fear"] = 0.5; w["lost"] = 0.3
		if not J.t(J.gp(w, "say")) and randf() < 0.01:
			var opts = []
			for s in PZ_SAY: opts.append(T(s[0], s[1]))
			w["say"] = {"s": pick(opts), "t": 1.4}
	var LS = J.num(_or(J.gp(L0, 6.0), 1.0)); var sm = 0.0
	for w in inR:
		var d = J.num(w.d); var d2 = d if d <= LS else LS + ceilf((d - LS) * 0.45)
		sm += (J.num(w.el.atk) if J.t(J.gp(w, "el")) else 10.0) * hpP(d2)
	var avg = sm / inR.size()
	p["ph"] = J.num(p.ph) - avg * sqrt(inR.size()) * dt; p["crack"] = 0.2
	p["cd"] = J.num(J.gp(p, "cd")) + dt
	if J.num(p.cd) >= J.num(L0[3]) * J.num(M.cd):
		p["cd"] = 0.0
		for w in inR: tf_hit(Tf, w, atk, {"fear": 1.0, "aura": 1.0, "src": "puzzle"})
		if not J.t(J.gp(p, "fx")): p["fx"] = _pfx(Tf, p, "phone", tf_wp(Tf, inR[0]))
	if J.num(p.ph) <= 0:
		p["ph"] = 0.0; p["solved"] = L0[4]
		for w in inR: w["block"] = 0.0; w["puz"] = null; w["pzSkip"] = fi
		var ns = J.str(inR.size()); tf_float(Tf, spot.x, J.num(spot.y) - 0.07, TT("鬼打牆畀 {n} 個人合力衝破！", "鬼打牆被 {n} 個人合力衝破！", {"n": ns}), "#9cf")
const TF_4E := {"los": 2, "queueTick": 1, "release": 1, "devTick": 3, "fire": 5, "puzzleTick": 9}

# 4f：反應／字幕／痕跡／連環跌／路人特性
static func _bossD(Tf) -> float: return J.num(D.BOSS_DMG) * J.num(_or(J.gp(Tf, "bg"), 1.0))
static func _asgn(base: Dictionary, o) -> Dictionary:
	if o is Dictionary:
		for k in o: base[k] = o[k]
	return base
static func tf_lore(Tf, k):
	var LO = J.gp(Tf, "LORE"); var L = J.gp(LO, k)
	if not J.t(L): L = J.gp(LO, "_")
	return J.gp(LO, L.same) if J.t(J.gp(L, "same")) else L
static func tf_cap(Tf, text, x, y, o) -> void:
	if not J.t(J.gp(Tf, "caps")): J.sp(Tf, "caps", [])
	J.gp(Tf, "caps").append(_asgn({"text": text, "x": x, "y": y, "t": 0.0, "life": 1.4, "size": 15.0, "col": "#f4e8ff", "font": "serif", "style": "pop"}, o))
static func tf_act(_Tf, w, pose, t, o) -> void: w["act"] = _asgn({"pose": pose, "t": t, "hold": true, "rot": 0.0}, o)
static func _pk(a: Array):
	var o = []
	for s in a: o.append(T(s[0], s[1]))
	return pick(o)
static func tf_react(Tf, w, kind) -> void:
	tf_wp(Tf, w); var K = kind if J.t(kind) else pick(["scream", "kneel", "head", "fall", "flee"])
	if K == "scream": tf_act(Tf, w, "startle", 1.2, null); w["say"] = {"s": _pk([["呀————！", "啊————！"], ["有鬼呀！！", "有鬼啊！！"], ["救命！！", "救命！！"]]), "t": 1.3}
	elif K == "kneel": tf_act(Tf, w, "cower", 1.6, null); w["say"] = {"s": _pk([["唔好搞我……", "不要搞我……"], ["對唔住對唔住……", "對不起對不起……"]]), "t": 1.4}
	elif K == "head": tf_act(Tf, w, "tremble", 1.5, null); w["say"] = {"s": _pk([["我乜都睇唔到……", "我什麼都看不到……"], ["唔好望唔好望……", "別看別看……"]]), "t": 1.3}
	elif K == "fall": tf_act(Tf, w, "cower", 1.4, {"rot": (-1.0 if randf() < 0.5 else 1.0) * 1.2}); w["say"] = {"s": T("哎呀！", "哎呀！"), "t": 1.0}
	else: w["back"] = J.num(D.CELL) * 1.5; w["say"] = {"s": _pk([["走呀！！", "快跑！！"], ["我唔行喇！", "我不走了！"]]), "t": 1.2}
static func tf_bump(Tf, w0, rad) -> void:
	var R0 = (J.num(rad) if J.t(rad) else 50.0) * J.num(D.PX)
	for o in J.iter(J.gp(Tf, "walkers")):
		if not is_same(o, w0) and tf_alive(Tf, o) and not J.t(J.gp(o, "act")) and tf_dist(tf_wp(Tf, o), tf_wp(Tf, w0)) < R0:
			tf_act(Tf, o, "startle", 0.6, {"rot": 0.35}); o["say"] = {"s": _pk([["咪推呀！", "別推啊！"], ["做咩撞我！", "幹嘛撞我！"]]), "t": 0.9}
static func tf_reroute(Tf, w) -> bool:
	var L = J.gp(Tf, "lay"); var sg = tf_wseg(Tf, w); var E = J.gp(L, "edges")
	if not J.t(sg) or not J.t(J.gp(sg, "k")) or not J.t(J.gp(E, sg.k)): return false
	var pos = tf_wp(Tf, w); var nx = J.iter(J.gp(E, sg.k)); var cur = J.gp(sg, "nk"); var alt = []
	for n in nx:
		if not J.seq(n, cur): alt.append(n)
	var K2 = pick(alt) if alt.size() else null
	if not J.t(K2): return false
	var NS = J.gp(L, "nodes"); var pts = [{"p": pos, "k": "@"}, {"p": J.gp(NS, sg.k), "k": sg.k}]; var k = K2; var g = 0; var prev = sg.k
	while J.t(k) and g < 160:
		g += 1
		pts.append({"p": J.gp(NS, k), "k": k, "hide": J.t(J.mc(J.gp(L, "hide"), "has", [J.str(prev) + ">" + J.str(k)]))})
		var n2 = J.gp(E, k)
		if not J.t(n2) or J.len(n2) == 0: break
		prev = k; k = pick(J.iter(n2))
	tf_mkRoute(Tf, w, pts); w["t"] = 0.001; return true
static func tf_addTrace(Tf, kind, x, y, r, life, o) -> void:
	if not J.t(J.gp(Tf, "traces")): J.sp(Tf, "traces", [])
	J.gp(Tf, "traces").append(_asgn({"kind": kind, "x": x, "y": y, "r": J.num(r) * J.num(D.PX), "life": life, "t": 0.0, "seen": J.new_("Set", [])}, o))
static func tf_segDist(_Tf, p, a, b) -> float:
	var ax = J.num(a[0]); var ay = J.num(a[1]) * 1.5; var bx = J.num(b[0]); var by = J.num(b[1]) * 1.5; var px = J.num(p[0]); var py = J.num(p[1]) * 1.5
	var dx = bx - ax; var dy = by - ay; var l = dx * dx + dy * dy
	if l == 0: l = 1e-9
	var t = maxf(0.0, minf(1.0, ((px - ax) * dx + (py - ay) * dy) / l)); return _hyp(px - ax - dx * t, py - ay - dy * t)
static func tf_chainFall(Tf, w0) -> void:
	var cur = w0; var done = [w0]; var n = 0; var PX = J.num(D.PX)
	for i in 4:
		var p0 = tf_wp(Tf, cur); var cs = []
		for o in J.iter(J.gp(Tf, "walkers")):
			if not tf_alive(Tf, o): continue
			var dn = false
			for d in done:
				if is_same(d, o): dn = true; break
			if dn: continue
			var dd = tf_dist(tf_wp(Tf, o), p0)
			if dd < 90 * PX: cs.append([o, dd])
		if cs.is_empty(): break
		var o = _ssort(cs, func(a): return a[1])[0][0]; done.append(o); n += 1
		o["cb3c"] = 1.0; tf_act(Tf, o, "cower", 1.6 + i * 0.2, {"rot": (-1.0 if i % 2 else 1.0) * 1.25}); tf_hit(Tf, o, _bossD(Tf) * 0.2, {"force": true, "aura": 1.0})
		o["say"] = {"s": _pk([["哎呀！", "哎呀！"], ["咪推呀！", "別推啊！"], ["撞到我喇！", "撞到我了！"]]), "t": 1.2}; cur = o
	if n >= 2:
		var xy = tf_wp(Tf, w0); var ns = J.str(n); tf_cap(Tf, TT("連環跌 ×{n}！", "連環跌倒 ×{n}！", {"n": ns}), xy[0], J.num(xy[1]) - 0.16, {"col": "#ffb0b0", "style": "pop", "size": 16.0})
static func tf_traceTick(Tf, dt) -> void:
	dt = J.num(dt); var TR = []; var CELL = J.num(D.CELL); var BD = J.num(D.BOSS_DMG); var bg = J.num(_or(J.gp(Tf, "bg"), 1.0))
	for r in J.iter(_or(J.gp(Tf, "traces"), [])):
		r["t"] = J.num(r.t) + dt
		if J.num(r.t) < J.num(r.life): TR.append(r)
	J.sp(Tf, "traces", TR)
	for w in J.iter(J.gp(Tf, "walkers")):
		if not tf_alive(Tf, w): continue
		var p = tf_wp(Tf, w); var on = []; var ks = {}
		for r in TR:
			if tf_dist(p, [r.x, r.y]) < J.num(r.r): on.append(r)
		for r in on: ks[J.str(r.kind)] = true
		if on.size():
			for r in TR:
				if tf_dist(p, [r.x, r.y]) < J.num(r.r) + 0.12: ks[J.str(r.kind)] = true
		if on.is_empty(): continue
		var x = p[0]; var y = J.num(p[1])
		if ks.has("hair") and ks.has("ice") and not J.t(J.gp(w, "cb1")):
			w["cb1"] = 1.0; tf_act(Tf, w, "cower", 2.6, {"rot": 1.3}); tf_hit(Tf, w, BD * bg * 0.6, {"force": true})
			tf_cap(Tf, T("冰髮！跣到四腳朝天！", "冰髮！滑倒在地！"), x, y - 0.1, {"col": "#bfe8ff", "style": "shake", "size": 17.0, "font": "serif"}); J.sp(Tf, "tint", {"col": "rgba(150,210,255,0.25)", "t": 0.8}); continue
		if ks.has("coins") and ks.has("notes") and not J.t(J.gp(w, "cb2")):
			w["cb2"] = 1.0; tf_act(Tf, w, "cower", 3.5, null); w["target"] = 5.0; w["say"] = {"s": T("有錢執呀！", "有錢撿啊！"), "t": 1.5}
			tf_cap(Tf, T("成班人蹲低執錢！（受嚇 ×1.5）", "一群人蹲下撿錢！（受驚 ×1.5）"), x, y - 0.12, {"col": "#ffe08a", "style": "pop", "size": 15.0}); continue
		if ks.has("debt") and J.num(J.gp(w, "amnesia")) > 0 and not (J.num(J.gp(w, "back")) > 0) and not (J.num(J.gp(w, "dbCd")) > 0):
			w["dbCd"] = 1.6; w["cb3"] = J.num(J.gp(w, "cb3")) + 1; w["back"] = CELL * 1.6; tf_bump(Tf, w, 55.0)
			w["say"] = {"s": _pk([["咦？我行過嚟咩？", "咦？我走過來了嗎？"], ["又係你！", "又是你！"]]), "t": 1.2}; tf_hit(Tf, w, BD * 0.25, {"force": true, "aura": 1.0}); tf_chainFall(Tf, w)
			tf_cap(Tf, T("窄口嚟回撞！", "窄口來回撞！"), x, y - 0.1, {"col": "#ff9a9a", "style": "shake", "size": 15.0}); continue
		for r in on:
			var kd = J.str(r.kind)
			if J.t(J.mc(r.seen, "has", [w])):
				if kd in ["hair", "ice", "paper", "clink", "veg"]:
					w["slowM"] = minf(J.num(w.slowM) if J.num(J.gp(w, "slowT")) > 0 else 1.0, 0.6 if (kd == "paper" or kd == "veg") else 0.5); w["slowT"] = 0.3
					if kd == "clink": w["fear"] = 0.5
				continue
			J.mc(r.seen, "add", [w])
			if kd == "veg":
				if randf() < 0.3: tf_act(Tf, w, "cower", 1.2, {"rot": 1.1}); w["say"] = {"s": T("踩親啲菜心！", "踩到菜心了！"), "t": 1.0}
			elif kd == "hair":
				if randf() < 0.45: tf_act(Tf, w, "cower", 1.3, {"rot": 1.1}); w["say"] = {"s": T("啲頭髮好滑！", "頭髮好滑！"), "t": 1.0}
			elif kd == "ice":
				if randf() < 0.45: tf_act(Tf, w, "cower", 1.3, {"rot": -1.1}); w["frost"] = 1.2
			elif kd == "shadow": w["back"] = CELL * 1.2; w["say"] = {"s": _pk([["頭先嗰個白影係咩？", "剛剛那個白影是什麼？"], ["我唔過去喇……", "我不過去了……"]]), "t": 1.4}
			elif kd == "bowl": tf_act(Tf, w, "idle", 1.6, null); w["say"] = {"s": T("邊個個碗喺度轆？", "誰的碗在滾？"), "t": 1.3}
			elif kd == "claw": w["fear"] = 1.5; tf_hit(Tf, w, BD * bg * 0.15, {"force": true, "aura": 1.0})
			elif kd == "coins" or kd == "notes": tf_act(Tf, w, "cower", 1.6, null); w["say"] = {"s": T("跌咗啲散紙！", "掉了零錢！") if kd == "coins" else T("有張銀紙！", "有張鈔票！"), "t": 1.2}
			elif kd == "cloth":
				if tf_reroute(Tf, w): w["say"] = {"s": T("嗰邊有白布……行第二條路", "那邊有白布……走另一條"), "t": 1.4}
			elif kd == "ring": tf_hit(Tf, w, BD * bg * 0.35, {"force": true, "fright": 1.0}); tf_react(Tf, w, "scream")
			elif kd == "soup": w["amnesia"] = 6.0; w["back"] = CELL; w["say"] = {"s": T("我頭先想去邊？", "我剛剛要去哪？"), "t": 1.3}
			elif kd == "debt": w["back"] = CELL * 1.2; tf_bump(Tf, w, 50.0); w["say"] = {"s": T("唔好搵我！", "別找我！"), "t": 1.2}
			elif kd == "clink": w["fear"] = 1.0; w["say"] = {"s": T("邊個喺度數錢？", "誰在數錢？"), "t": 1.2}
	var ck = []
	for q in J.iter(_or(J.gp(Tf, "caps"), [])):
		q["t"] = J.num(q.t) + dt
		if J.num(q.t) < J.num(q.life): ck.append(q)
	J.sp(Tf, "caps", ck)
	var tn = J.gp(Tf, "tint")
	if J.t(tn):
		tn["t"] = J.num(tn.t) - dt
		if J.num(tn.t) <= 0: J.sp(Tf, "tint", null)
static func _postXY(Tf, i): var s = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), float(i)); return [s.x, s.y]
static func tf_traitTick(Tf, w, dt) -> void:
	dt = J.num(dt); w["tT"] = J.num(J.gp(w, "tT")) - dt; var p0 = tf_wp(Tf, w); var PX = J.num(D.PX); var tr = J.str(J.gp(w, "tr")); var SP = J.iter(J.gp(J.gp(Tf, "sd"), "posts")); var tT = J.num(w.tT)
	if tr == "torch" and tT <= 0:
		w["tT"] = 6.0; var best = -1; var bd = 1e9
		for i in SP.size():
			var p = SP[i]
			if not J.t(p) or not J.t(J.gp(p, "role")) or J.num(J.gp(p, "build")) > 0: continue
			var sp = _postXY(Tf, i); var d = tf_dist(p0, sp)
			if d < 200 * PX and d < bd and tf_los(Tf, p0, sp): bd = d; best = i
		if best >= 0:
			var p = SP[best]; p["stun"] = 2.5; w["beam"] = {"i": float(best), "t": 1.0}
			w["say"] = {"s": _pk([["邊個喺度？照下先！", "誰在那？先照一下！"], ["出嚟！我見到你喇！", "出來！我看到你了！"]]), "t": 1.4}
			var sp = _postXY(Tf, best); tf_cap(Tf, T("電筒照住！設備停 2.5 秒", "手電筒照住！設備停 2.5 秒"), sp[0], J.num(sp[1]) - 0.1, {"col": "#fff3b0", "size": 12.0, "style": "pop", "font": "sans-serif"})
	elif tr == "calm" and tT <= 0:
		w["tT"] = 1.0
		for q in J.iter(J.gp(Tf, "walkers")):
			if not is_same(q, w) and tf_alive(Tf, q) and tf_dist(tf_wp(Tf, q), p0) < 120 * PX:
				q["hp"] = minf(J.num(q.max), J.num(q.hp) + J.num(q.max) * 0.02)
				if J.num(J.gp(q, "stay")) > 0.6: q["stay"] = J.num(q.stay) - 0.5
				q["calmFx"] = 0.6
	elif tr == "photo" and tT <= 0:
		w["tT"] = Rr(5, 9); tf_act(Tf, w, "idle", 1.5, null); w["flash"] = 0.25; w["say"] = {"s": T("影張相先！", "先拍張照！"), "t": 1.2}
		for i in SP.size():
			var p = SP[i]
			if J.t(p) and J.t(J.gp(p, "role")) and tf_dist(p0, _postXY(Tf, i)) < 150 * PX: p["stun"] = maxf(J.num(J.gp(p, "stun")), 1.0)
	elif tr == "emf" and tT <= 0:
		w["tT"] = Rr(7, 10); var near = false
		for i in SP.size():
			var p = SP[i]
			if J.t(p) and J.t(J.gp(p, "role")) and not (J.num(J.gp(p, "build")) > 0) and tf_dist(p0, _postXY(Tf, i)) < 160 * PX: near = true
		if near:
			tf_act(Tf, w, "idle", 1.4, null); tf_float(Tf, p0[0], J.num(p0[1]) - 0.09, T("嗶嗶嗶——", "嗶嗶嗶——"), "#9ef07a")
			w["say"] = {"s": _pk([["讀數爆錶！就喺呢度！", "讀數爆表！就在這裡！"], ["等等，我量多次先！", "等等，我再量一次！"]]), "t": 1.3}
	elif tr == "drunk" and tT <= 0:
		w["tT"] = Rr(3, 6)
		if randf() < 0.45: w["back"] = J.num(D.CELL) * 0.7; w["say"] = {"s": _pk([["嗝～行錯路……", "嗝～走錯路……"], ["再飲多杯……", "再喝一杯……"]]), "t": 1.2}
	elif tr == "couple" and J.t(J.gp(w, "mate")) and tT <= 0:
		w["tT"] = Rr(6, 10)
		if randf() < 0.5: var re = J.iter(J.gp(w.p, "re")); var a = pick(re); var b = pick(re); w["say"] = {"s": T(a[0], b[1]), "t": 1.2}
	if J.t(J.gp(w, "beam")):
		w.beam["t"] = J.num(w.beam.t) - dt
		if J.num(w.beam.t) <= 0: w["beam"] = null
	if J.num(J.gp(w, "flash")) > 0: w["flash"] = J.num(w.flash) - dt
	if J.num(J.gp(w, "calmFx")) > 0: w["calmFx"] = J.num(w.calmFx) - dt
static func tf_walkerFx(Tf, w, dt) -> bool:
	dt = J.num(dt)
	if J.t(J.gp(w, "tr")) and tf_alive(Tf, w): tf_traitTick(Tf, w, dt)
	for f in ["amnesia", "target", "breath", "dbCd"]:
		if J.num(J.gp(w, f)) > 0: w[f] = J.num(w[f]) - dt
	if J.t(J.gp(w, "lift")):
		w.lift["t"] = J.num(w.lift.t) + dt
		if J.num(w.lift.t) >= J.num(w.lift.dur):
			w["lift"] = null; tf_act(Tf, w, "cower", 1.2, {"rot": 1.2}); tf_hit(Tf, w, _bossD(Tf) * 0.3, {"force": true, "fright": 1.0}); w["say"] = {"s": T("呀——！", "啊——！"), "t": 1.0}
		return true
	if J.t(J.gp(w, "fly")):
		w.fly["t"] = J.num(w.fly.t) + dt
		if J.num(w.fly.t) >= J.num(w.fly.dur): w["fly"] = null; tf_act(Tf, w, "cower", 1.3, {"rot": 1.3}); w["say"] = {"s": T("痛呀……", "好痛……"), "t": 1.0}
		return true
	if J.t(J.gp(w, "chase")):
		w.chase["t"] = J.num(w.chase.t) + dt
		if randf() < dt * 3: tf_bump(Tf, w, 45.0)
		if J.num(w.chase.t) >= J.num(w.chase.dur): w["chase"] = null
		return true
	if J.t(J.gp(w, "act")):
		w.act["t"] = J.num(w.act.t) - dt
		if J.num(w.act.t) <= 0: w["act"] = null
		elif J.t(w.act.hold): return true
	return false
const TF_4F := {"lore": 1, "cap": 4, "act": 4, "react": 2, "bump": 2, "reroute": 1, "addTrace": 6, "segDist": 3, "chainFall": 1, "traceTick": 1, "traitTick": 2, "walkerFx": 2}

# 4g：有名鬼（Boss）巡邏／預兆／出手
static func tf_bpos(Tf, B) -> Array:
	var NS = J.gp(J.gp(Tf, "lay"), "nodes"); var A = J.gp(NS, B.a); var C = J.gp(NS, B.b)
	if not J.t(C): C = A
	var k = J.num(B.k); return [J.num(A[0]) + (J.num(C[0]) - J.num(A[0])) * k, J.num(A[1]) + (J.num(C[1]) - J.num(A[1])) * k]
static func _bad0(k: String) -> bool: return k.ends_with("E") or k.ends_with("X") or k.contains("c_") or k.contains("~")
static func tf_bossTick(Tf, dt) -> void:
	dt = J.num(dt); var sd = J.gp(Tf, "sd"); var L = J.gp(Tf, "lay"); var PX = J.num(D.PX); var E = J.gp(L, "edges")
	var ids = []
	for id in J.iter(_or(J.gp(sd, "bosses"), [])):
		if J.t(ghost(id)): ids.append(id)
	J.sp(sd, "bosses", ids)
	if not J.t(J.gp(sd, "bEn")): J.sp(sd, "bEn", {})
	var BS = J.gp(Tf, "bosses")
	for id in ids:
		var has_b = false
		for b in J.iter(BS):
			if J.seq(J.gp(b.g, "id"), id): has_b = true; break
		if has_b: continue
		var g = ghost(id); var ks0 = []
		for k in J.keys(J.gp(L, "nodes")):
			var ks = J.str(k)
			if ks.length() and ks[0] == "0" and not _bad0(ks): ks0.append(k)
		var mid = ks0[int(floor(ks0.size() * 0.6))] if int(floor(ks0.size() * 0.6)) < ks0.size() else "0E"
		var used = []
		for q in J.iter(BS): used.append(q.a)
		var a0 = null
		for k in ks0.slice(int(floor(ks0.size() * 0.45))):
			var inu = false
			for u in used:
				if J.seq(u, k): inu = true; break
			if not inu and J.len(_or(J.gp(E, k), [])) > 0: a0 = k; break
		if a0 == null: a0 = mid
		var eg = J.gp(E, a0)
		if not J.t(eg): eg = J.gp(E, "0E")
		var bb = pick(J.iter(eg)); var cd = Rr(2, 4)
		BS.append({"g": g, "a": a0, "b": bb, "k": 0.5, "dir": 1.0, "cd": cd, "stay": 0.0, "en": _or(J.gp(J.gp(sd, "bEn"), id), 0.0), "fx": null, "hitSet": null})
	var keep = []
	for b in J.iter(BS):
		for id in ids:
			if J.seq(J.gp(b.g, "id"), id): keep.append(b); break
	J.sp(Tf, "bosses", keep); BS = keep
	if BS.size():
		var s = 0.0
		for b in BS: s += _grow(b.g)
		J.sp(Tf, "bg", s / BS.size())
	else: J.sp(Tf, "bg", 1.0)
	for B in BS:
		B["sealed"] = J.mc(G("StnFoes"), "isSealed", [B]) if has("StnFoes") else 0.0
		if J.num(B.sealed) > 0: continue
		var HD = J.gp(L, "hide"); var hid = J.t(J.mc(HD, "has", [J.str(B.a) + ">" + J.str(B.b)])) or J.t(J.mc(HD, "has", [J.str(B.b) + ">" + J.str(B.a)])); B["hid"] = hid
		if J.num(B.stay) > 0:
			B["stay"] = J.num(B.stay) - dt; B["pt"] = J.num(B.get("pt")) + dt
			if J.seq(B.get("ph"), "omen") and J.num(B.pt) >= 1.3:
				B["ph"] = "strike"; B["pt"] = 0.0; tf_loreStrike(Tf, B); B["fx"] = {"t": 0.0, "k": "_", "at": tf_bpos(Tf, B), "tg": J.gp(J.gp(B, "sx"), "tp")}
			elif J.seq(B.get("ph"), "strike") and J.num(B.pt) >= 1.2: B["ph"] = "rest"; B["pt"] = 0.0
			if J.t(B.get("fx")):
				B.fx["t"] = J.num(B.fx.t) + dt
				if J.num(B.fx.t) > 1.1: B["fx"] = null
			if J.num(B.stay) <= 0: B["stay"] = 0.0; B["cd"] = bossCD(B.g); B["ph"] = null; B["fx"] = null
			continue
		tf_bstep(Tf, B, 100 * PX * (4.0 if hid else 1.0) * dt)
		B["cd"] = J.num(B.cd) - dt
		if J.num(B.cd) > 0 or B.hid: continue
		var pos = tf_bpos(Tf, B); var LN = tf_lore(Tf, B.g.k); var near = []
		for w in J.iter(J.gp(Tf, "walkers")):
			if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), pos) <= J.num(LN.r) * PX: near.append(w)
		if near.is_empty(): continue
		B["stay"] = 6.0; B["ph"] = "omen"; B["pt"] = 0.0; B["tg"] = near[0]; tf_loreOmen(Tf, B); B["en"] = minf(100.0, J.num(B.en) + 14); J.sp(J.gp(sd, "bEn"), B.g.id, B.en); J.mc(Tf, "focusOn", [pos[0], pos[1]])
		LN = tf_lore(Tf, B.g.k); tf_float(Tf, pos[0], pos[1] - 0.13, J.str(B.g.name) + "・" + T(LN.n[0], LN.n[1]), "#e6c8ff")
static func _noOut(a) -> Array:
	var o = []
	for n in J.iter(_or(a, [])):
		if not J.seq(n, "OUT"): o.append(n)
	return o
static func tf_bstep(Tf, B, step) -> void:
	step = J.num(step); var L = J.gp(Tf, "lay"); var NS = J.gp(L, "nodes"); var E = J.gp(L, "edges"); var PR = J.gp(L, "preds"); var guard = 0
	while step > 0 and guard < 8:
		guard += 1
		var A = J.gp(NS, B.a); var C = J.gp(NS, B.b); var ln = tf_dist(A, C)
		if ln == 0: ln = 1e-6
		var left = (1 - J.num(B.k)) * ln
		if step < left: B["k"] = J.num(B.k) + step / ln; return
		step -= left; B["k"] = 0.0; var cur = B.b; var nx
		if J.num(B.dir) > 0:
			nx = _noOut(J.gp(E, cur))
			if nx.is_empty(): B["dir"] = -1.0; nx = J.iter(_or(J.gp(PR, cur), []))
		else:
			nx = J.iter(_or(J.gp(PR, cur), []))
			if nx.is_empty(): B["dir"] = 1.0; nx = _noOut(J.gp(E, cur))
		B["a"] = cur; var pk = pick(nx); B["b"] = pk if J.t(pk) else cur
static func tf_bossSkill(Tf, B, K, dt) -> void:
	dt = J.num(dt); var g = B.g; var base = bossDmg(g); var PX = J.num(D.PX); var sd = J.gp(Tf, "sd")
	if J.t(J.gp(K, "dash")): tf_bstep(Tf, B, 300 * PX / J.num(K.last) * dt)
	var pos = tf_bpos(Tf, B); var R0 = (80.0 if J.t(J.gp(K, "dash")) else J.num(K.r)) * PX
	for w in J.iter(J.gp(Tf, "walkers")):
		if not tf_alive(Tf, w) or J.t(J.mc(B.hitSet, "has", [w])) or tf_dist(tf_wp(Tf, w), pos) > R0: continue
		if J.t(J.gp(K, "single")) and J.num(J.gp(B.hitSet, "size")) >= 1: break
		J.mc(B.hitSet, "add", [w])
		if J.t(B.get("fx")): B.fx["tg"] = tf_wp(Tf, w).duplicate()
		if J.t(J.gp(K, "push")): w["t"] = maxf(0.01, J.num(w.t) - J.num(D.CELL))
		if J.t(J.gp(K, "coin")) and not J.t(J.gp(w, "el")):
			var cn = J.num(K.coin); _walAdd(Tf, cn); J.sp(sd, "coins", J.num(J.gp(sd, "coins")) + cn); var xy = tf_wp(Tf, w)
			J.gp(Tf, "parts").append({"kind": "coin", "x": xy[0], "y": J.num(xy[1]) - 0.05, "life": 1.0, "k": 0.0}); tf_float(Tf, xy[0], J.num(xy[1]) - 0.1, TT("偷到 {n}", "偷到 {n}", {"n": J.str(K.coin)}), "#ffd45a")
		if J.t(J.gp(K, "block")): w["block"] = K.block; w["papers"] = K.block
		tf_hit(Tf, w, base * J.num(K.dmg), {"force": true, "fright": 0.0 if J.t(J.gp(K, "block")) else _or(J.gp(K, "fright"), 2.0)})
static func tf_loreOmen(Tf, B) -> void:
	var k = J.str(B.g.k); var L = tf_lore(Tf, k); var pos = tf_bpos(Tf, B); var tg = B.get("tg"); var tp = tf_wp(Tf, tg) if J.t(tg) else pos; var PX = J.num(D.PX)
	B["om"] = {"t": 0.0, "tp": tp.duplicate()}
	J.mc(Tf, "snd", [L.snd[0]])
	tf_cap(Tf, T(L.cap[0], L.cap[0]), (J.num(pos[0]) + J.num(tp[0])) / 2, minf(J.num(pos[1]), J.num(tp[1])) - 0.1, {"font": J.gp(L, "font"), "col": "#d8e4ff", "style": "grow" if k == "pontianak" else ("drip" if k == "tianhua" else "wobble"), "life": 1.4})
	var near = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), pos) < J.num(L.r) * PX * 1.3: near.append(w)
	if k == "laojiang":
		for w in near:
			if randf() < 0.4: w["breath"] = 3.2; tf_act(Tf, w, "tremble", 3.2, null); w["say"] = {"s": T("屏住呼吸……", "屏住呼吸……"), "t": 2.0}
	else:
		for w in near.slice(0, 2): w["say"] = {"s": _pk([["咩聲嚟㗎？", "什麼聲音？"], ["好似有啲嘢……", "好像有東西……"], ["你有冇聞到？", "你有沒有聞到？"]]), "t": 1.2}
	if k == "n30_qionggui": B.om["note"] = [J.num(tp[0]) + 0.06, J.num(tp[1]) + 0.02]
static func _later(ms: float, f: Callable) -> void: J.F_setTimeout([func(_t, _a): f.call(); return null, ms])
static func tf_loreStrike(Tf, B) -> void:
	var g = B.g; var k = J.str(g.k); var L = tf_lore(Tf, k); var base = bossDmg(g) * J.num(L.dmg); var pos = tf_bpos(Tf, B); var PX = J.num(D.PX); var CELL = J.num(D.CELL); var sd = J.gp(Tf, "sd")
	var nd = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if tf_alive(Tf, w):
			var d = tf_dist(tf_wp(Tf, w), pos)
			if d < J.num(L.r) * PX: nd.append([w, d])
	var near = []
	for a in _ssort(nd, func(a): return a[1]): near.append(a[0])
	var hit = func(w, m, o): tf_hit(Tf, w, base * (J.num(m) if J.t(m) else 1.0), _asgn({"force": true}, o))
	J.mc(Tf, "snd", [L.snd[1]]); J.sp(Tf, "tint", {"col": L.col, "t": 1.2}); J.sp(Tf, "shake", 0.3)
	var tg = near[0] if near.size() else null; var om = B.get("om")
	var tp = tf_wp(Tf, tg) if J.t(tg) else (om.tp if J.t(om) else pos)
	B["sx"] = {"t": 0.0, "tp": tp.duplicate(), "from": pos.duplicate(), "list": []}
	tf_cap(Tf, T(L.cap[1], L.cap[1]), tp[0], J.num(tp[1]) - 0.16, {"font": J.gp(L, "font"), "col": "#fff0f6", "style": "shake", "size": 18.0}); var trAt = tp
	var sw = "eguiking" if is_same(L, J.gp(J.gp(Tf, "LORE"), "eguiking")) else k
	match sw:
		"tianhua":
			if J.t(tg): tg["lift"] = {"t": 0.0, "dur": 2.0, "h": 95.0}; hit.call(tg, 1.0, {"fright": 0.0}); B.sx["list"] = [tg]
			for w in near.slice(1, 3): tf_react(Tf, w, "head")
		"pontianak":
			var line = _ssort(near.slice(0, 5), func(w): return J.num(tf_wp(Tf, w)[0])); B.sx["list"] = line
			B.sx["a"] = tf_wp(Tf, line[0]) if line.size() else tp; B.sx["b"] = tf_wp(Tf, line[line.size() - 1]) if line.size() else tp
			for j in line.size():
				var w = line[j]; hit.call(w, 1.0, {"fright": 1.5}); var kd = "scream" if j % 2 else "fall"
				_later(200.0 + j * 90, func(): tf_react(Tf, w, kd))
			trAt = [(J.num(B.sx.a[0]) + J.num(B.sx.b[0])) / 2, (J.num(B.sx.a[1]) + J.num(B.sx.b[1])) / 2]
		"eguiking":
			for w in near.slice(0, 3):
				hit.call(w, 1.0, {"fright": 2.0}); tf_act(Tf, w, "startle", 2.2, null); w["say"] = {"s": T("我嘅叉燒包呢？！", "我的叉燒包呢？！"), "t": 1.6}
				if not J.t(J.gp(w, "el")): _walAdd(Tf, 3.0); J.sp(sd, "coins", J.num(J.gp(sd, "coins")) + 3)
			B.sx["list"] = near.slice(0, 3)
		"laojiang":
			var cand = []
			for w in near:
				if not (J.num(J.gp(w, "breath")) > 0): cand.append(w)
			var srt = _ssort(cand, func(w): return -J.num(w.spd)); var tgt = srt[0] if srt.size() else null
			if J.t(tgt):
				var p2 = tf_wp(Tf, tgt); B.sx["tp"] = p2; B.sx["list"] = [tgt]
				for w in near:
					if J.num(J.gp(w, "breath")) > 0: w["say"] = {"s": T("（唔敢唞氣）", "（不敢喘氣）"), "t": 1.5}; continue
					var d = tf_segDist(Tf, tf_wp(Tf, w), pos, p2)
					if d < 70 * PX: hit.call(w, 1.0 if is_same(w, tgt) else 0.6, {"fright": 0.0}); w["fly"] = {"t": 0.0, "dur": 0.8, "dx": (1.0 if J.num(p2[0]) > J.num(pos[0]) else -1.0) * 0.06}
				trAt = p2
		"toyol":
			var two = near.slice(0, 2)
			for j in two.size():
				var w = two[j]; hit.call(w, 1.0, {"fright": 0.0})
				if not J.t(J.gp(w, "el")): _walAdd(Tf, 6.0); J.sp(sd, "coins", J.num(J.gp(sd, "coins")) + 6)
				w["chase"] = {"t": 0.0, "dur": 2.6, "ph": j * 2.0}; w["say"] = {"s": T("喂！我個銀包！", "喂！我的錢包！"), "t": 1.5}
			B.sx["list"] = two
		"xiaozhi":
			var c0 = tf_wp(Tf, tg) if J.t(tg) else pos; var cage = []
			for w in J.iter(J.gp(Tf, "walkers")):
				if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), c0) < 90 * PX: cage.append(w)
			for w in cage: w["block"] = 2.6; hit.call(w, 1.0, {"fright": 0.0}); tf_act(Tf, w, pick(["tremble", "cower"]), 2.6, null)
			B.sx["c"] = c0; B.sx["list"] = cage
		"pocong":
			var y0 = J.num(tp[1]); var row = []
			for w in near:
				if absf(J.num(tf_wp(Tf, w)[1]) - y0) * 1.5 < 80 * PX: row.append(w)
			B.sx["y0"] = y0; B.sx["list"] = row
			for w in row:
				hit.call(w, 1.0, {"fright": 1.2})
				if tf_reroute(Tf, w): w["say"] = {"s": T("呢邊唔行得！行第二條路！", "這邊不能走！走另一條！"), "t": 1.6}
				else: tf_react(Tf, w, "flee")
		"penanggal":
			var c0 = tf_wp(Tf, tg) if J.t(tg) else pos; B.sx["c"] = c0; var ring = []
			for w in J.iter(J.gp(Tf, "walkers")):
				if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), c0) < 120 * PX: ring.append(w)
			for w in ring: hit.call(w, 1.0, {"fright": 1.5}); tf_react(Tf, w, null)
			B.sx["list"] = ring; trAt = c0
		"mengpo":
			for w in near.slice(0, 3):
				hit.call(w, 1.0, {"fright": 0.0}); w["spin"] = 1.3; tf_act(Tf, w, "idle", 1.3, null); w["amnesia"] = 9.0
				_later(1300.0, func(): w["back"] = CELL * 2; w["say"] = {"s": T("我去邊度㗎？", "我要去哪裡？"), "t": 1.6})
			B.sx["list"] = near.slice(0, 3)
		"n30_yukionna":
			var dir = atan2((J.num(tp[1]) - J.num(pos[1])) * 1.5, J.num(tp[0]) - J.num(pos[0])); B.sx["dir"] = dir; var cone = []
			for w in J.iter(J.gp(Tf, "walkers")):
				if not tf_alive(Tf, w): continue
				var p2 = tf_wp(Tf, w); var d = tf_dist(p2, pos); var a = atan2((J.num(p2[1]) - J.num(pos[1])) * 1.5, J.num(p2[0]) - J.num(pos[0]))
				if d < 210 * PX and absf(fmod(a - dir + 9.42, 6.283) - 3.14) < 0.6: cone.append(w)
			for w in cone: hit.call(w, 1.0, {"fright": 0.0}); w["frost"] = 2.5; tf_act(Tf, w, "tremble", 2.2, null)
			B.sx["list"] = cone; trAt = [J.num(pos[0]) + cos(dir) * 120 * PX, J.num(pos[1]) + sin(dir) * 120 * PX / 1.5]
		"n30_qionggui":
			if J.t(tg): tf_act(Tf, tg, "cower", 2.4, null); hit.call(tg, 1.0, {"fright": 0.0}); tg["say"] = {"s": T("咦？張銀紙變咗冥鏹！", "咦？鈔票變成冥紙了！"), "t": 1.8}; B.sx["list"] = [tg]
			trAt = om.note if (J.t(om) and J.t(J.gp(om, "note"))) else tp
		"n30_guhangui":
			if J.t(tg): hit.call(tg, 1.0, {"fright": 0.0}); tf_act(Tf, tg, "tremble", 3.0, null); tg["say"] = {"s": T("我……我個銀包……", "我……我的錢包……"), "t": 2.4}; B.sx["list"] = [tg]
		"n30_taozhai":
			if J.t(tg): hit.call(tg, 1.0, {"fright": 0.0}); tg["back"] = CELL * 3; tg["say"] = {"s": T("我冇錢呀！！", "我沒錢啊！！"), "t": 1.6}; B.sx["list"] = [tg]
		_:
			for w in near.slice(0, 3): hit.call(w, 1.0, {"fright": 2.0}); tf_react(Tf, w, null)
			B.sx["list"] = near.slice(0, 3)
	var tr = L.tr; tf_addTrace(Tf, tr.k, trAt[0], trAt[1], tr.r, tr.life, {"by": k})
const TF_4G := {"bpos": 1, "bossTick": 1, "bstep": 2, "bossSkill": 3, "loreOmen": 1, "loreStrike": 1}

# 4h：障礙物、伏擊、入場、驚嚇盒、牆位、打唔過提示判定
static func tf_obsTick(Tf, dt) -> void:
	dt = J.num(dt); var PX = J.num(D.PX)
	for o in J.iter(_or(J.gp(J.gp(Tf, "lay"), "obs"), [])):
		var ot = J.str(J.gp(o, "t"))
		if ot == "e":
			o["sp"] = (Rr(2, 5) if J.gp(o, "sp") == null else J.num(o.sp)) - dt
			if J.num(J.gp(o, "spark")) > 0: o["spark"] = J.num(o.spark) - dt
			if J.num(o.sp) <= 0:
				o["sp"] = Rr(3.5, 6); o["spark"] = 0.4; var c = [(J.num(o.x0) + J.num(o.x1)) / 2, (J.num(o.y0) + J.num(o.y1)) / 2]; var hs = []
				for w in J.iter(J.gp(Tf, "walkers")):
					if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), c) < 95 * PX: hs.append(w)
				for w in hs:
					w["fear"] = 1.0; w["back"] = J.num(D.CELL) * 0.7; tf_hit(Tf, w, J.num(w.max) * 0.03, {"force": true, "aura": 1.0})
					w["say"] = {"s": _pk([["嘩！電線爆火花！", "哇！電線冒火花！"], ["好危險，行返轉頭！", "好危險，往回走！"]]), "t": 1.2}
		elif ot == "p":
			var c = [(J.num(o.x0) + J.num(o.x1)) / 2, (J.num(o.y0) + J.num(o.y1)) / 2]; var rr = maxf(J.num(o.x1) - J.num(o.x0), (J.num(o.y1) - J.num(o.y0)) * 1.5) * 0.6
			if not J.t(J.gp(o, "seen")): o["seen"] = J.new_("Set", [])
			for w in J.iter(J.gp(Tf, "walkers")):
				if not tf_alive(Tf, w) or tf_dist(tf_wp(Tf, w), c) > rr: continue
				w["slowM"] = minf(J.num(w.slowM) if J.num(J.gp(w, "slowT")) > 0 else 1.0, 0.7); w["slowT"] = 0.3
				if not J.t(J.mc(o.seen, "has", [w])):
					J.mc(o.seen, "add", [w])
					if randf() < (0.5 if J.num(J.gp(w, "fear")) > 0 else 0.12): tf_act(Tf, w, "cower", 1.2, {"rot": 1.1}); w["say"] = {"s": T("哎呀，跣親！", "哎呀，滑倒了！"), "t": 1.0}
static func tf_ambush(Tf, i):
	var L2 = J.gp(Tf, "lay")
	if not J.t(J.gp(L2, "_amb")): J.sp(L2, "_amb", {})
	var key = J.str(i) + ":" + J.str(J.gp(L2, "nv")); var cv = J.gp(L2._amb, key)
	if cv != null: return cv
	var s = J.gp(J.gp(L2, "posts"), J.num(i)); var q = tf_rect(Tf, s); var hold = J.mc(Tf, "fgHold", [s]); var occ = false
	for F in J.iter(J.mc(Tf, "fgList", [])):
		if is_same(F, hold) or not J.t(J.gp(F, "hide")): continue
		if J.num(F.x1) > J.num(q[0]) + 0.01 and J.num(F.x0) < J.num(q[2]) - 0.01 and J.num(F.y1) > J.num(q[3]) and J.num(F.y1) - J.num(q[3]) < 0.14 and J.num(F.y0) < J.num(q[3]) + 0.06: occ = true; break
	J.sp(L2._amb, key, occ); return occ
static func tf_enter(Tf, _manual) -> void:
	if not tf_release(Tf, true): _toast(T("下一組生人仲未到", "下一組生人還沒到") if J.seq(J.gp(J.gp(Tf, "q"), "st"), "gap") else T("將至嗰組未到齊", "將至那組還沒到齊"))
static func tf_useBox(Tf) -> void:
	var s = st(); var bx = J.gp(s, "box")
	if (1.0 if bx == null else J.num(bx)) < 1:
		var m = ceilf((20 * 60000 - (now_ms() - J.num(J.gp(s, "boxAt")))) / 60000.0); _toast(TT("驚嚇盒用咗，{n} 分鐘後回復", "驚嚇盒已用，{n} 分鐘後回復", {"n": J.str(m)})); return
	var C = J.gp(Tf, "cam"); var vis = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if not tf_alive(Tf, w): continue
		var xy = tf_wp(Tf, w)
		if absf(J.num(xy[0]) - J.num(C.x)) <= 0.5 / J.num(C.z) and absf(J.num(xy[1]) - J.num(C.y)) <= 0.5 / J.num(C.z): vis.append(w)
	J.sp(s, "box", 0.0); J.sp(s, "boxAt", now_ms()); J.sp(Tf, "flash", 0.18); J.sp(Tf, "shake", 0.5)
	for w in vis: tf_hit(Tf, w, w.max, {"force": true})
	var ns = J.str(vis.size()); _toast(TT("驚嚇盒！畫面入面 {n} 個人全部嚇走", "驚嚇盒！畫面裡 {n} 個人全部嚇跑", {"n": ns})); save_()
static func tf_wallFar(Tf, spot) -> bool:
	var L = J.gp(Tf, "lay"); var chk = (300.0 if J.num(J.gp(spot, "s")) == 2 else 250.0) * J.num(D.PX); var NS = J.gp(L, "nodes"); var E = J.gp(L, "edges")
	for a in J.keys(E):
		for z in J.iter(J.gp(E, a)):
			var A = J.gp(NS, a); var B = J.gp(NS, z)
			if not J.t(A) or not J.t(B): continue
			for i in 11:
				var p = [J.num(A[0]) + (J.num(B[0]) - J.num(A[0])) * i / 10.0, J.num(A[1]) + (J.num(B[1]) - J.num(A[1])) * i / 10.0]
				if tf_rdist(Tf, p, spot) <= chk and tf_los(Tf, [spot.x, spot.y], p): return false
	return true
static func tf_gpCheck(Tf, oc) -> void:
	var nw = _pnow()
	if not J.t(J.gp(Tf, "_gpT")): J.sp(Tf, "_gpT", {})
	if oc != null and J.num(oc) < J.num(D.OCC_LINE) and J.len(_or(J.gp(J.gp(Tf, "sd"), "occH"), [])) >= J.num(D.OCC_MIN):
		var pc = J.str(J.round(J.num(oc) * 100)); J.mc(Tf, "gpWarn", ["occ", TT("佔領度得 {n}%，跌咗落 50% 以下", "佔領度只有 {n}%，跌到 50% 以下", {"n": pc}), nw])
	var bs = J.iter(_or(J.gp(Tf, "bosses"), []))
	if bs.size():
		var all = true
		for B in bs:
			if not (J.num(J.gp(B, "sealed")) > 0): all = false; break
		if all: J.mc(Tf, "gpWarn", ["seal", T("有名鬼全部俾道士封咗", "有名鬼全部被道士封印"), nw])
const TF_4H := {"obsTick": 1, "ambush": 1, "enter": 1, "useBox": 0, "wallFar": 1, "gpCheck": 1}

# 4i：怨氣爆發（ULT）邏輯；畫面（drawUlt／drawUltNew／drawMouth）仍用轉譯版
static func _live(Tf) -> Array:
	var o = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if tf_alive(Tf, w): o.append(w)
	return o
static func tf_startUlt(Tf, i) -> void:
	var p = J.gp(J.gp(J.gp(Tf, "sd"), "posts"), J.num(i)); var g = ghost(J.gp(p, "g"))
	if not J.t(g): return
	p["en"] = 0.0; var nm = J.gp(J.gp(Tf, "ULT"), g.k)
	if not J.t(nm): var s = I18.F("{name}・怨氣爆發", {"name": J.str(g.name)}); nm = [s, s]
	var sp = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), J.num(i)); J.mc(Tf, "focusOn", [sp.x, sp.y])
	if J.t(J.gp(Tf, "cam")): J.sp(Tf.cam, "user", 0.0)
	J.sp(Tf, "ult", {"t": 0.0, "i": i, "k": g.k, "name": T(nm[0], nm[1]), "gname": g.name, "pw": power(g), "pm": _grow(g), "done": false, "fx": []}); J.sp(Tf, "shake", 0.5)
	J.mc(Tf, "snd", ["scare"])
static func tf_ultApply(Tf, U) -> void:
	var live = _live(Tf); var P = J.num(D.BOSS_DMG) * J.num(_or(J.gp(U, "pm"), 1.0))
	var me = {"x": U.pos[0], "y": U.pos[1]} if J.t(J.gp(U, "pos")) else J.gp(J.gp(J.gp(Tf, "lay"), "posts"), J.num(U.i))
	J.sp(Tf, "shake", 0.6); J.sp(Tf, "flash", 0.18)
	if tf_ultNew(Tf, U): return
	var k = J.str(U.k)
	match k:
		"tianhua": pass
		"pontianak":
			for w in live: tf_hit(Tf, w, P * 10, null); w["t"] = maxf(0.01, J.num(w.t) - 0.12)
		"eguiking", "egui":
			var mx = maxf(0.25, minf(0.75, J.num(me.x))); var my = maxf(0.35, minf(0.8, J.num(me.y) + 0.15)); U["mouth"] = [mx, my]; var near = []
			for w in live:
				if tf_dist(tf_wp(Tf, w), U.mouth) < 0.55 and not J.t(J.gp(w, "crew")): near.append(w)
			for w in near.slice(0, 6): w["suckFrom"] = tf_wp(Tf, w); w["hp"] = 0.0; tf_scared(Tf, w); w["gone"] = "suck"; w["suckT"] = 0.0; w["suckTo"] = [mx, my - 0.17]
			for j in 3: tf_addTrace(Tf, "bowl", mx - 0.12 + j * 0.12, my + 0.05, 110.0, 6.0, {"by": "eguiking"})
		"toyol":
			var sd = J.gp(Tf, "sd")
			for w in live:
				if not J.t(J.gp(w, "crew")):
					var c2 = tf_unit(Tf); _walAdd(Tf, c2); J.sp(sd, "coins", J.num(J.gp(sd, "coins")) + c2); var xy = tf_wp(Tf, w)
					for j in 3: J.gp(Tf, "parts").append({"kind": "coin", "x": xy[0], "y": J.num(xy[1]) - 0.05, "life": 1 + j * 0.1, "k": -j * 0.1})
				if J.num(w.hp) < J.num(w.max) * 0.6: tf_hit(Tf, w, J.num(w.hp) + 1, null)
				else: w["react"] = 0.6
		"laojiang": U["hop"] = 0.0
		"xiaozhi", "zhiren":
			for w in live: tf_hit(Tf, w, P * 7, null); w["block"] = 2.5; w["papers"] = 2.5
		_:
			for w in live: tf_hit(Tf, w, P * 8, null)
static func tf_ultNew(Tf, U) -> bool:
	var live = _live(Tf); var P = J.num(D.BOSS_DMG) * J.num(_or(J.gp(U, "pm"), 1.0)); var CELL = J.num(D.CELL); var k = J.str(U.k)
	var trf = func(kind, r, life):
		for w in live:
			var p = tf_wp(Tf, w); tf_addTrace(Tf, kind, p[0], p[1], r, life, {"by": U.k})
	match k:
		"tianhua":
			for w in live: w["lift"] = {"t": 0.0, "dur": 2.0, "h": 80 + randf() * 40}
			var f2 = func():
				for w in live:
					if tf_alive(Tf, w): tf_hit(Tf, w, P * 6, {"force": true, "fright": 2.5})
			_later(2100.0, f2)
			trf.call("hair", 90.0, 7.0); return true
		"pontianak":
			for w in live: tf_react(Tf, w, pick(["scream", "kneel", "fall", "flee"])); tf_hit(Tf, w, P * 10, {"force": true})
			trf.call("shadow", 80.0, 5.0); return true
		"eguiking", "egui": return false
		"toyol": U["vic"] = live.duplicate(); U["gust"] = 0.0; return true
		"pocong":
			U["vic"] = live.duplicate()
			for w in live: w["block"] = 2.6; tf_act(Tf, w, pick(["startle", "cower", "tremble"]), 2.4, null); tf_hit(Tf, w, P * 6, {"force": true})
			var f3 = func():
				for w in live:
					if tf_alive(Tf, w) and not tf_reroute(Tf, w): w["back"] = CELL * 2
			_later(2400.0, f3)
			trf.call("cloth", 80.0, 5.0); return true
		"penanggal": U["vic"] = _ssort(live, func(w): return J.num(tf_wp(Tf, w)[0])); U["hitI"] = 0.0; return true
		"mengpo": U["vic"] = live.duplicate(); U["river"] = 0.0; return true
		"n30_yukionna":
			for w in live: w["frost"] = 3.0; tf_act(Tf, w, "tremble", 3.0, null); tf_hit(Tf, w, P * 8, {"force": true})
			trf.call("ice", 100.0, 8.0); return true
		"n30_qionggui":
			for w in live: tf_act(Tf, w, "cower", 3.2, null); w["target"] = 6.0; tf_hit(Tf, w, P * 6, {"force": true})
			trf.call("notes", 90.0, 7.0); return true
		"n30_guhangui":
			for w in live:
				tf_act(Tf, w, "tremble", 3.0, null)
				if not J.t(J.gp(w, "el")): _walAdd(Tf, 2.0)
				tf_hit(Tf, w, P * 7, {"force": true})
			trf.call("clink", 90.0, 5.0); return true
		"n30_taozhai":
			for w in live: w["back"] = CELL * 3; tf_bump(Tf, w, 60.0); tf_hit(Tf, w, P * 7, {"force": true})
			trf.call("debt", 80.0, 6.0); return true
	return false
const TF_4I := {"startUlt": 1, "ultApply": 1, "ultNew": 1}

# 4j：介面層（頂部建設度條、收集罐、小地圖、門外排隊、嚇人力）
static func _px(n: float) -> String: return J.str(n) + "px"
static func _scr(Tf):
	var s = J.gp(Tf, "scr")
	return s if J.t(s) else {"x": 0.0, "y": 0.0, "w": _iw(), "h": _ih()}
static func tf_drawTopBar(Tf) -> void:
	var c = J.gp(Tf, "c"); var sc = J.gp(Tf, "scr"); var U = J.num(sc.w) / 390.0; var bd = tf_build(Tf)
	cr_bar(c, 110 * U, 50 * U, J.num(sc.w) - 220 * U, 8 * U, bd / 100.0, "#6d5690", "#c06a2c", U)
static func tf_drawJar(Tf) -> void:
	var c = J.gp(Tf, "c"); var sc = J.gp(Tf, "scr"); var U = J.num(sc.w) / 390.0; var n = fmod(J.num(J.gp(J.gp(Tf, "sd"), "jar")), 40.0); var cx = J.num(sc.w) / 2; var cy = J.num(sc.h) - 76 * U; var t = _pnow() / 1000.0
	c.save()
	c.fillStyle = "rgba(10,12,16,0.8)"; c.beginPath(); c.ellipse(cx, cy + 22 * U, 30 * U, 7 * U, 0, 0, 7); c.fill()
	c.strokeStyle = "rgba(200,220,230,0.8)"; c.lineWidth = 2; c.fillStyle = "rgba(120,160,190,0.18)"; c.beginPath(); c.moveTo(cx - 20 * U, cy - 18 * U); c.lineTo(cx - 24 * U, cy + 18 * U); c.quadraticCurveTo(cx, cy + 28 * U, cx + 24 * U, cy + 18 * U); c.lineTo(cx + 20 * U, cy - 18 * U); c.closePath(); c.fill(); c.stroke()
	var lv = n / 40.0; c.fillStyle = "rgba(170,140,255,0.65)"; c.beginPath(); c.moveTo(cx - 23 * U, cy + 18 * U - lv * 34 * U); c.lineTo(cx + 23 * U, cy + 18 * U - lv * 34 * U); c.lineTo(cx + 23 * U, cy + 18 * U); c.quadraticCurveTo(cx, cy + 27 * U, cx - 23 * U, cy + 18 * U); c.fill()
	for j in int(minf(6.0, n)):
		c.fillStyle = "rgba(230,220,255,0.8)"; c.beginPath(); c.arc(cx - 12 * U + (j % 3) * 12 * U, cy + 10 * U - floorf(j / 3.0) * 9 * U + sin(t * 3 + j) * 2, 2.5 * U, 0, 7); c.fill()
	cr_panel(c, cx - 23 * U, cy - 26 * U, 46 * U, 9 * U, {"col": "rust", "fill": "rgba(70,36,16,0.95)", "U": U, "seed": 11.0})
	cr_text(c, J.str(n) + "/40", cx, cy + 4 * U, {"font": "900 " + _px(13 * U) + " sans-serif", "align": "center", "col": "#f3d58a"}); c.restore()
static func tf_drawMini(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var sc = _scr(Tf); var L = J.gp(Tf, "lay"); var U = J.num(sc.w) / 390.0
	if not J.t(L) or not J.t(J.gp(L, "worldW")): return
	var WW = J.num(L.worldW); var mw = minf(J.num(sc.w) - 120 * U, 52 * U * WW); var mh = mw / WW * 1.5; var mx = 8 * U; var my = 70 * U; J.sp(Tf, "miniBox", [mx, my, mw, mh])
	var sx = mw / WW; var sy = mh / J.num(L.worldH); c.save(); cr_panel(c, mx - 5, my - 5, mw + 10, mh + 10, {"col": "bone", "fill": "rgba(14,9,12,0.86)", "U": U, "seed": 21.0})
	var PN = J.iter(L.panels)
	for r in PN.size():
		if r >= J.num(L.nv): continue
		c.fillStyle = "rgba(110,100,80,0.45)" if r < J.num(L.unlocked) else "rgba(40,40,40,0.7)"; c.fillRect(mx + r * sx + 1, my, sx - 2, mh)
	c.strokeStyle = "rgba(230,200,120,0.4)"; c.lineWidth = 1; var NS = J.gp(L, "nodes"); var E = J.gp(L, "edges")
	for a in J.keys(E):
		for z in J.iter(J.gp(E, a)):
			var A = J.gp(NS, a); var B = J.gp(NS, z)
			if not J.t(A) or not J.t(B): continue
			c.beginPath(); c.moveTo(mx + J.num(A[0]) * sx, my + J.num(A[1]) * sy); c.lineTo(mx + J.num(B[0]) * sx, my + J.num(B[1]) * sy); c.stroke()
	for w in J.iter(J.gp(Tf, "walkers")):
		if not J.t(J.gp(w, "gone")) and J.num(w.t) > 0:
			var xy = tf_wp(Tf, w); c.fillStyle = "#ff9a5a" if J.t(J.gp(w, "el")) else "#8fd3ff"; c.fillRect(mx + J.num(xy[0]) * sx - 1.5, my + J.num(xy[1]) * sy - 1.5, 3, 3)
	for B in J.iter(_or(J.gp(Tf, "bosses"), [])):
		var xy = tf_bpos(Tf, B); c.fillStyle = "#c084ff"; c.beginPath(); c.arc(mx + xy[0] * sx, my + xy[1] * sy, 3, 0, 7); c.fill()
	var C = J.gp(Tf, "cam"); var hx = (_iw() / 2) / (J.num(b.w) * J.num(C.z)); var hy = (_ih() / 2) / (J.num(b.h) * J.num(C.z))
	c.strokeStyle = "#ffe9a0"; c.lineWidth = 1.5; c.strokeRect(mx + (J.num(C.x) - hx) * sx, my + (J.num(C.y) - hy) * sy, 2 * hx * sx, 2 * hy * sy)
	c.restore()
static func tf_drawMy(Tf) -> void:
	J.mc(Tf, "drawMini", [])
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "scr") if J.t(J.gp(Tf, "scr")) else J.gp(Tf, "box"); var U = J.num(b.w) / 390.0; var te = J.gp(st(), "tapE"); var e = 100.0 if te == null else J.num(te)
	J.mc(Tf, "drawTopBar", []); J.mc(Tf, "drawJar", [])
	var q = J.gp(Tf, "q"); var bx = J.num(b.x); var by = J.num(b.y); var bw0 = J.num(b.w); var bh0 = J.num(b.h)
	if J.t(q) and not J.seq(q.st, "gap") and J.t(J.gp(q, "list")) and J.len(q.list) > 0:
		var ls = J.iter(q.list); var n = J.num(q.n) if J.num(J.gp(q, "n")) != 0 else float(ls.size())
		var bw = minf(bw0 / 2 - 38 * U, 26 * U * n + 70 * U); var bx0 = bx + 8 * U; var by0 = bh0 - 104 * U; var qs = minf(26 * U, (bw - 26 * U) / maxf(1.0, n - 0.4))
		var rdy = J.seq(q.st, "ready")
		cr_panel(c, bx0, by0, bw, 46 * U, {"col": "gold" if rdy else "violet", "U": U, "seed": 31.0})
		c.font = "bold " + _px(11 * U) + " sans-serif"; c.textAlign = "left"; c.fillStyle = "#eadbbf"; c.lineWidth = 3; c.strokeStyle = "#000"
		var s1 = ""
		if rdy:
			var tc = J.str(ceilf(J.num(q.t))); s1 = TT("生人將至・{n}秒後入場", "生人將至・{n}秒後入場", {"n": tc})
		else:
			var ms = J.str(q.made) + "/" + J.str(n); s1 = TT("生人將至 {n}", "生人將至 {n}", {"n": ms})
		c.strokeText(s1, bx0 + 8 * U, by0 + 14 * U); c.fillText(s1, bx0 + 8 * U, by0 + 13 * U)
		if rdy: cr_bar(c, bx0 + 6 * U, by0 + 40 * U, bw - 12 * U, 4 * U, 1 - J.num(q.t) / 90.0, "#d9a441", "#c06a2c", U)
		var tt = _pnow() / 1000.0; var NU = J.num(G("NPC_UNIT")) if has("NPC_UNIT") else 69.0
		for j in ls.size():
			var w = ls[j]; var fx = bx0 + 16 * U + j * qs; var fy = by0 + 41 * U
			c.fillStyle = "rgba(0,0,0,0.4)"; c.beginPath(); c.ellipse(fx, fy, 8 * U, 2.5 * U, 0, 0, 7); c.fill()
			if CHAR_H_OK(J.gp(w, "spr")) and has("ART"): J.mc(G("ART"), "drawChar", [c, w.spr, fx, fy, 26 * U / NU, {"t": tt + J.num(J.gp(w, "seed")), "pose": "idle", "shadow": false}])
			if J.t(J.gp(w, "el")): c.fillStyle = w.el.tag; c.beginPath(); c.arc(fx + 7 * U, fy - 26 * U, 3 * U, 0, 7); c.fill()
		for j in range(ls.size(), int(n)):
			c.strokeStyle = "rgba(200,190,170,0.35)"; c.setLineDash([3, 3]); c.beginPath(); c.ellipse(bx0 + 16 * U + j * qs, by0 + 30 * U, 7 * U, 10 * U, 0, 0, 7); c.stroke(); c.setLineDash([])
	var x = bx + bw0 - 150 * U; var y = bh0 - 54 * U; cr_bar(c, x, y, 140 * U, 8 * U, e / 100.0, "#8f1f1f", "#b3372c", U)
	c.font = "bold " + _px(10.5 * U) + " sans-serif"; c.textAlign = "left"; c.fillStyle = "#eadbbf"; c.lineWidth = 3.5; c.strokeStyle = "#000"
	var es = J.str(e); var s = TT("嚇人力 {n}/100（撳路人）", "嚇人力 {n}/100（點路人）", {"n": es}); c.strokeText(s, x, y - 4 * U); c.fillText(s, x, y - 4 * U)
	var f = J.gp(Tf, "tapFx")
	if J.t(f):
		f["t"] = J.num(f.t) + 1 / 30.0; var a = maxf(0.0, 1 - J.num(f.t) / 0.5)
		c.fillStyle = "rgba(170,10,30," + J.str(a) + ")"
		for j in 5:
			var a2 = -0.9 + j * 0.45; c.beginPath(); c.ellipse(J.num(f.x) + sin(a2) * 16 * U, J.num(f.y) - cos(a2) * 18 * U, 4 * U, 9 * U, a2, 0, 7); c.fill()
		c.beginPath(); c.ellipse(J.num(f.x), J.num(f.y) + 6 * U, 13 * U, 11 * U, 0, 0, 7); c.fill()
		if J.num(f.t) > 0.5: J.sp(Tf, "tapFx", null)
	if J.gp(Tf, "moveFrom") != null:
		c.font = "900 " + _px(13 * U) + " sans-serif"; c.textAlign = "center"; c.fillStyle = "#ffe9a0"; var mtx = T("移位：撳另一個同類同大小嘅格（互換）", "移位：點另一個同類同大小的格（互換）")
		c.strokeText(mtx, bx + bw0 / 2, by + 40 * U); c.fillText(mtx, bx + bw0 / 2, by + 40 * U)
const TF_4J := {"drawTopBar": 0, "drawJar": 0, "drawMini": 0, "drawMy": 0}

# 4k：餘痕、字幕繪畫
static func _P(Tf, x, y) -> Array: var b = J.gp(Tf, "box"); return [J.num(b.x) + J.num(x) * J.num(b.w), J.num(b.y) + J.num(y) * J.num(b.h)]
static func _a(v: float) -> String: return J.str(v)
static func tf_drawTraces(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var U = J.num(b.w) / 840.0; var t = _pnow() / 1000.0
	for r in J.iter(_or(J.gp(Tf, "traces"), [])):
		var xy = _P(Tf, r.x, r.y); var x = xy[0]; var y = xy[1]; var R0 = J.num(r.r) * J.num(b.w); var a = minf(1.0, (J.num(r.life) - J.num(r.t)) / 1.2) * minf(1.0, J.num(r.t) * 3)
		c.save(); c.globalAlpha = a; var kd = J.str(r.kind)
		if kd == "hair":
			c.strokeStyle = "rgba(20,20,26,0.85)"; c.lineWidth = 1.6
			for j in 26:
				var a0 = j * 2.4; var rr = R0 * (0.3 + 0.7 * ((j * 37) % 10) / 10.0); var x0 = x + cos(a0) * rr; var y0 = y + sin(a0) * rr / 1.5
				c.beginPath(); c.moveTo(x0, y0); c.bezierCurveTo(x0 + 10 * U, y0 + sin(t + j) * 4 * U, x0 + 18 * U, y0 - 6 * U, x0 + 28 * U, y0 + 3 * U); c.stroke()
			c.fillStyle = "rgba(90,130,160,0.25)"; c.beginPath(); c.ellipse(x, y, R0, R0 / 1.5, 0, 0, 7); c.fill()
		elif kd == "ice":
			var g = c.createRadialGradient(x, y, 2, x, y, R0); g.addColorStop(0, "rgba(220,245,255,0.55)"); g.addColorStop(1, "rgba(150,210,255,0.08)"); c.fillStyle = g; c.beginPath(); c.ellipse(x, y, R0, R0 / 1.5, 0, 0, 7); c.fill()
			c.strokeStyle = "rgba(255,255,255,0.7)"; c.lineWidth = 1
			for j in 10:
				var a0 = j * 0.63
				c.beginPath()
				c.moveTo(x, y)
				c.lineTo(x + cos(a0) * R0 * 0.9, y + sin(a0) * R0 * 0.6)
				c.stroke()
		elif kd == "shadow":
			if has("ART"): J.mc(G("ART"), "drawChar", [c, _or(J.gp(r, "by"), "pontianak"), x + sin(t * 1.3) * 8 * U, y - 40 * U, J.num(b.h) * 0.1 / 60, {"t": t, "pose": "idle", "alpha": 0.25 + 0.15 * sin(t * 5), "shadow": false}])
		elif kd == "bowl":
			var rx = x + sin(t * 2.2) * 26 * U; c.fillStyle = "#d9d2c2"; c.beginPath(); c.ellipse(rx, y, 11 * U, 6 * U, sin(t * 6) * 0.5, 0, 3.14); c.fill(); c.strokeStyle = "#6a5a40"; c.lineWidth = 1.5; c.stroke()
			c.fillStyle = "rgba(255,255,255,0.4)"; c.font = _px(9 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("（空碗轆緊）", "（空碗在滾）"), rx, y - 12 * U)
		elif kd == "claw":
			c.strokeStyle = "rgba(30,10,10,0.8)"; c.lineWidth = 3
			for j in 4:
				c.beginPath()
				c.moveTo(x - 24 * U + j * 12 * U, y - 10 * U)
				c.lineTo(x - 14 * U + j * 12 * U, y + 12 * U)
				c.stroke()
			for j in 4:
				var rr = fmod(t * 0.6 + j * 0.25, 1.0); c.fillStyle = "rgba(10,30,15," + _a(0.45 * (1 - rr)) + ")"; c.beginPath(); c.arc(x + sin(j * 2 + t) * 14 * U, y - rr * 50 * U, (8 + rr * 10) * U, 0, 7); c.fill()
		elif kd == "coins" or kd == "notes":
			for j in 9:
				var xx = x + cos(j * 2.1) * R0 * 0.7; var yy = y + sin(j * 2.1) * R0 * 0.45
				if kd == "coins":
					c.fillStyle = "#ffd45a"
					c.strokeStyle = "#7a4a10"
					c.lineWidth = 1
					c.beginPath()
					c.ellipse(xx, yy, 5 * U * absf(cos(t * 3 + j)) + 1.5, 4 * U, 0, 0, 7)
					c.fill()
					c.stroke()
				else:
					c.save()
					c.translate(xx, yy)
					c.rotate(j)
					c.fillStyle = "#7fae6a" if j % 2 else "#c9b26a"
					c.fillRect(-9 * U, -4 * U, 18 * U, 8 * U)
					c.strokeStyle = "#3a4a20"
					c.strokeRect(-9 * U, -4 * U, 18 * U, 8 * U)
					c.restore()
		elif kd == "paper":
			for j in 14:
				var xx = x + cos(j * 1.7) * R0 * 0.8; var yy = y + sin(j * 1.7) * R0 * 0.5
				c.save(); c.translate(xx, yy); c.rotate(j * 0.9); c.fillStyle = "#efe7cf" if j % 3 else "#d8b450"; c.fillRect(-6 * U, -4 * U, 12 * U, 8 * U); c.fillStyle = "#b02020"; c.fillRect(-2 * U, -2 * U, 4 * U, 4 * U); c.restore()
		elif kd == "cloth":
			c.fillStyle = "rgba(245,245,240," + _a(0.25 + 0.25 * absf(sin(t * 7))) + ")"
			c.beginPath()
			c.ellipse(x, y - 24 * U, 10 * U, 26 * U, 0, 0, 7)
			c.fill()
		elif kd == "ring":
			c.strokeStyle = "rgba(140,255,120," + _a(0.5 + 0.3 * sin(t * 8)) + ")"
			c.lineWidth = 3
			J.sp(c, "shadowColor", "#7f6")
			J.sp(c, "shadowBlur", 10)
			c.beginPath()
			c.ellipse(x, y, R0, R0 / 1.5, 0, 0, 7)
			c.stroke()
			J.sp(c, "shadowBlur", 0)
		elif kd == "soup":
			c.fillStyle = "rgba(200,140,60,0.35)"; c.beginPath(); c.ellipse(x, y, R0 * 0.6, R0 * 0.35, 0, 0, 7); c.fill()
			for j in 4:
				var rr = fmod(t * 0.5 + j * 0.25, 1.0); c.strokeStyle = "rgba(255,240,220," + _a(0.5 * (1 - rr)) + ")"; c.lineWidth = 2; c.beginPath(); c.moveTo(x - 10 * U + j * 7 * U, y - rr * 40 * U)
				c.quadraticCurveTo(x + sin(t * 3 + j) * 8 * U, y - rr * 40 * U - 10 * U, x - 6 * U + j * 7 * U, y - rr * 40 * U - 20 * U); c.stroke()
		elif kd == "debt":
			c.save(); c.translate(x, y - 30 * U); c.rotate(sin(t * 4) * 0.15); c.fillStyle = "#f1e4c8"; c.fillRect(-16 * U, -20 * U, 32 * U, 40 * U); c.fillStyle = "#b01010"; c.font = "900 " + _px(12 * U) + " sans-serif"; c.textAlign = "center"
			c.fillText(T("還錢", "還錢"), 0, -2 * U); c.fillText("！", 0, 13 * U); c.restore()
		elif kd == "veg":
			for j in 10:
				var xx = x + cos(j * 2.3) * R0 * 0.7; var yy = y + sin(j * 2.3) * R0 * 0.45
				if j % 3:
					c.fillStyle = "#5aa04a" if j % 2 else "#7cc060"
					c.beginPath()
					c.ellipse(xx, yy, 7 * U, 3 * U, j, 0, 7)
					c.fill()
				else:
					c.fillStyle = "#f0a030"
					c.beginPath()
					c.arc(xx, yy, 4 * U, 0, 7)
					c.fill()
		elif kd == "clink":
			c.fillStyle = "rgba(255,230,140,0.85)"
			c.font = "bold " + _px(10 * U) + " sans-serif"
			c.textAlign = "center"
			c.fillText(T("叮……叮……", "叮……叮……"), x + sin(t * 2) * 10 * U, y - 30 * U - fmod(t * 20, 20.0) * U)
		c.restore()
static func tf_drawCaps(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var U = J.num(b.w) / 840.0
	for q in J.iter(_or(J.gp(Tf, "caps"), [])):
		var xy = _P(Tf, q.x, q.y); var x = xy[0]; var y = xy[1]; var k = J.num(q.t) / J.num(q.life); var a = k / 0.15 if k < 0.15 else ((1 - k) / 0.2 if k > 0.8 else 1.0)
		var s = J.num(q.size) * U; var dx = 0.0; var dy = 0.0; var stl = J.str(q.style)
		if stl == "grow": s *= 0.5 + k * 1.4
		elif stl == "shake":
			dx = (randf() - 0.5) * 5 * U
			dy = (randf() - 0.5) * 4 * U
			s *= 1 + ((0.15 - k) * 4 if k < 0.15 else 0.0)
		elif stl == "drip": dy = k * 16 * U
		elif stl == "wobble": dx = sin(k * 20) * 4 * U
		else: dy = -k * 20 * U
		c.save(); c.globalAlpha = maxf(0.0, a); c.font = "900 " + _px(s) + " " + J.str(q.font); c.textAlign = "center"; c.lineWidth = 4; c.strokeStyle = "rgba(10,0,15,0.9)"
		c.strokeText(q.text, x + dx, y + dy); c.fillStyle = q.col; c.fillText(q.text, x + dx, y + dy); c.restore()
const TF_4K := {"drawTraces": 0, "drawCaps": 0}

# 4l：長卷背景（鐵閘、樓梯、入口箭咀）、障礙物圖、障礙動態、前景件；程序屏 drawProc／propImg／fgAt 仍經方法表
static func _spr(k):
	var S = G("SPR")
	return J.gp(S, k) if J.t(S) and k != null else null
static func _nw(im) -> float: return J.num(J.gp(im, "naturalWidth")) if J.t(im) else 0.0
static func tf_drawLongBg(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var L2 = J.gp(Tf, "lay"); var t = _pnow() / 1000.0; var bxx = J.num(b.x); var byy = J.num(b.y); var bw0 = J.num(b.w); var bh0 = J.num(b.h); var U = bw0 / 840.0; var sd = J.gp(Tf, "sd")
	J.sp(Tf, "gates", []); var PN = J.iter(L2.panels); var ROOMG = J.gp(D.DATA4, "rooms"); var UNL = J.num(L2.unlocked)
	var NT = J.t(J.gp(Tf, "_nat")); var vx0 = J.num(tf_toScene(Tf, 0.0, 0.0)[0]) if NT else -1e9; var vx1 = J.num(tf_toScene(Tf, _iw(), 0.0)[0]) if NT else 1e9
	for r in PN.size():
		if r >= J.num(L2.nv): continue
		var P = PN[r]; var x = bxx + r * bw0; var nm = J.gp(J.gp(L2, "names"), float(r))
		if x + bw0 < vx0 or x > vx1: continue
		if J.t(J.gp(P, "proc")): J.mc(Tf, "drawProc", [float(r), P, x])
		else:
			var bgk = J.gp(P, "bg")
			if not J.t(bgk):
				var RG = J.gp(ROOMG, J.gp(P, "room"))
				bgk = J.gp(RG, "bg") if J.t(RG) else null
			var im = _spr(bgk)
			if _nw(im) > 0:
				c.save()
				c.filter = "brightness(0.92) saturate(0.9)"
				c.drawImage(im, x, byy, bw0, bh0)
				c.restore()
		c.font = "bold " + _px(13 * U) + " sans-serif"; c.textAlign = "left"; c.lineWidth = 3; c.strokeStyle = "rgba(0,0,0,0.8)"
		var lab = TT("第{n}屏・{name}", "第{n}屏・{name}", {"n": J.str(r + 1), "name": [T(nm[0], nm[1])]}, true); c.strokeText(lab, x + 8, byy + bh0 * 0.115); c.fillStyle = "rgba(232,220,200,0.92)"; c.fillText(lab, x + 8, byy + bh0 * 0.115)
		if r >= UNL:
			c.fillStyle = "rgba(5,6,8,0.82)"; c.fillRect(x, byy, bw0, bh0)
			c.strokeStyle = "rgba(120,125,130,0.75)"; c.lineWidth = 4
			var xx = x + 10
			while xx < x + bw0:
				c.beginPath(); c.moveTo(xx, byy + bh0 * 0.08); c.lineTo(xx, byy + bh0 * 0.92); c.stroke(); xx += 22
			var yy = 0.15
			while yy < 0.9:
				c.beginPath(); c.moveTo(x + 6, byy + bh0 * yy); c.lineTo(x + bw0 - 6, byy + bh0 * yy); c.stroke(); yy += 0.1
			var UL = D.UNLOCK; var need = UL[r] if r < UL.size() and J.t(UL[r]) else UL[UL.size() - 1]; var bd = tf_build(Tf)
			var okR = J.num(J.gp(sd, "scared")) >= J.num(need.rep); var okB = bd >= J.num(need.bd); var okC = J.num(J.gp(sd, "wal")) >= J.num(need.coin); var ok = okR and okB and okC
			var bw = minf(bw0 * 0.6, 330 * U); var bh = 132 * U; var bx = x + 16 * U; var by = byy + bh0 * 0.42
			c.fillStyle = "rgba(110,20,20,0.96)" if ok else "rgba(26,28,32,0.96)"; c.fillRect(bx, by, bw, bh); c.strokeStyle = "#ffd45a" if ok else "#666"; c.lineWidth = 3; c.strokeRect(bx, by, bw, bh)
			c.fillStyle = "#f1e6d6"; c.textAlign = "center"; c.font = "900 " + _px(15 * U) + " sans-serif"; c.fillText(TT("{name}（鐵閘鎖住）", "{name}（鐵閘鎖住）", {"name": [T(nm[0], nm[1])]}, true), bx + bw / 2, by + 24 * U)
			c.font = "bold " + _px(12 * U) + " sans-serif"
			var sr = J.str(J.gp(sd, "scared")) + "/" + J.str(need.rep); var sb = J.str(bd) + "%/" + J.str(need.bd) + "%"; var scn = J.str(need.coin)
			var rows = [[okR, TT("惡名（嚇走人數）{n}", "惡名（嚇跑人數）{n}", {"n": sr})], [okB, TT("主題建設度 {n}", "主題建設度 {n}", {"n": sb})], [okC, TT("擴闊生人入口：冥幣 {n}", "擴闊生人入口：冥幣 {n}", {"n": scn})]]
			for j in 3:
				c.fillStyle = "#9ef0b0" if rows[j][0] else "#b9b2a6"
				c.fillText(I18.F("{m} {t}", {"m": "✓" if rows[j][0] else "✗", "t": [rows[j][1]]}), bx + bw / 2, by + (50 + j * 22) * U)
			c.fillStyle = "#ffe9a0" if ok else "#888"; c.font = "900 " + _px(13 * U) + " sans-serif"
			c.fillText(((T("撳呢度開鐵閘！", "點這裡開鐵閘！") if ok else T("三樣齊晒先開到", "三項都達成才能開")) if r == UNL else T("要先開上一屏", "需先開上一屏")), bx + bw / 2, by + 122 * U)
			if r == UNL: J.gp(Tf, "gates").append({"r": float(r), "need": need, "ok": ok, "x": (bx - bxx) / bw0, "y": (by - byy) / bh0, "w": bw / bw0, "h": bh / bh0})
	for S2 in J.iter(_or(J.gp(L2, "stairs"), [])):
		var x = bxx + J.num(S2.x) * bw0; var y0 = byy + minf(J.num(S2.y0), J.num(S2.y1)) * bh0 - 26 * U; var y1 = byy + maxf(J.num(S2.y0), J.num(S2.y1)) * bh0 + 26 * U; var w = 0.05 * bw0
		c.fillStyle = "#1b1c1d"; c.fillRect(x - w, y0, w * 2, y1 - y0); c.strokeStyle = "#4a4c4a"; c.lineWidth = 2
		var yy = y0 + 6
		while yy < y1:
			c.beginPath(); c.moveTo(x - w + 3, yy); c.lineTo(x + w - 3, yy); c.stroke(); yy += 9 * U
		c.strokeStyle = "#6a6a60"; c.lineWidth = 3; c.beginPath(); c.moveTo(x - w, y0); c.lineTo(x - w, y1); c.moveTo(x + w, y0); c.lineTo(x + w, y1); c.stroke()
	var E0 = J.gp(J.gp(L2, "nodes"), "0E")
	if J.t(E0):
		var exy = _P(Tf, E0[0], E0[1]); var ex = exy[0]; var ey = exy[1]; var pu = 0.6 + 0.4 * sin(t * 4); var up = J.num(E0[1]) > 0.95
		c.save(); c.translate(ex, ey - (30 * U if up else 0.0))
		if not up: c.rotate(-PI / 2)
		c.fillStyle = "rgba(255,212,90," + _a(pu) + ")"; c.beginPath(); c.moveTo(0, -22 * U); c.lineTo(14 * U, 0); c.lineTo(5 * U, 0); c.lineTo(5 * U, 16 * U); c.lineTo(-5 * U, 16 * U); c.lineTo(-5 * U, 0); c.lineTo(-14 * U, 0); c.closePath(); c.fill(); c.restore()
		c.font = "900 " + _px(12 * U) + " sans-serif"; c.textAlign = "center"; c.fillStyle = "#ffe9a0"; c.lineWidth = 3; c.strokeStyle = "#000"
		var lx = ex + (0.0 if up else 30 * U); var ly = ey - (58 * U if up else 0.0); c.strokeText(T("入口", "入口"), lx, ly); c.fillText(T("入口", "入口"), lx, ly)
static func tf_drawProp(Tf, o) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var U = J.num(b.w) / 840.0; var im = J.mc(Tf, "propImg", [o.k])
	var x0 = J.num(b.x) + J.num(o.x0) * J.num(b.w); var y0 = J.num(b.y) + J.num(o.y0) * J.num(b.h); var w = (J.num(o.x1) - J.num(o.x0)) * J.num(b.w); var h = (J.num(o.y1) - J.num(o.y0)) * J.num(b.h)
	if _nw(im) <= 0:
		J.mc(Tf, "drawObsShape", [c, o.k, x0, y0, w, h, U, J.gp(J.G.get("Math"), "random")])
		return
	var dw = w * 1.25; var dh = dw * J.num(J.gp(im, "naturalHeight")) / J.num(J.gp(im, "naturalWidth")); var flat = J.seq(J.gp(o, "t"), "p") or J.seq(J.gp(o, "t"), "e")
	if not flat:
		c.fillStyle = "rgba(0,0,0,0.35)"
		c.beginPath()
		c.ellipse(x0 + w / 2, y0 + h, w * 0.55, h * 0.3, 0, 0, 7)
		c.fill()
	c.drawImage(im, x0 + w / 2 - dw / 2, (y0 + h / 2 - dh / 2) if flat else (y0 + h - dh), dw, dh)
static func tf_drawProps(Tf) -> void:
	for o in J.iter(_or(J.gp(J.gp(Tf, "lay"), "obs"), [])):
		if not J.t(J.gp(o, "prop")) or not (J.seq(J.gp(o, "t"), "p") or J.seq(J.gp(o, "t"), "e")): continue
		J.mc(Tf, "drawProp", [o])
static func tf_drawObsFx(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var t = _pnow() / 1000.0; var U = J.num(b.w) / 840.0
	for o in J.iter(_or(J.gp(J.gp(Tf, "lay"), "obs"), [])):
		var ot = J.str(J.gp(o, "t"))
		if ot != "e" and ot != "p": continue
		var cx = J.num(b.x) + (J.num(o.x0) + J.num(o.x1)) / 2 * J.num(b.w); var cy = J.num(b.y) + (J.num(o.y0) + J.num(o.y1)) / 2 * J.num(b.h)
		if ot == "e" and J.num(J.gp(o, "spark")) > 0:
			for j in 9:
				var a = j * 0.7 + t * 9; var r = (8 + randf() * 22) * U; c.strokeStyle = "rgba(255," + J.str(200 + j * 5) + ",120," + _a(J.num(o.spark) / 0.4) + ")"; c.lineWidth = 1.5
				c.beginPath(); c.moveTo(cx, cy); c.lineTo(cx + cos(a) * r, cy + sin(a) * r); c.stroke()
			c.fillStyle = "rgba(255,250,200," + _a(0.5 * J.num(o.spark) / 0.4) + ")"; c.beginPath(); c.arc(cx, cy, 18 * U, 0, 7); c.fill()
		if ot == "p":
			c.strokeStyle = "rgba(210,230,245," + _a(0.15 + 0.1 * sin(t * 2 + cx)) + ")"; c.lineWidth = 1; c.beginPath()
			c.ellipse(cx, cy, (J.num(o.x1) - J.num(o.x0)) * J.num(b.w) * 0.3 * (1 + 0.2 * sin(t * 1.5)), (J.num(o.y1) - J.num(o.y0)) * J.num(b.h) * 0.3, 0, 0, 7); c.stroke()
static func tf_drawFg(Tf, F) -> void:
	var im = J.cl(G("STN_FG_img"), null, [F.it])
	if not J.t(J.gp(im, "complete")) or _nw(im) <= 0: return
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var k = J.num(b.w) / J.num(G("STN_FG_W")); var it = F.it
	c.save(); c.filter = "brightness(0.92) saturate(0.9)"; c.drawImage(im, J.num(b.x) + J.num(F.r) * J.num(b.w) + J.num(it.x) * k, J.num(b.y) + J.num(it.y) * k, J.num(it.w) * k, J.num(it.h) * k); c.restore()
const TF_4L := {"drawLongBg": 0, "drawProp": 1, "drawProps": 0, "drawObsFx": 0, "drawFg": 1}

# 4m：路人對白 say、位移 wOff、路人圖 drawSprite、配件 drawAcc／drawSqAcc
const SAY_CREW := [["邪魔外道，退散！", "邪魔外道，退散！"], ["邊個喺度搞鬼？", "誰在這裡搞鬼？"], ["家人們睇下，真係有嘢呀！", "家人們看，真的有東西！"]]
const SAY_BIG := [["有鬼呀——！", "有鬼啊——！"], ["我唔玩喇！", "我不玩了！"], ["阿媽救命！", "媽媽救命！"], ["走呀走呀！", "快跑快跑！"], ["我以後唔夜返喇！", "我以後不晚歸了！"]]
const SAY_SM := [["哇呀！", "哇啊！"], ["咩嚟㗎？", "什麼東西？"], ["唔好嚇我…", "不要嚇我…"], ["頭先係咪有嘢？", "剛剛是不是有東西？"], ["咦？好凍…", "咦？好冷…"]]
static func tf_say(Tf, w, big) -> void:
	var nw = _pnow(); big = J.t(big)
	if J.t(J.gp(w, "say")) or (not big and nw - J.num(J.gp(w, "sayAt")) < 1800): return
	w["sayAt"] = nw; var POOL
	if J.t(J.gp(w, "crew")): POOL = SAY_CREW
	elif J.t(J.gp(w, "p")) and J.t(J.gp(w.p, "big")) and randf() < 0.6: POOL = J.iter(w.p.big if big else w.p.re)
	else: POOL = SAY_BIG if big else SAY_SM
	var used = {}
	for x in J.iter(J.gp(Tf, "walkers")):
		if J.t(J.gp(x, "say")): used[J.str(x.say.s)] = true
	var opts = []
	for q in POOL:
		if not used.has(T(q[0], q[1])): opts.append(q)
	if opts.is_empty(): return
	var q = pick(opts); w["say"] = {"s": T(q[0], q[1]), "t": 1.4 if big else 1.1}
static func tf_wOff(Tf, w, U) -> Array:
	U = J.num(U); var ox = 0.0; var oy = 0.0; var rot = 0.0; var t = _pnow() / 1000.0; var sdv = J.num(J.gp(w, "seed"))
	if J.num(J.gp(w, "lost")) > 0: w["lost"] = J.num(w.lost) - 1 / 30.0; var a = t * 2.4 + sdv; ox += cos(a) * 14 * U; oy += sin(a) * 6 * U
	var lf = J.gp(w, "lift")
	if J.t(lf):
		var k = J.num(lf.t) / J.num(lf.dur); var up = k / 0.25 if k < 0.25 else (maxf(0.0, 1 - (k - 0.9) / 0.1) if k > 0.9 else 1.0)
		oy = -J.num(lf.h) * U * up; ox = sin(t * 9) * 4 * U * up; rot = sin(t * 7) * 0.25 * up + PI * up * 0.9
	var fl = J.gp(w, "fly")
	if J.t(fl):
		var k = J.num(fl.t) / J.num(fl.dur)
		ox = J.num(fl.dx) * J.num(J.gp(Tf, "box").w) * k
		oy = -sin(k * PI) * 60 * U
		rot = k * 4
	var ch = J.gp(w, "chase")
	if J.t(ch):
		var k = J.num(ch.t) / J.num(ch.dur)
		var e = sin(k * PI)
		ox = sin(t * 2.6 + J.num(ch.ph)) * 70 * U * e
		oy = cos(t * 3.1 + J.num(ch.ph)) * 30 * U * e
	if J.t(J.gp(w, "act")) and J.t(J.gp(w.act, "rot")): rot += J.num(w.act.rot)
	if J.seq(J.gp(w, "tr"), "drunk") and not J.t(J.gp(w, "gone")): ox += sin(t * 1.7 + sdv) * 9 * U; rot += sin(t * 1.3 + sdv) * 0.12
	return [ox, oy, rot]
static func _pbfoe(spr) -> bool:
	var s = J.str(spr)
	return s.begins_with("pb_") or s.begins_with("foe_")
static func tf_drawSprite(Tf, im, w, H, pose, t, flip, react, U) -> void:
	var c = J.gp(Tf, "c"); H = J.num(H); t = J.num(t); U = J.num(U); react = J.num(react); flip = J.t(flip); pose = J.str(pose)
	var iw = J.num(J.gp(im, "naturalWidth")); var ih = J.num(J.gp(im, "naturalHeight")); var ww = H * iw / ih; var sdv = J.num(J.gp(w, "seed")); var ph = t * (J.num(w.spd) / J.num(D.PX) / 45) + sdv
	var dy = 0.0; var rot = 0.0; var sx = 1.0; var sy = 1.0; var dx = 0.0
	if pose == "move": dy = -absf(sin(ph * 3.2)) * 3.2 * U; rot = sin(ph * 3.2) * 0.045; sy = 1 - absf(sin(ph * 3.2)) * 0.02
	elif pose == "run": dy = -absf(sin(ph * 5.5)) * 5 * U; rot = 0.16 + sin(ph * 5.5) * 0.06
	elif pose == "startle": var k = react if react > 0 else 0.5; dy = -sin(k * PI) * H * 0.14; sx = 1.04; sy = 1.06; dx = (randf() - 0.5) * 3
	elif pose == "cower": sy = 0.82; sx = 1.08; rot = 0.1
	elif pose == "tremble": dx = (randf() - 0.5) * 4 * U; sy = 0.96
	elif pose == "idle": sy = 1 + sin(t * 2 + sdv) * 0.012
	if J.seq(J.gp(w, "tr"), "drunk") and pose == "move": rot += sin(t * 1.3 + sdv) * 0.08
	c.save(); c.translate(dx, dy); c.rotate(-rot if flip else rot); c.scale((-1.0 if flip else 1.0) * sx, sy)
	var NL = G("STN_AB_NOLEG")
	if (pose == "move" or pose == "run") and _pbfoe(w.spr) and not (J.typeof_(NL) != "undefined" and J.t(J.gp(NL, w.spr))):
		var lt = 0.76; var f2 = 5.5 if pose == "run" else 3.2; var sw = sin(ph * f2); var A = (0.08 if pose == "run" else 0.055) * H
		for pr in [[1.0, -1.0], [0.0, 1.0]]:
			var sd2 = pr[0]; var s2 = pr[1]; var lift = maxf(0.0, s2 * sw) * A
			c.drawImage(im, sd2 * iw / 2, ih * lt, iw / 2, ih * (1 - lt), -ww / 2 + sd2 * ww / 2 + s2 * sw * ww * 0.035, -H + H * lt - lift, ww / 2 + 0.5, H * (1 - lt))
		c.drawImage(im, 0, 0, iw, ih * lt + 1, -ww / 2, -H, ww, H * lt + H / ih)
	else: c.drawImage(im, -ww / 2, -H, ww, H)
	c.restore()
	if J.seq(J.gp(w, "tr"), "torch") and not J.t(J.gp(w, "beam")) and not J.t(J.gp(w, "gone")):
		var fs = -1.0 if flip else 1.0; var bx = fs * ww * 0.3; c.fillStyle = "rgba(255,240,170,0.16)"; c.beginPath(); c.moveTo(bx, -H * 0.45); c.lineTo(bx + fs * H * 0.7, -H * 0.6); c.lineTo(bx + fs * H * 0.7, -H * 0.2); c.closePath(); c.fill()
static func tf_drawAcc(Tf, w, hh, t, U) -> void:
	var c = J.gp(Tf, "c"); hh = J.num(hh); t = J.num(t); U = J.num(U); var a = J.str(J.gp(w.p, "acc")) if J.t(J.gp(w, "p")) else ""
	if J.seq(J.gp(w, "gone"), "suck"): return
	c.save(); c.lineWidth = 1.5; c.strokeStyle = "rgba(0,0,0,0.6)"
	if a == "bag":
		c.fillStyle = "#d23a2a"; c.fillRect(hh * 0.12, -hh * 0.42, hh * 0.18, hh * 0.2); c.strokeRect(hh * 0.12, -hh * 0.42, hh * 0.18, hh * 0.2); c.fillStyle = "#6ab04c"; c.beginPath(); c.ellipse(hh * 0.2, -hh * 0.44, hh * 0.07, hh * 0.04, 0.4, 0, 7); c.fill()
	elif a == "headband":
		c.fillStyle = "#ff5a5a"; c.fillRect(-hh * 0.13, -hh * 0.9, hh * 0.26, hh * 0.04); c.fillStyle = "rgba(180,220,255,0.7)"
		for j in 2:
			c.beginPath(); c.arc(hh * 0.15 + j * 4, -hh * 0.85 + sin(t * 6 + j) * 2, 1.6, 0, 7); c.fill()
	elif a == "helmet":
		c.fillStyle = "#ff8a1a"; c.beginPath(); c.arc(0, -hh * 0.86, hh * 0.15, 3.3, 6.1); c.fill(); c.stroke(); c.fillStyle = "#e83a6a"; c.fillRect(-hh * 0.32, -hh * 0.62, hh * 0.2, hh * 0.22); c.strokeRect(-hh * 0.32, -hh * 0.62, hh * 0.2, hh * 0.22)
	elif a == "phone":
		c.fillStyle = "#111"; c.fillRect(hh * 0.12, -hh * 0.55, hh * 0.07, hh * 0.12); c.fillStyle = "rgba(255,255,220,0.25)"; c.beginPath(); c.moveTo(hh * 0.18, -hh * 0.5); c.lineTo(hh * 0.6, -hh * 0.75); c.lineTo(hh * 0.6, -hh * 0.25); c.closePath(); c.fill()
	elif a == "nursecap":
		c.fillStyle = "#f4f4f4"; c.fillRect(-hh * 0.1, -hh * 0.98, hh * 0.2, hh * 0.07); c.strokeRect(-hh * 0.1, -hh * 0.98, hh * 0.2, hh * 0.07); c.fillStyle = "#d02020"; c.fillRect(-hh * 0.015, -hh * 0.97, hh * 0.03, hh * 0.05); c.fillRect(-hh * 0.035, -hh * 0.955, hh * 0.07, hh * 0.02)
	elif a == "backpack":
		c.fillStyle = "#3a6ab0"; c.fillRect(-hh * 0.28, -hh * 0.72, hh * 0.18, hh * 0.32); c.strokeRect(-hh * 0.28, -hh * 0.72, hh * 0.18, hh * 0.32); c.fillStyle = "#e8c040"; c.fillRect(-hh * 0.27, -hh * 0.5, hh * 0.16, hh * 0.04)
	elif a == "durian":
		c.fillStyle = "#9aa83a"; c.beginPath(); c.arc(hh * 0.22, -hh * 0.4, hh * 0.09, 0, 7); c.fill(); c.strokeStyle = "#5a6a1a"
		for j in 8:
			var an = j * 0.785; c.beginPath(); c.moveTo(hh * 0.22 + cos(an) * hh * 0.09, -hh * 0.4 + sin(an) * hh * 0.09); c.lineTo(hh * 0.22 + cos(an) * hh * 0.12, -hh * 0.4 + sin(an) * hh * 0.12); c.stroke()
		c.strokeStyle = "rgba(200,210,120,0.35)"
		for j in 3:
			c.beginPath(); c.moveTo(hh * (0.2 + j * 0.05), -hh * 0.55 - j * 3); c.quadraticCurveTo(hh * (0.25 + j * 0.05), -hh * 0.7 + sin(t * 3 + j) * 3, hh * (0.2 + j * 0.05), -hh * 0.85); c.stroke()
	elif a == "torch":
		c.fillStyle = "#222"; c.fillRect(hh * 0.12, -hh * 0.52, hh * 0.14, hh * 0.05)
		if not J.t(J.gp(w, "beam")): c.fillStyle = "rgba(255,250,200,0.18)"; c.beginPath(); c.moveTo(hh * 0.26, -hh * 0.5); c.lineTo(hh * 0.8, -hh * 0.65); c.lineTo(hh * 0.8, -hh * 0.3); c.closePath(); c.fill()
	elif a == "heart":
		c.fillStyle = "#ff6a9a"; var hy = -hh * 1.05 + sin(t * 3) * 2; c.beginPath(); c.arc(-3, hy, 3.2, 0, 7); c.arc(3, hy, 3.2, 0, 7); c.fill(); c.beginPath(); c.moveTo(-6, hy + 1); c.lineTo(0, hy + 7); c.lineTo(6, hy + 1); c.fill()
	elif a == "bottle":
		c.save(); c.translate(hh * 0.2, -hh * 0.42); c.rotate(0.5 + sin(t * 2) * 0.2); c.fillStyle = "#2a7a3a"; c.fillRect(-3, -10, 6, 14); c.fillRect(-1.5, -14, 3, 5); c.restore()
	elif a == "tie":
		c.fillStyle = "#c83a3a"; c.beginPath(); c.moveTo(0, -hh * 0.72); c.lineTo(-hh * 0.03, -hh * 0.55); c.lineTo(0, -hh * 0.5); c.lineTo(hh * 0.03, -hh * 0.55); c.closePath(); c.fill()
	if J.num(J.gp(w, "flash")) > 0: c.fillStyle = "rgba(255,255,255," + _a(J.num(w.flash) / 0.25 * 0.8) + ")"; c.beginPath(); c.arc(hh * 0.2, -hh * 0.6, hh * 0.35, 0, 7); c.fill()
	if J.num(J.gp(w, "calmFx")) > 0: c.fillStyle = "rgba(120,240,150," + _a(J.num(w.calmFx)) + ")"; c.font = "bold " + _px(10 * U) + " sans-serif"; c.textAlign = "center"; c.fillText("＋", 0, -hh * 1.1)
	c.restore()
	if J.t(J.gp(w, "p")) and not J.seq(J.gp(w.p, "id"), "office") and not J.t(J.gp(w, "crew")) and not J.t(J.gp(w, "gone")):
		c.save(); var cam = J.gp(Tf, "cam"); var cz = J.num(J.gp(cam, "z")) if J.t(cam) else 0.0; var zf = 1 / (cz if cz != 0 else 1.0); var fs = 11 * zf
		c.font = _px(fs) + " sans-serif"; c.textAlign = "center"; c.textBaseline = "middle"; var tw = J.num(J.gp(c.measureText(w.n), "width")) + 8 * zf; var ty = 8 * zf
		c.fillStyle = "rgba(10,6,8,0.45)"; c.fillRect(-tw / 2, ty - fs * 0.6, tw, fs * 1.2); c.fillStyle = "rgba(234,219,191,0.9)"; c.fillText(w.n, 0, ty); c.restore()
static func tf_drawSqAcc(Tf, w, hh, t) -> void:
	var c = J.gp(Tf, "c"); hh = J.num(hh); t = J.num(t)
	if not J.t(J.gp(w, "sqAcc")): return
	c.save(); c.lineWidth = 1.5
	if J.num(J.gp(w, "film")) > 0 and not J.t(J.gp(w, "gone")):
		c.fillStyle = "#ff2a2a" if int(floor(t * 3)) % 2 else "#7a1010"; c.beginPath(); c.arc(-hh * 0.22, -hh * 1.12, hh * 0.04, 0, 7); c.fill()
		c.font = "bold " + _px(hh * 0.14) + " sans-serif"; c.fillStyle = "#ffd0d0"; c.textAlign = "left"; c.fillText("REC", -hh * 0.16, -hh * 1.08)
	c.fillStyle = D.SQUAD[J.str(w.sq.kind)].tag if J.t(J.gp(w, "sq")) else "#fff"; c.beginPath(); c.moveTo(-hh * 0.08, -hh * 1.32); c.lineTo(hh * 0.08, -hh * 1.32); c.lineTo(0, -hh * 1.22); c.closePath(); c.fill(); c.restore()
const TF_4M := {"say": 2, "wOff": 2, "drawSprite": 8, "drawAcc": 4, "drawSqAcc": 3}

# 4n：主畫面 draw（範圍圈、建造格、設備、路人、崗位鬼、深度排序、拋物、粒子、浮字、閃光）
static func _ghostDraw(c, k, x, y, sc, o) -> void:
	if not has("ART"): return
	var o2 = {"shadow": false}; _asgn(o2, o); J.mc(G("ART"), "drawChar", [c, k, x, y, sc, o2])
static func _fxDraw(c, im, role, sz, x, y, w, h, t, i, E) -> void: fx_draw(c, im, role, sz, J.num(x), J.num(y), J.num(w), J.num(h), J.num(t), J.num(i), E)
static func tf_draw(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var Wd = _iw(); var Hd = _ih(); var t = _pnow() / 1000.0; var L = J.gp(Tf, "lay"); var def = J.gp(Tf, "def")
	var bx = J.num(b.x); var by = J.num(b.y); var bw = J.num(b.w); var bh = J.num(b.h); var PX = J.num(D.PX); var CELL = J.num(D.CELL)
	c.fillStyle = "#0d0a14"; c.fillRect(0, 0, Wd, Hd)
	c.save(); c.beginPath(); c.rect(bx, by, bw, bh); c.clip()
	var shk = J.num(J.gp(Tf, "shake"))
	if shk > 0:
		var r1 = randf()
		var r2 = randf()
		c.translate((r1 - 0.5) * 10 * shk / 0.28, (r2 - 0.5) * 8 * shk / 0.28)
	J.mc(Tf, "camStep", []); var cam = J.gp(Tf, "cam"); c.translate(bx + bw / 2, by + bh / 2); c.scale(cam.z, cam.z); c.translate(-(bx + J.num(cam.x) * bw), -(by + J.num(cam.y) * bh))
	var lng = J.t(J.gp(L, "long"))
	if lng: J.mc(Tf, "drawLongBg", [])
	var bg = _spr(J.gp(L, "bg")) if not lng else null
	if _nw(bg) > 0:
		var hue = J.gp(def, "hue"); c.save(); c.filter = ("brightness(0.92) saturate(0.9)" if not J.t(hue) else "brightness(0.62) saturate(0.7) contrast(1.1)") + ((" hue-rotate(" + J.str(hue) + "deg)") if J.t(hue) else ""); c.drawImage(bg, bx, by, bw, bh); c.restore()
	if not lng:
		c.fillStyle = "rgba(20,40,40,0.12)" if not J.t(J.gp(def, "hue")) else "rgba(30,50,110,0.22)"; c.fillRect(bx, by, bw, bh)
		var vg = c.createRadialGradient(bx + bw / 2, by + bh * 0.5, bw * 0.25, bx + bw / 2, by + bh * 0.5, bh * 0.62); vg.addColorStop(0, "rgba(0,0,0,0)"); vg.addColorStop(1, "rgba(5,0,15,0.78)"); c.fillStyle = vg; c.fillRect(bx, by, bw, bh)
	var sd = J.gp(Tf, "sd"); var U = bw / 840.0; J.sp(Tf, "_bub", 0.0); var SP = J.iter(J.gp(sd, "posts")); var LP = J.iter(J.gp(L, "posts")); var bm = J.t(J.gp(Tf, "buildMode"))
	for i in LP.size():
		var s = LP[i]; var p = SP[i] if i < SP.size() else null
		if not J.t(p) or not J.t(J.gp(p, "role")) or J.num(J.gp(p, "build")) > 0: continue
		var role = J.str(p.role); var S0 = _devL(p.role, J.gp(p, "sz")); var xy = _P(Tf, s.x, s.y); var x = xy[0]; var y = xy[1]; var lvi = J.num(_or(J.gp(p, "lv"), 1.0))
		var rr0 = 0.0
		if role == "throw": rr0 = 0.0
		elif role == "slow": rr0 = J.num(J.gp(J.gp(S0, "area"), lvi - 1)) * CELL * 0.85
		else: rr0 = J.num(J.gp(S0, "eff" if role == "aura" else "check")) * PX
		var rr = rr0 + CELL * (0.8 if J.num(J.gp(p, "sz")) == 2 else 0.5)
		if rr == 0: continue
		if (role == "aura" or role == "slow") and J.num(J.gp(p, "auraOn")) > 0:
			var rg = c.createRadialGradient(x, y, 4, x, y, rr * bw); rg.addColorStop(0, "rgba(110,170,255,0.26)" if role == "slow" else "rgba(170,220,255,0.2)"); rg.addColorStop(1, "rgba(120,160,255,0)"); c.fillStyle = rg; c.beginPath(); c.ellipse(x, y, rr * bw, rr * bw / 1.5, 0, 0, 7); c.fill()
		if J.t(J.gp(p, "win")) and role != "aura":
			var re = (J.num(S0.eff) * PX + CELL * 0.5) * bw; var k = 1 - J.num(p.win.t) / (maxf(1.0, J.num(S0.dl)) / 60.0); c.strokeStyle = "rgba(255,120,90," + _a(0.7 * (1 - k)) + ")"; c.lineWidth = 3; c.beginPath(); c.ellipse(x, y, re * (0.6 + 0.4 * k), re * (0.6 + 0.4 * k) / 1.5, 0, 0, 7); c.stroke()
		if bm or (J.seq(J.gp(Tf, "selPost"), float(i)) and _pnow() - J.num(J.gp(Tf, "selAt")) < 6000):
			var cl = J.str(FX_COL.get(role, "")); var ra = rr * bw; c.fillStyle = "rgba(" + cl + ",0.1)"; c.strokeStyle = "rgba(" + cl + "," + _a(0.75 + 0.2 * sin(t * 4)) + ")"; c.lineWidth = 2.5; c.beginPath(); c.ellipse(x, y, ra, ra / 1.5, 0, 0, 7); c.fill(); c.stroke()
			c.font = "bold " + _px(10 * U) + " sans-serif"; c.textAlign = "center"; c.fillStyle = "rgb(" + cl + ")"; c.fillText(T("射程", "射程"), x, y + ra / 1.5 - 4 * U)
		c.strokeStyle = "rgba(190,160,255,0.16)"; c.setLineDash([3, 6]); c.lineWidth = 1.5; c.beginPath(); c.ellipse(x, y, rr * bw, rr * bw / 1.5, 0, t * 0.3, t * 0.3 + 6.283); c.stroke(); c.setLineDash([])
	var GR = J.gp(L, "grid")
	if J.t(GR):
		for yy in 10:
			for xx in 6:
				var tt = J.num(J.mc(GR, "ty", [float(xx), float(yy)])); var px = bx + (J.num(GR.x0) + xx * J.num(GR.cw)) * bw; var py = by + (J.num(GR.y0) + yy * J.num(GR.ch)) * bh
				if tt == 3 or tt == 4:
					c.strokeStyle = "rgba(200,220,210,0.10)"
					c.lineWidth = 1
					c.strokeRect(px + 1, py + 1, J.num(GR.cw) * bw - 2, J.num(GR.ch) * bh - 2)
	var mvF = J.gp(Tf, "moveFrom"); var walV = J.num(J.gp(sd, "wal"))
	for i in LP.size():
		var s = LP[i]; var p = SP[i] if i < SP.size() else null; var xy = _P(Tf, s.x, s.y); var x = xy[0]; var y = xy[1]; var q = tf_rect(Tf, s)
		var x0 = bx + J.num(q[0]) * bw + 2; var y0 = by + J.num(q[1]) * bh + 2; var cw = (J.num(q[2]) - J.num(q[0])) * bw - 4; var ch = (J.num(q[3]) - J.num(q[1])) * bh - 4; var col = [168, 104, 200] if J.t(J.gp(s, "h")) else [214, 138, 58]; var cs = minf(cw, ch)
		if mvF != null:
			var A = LP[int(J.num(mvF))]
			if i != int(J.num(mvF)) and J.seq(J.gp(A, "h"), J.gp(s, "h")) and J.num(_or(J.gp(A, "s"), 1.0)) == J.num(_or(J.gp(s, "s"), 1.0)): c.strokeStyle = "rgba(255,233,160," + _a(0.5 + 0.5 * sin(t * 6)) + ")"; c.lineWidth = 4; c.strokeRect(x0 - 3, y0 - 3, cw + 6, ch + 6)
		if not J.t(p) or not J.t(J.gp(p, "role")):
			if not bm: continue
			var pu = 0.8 + 0.2 * sin(t * 2.5 + i); c.fillStyle = "rgba(" + str(col[0]) + "," + str(col[1]) + "," + str(col[2]) + "," + _a(0.62 * pu) + ")"; c.fillRect(x0, y0, cw, ch); c.setLineDash([6, 4]); c.strokeStyle = "rgba(255,240,210,0.9)"; c.lineWidth = 2; c.strokeRect(x0 + 2, y0 + 2, cw - 4, ch - 4); c.setLineDash([])
			c.fillStyle = "#fff6e6"; c.textAlign = "center"; c.font = "900 " + _px(cs * 0.42) + " sans-serif"; c.lineWidth = 3; c.strokeStyle = "rgba(60,30,10,0.8)"; c.strokeText("+", x, y + cs * 0.08); c.fillText("+", x, y + cs * 0.08); c.font = "bold " + _px(cs * 0.2) + " sans-serif"
			var lb = (T("2格・", "2格・") if J.num(J.gp(s, "s")) == 2 else "") + T("建造", "建造"); c.strokeText(lb, x, y + cs * 0.38); c.fillText(lb, x, y + cs * 0.38); continue
		var role = J.str(p.role); var built = not (J.num(J.gp(p, "build")) > 0)
		if built:
			fx_frame(c, role, x0, y0, cw, ch, t, i, fx_trigOf(p, t), U)
			if (role == "scare" or role == "trap") and J.t(tf_ambush(Tf, float(i))):
				c.font = "bold " + _px(9 * U) + " sans-serif"; c.textAlign = "left"; c.lineWidth = 3; c.strokeStyle = "#000"; c.fillStyle = "#ffb060"; c.strokeText(T("埋伏", "埋伏"), x0 + 2 * U, y0 + 10 * U); c.fillText(T("埋伏", "埋伏"), x0 + 2 * U, y0 + 10 * U)
		elif bm:
			c.strokeStyle = "rgba(" + str(col[0]) + "," + str(col[1]) + "," + str(col[2]) + ",0.6)"
			c.lineWidth = 2
			c.strokeRect(x0, y0, cw, ch)
		else:
			c.fillStyle = "rgba(60,40,80,0.35)" if J.t(J.gp(s, "h")) else "rgba(80,60,30,0.35)"
			c.beginPath()
			c.ellipse(x, y + ch * 0.32, cw * 0.5, ch * 0.22, 0, 0, 7)
			c.fill()
		var cap = tf_lvCap(Tf); var lv = J.num(_or(J.gp(p, "lv"), 1.0)); var mx2 = lv >= 5; var lab = "MAX" if mx2 else "Lv" + J.str(lv); var ly = y0 - 34 * U
		c.font = "900 " + _px(11 * U) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 3; c.strokeStyle = "#000"; c.fillStyle = "#ffd45a" if mx2 else ("#f0c080" if lv >= cap else "#ffe9b0"); c.strokeText(lab, x, ly); c.fillText(lab, x, ly)
		var M = J.mc(Tf, "staffMul", [p])
		if not built:
			var k = 1 - J.num(p.build) / (3.0 if lv > 1 else 5.0); c.fillStyle = "rgba(0,0,0,0.6)"; c.fillRect(x0, y0 - 14 * U, cw, 9 * U); c.fillStyle = "#7fd38f"; c.fillRect(x0, y0 - 14 * U, cw * maxf(0.0, k), 9 * U)
			c.fillStyle = "#fff"; c.font = "bold " + _px(10 * U) + " sans-serif"; c.textAlign = "left"; c.fillText(T("招魂中…", "招魂中…"), x0, y0 - 18 * U)
		elif role == "puzzle" and J.gp(p, "ph") != null:
			var L0 = J.gp(J.gp(_devL("puzzle", J.gp(p, "sz")), "lv"), lv - 1); var mx = J.num(L0[1]) * J.num(M.hp); var sv = J.num(J.gp(p, "solved")); var kk = (1 - sv / J.num(L0[4])) if sv > 0 else maxf(0.0, J.num(p.ph)) / mx
			c.fillStyle = "rgba(0,0,0,0.7)"; c.fillRect(x0, y0 + ch - 9 * U, cw, 7 * U); c.fillStyle = "#6a6a7a" if sv > 0 else "#c084ff"; c.fillRect(x0, y0 + ch - 9 * U, cw * kk, 7 * U)
			c.font = "bold " + _px(10 * U) + " sans-serif"; c.textAlign = "center"; c.fillStyle = "#bbb" if sv > 0 else "#f0dcff"; c.lineWidth = 3; c.strokeStyle = "#000"
			var cs2 = J.str(ceilf(sv)); var tx2 = TT("重置 {n}秒", "重置 {n}秒", {"n": cs2}) if sv > 0 else J.str(maxf(0.0, J.round(J.num(p.ph)))) + "/" + J.str(J.round(mx)); c.strokeText(tx2, x, y0 + ch - 12 * U); c.fillText(tx2, x, y0 + ch - 12 * U)
		elif role != "aura" and role != "slow" and not J.t(J.gp(p, "win")) and J.gp(p, "anim") == null:
			var L0 = J.gp(J.gp(_devL(p.role, J.gp(p, "sz")), "lv"), lv - 1); var k = minf(1.0, J.num(J.gp(p, "cd")) / (J.num(L0[3]) * J.num(M.cd)))
			if k < 1:
				c.fillStyle = "rgba(0,0,0,0.6)"
				c.fillRect(x0, y0 + ch - 6 * U, cw, 4 * U)
				c.fillStyle = "#e8c070"
				c.fillRect(x0, y0 + ch - 6 * U, cw * k, 4 * U)
		if bm:
			c.fillStyle = "rgba(20,20,24,0.8)"
			c.fillRect(x0, y0 - 2, 30 * U, 14 * U)
			c.fillStyle = "#ffe9b0"
			c.font = "bold " + _px(10 * U) + " sans-serif"
			c.textAlign = "left"
			c.fillText("Lv" + J.str(lv), x0 + 3 * U, y0 + 9 * U)
		if J.gp(p, "staff") != null:
			var nm2 = J.t(J.gp(M, "named")); c.strokeStyle = ("rgba(255,212,90," + _a(0.6 + 0.3 * sin(t * 4)) + ")") if nm2 else "rgba(158,240,176,0.7)"; c.lineWidth = 3; c.strokeRect(x0 - 2, y0 - 2, cw + 4, ch + 4)
			c.fillStyle = "#ffd45a" if nm2 else "#9ef0b0"; c.font = "bold " + _px(9 * U) + " sans-serif"; c.textAlign = "right"; c.fillText(T("加持", "加持") + ("★" if nm2 else ""), x0 + cw - 2, y0 + ch - 3); c.textAlign = "left"
		if J.num(J.gp(p, "blind")) > 0:
			p["blind"] = J.num(p.blind) - 1 / 30.0; c.fillStyle = "rgba(0,0,0,0.6)"; c.fillRect(x0, y0 + ch * 0.35, cw, 14 * U); c.fillStyle = "#ffb0a0"; c.font = "bold " + _px(9.5 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("視線被擋", "視線被擋"), x0 + cw / 2, y0 + ch * 0.35 + 10.5 * U); c.textAlign = "left"
		if J.num(J.gp(p, "stun")) > 0:
			c.fillStyle = "rgba(255,250,200,0.35)"; c.fillRect(x0, y0, cw, ch); c.fillStyle = "#fff3b0"; c.font = "bold " + _px(9.5 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("被照住", "被照住"), x0 + cw / 2, y0 + ch * 0.6); c.textAlign = "left"
		var uc = tf_upCost(Tf, p)
		if walV >= J.num(uc) and built:
			c.fillStyle = "#e8303a"
			c.beginPath()
			c.arc(x0 + cw - 4 * U, y0 + 2 * U, 5 * U, 0, 7)
			c.fill()
			c.strokeStyle = "#fff"
			c.lineWidth = 1.5
			c.stroke()
	J.mc(Tf, "drawProps", []); J.mc(Tf, "drawTraces", []); J.mc(Tf, "drawObsFx", [])
	var NU = J.num(G("NPC_UNIT")) if has("NPC_UNIT") else 69.0; var hh = bh * 0.042; var hhP = hh * J.num(D.PPL)
	var ult = J.gp(Tf, "ult"); var list = []
	for w in J.iter(J.gp(Tf, "walkers")):
		var gone = J.gp(w, "gone")
		if not (J.num(w.t) >= 0 and (J.t(gone) or not J.t(J.gp(tf_wseg(Tf, w), "hide"))) and not (J.seq(gone, "suck") and J.t(ult) and J.t(J.gp(ult, "mouth")))): continue
		var wp0 = tf_wp(Tf, w); var xy = _P(Tf, wp0[0], wp0[1]); var x = xy[0]; var y = xy[1]
		if J.seq(gone, "suck"):
			var e = minf(1.0, J.num(w.suckT) / 1.0); var e2 = e * e; var a0 = _P(Tf, w.suckFrom[0], w.suckFrom[1]); var mxy = J.gp(ult, "mouthXY") if J.t(ult) else null
			var t2 = mxy if J.t(mxy) else _P(Tf, w.suckTo[0], w.suckTo[1]); var tx2 = J.num(t2[0]); var ty2 = J.num(t2[1]); var r2 = 1 - e2; var an = e * PI * 3; var dx = a0[0] - tx2; var dy = a0[1] - ty2
			x = tx2 + (dx * cos(an) - dy * sin(an)) * r2; y = ty2 + (dx * sin(an) + dy * cos(an)) * r2 * 0.8
		if not J.t(gone):
			var of = tf_wOff(Tf, w, U)
			x += of[0]
			y += of[1]
			w["_rot"] = of[2]
		else: w["_rot"] = 0.0
		list.append([y, w, x])
	list = _ssort(list, func(a): return a[0])
	var ctx = {"c": c, "b": b, "U": U, "t": t, "hhP": hhP, "hh": hh, "NU": NU, "sd": sd}
	var items = []
	for it in list: items.append([it[0], 0, it[1], it[2]])
	for i in LP.size():
		var s = LP[i]; var p = SP[i] if i < SP.size() else null
		if not J.t(p) or J.gp(p, "g") == null: continue
		var hd = J.mc(Tf, "fgHold", [s]); var yA = (by + J.num(tf_rect(Tf, s)[3]) * bh) if J.t(J.gp(p, "role")) else _P(Tf, s.x, s.y)[1]
		items.append([maxf(yA, (by + J.num(hd.fy) * bh + 0.5) if J.t(hd) else 0.0), 1, s, i])
	for o in J.iter(_or(J.gp(L, "obs"), [])):
		if J.t(J.gp(o, "prop")) and not J.seq(J.gp(o, "t"), "p") and not J.seq(J.gp(o, "t"), "e"): items.append([by + J.num(o.y1) * bh, 2, o])
	for F in J.iter(J.mc(Tf, "fgList", [])): items.append([by + J.num(F.fy) * bh, 3, F])
	items = _ssort2(items)
	var hidW = []
	for it in items:
		if it[1] == 0 and not J.t(J.gp(it[2], "gone")) and J.t(J.mc(Tf, "fgCover", [(J.num(it[3]) - bx) / bw, (J.num(it[0]) - by) / bh])): it.append(1); hidW.append(it)
	for it in items:
		if it[1] == 0: _drawW(Tf, ctx, it[0], it[2], it[3], "body" if it.size() > 4 else "")
		elif it[1] == 1: _drawPost(Tf, ctx, it[2], it[3])
		elif it[1] == 2: J.mc(Tf, "drawProp", [it[2]])
		else: J.mc(Tf, "drawFg", [it[2]])
	for it in hidW: _drawW(Tf, ctx, it[0], it[2], it[3], "ghost")
	if has("StnFoes"): J.mc(G("StnFoes"), "draw", [c, Tf])
	for w in J.iter(J.gp(Tf, "walkers")):
		if J.t(J.gp(w, "beam")) and not J.t(J.gp(w, "gone")):
			var sp = J.gp(J.gp(L, "posts"), w.beam.i)
			if not J.t(sp): continue
			var wp1 = tf_wp(Tf, w); var a1 = _P(Tf, wp1[0], wp1[1]); var b1 = _P(Tf, sp.x, sp.y); var g2 = c.createLinearGradient(a1[0], a1[1] - hh * 0.5, b1[0], b1[1])
			g2.addColorStop(0, "rgba(255,250,200,0.75)"); g2.addColorStop(1, "rgba(255,250,200,0.1)"); c.fillStyle = g2; c.beginPath(); c.moveTo(a1[0], a1[1] - hh * 0.5); c.lineTo(b1[0] - 22 * U, b1[1] - 14 * U); c.lineTo(b1[0] + 22 * U, b1[1] + 14 * U); c.closePath(); c.fill()
	J.mc(Tf, "drawSpecial", [])
	J.mc(Tf, "drawDfx", [U, hhP, t])
	var Bl = J.gp(Tf, "blown")
	if J.t(Bl):
		Bl["t"] = J.num(Bl.t) + 1 / 30.0; var bxy = _P(Tf, Bl.x, Bl.y)
		if J.t(J.gp(Bl, "k")): _ghostDraw(c, Bl.k, bxy[0] + J.num(Bl.t) * 120 * U, bxy[1] - J.num(Bl.t) * 160 * U, hh / 60 * (1 - J.num(Bl.t) * 0.5), {"t": t, "pose": "startle", "alpha": maxf(0.0, 1 - J.num(Bl.t)), "rot": J.num(Bl.t) * 6, "flip": false})
		if J.num(Bl.t) > 1: J.sp(Tf, "blown", null)
	for s2 in J.iter(J.gp(Tf, "shots")):
		if J.num(s2.t) < 0: continue
		var a1 = _P(Tf, s2.from[0], s2.from[1]); var b1 = _P(Tf, s2.to[0], s2.to[1]); var k = J.num(s2.t); var ax = a1[0]; var ay = a1[1]; var bx1 = b1[0]; var by1 = b1[1]
		c.save(); c.translate(ax + (bx1 - ax) * k, ay + (by1 - ay) * k - sin(k * 3.14) * (90.0 if J.t(J.gp(s2, "hi")) else 50.0) * U); c.rotate(k * 10); c.fillStyle = "#efe5cc"; c.strokeStyle = "#2e4a86"; c.lineWidth = 1.5
		c.beginPath(); c.ellipse(0, 0, 9 * U, 5 * U, 0, 0, PI); c.closePath(); c.fill(); c.stroke(); c.beginPath(); c.ellipse(0, 0, 9 * U, 2.4 * U, 0, 0, 7); c.fillStyle = "#d8ccb0"; c.fill(); c.stroke(); c.restore()
		c.strokeStyle = "rgba(242,234,210,0.25)"; c.lineWidth = 2; c.beginPath()
		for j in 9:
			var kk = k * j / 8.0; var px = ax + (bx1 - ax) * kk; var py = ay + (by1 - ay) * kk - sin(kk * 3.14) * 50 * U
			if j: c.lineTo(px, py)
			else: c.moveTo(px, py)
		c.stroke()
	var NT = J.t(J.gp(Tf, "_nat")); var coinEl = null if NT else _q("#stt-coin"); var cr = J.gp(Tf, "_natCoin") if NT and J.t(J.gp(Tf, "_natCoin")) else (J.mc(coinEl, "getBoundingClientRect", []) if J.t(coinEl) else {"left": Wd - 60, "top": 20.0, "width": 40.0, "height": 20.0})
	var ccx = J.num(cr.left) + J.num(cr.width) / 2; var ccy = J.num(cr.top) + J.num(cr.height) / 2
	for q in J.iter(J.gp(Tf, "parts")):
		var kd = J.str(J.gp(q, "kind"))
		if kd == "coin": continue
		var pxy = _P(Tf, q.x, q.y); var px = pxy[0]; var py = pxy[1]; var al = minf(1.0, J.num(q.life))
		if kd == "mist":
			var rg = c.createRadialGradient(px, py, 1, px, py, 18 * U); rg.addColorStop(0, "rgba(200,225,255," + _a(0.25 * al) + ")"); rg.addColorStop(1, "rgba(200,225,255,0)"); c.fillStyle = rg; c.beginPath(); c.arc(px, py, 18 * U, 0, 7); c.fill()
		elif kd == "smoke":
			var rg = c.createRadialGradient(px, py, 1, px, py, 16 * U); rg.addColorStop(0, "rgba(235,235,235," + _a(0.55 * al) + ")"); rg.addColorStop(1, "rgba(235,235,235,0)"); c.fillStyle = rg; c.beginPath(); c.arc(px, py, 16 * U, 0, 7); c.fill()
		elif kd == "shard":
			c.save(); c.translate(px, py); c.rotate(J.num(q.life) * 12 + J.num(q.x) * 90); c.fillStyle = "rgba(" + ("60,90,160" if fmod(J.num(q.x) * 1e4, 3.0) < 1 else "240,232,212") + "," + _a(al) + ")"
			c.beginPath(); c.moveTo(0, -4 * U); c.lineTo(4 * U, 3 * U); c.lineTo(-3 * U, 3 * U); c.closePath(); c.fill(); c.restore()
		elif kd == "soul": c.fillStyle = "rgba(190,170,255," + _a(al) + ")"; c.beginPath(); c.arc(px, py, 3 * U, 0, 7); c.fill()
		else:
			c.fillStyle = "rgba(242,234,210," + _a(al) + ")"
			c.fillRect(px - 3 * U, py - 2 * U, 6 * U, 4 * U)
	c.textAlign = "center"
	for f in J.iter(J.gp(Tf, "fx")):
		var fxy = _P(Tf, f.x, f.y); c.globalAlpha = maxf(0.0, 1 - J.num(f.t) / 1.2); c.font = "bold " + _px(15 * U) + " sans-serif"; c.lineWidth = 4; c.strokeStyle = "#1a0f08"; c.strokeText(f.s, fxy[0], fxy[1] - J.num(f.t) * 30); c.fillStyle = f.col; c.fillText(f.s, fxy[0], fxy[1] - J.num(f.t) * 30)
	if J.t(J.gp(Tf, "ult")): J.mc(Tf, "drawUltScene", [])
	J.mc(Tf, "drawCaps", [])
	c.globalAlpha = 1; c.restore()
	var tn = J.gp(Tf, "tint")
	if J.t(tn):
		c.fillStyle = tn.col
		c.globalAlpha = minf(1.0, J.num(tn.t) / 0.4)
		c.fillRect(0, 0, Wd, Hd)
		c.globalAlpha = 1
	for q in J.iter(J.gp(Tf, "parts")):
		if not J.seq(J.gp(q, "kind"), "coin") or J.num(J.gp(q, "k")) < 0: continue
		var pxy = _P(Tf, q.x, q.y); var sxy = tf_toScreen(Tf, pxy[0], pxy[1]); var sx = J.num(sxy[0]); var sy = J.num(sxy[1]); var kq = J.num(q.k); var e = kq * kq
		var px = sx + (ccx - sx) * e; var py = sy + (ccy - sy) * e - sin(kq * PI) * 60 * U; c.fillStyle = "#ffd45a"; c.strokeStyle = "#7a4a10"; c.lineWidth = 1.5; c.beginPath(); c.ellipse(px, py, 6 * U * absf(cos(t * 9 + J.num(q.x) * 50)) + 1, 6 * U, 0, 0, 7); c.fill(); c.stroke()
	var fl = J.num(J.gp(Tf, "flash"))
	if fl > 0:
		c.fillStyle = "rgba(255,255,255," + _a(fl / 0.18 * 0.55) + ")"
		c.fillRect(0, 0, Wd, Hd)
static func _ssort2(items: Array) -> Array:
	var o = items.duplicate()
	for i in range(1, o.size()):
		var v = o[i]; var j = i - 1
		while j >= 0 and (J.num(o[j][0]) > J.num(v[0]) or (J.num(o[j][0]) == J.num(v[0]) and o[j][1] > v[1])): o[j + 1] = o[j]; j -= 1
		o[j + 1] = v
	return o
static func _drawW(Tf, X, y0, w, x0, mode: String) -> void:
	var c = X.c; var b = X.b; var U = X.U; var t = X.t; var hh = X.hhP; var NU = X.NU
	var x = J.num(x0); var y = J.num(y0); var a = 1.0; var gone = J.gp(w, "gone"); var run = J.seq(gone, "run"); var suck = J.seq(gone, "suck")
	if run: a = 1.0 if J.num(w.runT) < 1.5 else maxf(0.0, 1 - (J.num(w.runT) - 1.5) / 0.5)
	var ssc = maxf(0.05, 1 - J.num(w.suckT)) if suck else 1.0
	var react = J.num(w.react) / 0.6 if J.num(J.gp(w, "react")) > 0 else 0.0; var lift = sin(react * PI) * hh * 0.35; var spin = J.num(J.gp(w, "spin")) > 0
	var right = false
	if run:
		var rp = J.gp(w, "runPath"); right = ((J.num(rp[1][0]) - J.num(rp[0][0])) if (J.t(rp) and J.len(rp) > 1) else 0.0) < 0
	else: right = (J.num(tf_wp(Tf, w, 0.01)[0]) - J.num(tf_wp(Tf, w)[0])) >= 0
	var gh2 = mode == "ghost"; c.save(); c.globalAlpha = a * (0.34 if gh2 else 1.0)
	if not gh2:
		c.fillStyle = "rgba(0,0,0,0.4)"
		c.beginPath()
		c.ellipse(x, y, hh * 0.24, hh * 0.06, 0, 0, 7)
		c.fill()
	if not gh2 and J.num(J.gp(w, "frost")) > 0:
		c.strokeStyle = "rgba(140,200,255,0.9)"; c.lineWidth = 2
		for j in 3:
			c.beginPath(); c.ellipse(x, y - hh * (0.2 + j * 0.25), hh * 0.3, hh * 0.07, 0, t * 2 + j, t * 2 + j + 4.5); c.stroke()
	if spin:
		for j in 4:
			var ang = t * 3 + j * 1.57; var rx = x + cos(ang) * hh * 0.7; var ry = y - hh * 0.4 + sin(ang) * hh * 0.25; c.fillStyle = "rgba(120,80,170,0.35)"; c.fillRect(rx - hh * 0.12, ry - hh * 0.45, hh * 0.24, hh * 0.7)
	c.translate(x + ((randf() - 0.5) * 3 if react != 0 else 0.0), y - lift)
	if suck:
		c.scale(ssc, ssc)
		c.rotate(J.num(w.suckT) * 8)
	if spin: c.scale(1.0 if cos(t * 9) >= 0 else -1.0, 1)
	if J.num(J.gp(w, "_rot")) != 0: c.translate(0, -hh * 0.4); c.rotate(w._rot); c.translate(0, hh * 0.4)
	if J.num(J.gp(w, "hair")) > 0 and not gh2: w["hair"] = J.num(w.hair) - 1 / 30.0
	if run and J.gp(w, "fall") == null: w["fall"] = randf() < 0.35
	var falling = run and J.t(J.gp(w, "fall")) and J.num(w.runT) < 0.45
	var pose = ""
	if suck: pose = "startle"
	elif falling: pose = "cower"
	elif run: pose = "run"
	elif react > 0:
		if not J.t(J.gp(w, "weak2")): w["weak2"] = "tremble" if randf() < 0.4 else "startle"
		pose = J.str(w.weak2)
	elif J.t(J.gp(w, "act")): pose = J.str(w.act.pose)
	elif J.t(J.gp(w, "lift")) or J.t(J.gp(w, "fly")): pose = "startle"
	elif J.t(J.gp(w, "chase")): pose = "run"
	elif J.num(J.gp(w, "stay")) > 0: pose = "startle"
	elif J.num(J.gp(w, "block")) > 0: pose = "cower"
	elif J.num(J.gp(w, "back")) > 0: pose = "run"
	elif J.num(J.gp(w, "fear")) > 0: pose = "tremble"
	else: pose = "move"
	var face = "t" if (run or react > 0) else ("n" if J.seq(gone, "out") else null)
	if J.t(J.gp(w, "tint")): c.filter = w.tint
	if gh2: c.filter = "brightness(0) invert(1) sepia(1) hue-rotate(150deg) saturate(4)"
	var flp = right if (run or J.num(J.gp(w, "back")) > 0 or J.num(J.gp(w, "rev")) > 0) else not right
	var ok = J.t(J.gp(w, "foe")) and has("StnFoes") and J.t(J.mc(G("StnFoes"), "drawBody", [c, w, hh, t, {"flip": flp}]))
	if not ok and has("ART") and CHAR_H_OK(J.gp(w, "spr")):
		if not J.t(J.gp(w, "seed")): w["seed"] = randf() * 9
		var hold = J.t(J.gp(w, "act")) and J.t(J.gp(w.act, "hold"))
		J.mc(G("ART"), "drawChar", [c, w.spr, 0.0, 0.0, hh / NU, {"t": t + J.num(w.seed), "pose": pose, "pt": (1 - react) if react != 0 else 0.0, "face": face, "walk": react == 0 and not (J.num(J.gp(w, "stay")) > 0) and not (J.num(J.gp(w, "block")) > 0) and not hold, "flip": flp, "shadow": false}]); ok = true
	if not ok:
		var im = _spr(J.gp(w, "spr"))
		if _nw(im) > 0: tf_drawSprite(Tf, im, w, hh * (0.92 if _pbfoe(w.spr) else 1.06), pose, t, flp, react, U)
	c.filter = "none"; c.globalAlpha = a; J.mc(Tf, "drawAcc", [w, hh, t, U])
	if J.t(J.gp(w, "sqAcc")): J.mc(Tf, "drawSqAcc", [w, hh, t])
	c.restore()
	if mode == "body": return
	c.save(); c.globalAlpha = a
	var crew = J.gp(w, "crew")
	if J.t(crew):
		c.font = "bold " + _px(11 * U) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 3; c.strokeStyle = "#000"; c.strokeText(w.n, x, y - hh - 16 * U); c.fillStyle = crew.tag; c.fillText(w.n, x, y - hh - 16 * U)
		var af = J.gp(w, "atkFx")
		if J.t(af):
			var P0 = J.gp(J.gp(J.gp(Tf, "lay"), "posts"), af.i); var pxy = _P(Tf, P0.x, P0.y); var px = pxy[0]; var py = pxy[1]; var k = 1 - J.num(af.t) / 0.6; var cn = J.str(crew.n)
			if cn == "天師":
				for j in 3:
					var rr = fmod(k * 1.2 + j * 0.3, 1.0); c.strokeStyle = "rgba(255,210,90," + _a(1 - rr) + ")"; c.lineWidth = 3; c.beginPath(); c.arc(x + hh * 0.25, y - hh * 0.8, rr * 40 * U, -1, 1); c.stroke()
				c.fillStyle = "#ffd45a"; c.font = "bold " + _px(12 * U) + " sans-serif"; c.fillText("叮鈴！", x + 18 * U, y - hh * 1.05)
			else:
				var g2 = c.createLinearGradient(x, y - hh * 0.6, px, py); g2.addColorStop(0, "rgba(255,250,200,0.7)" if cn == "保安" else "rgba(255,255,255,0.85)"); g2.addColorStop(1, "rgba(255,255,220,0)"); c.fillStyle = g2
				c.beginPath(); c.moveTo(x, y - hh * 0.6); c.lineTo(px - 18 * U, py - 10 * U); c.lineTo(px + 18 * U, py + 10 * U); c.closePath(); c.fill()
				if cn != "保安" and k < 0.3:
					c.fillStyle = "rgba(255,255,255,0.7)"; c.beginPath(); c.arc(x + 10 * U, y - hh * 0.7, 12 * U, 0, 7); c.fill(); c.fillStyle = "#ff4d6a"; c.font = "bold " + _px(10 * U) + " sans-serif"; c.fillText("● LIVE", x, y - hh * 1.15)
	if not J.t(gone):
		var bw = hh * 0.4; c.fillStyle = "rgba(0,0,0,0.65)"; c.fillRect(x - bw / 2, y - hh - 7 * U, bw, 4 * U); c.fillStyle = "#ff8a5a" if J.t(crew) else "#6ec3ff"; c.fillRect(x - bw / 2, y - hh - 7 * U, bw * maxf(0.0, J.num(w.hp) / J.num(w.max)), 4 * U)
	if react <= 0: w["weak2"] = null
	if J.num(J.gp(w, "pulled")) > 0:
		w["pulled"] = J.num(w.pulled) - 1 / 30.0; c.strokeStyle = "rgba(192,132,255," + _a(J.num(w.pulled)) + ")"; c.lineWidth = 3
		for j in 2:
			c.beginPath(); c.arc(x, y - hh * 0.5, (14 + j * 9) * U, t * 5 + j, t * 5 + j + 4.5); c.stroke()
	if (react > 0 or J.num(J.gp(w, "stay")) > 0) and not J.t(crew):
		c.fillStyle = "#ffe14a"; c.font = "900 " + _px(18 * U) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 4; c.strokeStyle = "#2a1006"; c.strokeText("!", x + hh * 0.32, y - hh - 14 * U - lift); c.fillText("!", x + hh * 0.32, y - hh - 14 * U - lift)
	if J.t(J.gp(w, "say")):
		J.sp(Tf, "_bub", J.num(J.gp(Tf, "_bub")) + 1)
		if J.num(Tf._bub) <= 3:
			var s2 = w.say.s; c.font = "bold " + _px(12 * U) + " sans-serif"; var tw = J.num(J.gp(c.measureText(J.str(s2)), "width")) + 12 * U; var bx = maxf(J.num(b.x) + 4, minf(J.num(b.x) + J.num(b.w) - tw - 4, x - tw / 2)); var by = y - hh - 40 * U - lift
			c.fillStyle = "rgba(255,250,235,0.95)"; c.strokeStyle = "#3a2212"; c.lineWidth = 2; c.beginPath(); c.roundRect(bx, by, tw, 20 * U, 8 * U); c.fill(); c.stroke()
			c.fillStyle = "#3a2212"; c.textAlign = "left"; c.textBaseline = "middle"; c.fillText(s2, bx + 6 * U, by + 10 * U); c.textBaseline = "alphabetic"
	c.restore()
const PLINE := {"pontianak": "嘻——嘻——", "eguiking": "開飯喇！", "toyol": "嘻嘻，錢錢～", "tianhua": "……", "laojiang": "嗚——", "xiaozhi": "沙沙沙…"}
static func _drawPost(Tf, X, s, i) -> void:
	var c = X.c; var b = X.b; var U = X.U; var t = X.t; var hh = X.hh; var sd = X.sd
	var p = J.gp(J.gp(sd, "posts"), float(i))
	if not J.t(p) or J.gp(p, "g") == null: return
	var g = ghost(p.g)
	if not J.t(g): return
	if J.t(J.gp(p, "role")): g = g.duplicate(); g["k"] = tf_devK(Tf, p)
	var typ = J.gp(J.gp(D.DEV, p.role), "kind") if J.t(J.gp(p, "role")) else gType(g); var K = J.gp(D.KIND, typ); var xy = _P(Tf, s.x, s.y); var x = xy[0]; var y = xy[1]
	var base = hh * 1.3 / 60 * 1.45 * (1.3 if J.num(J.gp(p, "sz")) == 2 else 1.0); var fx = J.gp(p, "fx")
	if J.num(J.gp(p, "build")) > 0: return
	var dim = _spr("dv_" + J.str(p.role) + "_" + J.str(_or(J.gp(p, "sz"), 1.0))) if J.t(J.gp(p, "role")) else null; var dimOk = _nw(dim) > 0
	if dimOk:
		var q = tf_rect(Tf, s); var dw = (J.num(q[2]) - J.num(q[0])) * J.num(b.w) * 1.25; var dh = dw * J.num(J.gp(dim, "naturalHeight")) / J.num(J.gp(dim, "naturalWidth")); var by = J.num(b.y) + J.num(q[3]) * J.num(b.h) + 4 * U
		var sh = (1 + sin(t * 40) * 0.03) if (J.gp(p, "anim") != null or J.t(J.gp(p, "win"))) else 1.0
		c.save(); c.translate(x, by); c.scale(sh, sh)
		if J.gp(p, "staff") != null: J.sp(c, "shadowColor", "#ffd45a" if J.t(J.gp(J.mc(Tf, "staffMul", [p]), "named")) else "#9ef0b0"); J.sp(c, "shadowBlur", 14)
		var kst = tf_devK(Tf, p) if (J.gp(p, "staff") != null and J.t(ghost(p.staff))) else null
		_fxDraw(c, dim, p.role, _or(J.gp(p, "sz"), 1.0), -dw / 2, -dh, dw, dh, t, i, {"p": fx_emerge(p, t), "k": kst, "sc": base * 0.95}); c.restore()
	var ftp = _P(Tf, fx.tx, fx.ty) if J.t(fx) else null
	var tx = ftp[0] if J.t(fx) else x; var flip = (tx < x) if J.t(fx) else (sin(t * 0.4 + i) < 0)
	var gx = x; var gy = y + 10 * U; var sc = base; var al = 0.62 + 0.14 * sin(t * 1.6 + i); var pose = "idle"; var pt = 0.0; var rot = sin(t * 1.3 + i) * 0.04
	if J.t(J.gp(s, "h")): gy += sin(t * 1.5 + i) * 3 * U
	else: sc *= 1 + sin(t * 2 + i) * 0.02
	if J.num(J.gp(p, "hurt")) > 0: p["hurt"] = J.num(p.hurt) - 1 / 30.0; gx += (randf() - 0.5) * 6 * U
	var role = J.str(J.gp(p, "role"))
	if not dimOk and (role == "aura" or role == "slow") and J.num(J.gp(p, "auraOn")) > 0:
		al = 0.75; pose = "cast"; pt = fmod(t * 0.8, 1.0); gx += sin(t * 2.2 + i) * 8 * U
		for j in range(1, 4): _ghostDraw(c, g.k, gx - sin(t * 2.2 + i - j * 0.25) * 8 * U * j * 0.6, gy, sc, {"t": t, "pose": pose, "pt": pt, "alpha": 0.12 / j, "flip": flip})
	if J.t(fx):
		var k = minf(1.0, J.num(fx.t) / 0.9); var hit = k / 0.25 if k < 0.25 else 1 - (k - 0.25) / 0.75; al = 0.95 * (1 - maxf(0.0, k - 0.8) * 4); pose = "windup" if k < 0.25 else "strike"; pt = k / 0.25 if k < 0.25 else minf(1.0, (k - 0.25) * 2)
		var dx = tx - x; var dy = ftp[1] - y; var ft = J.str(J.gp(fx, "type")); var fv = J.t(J.gp(fx, "v"))
		if J.t(J.gp(fx, "aura")):
			if fv:
				gx += dx * hit * 0.7
				gy += dy * hit * 0.7
				rot = sin(t * 9) * 0.2
			else:
				sc *= 1 + hit * 0.35
				rot = hit * 0.6 * sin(k * 12)
			pose = "cast"
		elif ft == "sound" and fv: gy -= (1 - minf(1.0, k * 3)) * 70 * U; rot = (1 - minf(1.0, k * 3)) * 3; sc *= 1 + hit * 0.2; c.save()
		elif ft == "sound": gy += (1 - minf(1.0, k * 3)) * 26 * U; sc *= 1 + hit * 0.25; c.save(); c.beginPath(); c.rect(x - 80 * U, y - 160 * U, 160 * U, 160 * U + 12 * U); c.clip()
		elif (ft == "face" or ft == "shadow") and fv: gx = tx + (1.0 if flip else -1.0) * 18 * U; gy = ftp[1] + 4 * U; sc *= 0.4 + hit * 1.1; al *= minf(1.0, k * 5); rot = sin(t * 30) * 0.05 * hit
		elif ft == "face" or ft == "shadow": gx += dx * hit * 0.55; gy += dy * hit * 0.55; sc *= 1 + hit * 0.9; rot = (-1.0 if flip else 1.0) * hit * 0.15
		elif ft == "phone" and fv: pose = "cast"; var sp = k * 2 if k < 0.5 else 1.0; gx = x + dx * sp; gy = y + 10 * U + dy * sp; rot = sp * 6.28; al *= 0.4 + 0.6 * absf(cos(k * 9))
		elif ft == "phone": pose = "cast"
		elif ft == "paper": pose = "windup" if k < 0.3 else "cast"
		if J.seq(g.k, "toyol"): var e3 = sin(k * PI); gx = x + dx * e3; gy = y + 10 * U + dy * e3 - (absf(sin(k * PI * 4)) * 20 * U if fv else 0.0); pose = "move"
		var th = _spr("tianhua_hang")
		if dimOk: pass
		elif J.seq(g.k, "tianhua") and _nw(th) > 0:
			var H2 = hh * 2.2; var W2 = H2 * J.num(J.gp(th, "naturalWidth")) / J.num(J.gp(th, "naturalHeight")); var drop = sin(minf(1.0, k * 2.5) * PI / 2) * (1 - maxf(0.0, k - 0.8) * 5)
			c.save(); c.globalAlpha = maxf(0.0, al); c.translate(tx, y - H2 * 0.4 + drop * (ftp[1] - y + H2 * 0.15) - H2 * 0.6); c.rotate(sin(t * 7) * 0.08); c.drawImage(th, -W2 / 2, 0, W2, H2); c.restore()
		else: _ghostDraw(c, g.k, gx, gy, sc, {"t": t, "pose": pose, "pt": pt, "atk": hit > 0.4, "alpha": maxf(0.0, al), "flip": flip, "rot": rot})
		if ft == "sound": c.restore()
		if ft == "sound" and k > 0.2 and k < 0.8:
			var rr = (k - 0.2) / 0.6; c.strokeStyle = "rgba(255,220,120," + _a(1 - rr) + ")"; c.lineWidth = 4; c.beginPath(); c.ellipse(x, y + 6 * U, J.num(K.r) * J.num(b.w) * rr, J.num(K.r) * J.num(b.w) * rr * 0.45, 0, 0, 7); c.stroke()
		if ft == "phone" and k < 0.9:
			c.strokeStyle = "rgba(160,110,220," + _a(0.7 - k * 0.6) + ")"; c.lineWidth = 3
			for j in 5:
				var ang = j * 1.256 + t; c.beginPath(); c.moveTo(tx + cos(ang) * 22 * U, ftp[1] - 30 * U + sin(ang) * 10 * U); c.lineTo(tx + cos(ang) * 30 * U, ftp[1] - 60 * U + sin(ang) * 12 * U); c.stroke()
		var LINE = PLINE.get(J.str(g.k))
		if LINE != null and k > 0.15 and k < 0.85:
			c.font = "900 " + _px(13 * U) + " serif"; c.textAlign = "center"; c.fillStyle = "rgba(255,215,235,0.95)"; c.lineWidth = 3; c.strokeStyle = "#1a0010"; var lx = maxf(J.num(b.x) + 50 * U, minf(J.num(b.x) + J.num(b.w) - 50 * U, gx))
			c.strokeText(T(LINE, LINE), lx, gy - hh * 1.5); c.fillText(T(LINE, LINE), lx, gy - hh * 1.5)
	elif not dimOk: _ghostDraw(c, g.k, gx, gy - (hh * 0.4 if J.t(dim) else 0.0), sc, {"t": t, "pose": pose, "pt": pt, "alpha": al * (0.6 if J.t(dim) else 1.0), "flip": flip, "rot": rot})
	var hpK = 1.0 if J.t(J.gp(p, "role")) else maxf(0.0, J.num(p.hp)) / J.num(p.max)
	if hpK < 0.999:
		c.fillStyle = "rgba(0,0,0,0.6)"
		c.fillRect(x - 16 * U, y + 14 * U, 32 * U, 4 * U)
		c.fillStyle = "#a8f0a8" if hpK > 0.4 else "#ff7a6a"
		c.fillRect(x - 16 * U, y + 14 * U, 32 * U * hpK, 4 * U)
const TF_4N := {"draw": 0}

# 4o：塔防命中特效 drawDfx
static func _sm(q: float) -> float: return 0.0 if q <= 0 else (1.0 if q >= 1 else q * q * (3 - 2 * q))
static func tf_drawDfx(Tf, U, hh, t) -> void:
	var c = J.gp(Tf, "c"); U = J.num(U); hh = J.num(hh); t = J.num(t); var keep = []
	for e in J.iter(_or(J.gp(Tf, "dfx"), [])):
		if J.num(e.t) < J.num(e.dur): keep.append(e)
	J.sp(Tf, "dfx", keep)
	for e in keep:
		var w = e.w; var wp0 = tf_wp(Tf, w); var xy = _P(Tf, wp0[0], wp0[1]); var x = xy[0]; var y = xy[1]; var k = J.num(e.t) / J.num(e.dur); var fa = 1.0 if k < 0.8 else (1 - k) / 0.2; var sd = J.num(e.seed); var ek = J.str(e.k)
		c.save(); c.globalAlpha = maxf(0.0, fa)
		if ek == "trap" and J.t(fx_vx("vfx_hand_crack")):
			var im = fx_vx("vfx_hand_crack"); var up = minf(1.0, k / 0.22); var bo = (1 + 2.2 * pow(up - 1, 3) * 1.0 + 1.2 * pow(up - 1, 2)) if up < 1 else 1.0; var grip = sin(J.num(e.t) * 26) * 0.025 if (k > 0.25 and k < 0.8) else 0.0; var H2 = hh * 0.72
			c.fillStyle = "rgba(20,8,8," + _a(0.5 * fa) + ")"; c.beginPath(); c.ellipse(x, y + hh * 0.02, hh * 0.36, hh * 0.1, 0, 0, 7); c.fill()
			fx_vxDraw(c, im, x + hh * 0.05, y + hh * 0.1, H2 * maxf(0.05, bo), {"alpha": minf(1.0, up * 2), "rot": grip, "sx": 1 + grip})
			if k < 0.3:
				for j in 6:
					var a2 = j * 1.05 + sd; var d2 = k / 0.3 * hh * 0.5; c.fillStyle = "rgba(120,110,105," + _a(1 - k / 0.3) + ")"; c.fillRect(x + cos(a2) * d2, y - absf(sin(a2)) * d2 * 0.8, 3 * U, 3 * U)
			c.restore(); continue
		if ek == "puzzle" and J.t(fx_vx("vfx_mist_ring")):
			var im = fx_vx("vfx_mist_ring"); var fi = minf(1.0, k / 0.18); var br = 1 + sin(t * 2.4 + sd) * 0.06; var Dd = hh * 1.45 * br; var nh = J.num(J.gp(im, "naturalHeight")) / J.num(J.gp(im, "naturalWidth"))
			c.globalAlpha = maxf(0.0, minf(fi, fa)) * 0.92; c.save(); c.translate(x, y - hh * 0.1); c.scale(1, 0.56); c.rotate(t * 0.7 + sd); c.drawImage(im, -Dd / 2, -Dd / 2 * nh, Dd, Dd * nh); c.restore()
			c.globalAlpha = maxf(0.0, minf(fi, fa)) * 0.35; c.save(); c.translate(x, y - hh * 0.55); c.scale(1, 0.75); c.rotate(-t * 0.5 + sd); c.drawImage(im, -Dd * 0.4, -Dd * 0.4, Dd * 0.8, Dd * 0.8); c.restore()
			c.globalAlpha = maxf(0.0, minf(fi, fa)); c.fillStyle = "#e4c8ff"; c.font = "900 " + _px(12 * U) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 3; c.strokeStyle = "#1a0a2a"; var qx = x + sin(t * 6) * hh * 0.3; c.strokeText("？", qx, y - hh * 1.25); c.fillText("？", qx, y - hh * 1.25)
			c.restore(); continue
		if ek == "slow" and J.t(fx_vx("vfx_water_hands")):
			var im = fx_vx("vfx_water_hands"); var fi = _sm(minf(1.0, k / 0.2)); var H2 = hh * 0.8 * (0.85 + 0.15 * fi)
			fx_vxDraw(c, im, x, y + H2 * 0.32, H2, {"alpha": minf(fi, fa) * 0.95, "sy": 0.9 + sin(t * 5 + sd) * 0.05, "sx": 1 + sin(t * 3 + sd) * 0.03})
			c.restore(); continue
		if ek == "aura" and J.t(fx_vx("vfx_frost")):
			var im = fx_vx("vfx_frost"); var ex = _sm(minf(1.0, k / 0.35)); var H2 = hh * (0.45 + 0.55 * ex)
			fx_vxDraw(c, im, x, y - hh * 0.5, H2, {"ay": 0.5, "alpha": (k / 0.12 if k < 0.12 else 1.0) * (1 - _sm(maxf(0.0, (k - 0.45) / 0.55))) * 0.78, "rot": (fmod(sd, 1.0) - 0.5) * 0.4 + k * 0.5})
			c.restore(); continue
		if ek == "scare" and J.t(fx_vx("vfx_ghost_rise")):
			var side = 1.0 if fmod(sd, 2.0) < 1 else -1.0; var gx = x + side * hh * 0.5
			if k > 0.3:
				var k2 = (k - 0.3) / 0.7; var r = hh * (0.3 + k2 * 1.4); c.strokeStyle = "rgba(255,150,46," + _a(1 - k2) + ")"; c.lineWidth = 4 * (1 - k2) + 1; c.beginPath(); c.ellipse(x, y - hh * 0.4, r, r * 0.6, 0, 0, 7); c.stroke()
			fx_shadeArt(c, gx, y + hh * 0.04, hh * 1.05, {"t": t, "alpha": 1.0, "flip": side < 0}, minf(1.0, k * 1.05))
			if k > 0.3:
				var k2 = (k - 0.3) / 0.7; var sc = k2 / 0.15 * 1.4 if k2 < 0.15 else 1.4 - minf(0.4, (k2 - 0.15) * 2)
				c.translate(x - side * hh * 0.1, y - hh * 1.45 - k2 * hh * 0.3); c.rotate(-0.12); c.scale(sc, sc); c.font = "900 " + _px(20 * U) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 5; c.strokeStyle = "#2a0e00"; c.strokeText(T("嘩！", "哇！"), 0, 0); c.fillStyle = "#ffb040"; c.fillText(T("嘩！", "哇！"), 0, 0)
			c.restore(); continue
		if ek == "trap":
			var rise = minf(1.0, k * 4); c.fillStyle = "rgba(70,10,10,0.55)"; c.beginPath(); c.ellipse(x, y, hh * 0.42, hh * 0.12, 0, 0, 7); c.fill(); c.strokeStyle = "rgba(255,80,60,0.8)"; c.lineWidth = 1.5
			for j in 5:
				var a = j * 1.26 + sd; c.beginPath(); c.moveTo(x, y); c.lineTo(x + cos(a) * hh * 0.42, y + sin(a) * hh * 0.12); c.stroke()
			for sdd in [-1.0, 1.0]:
				var hx = x + sdd * hh * 0.16; var top = y - hh * 0.32 * rise; var grip = sin(J.num(e.t) * 14) * 0.1; c.strokeStyle = "rgba(150,170,140,0.95)"; c.lineCap = "round"; c.lineWidth = hh * 0.07; c.beginPath(); c.moveTo(hx, y + hh * 0.02); c.lineTo(hx - sdd * hh * 0.05, top); c.stroke(); c.lineWidth = hh * 0.025
				for f in range(-1, 2):
					c.beginPath(); c.moveTo(hx - sdd * hh * 0.05, top); c.lineTo(hx - sdd * hh * (0.05 + 0.08) + f * hh * 0.04, top - hh * (0.07 - grip * 0.3)); c.stroke()
		elif ek == "puzzle":
			for j in 4:
				var a = t * 4 + j * 1.57 + sd; var gx = x + cos(a) * hh * 0.45; var gy = y - hh * 0.35 + sin(a) * hh * 0.16; var g = c.createRadialGradient(gx, gy, 1, gx, gy, hh * 0.28); g.addColorStop(0, "rgba(170,100,255,0.45)"); g.addColorStop(1, "rgba(170,100,255,0)"); c.fillStyle = g; c.beginPath(); c.arc(gx, gy, hh * 0.28, 0, 7); c.fill()
			c.strokeStyle = "rgba(200,150,255,0.8)"; c.lineWidth = 2; c.beginPath(); c.ellipse(x, y - hh * 0.05, hh * 0.5, hh * 0.15, 0, t * 5, t * 5 + 4.2); c.stroke(); c.fillStyle = "#e4c8ff"; c.font = "900 " + _px(12 * U) + " sans-serif"; c.textAlign = "center"; c.fillText("？", x + sin(t * 6) * hh * 0.3, y - hh * 1.25)
		elif ek == "slow":
			for j in 3:
				var ph = fmod(k + j / 3.0, 1.0); c.strokeStyle = "rgba(40,200,190," + _a(0.8 * (1 - ph)) + ")"; c.lineWidth = 2; c.beginPath(); c.ellipse(x, y, hh * (0.15 + ph * 0.5), hh * (0.05 + ph * 0.16), 0, 0, 7); c.stroke()
			c.fillStyle = "rgba(5,20,25,0.5)"; c.beginPath(); c.ellipse(x, y, hh * 0.3, hh * 0.09, 0, 0, 7); c.fill()
			for j in 3:
				c.fillStyle = "rgba(30,60,60,0.8)"; c.beginPath(); c.arc(x + (j - 1) * hh * 0.12, y - absf(sin(t * 5 + j)) * hh * 0.12, hh * 0.03, 0, 7); c.fill()
		elif ek == "scare":
			var r = hh * (0.3 + k * 1.6); c.strokeStyle = "rgba(255,150,46," + _a(1 - k) + ")"; c.lineWidth = 5 * (1 - k) + 1; c.beginPath(); c.ellipse(x, y - hh * 0.4, r, r * 0.6, 0, 0, 7); c.stroke(); c.strokeStyle = "rgba(255,240,200," + _a(0.7 * (1 - k)) + ")"; c.lineWidth = 1.5; c.beginPath(); c.ellipse(x, y - hh * 0.4, r * 0.8, r * 0.48, 0, 0, 7); c.stroke()
			for j in 8:
				var a = j * 0.785 + sd; var r1 = r * 0.7; var r2 = r * 1.05; c.beginPath(); c.moveTo(x + cos(a) * r1, y - hh * 0.4 + sin(a) * r1 * 0.6); c.lineTo(x + cos(a) * r2, y - hh * 0.4 + sin(a) * r2 * 0.6); c.stroke()
			var sc = k / 0.15 * 1.4 if k < 0.15 else 1.4 - minf(0.4, (k - 0.15) * 2); c.translate(x + hh * 0.1, y - hh * 1.5 - k * hh * 0.3); c.rotate(-0.12); c.scale(sc, sc); c.font = "900 " + _px(20 * U) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 5; c.strokeStyle = "#2a0e00"; c.strokeText(T("嘩！", "哇！"), 0, 0); c.fillStyle = "#ffb040"; c.fillText(T("嘩！", "哇！"), 0, 0)
		elif ek == "aura":
			var g = c.createRadialGradient(x, y - hh * 0.6, 1, x, y - hh * 0.6, hh * 0.7); g.addColorStop(0, "rgba(200,235,255," + _a(0.4 * (1 - k)) + ")"); g.addColorStop(1, "rgba(200,235,255,0)"); c.fillStyle = g; c.beginPath(); c.arc(x, y - hh * 0.6, hh * 0.7, 0, 7); c.fill()
			c.strokeStyle = "rgba(225,245,255,0.95)"; c.lineWidth = 1.2
			for j in 6:
				var fx0 = x + sin(sd + j * 2.1) * hh * 0.45; var fy = y - hh * (1.1 - k * 0.9) + j * hh * 0.06; var r = hh * 0.05
				for m in 3:
					var a = m * 1.047 + t; c.beginPath(); c.moveTo(fx0 - cos(a) * r, fy - sin(a) * r); c.lineTo(fx0 + cos(a) * r, fy + sin(a) * r); c.stroke()
		elif ek == "throw":
			for j in 9:
				var a = j * 0.7 + sd; var d = k * hh * (0.5 + (j % 3) * 0.25); c.save(); c.translate(x + cos(a) * d, y - hh * 0.3 + sin(a) * d * 0.5 - sin(k * 3.14) * hh * 0.4 + k * k * hh * 0.3); c.rotate(a + k * 8); c.fillStyle = "#f0e6d0" if j % 3 else "#3a5a9a"; c.beginPath(); c.moveTo(0, -hh * 0.05); c.lineTo(hh * 0.05, hh * 0.03); c.lineTo(-hh * 0.04, hh * 0.04); c.closePath(); c.fill(); c.restore()
		c.restore()
const TF_4O := {"drawDfx": 3}

# 4p：有名鬼繪畫（drawSpecial）＋預兆／出手特效（drawLoreFx）
static func _wpP(Tf, w) -> Array:
	var q = tf_wp(Tf, w)
	return _P(Tf, q[0], q[1])
static func tf_drawLoreFx(Tf, B, x, y, hh):
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var U = J.num(b.w) / 840.0; var t = _pnow() / 1000.0; x = J.num(x); y = J.num(y); hh = J.num(hh); var PX = J.num(D.PX)
	var bxx = J.num(b.x); var byy = J.num(b.y); var bw = J.num(b.w)
	var k = J.str(B.g.k); var LO = J.gp(J.gp(Tf, "LORE"), k); var kk = J.str(LO.same) if (J.t(LO) and J.t(J.gp(LO, "same"))) else k; var o = null
	var om = B.get("om")
	if J.seq(B.get("ph"), "omen") and J.t(om):
		var q = minf(1.0, J.num(B.pt) / 1.3); var txy = _P(Tf, om.tp[0], om.tp[1]); var tx = txy[0]; var ty = txy[1]
		if kk == "tianhua":
			for j in 5:
				var d = fmod(t * 1.3 + j * 0.2, 1.0); c.fillStyle = "rgba(160,200,230,0.85)"; c.beginPath(); c.ellipse(tx - 20 * U + j * 10 * U, byy + (ty - byy) * d, 2 * U, 4 * U, 0, 0, 7); c.fill()
			c.fillStyle = "rgba(70,100,130," + _a(0.35 * q) + ")"; c.beginPath(); c.ellipse(tx, ty, 40 * U * q, 14 * U * q, 0, 0, 7); c.fill()
		elif kk == "pontianak":
			for j in 8:
				var d = fmod(t * 0.4 + j * 0.13, 1.0); c.save(); c.translate(bxx + bw * d, ty - 60 * U + sin(t * 2 + j) * 40 * U); c.rotate(t * 2 + j); c.fillStyle = "rgba(255,248,230,0.85)"
				for p in 5:
					c.rotate(1.256); c.beginPath(); c.ellipse(0, 4 * U, 2.5 * U, 5 * U, 0, 0, 7); c.fill()
				c.fillStyle = "#f6d36b"; c.beginPath(); c.arc(0, 0, 1.6 * U, 0, 7); c.fill(); c.restore()
		elif kk == "eguiking":
			var bp = tf_bpos(Tf, B)
			for w in J.iter(J.gp(Tf, "walkers")):
				if not (tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), bp) < 0.3): continue
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; c.fillStyle = "rgba(255,230,200,0.9)"; c.font = "bold " + _px(10 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("咕嚕", "咕嚕"), wx, wy - hh * 1.2 - sin(t * 5) * 4 * U)
				c.strokeStyle = "rgba(255,200,140,0.5)"; c.lineWidth = 2; c.beginPath(); c.moveTo(wx, wy - hh * 0.6); c.quadraticCurveTo((wx + x) / 2, wy - hh * 1.5 + sin(t * 3) * 10 * U, x, y - hh * 0.8); c.stroke()
		elif kk == "laojiang":
			c.save(); c.translate(x + 20 * U, y - hh * 1.2); c.rotate(sin(t * 9) * 0.5); c.fillStyle = "#e8c840"; c.fillRect(-7 * U, -16 * U, 14 * U, 30 * U); c.strokeStyle = "#a01010"; c.lineWidth = 1.5
			for j in 4:
				c.beginPath(); c.moveTo(-4 * U, -12 * U + j * 7 * U); c.lineTo(4 * U, -9 * U + j * 7 * U); c.stroke()
			c.restore()
		elif kk == "toyol":
			for j in int(floor(q * 10)):
				var fx0 = x + (tx - x) * j / 10.0 + (5.0 if j % 2 else -5.0) * U; var fy = y + (ty - y) * j / 10.0; c.fillStyle = "rgba(40,30,20,0.7)"; c.beginPath(); c.ellipse(fx0, fy, 3 * U, 4.5 * U, 0, 0, 7); c.fill()
		elif kk == "xiaozhi":
			for j in 16:
				var a0 = t * 3 + j * 0.39; var rr = (20 + j * 3) * U; c.save(); c.translate(tx + cos(a0) * rr, ty - 20 * U + sin(a0) * rr * 0.4 - j * 2 * U); c.rotate(a0); c.fillStyle = "rgba(80,70,60,0.7)" if j % 2 else "rgba(230,210,150,0.85)"; c.fillRect(-4 * U, -3 * U, 8 * U, 6 * U); c.restore()
		elif kk == "pocong":
			if sin(t * 17) > 0.3: c.fillStyle = "rgba(250,250,245,0.8)"; c.beginPath(); c.ellipse(tx + 40 * U, ty - 26 * U, 10 * U, 28 * U, 0, 0, 7); c.fill()
		elif kk == "penanggal":
			for j in 6:
				var g = c.createRadialGradient(tx + sin(t + j) * 40 * U, ty - 20 * U, 2, tx + sin(t + j) * 40 * U, ty - 20 * U, 40 * U); g.addColorStop(0, "rgba(150,220,90," + _a(0.25 * q) + ")"); g.addColorStop(1, "rgba(150,220,90,0)"); c.fillStyle = g; c.fillRect(tx - 90 * U, ty - 70 * U, 180 * U, 100 * U)
		elif kk == "mengpo":
			c.fillStyle = "#7a4a2a"; c.beginPath(); c.ellipse(x + 18 * U, y - hh * 0.6, 9 * U, 4 * U, 0, 0, 7); c.fill()
			for j in 3:
				var rr = fmod(t * 0.7 + j * 0.33, 1.0); c.strokeStyle = "rgba(255,240,220," + _a(0.7 * (1 - rr)) + ")"; c.lineWidth = 2; c.beginPath(); c.moveTo(x + 15 * U + j * 3 * U, y - hh * 0.7 - rr * 30 * U)
				c.quadraticCurveTo(x + 22 * U + sin(t * 4 + j) * 6 * U, y - hh * 0.7 - rr * 30 * U - 8 * U, x + 15 * U, y - hh * 0.7 - rr * 30 * U - 16 * U); c.stroke()
		elif kk == "n30_yukionna":
			c.fillStyle = "rgba(220,240,255," + _a(0.4 * q) + ")"; c.beginPath(); c.ellipse(x, y, 90 * U * q, 34 * U * q, 0, 0, 7); c.fill(); c.strokeStyle = "rgba(255,255,255," + _a(0.7 * q) + ")"; c.lineWidth = 1
			for j in 12:
				var a0 = j * 0.52; c.beginPath(); c.moveTo(x, y); c.lineTo(x + cos(a0) * 90 * U * q, y + sin(a0) * 34 * U * q); c.stroke()
		elif kk == "n30_qionggui" and J.t(J.gp(om, "note")):
			var nxy = _P(Tf, om.note[0], om.note[1]); var nx = nxy[0]; var ny = nxy[1]; c.save(); c.translate(nx, ny); c.rotate(0.3); c.fillStyle = "#7fae6a"; c.fillRect(-12 * U, -5 * U, 24 * U, 10 * U); c.strokeStyle = "#2a3a10"; c.strokeRect(-12 * U, -5 * U, 24 * U, 10 * U); c.restore()
			var s = 0.5 + 0.5 * sin(t * 8); c.fillStyle = "rgba(255,255,220," + _a(s) + ")"; c.beginPath(); c.arc(nx + 8 * U, ny - 4 * U, 3 * U, 0, 7); c.fill()
		elif kk == "n30_guhangui": c.fillStyle = "rgba(255,220,120,0.9)"; c.font = "bold " + _px(11 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("叮……", "叮……"), x + 24 * U, y - hh * 1.1 - fmod(t * 30, 18.0) * U)
		elif kk == "n30_taozhai":
			c.save(); c.translate(tx, ty - 50 * U - (1 - q) * 40 * U); c.rotate(sin(t * 6) * 0.3); c.fillStyle = "#f1e4c8"; c.fillRect(-14 * U, -18 * U, 28 * U, 36 * U); c.fillStyle = "#b01010"; c.font = "900 " + _px(11 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("追債", "追債"), 0, 2 * U); c.restore()
	var sx = B.get("sx")
	if J.seq(B.get("ph"), "strike") and J.t(sx):
		var q = minf(1.0, J.num(B.pt) / 1.1); var txy = _P(Tf, sx.tp[0], sx.tp[1]); var tx = txy[0]; var ty = txy[1]; var fxy = _P(Tf, sx.from[0], sx.from[1]); var fx0 = fxy[0]; var fy = fxy[1]
		var SL = J.iter(_or(J.gp(sx, "list"), []))
		if kk == "tianhua":
			for w in SL:
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; var lf = tf_wOff(Tf, w, U)[1] if J.t(J.gp(w, "lift")) else 0.0; c.strokeStyle = "rgba(15,15,20,0.9)"; c.lineWidth = 2
				for j in 9:
					c.beginPath(); c.moveTo(wx - 16 * U + j * 4 * U, byy); c.quadraticCurveTo(wx + sin(t * 5 + j) * 14 * U, (byy + wy + lf) / 2, wx - 6 * U + j * 1.5 * U, wy + lf - hh * 0.8); c.stroke()
			var im = _spr("tianhua_hang")
			if _nw(im) > 0:
				var H2 = hh * 2.4; var W2 = H2 * J.num(J.gp(im, "naturalWidth")) / J.num(J.gp(im, "naturalHeight")); var drop = sin(minf(1.0, q * 2.5) * PI / 2)
				c.save(); c.translate(tx, byy - H2 + drop * (ty - hh * 1.9 - byy + H2 * 0.4)); c.rotate(sin(t * 6) * 0.06); c.drawImage(im, -W2 / 2, 0, W2, H2); c.restore(); o = {"gx": x, "gy": y, "alpha": 0.01}
			else: o = {"gx": tx, "gy": ty - hh * 1.6, "rot": PI, "alpha": 0.95}
		elif kk == "pontianak" and J.t(J.gp(sx, "a")):
			var axy = _P(Tf, sx.a[0], sx.a[1]); var bxy = _P(Tf, sx.b[0], sx.b[1]); var ax = axy[0]; var ay = axy[1]; var e = minf(1.0, q * 1.4); var gx = ax + (bxy[0] - ax) * e; var gy = ay + (bxy[1] - ay) * e - sin(e * PI) * 30 * U - (1 - e) * 80 * U
			c.strokeStyle = "rgba(255,240,250,0.8)"; c.lineWidth = 2
			for j in 3:
				c.beginPath(); c.moveTo(ax, ay - hh * 0.5 + j * 6 * U); c.lineTo(gx, gy - hh * 0.4 + j * 6 * U); c.stroke()
			o = {"gx": gx, "gy": gy, "rot": -0.5}
		elif kk == "eguiking":
			for w in SL:
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; var e = sin(minf(1.0, q * 1.6) * PI); var hx = x + (wx - x) * e; var hy = y - hh * 0.9 + (wy - hh * 0.5 - (y - hh * 0.9)) * e
				c.strokeStyle = "#5a2010"; c.lineWidth = 5 * U; c.beginPath(); c.moveTo(x, y - hh * 0.9); c.quadraticCurveTo((x + hx) / 2, minf(y, hy) - 40 * U, hx, hy); c.stroke(); c.strokeStyle = "#a04a30"; c.lineWidth = 2 * U; c.stroke(); c.fillStyle = "#e8c070"; c.beginPath(); c.arc(hx, hy, 5 * U, 0, 7); c.fill()
		elif kk == "laojiang":
			var e = q / 0.6 if q < 0.6 else 1 - (q - 0.6) / 0.4; o = {"gx": fx0 + (tx - fx0) * e, "gy": fy + (ty - fy) * e - absf(sin(e * PI * 3)) * 34 * U}
			for w in J.iter(J.gp(Tf, "walkers")):
				if J.num(J.gp(w, "breath")) > 0 and tf_alive(Tf, w):
					var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; c.strokeStyle = "rgba(255,255,255,0.6)"; c.lineWidth = 2; c.strokeRect(wx - 14 * U, wy - hh - 4 * U, 28 * U, hh + 8 * U); c.fillStyle = "#fff"; c.font = "bold " + _px(9 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("定格", "定格"), wx, wy - hh - 8 * U)
		elif kk == "toyol":
			var w = SL[0] if SL.size() else null
			if J.t(w): var wxy = _wpP(Tf, w); var of = tf_wOff(Tf, w, U); o = {"gx": wxy[0] + of[0] + sin(t * 6) * 30 * U, "gy": wxy[1] + of[1] + cos(t * 5) * 14 * U}
		elif kk == "xiaozhi" and J.t(J.gp(sx, "c")):
			var cxy = _P(Tf, sx.c[0], sx.c[1])
			for j in 6:
				var a0 = j * 1.047; var px = cxy[0] + cos(a0) * 46 * U; var py = cxy[1] + sin(a0) * 20 * U; var up = minf(1.0, q * 2 - j * 0.1)
				if up <= 0: continue
				c.save(); c.translate(px, py); c.scale(1, up); _ghostDraw(c, "xiaozhi", 0.0, 0.0, 0.45 * U, {"t": t + j, "pose": "idle", "alpha": 0.9, "flip": cos(a0) > 0}); c.restore()
		elif kk == "pocong":
			var ys = _P(Tf, 0, sx.y0)[1]; var e = q; o = {"gx": fx0 + (tx + 90 * U - fx0) * e, "gy": ys - absf(sin(e * PI * 4)) * 20 * U, "rot": e * 6.28}; c.fillStyle = "rgba(250,250,245,0.18)"; c.fillRect(minf(fx0, o.gx), ys - 30 * U, absf(o.gx - fx0), 36 * U)
		elif kk == "penanggal" and J.t(J.gp(sx, "c")):
			var cxy = _P(Tf, sx.c[0], sx.c[1]); var cx = cxy[0]; var cy = cxy[1]; var a0 = q * 6.283 * 1.2; var R1 = 120 * PX * bw
			c.strokeStyle = "rgba(160,255,120,0.75)"; c.lineWidth = 3; J.sp(c, "shadowColor", "#8f6"); J.sp(c, "shadowBlur", 12); c.beginPath()
			for j in 31:
				var aa = a0 * j / 30.0
				if j: c.lineTo(cx + cos(aa) * R1, cy - 30 * U + sin(aa) * R1 / 1.5)
				else: c.moveTo(cx + R1, cy - 30 * U)
			c.stroke(); J.sp(c, "shadowBlur", 0); o = {"gx": cx + cos(a0) * R1, "gy": cy - 30 * U + sin(a0) * R1 / 1.5 + hh * 0.5, "rot": a0}
		elif kk == "mengpo":
			for w in SL:
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; c.fillStyle = "#7a4a2a"; c.beginPath(); c.ellipse(wx + 10 * U, wy - hh * 0.55, 8 * U, 3.5 * U, 0, 0, 7); c.fill(); c.fillStyle = "rgba(255,220,150,0.9)"; c.font = "bold " + _px(10 * U) + " serif"; c.textAlign = "center"; c.fillText("？", wx + sin(t * 6) * 8 * U, wy - hh * 1.3)
		elif kk == "n30_yukionna" and J.gp(sx, "dir") != null:
			var d = J.num(sx.dir); var R1 = 210 * PX * bw * minf(1.0, q * 2); c.fillStyle = "rgba(200,235,255,0.35)"; c.beginPath(); c.moveTo(x, y - hh * 0.5); c.arc(x, y - hh * 0.5, R1, d - 0.6, d + 0.6); c.closePath(); c.fill()
			for j in 14:
				var a0 = d - 0.6 + j * 0.09; var rr = R1 * fmod(t * 2 + j * 0.13, 1.0); c.fillStyle = "rgba(255,255,255,0.8)"; c.beginPath(); c.arc(x + cos(a0) * rr, y - hh * 0.5 + sin(a0) * rr, 2 * U, 0, 7); c.fill()
		elif kk == "n30_qionggui":
			for w in SL:
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; var e = minf(1.0, q * 2); c.strokeStyle = "rgba(40,30,30,0.9)"; c.lineWidth = 4 * U; c.beginPath(); c.moveTo(wx + 30 * U, wy + 4 * U); c.lineTo(wx + 30 * U - 22 * U * e, wy - hh * 0.3); c.stroke()
				c.save(); c.translate(wx + 6 * U, wy - 2 * U); c.rotate(0.2); c.fillStyle = "#d8b450" if q > 0.5 else "#7fae6a"; c.fillRect(-12 * U, -5 * U, 24 * U, 10 * U); c.fillStyle = "#b02020"
				if q > 0.5: c.fillRect(-3 * U, -3 * U, 6 * U, 6 * U)
				c.restore()
		elif kk == "n30_guhangui":
			var NA = [["一蚊", "兩蚊", "三蚊", "四蚊"], ["一塊", "兩塊", "三塊", "四塊"]]
			for w in SL:
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; var e = minf(1.0, q * 1.5); c.fillStyle = "#5a3a20"; c.fillRect(wx + (x - wx) * e - 8 * U, wy - hh * 0.6 + (y - hh * 0.6 - (wy - hh * 0.6)) * e - 5 * U, 16 * U, 10 * U)
				var ix = int(floor(t * 3)) % 4; c.fillStyle = "#ffe9a0"; c.font = "bold " + _px(10 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T(NA[0][ix], NA[1][ix]), wx + 18 * U, wy - hh * 1.05)
		elif kk == "n30_taozhai":
			var w = SL[0] if SL.size() else null
			if J.t(w):
				var wxy = _wpP(Tf, w); var wx = wxy[0]; var wy = wxy[1]; o = {"gx": wx + (fx0 - wx) * 0.3 + 26 * U, "gy": wy, "rot": sin(t * 10) * 0.08}
				c.fillStyle = "#ff6a6a"; c.font = "900 " + _px(14 * U) + " sans-serif"; c.textAlign = "center"; c.fillText(T("還錢！", "還錢！"), wx + 30 * U, wy - hh * 1.2)
	return o
static func tf_drawSpecial(Tf) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var t = _pnow() / 1000.0; var hh = J.num(b.h) * 0.042; var PX = J.num(D.PX); var bw = J.num(b.w); var NS = J.gp(J.gp(Tf, "lay"), "nodes")
	for B in J.iter(_or(J.gp(Tf, "bosses"), [])):
		if J.t(B.get("hid")): continue
		var F = B.get("fx"); var pos = tf_bpos(Tf, B); var xy = _P(Tf, pos[0], pos[1]); var x = xy[0]; var y = xy[1]; var A = J.gp(NS, B.a); var C = J.gp(NS, B.b)
		if not J.t(C): C = A
		var flip = (J.num(C[0]) - J.num(A[0])) < -0.001; var sc = hh * 1.35 / 60
		c.save(); c.fillStyle = "rgba(160,110,255,0.25)"; c.beginPath(); c.ellipse(x, y, hh * 0.35, hh * 0.1, 0, 0, 7); c.fill(); c.restore()
		var LN = tf_lore(Tf, B.g.k)
		if J.seq(B.get("ph"), "omen"): var rr = J.num(LN.r) * PX * bw; c.strokeStyle = "rgba(200,150,255,0.35)"; c.setLineDash([4, 6]); c.lineWidth = 2; c.beginPath(); c.ellipse(x, y, rr, rr / 1.5, 0, 0, 7); c.stroke(); c.setLineDash([])
		var pose = "move"; var pt = 0.0; var rot = 0.0; var gx = x; var gy = y; var alpha = 0.92; var LO = tf_drawLoreFx(Tf, B, x, y, hh)
		if J.t(LO):
			gx = J.num(LO.gx); gy = J.num(LO.gy); rot = J.num(LO.get("rot", 0.0))
			if J.t(LO.get("alpha")): alpha = J.num(LO.alpha)
		if J.seq(B.get("ph"), "omen"): alpha = 0.55 + 0.3 * sin(t * 6); pose = "idle"
		if J.t(F):
			var k = minf(1.0, J.num(F.t) / 0.9); var txy = _P(Tf, F.tg[0], F.tg[1]); var tx = txy[0]; var ty = txy[1]; pose = "windup" if k < 0.3 else "strike"; pt = k / 0.3 if k < 0.3 else minf(1.0, (k - 0.3) * 2); var fk = J.str(F.k)
			if fk == "eguiking" or fk == "egui" or fk == "penanggal": var e = sin(minf(1.0, k * 1.5) * PI); gx = x + (tx - x) * e * 0.8; gy = y + (ty - y) * e * 0.8
			if fk == "pontianak":
				for j in 3:
					var rr = fmod(k * 1.5 + j * 0.25, 1.0); c.strokeStyle = "rgba(255,170,220," + _a(0.8 * (1 - rr)) + ")"; c.lineWidth = 4; c.beginPath(); c.arc(x, y - hh * 0.5, rr * 220 * PX * bw, 0, 7); c.stroke()
			if fk == "tianhua":
				c.strokeStyle = "rgba(160,150,170,0.7)"; c.lineWidth = 2
				for j in 14:
					var xx = tx - 40 + j * 6; var ln = minf(1.0, k * 2) * (ty - J.num(b.y) + 10); c.beginPath(); c.moveTo(xx, b.y); c.quadraticCurveTo(xx + sin(t * 3 + j) * 10, J.num(b.y) + ln * 0.6, xx, J.num(b.y) + ln); c.stroke()
			if fk == "laojiang": gy -= absf(sin(k * PI * 4)) * 24
			if fk == "eguiking" and k > 0.3 and k < 0.7:
				c.fillStyle = "#2a0306"; c.beginPath(); c.ellipse(tx, ty - hh * 0.5, 26, 20, 0, 0, 7); c.fill(); c.fillStyle = "#efe6cf"
				for j in 5:
					c.beginPath(); c.moveTo(tx - 20 + j * 10, ty - hh * 0.5 - 18); c.lineTo(tx - 15 + j * 10, ty - hh * 0.5 - 6); c.lineTo(tx - 10 + j * 10, ty - hh * 0.5 - 18); c.fill()
			if fk == "xiaozhi":
				for j in 4:
					var a2 = j * 1.57 + t; _ghostDraw(c, "xiaozhi", tx + cos(a2) * 26, ty + sin(a2) * 10, 0.45 * (bw / 840.0), {"t": t + j, "pose": "idle", "alpha": 0.8 * (1 - k * 0.6), "flip": cos(a2) > 0})
			if fk == "toyol": gx = x + (tx - x) * sin(k * PI); gy = y + (ty - y) * sin(k * PI) - absf(sin(k * 12)) * 10; pose = "move"
		var sty = J.num(B.stay) > 0
		_ghostDraw(c, B.g.k, gx, gy, sc, {"t": t, "walk": not J.t(F) and not sty, "pose": "idle" if (sty and not J.t(F) and not J.seq(B.get("ph"), "omen")) else pose, "pt": pt, "atk": J.t(F), "alpha": alpha, "flip": flip, "rot": rot})
		var en = J.num(B.get("en", 0.0)); c.strokeStyle = "rgba(0,0,0,0.6)"; c.lineWidth = 5; c.beginPath(); c.arc(x, y + 14, 10, 0, 7); c.stroke(); c.strokeStyle = "#ffd45a" if en >= 100 else "#c084ff"; c.lineWidth = 3; c.beginPath(); c.arc(x, y + 14, 10, -1.57, -1.57 + 6.283 * en / 100); c.stroke()
		c.font = "bold " + _px(11 * bw / 840.0) + " sans-serif"; c.textAlign = "center"; c.lineWidth = 3; c.strokeStyle = "#000"
		var lab = (TT("{name}・撳放大招！", "{name}・點放大招！", {"name": J.str(B.g.name)}, true) if en >= 100 else (TT("{name}・{ult}", "{name}・{ult}", {"name": J.str(B.g.name), "ult": [T(LN.n[0], LN.n[1])]}, true) if sty else I18.S(J.str(B.g.name)))); c.strokeText(lab, x, y - hh * 1.45); c.fillStyle = "#ffe9a0" if en >= 100 else "#e6c8ff"; c.fillText(lab, x, y - hh * 1.45)
		B["screen"] = [x, y - hh * 0.5]
const TF_4P := {"drawLoreFx": 4, "drawSpecial": 0}

# 4q：數值文字 statTxt、音效 snd、鬼力 gpHave／gpWarn、鐵閘 tryGate、前景件 fgList／fgAt／fgCover／fgHold、物件圖 propImg、踩場橫幅 sqBanner、pickFor、（舊版未用）roleTick／specialTick、HUD hud
static func _fx2(v) -> String: return J.str(J.mc(J.num(v), "toFixed", [2.0]))
static func tf_statTxt(_Tf, role, sz, lv) -> Array:
	var S0 = J.gp(J.gp(D.DEV, role), sz); var L0 = J.gp(J.gp(S0, "lv"), J.num(lv) - 1)
	var s = func(v): return TT("{n}秒", "{n}秒", {"n": J.str(v)}, true)
	var r = J.str(role)
	if r == "slow": return [[T("卡到陰・行慢", "卡到陰・行慢"), J.str(J.round(J.num(L0[5]) * 100)) + "%"], [T("範圍", "範圍"), TT("{n}格", "{n}格", {"n": J.str(J.gp(J.gp(S0, "area"), J.num(lv) - 1))}, true)], [T("驚嚇值", "驚嚇值"), L0[2]]]
	if r == "puzzle": return [[T("鬼打牆強度", "鬼打牆強度"), L0[1]], [T("重新圍返", "重新圍起"), s.call(L0[4])], [T("驚嚇值", "驚嚇值"), L0[2]]]
	if r == "aura": return [[T("驚嚇值", "驚嚇值"), L0[2]], [T("驚嚇頻率", "驚嚇頻率"), s.call(L0[3])], [T("範圍", "範圍"), J.gp(S0, "eff")]]
	return [[T("驚嚇值", "驚嚇值"), L0[2]], [T("回靈速度", "回靈速度"), s.call(L0[3])], [T("範圍", "範圍"), T("全房", "全房") if r == "throw" else J.str(J.gp(S0, "check")) + "/" + J.str(J.gp(S0, "eff"))]]
static func tf_snd(_Tf, n) -> void:
	if has("Sound") and J.t(J.gp(G("Sound"), "play")): J.mc(G("Sound"), "play", [n])
static func tf_gpHave(Tf):
	var sd = J.gp(Tf, "sd"); var ids = J.iter(_or(J.gp(sd, "bosses"), [])).duplicate()
	for p in J.iter(_or(J.gp(sd, "posts"), [])):
		if J.t(p) and J.gp(p, "staff") != null: ids.append(J.gp(p, "staff"))
	var list = []
	for id in ids:
		var g = ghost(id)
		if J.t(g) and not J.t(J.gp(g, "dev")): list.append(g)
	return J.mc(G("GP"), "avg", [list]) if list.size() else J.mc(G("GP"), "top", [3.0])
static func tf_gpWarn(Tf, why, txt, nw) -> void:
	nw = J.num(nw) if J.t(nw) else _pnow()
	if not J.t(J.gp(Tf, "_gpT")): J.sp(Tf, "_gpT", {})
	var last = J.gp(Tf._gpT, why)
	if J.t(last) and nw - J.num(last) < 120000: return
	J.sp(Tf._gpT, why, nw)
	var root = _q("#st-turf")
	if not J.t(root): return
	var el = _q("#gp-warn")
	if J.t(el): J.mc(el, "remove", [])
	el = J.S_document_("createElement", ["div"]); J.sp(el, "id", "gp-warn"); J.sp(el, "className", "gp-warn")
	var GP = G("GP"); var have = tf_gpHave(Tf); var need = J.mc(GP, "turfNeed", [J.gp(J.gp(Tf, "sd"), "lv")]); var low = J.cmp(have, need, "<")
	J.sp(el, "innerHTML", "<button class=\"gp-x\" aria-label=\"close\">×</button><b>" + J.str(txt) + "</b>" + J.str(J.mc(GP, "failHTML", [have, need, "" if low else T("鬼力夠喇：試下升級設備、換位，或者派多隻鬼加持。", "鬼力夠了：試試升級設備、換位置，或多派一隻鬼加持。")])))
	J.mc(root, "appendChild", [el]); J.mc(GP, "bindBack", [el])
	J.sp(J.mc(el, "querySelector", [".gp-x"]), "onclick", func(_t = null, a = null):
		var e = J.arg(a, 0) if a is Array else a
		if J.t(e): J.mc(e, "stopPropagation", [])
		J.mc(el, "remove", []))
	J.sp(Tf, "gpLast", why)
	J.F_clearTimeout([J.gp(Tf, "_gpHide")])
	J.sp(Tf, "_gpHide", J.F_setTimeout([func(_t, _a):
		if J.t(J.gp(el, "parentNode")): J.mc(el, "remove", [])
		return null, 12000.0]))
static func tf_tryGate(Tf, x, y) -> bool:
	var b = J.gp(Tf, "box"); x = J.num(x); y = J.num(y)
	for g in J.iter(_or(J.gp(Tf, "gates"), [])):
		var gx = J.num(b.x) + J.num(g.x) * J.num(b.w); var gy = J.num(b.y) + J.num(g.y) * J.num(b.h)
		if x >= gx and x <= gx + J.num(g.w) * J.num(b.w) and y >= gy and y <= gy + J.num(g.h) * J.num(b.h):
			if not J.t(g.ok): _toast(T("惡名、建設度、冥幣三樣都要夠先開到鐵閘", "惡名、建設度、冥幣三項都要達標才能開鐵閘")); return true
			_walAdd(Tf, -J.num(J.gp(g.need, "coin"))); var sd = J.gp(Tf, "sd"); J.sp(sd, "unlocked", J.num(g.r) + 1); var def = J.gp(Tf, "def")
			J.sp(Tf, "lay", longLay(J.gp(def, "long"), J.gp(sd, "unlocked"), J.gp(def, "rn"), J.gp(def, "id"))); J.mc(Tf, "fixPosts", []); J.mc(Tf, "buildPath", []); J.sp(Tf, "_cc", {})
			_toast(T("生人入口擴闊咗！新一間房開放：每組多一個人、裝置等級上限 +2。", "生人入口擴闊了！新房間開放：每組多一個人、裝置等級上限 +2。")); save_(); return true
	return false
static func tf_fgList(Tf):
	var L2 = J.gp(Tf, "lay"); var def = J.gp(Tf, "def"); var sid = J.gp(def, "id") if J.t(def) else null
	if J.t(J.gp(L2, "_fg")) and J.seq(J.gp(L2, "_fgN"), J.gp(L2, "nv")): return L2._fg
	J.sp(L2, "_fgN", J.gp(L2, "nv")); J.sp(L2, "_fg", [])
	if not has("STN_FG") or not J.t(J.gp(G("STN_FG"), sid)): return L2._fg
	var FW = J.num(G("STN_FG_W")); var FH = J.num(G("STN_FG_H")); var nv = J.num(L2.nv); var un = J.num(L2.unlocked); var r = 0
	while r < nv and r < un + 1:
		for it in J.iter(J.cl(G("STN_FG_list"), null, [sid, float(r)])):
			L2._fg.append({"it": it, "r": float(r), "x0": r + J.num(it.x) / FW, "x1": r + (J.num(it.x) + J.num(it.w)) / FW, "y0": J.num(it.y) / FH, "y1": J.num(it.baseY) / FH, "fy": J.num(it.baseY) / FH, "hide": J.t(J.gp(it, "hide"))})
		r += 1
	return L2._fg
static func tf_fgAt(_Tf, F, fx, fy) -> bool:
	if not J.t(J.gp(F, "_a")):
		var im = J.cl(G("STN_FG_img"), null, [F.it])
		if not J.t(J.gp(im, "complete")) or _nw(im) <= 0: return false
		var cv = J.S_document_("createElement", ["canvas"]); J.sp(cv, "width", J.gp(im, "naturalWidth")); J.sp(cv, "height", J.gp(im, "naturalHeight")); var x = J.mc(cv, "getContext", ["2d"]); J.mc(x, "drawImage", [im, 0.0, 0.0])
		J.sp(F, "_a", {"d": J.gp(J.mc(x, "getImageData", [0.0, 0.0, J.gp(cv, "width"), J.gp(cv, "height")]), "data"), "w": J.num(J.gp(cv, "width")), "h": J.num(J.gp(cv, "height"))})
	var A = F._a; var it = F.it; var Aw = J.num(A.w); var Ah = J.num(A.h)
	var px = floorf(((J.num(fx) - J.num(F.r)) * J.num(G("STN_FG_W")) - J.num(it.x)) / J.num(it.w) * Aw); var py = floorf((J.num(fy) * J.num(G("STN_FG_H")) - J.num(it.y)) / J.num(it.h) * Ah)
	return px >= 0 and py >= 0 and px < Aw and py < Ah and J.num(J.gp(A.d, (py * Aw + px) * 4 + 3)) > 110
static func tf_fgCover(Tf, fx, fy):
	fx = J.num(fx); fy = J.num(fy); var PPL = J.num(D.PPL)
	for F in J.iter(J.mc(Tf, "fgList", [])):
		if fy >= J.num(F.fy) or fx < J.num(F.x0) or fx > J.num(F.x1) or fy < J.num(F.y0): continue
		var n = 0
		for dy in [0.008, 0.02, 0.032]:
			if J.t(J.mc(Tf, "fgAt", [F, fx, fy - dy * PPL])): n += 1
		if n: return F
	return null
static func tf_fgHold(Tf, s):
	var sx = J.num(s.x); var sy = J.num(s.y)
	for F in J.iter(J.mc(Tf, "fgList", [])):
		if sx >= J.num(F.x0) and sx <= J.num(F.x1) and sy >= J.num(F.y0) - 0.02 and sy <= J.num(F.y1) + 0.02: return F
	return null
const PROP_ALT := {"cart": "trolley", "motorbike": "moto", "cone": "cones", "durianbox": "durian", "pot": "plant"}
static func tf_propImg(Tf, k):
	if not J.t(J.gp(Tf, "_pi")): J.sp(Tf, "_pi", {})
	var c0 = J.gp(Tf._pi, k)
	if J.t(c0): return c0
	var SP = J.gp(G("window"), "STN_PROPS")
	if J.t(SP):
		var P = J.gp(SP, k)
		if not J.t(P) and PROP_ALT.has(J.str(k)): P = J.gp(SP, PROP_ALT[J.str(k)])
		if J.t(P) and J.t(J.gp(P, "src")):
			var im = J.new_("Image", []); J.sp(im, "src", P.src); J.sp(Tf._pi, k, im); return im
	var r = _spr("pr_" + J.str(k)) if has("SPR") else false
	J.sp(Tf._pi, k, r); return r
static func tf_sqBanner(_Tf, big, small, col) -> void:
	var el0 = _q("#st-turf")
	if not J.t(el0): return
	var el = _q("#sq-warn")
	if J.t(el): J.mc(el, "remove", [])
	el = J.S_document_("createElement", ["div"]); J.sp(el, "id", "sq-warn"); J.sp(el, "className", "cr-panel sq-warn")
	J.sp(el, "innerHTML", "<b style=\"color:" + J.str(col) + "\">" + J.str(big) + "</b><small>" + J.str(small) + "</small>"); J.mc(el0, "appendChild", [el])
	J.sp(el, "onclick", func(_t = null, _a = null): J.mc(el, "remove", []))
	_later(3200.0, func():
		if J.t(J.gp(el, "isConnected")): J.mc(J.gp(el, "classList"), "add", ["out"]); _later(300.0, func(): J.mc(el, "remove", [])))
static func tf_pickFor(Tf, i): return J.mc(Tf, "pickRole", [i])
# 舊版（原作已唔再呼叫）：保留做對照
static func tf_roleTick(Tf, i, p, g, dt) -> void:
	dt = J.num(dt); var R0 = J.gp(D.ROLE, J.gp(p, "role")); var L0 = J.gp(J.gp(D.LV, J.str(J.gp(R0, "lv"))), J.num(_or(J.gp(p, "lv"), 1.0)) - 1)
	var L = J.gp(Tf, "lay"); var Gd = J.gp(L, "grid"); var cw = J.num(J.gp(Gd, "cw")) if J.t(Gd) else ((150.0 / 1080.0) if J.t(J.gp(L, "long")) else 0.94 / 7.2); var u = cw / 150.0
	var spot = J.gp(L.posts, J.num(i)); var pos = [J.num(spot.x), J.num(spot.y)]
	var live = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if not J.t(J.gp(w, "gone")) and J.num(w.t) > 0: live.append(w)
	var d = func(w): return tf_dist(tf_wp(Tf, w), pos)
	var cds = J.gp(Tf, "cds"); var ii = int(J.num(i))
	var cdA = func(v): J.sp(cds, float(ii), J.num(J.gp(cds, float(ii))) + v)
	var cdG = func(): return J.num(J.gp(cds, float(ii)))
	if J.num(J.gp(p, "hp")) < J.num(J.gp(p, "max")): p["hp"] = minf(J.num(p.max), J.num(p.hp) + 2.5 * dt)
	var mkfx = func(type, tg, aura):
		var xy = tf_wp(Tf, tg); var o = {"t": 0.0, "v": 0.0 if randf() < 0.5 else 1.0, "type": type, "k": g.k, "tx": xy[0], "ty": xy[1]}
		if aura: o["aura"] = true
		return o
	if J.t(J.gp(R0, "puzzle")):
		if J.gp(p, "ph") == null: p["ph"] = L0[1]
		if J.num(J.gp(p, "solved")) > 0:
			p["solved"] = J.num(p.solved) - dt
			if J.num(p.solved) <= 0: p["ph"] = L0[1]
			return
		var on = []
		for w in live:
			if d.call(w) < cw * 0.75: on.append(w)
		p["idle"] = 0.0 if on.size() else J.num(J.gp(p, "idle")) + dt
		if J.num(p.idle) > 12: p["ph"] = L0[1]
		for w in on: w["block"] = 0.25; w["puz"] = true; p["ph"] = J.num(p.ph) - 10 * dt
		cdA.call(-dt)
		if on.size() and cdG.call() <= 0:
			J.sp(cds, float(ii), L0[3])
			for w in on: tf_hit(Tf, w, L0[2], g)
			p["en"] = minf(100.0, J.num(J.gp(p, "en")) + 6)
			if not J.t(J.gp(p, "fx")): p["fx"] = mkfx.call("phone", on[0], false)
		if J.num(p.ph) <= 0:
			p["solved"] = L0[4]
			for w in on: w["block"] = 0.0; w["puz"] = false
			tf_float(Tf, spot.x, J.num(spot.y) - 0.05, T("鬼打牆畀人衝破咗！", "鬼打牆被衝破了！"), "#9cf")
		return
	if J.t(J.gp(R0, "slowK")):
		var on = []
		for w in live:
			if d.call(w) < J.num(R0.eff) * u: on.append(w)
		for w in on: w["slow"] = 0.3; w["slowK"] = 1 - J.num(L0[5]); w["frost"] = 0.4
		cdA.call(-dt)
		if on.size() and cdG.call() <= 0:
			J.sp(cds, float(ii), L0[3])
			for w in on: tf_hit(Tf, w, L0[2], g)
			p["en"] = minf(100.0, J.num(J.gp(p, "en")) + 8)
			if not J.t(J.gp(p, "fx")): p["fx"] = mkfx.call("light", on[0], true)
		return
	cdA.call(-dt)
	if cdG.call() > 0: return
	var inCheck = []
	for w in live:
		if d.call(w) < J.num(R0.check) * u: inCheck.append(w)
	if not inCheck.size(): return
	if J.t(J.gp(R0, "shot")):
		var tg = pick(inCheck); J.sp(cds, float(ii), L0[3]); p["en"] = minf(100.0, J.num(J.gp(p, "en")) + 10); p["fx"] = mkfx.call("paper", tg, false)
		J.gp(Tf, "shots").append({"from": [pos[0], pos[1] - 0.05], "w": tg, "g": g, "type": null, "P": L0[2], "t": -0.3, "aoe": J.num(R0.eff) * u}); return
	var tgts = []
	for w in live:
		if d.call(w) < J.num(R0.eff) * u: tgts.append(w)
	J.sp(cds, float(ii), L0[3])
	if J.t(J.gp(R0, "aura")):
		for w in tgts: tf_hit(Tf, w, L0[2], g)
		p["auraOn"] = 0.6; p["en"] = minf(100.0, J.num(J.gp(p, "en")) + 1.2); p["flo"] = J.num(J.gp(p, "flo")) - J.num(L0[3])
		if J.num(p.flo) <= 0 and not J.t(J.gp(p, "fx")): p["flo"] = Rr(3.5, 5.5); p["fx"] = mkfx.call("cold", tgts[0], true)
		return
	tf_focusOn(Tf, pos[0], pos[1]); p["en"] = minf(100.0, J.num(J.gp(p, "en")) + 14)
	inCheck.sort_custom(func(a, b): return J.num(b.t) < J.num(a.t))
	var tg = inCheck[0]; p["fx"] = mkfx.call(J.gp(R0, "kind"), tg, false)
	if J.seq(J.gp(R0, "kind"), "face"): J.sp(Tf, "shake", 0.28); J.sp(Tf, "flash", 0.18)
	for w in tgts: tf_hit(Tf, w, L0[2], g)
static func tf_specialTick(Tf, dt) -> void:
	dt = J.num(dt); var sd = J.gp(Tf, "sd")
	if J.gp(sd, "special") == null: J.sp(Tf, "special", null); return
	var g = ghost(sd.special)
	if not J.t(g): J.sp(sd, "special", null); return
	var ln = J.num(J.gp(Tf, "len")); var SP = J.gp(Tf, "special")
	if not J.t(SP): SP = {"g": g, "t": ln * 0.25, "dir": 1.0, "cd": 3.0, "en": J.num(J.gp(sd, "spEn")), "fx": null}; J.sp(Tf, "special", SP)
	SP["g"] = g; var live = []
	for w in J.iter(J.gp(Tf, "walkers")):
		if not J.t(J.gp(w, "gone")) and J.num(w.t) > 0: live.append(w)
	var me = tf_at(Tf, J.num(SP.t)); var near = []
	for w in live: near.append([w, tf_dist(tf_wp(Tf, w), me)])
	near.sort_custom(func(a, z): return a[1] < z[1])
	if not J.t(SP.fx):
		SP["t"] = J.num(SP.t) + J.num(SP.dir) * 0.05 * dt * (0.3 if near.size() and near[0][1] < 0.25 else 1.0)
		if J.num(SP.t) > ln * 0.92: SP["dir"] = -1.0
		if J.num(SP.t) < 0.05: SP["dir"] = 1.0
	SP["cd"] = J.num(SP.cd) - dt
	if J.t(SP.fx):
		SP.fx["t"] = J.num(SP.fx.t) + dt
		if J.num(SP.fx.t) > 1.2: SP["fx"] = null
	if J.num(SP.cd) > 0 or not near.size() or near[0][1] > 0.4: return
	SP["cd"] = 5.0; var P = J.num(power(g)) * 3.2; var k = J.str(g.k)
	var tg0 = tf_wp(Tf, near[0][0]); var F = {"t": 0.0, "k": k, "at": me.duplicate(), "tg": [tg0[0], tg0[1]]}; SP["fx"] = F
	SP["en"] = minf(100.0, J.num(SP.en) + 14); J.sp(sd, "spEn", SP.en); tf_focusOn(Tf, me[0], me[1])
	var nearR = func(r: float, n: int) -> Array:
		var o = []
		for x in near:
			if x[1] < r: o.append(x[0])
		return o.slice(0, n) if n > 0 else o
	if k == "tianhua":
		for w in nearR.call(0.3, 3): w["block"] = 1.8; w["hair"] = 1.8; tf_hit(Tf, w, P * 1.1, g)
	elif k == "pontianak":
		for w in nearR.call(0.3, 0): tf_hit(Tf, w, P * 0.9, g); w["t"] = maxf(0.01, J.num(w.t) - 0.06)
	elif k == "eguiking" or k == "egui": tf_hit(Tf, near[0][0], P * 2.6, g)
	elif k == "laojiang":
		var t0 = J.num(SP.t); SP["t"] = minf(ln * 0.92, J.num(SP.t) + 0.3); F["from"] = tf_at(Tf, t0)
		for w in live:
			var pw = tf_wp(Tf, w); var q = 0.0
			while q <= 1.0:
				if tf_dist(pw, tf_at(Tf, t0 + 0.3 * q)) < 0.09: tf_hit(Tf, w, P * 1.4, g); break
				q += 0.1
	elif k == "toyol":
		for w in nearR.call(0.3, 0):
			if not J.t(J.gp(w, "crew")):
				_walAdd(Tf, 5.0); var xy = tf_wp(Tf, w); J.gp(Tf, "parts").append({"kind": "coin", "x": xy[0], "y": J.num(xy[1]) - 0.05, "life": 1.0, "k": 0.0})
			tf_hit(Tf, w, P * 0.4, g)
	elif k == "xiaozhi":
		for w in nearR.call(0.3, 4): w["block"] = 2.0; w["papers"] = 2.0; tf_hit(Tf, w, P * 0.6, g)
	else: tf_hit(Tf, near[0][0], P * 1.5, g)
static func tf_hud(Tf) -> void:
	var sd = J.gp(Tf, "sd"); var def = J.gp(Tf, "def"); var HOT = D.HOT; var need = J.num(HOT.up) * (J.num(HOT.overMul) if J.num(sd.lv) >= J.num(def.cap) else 1.0); var s0 = st()
	var lv = _q("#stt-lv"); var coin = _q("#stt-coin"); var bar = _q("#stt-hotbar"); var info = _q("#stt-info")
	if not J.t(lv): return
	var bd = tf_build(Tf); J.sp(Tf, "bd", bd)
	var oc0 = occOf(sd); var dr0 = devRate(sd); var OL = J.num(D.OCC_LINE)
	var ocC = "#cfc4b0" if oc0 == null else ("#7dffb0" if J.num(oc0) >= OL else "#ff8a7a"); var ocS = "--" if oc0 == null else J.str(J.round(J.num(oc0) * 100)) + "%"
	J.sp(lv, "innerHTML", T("主題建設度", "主題建設度") + " <b>" + J.str(bd) + "%</b>" + I18.gap() + T("路人膽量", "路人膽量") + " <b>Lv" + J.str(sd.lv) + "</b><br>" + T("單位收益", "單位收益") + " <b>" + J.str(tf_unit(Tf)) + "</b>" + I18.gap() + T("佔領度", "佔領度") + " <b style=\"color:" + ocC + "\">" + ocS + "</b>" + (("<br><span style=\"color:#ffd45a\">" + TT("村莊發展 +{n}/分", "村莊發展 +{n}/分", {"n": J.str(dr0)}, true) + "</span>") if J.num(dr0) > 0 else ""))
	var q = J.gp(Tf, "q"); var qe = _q("#stt-q"); var en = _q("#stt-enter"); var qst = J.str(q.st)
	if J.t(qe):
		var ct = J.str(ceilf(J.num(q.t))); var mn = J.str(q.made) + "/" + J.str(q.n)
		J.sp(qe, "textContent", TT("下一組 {t} 秒", "下一組 {t} 秒", {"t": ct}) if qst == "gap" else (TT("將至 {n}", "將至 {n}", {"n": mn}) if qst == "form" else TT("{n} 人・{t} 秒自動入", "{n} 人・{t} 秒自動進", {"n": J.str(q.n), "t": ct})))
	if J.t(en):
		J.mc(J.gp(en, "classList"), "toggle", ["autoon", qst == "ready"]); J.mc(J.gp(en, "style"), "setProperty", ["--qk", J.mc(1 - J.num(q.t) / 90.0, "toFixed", [3.0]) if qst == "ready" else 0.0])
	var spb = _q("#stt-sp")
	if J.t(spb):
		var on = []
		for id in J.iter(_or(J.gp(sd, "bosses"), [])):
			var g = ghost(id)
			if J.t(g): on.append(J.str(g.name))
		var nms = I18.join(on)
		J.sp(spb, "innerHTML", TT("有名鬼<br><b>本圖已上場：{list}</b>", "有名鬼<br><b>本圖已上場：{list}</b>", {"list": [nms]}) if on.size() else T("有名鬼<br><b>派佢上場</b>", "有名鬼<br><b>派牠上場</b>"))
	var bx = _q("#stt-box")
	if J.t(bx):
		var n = 1.0 if J.gp(s0, "box") == null else J.num(s0.box)
		if n >= 1: J.sp(bx, "innerHTML", T("驚嚇盒<br><b>1/1</b>", "驚嚇盒<br><b>1/1</b>"))
		else:
			var m = J.str(ceilf((20 * 60000 - (now_ms() - J.num(J.gp(s0, "boxAt")))) / 60000.0)); J.sp(bx, "innerHTML", TT("驚嚇盒<br><b>{n}分</b>", "驚嚇盒<br><b>{n}分</b>", {"n": m}))
		J.sp(bx, "disabled", n < 1)
	J.sp(coin, "textContent", T("本關冥幣", "本關冥幣") + " " + J.str(floorf(J.num(J.gp(sd, "wal")))))
	var oc = occOf(sd); var dr = devRate(sd); var ocT
	if oc == null:
		var cnt = J.str(J.len(_or(J.gp(sd, "occH"), []))) + "/" + J.str(D.OCC_MIN); ocT = TT("佔領度 計緊（{n}）", "佔領度 統計中（{n}）", {"n": cnt})
	else:
		var drs = J.str(dr)
		ocT = T("佔領度", "佔領度") + " <b style=\"color:" + ("#7dffb0" if J.num(oc) >= OL else "#ff8a7a") + "\">" + J.str(J.round(J.num(oc) * 100)) + "%</b>" + (TT("・村莊發展 +{n}/分", "・村莊發展 +{n}/分", {"n": drs}) if J.num(dr) > 0 else (T("・起咗設備先有發展收入", "・建了設備才有發展收入") if J.num(oc) >= OL else T("・過 50% 村莊先有發展收入", "・超過 50% 村莊才有發展收入")))
	var hot = J.num(sd.hot); var k = hot / need if hot >= 0 else hot / -J.num(HOT.down); var bs = J.gp(bar, "style")
	J.sp(bs, "width", J.str(absf(k) * 50) + "%"); J.sp(bs, "left", "50%" if k >= 0 else J.str(50 + k * 50) + "%"); J.sp(bar, "className", "up" if k >= 0 else "down")
	var hv = tf_gpHave(Tf); var nd = J.mc(G("GP"), "turfNeed", [sd.lv])
	J.sp(info, "innerHTML", "<span>" + ocT + "</span><span>" + T("傳說名氣", "傳說名氣") + " " + J.str(J.round(hot)) + "/" + J.str(need) + "</span><span>" + T("惡名", "惡名") + " " + J.str(sd.scared) + "</span><span>" + T("漏人", "漏人") + " " + J.str(sd.leaked) + "</span><span>" + T("膽量補正", "膽量補正") + " ×" + _fx2(tf_mod(Tf)) + "</span>" + "<span class=\"gp-hud " + ("gp-low" if J.cmp(hv, nd, "<") else "gp-ok") + "\">" + T("鬼力", "鬼力") + " <b>" + J.str(hv) + "</b>／" + T("建議", "建議") + " " + J.str(nd) + "</span>")
	tf_gpCheck(Tf, oc)
const TF_4Q := {"statTxt": 3, "snd": 1, "gpHave": 0, "gpWarn": 3, "tryGate": 2, "fgList": 0, "fgAt": 3, "fgCover": 2, "fgHold": 1, "propImg": 1, "sqBanner": 3, "pickFor": 1, "roleTick": 4, "specialTick": 1, "hud": 0}
# 4r：開／關地盤 open／close、resize、每幀 frame、輸入 bindInput／tap、網紅組帖文 sqShot／sqPost（含 Godot 原生外殼補丁：_nat、_fno、_sqShotCv）
static func _raf(f: Callable): return J.F_requestAnimationFrame([func(_t, aa): f.call(J.arg(aa, 0)); return null])
static func tf_open(Tf, id, _room = null) -> void:
	var def = null
	for d in D.SITES:
		if J.seq(d.id, id): def = d; break
	if def == null: return
	J.sp(Tf, "room", 0.0); J.sp(Tf, "def", def); var sd = site(id); J.sp(Tf, "sd", sd)
	if J.gp(sd, "wal") == null:
		sd["wal"] = 600.0; _later(400.0, func(): _toast(T("本關開張資金：冥幣 +600（只可以喺呢個地盤用，唔帶得走）。嚇走路人會賺返本關冥幣，留住慢慢起設備、升級。佔領度過 50%，村莊就會有發展收入！", "本關開張資金：冥幣 +600（只能在這個地盤用，帶不走）。嚇跑路人會賺回本關冥幣，存起來慢慢建設、升級。佔領度超過 50%，村莊就會有發展收入！")))
	if not J.seq(J.gp(sd, "pv"), 6.0): sd["pv"] = 6.0; sd["posts"] = []; sd["unlocked"] = 2.0
	sd["unlocked"] = maxf(2.0, J.num(_or(J.gp(sd, "unlocked"), 2.0)))
	if J.gp(sd, "modCur") == null: sd["modCur"] = 0.9
	sd["bosses"] = _or(J.gp(sd, "bosses"), [])
	if J.gp(sd, "special") != null:
		if not J.t(J.mc(sd.bosses, "includes", [sd.special])): sd.bosses.append(sd.special)
		sd["special"] = null
	J.sp(Tf, "lay", longLay(J.gp(def, "long"), sd.unlocked, J.gp(def, "rn"), def.id)); J.mc(Tf, "fixPosts", [])
	if J.typeof_(G("STN_FG_preload")) == "function": J.cl(G("STN_FG_preload"), null, [def.id])
	var blt = []
	for p in J.iter(sd.posts):
		if J.t(p) and J.t(J.gp(p, "role")): blt.append(p)
	var mx = 0.0; var sm = 0.0
	for p in blt: var l = J.num(_or(J.gp(p, "lv"), 1.0)); mx = maxf(mx, l); sm += l
	J.sp(Tf, "modMax", sm / mx if blt.size() else 1.0)
	J.sp(Tf, "bosses", []); J.sp(Tf, "walkers", [])
	if has("StnFoes"): J.mc(G("StnFoes"), "reset", [])
	for k in ["dfx", "fx", "shots", "parts"]: J.sp(Tf, k, [])
	J.sp(Tf, "sqPlan", null); J.sp(Tf, "waveNo", 0.0); J.sp(Tf, "sqCD", 1.0); J.sp(Tf, "slowmo", 0.0); J.sp(Tf, "blown", null); J.sp(Tf, "shake", 0.0); J.sp(Tf, "flash", 0.0); J.sp(Tf, "rateAcc", 0.0); J.sp(Tf, "rateT", 0.0); J.sp(Tf, "moveFrom", null)
	J.sp(Tf, "q", {"st": "gap", "t": 3.0, "n": 0.0, "made": 0.0, "list": []}); J.sp(Tf, "eliteT", Rr(75, 125)); J.sp(Tf, "eliteNext", null)
	var el = _q("#st-turf")
	if not J.t(el): el = J.S_document_("createElement", ["section"]); J.sp(el, "id", "st-turf"); J.mc(J.gp(G("document"), "body"), "appendChild", [el])
	J.sp(el, "innerHTML", "<canvas id=\"stt-cv\"></canvas><div class=\"stt-top\"><button id=\"stt-back\">◀ " + T("返街", "回街上") + "</button><div class=\"stt-name\"><b>" + T(def.n, def.zh) + "</b><small id=\"stt-lv\"></small></div><span id=\"stt-coin\"></span></div>"
		+ "<button class=\"stt-enter\" id=\"stt-enter\"><b>▲</b>" + T("進入", "進入") + "<small id=\"stt-q\"></small></button><button class=\"stt-next\" id=\"stt-next\" style=\"display:none\"></button><button class=\"stt-sp\" id=\"stt-sp\"></button><button class=\"stt-box\" id=\"stt-box\"></button><div class=\"stt-zoom\"><button id=\"stt-zin\" title=\"放大／縮細\">🔍</button></div><button class=\"stt-build\" id=\"stt-build\">" + T("建造", "建造") + "</button><div class=\"stt-hot\"><i id=\"stt-hotbar\"></i><em></em></div><div class=\"stt-info\" id=\"stt-info\"></div>")
	J.mc(J.gp(el, "classList"), "add", ["on"]); J.mc(J.gp(J.gp(G("document"), "body"), "classList"), "add", ["st-on"]); J.sp(Tf, "on", true)
	var cv = _q("#stt-cv"); J.sp(Tf, "cv", cv); J.sp(Tf, "c", J.mc(cv, "getContext", ["2d"]))
	J.sp(_q("#stt-back"), "onclick", func(_t = null, _a = null): J.mc(Tf, "close", []))
	J.sp(_q("#stt-enter"), "onclick", func(_t = null, _a = null): J.mc(Tf, "enter", [true]))
	J.sp(_q("#stt-sp"), "onclick", func(_t = null, _a = null): J.mc(Tf, "specialPick", []))
	J.sp(_q("#stt-box"), "onclick", func(_t = null, _a = null): J.mc(Tf, "useBox", []))
	J.sp(Tf, "cam", null); J.mc(Tf, "camStep", []); var C = Tf.cam; C["z"] = 1.0; C["x"] = 0.5; C["tx"] = 0.5; C["y"] = 1.5; C["ty"] = 1.5; J.mc(Tf, "bindInput", [])
	J.sp(Tf, "buildMode", false); J.sp(Tf, "_nat", has("__nat_turf") and J.t(J.cl(G("__nat_turf"), null, [Tf])))
	J.mc(Tf, "resize", []); J.mc(Tf, "buildPath", []); J.sp(Tf, "intro", {"t": 0.0}); J.sp(Tf, "last", _pnow())
	J.sp(Tf, "raf", _raf(func(t): J.mc(Tf, "frame", [t])))
	if has("Sound") and J.t(J.gp(G("Sound"), "play")): J.mc(G("Sound"), "play", ["click"])
static func tf_close(Tf) -> void:
	J.sp(Tf, "on", false); J.F_cancelAnimationFrame([J.gp(Tf, "raf")])
	if J.t(J.gp(Tf, "_nat")) and has("__nat_turfEnd"): J.cl(G("__nat_turfEnd"), null, [Tf])
	J.sp(Tf, "_nat", false)
	var el = _q("#st-turf")
	if J.t(el): J.mc(J.gp(el, "classList"), "remove", ["on"]); J.sp(el, "innerHTML", "")
	var p = _q("#stt-pick")
	if J.t(p): J.mc(p, "remove", [])
	save_(); openStreet()
static func tf_resize(Tf) -> void:
	var dpr = minf(2.0, J.num(_or(J.gp(G("window"), "devicePixelRatio"), 1.0))); var Wd = _iw(); var Hd = _ih()
	if not J.t(J.gp(Tf, "_nat")):
		var cv = J.gp(Tf, "cv"); J.sp(cv, "width", Wd * dpr); J.sp(cv, "height", Hd * dpr); J.sp(J.gp(cv, "style"), "width", J.str(Wd) + "px"); J.sp(J.gp(cv, "style"), "height", J.str(Hd) + "px"); J.mc(J.gp(Tf, "c"), "setTransform", [dpr, 0.0, 0.0, dpr, 0.0, 0.0])
	var h = Hd * 1.8; var w = h / 1.5; J.sp(Tf, "box", {"x": (Wd - w) / 2, "y": (Hd - h) / 2, "w": w, "h": h})
	J.sp(Tf, "scr", {"x": 0.0, "y": 0.0, "w": Wd, "h": Hd})
	var hb = J.S_document_("querySelector", [".stt-hot"]); var inf = _q("#stt-info"); var en = _q("#stt-enter")
	if J.t(hb): J.sp(J.gp(hb, "style"), "top", J.str(Hd - 10) + "px"); J.sp(J.gp(hb, "style"), "bottom", "auto")
	if J.t(inf): J.sp(J.gp(inf, "style"), "top", J.str(Hd - 40) + "px"); J.sp(J.gp(inf, "style"), "bottom", "auto")
	if J.t(en): J.sp(J.gp(en, "style"), "top", J.str(Hd - 196) + "px"); J.sp(J.gp(en, "style"), "bottom", "auto")
static func tf_frame(Tf, t) -> void:
	if not J.t(J.gp(Tf, "on")): return
	J.sp(Tf, "raf", _raf(func(x): J.mc(Tf, "frame", [x])))
	t = J.num(t); var dt = minf(0.1, (t - J.num(J.gp(Tf, "last"))) / 1000.0)
	if dt < 1.0 / 31: return
	J.sp(Tf, "last", t)
	var U2 = J.gp(Tf, "ult")
	if J.t(U2):
		U2["t"] = J.num(U2.t) + dt
		if J.num(U2.t) >= J.num(_or(J.gp(U2, "at"), 0.9)) and not J.t(J.gp(U2, "done")): U2["done"] = true; J.mc(Tf, "ultApply", [U2])
		if J.num(U2.t) > J.num(_or(J.gp(U2, "dur"), 2.6)): J.sp(Tf, "ult", null)
	var my = J.gp(Tf, "my"); J.sp(Tf, "my", minf(100.0, (100.0 if my == null else J.num(my)) + 5 * dt))
	var tdt = dt
	if J.t(U2) and J.num(U2.t) < 0.9: tdt = dt * 0.2
	elif J.num(J.gp(Tf, "slowmo")) > 0: J.sp(Tf, "slowmo", J.num(Tf.slowmo) - dt); tdt = dt * 0.25
	J.mc(Tf, "tick", [tdt])
	if J.t(J.gp(Tf, "_nat")):
		J.sp(Tf, "_fno", J.num(J.gp(Tf, "_fno")) + 1)
		if fmod(J.num(Tf._fno), 6.0) == 0: J.mc(Tf, "hud", [])
		return
	J.mc(Tf, "draw", [])
	if J.t(J.gp(Tf, "ult")): J.mc(Tf, "drawUlt", [])
	J.mc(Tf, "drawMy", []); J.mc(Tf, "hud", [])
static func _ev(a): return J.arg(a, 0) if a is Array else a
static func tf_bindInput(Tf) -> void:
	var cv = J.gp(Tf, "cv"); var S = {"pts": {}, "moved": false, "start": null, "pinch0": 0.0, "z0": 1.0}
	var vals = func() -> Array: return S.pts.values()
	J.sp(cv, "onpointerdown", func(_t = null, a = null):
		var e = _ev(a)
		if J.t(J.gp(cv, "setPointerCapture")): J.mc(cv, "setPointerCapture", [J.gp(e, "pointerId")])
		S.pts[J.gp(e, "pointerId")] = [J.num(e.clientX), J.num(e.clientY)]; S.moved = false; var C = J.gp(Tf, "cam"); S.start = [J.num(e.clientX), J.num(e.clientY), J.num(C.x), J.num(C.y)]
		if S.pts.size() == 2:
			var v = vals.call(); S.pinch0 = _hyp(v[0][0] - v[1][0], v[0][1] - v[1][1]); S.z0 = J.num(C.z))
	J.sp(cv, "onpointermove", func(_t = null, a = null):
		var e = _ev(a)
		if not S.pts.has(J.gp(e, "pointerId")): return
		S.pts[J.gp(e, "pointerId")] = [J.num(e.clientX), J.num(e.clientY)]; var C = J.gp(Tf, "cam")
		if S.pts.size() == 2:
			var v = vals.call(); var d = _hyp(v[0][0] - v[1][0], v[0][1] - v[1][1]); C["z"] = S.z0 * d / maxf(1.0, S.pinch0); S.moved = true; C["user"] = _pnow(); J.mc(Tf, "camClamp", []); return
		var dx = J.num(e.clientX) - S.start[0]; var dy = J.num(e.clientY) - S.start[1]
		if _hyp(dx, dy) > 8: S.moved = true
		if S.moved:
			var b = J.gp(Tf, "box"); var nx = S.start[2] - dx / (J.num(b.w) * J.num(C.z)); var ny = S.start[3] - dy / (J.num(b.h) * J.num(C.z))
			C["x"] = nx; C["tx"] = nx; C["y"] = ny; C["ty"] = ny; C["user"] = _pnow(); J.mc(Tf, "camClamp", []))
	var up = func(_t = null, a = null):
		var e = _ev(a); var was = S.pts.has(J.gp(e, "pointerId")); S.pts.erase(J.gp(e, "pointerId"))
		if was and not S.moved and S.pts.size() == 0: J.mc(Tf, "tap", [e])
	J.sp(cv, "onpointerup", up); J.sp(cv, "onpointercancel", func(_t = null, a = null): S.pts.erase(J.gp(_ev(a), "pointerId")))
	var zi = _q("#stt-zin")
	if J.t(zi):
		J.sp(zi, "onclick", func(_t = null, _a = null):
			J.sp(Tf, "intro", null); var C = J.gp(Tf, "cam"); var zf = J.num(J.mc(Tf, "zFit", []))
			C["z"] = zf if J.num(C.z) > zf + 0.02 else 1.0; C["user"] = _pnow(); J.mc(Tf, "camClamp", [])
			J.mc(J.gp(zi, "classList"), "toggle", ["on", J.num(C.z) <= J.num(J.mc(Tf, "zFit", [])) + 0.02]))
	var bb = _q("#stt-build")
	if J.t(bb):
		J.sp(bb, "onclick", func(_t = null, _a = null):
			var on = not J.t(J.gp(Tf, "buildMode")); J.sp(Tf, "buildMode", on); J.mc(J.gp(bb, "classList"), "toggle", ["on", on]); J.sp(bb, "textContent", T("完成", "完成") if on else T("建造", "建造"))
			if on: _toast(T("建造模式：撳發光嘅格起設備（紫＝牆邊凹位，橙＝地台）", "建造模式：點發光的格建設備（紫＝牆邊凹位，橙＝地台）")))
static func tf_tap(Tf, e) -> void:
	var r = {"left": 0.0, "top": 0.0} if J.t(J.gp(Tf, "_nat")) else J.mc(J.gp(Tf, "cv"), "getBoundingClientRect", [])
	var px0 = J.num(e.clientX) - J.num(r.left); var py0 = J.num(e.clientY) - J.num(r.top); var xy = tf_toScene(Tf, px0, py0); var x = xy[0]; var y = xy[1]; var b = J.gp(Tf, "box"); var L = J.gp(Tf, "lay")
	var MB = J.gp(Tf, "miniBox")
	if J.t(MB):
		var mx = J.num(MB[0]); var my = J.num(MB[1]); var mw = J.num(MB[2]); var mh = J.num(MB[3])
		if px0 >= mx - 3 and px0 <= mx + mw + 3 and py0 >= my - 3 and py0 <= my + mh + 3:
			var C = J.gp(Tf, "cam"); J.sp(Tf, "intro", null); var cx = (px0 - mx) / mw * J.num(L.worldW); var cy = (py0 - my) / mh * J.num(L.worldH)
			C["x"] = cx; C["tx"] = cx; C["y"] = cy; C["ty"] = cy; C["user"] = _pnow(); J.mc(Tf, "camClamp", []); return
	var i = -1; var PS = J.iter(L.posts)
	for k in PS.size():
		var q = tf_rect(Tf, PS[k])
		if x >= J.num(b.x) + J.num(q[0]) * J.num(b.w) and x <= J.num(b.x) + J.num(q[2]) * J.num(b.w) and y >= J.num(b.y) + J.num(q[1]) * J.num(b.h) and y <= J.num(b.y) + J.num(q[3]) * J.num(b.h): i = k; break
	var sd = J.gp(Tf, "sd")
	if J.gp(Tf, "moveFrom") != null:
		var a = int(J.num(Tf.moveFrom)); J.sp(Tf, "moveFrom", null)
		if i < 0 or i == a: _toast(T("取消移位", "取消移位")); return
		var A = PS[a]; var B = PS[i]
		if not J.seq(J.gp(A, "h"), J.gp(B, "h")) or J.num(_or(J.gp(A, "s"), 1.0)) != J.num(_or(J.gp(B, "s"), 1.0)): _toast(T("要同類（牆／路）同大小嘅格先可以互換", "要同類（牆／路）同大小的格才能互換")); return
		var t0 = sd.posts[a]; sd.posts[a] = sd.posts[i]; sd.posts[i] = t0
		for kk in [a, i]:
			var p = sd.posts[kk]
			if J.t(p): p["win"] = null; p["anim"] = null; p["ph"] = null; p["solved"] = 0.0
		_toast(T("互換咗位置", "已互換位置")); save_(); return
	if J.t(J.mc(Tf, "tryGate", [x, y])): return
	for B in J.iter(_or(J.gp(Tf, "bosses"), [])):
		var scn = J.gp(B, "screen")
		if J.t(scn) and _hyp(J.num(scn[0]) - x, J.num(scn[1]) - y) < J.num(b.w) * 0.09:
			if J.num(B.en) >= 100 and not J.t(J.gp(Tf, "ult")):
				B["en"] = 0.0; J.sp(J.gp(sd, "bEn"), J.gp(B.g, "id"), 0.0); var g = B.g; var pos = tf_bpos(Tf, B); var nm = J.gp(J.gp(Tf, "ULT"), g.k)
				if not J.t(nm): var s2 = I18.F("{name}・怨氣爆發", {"name": J.str(g.name)}); nm = [s2, s2]
				tf_focusOn(Tf, pos[0], pos[1])
				var U = {"t": 0.0, "i": -1.0, "pos": pos, "k": g.k, "name": T(nm[0], nm[1]), "gname": g.name, "pw": power(g), "pm": J.mc(G("GP"), "grow", [g]), "done": false, "fx": []}
				var ex = J.gp(J.gp(Tf, "ULTT"), g.k)
				if J.t(ex):
					for kk in ex: U[kk] = ex[kk]
				J.sp(Tf, "ult", U); J.sp(Tf, "shake", 0.5)
			else:
				var pc = J.str(J.round(J.num(B.en))); _toast(TT("{name}：能量 {n}%（出招一次 +14）", "{name}：能量 {n}%（出招一次 +14）", {"name": J.str(B.g.name), "n": pc}))
			return
	if i >= 0 and (J.t(J.gp(Tf, "buildMode")) or (J.t(J.gp(sd.posts, float(i))) and J.t(J.gp(sd.posts[i], "role")))): J.mc(Tf, "pickRole", [float(i)]); return
	var hh = J.num(b.h) * 0.034 * J.num(D.PPL); var best = null; var bd = 1e9
	for w in J.iter(J.gp(Tf, "walkers")):
		if not tf_alive(Tf, w): continue
		var wp = tf_wp(Tf, w); var sp = tf_P(Tf, J.num(wp[0]), J.num(wp[1])); var d = _hyp(J.num(sp[0]) - x, J.num(sp[1]) - hh * 0.5 - y)
		if d < bd: bd = d; best = w
	if J.t(best) and bd < hh * 0.9:
		var s0 = st()
		if J.gp(s0, "tapE") == null: s0["tapE"] = 100.0
		if J.num(s0.tapE) < 1:
			var bp = tf_wp(Tf, best); tf_float(Tf, bp[0], bp[1], T("嚇人力用晒", "嚇人力用完了"), "#aaa"); return
		if J.num(s0.tapE) >= 100: s0["tapAt"] = now_ms()
		s0["tapE"] = J.num(s0.tapE) - 1; var sc2 = tf_toScreen(Tf, x, y); J.sp(Tf, "tapFx", {"x": sc2[0], "y": sc2[1], "t": 0.0})
		tf_hit(Tf, best, ceilf(J.num(best.max) * 0.01), {"force": true})
		if has("Sound") and J.t(J.gp(G("Sound"), "play")): J.mc(G("Sound"), "play", ["click"])
static func tf_sqShot(Tf, pos, win, sq):
	var L = J.gp(Tf, "lay"); var r = int(maxf(0.0, minf(J.num(L.nv) - 1, floorf(J.num(pos[0]))))); var P0 = J.gp(L.panels, float(r)); var ROOMG = J.gp(D.DATA4, "rooms")
	var bgk = null
	if J.t(P0):
		bgk = J.gp(P0, "bg")
		if not J.t(bgk):
			var RG = J.gp(ROOMG, J.gp(P0, "room")); bgk = J.gp(RG, "bg") if J.t(RG) else null
	var bg = _spr(bgk) if has("SPR") else null
	var o = J.S_document_("createElement", ["canvas"]); J.sp(o, "width", 240.0); J.sp(o, "height", 170.0); var x = J.mc(o, "getContext", ["2d"])
	var BW = _nw(bg) if _nw(bg) > 0 else 768.0; var BH = J.num(J.gp(bg, "naturalHeight")) if _nw(bg) > 0 else 1152.0
	var cw = 0.36 * BW; var ch = cw * 170 / 240; var cx = (J.num(pos[0]) - r) * BW; var cy = (J.num(pos[1]) - 0.025) * BH
	var x0 = maxf(0.0, minf(BW - cw, cx - cw / 2)); var y0 = maxf(0.0, minf(BH - ch, cy - ch / 2)); var k = 240 / cw
	x.fillStyle = "#120c10"; x.fillRect(0, 0, 240, 170)
	if J.t(win): x.translate(120, 85); x.rotate(-0.07); x.scale(1.08, 1.08); x.translate(-120, -85)
	if _nw(bg) > 0:
		x.filter = "blur(1.6px) brightness(0.75) contrast(1.25)" if J.t(win) else "brightness(1.15) saturate(0.9)"; x.drawImage(bg, x0, y0, cw, ch, 0, 0, 240, 170); x.filter = "none"
	var toC = func(q): return [((J.num(q[0]) - r) * BW - x0) * k, (J.num(q[1]) * BH - y0) * k]
	var hP = 0.042 * BH * 0.92 * k * J.num(D.PPL)
	if J.t(win):
		var gq = toC.call([J.num(pos[0]) + 0.04, J.num(pos[1]) - 0.01]); x.save(); x.filter = "blur(2px)"; x.globalAlpha = 0.75; J.mc(G("DevFx"), "shade", [x, gq[0], gq[1], hP * 1.6, {"t": 1.0, "alpha": 0.85, "reach": 0.6}]); x.restore()
	var j = 0
	for m in J.iter(_or(J.gp(sq, "mem"), [])):
		var im = _spr(J.gp(m, "spr")) if has("SPR") else null
		if _nw(im) <= 0: j += 1; continue
		var q = [J.num(pos[0]) - 0.02 * j, J.num(pos[1])] if J.seq(J.gp(m, "gone"), "out") else tf_wp(Tf, m)
		if absf(J.num(q[0]) - J.num(pos[0])) > 0.25: q = [J.num(pos[0]) - 0.03 * (j + 1), J.num(pos[1]) + 0.01 * j]
		var mq = toC.call(q); var ww = hP * _nw(im) / J.num(J.gp(im, "naturalHeight"))
		x.save()
		if J.t(win): x.filter = "blur(1.2px)"; x.translate(mq[0], mq[1]); x.rotate((j - 1) * 0.15); x.drawImage(im, -ww / 2, -hP, ww, hP)
		else: x.drawImage(im, mq[0] - ww / 2, mq[1] - hP, ww, hP)
		x.restore(); j += 1
	x.setTransform(1, 0, 0, 1, 0, 0)
	if J.t(win):
		var gq = toC.call([J.num(pos[0]) + 0.04, J.num(pos[1]) - 0.03]); x.strokeStyle = "#ff2a2a"; x.lineWidth = 3; x.beginPath(); x.ellipse(gq[0], gq[1] - hP * 0.4, hP * 0.75, hP * 0.95, -0.2, 0, 6.2); x.stroke()
		x.font = "900 17px sans-serif"; x.textAlign = "center"; x.lineWidth = 4; x.strokeStyle = "#000"; x.fillStyle = "#ff3b2f"; var tx = maxf(56.0, minf(184.0, J.num(gq[0])))
		x.strokeText(T("呢度有嘢！", "這裡有東西！"), tx, 158); x.fillText(T("呢度有嘢！", "這裡有東西！"), tx, 158); x.fillStyle = "rgba(255,255,255,0.14)"; x.fillRect(0, 0, 240, 170)
	else:
		x.font = "900 13px sans-serif"; x.fillStyle = "rgba(255,255,255,0.85)"; x.textAlign = "right"; x.fillText(T("打卡 ✓", "打卡 ✓"), 232, 162)
	if J.t(J.gp(Tf, "_nat")): J.sp(Tf, "_sqShotCv", o); return "nat"
	return J.str(J.mc(o, "toDataURL", ["image/jpeg", 0.82]))
static func tf_sqPost(Tf, sq, win, smooth, shot, siteN) -> void:
	var S0 = J.gp(D.SQUAD, J.str(J.gp(sq, "kind"))); var el0 = _q("#st-turf")
	if not J.t(el0): return
	var el = _q("#sq-post")
	if J.t(el): J.mc(el, "remove", [])
	win = J.t(win); smooth = J.t(smooth)
	var ac = pick(J.iter(S0.acct)); var tx = pick(J.iter(S0.win if win else S0.lose)); var txt = T(tx[0], tx[1]).replace("{s}", J.str(siteN).replace(" ", "").replace("\t", "").replace("\n", "")); var plat = T("陰聞", "陰聞") if win else T("夜遊誌", "夜遊誌")
	var likes = J.round(Rr(12000, 86000)) if win else J.round(Rr(3000, 26000)); var shares = J.round(likes * Rr(0.08, 0.2))
	el = J.S_document_("createElement", ["div"]); J.sp(el, "id", "sq-post"); J.sp(el, "className", "cr-panel sq-post " + ("win" if win else "lose"))
	var stamp = ("<em class=\"sq-stamp\">" + T("被拆穿！", "被拆穿！") + "</em>") if smooth else (("<em class=\"sq-stamp hot\">" + T("嚇爆！", "嚇爆！") + "</em>") if win else "")
	var eff = T("傳說名氣大升・路人膽細咗", "傳說名氣大升・路人變膽小") if win else (T("傳說名氣 −10・收益下降", "傳說名氣 −10・收益下降") if smooth else T("傳說名氣 −6・收益下降", "傳說名氣 −6・收益下降"))
	J.sp(el, "innerHTML", "<div class=\"sq-h\"><canvas width=\"44\" height=\"44\"></canvas><div><b>" + J.str(ac) + "</b><small>" + plat + "・" + T("啱啱", "剛剛") + "</small></div>" + stamp + "</div>\n        <p>" + txt + "</p>" + (("<img src=\"" + J.str(shot) + "\" alt=\"\">") if J.t(shot) else "") + "<div class=\"sq-f\"><span>♥ <i data-n=\"" + J.str(likes) + "\">0</i></span><span>⤴ <i data-n=\"" + J.str(shares) + "\">0</i></span><span class=\"sq-eff\">" + eff + "</span></div><small class=\"sq-x\">" + T("撳一下收起", "點一下收起") + "</small>")
	J.mc(el0, "appendChild", [el])
	var im = _spr(J.gp(S0.members[0], "spr")) if has("SPR") else null; var cv = J.mc(el, "querySelector", ["canvas"])
	if J.t(cv):
		var x = J.mc(cv, "getContext", ["2d"])
		if J.t(x):
			x.fillStyle = "#1a1014"; x.fillRect(0, 0, 44, 44)
			if _nw(im) > 0: x.drawImage(im, _nw(im) * 0.1, 0, _nw(im) * 0.8, _nw(im) * 0.8, 0, 0, 44, 44)
	var t0 = _pnow(); var nums = J.iter(J.mc(el, "querySelectorAll", ["i[data-n]"])); var upd = {}
	upd["f"] = func():
		var k = minf(1.0, (_pnow() - t0) / 1500.0); var e2 = 1 - pow(1 - k, 3)
		for n2 in nums:
			var v = J.round(J.num(J.gp(J.gp(n2, "dataset"), "n")) * e2)
			J.sp(n2, "textContent", I18.big(v, T("萬", "萬")) if v >= 10000 else J.str(v))
		if k < 1 and J.t(J.gp(el, "isConnected")): _raf(func(_x): upd.f.call())
	upd.f.call()
	var close = func(_t = null, _a = null):
		J.mc(J.gp(el, "classList"), "add", ["out"]); _later(300.0, func(): J.mc(el, "remove", []))
	J.sp(el, "onclick", close)
	_later(4200.0, func():
		if J.t(J.gp(el, "isConnected")): close.call())
const TF_4R := {"open": 2, "close": 0, "resize": 0, "frame": 1, "bindInput": 0, "tap": 1, "sqShot": 3, "sqPost": 5}

# 4s：揀設備／升級／加持選單 pickRole、有名鬼上場選單 specialPick（DOM）
static func _el_close(el, born: float) -> void:
	J.sp(el, "onclick", func(_t = null, a = null):
		if _pnow() - born < 500: return
		var e = _ev(a)
		if J.t(e) and is_same(J.gp(e, "target"), el): J.mc(el, "remove", []))
static func _pk_canvases(el) -> void:
	for cv in J.iter(J.mc(el, "querySelectorAll", ["canvas[data-pk]"])):
		var ds = J.gp(cv, "dataset"); var dv = _spr(J.gp(ds, "dv")) if (J.t(J.gp(ds, "dv")) and has("SPR")) else null
		J.sp(cv, "width", 80.0); J.sp(cv, "height", 80.0); var x = J.mc(cv, "getContext", ["2d"])
		if not J.t(x): continue
		if _nw(dv) > 0:
			var nw = _nw(dv); var nh = J.num(J.gp(dv, "naturalHeight")); var k = 76 / maxf(nw, nh); J.mc(x, "drawImage", [dv, 40 - nw * k / 2, 40 - nh * k / 2, nw * k, nh * k])
		elif has("ART"):
			var im = J.mc(G("ART"), "portrait", [J.gp(ds, "pk"), 80.0])
			if J.t(im): J.mc(x, "drawImage", [im, 0.0, 0.0, 80.0, 80.0])
static func _ghostDs(s):
	var g = ghost(J.num(s))
	return g if J.t(g) else ghost(s)
static func tf_pickRole(Tf, i) -> void:
	J.sp(Tf, "selPost", i); J.sp(Tf, "selAt", _pnow())
	var ii = int(J.num(i)); var sd = J.gp(Tf, "sd"); var p = J.gp(sd.posts, float(ii)); var spot = J.gp(J.gp(Tf, "lay").posts, float(ii)); var sz = J.num(_or(J.gp(spot, "s"), 1.0)); var cap = tf_lvCap(Tf)
	var el = _q("#stt-pick")
	if not J.t(el): el = J.S_document_("createElement", ["div"]); J.sp(el, "id", "stt-pick"); J.mc(J.gp(G("document"), "body"), "appendChild", [el])
	var close = func(): J.mc(el, "remove", [])
	var coins = floorf(J.num(J.gp(sd, "wal"))); var szT = T("2格", "2格") if sz == 2 else T("1格", "1格")
	var SPECIAL = J.iter(J.gp(Tf, "SPECIAL"))
	if J.t(p) and J.t(J.gp(p, "role")):
		var Dv = J.gp(D.DEV, p.role); var lv = J.num(_or(J.gp(p, "lv"), 1.0)); var a = tf_statTxt(Tf, p.role, sz, lv); var nx = tf_statTxt(Tf, p.role, sz, lv + 1) if lv < cap else null; var cost = J.num(tf_upCost(Tf, p)); var stf = ghost(p.staff) if J.gp(p, "staff") != null else null
		var c1 = []; var c2 = []
		for g in freeGhosts():
			if SPECIAL.has(J.gp(g, "k")): c1.append(g); continue
			for t in typesOf(J.gp(g, "k")):
				if J.seq(J.gp(D.ROLE_OF, J.str(t)), p.role): c2.append(g); break
		var cand = (c1 + c2).slice(0, 6); var nmS = J.gp(J.gp(Dv, "n"), sz)
		var h = "<div class=\"stp-card1\"><div class=\"stp-top\"><canvas data-pk=\"" + J.str(tf_devK(Tf, p)) + "\"></canvas><div><b>" + T(nmS[0], nmS[1]) + "</b><small>" + I18.F("{pos}・{sz}・Lv{lv}", {"pos": [posN(spot)], "sz": [szT], "lv": J.str(lv)}) + (T("（已到上限）", "（已達上限）") if lv >= cap else "") + "</small><i>" + T(Dv.desc[0], Dv.desc[1]) + "</i></div></div>"
		for j in a.size(): h += "<p>" + J.str(a[j][0]) + I18.colon() + J.str(a[j][1]) + ((" → <em>" + J.str(nx[j][1]) + "</em>") if nx != null else "") + "</p>"
		var stS
		if J.t(stf):
			var M = tf_staffMul(Tf, p); stS = TT("{name}（鬼力 {pw}：{eff}）", "{name}（鬼力 {pw}：{eff}）", {"name": J.str(stf.name) + ("★" if J.t(J.gp(M, "named")) else ""), "pw": J.str(J.gp(M, "pw")), "eff": [staffTxt(M)]}, true)
		else: stS = T("未有（同類型雜鬼或者任何有名鬼都得；鬼力愈高，加持愈勁）", "未有（同類型雜鬼或任何有名鬼都可以；鬼力越高，加持越強）")
		h += "<p>" + T("勵鬼加持", "勵鬼加持") + I18.colon() + stS + "</p>"
		h += "<p class=\"gp-note\">" + T("加持效果跟鬼力：返村升級隻鬼、練嚇功，呢度即刻勁啲。", "加持效果跟鬼力：回村升級鬼、練嚇功，這裡立即變強。") + "</p>"
		var upT
		if nx != null:
			var lack = J.str(cost - coins); upT = TT("冥幣唔夠（仲差 {n}）", "冥幣不足（還差 {n}）", {"n": lack}) if coins < cost else T("升級", "升級") + I18.gap() + "💴 " + J.str(cost)
		else:
			var cs = J.str(cap); upT = T("已滿級", "已滿級") if lv >= 5 else TT("上限 Lv{n}（開下一間房 +2）", "上限 Lv{n}（開下一間房 +2）", {"n": cs})
		h += "<div class=\"stp-row\"><button class=\"stp-buy\" id=\"stp-up\" " + ("disabled" if (nx == null or coins < cost or J.num(J.gp(p, "build")) > 0) else "") + ">" + upT + "</button></div>"
		var spS = J.str(J.gp(p, "spent"))
		h += "<div class=\"stp-row\"><button id=\"stp-mv\">" + T("移位", "移位") + "</button><button id=\"stp-del\">" + TT("拆走（退返 {n}）", "拆除（退回 {n}）", {"n": spS}) + "</button></div>"
		h += "<div class=\"stp-row stp-staff\">"
		if J.t(stf):
			var sn = J.str(stf.name); h += "<button data-st=\"off\">" + TT("叫 {name} 唔使加持", "讓 {name} 停止加持", {"name": sn}) + "</button>"
		else:
			var bs = ""
			for g in cand:
				var M = staffOf(g, SPECIAL.has(J.gp(g, "k")))
				bs += "<button data-st=\"" + J.str(g.id) + "\">" + TT("叫 {name} 加持", "叫 {name} 加持", {"name": J.str(g.name)}, true) + ("★" if J.t(M.named) else "") + "<small class=\"gp-sub\">" + T("鬼力", "鬼力") + " <b>" + J.str(M.pw) + "</b><br>" + T("驚嚇", "驚嚇") + " ×" + _fx2(M.atk) + "<br>" + T("回靈", "回靈") + " ×" + _fx2(M.cd) + "</small></button>"
			h += bs if bs != "" else "<small>" + T("冇得閒嘅鬼可以加持", "沒有空閒的鬼可以加持") + "</small>"
		h += "</div><div class=\"stp-row\"><button id=\"stp-x\">" + T("關閉", "關閉") + "</button></div></div>"
		J.sp(el, "innerHTML", h)
		J.sp(J.mc(el, "querySelector", ["#stp-up"]), "onclick", func(_t = null, _a = null):
			if nx == null or J.num(J.gp(sd, "wal")) < cost: return
			_walAdd(Tf, -cost); p["lv"] = lv + 1; p["spent"] = J.num(J.gp(p, "spent")) + cost; p["ph"] = null; p["build"] = 3.0; close.call(); save_(); _toast(T("招魂中…（升級）", "招魂中…（升級）")))
		J.sp(J.mc(el, "querySelector", ["#stp-del"]), "onclick", func(_t = null, _a = null):
			_walAdd(Tf, J.num(J.gp(p, "spent")))
			if J.t(stf): J.sp(stf, "post", null)
			sd.posts[ii] = null; close.call(); save_(); var s2 = J.str(J.gp(p, "spent")); _toast(TT("拆咗，退返冥幣 {n}", "已拆除，退回冥幣 {n}", {"n": s2})))
		J.sp(J.mc(el, "querySelector", ["#stp-mv"]), "onclick", func(_t = null, _a = null): J.sp(Tf, "moveFrom", float(ii)); close.call())
		for bt in J.iter(J.mc(el, "querySelectorAll", ["[data-st]"])):
			J.sp(bt, "onclick", func(_t = null, _a = null):
				var ds = J.str(J.gp(J.gp(bt, "dataset"), "st"))
				if ds == "off":
					if J.t(stf): J.sp(stf, "post", null)
					p["staff"] = null
				else:
					var g = _ghostDs(ds)
					if not J.t(g): return
					if J.t(stf): J.sp(stf, "post", null)
					p["staff"] = g.id; J.sp(g, "post", "street"); var gn = J.str(g.name)
					_toast(TT("{name} 為「{dev}」勵鬼加持！", "{name} 為「{dev}」勵鬼加持！", {"name": gn, "dev": [T(nmS[0], nmS[1])] if (I18.xl() or DB.lang != "zh") else J.str(nmS[1])}))
				close.call(); save_())
	else:
		var roles = J.iter(D.WALL_ROLES if J.t(J.gp(spot, "h")) else D.ROAD_ROLES); var far = J.t(J.gp(spot, "h")) and tf_wallFar(Tf, spot)
		var HEX = J.gp(G("DevFx"), "HEX")
		var ICO = {"trap": T("鬼拉腳", "鬼拉腳"), "puzzle": T("鬼打牆", "鬼打牆"), "slow": T("卡到陰", "卡到陰"), "scare": T("驚嚇", "驚嚇"), "aura": T("氛圍", "氛圍"), "throw": T("投擲", "投擲")}
		var h = "<div class=\"stp-card2\"><div class=\"stp-h\">" + I18.F("{pos}・{sz}", {"pos": [posN(spot)], "sz": [szT]}) + "<small>" + (T("牆崗：只可以放 驚嚇／氛圍／投擲", "牆崗：只能放 驚嚇／氛圍／投擲") if J.t(J.gp(spot, "h")) else T("路崗：只可以放 鬼拉腳／鬼打牆／卡到陰", "路崗：只能放 鬼拉腳／鬼打牆／卡到陰")) + (T("・2格槽只放得落2格裝置", "・2格槽只放得下2格裝置") if sz == 2 else "") + (T("<br>呢格離條路遠，驚嚇搆唔到人，建議放氛圍或者投擲", "<br>這格離路遠，驚嚇碰不到人，建議放氛圍或投擲") if far else "") + "</small></div><div class=\"stp-two stp-three\">"
		for r in roles:
			var Dv = J.gp(D.DEV, r); var pr = J.num(J.gp(J.gp(J.gp(Dv, sz), "lv"), 0.0)[0]); var st2 = tf_statTxt(Tf, r, sz, 1.0); var hx = J.str(J.gp(HEX, r)); var nmS = J.gp(J.gp(Dv, "n"), sz)
			h += "<div class=\"stp-opt\"><div class=\"stp-frame\" style=\"border-color:" + hx + ";box-shadow:0 0 10px " + hx + "88,inset 0 0 8px " + hx + "55\"><canvas data-pk=\"" + J.str(Dv.k) + "\" data-dv=\"dv_" + J.str(r) + "_" + J.str(sz) + "\"></canvas></div><b>" + T(nmS[0], nmS[1]) + "</b><span class=\"stp-ico\" style=\"background:" + hx + ";color:#160c1e;font-weight:900\">" + J.str(ICO.get(J.str(r), "undefined")) + "</span>"
			for q in st2: h += "<small>" + J.str(q[0]) + I18.colon() + J.str(q[1]) + "</small>"
			var lack = J.str(pr - coins)
			h += "<button class=\"stp-buy\" data-r=\"" + J.str(r) + "\" data-pr=\"" + J.str(pr) + "\" " + ("disabled" if coins < pr else "") + ">" + (TT("差 {n} 冥幣", "差 {n} 冥幣", {"n": lack}) if coins < pr else "💴 " + J.str(pr)) + "</button></div>"
		h += "</div><button id=\"stp-x\" class=\"stp-x\">" + T("關閉", "關閉") + "</button></div>"
		J.sp(el, "innerHTML", h)
		for btn in J.iter(J.mc(el, "querySelectorAll", ["[data-r]"])):
			J.sp(btn, "onclick", func(_t = null, _a = null):
				var ds = J.gp(btn, "dataset"); var r = J.str(J.gp(ds, "r")); var pr = J.num(J.gp(ds, "pr"))
				if J.num(J.gp(sd, "wal")) < pr: return
				_walAdd(Tf, -pr); sd.posts[ii] = {"g": "dev:" + r, "role": r, "sz": sz, "lv": 1.0, "build": 5.0, "spent": pr, "cd": 0.0}; close.call(); save_()
				var nmS = J.gp(J.gp(J.gp(D.DEV, r), "n"), sz); _toast(TT("開工建造：{dev}（5秒）", "開始建造：{dev}（5秒）", {"dev": [T(nmS[0], nmS[1])] if (I18.xl() or DB.lang != "zh") else J.str(nmS[1])})))
	_pk_canvases(el)
	var x = J.mc(el, "querySelector", ["#stp-x"])
	if J.t(x): J.sp(x, "onclick", func(_t = null, _a = null): close.call())
	_el_close(el, _pnow())
static func tf_specialPick(Tf) -> void:
	var sd = J.gp(Tf, "sd"); var on = []; var SPECIAL = J.iter(J.gp(Tf, "SPECIAL"))
	for id in J.iter(_or(J.gp(sd, "bosses"), [])):
		var g = ghost(id)
		if J.t(g): on.append(g)
	var isOn = func(g) -> bool:
		for o in on:
			if J.seq(o.id, g.id): return true
		return false
	var list = []
	for g in J.iter(J.gp(S_(), "ghosts")):
		if SPECIAL.has(J.gp(g, "k")) and (not J.t(J.gp(g, "post")) or isOn.call(g)): list.append(g)
	var el = _q("#stt-pick")
	if not J.t(el): el = J.S_document_("createElement", ["div"]); J.sp(el, "id", "stt-pick"); J.mc(J.gp(G("document"), "body"), "appendChild", [el])
	var onN = []
	for g in on: onN.append(J.str(g.name))
	var ons = I18.join(onN); var BM = J.str(D.BOSS_MAX)
	var h = "<div class=\"stp-card2\"><div class=\"stp-h\">" + T("有名鬼（每隻獨一無二）", "有名鬼（每隻獨一無二）") + "<small>" + (TT("本圖已上場：{list}", "本圖已上場：{list}", {"list": [ons]}) if on.size() else T("唔使佔格，會喺1號房出現，沿成條路來回巡邏；附近有人就停低放招。", "不用佔格，會在1號房出現，沿整條路來回巡邏；附近有人就停下放招。")) + "<br>" + TT("每張地圖最多 {n} 隻；一隻鬼同一時間只可以喺一個地盤。", "每張地圖最多 {n} 隻；一隻鬼同一時間只能在一個地盤。", {"n": BM}) + "</small></div><div class=\"stp-two stp-three\">"
	for g in list:
		var o = isOn.call(g); var LO = tf_lore(Tf, g.k); var Kn = J.gp(LO, "n"); var Kr = J.str(J.gp(LO, "r")); var cd = J.str(J.mc(bossCD(g), "toFixed", [1.0]))
		h += "<div class=\"stp-opt " + ("on" if o else "") + "\"><div class=\"stp-frame\"><canvas data-pk=\"" + J.str(g.k) + "\"></canvas></div><b>" + J.str(g.name) + "</b><span class=\"stp-ico\">" + T(Kn[0], Kn[1]) + "</span><small>" + TT("範圍 {r}・停低 6 秒・冷卻 {cd} 秒", "範圍 {r}・停下 6 秒・冷卻 {cd} 秒", {"r": Kr, "cd": cd}) + "</small><small class=\"gp-sub\">" + T("鬼力", "鬼力") + " <b>" + J.str(J.mc(G("GP"), "pow", [g])) + "</b>・" + T("出招", "出招") + " " + J.str(J.round(bossDmg(g) * J.num(_or(J.gp(LO, "dmg"), 1.0)))) + "</small><button class=\"stp-buy\" data-sp=\"" + J.str(g.id) + "\" " + ("disabled" if (not o and on.size() >= J.num(D.BOSS_MAX)) else "") + ">" + (T("收工", "收工") if o else T("派佢上場", "派牠上場")) + "</button></div>"
	h += "</div><button id=\"stp-x\" class=\"stp-x\">" + T("關閉", "關閉") + "</button></div>"
	J.sp(el, "innerHTML", h)
	for cv in J.iter(J.mc(el, "querySelectorAll", ["canvas[data-pk]"])):
		if not has("ART"): break
		var im = J.mc(G("ART"), "portrait", [J.gp(J.gp(cv, "dataset"), "pk"), 80.0]); J.sp(cv, "width", 80.0); J.sp(cv, "height", 80.0)
		var x = J.mc(cv, "getContext", ["2d"])
		if J.t(x) and J.t(im): J.mc(x, "drawImage", [im, 0.0, 0.0, 80.0, 80.0])
	for b2 in J.iter(J.mc(el, "querySelectorAll", ["[data-sp]"])):
		J.sp(b2, "onclick", func(_t = null, _a = null):
			var g = _ghostDs(J.gp(J.gp(b2, "dataset"), "sp"))
			if not J.t(g): return
			if J.t(J.mc(sd.bosses, "includes", [g.id])):
				var nb = []
				for x in J.iter(sd.bosses):
					if not J.seq(x, g.id): nb.append(x)
				sd["bosses"] = nb; J.sp(g, "post", null); var gn = J.str(g.name); _toast(TT("{name} 收工", "{name} 收工", {"name": gn}))
			elif J.len(sd.bosses) < J.num(D.BOSS_MAX):
				sd.bosses.append(g.id); J.sp(g, "post", "boss:" + J.str(J.gp(J.gp(Tf, "def"), "id"))); var gn = J.str(g.name); _toast(TT("本圖已上場：{name}", "本圖已上場：{name}", {"name": gn}))
			J.mc(el, "remove", []); save_())
	J.sp(J.mc(el, "querySelector", ["#stp-x"]), "onclick", func(_t = null, _a = null): J.mc(el, "remove", []))
	_el_close(el, _pnow())
const TF_4S := {"pickRole": 1, "specialPick": 0}

# 4t：程序屏 drawProc、蠟筆障礙物 drawObsShape、大招畫面 drawUlt／drawUltScene／drawMouth／drawUltNew
static func _rgba(r, g, b, a) -> String: return "rgba(" + J.str(r) + "," + J.str(g) + "," + J.str(b) + "," + J.str(a) + ")"
static func tf_drawProc(Tf, r, P, x) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var W = int(J.round(J.num(b.w))); var H = int(J.round(J.num(b.h))); r = int(J.num(r))
	var key = "p" + str(r) + "|" + str(W) + "|" + str(H) + "|" + J.str(J.gp(J.gp(Tf, "def"), "id"))
	if not J.t(J.gp(Tf, "_cc")): J.sp(Tf, "_cc", {})
	var cv = J.gp(Tf._cc, key)
	if not J.t(cv):
		cv = J.S_document_("createElement", ["canvas"]); J.sp(cv, "width", float(W)); J.sp(cv, "height", float(H)); var g = J.mc(cv, "getContext", ["2d"])
		var sp = J.gp(P, "_sp") if J.t(J.gp(P, "_sp")) else procSpec(P)
		var R = {"s": (r + 3) * 7919 + W}
		var rnd = func() -> float: R.s = (int(R.s) * 9301 + 49297) % 233280; return R.s / 233280.0
		var U = W / 560.0; var base = [42.0, 44.0, 40.0]
		var pr = J.gp(J.gp(Tf, "lay").panels, float(r - 1)) if r >= 1 else null
		if J.t(pr) and has("SPR"):
			var bgk = J.gp(pr, "bg")
			if not J.t(bgk):
				var RG = J.gp(J.gp(D.DATA4, "rooms"), J.gp(pr, "room")); bgk = J.gp(RG, "bg") if J.t(RG) else null
			var im = _spr(bgk)
			if _nw(im) > 0:
				var sc = J.S_document_("createElement", ["canvas"]); J.sp(sc, "width", 8.0); J.sp(sc, "height", 12.0); var sg = J.mc(sc, "getContext", ["2d"]); J.mc(sg, "drawImage", [im, 0.0, 0.0, 8.0, 12.0])
				var dd = J.gp(J.mc(sg, "getImageData", [0.0, 0.0, 8.0, 12.0]), "data"); var a = [0.0, 0.0, 0.0]; var n = 0; var i = 0; var L = J.len(dd)
				while i < L: a[0] += J.num(J.gp(dd, i)); a[1] += J.num(J.gp(dd, i + 1)); a[2] += J.num(J.gp(dd, i + 2)); n += 1; i += 4
				if n > 0: base = [maxf(18.0, minf(90.0, a[0] / n * 0.8)), maxf(18.0, minf(90.0, a[1] / n * 0.8)), maxf(18.0, minf(90.0, a[2] / n * 0.8))]
		var col = func(k: float, al = null) -> String: return _rgba(J.round(base[0] * k), J.round(base[1] * k), J.round(base[2] * k), 1.0 if al == null else al)
		g.fillStyle = col.call(0.42); g.fillRect(0, 0, W, H); g.strokeStyle = col.call(0.28, 0.8); g.lineWidth = 1
		var y = 0.0
		while y < H:
			g.beginPath(); g.moveTo(0, y); g.lineTo(W, y + (rnd.call() - 0.5) * 2); g.stroke()
			var xx = fmod(y / (12 * U), 2.0) * 14 * U
			while xx < W:
				g.beginPath(); g.moveTo(xx, y); g.lineTo(xx, y + 12 * U); g.stroke(); xx += 28 * U
			y += 12 * U
		for k in 3000:
			var xx = rnd.call() * W; var yy = rnd.call() * H; var Ln = (4 + rnd.call() * 8) * U; g.strokeStyle = col.call(1.5, 0.1) if rnd.call() < 0.4 else col.call(0.25, 0.15); g.lineWidth = 0.8; g.beginPath(); g.moveTo(xx, yy); g.lineTo(xx + Ln * 0.7, yy - Ln * 0.7); g.stroke()
		for k in 8:
			var xx = rnd.call() * W; var gr = g.createLinearGradient(0, 0, 0, H * 0.3); gr.addColorStop(0, "rgba(110,50,20,0.35)"); gr.addColorStop(1, "rgba(110,50,20,0)"); g.fillStyle = gr; g.fillRect(xx, rnd.call() * H * 0.6, (3 + rnd.call() * 6) * U, H * 0.3)
		for R2 in J.iter(sp.F):
			var x0 = J.num(R2[0]) * W; var y0 = J.num(R2[1]) * H; var w = (J.num(R2[2]) - J.num(R2[0])) * W; var h = (J.num(R2[3]) - J.num(R2[1])) * H; g.fillStyle = "rgba(0,0,0,0.5)"; g.fillRect(x0 - 3, y0 - 3, w + 6, h + 6)
		for R2 in J.iter(sp.F):
			var x0 = J.num(R2[0]) * W; var y0 = J.num(R2[1]) * H; var w = (J.num(R2[2]) - J.num(R2[0])) * W; var h = (J.num(R2[3]) - J.num(R2[1])) * H; var ts = 24 * U
			g.save(); g.beginPath(); g.rect(x0, y0, w, h); g.clip()
			var yy = y0
			while yy < y0 + h:
				var xx = x0 - fmod(yy / ts, 2.0) * ts * 0.5
				while xx < x0 + w:
					g.fillStyle = col.call(1.75 + rnd.call() * 0.45); g.fillRect(xx + 1, yy + 1, ts - 2, ts - 2); xx += ts
				yy += ts
			var kk = 0.0
			while kk < w * h / 60:
				var xx = x0 + rnd.call() * w; var y2 = y0 + rnd.call() * h; var Ln = (4 + rnd.call() * 8) * U; g.strokeStyle = col.call(1.9, 0.12) if rnd.call() < 0.45 else col.call(0.3, 0.15); g.lineWidth = 0.7; g.beginPath(); g.moveTo(xx, y2); g.lineTo(xx + Ln * 0.7, y2 - Ln * 0.7); g.stroke(); kk += 1
			for k in 4:
				var xx = x0 + rnd.call() * w; var y2 = y0 + rnd.call() * h; var rr = (14 + rnd.call() * 30) * U; var gr = g.createRadialGradient(xx, y2, 1, xx, y2, rr); gr.addColorStop(0, "rgba(10,8,5,0.35)"); gr.addColorStop(1, "rgba(10,8,5,0)"); g.fillStyle = gr; g.beginPath(); g.ellipse(xx, y2, rr, rr * 0.6, 0, 0, 7); g.fill()
			g.restore()
		for S2 in J.iter(sp.S):
			var x0 = J.num(S2[0]) * W; var y0 = J.num(S2[1]) * H; var w = (J.num(S2[2]) - J.num(S2[0])) * W; var h = (J.num(S2[3]) - J.num(S2[1])) * H
			g.fillStyle = "#26292a"; g.fillRect(x0, y0, w, h); g.strokeStyle = "#000"; g.lineWidth = 2; g.strokeRect(x0, y0, w, h); g.fillStyle = "#3a3e3f"; g.fillRect(x0 + 4, y0 + 4, w - 8, h * 0.35)
			for j in 8:
				g.fillStyle = ["#c84a3a", "#e8c040", "#5ac06a"][j % 3]; g.beginPath(); g.arc(x0 + 12 * U + j * (w - 24 * U) / 7, y0 + h * 0.62, 3 * U, 0, 7); g.fill()
			g.fillStyle = "rgba(120,220,200,0.35)"; g.fillRect(x0 + w * 0.15, y0 + h * 0.08, w * 0.7, h * 0.22)
		for k in 3:
			var lx = (0.3 + k * 0.2) * W; var ly = 0.29 * H; g.fillStyle = "rgba(220,235,220,0.8)"; g.fillRect(lx - 14 * U, ly - 2, 28 * U, 4 * U)
			var lg = g.createRadialGradient(lx, ly + 30 * U, 4, lx, ly + 30 * U, 120 * U); lg.addColorStop(0, "rgba(210,235,215,0.2)"); lg.addColorStop(1, "rgba(210,235,215,0)"); g.fillStyle = lg; g.fillRect(lx - 120 * U, ly - 20 * U, 240 * U, 240 * U)
		for dl in [[0.0, J.num(J.gp(P, "dL"))], [1.0, J.num(J.gp(P, "dR"))]]:
			g.fillStyle = "rgba(255,214,120,0.25)"; g.fillRect(dl[0] * W - 6 * U, dl[1] * H - 32 * U, 12 * U, 64 * U)
		var vg = g.createRadialGradient(W / 2.0, H / 2.0, minf(W, H) * 0.3, W / 2.0, H / 2.0, maxf(W, H) * 0.65); vg.addColorStop(0, "rgba(0,0,0,0)"); vg.addColorStop(1, "rgba(0,0,0,0.45)"); g.fillStyle = vg; g.fillRect(0, 0, W, H)
		J.sp(Tf._cc, key, cv)
	c.drawImage(cv, J.num(x), J.num(b.y), J.num(b.w), J.num(b.h))
static func _obox(g, bx, by, bw, bh, col) -> void:
	g.fillStyle = col; g.fillRect(bx, by, bw, bh); g.strokeStyle = "rgba(0,0,0,0.55)"; g.lineWidth = 1.5; g.strokeRect(bx, by, bw, bh); g.strokeStyle = "rgba(255,240,200,0.15)"; g.beginPath(); g.moveTo(bx + 2, by + 3); g.lineTo(bx + bw - 3, by + 3); g.stroke()
static func tf_drawObsShape(_Tf, g, k, x, y, w, h, U, _rnd) -> void:
	x = J.num(x); y = J.num(y); w = J.num(w); h = J.num(h); U = J.num(U); k = J.str(k); var cx = x + w / 2; var cy = y + h / 2
	g.fillStyle = "rgba(0,0,0,0.35)"; g.beginPath(); g.ellipse(cx, y + h, w * 0.55, h * 0.22, 0, 0, 7)
	if k != "puddle" and k != "wire": g.fill()
	if k == "cart" or k == "trolley":
		g.save(); g.strokeStyle = "#8a8f92"; g.lineWidth = 3 * U; g.strokeRect(x + 2, y + h * 0.35, w - 4, h * 0.5); g.beginPath(); g.moveTo(x + w - 2, y + h * 0.35); g.lineTo(x + w + 6 * U, y + h * 0.1); g.stroke()
		for wx in [x + 6 * U, x + w - 6 * U]: g.fillStyle = "#222"; g.beginPath(); g.arc(wx, y + h * 0.92, 4 * U, 0, 7); g.fill()
		if k == "cart": _obox(g, x + 4, y + h * 0.05, w * 0.45, h * 0.32, "#8a6a42"); _obox(g, x + w * 0.45, y + h * 0.12, w * 0.45, h * 0.25, "#9a7a4e")
		else:
			for j in 4: _obox(g, x + 4 + j * 3, y + h * (0.05 + j * 0.06), w - 8, h * 0.06, "#6a7a8a")
		g.restore()
	elif k == "boxes":
		_obox(g, x, y + h * 0.3, w * 0.55, h * 0.7, "#8b6b3e"); _obox(g, x + w * 0.45, y + h * 0.45, w * 0.55, h * 0.55, "#9a7b4b"); _obox(g, x + w * 0.15, y, w * 0.5, h * 0.35, "#7d5f36")
		g.strokeStyle = "rgba(40,25,10,0.6)"; g.beginPath(); g.moveTo(x + w * 0.27, y + h * 0.3); g.lineTo(x + w * 0.27, y + h); g.stroke()
	elif k == "bin" or k == "bins":
		var n = 2 if k == "bins" else 1
		for j in n:
			var bx = x + j * w / n; var bw = w / n - 3; _obox(g, bx + 2, y + h * 0.2, bw - 2, h * 0.8, "#2f5a3a" if j else "#3a6a44"); g.fillStyle = "#244a2e"; g.fillRect(bx, y + h * 0.1, bw + 2, h * 0.16)
			g.fillStyle = "rgba(20,20,20,0.7)"; g.beginPath(); g.ellipse(bx + bw * 0.5, y + h * 0.08, bw * 0.3, h * 0.08, 0, 0, 7); g.fill()
	elif k == "stools":
		for j in 3:
			var sx = x + j * w / 3
			for q in 3:
				g.fillStyle = "#a8322c" if j == 1 else "#2c5aa0"; g.fillRect(sx + 2, y + h * (0.55 - q * 0.18), w / 3 - 4, h * 0.14); g.strokeStyle = "rgba(0,0,0,0.5)"; g.strokeRect(sx + 2, y + h * (0.55 - q * 0.18), w / 3 - 4, h * 0.14)
			g.fillStyle = "#7a2420" if j == 1 else "#1f4278"; g.fillRect(sx + 4, y + h * 0.7, 3, h * 0.3); g.fillRect(sx + w / 3 - 7, y + h * 0.7, 3, h * 0.3)
	elif k == "puddle":
		var gr = g.createRadialGradient(cx, cy, 2, cx, cy, w * 0.6); gr.addColorStop(0, "rgba(120,150,170,0.55)"); gr.addColorStop(1, "rgba(60,80,100,0.15)"); g.fillStyle = gr; g.beginPath(); g.ellipse(cx, cy, w * 0.55, h * 0.7, 0, 0, 7); g.fill()
		g.strokeStyle = "rgba(200,220,235,0.35)"; g.lineWidth = 1; g.beginPath(); g.ellipse(cx - w * 0.1, cy - h * 0.1, w * 0.2, h * 0.15, 0, 0, 3); g.stroke()
	elif k == "wire":
		g.strokeStyle = "#111"; g.lineWidth = 2.5 * U; g.beginPath(); g.moveTo(cx - w * 0.6, y - h * 2.2); g.quadraticCurveTo(cx + w * 0.2, y - h * 0.6, cx, cy); g.stroke()
		g.fillStyle = "#c8a040"; g.fillRect(cx - 2, cy - 2, 4, 6); g.fillStyle = "rgba(255,220,90,0.25)"; g.beginPath(); g.arc(cx, cy, 10 * U, 0, 7); g.fill()
static func _ULTP(Tf, U) -> Array:
	var p = J.gp(U, "pos")
	if J.t(p): return tf_P(Tf, J.num(p[0]), J.num(p[1]))
	var s = J.gp(J.gp(Tf, "lay").posts, J.num(U.i)); return tf_P(Tf, J.num(s.x), J.num(s.y))
static func tf_drawUltScene(Tf) -> void:
	var U = J.gp(Tf, "ult"); var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var t = _pnow() / 1000.0; var k = J.num(U.t); var bx = J.num(b.x); var by = J.num(b.y); var bw = J.num(b.w); var bh = J.num(b.h)
	if J.t(J.mc(Tf, "drawUltNew", [U, (k - J.num(_or(J.gp(U, "at"), 0.9))) / 1.7])): return
	var uk = J.str(U.k)
	if uk == "laojiang" and k >= 0.9:
		var e = minf(1.0, (k - 0.9) / 1.4); var pos = tf_at(Tf, e * J.num(Tf.len)); var xy = tf_P(Tf, pos[0], pos[1]); var hop = absf(sin(e * PI * 9))
		for w in J.iter(J.gp(Tf, "walkers")):
			if not J.t(J.gp(w, "gone")) and J.num(w.t) > 0 and tf_dist(tf_wp(Tf, w), pos) < 0.09: tf_hit(Tf, w, w.max, null)
		stDC(c, "laojiang", xy[0], xy[1] - hop * 30, bh * 0.1 / 58, {"t": t, "walk": true, "pose": "move", "alpha": 0.95, "flip": false, "shadow": false})
	if k >= 0.9:
		var q = (k - 0.9) / 1.7
		if uk == "tianhua":
			c.strokeStyle = "rgba(150,140,160,0.55)"; c.lineWidth = 2.5
			for j in 46:
				var x = bx + (j / 45.0) * bw; var len = bh * minf(1.0, q * 2.2) * (0.6 + 0.4 * sin(j * 7.3))
				c.beginPath(); c.moveTo(x, by); c.bezierCurveTo(x + sin(t * 2 + j) * 14, by + len * 0.4, x - sin(t * 1.7 + j) * 14, by + len * 0.7, x + sin(j) * 8, by + len); c.stroke()
		if uk == "pontianak":
			for j in 4:
				var rr = fmod(q * 2 + j * 0.25, 1.0); var xy = _ULTP(Tf, U); c.strokeStyle = "rgba(255,170,220," + J.str(0.9 * (1 - rr)) + ")"; c.lineWidth = 6; c.beginPath(); c.arc(xy[0], xy[1], rr * bh, 0, 7); c.stroke()
		if J.t(J.gp(U, "mouth")): J.mc(Tf, "drawMouth", [U, q, t])
		if uk == "toyol":
			for j in 8:
				var x = bx + bw * (0.5 + 0.45 * sin(t * 3 + j * 1.7)); var y = by + bh * (0.5 + 0.4 * cos(t * 2.3 + j * 2.1))
				stDC(c, "toyol", x, y, bh * 0.05 / 46, {"t": t + j, "walk": true, "pose": "move", "alpha": 0.9 * (1 - maxf(0.0, q - 0.8) * 5), "flip": cos(t * 3 + j * 1.7) < 0, "shadow": false})
		if uk == "xiaozhi" or uk == "zhiren":
			for w in J.iter(J.gp(Tf, "walkers")):
				if J.num(J.gp(w, "papers")) > 0 and not J.t(J.gp(w, "gone")):
					w["papers"] = J.num(w.papers) - 1.0 / 30; var wp = tf_wp(Tf, w); var xy = tf_P(Tf, wp[0], wp[1])
					for j in 4:
						var a2 = j * 1.57 + t; stDC(c, "xiaozhi", xy[0] + cos(a2) * 26, xy[1] + sin(a2) * 10, 0.45, {"t": t + j, "pose": "idle", "alpha": 0.85, "flip": cos(a2) > 0, "shadow": false})
		if not ["tianhua", "pontianak", "toyol", "laojiang", "xiaozhi", "zhiren", "eguiking", "egui"].has(uk):
			var xy = _ULTP(Tf, U); c.strokeStyle = "rgba(200,150,255," + J.str(1 - q) + ")"; c.lineWidth = 10; c.beginPath(); c.arc(xy[0], xy[1], q * bh * 1.2, 0, 7); c.stroke()
const MOUTH_SEQ := [[0.0, 0], [0.17, 1], [0.24, 2], [0.62, 2], [0.66, 1], [0.7, 2], [0.74, 1], [0.78, 0], [1.01, 0]]
static func tf_drawMouth(Tf, U, q, t) -> void:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); q = J.num(q); t = J.num(t); var mxy = tf_P(Tf, J.num(U.mouth[0]), J.num(U.mouth[1])); var IM = []
	for i in [1, 2, 3]: IM.append(_spr("egui_mouth_" + str(i)) if has("SPR") else null)
	for im in IM:
		if _nw(im) <= 0: return
	var cam = J.gp(Tf, "cam"); var zc = J.num(cam.z) if J.t(cam) and J.t(J.gp(cam, "z")) else 1.0; var k0 = minf(_iw() * 0.78, 330.0) / zc / _nw(IM[2]); var cx = mxy[0]; var cy = mxy[1] - J.num(b.h) * 0.12
	var fi = 0; var nx = 0; var m = 0.0
	for j in MOUTH_SEQ.size() - 1:
		var A = MOUTH_SEQ[j]; var B = MOUTH_SEQ[j + 1]
		if q >= A[0] and q < B[0]:
			fi = A[1]; nx = B[1]; var span = B[0] - A[0]; var left = B[0] - q; var mn = minf(0.025, span)
			m = (1 - left / mn) if (nx != fi and left < mn) else 0.0
	var appear = minf(1.0, q / 0.1); var ap = 1 - pow(1 - appear, 3); var fade = maxf(0.0, 1 - (q - 0.9) / 0.1) if q > 0.9 else 1.0; var sc = (0.55 + 0.45 * ap) * ((1 - (q - 0.86) * 0.6) if q > 0.86 else 1.0)
	var chew = q >= 0.62 and q < 0.78; var open = q >= 0.24 and q < 0.62
	if q < 0.86 and q > 0.17: J.sp(Tf, "shake", maxf(J.num(J.gp(Tf, "shake")), 0.22 if chew else 0.1))
	var sx = 0.0; var sy = 0.0
	if chew: sx = (randf() - 0.5) * 8; sy = sin(q * 140) * 6
	c.save(); c.globalAlpha = ap * fade
	var RG = _nw(IM[2]) * k0 * 0.9; var gr = c.createRadialGradient(cx, cy, 10, cx, cy, RG); gr.addColorStop(0, "rgba(90,255,120," + J.str(0.35 if open else 0.2) + ")"); gr.addColorStop(1, "rgba(40,120,60,0)"); c.fillStyle = gr; c.beginPath(); c.arc(cx, cy, RG, 0, 7); c.fill()
	var drawF = func(i: int, al: float) -> void:
		if al <= 0.01: return
		var im = IM[i]; var w = _nw(im) * k0 * sc; var h = J.num(J.gp(im, "naturalHeight")) * k0 * sc
		c.save(); c.globalAlpha *= al; c.translate(cx + sx, cy + sy); c.drawImage(im, -w / 2, -h / 2, w, h)
		if i == 2:
			var vx = (0.53 - 0.5) * w; var vy = (0.56 - 0.5) * h; var rx = w * 0.25; var ry = h * 0.19
			c.save(); c.beginPath(); c.ellipse(vx, vy, rx, ry, 0, 0, 7); c.clip(); c.translate(vx, vy); c.rotate(-t * 3.2); c.scale(1.08, 1.08); c.translate(-vx, -vy); c.globalAlpha *= 0.85; c.drawImage(im, -w / 2, -h / 2, w, h); c.restore()
			var g2 = c.createRadialGradient(vx, vy, 2, vx, vy, rx); g2.addColorStop(0, "rgba(0,0,0,0.85)"); g2.addColorStop(0.5, "rgba(10,40,15,0.25)"); g2.addColorStop(1, "rgba(0,0,0,0)"); c.fillStyle = g2; c.beginPath(); c.ellipse(vx, vy, rx, ry, 0, 0, 7); c.fill()
		c.restore()
	drawF.call(fi, 1 - m); drawF.call(nx, m)
	var im3 = IM[2]; var vxs = cx + sx + 0.03 * _nw(im3) * k0 * sc; var vys = cy + sy + 0.06 * J.num(J.gp(im3, "naturalHeight")) * k0 * sc; U["mouthXY"] = [vxs, vys]
	if open:
		var qq = (q - 0.24) / 0.38
		for j in 26:
			var d = fmod(t * 0.9 + j / 26.0, 1.0); var a2 = j * 2.4 + d * 7; var rr = RG * 1.3 * (1 - d); c.fillStyle = "rgba(150,255,160," + J.str(0.55 * d) + ")"; c.beginPath(); c.arc(vxs + cos(a2) * rr, vys + sin(a2) * rr * 0.75, 2 + 2 * d, 0, 7); c.fill()
		for j in 5:
			var e = minf(1.0, maxf(0.0, qq * 1.4 - j * 0.12))
			if e <= 0 or e >= 1: continue
			var a2 = j * 1.3 + e * 9; var rr = RG * 1.2 * (1 - e * e); var px = vxs + cos(a2) * rr; var py = vys + sin(a2) * rr * 0.75; var s2 = (1 - e) * 1.2 + 0.2
			c.save(); c.translate(px, py); c.rotate(e * 14 + j); c.scale(s2, s2)
			if j % 2:
				c.fillStyle = "#efe6cc"; c.strokeStyle = "#2e4a86"; c.lineWidth = 2; c.beginPath(); c.ellipse(0, 0, 16, 9, 0, 0, PI); c.closePath(); c.fill(); c.stroke(); c.fillStyle = "#d8ccb0"; c.beginPath(); c.ellipse(0, 0, 16, 4.5, 0, 0, 7); c.fill(); c.stroke()
			else:
				c.strokeStyle = "#a0662a"; c.lineWidth = 3; c.beginPath(); c.moveTo(-18, -3); c.lineTo(18, 3); c.moveTo(-18, 4); c.lineTo(18, 9); c.stroke()
			c.restore()
	var hh = J.num(b.h) * 0.042 * J.num(D.PPL)
	for w in J.iter(J.gp(Tf, "walkers")):
		if not J.seq(J.gp(w, "gone"), "suck") or not J.t(J.gp(w, "suckFrom")): continue
		var e = minf(1.0, J.num(w.suckT) / 1.0)
		if e >= 0.98: continue
		var e2 = e * e; var axy = tf_P(Tf, J.num(w.suckFrom[0]), J.num(w.suckFrom[1])); var r2 = 1 - e2; var an = e * PI * 3; var dx = axy[0] - vxs; var dy = axy[1] - vys
		var px = vxs + (dx * cos(an) - dy * sin(an)) * r2; var py = vys + (dx * sin(an) + dy * cos(an)) * r2 * 0.8; var s2 = maxf(0.08, 1 - e * 0.9)
		c.save(); c.globalAlpha = minf(1.0, (1 - e) * 4); c.translate(px, py); c.rotate(e * 9); c.scale(s2, s2); var im = _spr(J.gp(w, "spr")) if has("SPR") else null
		if _nw(im) > 0 and not CHAR_H_OK(J.gp(w, "spr")):
			var H = hh * 0.95; var ww = H * _nw(im) / J.num(J.gp(im, "naturalHeight")); c.drawImage(im, -ww / 2, -H * 0.6, ww, H)
		else: stDC(c, J.gp(w, "spr"), 0.0, hh * 0.4, hh / 69, {"t": t, "pose": "startle", "shadow": false})
		c.restore()
	if q > 0.8:
		var bq = (q - 0.8) / 0.2
		for j in 7:
			var r0 = 18 + bq * (40 + j * 8); var ox = (j - 3) * 14 + sin(t * 3 + j) * 6; var oy = -bq * (70 + j * 12) - 10
			var g3 = c.createRadialGradient(cx + ox, cy + oy, 2, cx + ox, cy + oy, r0); g3.addColorStop(0, "rgba(140,230,120," + J.str(0.5 * (1 - bq)) + ")"); g3.addColorStop(1, "rgba(80,160,80,0)"); c.fillStyle = g3; c.beginPath(); c.arc(cx + ox, cy + oy, r0, 0, 7); c.fill()
		if q < 0.95:
			c.font = "900 " + J.str(J.round(RG * 0.16)) + "px serif"; c.textAlign = "center"; c.lineWidth = 5; c.strokeStyle = "#0c1a0c"; c.fillStyle = "#b8f5a0"
			c.strokeText(T("嗝——", "嗝——"), cx + RG * 0.4, cy - RG * 0.55 - bq * 30); c.fillText(T("嗝——", "嗝——"), cx + RG * 0.4, cy - RG * 0.55 - bq * 30)
	c.restore()
static func tf_drawUlt(Tf) -> void:
	var U = J.gp(Tf, "ult"); var c = J.gp(Tf, "c"); var Wd = _iw(); var Hd = _ih(); var k = J.num(U.t)
	if k < 1.3:
		var a = k / 0.15 if k < 0.15 else (1 - (k - 1.0) / 0.3 if k > 1.0 else 1.0)
		c.fillStyle = "rgba(0,0,0," + J.str(0.55 * a) + ")"; c.fillRect(0, 0, Wd, Hd)
		var slide = minf(1.0, k / 0.25); var y0 = Hd * 0.36; var bh = Hd * 0.2; var bx = -Wd + Wd * (1 - pow(1 - slide, 3))
		c.save(); c.globalAlpha = a; c.fillStyle = "#12061c"; c.beginPath(); c.moveTo(bx, y0); c.lineTo(bx + Wd, y0 - 16); c.lineTo(bx + Wd, y0 + bh - 16); c.lineTo(bx, y0 + bh); c.fill()
		c.strokeStyle = "#c084ff"; c.lineWidth = 3; c.stroke()
		if has("ART"):
			var pc = J.mc(G("ART"), "portrait", [U.k, 160.0])
			if J.t(pc): c.drawImage(pc, bx + 8, y0 - 22, bh + 20, bh + 20)
		var tx = bx + bh + 36; var nm = J.str(U.name); var fs = J.round(bh * 0.3); c.font = "900 " + J.str(fs) + "px serif"
		while fs > 14 and J.num(J.gp(c.measureText(nm), "width")) > Wd - (tx - bx) - 14: fs -= 2; c.font = "900 " + J.str(fs) + "px serif"
		c.fillStyle = "#ffe9b0"; c.textAlign = "left"; c.lineWidth = 5; c.strokeStyle = "#2a0a30"
		c.strokeText(nm, tx, y0 + bh * 0.5); c.fillText(nm, tx, y0 + bh * 0.5)
		var sub = TT("{name}・大招", "{name}・大招", {"name": J.str(U.gname)}, true); var fs2 = J.round(bh * 0.14); c.font = "bold " + J.str(fs2) + "px sans-serif"
		while fs2 > 10 and J.num(J.gp(c.measureText(sub), "width")) > Wd - (tx - bx) - 14: fs2 -= 1; c.font = "bold " + J.str(fs2) + "px sans-serif"
		c.fillStyle = "#d9c3ff"; c.fillText(sub, tx, y0 + bh * 0.78); c.restore()
static func tf_drawUltNew(Tf, U, q) -> bool:
	var c = J.gp(Tf, "c"); var b = J.gp(Tf, "box"); var bx = J.num(b.x); var by = J.num(b.y); var bw = J.num(b.w); var bh = J.num(b.h); var U2 = bw / 840.0; var t = _pnow() / 1000.0; var k = J.str(U.k); var at = J.num(_or(J.gp(U, "at"), 0.9)); q = J.num(q)
	var cam = J.gp(Tf, "cam"); var ut = J.num(U.t)
	var cx = bx + J.num(cam.x) * bw if J.t(cam) else bx + bw / 2; var cy = by + J.num(cam.y) * bh if J.t(cam) else by + bh / 2
	if k == "pontianak":
		var s = ut; c.fillStyle = "rgba(0,0,0," + J.str(minf(0.6, (s - 0.9) * 0.8)) + ")"; c.fillRect(bx - bw * 4, by - bh, bw * 12, bh * 3)
		var stage = 0 if s < 1.7 else (1 if s < 2.4 else 2); var txt = ["嘻……", "嘻嘻嘻……", "嘻嘻嘻嘻！！"][stage]; var sz = [12, 26, 54][stage]
		if s < 3.0:
			c.save(); c.font = "900 " + J.str(sz * U2) + "px serif"; c.textAlign = "center"; c.fillStyle = "rgba(255,200,230," + J.str(0.5 + stage * 0.25) + ")"; c.lineWidth = 5; c.strokeStyle = "#1a0010"; var jx = (randf() - 0.5) * 10 if stage == 2 else 0.0
			c.strokeText(T(txt, txt), cx + jx, cy - 40 * U2 + (2 - stage) * -60 * U2); c.fillText(T(txt, txt), cx + jx, cy - 40 * U2 + (2 - stage) * -60 * U2); c.restore()
		if s >= 3.0:
			var rr = (s - 3.0) / 0.8
			for j in 3: c.strokeStyle = "rgba(255,170,220," + J.str((1 - rr) * 0.9) + ")"; c.lineWidth = 8 - j * 2; c.beginPath(); c.arc(cx, cy, (rr + j * 0.1) * bh, 0, 7); c.stroke()
		return true
	if ut < at: return true
	var vz = J.num(cam.z) if J.t(cam) else 1.0; var vw = bw / vz; var vh = bh / vz; var PX = J.num(D.PX); var BD = J.num(D.BOSS_DMG) * J.num(_or(J.gp(U, "pm"), 1.0))
	if k == "pocong":
		var k2 = ut - at; var vic = J.iter(_or(J.gp(U, "vic"), [])); var rows = [0.3, 0.5, 0.7]
		for r in 3:
			var ry = rows[r]; var yy = cy - vh / 2 + ry * vh; var side = 1 if r % 2 else -1
			for j in 6:
				var e = minf(1.0, maxf(0.0, (k2 - r * 0.25 - j * 0.05) / 0.6)); var tx = cx - vw * 0.42 + j * vw * 0.168; var sx = cx - vw / 2 - 40 if side < 0 else cx + vw / 2 + 40; var x = sx + (tx - sx) * e
				var hop = absf(sin((k2 * 5 + j * 0.7 + r) * PI)) * (26 if e < 1 else 10) * U2
				stDC(c, "pocong", x, yy - hop, bh * 0.075 / 60, {"t": t + j + r, "pose": "idle", "alpha": 0.95, "shadow": false, "rot": side * 0.25 if e < 1 else 0.0})
			if k2 > r * 0.25 + 0.7:
				c.fillStyle = "rgba(245,245,238,0.12)"; c.fillRect(cx - vw / 2, yy - 50 * U2, vw, 56 * U2); c.font = "900 " + J.str(12 * U2) + "px serif"; c.textAlign = "center"; c.fillStyle = "rgba(255,255,250,0.8)"; c.fillText(T("（封路）", "（封路）"), cx + vw * 0.45 - 30 * U2, yy - 52 * U2)
		if k2 > 0.8 and not J.t(J.gp(U, "say1")):
			U["say1"] = 1.0; var L = [T("前面封咗路！", "前面封路了！"), T("又係白布……", "又是白布……"), T("點過去呀？", "怎麼過去？"), T("行返轉頭！", "往回走！")]
			var vv = vic.slice(0, 4)
			for j in vv.size(): vv[j]["say"] = {"s": L[j], "t": 2.0}
		return true
	if k == "penanggal":
		var vic = []
		for w in J.iter(_or(J.gp(U, "vic"), [])):
			if not J.t(J.gp(w, "gone")): vic.append(w)
		var k2 = minf(1.0, (ut - at) / 2.4); var pts = [[cx - vw * 0.48, cy - vh * 0.3]]
		for w in vic: var wp = tf_wp(Tf, w); var xy = tf_P(Tf, wp[0], wp[1]); pts.append([xy[0], xy[1] - bh * 0.07])
		pts.append_array([[cx + vw * 0.48, cy - vh * 0.35], [cx, cy - vh * 0.45], [cx - vw * 0.48, cy - vh * 0.3]])
		var seg = (pts.size() - 1) * k2; var i0 = mini(pts.size() - 2, int(floorf(seg))); var f = seg - i0; var hx = pts[i0][0] + (pts[i0 + 1][0] - pts[i0][0]) * f; var hy = pts[i0][1] + (pts[i0 + 1][1] - pts[i0][1]) * f
		var tr = J.iter(_or(J.gp(U, "trail"), [])).duplicate(); tr.append([hx, hy]); U["trail"] = tr.slice(maxi(0, tr.size() - 26))
		var T2 = U.trail
		c.save(); c.lineCap = "round"
		for j in range(1, T2.size()):
			var a2 = float(j) / T2.size(); c.strokeStyle = "rgba(120,10,20," + J.str(0.8 * a2) + ")"; c.lineWidth = (2 + 7 * a2) * U2; c.beginPath(); c.moveTo(T2[j - 1][0], T2[j - 1][1] + sin(t * 9 + j) * 4); c.lineTo(T2[j][0], T2[j][1] + sin(t * 9 + j + 1) * 4); c.stroke()
			c.strokeStyle = "rgba(170,255,130," + J.str(0.35 * a2) + ")"; c.lineWidth = 2 * U2; c.stroke()
		c.restore()
		stDC(c, "penanggal", hx, hy + bh * 0.06, bh * 0.09 / 60, {"t": t, "pose": "strike", "pt": 1.0, "atk": true, "alpha": 0.97, "flip": pts[i0 + 1][0] < pts[i0][0], "shadow": false})
		for j in vic.size():
			if j + 1 <= seg and J.num(J.gp(U, "hitI")) <= j:
				U["hitI"] = float(j + 1); var w = vic[j]
				if tf_alive(Tf, w):
					tf_hit(Tf, w, BD * 8, {"force": true, "fright": 1.5}); tf_react(Tf, w, pick(["scream", "fall", "head"])); var p2 = tf_wp(Tf, w); tf_addTrace(Tf, "ring", p2[0], p2[1], 70.0, 3.0, {"by": "penanggal"})
					tf_cap(Tf, T("嘶——", "嘶——"), p2[0], J.num(p2[1]) - 0.12, {"style": "shake", "col": "#c8ffb0", "size": 14.0, "life": 0.8})
		return true
	if k == "mengpo":
		var k2 = ut - at; var tilt = minf(1.0, k2 / 0.5); var bxx = cx - vw * 0.3; var byy = cy - vh * 0.42; var ln = J.num(Tf.len)
		c.save(); c.translate(bxx, byy); c.rotate(tilt * 1.2); c.fillStyle = "#6a3a1e"; c.beginPath(); c.ellipse(0, 0, 34 * U2, 14 * U2, 0, 0, 3.14); c.fill(); c.fillStyle = "#d89a4a"; c.beginPath(); c.ellipse(0, 0, 34 * U2, 8 * U2, 0, 0, 7); c.fill(); c.restore()
		var rv = maxf(0.0, minf(1.0, (k2 - 0.3) / 1.4)); U["river"] = rv
		if rv > 0:
			c.save(); c.lineCap = "round"; c.lineJoin = "round"; var n = 60; c.beginPath(); c.moveTo(bxx + 20 * U2, byy + 10 * U2)
			var j = 0
			while j <= n * rv:
				var ap = tf_at(Tf, ln * j / n); var xy = tf_P(Tf, ap[0], ap[1]); c.lineTo(xy[0] + sin(j * 0.7 + t * 2) * 6 * U2, xy[1]); j += 1
			c.strokeStyle = "rgba(200,130,50,0.55)"; c.lineWidth = 46 * U2; c.stroke(); c.strokeStyle = "rgba(255,220,160,0.35)"; c.lineWidth = 14 * U2; c.stroke(); c.restore()
			for jj in 14:
				var ap = tf_at(Tf, ln * ((jj / 14.0) * rv)); var xy = tf_P(Tf, ap[0], ap[1]); var x = xy[0]; var y = xy[1]; var rr = fmod(t * 0.6 + jj * 0.13, 1.0)
				c.strokeStyle = "rgba(255,240,220," + J.str(0.5 * (1 - rr)) + ")"; c.lineWidth = 2; c.beginPath(); c.moveTo(x, y - rr * 40 * U2); c.quadraticCurveTo(x + 8 * U2, y - rr * 40 * U2 - 10 * U2, x, y - rr * 40 * U2 - 20 * U2); c.stroke()
		for w in J.iter(_or(J.gp(U, "vic"), [])):
			if not tf_alive(Tf, w) or J.t(J.gp(w, "_river")): continue
			var near = false; var p2 = tf_wp(Tf, w); var j = 0
			while j <= 60 * rv:
				if tf_dist(tf_at(Tf, ln * j / 60.0), p2) < 70 * PX: near = true; break
				j += 2
			if near:
				w["_river"] = 1.0; w["spin"] = 2.2; w["amnesia"] = 10.0; tf_act(Tf, w, "idle", 2.2, null); tf_hit(Tf, w, BD * 5, {"force": true})
				w["say"] = {"s": pick([T("我……我係邊個？", "我……我是誰？"), T("我要去邊度？", "我要去哪？"), T("呢度係邊？", "這是哪裡？")]), "t": 2.0}
				_later(2200.0, func(): w["back"] = J.num(D.CELL) * 2.5)
		return true
	if k == "toyol":
		var k2 = ut - at; var vic = J.iter(_or(J.gp(U, "vic"), [])); var gx = cx - vw / 2 + vw * minf(1.2, k2 / 1.0)
		if k2 < 1.2:
			c.strokeStyle = "rgba(230,230,210,0.5)"; c.lineWidth = 2
			for j in 22:
				var yy = cy - vh / 2 + (j / 22.0) * vh; var len = 60 + (j * 37 % 80); c.beginPath(); c.moveTo(gx - len * U2 - (j * 23 % 50), yy); c.quadraticCurveTo(gx - len * U2 * 0.5, yy - 8, gx - (j * 23 % 50), yy); c.stroke()
		for j in vic.size():
			var w = vic[j]
			if J.t(J.gp(w, "gone")): continue
			var wp = tf_wp(Tf, w); var wxy = tf_P(Tf, wp[0], wp[1]); var wx = wxy[0]; var wy = wxy[1]
			if gx >= wx and not J.t(J.gp(w, "_gust")):
				w["_gust"] = 1.0; tf_act(Tf, w, "startle", 1.2, null); w["say"] = {"s": pick([T("我部電話呢？", "我的手機呢？"), T("個袋飛咗！", "包包飛走了！"), T("我串魚蛋！", "我的魚蛋！")]), "t": 1.4}
				if not J.t(J.gp(w, "el")): _walAdd(Tf, 4.0)
			if J.t(J.gp(w, "_gust")):
				var e = minf(1.0, (k2 - (wx - (cx - vw / 2)) / vw) / 0.8)
				if e < 1:
					var ix = wx + e * vw * 0.4; var iy = wy - bh * 0.08 - sin(e * PI) * 50 * U2; var kd = j % 4
					c.save(); c.translate(ix, iy); c.rotate(e * 8)
					if kd == 0: c.fillStyle = "#222"; c.fillRect(-4 * U2, -7 * U2, 8 * U2, 14 * U2); c.fillStyle = "#7cc8ff"; c.fillRect(-3 * U2, -5 * U2, 6 * U2, 9 * U2)
					elif kd == 1: c.fillStyle = "#a0522d"; c.fillRect(-8 * U2, -5 * U2, 16 * U2, 11 * U2); c.strokeStyle = "#5a2a10"; c.lineWidth = 2; c.beginPath(); c.arc(0, -5 * U2, 5 * U2, 3.14, 0); c.stroke()
					elif kd == 2:
						c.strokeStyle = "#8a6a3a"; c.lineWidth = 1.5; c.beginPath(); c.moveTo(-9 * U2, 0); c.lineTo(9 * U2, 0); c.stroke(); c.fillStyle = "#f0d070"
						for q2 in 3: c.beginPath(); c.arc(-5 * U2 + q2 * 5 * U2, 0, 3 * U2, 0, 7); c.fill()
					else: c.fillStyle = "#7fae6a"; c.fillRect(-9 * U2, -4 * U2, 18 * U2, 8 * U2)
					c.restore()
		for j in 3:
			var e = minf(1.0, k2 / 1.2); var x = cx - vw / 2 + vw * e + (j - 1) * 30 * U2; var y = cy + (j - 1) * vh * 0.2
			stDC(c, "toyol", x, y, bh * 0.06 / 46, {"t": t + j, "walk": true, "pose": "move", "alpha": 0.9, "shadow": false})
		if k2 > 1.4:
			var e = minf(1.0, (k2 - 1.4) / 0.6)
			for j in 30:
				var a0 = j * 0.7; var rr = e * vh * 0.4 * ((j * 13 % 10) / 10.0 + 0.3); var x = cx + cos(a0) * rr; var y = cy + sin(a0) * rr * 0.7 - sin(e * PI) * 40 * U2
				c.fillStyle = "#ffd45a"; c.strokeStyle = "#7a4a10"; c.lineWidth = 1; c.beginPath(); c.ellipse(x, y, 5 * U2 * absf(cos(t * 6 + j)) + 1.5, 5 * U2, 0, 0, 7); c.fill(); c.stroke()
			if not J.t(J.gp(U, "coinDone")):
				U["coinDone"] = 1.0; tf_cap(Tf, T("撒錢喇！", "撒錢啦！"), (cx - bx) / bw, (cy - by) / bh - 0.2, {"style": "shake", "col": "#ffe08a", "size": 20.0, "font": "sans-serif"})
				for w in vic:
					if not tf_alive(Tf, w): continue
					var p2 = tf_wp(Tf, w); tf_addTrace(Tf, "coins", p2[0], p2[1], 90.0, 6.0, {"by": "toyol"}); tf_act(Tf, w, "cower", 3.0, null); w["target"] = 6.0; tf_hit(Tf, w, BD * 4, {"force": true}); w["say"] = null
		return true
	if k == "n30_yukionna":
		var g = c.createRadialGradient(cx, cy, vh * 0.1, cx, cy, vh * 0.8); g.addColorStop(0, "rgba(200,235,255,0.1)"); g.addColorStop(1, "rgba(220,245,255," + J.str(0.55 * minf(1.0, q * 2)) + ")"); c.fillStyle = g; c.fillRect(cx - vw / 2, cy - vh / 2, vw, vh)
		for j in 40:
			var xx = cx - vw / 2 + ((j * 53) % 100) / 100.0 * vw; var yy = cy - vh / 2 + fmod(t * 0.2 + j * 0.037, 1.0) * vh; c.fillStyle = "rgba(255,255,255,0.85)"; c.beginPath(); c.arc(xx, yy, 2.2, 0, 7); c.fill()
		return true
	if k == "n30_qionggui" or k == "n30_taozhai" or k == "n30_guhangui":
		for j in 26:
			var xx = cx - vw / 2 + ((j * 37) % 100) / 100.0 * vw; var yy = cy - vh / 2 + fmod(q * 1.2 + j * 0.041, 1.1) * vh
			c.save(); c.translate(xx, yy); c.rotate(t * 3 + j)
			if k == "n30_taozhai": c.fillStyle = "#f1e4c8"; c.fillRect(-9, -12, 18, 24); c.fillStyle = "#b01010"; c.font = "900 10px sans-serif"; c.textAlign = "center"; c.fillText("債", 0, 4)
			elif k == "n30_qionggui": c.fillStyle = "#7fae6a" if j % 2 else "#d8b450"; c.fillRect(-12, -5, 24, 10)
			else: c.fillStyle = "#ffd45a"; c.beginPath(); c.ellipse(0, 0, 6 * absf(cos(t * 5 + j)) + 1, 6, 0, 0, 7); c.fill()
			c.restore()
		return true
	if k == "laojiang":
		var e0 = minf(1.0, (ut - at) / 2.0)
		for j in 6:
			var e = e0 - j * 0.05
			if e <= 0 or e >= 1: continue
			var pos = tf_at(Tf, e * J.num(Tf.len)); var xy = tf_P(Tf, pos[0], pos[1]); var hop = absf(sin(e * PI * 12))
			for w in J.iter(J.gp(Tf, "walkers")):
				if tf_alive(Tf, w) and tf_dist(tf_wp(Tf, w), pos) < 0.09:
					if J.num(J.gp(w, "breath")) > 0: continue
					tf_hit(Tf, w, w.max, {"force": true})
			stDC(c, "laojiang", xy[0], xy[1] - hop * 30, bh * 0.1 / 58, {"t": t + j * 0.1, "walk": true, "pose": "move", "alpha": 0.95 - j * 0.08, "flip": false, "shadow": false})
		return true
	return false
const TF_4T := {"drawProc": 3, "drawObsShape": 8, "drawUltScene": 0, "drawMouth": 3, "drawUlt": 0, "drawUltNew": 2}
static func _m(f: Callable, n: int) -> Callable:
	# 包成 JS 方法：f(this, a0, a1…)；參數唔夠補 null
	return func(this_, a: Array):
		var args = [this_]
		for i in n: args.append(a[i] if i < a.size() else null)
		return f.callv(args)
const TF_4A := {"P": 2, "buildPath": 0, "at": 1, "mkRoute": 2, "wp": 2, "camStep": 0, "zFit": 0, "camClamp": 0, "toScreen": 2, "toScene": 2, "focusOn": 2,
	"upCost": 1, "stats": 3, "fixPosts": 0, "lvCap": 0, "incomeCap": 0, "mod": 0, "unit": 0, "build": 0, "rect": 1, "rdist": 2, "wseg": 1, "runPos": 1, "alive": 1, "staffMul": 1, "devK": 1}
static func turf_methods(group: Dictionary) -> Dictionary:
	var out = {}
	for k in group: out[k] = _m(Callable(load("res://native/street.gd"), "tf_" + k), group[k])
	out.erase("dist")
	return out
static func tf_install(Tf, group: Dictionary) -> void:
	var M = turf_methods(group)
	for k in M: J.sp(Tf, k, M[k])
	if group == TF_4A: J.sp(Tf, "dist", func(_this, a): return tf_dist(J.arg(a, 0), J.arg(a, 1)))

const TF_ALL := ["TF_4A", "TF_4B", "TF_4C", "TF_4D", "TF_4E", "TF_4F", "TF_4G", "TF_4H", "TF_4I", "TF_4J", "TF_4K", "TF_4L", "TF_4M", "TF_4N", "TF_4O", "TF_4P", "TF_4Q", "TF_4R", "TF_4S", "TF_4T"]
static func tf_groups() -> Array:
	var S = load("res://native/street.gd"); var out = []
	for n in TF_ALL: out.append(S.get(n))
	return out
# 第五段：Turf 物件本身原生（欄位＋ULT／SPECIAL／SKILL／LORE／ULTT 數據由 street.json 讀）
static func mk_turf() -> Dictionary:
	var Tf = {"on": false, "def": null, "sd": null, "cv": null, "c": null, "raf": 0.0, "last": 0.0, "walkers": [], "fx": [], "shots": [], "spawn": 0.0, "crewT": 0.0, "len": 0.0, "segs": [], "box": null, "cds": [], "rateAcc": 0.0, "rateT": 0.0}
	for k in D.TURF: Tf[k] = D.TURF[k].duplicate(true)
	for g in tf_groups(): tf_install(Tf, g)
	return Tf

func run(_env) -> void:
	J.G["__stDC"] = func(_t, a): stDC(J.arg(a, 0), J.arg(a, 1), J.arg(a, 2), J.arg(a, 3), J.arg(a, 4), J.arg(a, 5)); return null
	J.G["CrUI"] = mk_crui()
	J.G["DevFx"] = mk_devfx()
	load_data()
	SQ = mk_street(mk_turf())
	J.G["Street"] = SQ
	if J.G.get("window") != null and J.gp(J.G.window, "Street") != null: J.sp(J.G.window, "Street", SQ)
	# 原作：開機 4 秒補計一次發展收入，之後每分鐘計一次
	J.F_setTimeout([func(_t, _a): devTick(true); return null, 4000.0])
	J.F_setInterval([func(_t, _a): devTick(false); return null, 60000.0])
