#!/usr/bin/env python3
"""把 /home/claude/i18n/<lang>/pilot/*.md 定稿試譯轉成遊戲語言表 data/i18n/<lang>.json
鍵＝遊戲實際送去 DB.N() 嘅繁中句：zh.get(粵語原句, 粵語原句)（story_v2 嘅 zh 只收粵≠中嘅句，冇就係原句本身）
女主場景（*_f）嘅譯文若同男主同一句唔同，放入 "f" 表（女主先用）。
用法：build_tables.py <godot 目錄> <i18n 根目錄>
"""
import json, re, sys, os
G, R = sys.argv[1], sys.argv[2]
LANGS = {"en": "en", "ja": "ja", "ko": "ko", "zh_hans": "zh_Hans"}
SCENES = ["prologue_sys", "joss_reopen", "joss_reopen_f", "hui_meet", "hui_meet_f"]
v2 = json.load(open(os.path.join(G, "data/story_v2.json"), encoding="utf-8"))
ZH = v2.get("zh", {})

def cells(line):
    s = line.strip()
    if not s.startswith("|"): return None
    s = s.strip("|")
    parts = re.split(r"(?<!\\)\|", s)
    return [p.strip().replace("\\|", "|") for p in parts]

def clean(t):
    t = re.sub(r"<br\s*/?>", "\n", t)
    t = t.replace("**", "")
    return t.strip()

def spk_clean(s):
    if "→" in s: s = s.split("→", 1)[1]
    s = s.strip().strip("（）()")
    return s

report = {}
for code, lang in LANGS.items():
    T, F, SP = {}, {}, {}
    probs = []
    for sc in SCENES:
        p = os.path.join(R, code, "pilot", sc + ".md")
        if not os.path.exists(p): probs.append("缺檔 " + p); continue
        rows = {}
        for ln in open(p, encoding="utf-8"):
            c = cells(ln)
            if not c or len(c) < 4 or not c[0].isdigit(): continue
            rows[int(c[0])] = c
        lines = v2["scenes"][sc]["lines"]
        fem = sc.endswith("_f")
        for i, l in enumerate(lines):
            who, yue = l[0], l[1]
            key = ZH.get(yue) or yue
            if i not in rows:
                if fem and key in T: continue   # 女主檔只列同男主唔同嘅句；其餘用男主譯文
                probs.append(f"{sc}#{i} 冇譯文"); continue
            tr = clean(rows[i][3])
            if tr == "": probs.append(f"{sc}#{i} 譯文空"); continue
            sp = spk_clean(rows[i][1])
            if sp and who not in ("旁白",) and sp != who: SP.setdefault(who, sp)
            if fem:
                if T.get(key) != tr: F[key] = tr
            else:
                if key in T and T[key] != tr: probs.append(f"{sc}#{i} 同一句兩個譯法（保留第一個）")
                else: T[key] = tr
    # 女主表入面同男主一樣嘅刪走
    for k in list(F):
        if T.get(k) == F[k]: del F[k]
    for who, sp in SP.items():
        if who not in T: T[who] = sp
    seed = json.load(open(os.path.join(G, "tools/i18n/ui_seed.json"), encoding="utf-8")).get(lang, {})
    for k, v in seed.items(): T.setdefault(k, v)
    out = {"_meta": {"lang": lang, "src": "i18n/%s/pilot（定稿試譯 5 場）" % code, "n": len(T), "nf": len(F)}, "t": T, "f": F}
    os.makedirs(os.path.join(G, "data/i18n"), exist_ok=True)
    json.dump(out, open(os.path.join(G, "data/i18n/%s.json" % lang), "w", encoding="utf-8"), ensure_ascii=False, indent=0)
    report[lang] = {"t": len(T), "f": len(F), "speakers": SP, "problems": probs}
print(json.dumps(report, ensure_ascii=False, indent=1))
