import json,re
G='/home/claude/wt/int/godot/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_2.json'))
cache={}
def res(at):
    f,p=at.split(':',1)
    if f not in cache: cache[f]=json.load(open(G+f))
    o=cache[f]
    for tok in re.findall(r'\.([^.\[]+)|\[(\d+)\]',p):
        o=o[tok[0]] if tok[0] else o[int(tok[1])]
    return o
diff=0
for i,x in enumerate(d):
    for r in x['refs']:
        try: v=res(r['at'])
        except Exception as e: print(i,'ERR',r['at'],e); continue
        vals=v if isinstance(v,list) else [v]
        if x['zh'] not in [s for s in vals if isinstance(s,str)]:
            diff+=1; print(i,r['at'],'\n   IN :',x['zh'],'\n   CUR:',json.dumps(v,ensure_ascii=False)[:300])
print('diff',diff)
