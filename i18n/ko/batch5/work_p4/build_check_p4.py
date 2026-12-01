import json,re,glob,collections,sys
R='/home/claude/ghost-battles/i18n'
src=json.load(open(f'{R}/batch5/in_4.json'))
tr={}
for f in sorted(glob.glob('tr_*.txt')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,_,t=ln.partition(' ')
        i=int(i)
        if i in tr: print('DUP idx',i,f)
        tr[i]=t
out={}
err=0
for i,e in enumerate(src):
    if i not in tr or not tr[i].strip():
        print('MISSING',i,e['zh']); err+=1; continue
    out[e['key']]=tr[i]
extra=set(tr)-set(range(len(src)))
if extra: print('EXTRA',extra); err+=1
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n')
for i,e in enumerate(src):
    k=e['key']; z=e['zh']; t=out.get(k,'')
    a=ph.findall(z); b=ph.findall(t)
    if sorted(a)!=sorted(b): print('PH',i,a,b); err+=1
    if '\n' in z or '\n' in t:
        if z.count('\n')!=t.count('\n'): print('NL',i); err+=1
    cjk=re.findall(r'[一-鿿㐀-䶿]',t)
    if cjk: print('CJK',i,cjk); err+=1
    if '\t' in t: print('TAB',i); err+=1
    # paren balance
    zp=z.count('（')+z.count('(')
    tp=t.count('(')+t.count('（')
    if zp!=tp: print('PAREN',i,zp,tp,'|',z,'|',t)
    lat=re.findall(r'[A-Za-z][A-Za-z\-\.\']*',ph.sub('',t))
    if lat: print('LATIN',i,lat)
json.dump(out,open(f'{R}/ko/batch5/data_p4.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('count',len(out),'/',len(src),'errors',err)
# same Korean for different zh (outside known variant pairs)
inv=collections.defaultdict(set)
for i,e in enumerate(src): inv[out.get(e['key'])].add(e['zh'])
for t,z in inv.items():
    if len(z)>1: print('SAMEKO',t,'<=',' / '.join(z))
