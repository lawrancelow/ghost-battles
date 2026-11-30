# [p79] 竹篙鬼一對長腳（老闆 17:46 用 ChatGPT 生成、去底切左右兩張：galah_leg_l／galah_leg_r）
#   每張分兩段：膝頭以上（0..SPLIT）只拉長；膝頭＋小腿＋腳掌（SPLIT..底）照比例，唔變形
#   draw()：cx＝兩腳中間、foot＝腳底 y、top＝腳頂 y（通常喺畫面外）、w＝單腳闊度（px）

# [p80] 老闆 19:03：換做 KS08 竹竿鬼（ChatGPT 重新生成：啡色闊腳褲＋舊皮鞋），圖約 1492 高
const SPLIT := 1050.0   # 原圖褲腳摺位以上切位：以上只拉長，以下（褲腳摺＋皮鞋）照比例
const LEGW := 160.0     # 原圖單腳褲管闊度（px）
const BODY := "galah_ks08"   # [p80] 正常高度全身（KS08 竹竿鬼：蠟染短袖恤衫、插袋、垂頭）
const HEAD := Rect2(115, 0, 230, 230)   # 對白頭像裁位（全身圖座標）
const KEYS := ["galah_leg_l", "galah_leg_r"]

static func ok() -> bool:
	return Spr.ok(KEYS[0]) and Spr.ok(KEYS[1]) and Spr.get_tex(KEYS[0]) != null and Spr.get_tex(KEYS[1]) != null

static func draw(ctx, cx: float, foot: float, top: float, w: float, alpha := 1.0, t := 0.0, gap := -1.0) -> void:
	if not ok(): return
	ctx.save(); ctx.globalAlpha = ctx.globalAlpha * alpha
	var g = gap if gap >= 0.0 else w * 2.0
	for i in 2:
		var img = Spr.get_tex(KEYS[i]); var iw = float(img.get_width()); var ih = float(img.get_height())
		var s = w / LEGW   # w＝單腳腳身闊度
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

# [p80] 正常高度全身圖（插曲縮返正常、加入片段縮細之後）：cx＝中線、foot＝腳底、hgt＝全身高度（px）
static func body_ok() -> bool:
	return Spr.ok(BODY) and Spr.get_tex(BODY) != null
static func body(ctx, cx: float, foot: float, hgt: float, alpha := 1.0, t := 0.0) -> void:
	if not body_ok(): return
	var img = Spr.get_tex(BODY); var iw = float(img.get_width()); var ih = float(img.get_height())
	var s = hgt / ih; var bw = iw * s
	ctx.save(); ctx.globalAlpha = ctx.globalAlpha * alpha
	var sway = sin(t * 0.9) * 0.012   # 懶懶哋輕輕擺
	ctx.translate(cx, foot); ctx.rotate(sway)
	ctx.drawImage(img, -bw * 0.5, -hgt, bw, hgt)
	ctx.restore()
static func head_region() -> Array:
	if not body_ok(): return []
	return [Spr.get_tex(BODY), HEAD]
