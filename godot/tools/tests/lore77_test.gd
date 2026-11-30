# [p77] 民俗修正：舊說法唔可以再出現；新說法要喺遊戲資料度
extends RefCounted
var bad := 0
var rows := 0
func _chk(n: String, c: bool, info = "") -> void:
	rows += 1
	if not c: bad += 1
	print("[lore77] %-40s %s %s" % [n, "OK" if c else "<<< 唔對", str(info)])
const FILES := ["res://data/core.json", "res://data/n30_data.json", "res://data/lang_zh.json", "res://data/market_ops.json",
	"res://data/nat/newghost.json", "res://data/nat/newghost2.json", "res://data/nat/patrol_ghosts.json", "res://data/nat/mv_story.json",
	"res://data/nat/chain.json", "res://data/nat/outpost.json", "res://data/nat/skills2.json", "res://data/nat/data.json", "res://data/nat/chatter_data.json"]
const OLD := ["樹頂食大煙", "食煙斗", "愛抽大煙", "骨灰想返鄉", "執骨返鄉", "喉細如針", "馬來世界", "甲信越", "敲佢隻腳", "六隻蜘蛛腳", "肯洗廁所",
	"答錯就唔放你走", "伸手執檸檬", "屋下的檸檬", "一個檸檬又", "一顆檸檬又", "；檸檬跌咗", "；檸檬掉到", "井水＋檸檬", "我食煙斗"]
func all(_t) -> void:
	var blob := ""
	for f in FILES: blob += FileAccess.get_file_as_string(f)
	for o in OLD: _chk("舊字已清：" + o, blob.find(o) < 0)
	var G = DB.D.GHOSTS
	_chk("Kapre 稱號雪茄", str(G.get("nw_kapre", {}).get("title", "")).find("雪茄") >= 0, G.get("nw_kapre", {}).get("title", ""))
	_chk("Mae Nak 青檸", str(G.get("n30_maenak", {}).get("lore", "")).find("青檸") >= 0)
	_chk("聶小倩 遷葬", str(G.get("nw_niexiaoqian", {}).get("title", "")).find("遷葬") >= 0)
	_chk("Vetala 新 trait", str(G.get("n30_vetala", {}).get("trait", "")).find("飛返上樹") >= 0)
	_chk("Vetala 中文對照", DB.D.get("LANG_ZH", {}).has("你一答啱，佢就飛返上樹，搬佢返村要搬好多轉。"))
	_chk("餓者髑髏 註明年代", str(G.get("n30_gashadokuro", {}).get("lore", "")).find("1960") >= 0)
	print("[lore77] RESULT ok=%d bad=%d" % [rows - bad, bad])
