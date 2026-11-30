# [p77] 紙紮輝劇情立繪分件動畫（老闆選用 r11_hui_rig）：撥算珠、瞇眼笑、眨眼
# 件同座標：data/hui_rig.json（以 npc_hui 立繪 311×600 為單位，腳底中間為原點）；圖：assets/spr/hui_rig_*.webp
static var D = null
static func ok() -> bool:
	if D == null:
		var f = FileAccess.get_file_as_string("res://data/hui_rig.json")
		D = JSON.parse_string(f) if f != "" else {}
	if not (D is Dictionary) or not D.has("parts"): return false
	for p in D.parts:
		if not Spr.ok(str(p.k)): return false
		if str(p.alt) != "" and not Spr.ok(str(p.alt)): return false
	return true

# 時間 t（秒）→ 算珠位移（立繪單位）、眼睛用唔用瞇眼圖
static func bead_off(i: int, t: float) -> float:
	var P := 2.4
	var c := floori(t / P); var ph := t - c * P
	var hit := (c % 5 == i) or (c % 2 == 0 and (c + 2) % 5 == i)
	if not hit: return 0.0
	var e := 0.0
	if ph < 0.08: e = ph / 0.08
	elif ph < 0.78: e = 1.0
	elif ph < 0.88: e = 1.0 - (ph - 0.78) / 0.1
	var dist := 8.0 * 600.0 / 1380.0
	if D.get("dist") is Array and D.dist.size() >= 2: dist = (float(D.dist[0]) + float(D.dist[1])) * 0.5
	return e * dist
static func squint(t: float) -> bool:
	var sq := fmod(t, 6.1) < 0.8          # 瞇眼笑（奸商笑）
	var bl := fmod(t + 1.3, 3.3) < 0.12   # 眨眼（借瞇眼圖）
	return sq or bl

# 畫：x,y＝腳底；H＝立繪高度（px）
static func draw(ctx: Ctx, x: float, y: float, H: float, flip: bool, t: float) -> void:
	var k := H / 600.0; var w := float(D.w)
	var sy := 1.0 + sin(t * 2.2) * 0.02; var sx := 1.0 - (sy - 1.0) * 0.5
	var ax: Array = D.get("axis", [0.33, 0.94])
	var bi := 0
	ctx.save(); ctx.translate(x, y)
	if flip: ctx.scale(-1, 1)
	ctx.scale(sx, sy)
	for p in D.parts:
		var key := str(p.k)
		var px := float(p.x) - w * 0.5; var py := float(p.y) - 600.0
		if str(p.id).begins_with("b") and int(p.get("dir", 0)) != 0:
			var d := bead_off(bi, t) * float(p.dir); bi += 1
			px += float(ax[0]) * d; py += float(ax[1]) * d
		if str(p.alt) != "" and squint(t): key = str(p.alt)
		var img = Spr.get_tex(key)
		if img == null: continue
		ctx.drawImage(img, px * k, py * k, float(p.w) * k, float(p.h) * k)
	ctx.restore()
