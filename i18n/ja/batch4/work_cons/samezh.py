import lib,collections
S=lib.src()
by=collections.defaultdict(set)
for n in lib.FILES:
    if n.startswith('b1') or n=='b2f': continue
    d=lib.load(n)
    for k,v in d.items():
        z=lib.zh(k)
        if z is None: continue
        by[z].add((v,n,k))
out=[]
for z,s in by.items():
    vs=set(x[0] for x in s)
    if len(vs)>1 and any(x[1].startswith('b4') for x in s):
        out.append((z,sorted(s,key=lambda x:x[1])))
print(len(out))
for z,s in out:
    print('##',z)
    for v,n,k in s: print('   ',n,k,'|',v)
