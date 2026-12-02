from lib import *
import re
rows=[]
for line in open(J+'/glossary.md'):
    if not line.startswith('|'): continue
    c=[x.strip() for x in line.strip().strip('|').split('|')]
    if len(c)<2: continue
    o,j=c[0],c[1]
    if o in('原文','---') or set(o)<=set('-'): continue
    os_=[x for x in re.split('[／/]',re.sub(r'（.*?）|\(.*?\)','',o)) if x]
    js=[x for x in re.split('[／/]',re.sub(r'（.*?）|\(.*?\)|\*','',j)) if x]
    for oo in os_:
        oo=oo.strip()
        if 2<=len(oo)<=6 and re.fullmatch(r'[一-鿿]+',oo):
            rows.append((oo,[x.strip() for x in js]))
print(len(rows))
for f in ['b5p1','b5p2','b5p3','b5p4']:
    for k,v in load(f).items():
        z=zh(k)
        for oo,js in rows:
            if oo in z and not any(x and x in v for x in js):
                print(f,k,oo,'/'.join(js)[:40],'|',z[:50],'=>',v[:70])
