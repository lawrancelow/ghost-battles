# [p59] 便條插圖實機截圖（男主 op2_arrive／女主 opf2_arrive 便條嗰句）＋驗只得一層字
# 用法：edtest.sh <godot目錄> p59note res://tools/tests/p59_noteshot_test.gd all 600
extends "res://tools/tests/kpi_cg_test.gd"

const SHN := "/tmp/p59note/"

func _p(m): print("[p59note] ", m)

func all(t) -> void:
	var m = await _boot(t)
	DirAccess.make_dir_recursive_absolute(SHN)
	var st = m.get("story")
	for pr in [["m", "op2_arrive"], ["f", "opf2_arrive"]]:
		var h0 = _sex(pr[0])
		st.queue(pr[1])
		await _f(t, 3)
		var g = 0; var got = false
		while st.cur != null and g < 80:
			g += 1
			if st.typing: st.advance(); await _f(t, 2)
			if st.cg != null and is_instance_valid(st.cg) and st.cg.visible and st.cg.cur_key == "cg_note" and not got:
				got = true
				await _w(t, 1.4)
				var labels = 0; var plq = 0
				for c in st.cg.layer.get_children():
					if c is Label and c.name != "RvBadge": labels += 1
					if c is Polygon2D: plq += 1
				_chk("%s 便條：只得一層字（舊疊字 %d、便條 %d）" % [pr[0], labels, plq], labels == 0 and plq == 1)
				await RenderingServer.frame_post_draw
				t.get_viewport().get_texture().get_image().save_png(SHN + "note_%s.png" % pr[0])
			st.advance(); await _f(t, 2)
		_chk("%s：播到便條句" % pr[0], got)
		J.G.S["hero"] = h0
	_p("RESULT ok=%d bad=%d" % [ok, bad])
