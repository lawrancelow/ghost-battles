import sys,collections
from corpus import load6,loadall
ALL='--all' in sys.argv
C=loadall() if ALL else load6()
T=[a for a in sys.argv[1:] if a!='--all']
# 格式：中文=候選1|候選2
for spec in T:
    zh,_,cands=spec.partition('=')
    cands=[c for c in cands.split('|') if c]
    hit=collections.Counter(); rows=[]
    for x in C:
        if zh in x[3]:
            m=[c for c in cands if c in x[5]]
            tag=m[0] if m else '—'
            hit[tag]+=1
            rows.append((tag,x))
    print(f'### {zh}: {dict(hit)}')
    for tag,x in rows:
        if tag=='—' or len(cands)>1 and '-v' in sys.argv:
            print(f'   [{tag}] {x[0]}#{x[7]} {x[2]} {"/".join(x[8] or [])}| {x[3][:70]!r} → {x[5][:90]!r}')
