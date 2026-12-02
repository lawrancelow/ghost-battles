import collections,re,json
from corpus import *
zh,tr,files=load()
m=collections.defaultdict(lambda: collections.defaultdict(list))
for n,d in tr.items():
    for k,v in d.items():
        z=zh.get(k,k) if not n.startswith('b1') else k
        if z==v: continue
        m[z][v].append(n)
b5z=set(zh[k] for n in tr if n.startswith('b5') for k in tr[n])
out=[]
for z in sorted(b5z,key=len):
    if len(m[z])>1:
        out.append((z,{v:sorted(set(ns)) for v,ns in m[z].items()}))
json.dump(out,open('dups.json','w'),ensure_ascii=False,indent=0)
print(len(out))
for z,vs in out:
    if len(z)<=14: print(repr(z),vs)
