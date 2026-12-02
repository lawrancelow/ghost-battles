import collections,re
from corpus import *
zh,tr,files,meta=load()
def nz(s):
    s=re.sub(r'<[^>]+>|\[/?[a-z_]+(=[^\]]*)?\]','',s)
    s=s.replace('\n','').replace('\\n','')
    s=re.sub(r'[\s　]+','',s)
    return s
def ne(s):
    s=re.sub(r'<[^>]+>|\[/?[a-z_]+(=[^\]]*)?\]','',s)
    return re.sub(r'\s+',' ',s.replace('\\n',' ')).strip()
by=collections.defaultdict(list)
for n in tr:
    if not n.startswith('b6'): continue
    for k,v in tr[n].items():
        by[nz(zh[k])].append((n,k,v))
cnt=0
for z,L in by.items():
    if len(L)<2: continue
    vs=set(ne(v) for _,_,v in L)
    if len(vs)>1:
        cnt+=1
        print('##',z[:100])
        for n,k,v in L: print('   ',n,k,ne(v)[:220])
print('groups',cnt)
