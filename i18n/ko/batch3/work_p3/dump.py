import json,re,sys
G='/home/claude/wt/int/godot/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_3.json'))
cache={}
def load(f):
    if f not in cache: cache[f]=json.load(open(G+f))
    return cache[f]
tok=re.compile(r'\.([A-Za-z_0-9一-鿿]+)|\[(\d+)\]|\["([^"]*)"\]')
def walk(f,p):
    n=load(f); chain=[n]
    for m in tok.finditer(p):
        k = m.group(1) if m.group(1) is not None else (int(m.group(2)) if m.group(2) is not None else m.group(3))
        try: n=n[k]
        except Exception: return None,chain
        chain.append(n)
    return n,chain
for i,x in enumerate(d):
    r=x['refs'][0]; f,p=r['at'].split(':',1)
    n,ch=walk(f,p)
    spk=x['speaker']
    if not spk:
        if isinstance(n,list) and n and isinstance(n[0],str): spk=n[0]
        elif len(ch)>=2 and isinstance(ch[-2],list) and ch[-2] and isinstance(ch[-2][0],str) and p.endswith(('[1]','[2]')) and 'lines' in p: spk=ch[-2][0]
    loc=re.sub(r'\.scene','',p)
    print(f"{i}\t{f.split('/')[-1][:-5]}{loc}\t{spk}\t{x['zh']}\t||{x['yue']}" + ("\t#"+",".join(x['flags']) if x['flags'] else ''))
