import corpus,re,collections
C=corpus.load()
def n(s): return re.sub(r'[\s，。！？、…—「」『』：；,.!?\-~～（）()·・“”‘’]','',s)
g=collections.defaultdict(list)
for c in C:
    if c[3]=='?': continue
    g[n(c[3])].append(c)
out=[]
for k,L in g.items():
    if not any(c[0].startswith('b5') for c in L): continue
    kos=set(n(c[5]) for c in L)
    if len(kos)>1 and len(k)>0:
        out.append((k,L))
print(len(out))
with open('dup_norm.txt','w') as f:
    for k,L in out:
        f.write('## '+k+'\n')
        for c in L: f.write(f'  {c[0]} {c[2]} {corpus.refs(c[6])[:60]} | {c[5]}\n')
