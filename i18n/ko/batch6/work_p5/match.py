import json,sys,re
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch5/work_cons')
from corpus import load
C=load()
def norm(s): return re.sub(r'[\s。，、！？…「」『』“”：:,.!?～~—（）()]','',s)
m={}
for t,p,k,zh,yue,ko,r in C:
    m.setdefault(norm(zh),[]).append((t,ko))
d=json.load(open('batch6/in_5.json'))
for i,x in enumerate(d):
    n=norm(x['zh'])
    if n in m and len(n)>=2:
        vs=sorted(set(v for _,v in m[n]))
        print(i, x['zh'], '=>', ' || '.join(f'{v}' for v in vs[:3]), '['+','.join(sorted(set(t for t,_ in m[n])))+']')
