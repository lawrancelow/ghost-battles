import json,re,collections
B='/home/claude/ghost-battles/i18n'
d=json.load(open(f'{B}/batch4/in_4.json'))
rows=[l.split('\t') for l in open('dump.tsv').read().split('\n')]
tr={}
prev=None
for f in ['t1.tsv','t2.tsv','t3.tsv']:
    for l in open(f).read().strip('\n').split('\n'):
        i,t=l.split('\t',1); i=int(i)
        if t=='=': t=prev
        assert i not in tr,i
        tr[i]=t; prev=t
assert sorted(tr)==list(range(len(d))),(len(tr),len(d))
out={}
for i,e in enumerate(d): out[e['key']]=tr[i]
json.dump(out,open(f'{B}/ja/batch4/chatter_p4.json','w'),ensure_ascii=False,indent=1)
# checks
print('輸入',len(d),'輸出',len(out))
bad=[]
def ph(s): return re.findall(r'%[sd]|\{[A-Za-z_0-9]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n',s)
for i,e in enumerate(d):
    z=e['zh'];t=out[e['key']]
    if not t.strip(): bad.append((i,'空'))
    if set(e['flags'])&{'internal_cmp','dict_key'} and t!=z: bad.append((i,'internal'))
    if ph(z)!=ph(t): bad.append((i,'佔位符',ph(z),ph(t)))
    if z.count('（')!=t.count('（') or t.count('（')!=t.count('）'): bad.append((i,'括號',z,t))
    if re.search(r'[!?]',t): bad.append((i,'半形!?',t))
    if re.search(r'[們这這說沒麼嘅咗喺唔佢冇嚟啲睇畀咁乜嘢龐黃妳]',t): bad.append((i,'中文殘留?',t))
    for w in ['ふふふ','黄社長','HP ','社長室','果報','冥街夜市','鬼差','バフ','デバフ']:
        if w in t: bad.append((i,'勿用',w,t))
print('問題',len(bad))
for b in bad: print(' ',b)
# same group, different slot, identical translation
grp=collections.defaultdict(list)
for r in rows:
    g=r[2].split('[')[0]; slot=r[2].split('.')[0]
    grp[g].append((slot,tr[int(r[0])]))
dup=0
for g,v in grp.items():
    seen={}
    for slot,t in v:
        if t in seen and seen[t]!=slot: print('同組同句',g,seen[t],slot,t); dup+=1
        seen.setdefault(t,slot)
# global identical translations across different zh
rev=collections.defaultdict(set)
for i,e in enumerate(d): rev[tr[i]].add(e['zh'][:0]+e['refs'][0]['at'].split('named.')[-1].split('[')[0])
for t,s in rev.items():
    if len(s)>1: print('跨角色同譯',s,t)
print('同組重複',dup)
