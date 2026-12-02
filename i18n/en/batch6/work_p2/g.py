import sys
sys.path.insert(0,'/home/claude/ghost-battles/i18n/en/batch5/_consol')
from corpus import load
zh,tr,files=load()
q=sys.argv[1]; n=int(sys.argv[2]) if len(sys.argv)>2 else 8
c=0
for name in ['b1item','b1ghost']:
    for k,v in tr[name].items():
        if q in k:
            print(name,k,'=>',v); c+=1
            if c>n: break
for name,t in tr.items():
    if name.startswith('b1'): continue
    for k,v in t.items():
        z=zh.get(k,'')
        if q in z:
            print(name,z[:80],'=>',v[:140]); c+=1
            if c>2*n: sys.exit()
