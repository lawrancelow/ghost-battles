import json,re
G='/home/claude/wt/int/godot/'
cache={}
def load(p):
    if p not in cache: cache[p]=json.load(open(G+p))
    return cache[p]
def resolve(at):
    m=re.match(r'(.+?\.json):(.*)',at)
    if not m: return None
    f,path=m.groups()
    try: d=load(f)
    except Exception: return None
    toks=re.findall(r'\.([^.\[\]]+)|\[(\d+)\]',path)
    seq=[]
    for a,b in toks: seq.append(a if a else int(b))
    # find speaker: walk until list of [speaker,[...]]
    cur=d; trail=[]
    for t in seq:
        trail.append(cur)
        try: cur=cur[t] if not isinstance(t,str) or isinstance(cur,dict) else cur[int(t)]
        except Exception: return None
    return trail
d=json.load(open('batch2/in_quest.json'))
res={}
for i,x in enumerate(d):
    for r in x['refs']:
        if 'lines' in r['at'] or 'recruit' in r['at']:
            m=re.match(r'(.+?\.json):(.*)',r['at']); 
            if not m: continue
            path=m.group(2)
            # strip trailing [1] or [1][k]
            mm=re.match(r'(.*\[\d+\])\[1\](\[\d\])?$',path)
            if not mm: continue
            tr=resolve(m.group(1)+':'+mm.group(1)+'[0]')
            if tr is None: continue
            try:
                f=m.group(1); dd=load(f)
                toks=re.findall(r'\.([^.\[\]]+)|\[(\d+)\]',mm.group(1))
                cur=dd
                for a,b in toks: cur=cur[a] if a else cur[int(b)]
                res[i]=cur[0]
            except Exception as e: pass
            break
json.dump(res,open('en/batch2/_work/spk.json','w'),ensure_ascii=False)
print(len(res))
