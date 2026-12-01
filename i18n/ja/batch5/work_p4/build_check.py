import json,glob,re,collections,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_4.json'))
tr={}
for f in sorted(glob.glob(B+'ja/batch5/work_p4/tr/t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        assert int(i) not in tr, ('dup idx',i)
        tr[int(i)]=t
prob=[]
out={}
for i,e in enumerate(inp):
    t=tr.get(i)
    if not t: prob.append((i,'missing')); continue
    out[e['key']]=t
    z=e['zh']
    # placeholders
    for pat in [r'%[sd]',r'\{[a-z_]+\}',r'\[/?[a-z]+[^\]]*\]',r'\\n',r'\n']:
        a=sorted(re.findall(pat,z)); b=sorted(re.findall(pat,t))
        if a!=b: prob.append((i,'ph',pat,z,t))
    if re.findall(r'%[sd]',z)!=re.findall(r'%[sd]',t): prob.append((i,'order',z,t))
    for c in ['（','）','「','」','『','』']:
        pass
    if t.count('（')!=t.count('）') or t.count('「')!=t.count('」') or t.count('『')!=t.count('』'): prob.append((i,'bracket',t))
    if z.count('（')!=t.count('（'): prob.append((i,'paren-count',z,t))
    if '\u3000' in z and '\u3000' not in t: prob.append((i,'ideospace',t))
    # simplified/traditional-only residue chars typical of Chinese not used in JP
    if re.search(r'[們這個嗎呢啊喇咗嘅佢唔冇係嚟]',t): prob.append((i,'zh-residue',t))
    if re.search(r'[!?]',t) and not re.search(r'[A-Za-z]',t): prob.append((i,'halfwidth-punct',t))
assert len(tr)==len(inp), (len(tr),len(inp))
json.dump(out,open(B+'ja/batch5/data_p4.json','w'),ensure_ascii=False,indent=1)
print('entries',len(out),'input',len(inp),'empty',sum(1 for v in out.values() if not v.strip()))
# same-zh-different / same-ja for different zh within same file group
byja=collections.defaultdict(list)
for i,e in enumerate(inp): byja[tr[i]].append(i)
print('problems',len(prob))
for p in prob: print(p)
print('dup ja groups:')
for k,v in byja.items():
    if len(v)>1: print(v,k,[inp[j]['zh'] for j in v])
