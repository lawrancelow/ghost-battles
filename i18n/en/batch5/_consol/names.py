import re,collections,sys
from corpus import *
zh,tr,files=load()
names={}
for n in ('b1item','b1ghost'):
    for k,v in tr[n].items():
        if 2<=len(k)<=8 and re.fullmatch(r'[一-鿿]+',k): names[k]=v
for n in [x for x in tr if x.startswith('b5')]:
    for k,v in tr[n].items():
        z=zh[k]
        if 2<=len(z)<=7 and re.fullmatch(r'[一-鿿]+',z): names.setdefault(z,v)
names={k:v for k,v in names.items() if len(k)>=3 or k in sys.argv[1:]}
miss=collections.defaultdict(list)
for n,d in tr.items():
    if not n.startswith('b5'): continue
    for k,v in d.items():
        z=zh[k]
        if z in names: continue
        for nm,en in names.items():
            if nm in z:
                if any(nm!=o and nm in o and o in z for o in names): continue
                core=re.sub(r'\s*\(.*?\)','',en).lower()
                if core not in v.lower():
                    miss[(nm,en)].append((n,k,z[:45],v[:110]))
for (nm,en),l in sorted(miss.items(),key=lambda x:-len(x[1])):
    print(f'## {nm} => {en}  [{len(l)}]')
    for x in l[:4]: print('    ',x)
