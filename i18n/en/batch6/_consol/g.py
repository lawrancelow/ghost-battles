import sys,re
from corpus import *
zh,tr,files,meta=load()
mode=sys.argv[1]; pat=sys.argv[2]; scope=sys.argv[3] if len(sys.argv)>3 else ''
rx=re.compile(pat)
for n in tr:
    if scope and not re.match(scope,n): continue
    for k,v in tr[n].items():
        z=zh.get(k,k)
        hit = rx.search(z) if mode=='z' else rx.search(v)
        if hit: print(n,k,'|',z.replace('\n','⏎')[:110],'=>',v.replace('\n','⏎')[:230])
