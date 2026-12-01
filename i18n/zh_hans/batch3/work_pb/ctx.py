import json,hashlib,re,collections
B='/home/claude/ghost-battles/i18n/'
G='/home/claude/wt/int/godot/data/'
h=lambda t:hashlib.sha1(t.encode()).hexdigest()[:10]
TR={}
for f in ['names_ghost','names_item','ui']:
    for a,b in json.load(open(B+'zh_hans/batch1/%s.json'%f)).items(): TR[h(a)]=b
for k,v in json.load(open(B+'zh_hans/batch2/quest.json')).items(): TR[k.split('.')[1]]=v
for p in range(1,5):
    for k,v in json.load(open(B+'zh_hans/batch3/story_p%d.json'%p)).items(): TR[k.split('.')[1]]=v
json.dump(TR,open(B+'zh_hans/batch3/work_pb/tr_all.json','w'),ensure_ascii=False)
d=json.load(open(B+'batch3/in_b.json'))
NEW={x['key'].split('.')[1]:i for i,x in enumerate(d)}
s=json.load(open(G+'story_v2.json')); sc=s['scenes']; Z=s['zh']
def w(t): return Z.get(t,t)
scen=[]
for i,x in enumerate(d):
    for r in x['refs']:
        m=re.match(r'data/story_v2.json:\.scenes\.([^.]+)\.',r['at'])
        if m and m.group(1) not in scen: scen.append(m.group(1))
out=[]
def dump(name,mark=True):
    v=sc[name]; out.append('=== %s [%s] title=%s'%(name,v.get('bg'),v.get('title')))
    items=[('gag',None,v['gag'])] if 'gag' in v else []
    for j,l in enumerate(v.get('lines',[])):
        if isinstance(l,list) and len(l)>=2:
            sp=l[0]; t=l[1]
            if isinstance(t,list): 
                for q,tt in enumerate(t): items.append((j,sp,tt))
            else: items.append((j,sp,t))
        else: items.append((j,'?',json.dumps(l,ensure_ascii=False)))
    for j,sp,t in items:
        if not isinstance(t,str): t=json.dumps(t,ensure_ascii=False)
        z=w(t); k=h(z)
        if k in NEW: tag='NEW#%d'%NEW[k]
        else: tag='-> '+TR.get(k,TR.get(h(t),'??'))
        out.append('%s|%s|%s\n      %s'%(j,sp,z,tag))
for name in scen:
    if name.endswith('_f') and name[:-2] in sc:
        out.append('##### MALE REF'); dump(name[:-2]); out.append('##### FEMALE')
    dump(name)
open(B+'zh_hans/batch3/work_pb/ctx.txt','w').write('\n'.join(out))
print(len(scen),len(out))
# items not in story scenes
rest=[i for i,x in enumerate(d) if not any('story_v2.json:.scenes' in r['at'] for r in x['refs'])]
print('rest',rest)
