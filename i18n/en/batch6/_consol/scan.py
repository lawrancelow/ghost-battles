import collections
from corpus import *
zh,tr,files,meta=load()
# key dup across b6 parts
kc=collections.Counter(k for n in tr if n.startswith('b6') for k in tr[n])
print('dup keys across b6:',sum(1 for k,c in kc.items() if c>1))
# same zh within b6 different en
by=collections.defaultdict(list)
for n in tr:
    if not n.startswith('b6'): continue
    for k,v in tr[n].items():
        z=zh.get(k)
        by[z].append((n,k,v))
cnt=0
for z,L in by.items():
    vs=set(v for _,_,v in L)
    if len(vs)>1:
        cnt+=1
        print('##',repr(z))
        for n,k,v in L: print('   ',n,k,repr(v), meta[k]['flags'] if k in meta else '', (meta[k]['refs'][0]['at'] if k in meta and meta[k]['refs'] else ''))
print('groups',cnt)
