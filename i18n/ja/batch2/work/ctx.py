import json,re
B='/home/claude/wt/int/godot/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch2/in_quest.json'))
cache={}
def load(f):
    if f not in cache: cache[f]=json.load(open(B+f))
    return cache[f]
def walk(o,path):
    toks=re.findall(r'\.([A-Za-z_0-9]+)|\[(\d+)\]',path)
    for a,b in toks:
        o=o[a] if a else o[int(b)]
    return o
out=[]
for i,x in enumerate(d):
    sp=''
    for r in x['refs']:
        f,p=r['at'].split(':',1)
        try:
            m=re.match(r'(.*)\[(\d+)\]\[1\](\[\d\])?$',p)
            if m:
                ent=walk(load(f),m.group(1)+'['+m.group(2)+']')
                if isinstance(ent,list) and isinstance(ent[0],str): sp=ent[0]
        except Exception as e: sp='?'+str(e)[:20]
        break
    at=x['refs'][0]['at'] if x['refs'] else ''
    fem='F' if ('_f[' in at or '.t_f' in at or 'lines_f' in at) else ''
    out.append(f"{i}\t{at.split('/')[-1][:60]}\t[{sp}{'/女' if fem else ''}]\t{x['zh']!r}"+''+(f"\t{x['flags']}" if x['flags'] else ''))
open('/home/claude/ghost-battles/i18n/ja/batch2/work/ctx.txt','w').write('\n'.join(out))
