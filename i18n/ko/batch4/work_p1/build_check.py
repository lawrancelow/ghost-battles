import json,re,glob,sys,collections
BASE='/home/claude/ghost-battles/i18n'
ins=json.load(open(f'{BASE}/batch4/in_1.json'))
tr={}
for f in sorted(glob.glob(f'{BASE}/ko/batch4/work_p1/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr: print('DUP IDX',i)
        tr[i]=t
out={}; err=0
for i,e in enumerate(ins):
    if i not in tr: print('MISSING',i,e['zh']); err+=1; continue
    out[e['key']]=tr[i]
extra=set(tr)-set(range(len(ins)))
if extra: print('EXTRA',extra); err+=1
def ph(s): return re.findall(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n',s)
han=re.compile(r'[一-鿿㐀-䶿]')
for i,e in enumerate(ins):
    t=tr.get(i,''); z=e['zh']
    internal=set(e['flags'])&{'dict_key','internal_cmp'}
    if not t.strip(): print('EMPTY',i); err+=1
    if internal:
        if t!=z: print('INTERNAL CHANGED',i); err+=1
        continue
    if sorted(ph(t))!=sorted(ph(z)) : print('PH',i,ph(z),ph(t)); err+=1
    zp=z.count('（')+z.count('(') ; tp=t.count('(')+t.count('（')
    if zp!=tp: print('PAREN',i,zp,tp,z,'|',t); err+=1
    if han.search(t): print('HAN',i,t); err+=1
    if '쪽지' in t and '쪽지' not in ('',) and i not in (391,392,393,394,395,396): print('JJOKJI?',i,t)
    if '\t' in t: print('TAB',i); err+=1
# same group duplicate check
grp=collections.defaultdict(list)
for i,e in enumerate(ins):
    if set(e['flags'])&{'dict_key','internal_cmp'}: continue
    at=e['refs'][0]['at']
    g=re.sub(r'\[\d+\](\[\d+\])*$','',at.split(':',1)[1])
    g=re.sub(r'\.(ev|pat)(\[\d+\])?$','',g)
    grp[g].append(i)
for g,ids in grp.items():
    c=collections.Counter(tr[i] for i in ids)
    for t,n in c.items():
        if n>1: print('SAME-IN-GROUP',g,t)
allc=collections.Counter(out.values())
d=[(t,n) for t,n in allc.items() if n>1]
print('global identical translations:',d)
print('count in',len(ins),'out',len(out),'errors',err)
if '--write' in sys.argv and err==0:
    json.dump(out,open(f'{BASE}/ko/batch4/chatter_p1.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('written')
