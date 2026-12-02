import json,sys,re
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch5/work_cons')
from corpus import load
C=load()
m={}
for t,p,k,zh,yue,ko,r in C:
    m.setdefault(zh,set()).add(ko)
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_1.json'))
out=[]
for i,e in enumerate(d):
    r=e['refs'][0]
    ctx=r['ctx'].replace('\n',' ')
    if len(ctx)>160: 
        z=e['zh']; p=ctx.find(e['yue'] or z)
        ctx=ctx[max(0,p-70):p+90] if p>=0 else ctx[:160]
    fl=','.join(x for x in e['flags'] if x!='placeholder')
    line=f"{i}\t{r['at']}{' +%d'%(len(e['refs'])-1) if len(e['refs'])>1 else ''}\t[{fl}]\t{e['zh']}"
    if e['speaker']: line+=f"\tSPK={e['speaker']}"
    line+=f"\n    ctx: {ctx}"
    if e['zh'] in m: line+=f"\n    PREV: {' || '.join(sorted(m[e['zh']]))[:200]}"
    out.append(line)
open('compact.txt','w').write('\n'.join(out))
print(len(out), sum(1 for e in d if e['zh'] in m))
