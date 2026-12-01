import lib,re,collections,json
PR=['俺','おれ','僕','ぼく','わし','わたくし','わたし','私','あたし','おいら','我ら','あっし']
pat=re.compile('|'.join(PR))
S=lib.src()
inv=collections.defaultdict(collections.Counter)
# p2 via ctx
lid=json.load(open('../work_p2/lid.json')); k2l={k:l for l,ks in lid.items() for k in ks}
spk={}; A=B=None
for line in open('../work_p2/ctx.txt'):
    m=re.match(r'===== .*? A=([^ ]*) B=([^ ]*)',line)
    if m: A,B=m.group(1).split('/')[0],m.group(2).split('/')[0]; continue
    m=re.match(r'===== (\S+)',line)
    if m: A=B=None; cur=m.group(1)
    p=line.split('\t')
    if len(p)>=3 and p[0].startswith('L'):
        s=p[1]; s={'A':A,'B':B}.get(s,s) or s
        spk[p[0]]=s
p2=lib.load('b4p2')
for k,v in p2.items():
    s=spk.get(k2l.get(k),'?')
    for x in pat.findall(v): inv['p2:'+s][x]+=1
for n in lib.FILES:
    if n in('b4p2','b1i','b1g'): continue
    for k,v in lib.load(n).items():
        e=S.get(k); 
        if not e: continue
        ids=set()
        for r in e['refs']:
            m=re.search(r'named\.(\w+)|GHOSTS\.(\w+)|CHATTER\.(\w+)|bosses\.(\w+)|BOND_RECRUIT\.(\w+)|SCARE\.(\w+)',r['at'])
            if m: ids.add([g for g in m.groups() if g][0])
            if 'ctx' in r and r['ctx'].startswith('講者：'): ids.add('spk:'+r['ctx'][3:])
        for x in pat.findall(v):
            for i in ids: inv[i][x]+=1
for c,ct in sorted(inv.items()):
    if len(ct)>1: print(c,dict(ct))
