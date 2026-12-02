import re,collections
from corpus import load6
C=load6()
def norm(s): return re.sub(r'[\s　。，、！？!?,.：:；;…—\-「」『』“”‘’（）()《》〈〉・·~～]','',s)
g=collections.defaultdict(list)
for t,p,k,zh,yue,ko,refs,n,fl in C:
    if set(fl)&{'dict_key','internal_cmp'}: continue
    g[norm(zh)].append((t,n,k,zh,ko))
out=[]
for z,L in g.items():
    kos=set(norm(x[4]) for x in L)
    if len(kos)>1 and len(set(x[0] for x in L))>1:
        out.append((z,L))
out.sort(key=lambda x:len(x[0]))
for z,L in out:
    print('##',z)
    for t,n,k,zh,ko in L: print(f'   {t}#{n} {k} | {zh!r} → {ko!r}')
print(len(out),'groups')
