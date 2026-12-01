import json,re,collections
inp=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_2.json'))
out=json.load(open('/home/claude/ghost-battles/i18n/en/batch4/chatter_p2.json'))
err=[]
if len(out)!=len(inp): err.append(('count',len(out),len(inp)))
PH=re.compile(r'%[sd]|\{[A-Za-z_]+\}|\[/?[a-z_]+[^\]]*\]|\\n|\n')
allowed=set('—·~【】')
for e in inp:
    k=e['key']; t=out.get(k)
    if not t or not t.strip(): err.append(('empty',k)); continue
    if PH.findall(e['zh'])!=PH.findall(t): err.append(('ph',k,PH.findall(e['zh']),PH.findall(t)))
    bad=[c for c in t if ord(c)>127 and c not in allowed]
    if bad: err.append(('nonascii',k,''.join(bad)))
    if re.search(r'[一-鿿]',t): err.append(('cjk',k))
    if '  ' in t: err.append(('dblspace',k))
# group dup: same English, different speaker within same group
grp=collections.defaultdict(list)
for i,e in enumerate(inp):
    at=e['refs'][0]['at']
    g=re.sub(r'\.(s1|s2|end|rb|lines).*','',at.split(':')[1])
    grp[g].append((i,e['key'],out[e['key']]))
for g,L in grp.items():
    c=collections.Counter(t for _,_,t in L)
    for t,n in c.items():
        if n>1:
            idx=[i for i,_,tt in L if tt==t]
            # allowed if pairs [n][1]/[n][2] or [n][0]/[n][1]
            paths=[re.sub(r'\[\d\]$','',inp[i]['refs'][0]['at']) for i in idx]
            if len(set(paths))>1: err.append(('groupdup',g,t,idx))
print('entries',len(out),'errors',len(err))
for x in err: print(x)
