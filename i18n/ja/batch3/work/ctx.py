import json,re
B='/home/claude/wt/int/godot/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_3.json'))
G=json.load(open('/home/claude/ghost-battles/i18n/ja/batch1/names_ghost.json'))
I=json.load(open('/home/claude/ghost-battles/i18n/ja/batch1/names_item.json'))
cache={}
def load(f):
    if f not in cache: cache[f]=json.load(open(B+f))
    return cache[f]
def walk(o,path):
    for a,b in re.findall(r'\.([A-Za-z_0-9]+)|\[(\d+)\]',path):
        o=o[a] if a else o[int(b)]
    return o
out=[];seen=set()
for i,x in enumerate(d):
    f,p=x['refs'][0]['at'].split(':',1)
    m=re.match(r'(\.MAPS\[\d+\]\.beats\[\d+\])',p)
    if m:
        grp=f+m.group(1)
        if grp not in seen:
            seen.add(grp); sc=walk(load(f),m.group(1))
            out.append(f"\n=== {sc.get('id')} title={sc['scene'].get('title')}")
            for li,l in enumerate(sc['scene'].get('lines',[])):
                out.append(f"   L{li} [{l[0]}] {l[2] if len(l)>2 else l}")
            if sc['scene'].get('av'): out.append(f"   av={sc['scene']['av']}")
        out.append(f"{i}\t{p[len(m.group(1)):]}\t[{x['speaker']}]\t{x['zh']}")
        continue
    m=re.match(r'\.(GHOSTS|ABIL|SKILLS|FOD)\.([a-z_0-9]+)',p)
    if m:
        grp=f+m.group(2)
        if grp not in seen:
            seen.add(grp)
            gh=load(f)['GHOSTS'].get(m.group(2),{}); nm=gh.get('name','')
            sk=load(f).get('SKILLS',{}).get(m.group(2),{}).get('name','')
            fod=load(f).get('FOD',{}).get(m.group(2),{}).get('name','')
            out.append(f"\n=== {m.group(2)} 名={nm}→{G.get(nm,I.get(nm,'?'))} 技={sk}→{G.get(sk,I.get(sk,'?'))} FOD={fod}→{G.get(fod,I.get(fod,'?'))}")
    out.append(f"{i}\t{p}\t[{x['speaker']}]\t{x['zh']}")
open('/home/claude/ghost-battles/i18n/ja/batch3/work/ctx.txt','w').write('\n'.join(out))
