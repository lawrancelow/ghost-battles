import json,os,sys
B='/home/claude/wt/int/godot/data/'
idx={}
def walk(o,path,parent,fn):
    if isinstance(o,str):
        idx.setdefault(o,[]).append((fn,path,parent))
    elif isinstance(o,list):
        for i,v in enumerate(o): walk(v,path+f'[{i}]',o,fn)
    elif isinstance(o,dict):
        for k,v in o.items(): walk(v,path+'.'+str(k),o,fn)
for root,_,fs in os.walk(B):
    for f in fs:
        if f.endswith('.json') and f!='fem.json':
            p=os.path.join(root,f)
            try: walk(json.load(open(p)),'',None,p[len(B):])
            except Exception: pass
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_4.json'))
out=[]
for i,x in enumerate(d):
    if not x['key'].startswith('fem.'): continue
    male=x['refs'][0]['ctx'].replace('男主原句：','')
    hits=idx.get(male,[])
    if not hits:
        # prefix match (ctx truncated)
        for s,h in idx.items():
            if len(male)>20 and s.startswith(male): hits=h; break
    info=''
    if hits:
        fn,path,parent=hits[0]
        sp=''
        if isinstance(parent,list) and len(parent)>=2 and isinstance(parent[0],str) and parent[1]==male or (isinstance(parent,list) and parent and parent[-1]==male and isinstance(parent[0],str) and parent[0]!=male): sp=parent[0]
        elif isinstance(parent,dict):
            for k in ('who','speaker','sp','name','h'):
                if k in parent and isinstance(parent[k],str) and parent[k]!=male: sp=parent[k];break
        info=f'{fn}{path} [{sp}]'
    out.append(f"{i}\t{info}\t{x['zh']}")
open('/home/claude/ghost-battles/i18n/ja/batch3/work_p4/femctx.txt','w').write('\n'.join(out))
