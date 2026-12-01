# [p87] 真 BGM：村莊按章歌單、戰鬥／打王／嚇人、交叉淡入下一首
extends RefCounted
var ok := 0
var bad := 0
func _chk(n: String, c: bool, info = "") -> void:
	if c: ok += 1
	else: bad += 1
	print("[p87bgm]   %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
func _w(t, s: float): await t.get_tree().create_timer(s).timeout
func all(t) -> void:
	var m = t.get_tree().root.get_node_or_null("Main")
	if m and m.get("title_ov") != null: m._hide_title()
	await _w(t, 0.8)
	var B = Snd.bgm
	_chk("BGM 模組載入", B != null and B.cfg.get("chapters", []).size() == 6)
	var miss = []
	for k in ["chapters", "battle", "boss", "scare"]:
		var L = B.cfg[k]
		var flat = []
		if k == "chapters":
			for c in L: flat.append_array(c)
		else: flat = L
		for id in flat:
			var s = B._stream(str(id))
			if s == null or s.get_length() < 30.0: miss.append(id)
	_chk("37 首曲全部載入得、長過 30 秒", miss.is_empty(), miss)
	var S = J.G.S
	for ch in 6:
		S["cleared"] = {}
		for i in range(1, ch + 1): S.cleared["%d-3" % i] = true
		Snd.mode = ""; Snd.set_mode("village"); await _w(t, 0.3)
		_chk("第 %d 章村莊 BGM 喺歌單" % (ch + 1), B.playing() and (B.cfg.chapters[ch] as Array).has(B.now()), B.now())
	Snd.mode = ""; Snd.set_mode("battle"); await _w(t, 0.3)
	_chk("戰鬥 BGM", B.playing() and B.now().begins_with("battlebgm"), B.now())
	Snd.mode = ""; Snd.set_mode("boss"); await _w(t, 0.3)
	_chk("打王 BGM", B.playing() and B.now().begins_with("bossbgm"), B.now())
	Snd.mode = ""; Snd.set_mode("scare"); await _w(t, 0.3)
	_chk("嚇人 BGM", B.playing() and (B.cfg.scare as Array).has(B.now()), B.now())
	# 播完交叉淡入：跳到尾
	Snd.mode = ""; Snd.set_mode("village"); await _w(t, 0.5)
	var first = B.now()
	B._cur.seek(B._cur.stream.get_length() - 1.0); await _w(t, 1.5)
	_chk("一首播完自動換下一首（唔重複）", B.playing() and B.now() != first, [first, B.now()])
	Snd.set_mode("story"); await _w(t, 1.6)
	_chk("劇情模式：BGM 停（用合成氛圍）", not B.playing())
	print("[p87bgm] RESULT ok=%d bad=%d" % [ok, bad])
