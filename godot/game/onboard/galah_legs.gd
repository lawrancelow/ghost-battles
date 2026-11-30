# [p81] 竹篙鬼（老闆 19:36 定：KS08 竹竿鬼＋馬來紗籠；ChatGPT 生成）
#   竹腳圖 galah_bamboo_legs：一張圖兩條腳（頂部露少少紗籠下擺），分三段畫：
#     0..HEM 紗籠下擺：照比例、貼喺腳頂；HEM..SPLIT 大髀：只拉長；SPLIT..底 竹節膝頭＋小腿＋拖鞋：照比例唔變形
#   全身圖 galah_sarong：縮返正常高度對話、加入片段尾段、對白頭像都用呢張
#   draw()：cx＝兩腳中間、foot＝腳底 y、top＝腳頂 y（通常喺畫面外）、w＝單腳小腿闊度（px）

const LEGS := "galah_bamboo_legs"
const HEM := 75.0       # 紗籠下擺底
const SPLIT := 300.0    # 竹節膝頭以上切位
const LEGW := 75.0      # 原圖小腿闊度（px）
const BODY := "galah_sarong"
const HEAD := Rect2(85, 0, 250, 250)   # 對白頭像裁位（全身圖座標）

static func ok() -> bool:
	return Spr.ok(LEGS) and Spr.get_tex(LEGS) != null

static func draw(ctx, cx: float, foot: float, top: float, w: float, alpha := 1.0, t := 0.0, _gap := -1.0) -> void:
	if not ok(): return
	var img = Spr.get_tex(LEGS); var iw = float(img.get_width()); var ih = float(img.get_height())
	var s = w / LEGW
	var lw = iw * s; var lh = (ih - SPLIT) * s; var hh = HEM * s
	var sway = sin(t * 0.9) * w * 0.05
	ctx.save(); ctx.globalAlpha = ctx.globalAlpha * alpha
	var x = cx - lw * 0.5
	var knee = foot - lh
	ctx.drawImage(img, 0.0, SPLIT, iw, ih - SPLIT, x, knee, lw, lh)
	var thigh_top = minf(top + hh, knee)
	ctx.save(); ctx.translate(cx, knee); ctx.rotate(sway / maxf(1.0, knee - top))
	ctx.drawImage(img, 0.0, HEM, iw, SPLIT - HEM, -lw * 0.5, thigh_top - knee, lw, knee - thigh_top + 1.0)
	ctx.drawImage(img, 0.0, 0.0, iw, HEM, -lw * 0.5, thigh_top - knee - hh + 1.0, lw, hh)
	ctx.restore()
	ctx.restore()

# 正常高度全身圖：cx＝中線、foot＝腳底、hgt＝全身高度（px）
static func body_ok() -> bool:
	return Spr.ok(BODY) and Spr.get_tex(BODY) != null
static func body(ctx, cx: float, foot: float, hgt: float, alpha := 1.0, t := 0.0) -> void:
	if not body_ok(): return
	var img = Spr.get_tex(BODY); var iw = float(img.get_width()); var ih = float(img.get_height())
	var s = hgt / ih; var bw = iw * s
	ctx.save(); ctx.globalAlpha = ctx.globalAlpha * alpha
	ctx.translate(cx, foot); ctx.rotate(sin(t * 0.9) * 0.012)   # 懶懶哋輕輕擺
	ctx.drawImage(img, -bw * 0.5, -hgt, bw, hgt)
	ctx.restore()
static func head_region() -> Array:
	if not body_ok(): return []
	return [Spr.get_tex(BODY), HEAD]
