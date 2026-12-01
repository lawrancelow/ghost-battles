import sys,json
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch4/work_cons')
from corpus import load
C=load()
import re
def norm(s): return re.sub(r'[\s，。！？、：；「」『』（）()…—～~,.!?:;\'"]','',s)
if sys.argv[1]=='exact':
    d=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_4.json'))
    idx={}
    for t,p,k,zh,y,ko in C: idx.setdefault(norm(zh),[]).append((t,ko))
    for i,x in enumerate(d):
        h=idx.get(norm(x['zh']))
        if h: print(i,x['zh'],'=>',' || '.join(sorted(set(f'{k}' for t,k in h))))
else:
    for q in sys.argv[1:]:
        n=0
        for t,p,k,zh,y,ko in C:
            if q in zh:
                print(f'[{t}] {zh[:70]} => {ko[:110]}'); n+=1
                if n>=8: break
