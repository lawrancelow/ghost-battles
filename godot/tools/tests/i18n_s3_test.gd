# [i18n s3] 第三階段前清理驗收：
#  1) 句型模板（拼接句／printf 句）匹配：DB._tl_tpl
#  2) 頂欄、底欄、任務掣自動縮字：外語＋偽語言（+60%）唔爆框（每個登記咗嘅掣／字：顯示闊度 ≤ 可用闊度，或已截短加「…」）
#  3) 截圖：頂欄＋底欄
# 環境：GB_LANG、GB_PSEUDO=1、SHOT_TAG
extends RefCounted
var bad := 0
var rows := 0
var OUT := "/home/claude/docs/shots/i18n_s3prep"
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[s3]   %-48s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])

func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	var lg = str(DB.ui_lang)
	var TAG = OS.get_environment("SHOT_TAG") if OS.has_environment("SHOT_TAG") else lg
	print("[s3] 語言 ", lg, " 偽語言 ", DB.pseudo, " tag ", TAG)
	await t.get_tree().create_timer(1.0).timeout
	# ---- 1) 模板 ----
	if DB.tl_on and not DB.pseudo:
		var saveTL = DB.TL.duplicate(); var saveP = DB.TLP.duplicate()
		DB.TLP = {"好評 {0}/{1}": "R {0}/{1}", "把{0}從{1}趕走了！": "Drove {0} out of {1}!", "第 {0} 晚。23:00。水開始漲。": "Night {0}. 23:00. The water rises.", "{0}／50 米　{1} 秒": "{0}/50 m {1}s"}
		DB.TL["樹妖"] = "Tree Demon"
		DB._tpl_build(); DB._tlc.clear()
		_chk("printf 句：好評 12/30", str(DB.N("好評 12/30")) == "R 12/30", DB.N("好評 12/30"))
		_chk("拼接句＋變數再查表", str(DB.N("把樹妖從甘榜趕走了！")) == "Drove Tree Demon out of 甘榜!", DB.N("把樹妖從甘榜趕走了！"))
		_chk("句首變數", str(DB.N("30／50 米　12 秒")) == "30/50 m 12s", DB.N("30／50 米　12 秒"))
		_chk("唔啱句型唔會亂套", str(DB.N("好評滿分")) == "好評滿分", DB.N("好評滿分"))
		_chk("Label 自動翻譯都經模板", str(DB.tr_ui("第 3 晚。23:00。水開始漲。")) == "Night 3. 23:00. The water rises.", DB.tr_ui("第 3 晚。23:00。水開始漲。"))
		var t0 = Time.get_ticks_usec()
		for i in 2000: DB._tl_tpl("完全唔存在嘅一句話 %d" % i, false, 0)
		var us = (Time.get_ticks_usec() - t0) / 2000.0
		_chk("查唔中模板嘅代價 < 200µs/句（%.1f µs）" % us, us < 200.0)
		DB.TL = saveTL; DB.TLP = saveP; DB._tpl_build(); DB._tlc.clear()
	# ---- 2) 自動縮字 ----
	var F = t.get_tree().root.get_node_or_null("I18nFit")
	_chk("縮字節點已掛", F != null)
	if F != null:
		await t.get_tree().create_timer(0.6).timeout
		F.refit(); await t.get_tree().process_frame
		var over := []
		for it in F.items:
			var c: Control = it.c
			if not is_instance_valid(c) or not c.is_visible_in_tree(): continue
			var tx: String = c.atr(c.text)
			if tx == "": continue
			var w: float = float(it.w.call()) if it.w is Callable else float(it.w)
			var fz = c.get_theme_font_size("font_size"); var font: Font = c.get_theme_font("font")
			var need := 0.0
			for ln in tx.split("\n"): need = maxf(need, font.get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, fz).x)
			var trimmed = ("text_overrun_behavior" in c) and c.text_overrun_behavior == TextServer.OVERRUN_TRIM_ELLIPSIS
			var ok = need <= w + 0.5 or trimmed
			print("[s3]     %-22s 字號 %d/%d 需 %.0f 可用 %.0f %s" % [tx.replace("\n", "⏎").left(22), fz, it.base, need, w, "截短" if trimmed else ""])
			if fz < int(ceil(it.base * 0.8)): over.append(tx + "（縮過 80%）")
			if not ok: over.append(tx)
			if trimmed and not c.clip_text and not (c.get_parent() is Container) and c.size.x > w + 0.5: over.append(tx + "（截短但框闊）")
		_chk("頂欄／底欄／任務掣唔爆框（%d 個）" % F.items.size(), over.is_empty(), over)
	DirAccess.make_dir_recursive_absolute(OUT)
	await t.get_tree().process_frame; await t.get_tree().process_frame
	var img = t.get_viewport().get_texture().get_image()
	img.save_png("%s/%s_full.png" % [OUT, TAG])
	img.get_region(Rect2i(0, 0, img.get_width(), 120)).save_png("%s/%s_top.png" % [OUT, TAG])
	img.get_region(Rect2i(0, img.get_height() - 90, img.get_width(), 90)).save_png("%s/%s_nav.png" % [OUT, TAG])
	print("[s3] RESULT rows=%d bad=%d" % [rows, bad])
