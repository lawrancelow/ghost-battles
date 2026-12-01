import json,glob,collections,sys
B='/home/claude/ghost-battles/i18n/'
src={}
for f in glob.glob(B+'source/strings_*.json'):
    d=json.load(open(f))
    if isinstance(d,dict) and 'items' in d:
        for it in d['items']: src[it['key']]=it.get('zh_hant') or it.get('zh')
for f in glob.glob(B+'batch3/in_*.json')+glob.glob(B+'batch4/in_*.json'):
    for it in json.load(open(f)): src[it['key']]=it['zh']
T={}
files={f'b4p{i}':B+f'zh_hans/batch4/chatter_p{i}.json' for i in range(1,7)}
for p in ['p1','p2','p3','p4','pb']: files['b3'+p]=B+f'zh_hans/batch3/story_{p}.json'
files['b2q']=B+'zh_hans/batch2/quest.json'
for tag,f in files.items():
    for k,v in json.load(open(f)).items(): T.setdefault(k,[]).append((tag,v))
# ui keyed by source
ui=json.load(open(B+'zh_hans/batch1/ui.json'))
g=collections.defaultdict(set)
for k,lst in T.items():
    z=src.get(k)
    if z is None: continue
    for tag,v in lst: g[z].add((v,tag,k))
for z,v in ui.items(): g[z].add((v,'b1ui',z))
n=0
for z,s in g.items():
    vs={x[0] for x in s}
    if len(vs)>1 and any(x[1].startswith('b4') for x in s):
        n+=1; print('ZH:',z)
        for x in sorted(s,key=lambda x:x[1]): print('   ',x[1],x[2],x[0])
print('groups',n)
