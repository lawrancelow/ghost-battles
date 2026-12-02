import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch6/in_1.json'))
tr={}
for f in sorted(glob.glob(B+'ja/batch6/work_p1/tr/t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr: print('DUP idx',i)
        tr[i]=t.replace('\\n','\n')
prob=0
KEEP=lambda x: ('dict_key' in x['flags'] or 'internal_cmp' in x['flags'])
def ph(s): return re.findall(r'%%|%[-0-9.]*[sdf]|\{[^}]*\}|\[/?[a-z_]+(?:=[^\]]*)?\]|\n|<[^>]+>',s)
missing=[]
out={}
for i,x in enumerate(inp):
    t=tr.get(i)
    if t is None or not t.strip(): missing.append(i); continue
    if KEEP(x) and t!=x['zh']: print('KEEP-CHANGED',i,x['zh'],t); prob+=1
    out[x['key']]=t
    if ph(x['zh'])!=ph(t): print('PH',i,ph(x['zh']),ph(t)); prob+=1
    for a,b in [('（','）'),('「','」'),('『','』'),('【','】'),('[',']')]:
        if t.count(a)-t.count(b)!=x['zh'].count(a)-x['zh'].count(b): print('UNBAL',i,a,t); prob+=1
    if '\t' in t: print('CTRL',i); prob+=1
    if not KEEP(x):
        zz=re.sub(r'\[[^\]]*\]|<[^>]+>','',x['zh'])
        tt=re.sub(r'\[[^\]]*\]|<[^>]+>','',t)
        nz=re.findall(r'\d+(?:\.\d+)?',zz); nt=re.findall(r'\d+(?:\.\d+)?',tt)
        if sorted(nz)!=sorted(nt) and '-v' in sys.argv: print('NUM',i,nz,nt,'|',t[:60])
        if re.search(r'[A-Za-z]{2,}',zz) and not re.search(r'[A-Za-z]',tt) and '-v' in sys.argv: print('LATINLOST',i,x['zh'][:40],t[:40])
trad=set('們這說麼還來為會對嗎沒點裡關從讓嘅咗喺唔佢哋冇嚟啲咁區預應態擊錢價個')
for i,t in tr.items():
    if i<len(inp) and KEEP(inp[i]): continue
    r=[c for c in t if c in trad and c not in inp[i]['zh'][:0]]
    if r: print('ZHRES?',i,''.join(r),t[:50].replace(chr(10),'/'))
print('count',len(out),'input',len(inp),'missing',len(missing),(missing[:5],missing[-5:]) if missing else '','problems',prob)
if not missing and prob==0 or '-w' in sys.argv:
    json.dump(out,open(B+'ja/batch6/ui_p1.json','w'),ensure_ascii=False,indent=1)
    print('written')
