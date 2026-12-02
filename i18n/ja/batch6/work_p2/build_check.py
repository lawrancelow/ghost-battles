import json,re,glob,collections
IN='/home/claude/ghost-battles/i18n/batch6/in_2.json'
OUT='/home/claude/ghost-battles/i18n/ja/batch6/ui_p2.json'
d=json.load(open(IN))
tr={}
for f in sorted(glob.glob('t*.tsv')):
    for ln in open(f,encoding='utf-8').read().split('\n'):
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, ('dup',i)
        tr[i]=t.replace('\\n','\n')
out={}
for i,x in enumerate(d):
    out[x['key']]=tr[i]
import sys
if '--write' in sys.argv:
    json.dump(out,open(OUT,'w',encoding='utf-8'),ensure_ascii=False,indent=1)
# checks
PH=re.compile(r'%(?:\.\d)?[sd%f]|\{[a-zA-Z_0-9]+\}|\[/?[a-z_]+(?:=[^\]]*)?\]|<[/]?b>|\n')
prob=[]
assert len(out)==len(d)
for i,x in enumerate(d):
    z=x['zh']; t=tr[i]
    if not t.strip(): prob.append((i,'empty'))
    pz=PH.findall(z); pt=PH.findall(t)
    if 'dict_key' in x['flags']:
        if t!=z: prob.append((i,'dict_key changed'))
        continue
    if pz!=pt:
        if sorted(pz)==sorted(pt) and not any(p.startswith('%') for p in pz if pz.index(p)!=pt.index(p)):
            prob.append((i,'order(tag)',pz,pt))
        else: prob.append((i,'ph',pz,pt))
    # leading/trailing whitespace for fragments
    for side,fn in (('lead',lambda s:s[:1]),('trail',lambda s:s[-1:])):
        a,b=fn(z),fn(t)
        if (a in ' \u3000')!=(b in ' \u3000'): prob.append((i,side+'-space',repr(z[:6]),repr(t[:6])))
    for o,c in ('「」','『』','（）','【】','〔〕'):
        if t.count(o)!=t.count(c): prob.append((i,'pair'+o))
    # zh-only chars residue (simplified/trad-only that are not jp usage)
    if re.search(r'[們這嗎呢啲嘅咗喺冇係佢嚟睇攞嘢唔噉咁]',t): prob.append((i,'zh residue'))
for p in prob: print(p, d[p[0]]['zh'][:40], '=>', tr[p[0]][:50])
print('count',len(out),'problems',len(prob))
# same zh -> different ja
g=collections.defaultdict(set)
for i,x in enumerate(d): g[x['zh']].add(tr[i])
print('same-zh diff:',[(k,v) for k,v in g.items() if len(v)>1])
