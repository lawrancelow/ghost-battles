from lib import *
from collections import defaultdict
g=defaultdict(list)
for n in FILES:
    if n in('b1i','b1g'): continue
    for k,v in load(n).items():
        z=zh(k)
        if z: g[z.strip()].append((n,k,v))
# add batch1 names (key is zh)
for n in ('b1i','b1g'):
    for k,v in load(n).items(): g[k.strip()].append((n,k,v))
c=0
for z,l in g.items():
    if len({x[2] for x in l})>1 and any(x[0].startswith('b5') for x in l):
        c+=1; print('ZH:',z)
        for x in l: print('   ',x[0],x[1],'=>',x[2])
print(c)
