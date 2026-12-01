#!/usr/bin/env python3
"""日文第四批 part5：合併 tr_*.json（按 ghost/行號）→ chatter_p5.json，並核對。
用法：python3 build_check.py [--partial]"""
import json, re, glob, sys, os, collections
BASE = '/home/claude/ghost-battles/i18n'
W = BASE + '/ja/batch4/work_p5'
OUT = BASE + '/ja/batch4/chatter_p5.json'
partial = '--partial' in sys.argv

items = json.load(open(BASE + '/batch4/in_5.json'))
tr = {}
for f in sorted(glob.glob(W + '/tr_*.json')):
    for g, lines in json.load(open(f)).items():
        for i, s in lines.items():
            tr[(g, int(i))] = s

def locs(it):
    out = []
    for r in it['refs']:
        m = re.match(r'data/nat/chatter_data.json:\.CHAT_DATA\.named\.(\w+)\[(\d+)\]', r['at'])
        if m:
            out.append((m.group(1), int(m.group(2))))
    return out

res, missing, conflict = {}, [], []
for it in items:
    ls = locs(it)
    vals = {tr[l] for l in ls if l in tr}
    if len(vals) > 1:
        conflict.append((it['key'], vals))
    if not vals:
        missing.append(it['key'])
        continue
    res[it['key']] = sorted(vals)[0]

# 寫出（保持輸入次序）
os.makedirs(os.path.dirname(OUT), exist_ok=True)
json.dump(res, open(OUT, 'w'), ensure_ascii=False, indent=1)

# ---- 核對 ----
print('輸入條數', len(items), '輸出條數', len(res), '未譯', len(missing), '衝突', len(conflict))
errs = []
PH = re.compile(r'%[sd]|\{[A-Za-z_]+\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for it in items:
    k = it['key']
    if k not in res:
        continue
    t = res[k]
    if not t.strip():
        errs.append((k, '空值'))
    a, b = PH.findall(it['zh']), PH.findall(t)
    if sorted(a) != sorted(b):
        errs.append((k, '佔位符', a, b))
    for o, c in [('（', '）'), ('「', '」'), ('『', '』')]:
        if t.count(o) != t.count(c):
            errs.append((k, '括號不成對', o))
    if it['zh'].count('（') != t.count('（'):
        errs.append((k, '舞台指示（）數量不同', it['zh'], t))
    # 簡體／粵語字殘留粗查
    if re.search(r'[們這說還裡嘅咗佢喺唔冇嚟啲]', t):
        errs.append((k, '疑似中文殘留', t))
    for bad in ['なのだ', 'アル', '龐', '冼小姐', 'Bryan', '鬼差', '果報', 'ふふふ']:
        if bad in t:
            errs.append((k, '禁用詞', bad))
# 同組（同一隻鬼）唔同行唔可以同一句
by = collections.defaultdict(dict)
for (g, i), s in tr.items():
    by[g].setdefault(s, []).append(i)
for g, d in by.items():
    for s, idx in d.items():
        if len(idx) > 1:
            errs.append((g, '同組重複句', idx, s))
for e in errs:
    print('ERR', e)
for c in conflict:
    print('CONFLICT', c)
if not partial and missing:
    print('MISSING', missing[:20])
print('錯誤', len(errs))
