import json,re
d=json.load(open('draft.json'))
idx={}
for i in d: idx[i['ref']]=i['n']
sib={}
for i in d:
    r=i['ref']
    if 'warn_mail' in r or '.lines[' in r: continue
    m=re.search(r'\]\[(\d)\]$',r)
    if not m: continue
    k=int(m.group(1))
    if r.startswith('.PRES'):
        if k!=1: continue
    elif k!=0: continue
    t=r[:m.start(1)]+str(k+1)+']'
    if t in idx: sib[i['n']]=idx[t]
json.dump(sib,open('sib.json','w'))
print(len(sib))
for a,b in sib.items(): pass
