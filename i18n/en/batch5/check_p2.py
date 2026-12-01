import json,re,collections
src=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_2.json'))
tr=json.load(open('/home/claude/ghost-battles/i18n/en/batch5/data_p2.json'))
err=[];warn=[]
keys=[e['key'] for e in src]
if len(src)!=len(tr): err.append(f'count {len(src)} vs {len(tr)}')
for k in keys:
    if k not in tr: err.append('missing '+k)
for k in tr:
    if k not in keys: err.append('extra '+k)
PH=re.compile(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n|\n')
for e in src:
    k=e['key'];v=tr.get(k)
    if v is None: continue
    if not v.strip(): err.append('empty '+k)
    keep=set(e['flags'])&{'internal_cmp','dict_key'}
    if keep:
        if v!=e['zh']: err.append('internal key changed '+k)
        continue
    a=PH.findall(e['zh']); b=PH.findall(v)
    a2=[x for x in a if x.startswith('%')]; b2=[x for x in b if x.startswith('%')]
    if a2!=b2: err.append(f'%-ph order {k}')
    if sorted(x for x in a if not x.startswith('%'))!=sorted(x for x in b if not x.startswith('%')): err.append(f'ph {k} {a} {b}')
    if re.search(r'[　-鿿＀-￯]',v.replace('【','').replace('】','')): err.append('CJK '+k+' '+v)
    bad=[c for c in v if ord(c)>127 and c not in '—·~【】']
    if bad: err.append(f'nonascii {k} {bad}')
    # stage directions （…） count
    if e['zh'].count('（')!=v.count('('): warn.append(f'paren {k}: {e["zh"]} || {v}')
# duplicates within same ref group
grp=collections.defaultdict(list)
for e in src:
    if set(e['flags'])&{'internal_cmp','dict_key'}: continue
    g=e['refs'][0]['at'].rsplit('[',1)[0]
    grp[g].append(tr[e['key']])
for g,vs in grp.items():
    c=collections.Counter(vs)
    for v,n in c.items():
        if n>1: warn.append(f'dup in {g}: {v}')
allc=collections.Counter(v for e in src for v in [tr[e['key']]] if not set(e['flags'])&{'internal_cmp','dict_key'})
for v,n in allc.items():
    if n>1: warn.append(f'global dup x{n}: {v}')
# ABIL.say 同 GHOSTS.say 係同一角色同一句（戰鬥／圖鑑兩處顯示），刻意同譯
print('errors',len(err)); [print(' ',x) for x in err]
print('warnings',len(warn)); [print(' ',x) for x in warn]
