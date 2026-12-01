#!/usr/bin/env python3
# 組裝 chatter_p2.json 並核對：python3 build_check.py
import json,glob,re,collections
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_2.json'))
tr={}
for f in sorted(glob.glob(B+'ko/batch4/work_p2/t_*.txt')):
    for n,l in enumerate(open(f),1):
        l=l.rstrip('\n')
        if not l: continue
        i,t=l.split('\t',1); i=int(i)
        assert i not in tr, ('dup',i,f)
        tr[i]=t
out={}
for i,r in enumerate(d):
    out[r['key']]=tr.get(i,'')
json.dump(out,open(B+'ko/batch4/chatter_p2.json','w'),ensure_ascii=False,indent=1)
miss=[i for i in range(len(d)) if i not in tr]; empty=[i for i,t in tr.items() if not t.strip()]
extra=[i for i in tr if i>=len(d)]
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|\\n')
bad=[]
for i,r in enumerate(d):
    if i in tr and ph.findall(r['zh'])!=ph.findall(tr[i]): bad.append((i,ph.findall(r['zh']),ph.findall(tr[i])))
han=[(i,t) for i,t in tr.items() if re.search(r'[一-鿿぀-ヿ]',t)]
lat=collections.Counter(w for t in tr.values() for w in re.findall(r'[A-Za-z][A-Za-z0-9\']*',t))
pct=[(i) for i,r in enumerate(d) if r['zh'].count('%')!=tr.get(i,'').count('%')]
par=[(i) for i,r in enumerate(d) if (r['zh'].count('（')+r['zh'].count('('))!=tr.get(i,'').count('(')]
print('條數 in=%d out=%d 漏=%d 空=%d 多=%d'%(len(d),len(out),len(miss),len(empty),len(extra)))
print('佔位符不符',bad)
print('% 不符',pct)
print('括號數不符',[(i,d[i]['zh'],tr[i]) for i in par])
print('漢字/假名',han)
print('拉丁字',dict(lat))
# 同一組不同 key 同譯文
grp=collections.defaultdict(list)
for i,r in enumerate(d):
    g=re.sub(r'\.(lines|end|s1|s2|x|a|b|rb).*$','',r['refs'][0]['at'])
    grp[g].append(i)
dups=[]
for g,ids in grp.items():
    c=collections.defaultdict(list)
    for i in ids: c[tr.get(i)].append(i)
    for t,l in c.items():
        if len(l)>1 and len({d[x]['zh'] for x in l})>1: dups.append((g,t,l))
print('同組異原文同譯',dups)
long=[(i,len(t)) for i,t in tr.items() if len(t)>120]
print('超長(>120)',long)
