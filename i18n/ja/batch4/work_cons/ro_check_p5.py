#!/usr/bin/env python3
"""日文第四批 part5：合併 tr_*.json（按 ghost/行號）→ chatter_p5.json，並核對。
用法：python3 build_check.py [--partial]"""
import json, re, glob, sys, os, collections
BASE = '/home/claude/ghost-battles/i18n'
W = BASE + '/ja/batch4/work_p5'
OUT = BASE + '/ja/batch4/chatter_p5.json'
partial = '--partial' in sys.argv

items = json.load(open(BASE + '/batch4/in_5.json'))
res = json.load(open(OUT))
assert list(res)==[it['key'] for it in items]
missing=[]; conflict=[]
def locs(it):
    out = []
    for r in it['refs']:
        m = re.match(r'data/nat/chatter_data.json:\.CHAT_DATA\.named\.(\w+)\[(\d+)\]', r['at'])
        if m:
            out.append((m.group(1), int(m.group(2))))
    return out
tr={}
for it in items:
    for l in locs(it): tr[l]=res[it['key']]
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
