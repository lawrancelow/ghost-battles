import lib
S=lib.src()
zh2=[]
allja={}
for n in lib.FILES:
    if n.startswith('b1'): continue
    for k,v in lib.load(n).items(): allja[k]=(n,v)
byzh={}
for k,(n,v) in allja.items():
    z=lib.zh(k)
    if z: byzh.setdefault(z,[]).append(k)
f=lib.load('b3p4')
cnt=0
for k,v in f.items():
    if not k.startswith('fem.'): continue
    e=S[k]; ctx=e['refs'][0]['ctx']
    if not ctx.startswith('男主原句：'): continue
    m=ctx[len('男主原句：'):]
    for mk in byzh.get(m,[]):
        n,mv=allja[mk]
        if n.startswith('b4'):
            cnt+=1
            print('##',k,'<->',n,mk); print('  M:',m); print('  F:',lib.zh(k)); print('  Mja:',mv); print('  Fja:',v)
print(cnt)
