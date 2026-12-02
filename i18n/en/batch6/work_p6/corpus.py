import json,glob,sys
sys.path.insert(0,'/home/claude/ghost-battles/i18n/en/batch5/_consol')
from corpus import load
zh,tr,files=load()
m={}
for n,d in tr.items():
    for k,v in d.items():
        z=zh.get(k,k) if not n.startswith('b1') else k
        m.setdefault(z,v)
json.dump(m,open('prior.json','w'),ensure_ascii=False)
print(len(m))
