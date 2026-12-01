import json,glob,collections,re
B='/home/claude/ghost-battles/i18n/'
src={}
for f in glob.glob(B+'batch3/in_*.json')+glob.glob(B+'batch4/in_*.json'):
    for it in json.load(open(f)): src[it['key']]=it['zh']
NG=json.load(open(B+'zh_hans/batch1/names_ghost.json'))
NI=json.load(open(B+'zh_hans/batch1/names_item.json'))
names={}
for d in (NG,NI):
    for k,v in d.items():
        if isinstance(v,str) and len(k)>=2 and not re.search(r'[A-Za-z%{]',k): names[k]=v
files={f'b4p{i}':B+f'zh_hans/batch4/chatter_p{i}.json' for i in range(1,7)}
for p in ['p1','p2','p3','p4','pb']: files['b3'+p]=B+f'zh_hans/batch3/story_{p}.json'
cnt=collections.Counter(); ex=collections.defaultdict(list)
for tag,f in files.items():
    for k,v in json.load(open(f)).items():
        z=src.get(k)
        if not z: continue
        for t,s in names.items():
            if t in z and s not in v:
                cnt[(t,s)]+=1; ex[(t,s)].append((tag,k,z[:50],v[:60]))
for (t,s),c in cnt.most_common():
    print(f'{t}->{s} miss {c}')
    for e in ex[(t,s)][:6]: print('    ',*e)
