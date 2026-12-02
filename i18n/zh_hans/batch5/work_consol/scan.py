import json,glob,collections
B='/home/claude/ghost-battles/i18n/'
src={}
for f in glob.glob(B+'source/strings_*.json'):
    d=json.load(open(f))
    if isinstance(d,dict) and 'items' in d:
        for it in d['items']: src[it['key']]=it.get('zh_hant') or it.get('zh')
for f in glob.glob(B+'batch3/in_*.json')+glob.glob(B+'batch4/in_*.json')+glob.glob(B+'batch5/in_*.json'):
    for it in json.load(open(f)): src[it['key']]=it['zh']
files={f'b5p{i}':B+f'zh_hans/batch5/data_p{i}.json' for i in range(1,5)}
for i in range(1,7): files[f'b4p{i}']=B+f'zh_hans/batch4/chatter_p{i}.json'
for p in ['p1','p2','p3','p4','pb']: files['b3'+p]=B+f'zh_hans/batch3/story_{p}.json'
files['b2q']=B+'zh_hans/batch2/quest.json'
T={}
for tag,f in files.items():
    for k,v in json.load(open(f)).items(): T.setdefault(k,[]).append((tag,v))
g=collections.defaultdict(set)
for k,lst in T.items():
    z=src.get(k)
    if z is None: continue
    for tag,v in lst: g[z].add((v,tag,k))
for fn in ['ui','names_ghost','names_item']:
    d=json.load(open(B+f'zh_hans/batch1/{fn}.json'))
    for z,v in d.items():
        if isinstance(v,str): g[z].add((v,'b1'+fn,z))
n=0
for z,s in g.items():
    vs={x[0] for x in s}
    if len(vs)>1 and any(x[1].startswith('b5') for x in s):
        n+=1; print('ZH:',z)
        for x in sorted(s,key=lambda x:x[1]): print('   ',x[1],x[2],x[0])
print('groups',n)
