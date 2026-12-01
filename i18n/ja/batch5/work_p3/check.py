import json,re,collections
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch5/in_3.json')); o=json.load(open(B+'ja/batch5/data_p3.json'))
prob=[]
if len(d)!=len(o): prob.append(('count',len(d),len(o)))
if [r['key'] for r in d]!=list(o): prob.append(('order',))
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for i,r in enumerate(d):
    k=r['key']; z=r['zh']; t=o.get(k,'')
    if not t.strip(): prob.append(('empty',i,k))
    if ph.findall(z)!=ph.findall(t): prob.append(('ph',i,z,t))
    for a,b in [('（','）'),('「','」'),('『','』')]:
        if t.count(a)!=t.count(b): prob.append(('pair',i,t))
    if z.count('（')!=t.count('（'): prob.append(('paren_count',i,z,t))
    # simplified/zh residue: chars that are Chinese-only grammar
    if re.search(r'[的了嗎呢吧們這個說會]',t): prob.append(('zh?',i,t))
    if re.search(r'[!?]',t) and not re.search(r'[A-Za-z]',t): prob.append(('halfwidth',i,t))
    for bad in ['ふふふ','HP','バフ','デバフ','瀕死','後衛','黄社長','龐','果報','テ・タレ','貼り紙','鬼差','へえ']:
        if bad in t: prob.append(('banned',bad,i,t))
# duplicates: same ja for different zh within same source file/level (excluding paired slots)
by=collections.defaultdict(list)
for i,r in enumerate(d): by[o[r['key']]].append(i)
dups=[(t,ix) for t,ix in by.items() if len(ix)>1]
print('problems',len(prob))
for p in prob: print(p)
print('same-ja groups',len(dups))
for t,ix in dups: print(ix,[d[i]['zh'][:20] for i in ix],t[:30])
