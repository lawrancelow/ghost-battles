# [p76] 鬼第一次加入：出場片段（插曲）
#  資料：data/ghost_join.json（每隻鬼一條；冇就唔播，照舊直接「加入了」）
#  劇本：data/story_v2.json scenes 嘅 join_<鬼>（女主有 join_<鬼>_f 就用佢）；講者「阿福」由 DB.N 換玩家名
#  播放：Main 下面加 CanvasLayer「JoinClip」；佢存在期間 main.story_modal() 當有劇情 → 「加入了」橫額等片段播完先出
#  存檔：S.seen["join_<鬼>"] = 1（播過／跳過都記，唔重播）
extends RefCounted

const PATH := "res://data/ghost_join.json"
const LAYER := 126
static var _d = null
static var on_end: Array = []   # 測試用：片段完咗叫

static func data() -> Dictionary:
	if _d == null:
		_d = {}
		if FileAccess.file_exists(PATH):
			var p = JSON.parse_string(FileAccess.get_file_as_string(PATH))
			if p is Dictionary: _d = p
	return _d
static func entry(k: String) -> Dictionary:
	var e = data().get(k)
	return e if e is Dictionary else {}
static func _S():
	var s = J.G.get("S")
	return s if s is Dictionary else null
static func _female(S) -> bool:
	var h = S.get("hero") if S != null else null
	return h is Dictionary and str(h.get("sex", "m")) == "f"
static func scene_id(k: String, S = null) -> String:
	var e = entry(k)
	if e.is_empty(): return ""
	var base = str(e.get("scene", "join_" + k))
	var SC = DB.D.get("SCENES", {})
	if not (SC is Dictionary): return ""
	if _female(S if S != null else _S()) and SC.has(base + "_f"): return base + "_f"
	return base if SC.has(base) else ""
static func lines(k: String) -> Array:
	var id = scene_id(k)
	if id == "": return []
	var sc = DB.D.SCENES[id]
	return sc.get("lines", []) if sc is Dictionary else []
static func _main():
	var tr = Engine.get_main_loop()
	return tr.root.get_node_or_null("Main") if tr is SceneTree else null
static func playing() -> bool:
	var m = _main()
	return m != null and m.get_node_or_null("JoinClip") != null

# 應唔應該播：表有呢隻、未播過、有圖有骨架、有劇本
static func should(k: String) -> bool:
	var S = _S()
	if S == null or entry(k).is_empty(): return false
	var seen = S.get("seen")
	if seen is Dictionary and seen.has("join_" + k): return false
	if not Spr.ok(k) or Art.char_h(k) <= 0: return false
	if k.begins_with("n30_"): BtN30.ensure_rig(k)
	if not MeshAnim.has(k): return false
	return lines(k).size() > 0 and _main() != null

# 加入嗰一刻叫：要播就播（回 true）；唔播回 false（照舊）
static func play(k: String) -> bool:
	if not should(k) or playing(): return false
	var S = _S()
	if not (S.get("seen") is Dictionary): S["seen"] = {}
	S.seen["join_" + k] = 1.0
	var m = _main()
	var cl = CanvasLayer.new(); cl.layer = LAYER; cl.name = "JoinClip"
	var v = load("res://game/join/join_view.gd").new()
	v.setup(k, entry(k), lines(k))
	cl.add_child(v); m.add_child(cl)
	return true

static func finish(cl: Node) -> void:
	if cl == null or not is_instance_valid(cl): return
	var p = cl.get_parent()
	if p: p.remove_child(cl)
	cl.queue_free()
	for f in on_end: if f is Callable and f.is_valid(): f.call()
