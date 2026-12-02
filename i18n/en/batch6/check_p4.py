# 第六批 part 4 英文核對：條數、0 漏 0 空、佔位符逐條一致、HTML 標籤一致、CJK 殘留（白名單除外）、非 ASCII、禁用詞
import json,re
from collections import defaultdict
I='/home/claude/ghost-battles/i18n/'
d=json.load(open(I+'batch6/in_4.json'))
o=json.load(open(I+'en/batch6/ui_p4.json'))
# 照留中文：dict_key（旗標）＋ 內部比對字串（rivals.gd:122-127 動作關鍵字、graveyard.gd:777 replace 用）
KEEP={'那座','批。','駁回','警告信','未達標','差少少','失禮','沒用','不達標','罰','轉述','別說是我說的','不值','私底下','細細聲','假波','助攻！','沖茶點計','承讓','我投進的'}
err=[];warn=[]
if len(o)!=len(d): err.append(f'count {len(o)} vs {len(d)}')
if set(o)!=set(x['key'] for x in d): err.append('key set mismatch')
ph=re.compile(r'%%|%[sd]|\{[^}]*\}|\\n|\n')
tag=re.compile(r'<[^>]+>')
BAN=re.compile(r'\b(queue|rubbish|grey|elevator|takeaway|colour|favour|centre|armour|trolley|bonnet|sweets|Gates of Hell|Michelin|blessed|knocked up|Young man|Blackie|Inky|Noted|Got it)\b|\b\w+is(e|ed|ing)\b')
OKISE={'promise','raise','noise','otherwise','exercise','exercises','rise','surprise','wise','premise','advise','expertise','franchise','merchandise'}
keep_n=0
for x in d:
    k=x['key'];t=o.get(k);z=x['zh']
    if t is None or not t.strip(): err.append(f'empty {k} {z}');continue
    if 'dict_key' in x['flags'] or z in KEEP:
        if t!=z: err.append(f'keep-zh changed {k}: {z} -> {t}')
        keep_n+=1; continue
    pz=ph.findall(z); pt=ph.findall(t)
    pos_z=[p for p in pz if p.startswith('%')]; pos_t=[p for p in pt if p.startswith('%')]
    if pos_z!=pos_t or sorted(pz)!=sorted(pt):
        err.append(f'placeholder {k}: {pz} vs {pt}')
    zt=[re.sub(r'aria-label="[^"]*"','',a) for a in tag.findall(z)]; tt=[re.sub(r'aria-label="[^"]*"','',a) for a in tag.findall(t)]
    if zt!=tt: err.append(f'html tags {k}: {z[:60]}')
    if re.search(r'[぀-ヿ㐀-鿿＀-￯　-〿]',t.replace('【','').replace('】','')): err.append(f'CJK {k}: {t}')
    bad=[c for c in t if ord(c)>127 and c not in '—·~【】' and c not in z]
    if bad: err.append(f'non-ascii {k}: {bad} {t}')
    if z.count('【')!=t.count('【'): err.append(f'bracket【】 {k}')
    for m in BAN.finditer(t):
        if m.group(0).lower() in OKISE: continue
        warn.append(f'banned? {k}: {m.group(0)} | {t}')
    if '  ' in t: warn.append(f'double space {k}: {t!r}')
    if t!=t.strip() and 'concat_fragment' not in x['flags']: warn.append(f'edge space (non-fragment) {k}: {t!r}')
    if t.count('(')!=t.count(')') and z.count('（')+z.count('(')==z.count('）')+z.count(')'): err.append(f'unbalanced () {k}: {t}')
    plain=re.sub(r'<[^>]+>','',t)
    if plain.count('"')%2: warn.append(f'odd quotes {k}: {t}')
by=defaultdict(list)
for x in d: by[o.get(x['key'])].append(x['zh'])
for t,zs in by.items():
    if len(set(zs))>1: warn.append(f'same-EN {t!r} <- {zs}')
print('entries',len(o),'/',len(d),'keep-zh',keep_n,'errors',len(err)); [print(' E',e) for e in err]
print('warnings',len(warn)); [print(' W',w) for w in warn]
