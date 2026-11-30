# [p79] 竹篙鬼一對長腳（老闆 17:46 用 ChatGPT 生成、去底切左右兩張：galah_leg_l／galah_leg_r）
#   每張分兩段：膝頭以上（0..SPLIT）只拉長；膝頭＋小腿＋腳掌（SPLIT..底）照比例，唔變形
#   draw()：cx＝兩腳中間、foot＝腳底 y、top＝腳頂 y（通常喺畫面外）、w＝單腳闊度（px）

const SPLIT := 520.0   # 原圖膝頭以上切位（膝頭約喺 570）
const KEYS := ["galah_leg_l", "galah_leg_r"]

static func ok() -> bool:
	return Spr.ok(KEYS[0]) and Spr.ok(KEYS[1]) and Spr.get_tex(KEYS[0]) != null and Spr.get_tex(KEYS[1]) != null

static func draw(ctx, cx: float, foot: float, top: float, w: float, alpha := 1.0, t := 0.0, gap := -1.0) -> void:
	if not ok(): return
	ctx.save(); ctx.globalAlpha = ctx.globalAlpha * alpha
	var g = gap if gap >= 0.0 else w * 3.2
	for i in 2:
		var img = Spr.get_tex(KEYS[i]); var iw = float(img.get_width()); var ih = float(img.get_height())
		var s = w / 45.0   # w＝單腳腳身闊度；原圖腳身約 45px 闊
		var lw = iw * s; var lh = (ih - SPLIT) * s
		var side = -1.0 if i == 0 else 1.0
		var sway = sin(t * 0.9 + side) * w * 0.05
		var x = cx + side * g * 0.5 - lw * 0.5
		var knee = foot - lh
		ctx.drawImage(img, 0.0, SPLIT, iw, ih - SPLIT, x, knee, lw, lh)
		if knee > top:
			ctx.save(); ctx.translate(x + lw * 0.5, knee); ctx.rotate(sway / maxf(1.0, knee - top))
			ctx.drawImage(img, 0.0, 0.0, iw, SPLIT, -lw * 0.5, top - knee, lw, knee - top + 1.0)
			ctx.restore()
	ctx.restore()
