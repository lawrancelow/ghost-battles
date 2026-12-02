import sys,re
from corpus import *
zh,tr,files,meta=load()
idx={}
for n in tr:
    if n.startswith('b6'):
        for i,k in enumerate(tr[n]): idx[(n,i+1)]=k
def show(k):
    ns=[n for n in tr if k in tr[n]]
    if not ns: print('??',k); return
    n=ns[0]
    print('==',n,k,zh.get(k,k).replace('\n','⏎')[:200]); print('  =>',repr(tr[n][k]))
for a in sys.argv[1:]:
    if ':' in a:
        p,i=a.split(':'); show(idx[('b6'+p,int(i))])
    else: show(a)
