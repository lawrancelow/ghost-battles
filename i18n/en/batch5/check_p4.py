import json,re
from collections import defaultdict
I='/home/claude/ghost-battles/i18n/'
d=json.load(open(I+'batch5/in_4.json'))
o=json.load(open(I+'en/batch5/data_p4.json'))
err=[];warn=[]
if len(o)!=len(d): err.append(f'count {len(o)} vs {len(d)}')
if set(o)!=set(x['key'] for x in d): err.append('key set mismatch')
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n')
emo=re.compile(r'[\U0001F300-\U0001FAFF☀-➿]')
BAN=re.compile(r'\b(queue|rubbish|grey|elevator|takeaway|colour|favour|centre|armour|trolley|bonnet|sweets|Gates of Hell|Michelin|blessed)\b|\b\w+is(e|ed|ing)\b',re.I)
OKISE={'sunrise','promise','promised','raise','raised','praise','noise','otherwise','advertise','exercise','rise','surprise','surprised','wise','paradise','enterprise','franchise','premise','premises','expertise','supervise','compromise','despise','disguise','merchandise','revise','televise','advise','improvise','poise','bruise','cruise','arise','precise','concise','chastise','devise'}
for x in d:
    k=x['key'];t=o.get(k,'');z=x['zh']
    if not t.strip(): err.append(f'empty {k}');continue
    if ph.findall(z)!=ph.findall(t) and sorted(ph.findall(z))!=sorted(ph.findall(t)): err.append(f'placeholder {k}: {ph.findall(z)} vs {ph.findall(t)}')
    if re.search(r'[぀-ヿ㐀-鿿＀-￯　-〿]',t.replace('【','').replace('】','')): err.append(f'CJK {k}: {t}')
    bad=[c for c in t if ord(c)>127 and c not in '—·~【】' and not emo.match(c)]
    if bad: err.append(f'non-ascii {k}: {bad} {t}')
    if emo.findall(z)!=emo.findall(t): err.append(f'emoji {k}: {z} | {t}')
    if z.count('【')!=t.count('【'): err.append(f'bracket【】 {k}')
    for m in BAN.finditer(t):
        w=m.group(0)
        if w.lower() in OKISE: continue
        warn.append(f'banned? {k}: {w} | {t}')
    if z.count('（')!=t.count('('): warn.append(f'paren {k}: {z} | {t}')
    if '  ' in t or t!=t.strip(): err.append(f'space {k}')
    if t.count('(')!=t.count(')'): err.append(f'unbalanced () {k}')
    if '"' in t and t.count('"')%2: warn.append(f'odd quotes {k}: {t}')
    if 'yue_only' in x['flags']: warn.append(f'yue_only {k}: {z} -> {t}')
# same translation for different zh
by=defaultdict(list)
for x in d: by[o[x['key']]].append(x)
for t,xs in by.items():
    zs=set(x['zh'] for x in xs)
    if len(zs)>1:
        ats=[x['refs'][0]['at'].split(':')[1] for x in xs]
        warn.append(f'same-EN {t!r} <- {[x["zh"] for x in xs]} @ {ats}')
print('entries',len(o),'errors',len(err)); [print(' E',e) for e in err]
print('warnings',len(warn)); [print(' W',w) for w in warn]
