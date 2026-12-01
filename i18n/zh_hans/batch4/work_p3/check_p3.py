import json,re,opencc,collections
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch4/in_3.json'))
o=json.load(open(B+'zh_hans/batch4/chatter_p3.json'))
cc=opencc.OpenCC('t2s')
keys=[x['key'] for x in inp]
print('in',len(inp),'out',len(o),'missing',len(set(keys)-set(o)),'extra',len(set(o)-set(keys)),'empty',sum(1 for v in o.values() if not v.strip()))
bad=0
PH=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for x in inp:
    t=o[x['key']]; z=x['zh']
    if PH.findall(z)!=PH.findall(t): print('PH',x['key'],z,t); bad+=1
    if 'dict_key' in x['flags'] or 'internal_cmp' in x['flags']:
        if t!=z: print('DK changed',x['key']); bad+=1
        continue
    for a,b in [('（','）'),('〔','〕'),('《','》')]:
        if (z.count(a),z.count(b))!=(t.count(a),t.count(b)): print('BR',a,x['key'],z,'||',t); bad+=1
    if z.count('「')+z.count('『')!=t.count('“')+t.count('‘') and z.count('「')+z.count('『')>0: print('Q',x['key'],z,'||',t)
    if re.search('[「」『』・]',t): print('PUNC',x['key'],t); bad+=1
    if t.count('“')!=t.count('”'): print('QPAIR',x['key'],t); bad+=1
    s=cc.convert(t)
    if s!=t and not re.search(r'[぀-ヿ]',t): print('TRAD',x['key'],t,'->',s); bad+=1
    la=re.findall(r'[A-Za-z][A-Za-z\'\-]+',z); lb=re.findall(r'[A-Za-z][A-Za-z\'\-]+',t)
    if la!=lb: print('LATIN',x['key'],la,lb)
# same zh same out
m=collections.defaultdict(set)
for x in inp: m[x['zh']].add(o[x['key']])
print('dup-diff',sum(1 for v in m.values() if len(v)>1))
print('bad',bad)
# residual cantonese
yue=re.compile('[咗嘅唔冇喇緊咁嗰啲哋佢睇畀攞揾𠮶谂斩]|交畀|钟意|天光')
for x in inp:
    t=o[x['key']]
    if yue.search(t) and not x['flags']: print('YUE',x['key'],t)
# group dup: same scene, different refs same text
grp=collections.defaultdict(list)
for x in inp:
    for r in x['refs']:
        at=r['at'].split(':',1)[1]
        g=re.sub(r'\.lines\[\d+\](\[\d+\])?$','',at); g=re.sub(r'\[\d+\](\[\d+\])?$','',g) if 'named' in g else g
        grp[g].append((at,o[x['key']]))
nd=0
for g,v in grp.items():
    c=collections.Counter(t for a,t in v if not re.search(r'\[1\]$',a))
    for t,k in c.items():
        if k>1: print('GDUP',g,t,k); nd+=1
print('gdup',nd)
