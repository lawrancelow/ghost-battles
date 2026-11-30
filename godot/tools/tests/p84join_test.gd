# [p84] 加入片段全量檢查：data/ghost_join.json 每一隻鬼
#   1. 播唔播得（冇骨架／冇圖嘅記低原因，唔算錯）
#   2. 逐句字幕：唔可以空、字幕框唔可以出畫面底、唔可以高過 150px（太多字）
#   3. 鬼有冇畫出嚟：字幕出第一句嗰刻截圖，數舞台範圍內非背景像素
#   4. 片段長度 6–12 秒（冇 beats 嘅用預設）
#   截圖：/home/claude/docs/shots/p84/join_<m|f>/<鬼>.png
# 用法：ed56.sh <godot> p84j res://tools/tests/p84join_test.gd all 2400（OB_FEM=1 女主）
extends RefCounted
const JC = preload("res://game/join/join_clip.gd")
var bad := 0
var rows := 0
var skipped := []
var stills := []
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1; print("[p84j]   %-40s <<< 唔對 %s" % [n, str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout

func all(t) -> void:
	for i in 60:
		var m0 = t.get_tree().root.get_node_or_null("Main")
		if m0 and m0.get("loading") == null and J.G.get("S") is Dictionary: break
		await _w(t, 0.5)
	var m = t.get_tree().root.get_node_or_null("Main")
	if m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.5)
	var S = J.G.S
	var fem = OS.get_environment("OB_FEM") == "1"
	if fem: S.hero = {"sex": "f", "name": "阿慧", "full": "陳嘉慧", "en": "", "set": true}
	var tag = "f" if fem else "m"
	var SH = "/home/claude/docs/shots/p84/join_%s/" % tag
	DirAccess.make_dir_recursive_absolute(SH)
	for i in 10:
		var st = m.get("story")
		if st and st.get("cur") != null: st.skip_scene()
		await _w(t, 0.2)
	var tbl = JSON.parse_string(FileAccess.get_file_as_string(JC.PATH))
	var keys = []
	for k in tbl: if k != "_doc": keys.append(k)
	keys.sort()
	print("[p84j] 表內 %d 隻" % keys.size())
	var vs = t.get_viewport().get_visible_rect().size
	for k in keys:
		if not (S.get("seen") is Dictionary): S["seen"] = {}
		S.seen.erase("join_" + k)
		var sid = JC.scene_id(k)
		_chk(k + " 有劇本", sid != "", sid)
		if fem and DB.D.SCENES.has(sid.trim_suffix("_f") + "_f"): _chk(k + " 女主用 _f", sid.ends_with("_f"), sid)
		if not JC.should(k):
			var why = "冇圖" if not JC.still_ok(k) else "其他"
			skipped.append("%s(%s)" % [k, why]); continue
		if JC.still(k): stills.append(k)
		var ok = JC.play(k)
		_chk(k + " 播到", ok)
		if not ok: continue
		await t.get_tree().process_frame
		var cl = m.get_node_or_null("JoinClip")
		var v = cl.get_child(0) if cl else null
		if v == null: _chk(k + " 有畫面", false); continue
		var d = v.dur()
		_chk(k + " 長度 6–12 秒", d >= 5.9 and d <= 12.5, d)
		# 逐句
		var shot_done = false
		for i in v.L.size():
			var bt = -1.0
			for b in v.beats: if str(b.do) == "line" and int(b.i) == i: bt = float(b.t)
			if bt < 0: _chk("%s 第 %d 句有拍子" % [k, i], false); continue
			v.t = bt + 0.05; v._sync_line(); v.actor.queue_redraw()
			await t.get_tree().process_frame; await t.get_tree().process_frame
			_chk("%s 第 %d 句字幕" % [k, i], v.sub.visible and str(v.sub_txt.get_parsed_text()).strip_edges() != "", v.sub_txt.text)
			var bot = v.sub.position.y + v.sub.size.y
			_chk("%s 第 %d 句字幕框入畫" % [k, i], bot <= vs.y + 1 and v.sub.size.y <= 150, "%.0f/%.0f h=%.0f" % [bot, vs.y, v.sub.size.y])
			if not shot_done and v.t > 1.7:
				await RenderingServer.frame_post_draw
				var img = t.get_viewport().get_texture().get_image()
				img.save_png(SH + k + ".png"); shot_done = true
				# 舞台範圍：腳底以上 300px，數同四角背景色差好遠嘅像素
				var foot = v._off.y + v.FOOT * v._sc
				var x0 = int(v._off.x); var x1 = int(v._off.x + v.W * v._sc); var y0 = int(maxf(0, foot - 300 * v._sc)); var y1 = int(foot)
				var cnt = 0
				for yy in range(y0, y1, 3):
					for xx in range(x0, x1, 3):
						var c = img.get_pixel(xx, yy)
						if c.s > 0.12 or c.v > 0.55: cnt += 1
				_chk(k + " 鬼有畫出嚟", cnt > 60, cnt)
		if not shot_done:
			v.t = 2.0; v._sync_line(); v.actor.queue_redraw()
			await RenderingServer.frame_post_draw
			t.get_viewport().get_texture().get_image().save_png(SH + k + ".png")
		v.end_clip()
		await t.get_tree().process_frame
		_chk(k + " 片段收得返", m.get_node_or_null("JoinClip") == null or not is_instance_valid(m.get_node_or_null("JoinClip")))
		await _w(t, 0.05)
	print("[p84j] 唔播（冇骨架／冇圖，照舊直接加入）%d：%s" % [skipped.size(), ", ".join(skipped)])
	print("[p84j] 立繪整身演出 %d 隻" % stills.size())
	print("[p84j] RESULT ok=%d bad=%d" % [rows - bad, bad])
