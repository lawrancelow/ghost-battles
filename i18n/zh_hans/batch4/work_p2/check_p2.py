import json,re,opencc,collections
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch4/in_2.json'))
o=json.load(open(B+'zh_hans/batch4/chatter_p2.json'))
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
