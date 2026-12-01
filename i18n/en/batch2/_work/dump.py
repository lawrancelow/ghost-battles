import json,re
d=json.load(open('batch2/in_quest.json'))
names={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    names.update(json.load(open(f)))
fix=json.load(open('en/review/review_b1_fix.json')); names.update(fix)
ks=sorted([k for k in names if len(k)>=2],key=len,reverse=True)
out=[]
for i,x in enumerate(d):
    z=x['zh']; hits=[]
    rem=z
    for k in ks:
        if k in rem:
            hits.append(f"{k}={names[k]}"); rem=rem.replace(k,'\0')
    refs=';'.join(r['at'].replace('data/','') + ('|'+r['ctx'] if r.get('ctx') else '') for r in x['refs'][:2])
    s=f"#{i} {x['key'][6:]} [{refs}]{(' F:'+','.join(x['flags'])) if x['flags'] else ''}\nZ: {z}"
    if x['yue'] and x['yue']!=z: s+=f"\nY: {x['yue']}"
    if hits: s+="\nN: "+' | '.join(hits[:8])
    out.append(s)
open('en/batch2/_work/dump.txt','w').write('\n'.join(out))
