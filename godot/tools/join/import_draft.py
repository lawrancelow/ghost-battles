#!/usr/bin/env python3
# [p76] 把設計文案組嘅加入片段草稿（story_v2 格式）匯入遊戲：
#   python3 tools/join/import_draft.py <join_draft.json> [--only n30_yezi,n30_xxx]
#   1. scenes（join_<鬼> 同 join_<鬼>_f）同 zh 對照：以文字方式加入 data/story_v2.json（唔改原有排版；已有同名 scene 會換走）
#   2. data/ghost_join.json：未有條目嘅鬼加 {"scene": "join_<鬼>"}（冇 beats → 播放器用預設演出：行入場、出一次招、逐句字幕）
#      已有條目（例如手調過 beats 嘅椰子砸死鬼）唔郁
import json, sys, re, os
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.normpath(os.path.join(here, "..", ".."))
src = sys.argv[1]; only = None
if "--only" in sys.argv: only = set(sys.argv[sys.argv.index("--only") + 1].split(","))
D = json.load(open(src, encoding="utf-8"))
J = lambda o: json.dumps(o, ensure_ascii=False)
sp = os.path.join(root, "data/story_v2.json"); s = open(sp, encoding="utf-8").read()
picked = {}
for sid, sc in D["scenes"].items():
    g = sc.get("ghost") or re.sub(r"^join_|_f$", "", sid)
    if only and g not in only: continue
    picked[sid] = (g, sc)
for sid, (g, sc) in picked.items():
    s = re.sub(r'^"%s": \{.*\},\n' % re.escape(sid), "", s, flags=re.M)   # 舊版換走
    s = s.replace('"scenes": {\n', '"scenes": {\n"%s": %s,\n' % (sid, J(sc)), 1)
zh = {}
for sid, (g, sc) in picked.items():
    for ln in sc["lines"]:
        for x in ln[:2]:
            if x in D.get("zh", {}): zh[x] = D["zh"][x]
for k, v in zh.items():
    s = re.sub(r'^%s: .*,\n' % re.escape(J(k)), "", s, flags=re.M)
s = s.replace('"zh": {\n', '"zh": {\n' + "".join("%s: %s,\n" % (J(k), J(v)) for k, v in zh.items()), 1)
json.loads(s); open(sp, "w", encoding="utf-8").write(s)
gp = os.path.join(root, "data/ghost_join.json"); G = json.load(open(gp, encoding="utf-8"))
added = []
for sid, (g, sc) in picked.items():
    if sid.endswith("_f") or g in G: continue
    G[g] = {"scene": "join_" + g}; added.append(g)
open(gp, "w", encoding="utf-8").write(json.dumps(G, ensure_ascii=False, indent=2) + "\n")
print("scenes %d　zh %d　新條目 %d：%s" % (len(picked), len(zh), len(added), ",".join(added)))
