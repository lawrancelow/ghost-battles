# [p63] 老闆揀 r9：鬼怪出框導航、化寶爐手繪爐火、一疊冥幣、通用紙紮盒
extends RefCounted
const SH := "/home/claude/docs/shots/p63/"
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[p63]   %-44s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _shot(t, n: String) -> void:
	await RenderingServer.frame_post_draw
	t.get_viewport().get_texture().get_image().save_png(SH + n + ".png")
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await t.get_tree().create_timer(0.6).timeout
	_chk("三張新圖入咗 Spr", Spr.ok("joss_fire") and Spr.ok("joss_early") and Spr.ok("joss_box"))
	var ic: TextureRect = m.nav_btns.roster[1]
	var ov = ic.get_node_or_null("GhostOv")
	_chk("鬼怪格有出框圖層", ov != null and ov.texture != null and ic.texture == null)
	if ov != null:
		var vic: TextureRect = m.nav_btns.village[1]
		var vt = vic.texture; var vk = minf(vic.size.x / vt.get_width(), vic.size.y / vt.get_height())
		var fh = ov.size.y * m.NAV_GHOST_FRAME.size.y
		_chk("鬼怪框高 = 村子框高（±1px）", absf(fh - vt.get_height() * vk) <= 1.0, [fh, vt.get_height() * vk])
		var lb: Label = m.nav_btns.roster[2]
		_chk("字喺圖層之後畫（唔會被遮）", lb.get_index() > ic.get_index())
	await _shot(t, "nav_village_tab")
	m._nav_on("roster"); await t.get_tree().create_timer(0.3).timeout
	_chk("選中：出框圖換成紅底版", ov != null and str(ov.texture.resource_path).ends_with("nav_ghost_on.webp"), ov.texture.resource_path if ov else "")
	await _shot(t, "nav_roster_tab")
	var seen := {}
	for i in 20:
		m._ob_nav_gray(); await t.get_tree().process_frame
		seen[str(m.nav_btns.roster[0].modulate) + str(ov.texture)] = true
	_chk("鬼怪格唔閃（20 幀一致）", seen.size() == 1)
	m._nav_on("village")
	var JU = load("res://game/joss/joss_ui.gd")
	var rw = [{"k": "coins", "n": 84.0, "label": "冥幣 +84", "icon": load("res://ui/res_icon.gd").path("coins")}]
	var cases = [["early", {"item": "一疊冥幣", "shape": "box", "art": "joss_early"}], ["letter_art", {"item": "紙紮信箱", "shape": "box", "art": "joss_ma00"}], ["generic_house", {"item": "紙紮大屋", "shape": "house", "art": ""}]]
	for cs in cases:
		var r = {"ok": true, "sender": "媽", "text": "豆花：媽不知道你在下面有沒有錢用，先燒一些給你。不夠就閃一下燈。——媽", "rw": rw, "more": 1}
		r.merge(cs[1], true)
		var u = JU.Unbox.new(); u.name = "JossUnbox"; m.add_child(u); u.setup(r)
		await t.get_tree().create_timer(3.2).timeout
		await _shot(t, "unbox_" + cs[0])
		var c = u._center()
		_chk("%s：名牌喺物品上面、爐火底喺卡頂" % cs[0], c.y + u.PLATE_DY + 26 <= c.y + u.ITEM_DY - 50 and u.FIRE_BOTTOM <= 116.0)
		u.queue_free(); await t.get_tree().process_frame
	print("[p63] RESULT ok=%d bad=%d" % [rows - bad, bad])
