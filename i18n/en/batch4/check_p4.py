import json,re,sys
from collections import defaultdict
d=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_4.json'))
o=json.load(open('/home/claude/ghost-battles/i18n/en/batch4/chatter_p4.json'))
err=[];warn=[]
if len(o)!=len(d): err.append(f'count {len(o)} vs {len(d)}')
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|\\n')
for x in d:
    k=x['key'];t=o.get(k)
    if not t or not t.strip(): err.append(f'empty {k}');continue
    if ph.findall(x['zh'])!=ph.findall(t): err.append(f'placeholder {k}: {ph.findall(x["zh"])} vs {ph.findall(t)}')
    if re.search(r'[぀-ヿ㐀-鿿＀-￯]',t): err.append(f'CJK {k}: {t}')
    bad=[c for c in t if ord(c)>127 and c not in '—·~【】']
    if bad: err.append(f'non-ascii {k}: {bad}')
    if x['zh'].count('（')!=t.count('('): warn.append(f'paren {k}: {x["zh"]} | {t}')
    if '  ' in t or t!=t.strip(): warn.append(f'space {k}')
# duplicates: same translation for different source lines (different ghost or different index)
by=defaultdict(set)
for x in d:
    at=x['refs'][0]['at']; m=re.search(r'named\.(\w+)\[(\d+)\]',at)
    by[o[x['key']]].add((m.group(1),m.group(2)))
for t,s in by.items():
    if len(s)>1: warn.append(f'dup line across {sorted(s)}: {t}')
print('errors',len(err)); [print(' ',e) for e in err]
print('warnings',len(warn)); [print(' ',w) for w in warn]
