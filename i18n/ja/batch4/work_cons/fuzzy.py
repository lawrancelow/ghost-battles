import lib,collections,re,difflib
norm=lambda s:re.sub(r'[\s，。！？、…—「」『』（）()!?,.~～：:；;\-]','',s or '')
items=[]
for n in lib.FILES:
    if n.startswith('b1') or n=='b2f': continue
    d=lib.load(n)
    for k,v in d.items():
        z=lib.zh(k); e=lib.src().get(k,{})
        items.append((n,k,norm(z),v,z))
# bucket by first 4 chars for speed
idx=collections.defaultdict(list)
for it in items:
    if len(it[2])>=6: idx[it[2][:3]].append(it)
seen=0
for key,L in idx.items():
    for i in range(len(L)):
        for j in range(i+1,len(L)):
            a,b=L[i],L[j]
            if a[0]==b[0]: continue
            if not (a[0].startswith('b4') or b[0].startswith('b4')): continue
            r=difflib.SequenceMatcher(None,a[2],b[2]).ratio()
            if r>=0.8 and a[3]!=b[3]:
                seen+=1
                print('## %.2f'%r); print('  ',a[0],a[1],a[4],'|',a[3]); print('  ',b[0],b[1],b[4],'|',b[3])
print('total',seen)
