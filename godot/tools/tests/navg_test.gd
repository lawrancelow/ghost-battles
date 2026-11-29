# [navg] 「鬼怪」導航：女鬼明顯爬出框（頭＋上身出框頂、兩手搭框沿）；框對齊、唔遮字、唔閃
extends RefCounted
var bad := 0
var rows := 0
const SH := "/home/claude/docs/shots/navg/"
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[navg]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, name: String) -> void:
	await RenderingServer.frame_post_draw
	var img = t.get_viewport().get_texture().get_image()
	img.save_png(SH + name + ".png")
	var r = img.get_region(Rect2i(0, img.get_height() - 110, img.get_width(), 110))
	r.resize(r.get_width() * 2, r.get_height() * 2, Image.INTERPOLATE_NEAREST)
	r.save_png(SH + name + "_zoom.png")
func all(t) -> void:
	DirAccess.make_dir_recursive_absolute(SH)
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await t.get_tree().create_timer(1.0).timeout
	var tag = OS.get_environment("NAVG_TAG")
	var nb = m.nav_btns
	var ic: TextureRect = nb.roster[1]; var lb: Label = nb.roster[2]
	var ov = ic.get_node_or_null("GhostOv")
	_chk("出框層存在", ov != null)
	for st in ["village", "roster"]:
		m._nav_on(st)
		await t.get_tree().create_timer(0.4).timeout
		var orc: Rect2 = ov.get_global_rect()
		var icr: Rect2 = ic.get_global_rect()
		var lr: Rect2 = lb.get_global_rect()
		_chk("%s：框高＝圖示高（對齊其他四格）" % st, absf(orc.size.y * NAVF().size.y - icr.size.y) < 1.5, [orc, icr])
		_chk("%s：出框頂部（頭）高過圖示頂 ≥ 8px" % st, icr.position.y - orc.position.y >= 8.0, icr.position.y - orc.position.y)
		_chk("%s：圖底唔低過其他四格框底（唔遮字）" % st, orc.end.y <= icr.end.y + 1.0, [orc.end.y, icr.end.y, lr.position.y])
		var vil: Rect2 = nb.village[0].get_global_rect()
		_chk("%s：唔伸入「村子」格太多（≤ 6px）" % st, orc.position.x >= vil.end.x - 6.0, [orc.position.x, vil.end.x])
		var seen := {}
		for i in 15:
			await t.get_tree().process_frame
			seen[str(ov.modulate) + str(ov.texture) + str(ov.position)] = true
		_chk("%s：唔閃（15 幀一致）" % st, seen.size() == 1)
		await _shot(t, "%s_%s" % [tag, st])
	print("[navg] RESULT ok=%d bad=%d" % [rows - bad, bad])
func NAVF() -> Rect2:
	var m = load("res://ui/main.gd")
	return m.NAV_GHOST_FRAME
