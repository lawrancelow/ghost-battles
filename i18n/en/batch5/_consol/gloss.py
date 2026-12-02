import re,json,collections
from corpus import *
zh,tr,files=load()
G=open(R+'en/glossary.md').read()
rows=[]
for line in G.splitlines():
    if not line.startswith('|') or '---' in line: continue
    c=[x.strip() for x in line.strip('|').split('|')]
    if len(c)<2 or c[0] in('中文',): continue
    rows.append(c)
# banned
banned=set()
for c in rows:
    if len(c)>=3:
        for b in re.split(r'[、／,]',c[2]):
            b=b.strip().strip('*')
            b=re.sub(r'（.*?）|\(.*?\)','',b).strip()
            if b and re.match(r'^[A-Za-z][A-Za-z \-\.\']+$',b) and len(b)>2 and b not in('定','b2'): banned.add(b)
hits=collections.Counter()
for n,d in tr.items():
    if not n.startswith('b5'): continue
    for k,v in d.items():
        for b in banned:
            if re.search(r'(?<![A-Za-z])'+re.escape(b)+r'(?![A-Za-z])',v):
                print('BANNED',n,k,b,'|',zh.get(k)[:60],'=>',v[:150])
# term check: zh term single, en bold
pairs=[]
for c in rows:
    z=c[0]; e=re.findall(r'\*\*(.+?)\*\*',c[1]) or [c[1]]
    for zz in re.split(r'[／、]',re.sub(r'（.*?）','',z)):
        zz=zz.strip()
        if 2<=len(zz)<=6 and re.fullmatch(r'[一-鿿]+',zz):
            pairs.append((zz,[x.strip() for x in re.split(r'／',e[0])]))
miss=collections.defaultdict(list)
for n,d in tr.items():
    if not n.startswith('b5'): continue
    for k,v in d.items():
        z=zh.get(k,'')
        for zz,es in pairs:
            if zz in z:
                core=[re.sub(r'（.*?）|\(.*?\)','',x).strip() for x in es]
                if not any(cc.lower()[:max(4,len(cc)-2)] in v.lower() for cc in core if cc):
                    miss[(zz,es[0])].append((n,k,z[:50],v[:120]))
for (zz,e),l in sorted(miss.items(),key=lambda x:-len(x[1])):
    print('\n##',zz,'=>',e,len(l))
    for x in l[:6]: print('  ',x)
