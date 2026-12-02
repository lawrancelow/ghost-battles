import json,re,collections
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_4.json'))
o=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/ui_p4.json'))
prob=[]
assert len(o)==len(d), (len(o),len(d))
assert list(o.keys())==[e['key'] for e in d]
PH=re.compile(r'%%|%[sd]|\{[A-Za-z_]+\}|\\n|\n')
TAG=re.compile(r'<[^>]+>')
ZH_ONLY=set('這們說裡會對嗎啊吧哪沒讓將於邊幾樣嘅咗喺佢冇唔嚟啲嗰係噉乜睇搵俾冚攞麼這幣錢讀從還與')
same=[];
for i,e in enumerate(d):
    z=e['zh']; j=o[e['key']]
    if not j.strip(): prob.append((i,'empty'))
    pz=[p for p in PH.findall(z) if p not in ('\n',)]; pj=[p for p in PH.findall(j) if p not in ('\n',)]
    # %s/%d 順序必須一致；{x} 可調位
    if [p for p in pz if p.startswith('%')]!=[p for p in pj if p.startswith('%')]: prob.append((i,'printf',pz,pj))
    if sorted(p for p in pz if p.startswith('{'))!=sorted(p for p in pj if p.startswith('{')): prob.append((i,'named',pz,pj))
    tz=[re.sub(r'\s','',t) for t in TAG.findall(z)]; tj=[re.sub(r'\s','',t) for t in TAG.findall(j)]
    if tz!=tj: prob.append((i,'tags'))
    if z.count('\n')!=j.count('\n'): prob.append((i,'newline'))
    if j==z: same.append(i)
    elif any(c in ZH_ONLY for c in TAG.sub('',j)): prob.append((i,'zh-residue',[c for c in TAG.sub('',j) if c in ZH_ONLY],j[:50]))
    for a,b in ('「」','『』','（）','【】'):
        if j.count(a)!=j.count(b): prob.append((i,'brackets',a+b))
    if '!' in TAG.sub('',j) or '?' in TAG.sub('',j): prob.append((i,'halfwidth !?'))
# 同一翻譯被兩個唔同 zh 用（同組重複）
inv=collections.defaultdict(list)
for i,e in enumerate(d): inv[o[e['key']]].append(i)
dups=[(v,ix) for v,ix in inv.items() if len(ix)>1]
print('count',len(o),'==',len(d))
print('problems',len(prob)); [print(p) for p in prob]
print('unchanged (keep-original)',len(same),same)
print('same-translation groups',len(dups))
for v,ix in dups: print('  ',ix,[d[i]['zh'][:20] for i in ix],'=>',v[:40])
