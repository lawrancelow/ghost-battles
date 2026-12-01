import json,re
B='/home/claude/wt/int/godot/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_6.json'))
cache={}
def load(f):
    if f not in cache:
        try: cache[f]=json.load(open(B+f))
        except Exception as e: cache[f]=None
    return cache[f]
def walk(o,path):
    toks=re.findall(r'\.([A-Za-z0-9_]+)|\[(\d+)\]',path)
    chain=[o]
    for a,b in toks:
        if o is None: return None,chain
        try: o=o[a] if a else o[int(b)]
        except Exception: return None,chain
        chain.append(o)
    return o,chain
out=open('/home/claude/ghost-battles/i18n/ko/batch4/work_p6/ctx.txt','w')
for i,x in enumerate(d):
    r=x['refs'][0]; at=r['at']; f,_,p=at.partition(':')
    extra=''
    if f.endswith('.json') and p:
        o,chain=walk(load(f),p)
        par=chain[-2] if len(chain)>=2 else None
        if isinstance(par,list) and par and isinstance(par[0],str) and p.endswith('[1]') or (isinstance(par,list) and p.endswith('[2]') and par and isinstance(par[0],str)):
            extra='SPK='+par[0]
            if len(par)>3: extra+=' tag='+str(par[3:])
        if 'chatter_data' in f and '.pair[' in p:
            pi=int(re.search(r'pair\[(\d+)\]',p).group(1)); pr=load(f)['CHAT_DATA']['pair'][pi]
            extra='A=%s B=%s'%(pr.get('a'),pr.get('b'))
        if 'taunts' in f:
            m=re.search(r'bosses\.(\w+)',p)
            if m:
                bb=load(f)['bosses'][m.group(1)]; extra='boss='+str(bb.get('name',''))
        if 'tavern' in f and isinstance(par,dict):
            extra='obj='+json.dumps({k:v for k,v in par.items() if isinstance(v,(str,int))},ensure_ascii=False)[:200]
    refs=' ; '.join(rr['at'].split(':',1)[1] if ':' in rr['at'] else rr['at'] for rr in x['refs'][1:])
    out.write(f"{i}|{p if p else at}|{extra}|{','.join(x['flags'])}|{x['zh']!r}" + (f" ||also:{refs}" if refs else '')+'\n')
