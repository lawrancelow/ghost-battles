#!/usr/bin/env python3
# [p84] 名鬼登場插曲匯入：tools/ghost_intro/gi_src.py → data/story_v2.json（scenes＋zh）、data/core.json（SPEAKER_ART）
#   python3 tools/ghost_intro/import_gi.py [--check]   （--check 只檢查唔寫）
#   檢查：同一場兩個角色唔講同一句；粵→中對照唔同現有對照衝突；女主版冇殘留「少爺」；講者都有頭像或係旁白／系統
import json, os, re, sys, importlib.util
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.normpath(os.path.join(here, "..", ".."))
spec = importlib.util.spec_from_file_location("gi_src", os.path.join(here, "gi_src.py")); G = importlib.util.module_from_spec(spec); spec.loader.exec_module(G)
J = lambda o: json.dumps(o, ensure_ascii=False)
sp = os.path.join(root, "data/story_v2.json"); s = open(sp, encoding="utf-8").read(); SV = json.loads(s)
cp = os.path.join(root, "data/core.json"); core = json.load(open(cp, encoding="utf-8"))
err = []
scenes = {}; zh = {}
def fem(t): return t.replace("少爺", "大小姐")
for x in G.S:
	m = [list(l) for l in x["lines"]]
	f = [list(l) for l in x["lines"]]
	for i, l in x["F"].items(): f[i] = list(l)
	f = [[w, fem(a), fem(b)] if w == "小紙" else [w, a, b] for w, a, b in f]
	for sid, L in ((x["id"], m), (x["id"] + "_f", f)):
		seen = {}
		for w, a, b in L:
			k = re.sub(r"（[^）]*）|〔[^〕]*〕", "", a).strip()
			if k and k in seen and seen[k] != w: err.append("%s：%s 同 %s 講同一句「%s」" % (sid, w, seen[k], k))
			seen.setdefault(k, w)
			if a in zh and zh[a] != b: err.append("%s：「%s」兩個中文版本" % (sid, a))
			zh[a] = b
			old = SV["zh"].get(a)
			if old is not None and old != b and not a.startswith("（") and len(a) > 3: err.append("%s：「%s」同現有對照唔同（現有：%s）" % (sid, a, old))
		if sid.endswith("_f") and any("少爺" in a for w, a, b in L): err.append(sid + " 殘留少爺")
		scenes[sid] = {"style": "talk", "bg": x["bg"], "title": x["title"], "lines": [[w, a] for w, a, b in L]}
	if all(l1 == l2 for l1, l2 in zip(m, f)) and not x["F"]: pass
sa = core.get("SPEAKER_ART", {})
for x in G.S:
	for w, a, b in x["lines"]:
		if w in ("旁白", "系統"): continue
		if w not in sa and w not in G.SPK: err.append("%s：講者「%s」冇頭像對照" % (x["id"], w))
print("場數 %d（含女主版）　對照 %d 句" % (len(scenes), len(zh)))
for e in err: print("  ✗", e)
if err or "--check" in sys.argv: sys.exit(1 if err else 0)
for sid, sc in scenes.items():
	s = re.sub(r'^"%s": \{.*\},\n' % re.escape(sid), "", s, flags=re.M)
	s = s.replace('"scenes": {\n', '"scenes": {\n"%s": %s,\n' % (sid, J(sc)), 1)
for k, v in zh.items():
	s = re.sub(r'^%s: .*,\n' % re.escape(J(k)), "", s, flags=re.M)
s = s.replace('"zh": {\n', '"zh": {\n' + "".join("%s: %s,\n" % (J(k), J(v)) for k, v in zh.items()), 1)
json.loads(s); open(sp, "w", encoding="utf-8").write(s)
# SPEAKER_ART：以文字方式加，唔重排 core.json
cs = open(cp, encoding="utf-8").read(); add = {w: k for w, k in G.SPK.items() if w not in sa}
if add:
	m = re.search(r'"SPEAKER_ART":\s*\{', cs); assert m
	cs = cs[:m.end()] + "".join("%s: %s, " % (J(w), J(k)) for w, k in add.items()) + cs[m.end():]
	json.loads(cs); open(cp, "w", encoding="utf-8").write(cs)
print("已寫入；新增頭像對照 %d：%s" % (len(add), "、".join(add)))
