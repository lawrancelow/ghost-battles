import json,glob,re,collections,sys
B='/home/claude/ghost-battles/i18n'
src=json.load(open(f'{B}/batch4/in_4.json'))
tr={}
for f in sorted(glob.glob(f'{B}/ko/batch4/work_p4/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        ids,txt=ln.split('\t',1)
        for i in ids.split(','):
            i=int(i)
            if i in tr: print('DUP idx',i,f)
            tr[i]=txt
out={}; err=0
for i,r in enumerate(src):
    if i not in tr or not tr[i].strip(): print('MISSING',i,r['zh']); err+=1; continue
    out[r['key']]=tr[i]
extra=set(tr)-set(range(len(src)))
if extra: print('EXTRA',extra); err+=1
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n')
allow_han={'露骨','精'}
lat=collections.Counter()
for i,r in enumerate(src):
    t=out.get(r['key'],'')
    if ph.findall(r['zh'])!=ph.findall(t): print('PH',i,r['zh'],'|',t); err+=1
    han=re.findall(r'[一-鿿]+',t)
    if [h for h in han if h not in allow_han]: print('HAN',i,t); err+=1
    if re.search(r'[぀-ヿ]',t): print('KANA',i,t); err+=1
    if re.search(r'["\']',t): print('ASCIIQ',i,t); err+=1
    if re.search(r'[「」『』]',t): print('CJKQ',i,t); err+=1
    if '  ' in t or t!=t.strip(): print('SPACE',i,repr(t)); err+=1
    for w in re.findall(r'[A-Za-z][A-Za-z0-9\-]*',t): lat[w]+=1
    # parens balance
    for a,b in ['()','‘’','“”']:
        if t.count(a)!=t.count(b): print('PAREN',i,t); err+=1
# same ghost group: different slots with identical text
grp=collections.defaultdict(list)
for i,r in enumerate(src):
    a=r['refs'][0]['at']; m=re.search(r'named\.(\w+)\[(\d+)\]',a)
    grp[m.group(1)].append((m.group(2),i,out[r['key']]))
for g,l in grp.items():
    seen={}
    for slot,i,t in l:
        if t in seen and seen[t]!=slot: print('SAMELINE',g,i,t); err+=1
        seen.setdefault(t,slot)
# cross-ghost identical lines
c=collections.defaultdict(set)
for g,l in grp.items():
    for slot,i,t in l: c[t].add(g)
for t,gs in c.items():
    if len(gs)>1: print('CROSSGHOST',gs,t)
print('Latin words:',dict(lat))
print('entries',len(src),'out',len(out),'errors',err)
if '--write' in sys.argv and err==0:
    json.dump(out,open(f'{B}/ko/batch4/chatter_p4.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('written')
