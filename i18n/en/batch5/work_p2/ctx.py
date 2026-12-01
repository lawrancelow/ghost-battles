import json,re,sys
sys.path.insert(0,'.')
from lk import pairs
G='/home/claude/wt/int/godot/'
zh2en={}
for z,e,f in pairs: zh2en.setdefault(z,e)
src=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_2.json'))
files={}
def get(path):
    f,p=path.split(':',1)
    if f not in files: files[f]=json.load(open(G+f))
    o=files[f]; toks=re.findall(r'\.([^.\[]+)|\[(\d+)\]',p)
    objs=[o]
    for a,b in toks:
        o=o[a] if a else o[int(b)]; objs.append(o)
    return objs,toks
def nm(x):
    if isinstance(x,list): x=x[-1] if len(x)>1 else x[0]
    return f"{x} [{zh2en.get(x,'?')}]"
out=[]
for i,e in enumerate(src):
    r=e['refs'][0]['at']; objs,toks=get(r)
    f=r.split(':')[0]; info=''
    if 'legion' in f:
        sect=toks[0][0]; gid=toks[1][0]; L=files[f]
        if sect in('GHOSTS','SKILLS','ABIL'):
            g=L['GHOSTS'].get(gid,{}); info=f"{gid} {nm(g.get('name',''))} 稱號:{g.get('title','')} 技能:{L['SKILLS'].get(gid,{}).get('name','')}"
            if sect=='ABIL':
                a=L['ABIL'][gid]; info+=f" act:{a['act'].get('name')} fx:{json.dumps(a['act'].get('fx'),ensure_ascii=False)[:200]}"
            if sect=='SKILLS': info+=' '+json.dumps({k:v for k,v in L['SKILLS'][gid].items() if k not in('desc','name')},ensure_ascii=False)
        elif sect=='LEG':
            info=f"{gid} {nm(L['LEG'][gid]['name'])}"
    elif 'joss' in f:
        if toks[0][0]=='LETTERS':
            L=files[f]['LETTERS'][int(toks[1][1])]; info=f"{L['id']} who:{L['who']} item:{nm(L['item'])} pool:{L['pool']}"
            if 'ghost' in L: info+=f" ghost:{L['ghost']}"
        else: info=f"{toks[0][0]}.{toks[1][0] if len(toks)>1 else ''}"
            
    elif 'equip' in f:
        if toks[0][0]=='ITEMS':
            it=files[f]['ITEMS'][toks[1][0]]; info=f"{it['id']} {nm(it['n'])} slot:{it.get('slot')} kind:{it.get('kind')}"
        else: info=f"{toks[0][0]}.{toks[1][0]} n:{nm(files[f][toks[0][0]][toks[1][0]].get('n',''))}" if isinstance(files[f][toks[0][0]][toks[1][0]],dict) else toks[0][0]
    out.append(f"#{i} {e['key']} | {r.split(':')[1]} | {info} | flags:{e['flags']} nrefs:{len(e['refs'])}\n  ZH: {e['zh']}\n  YUE: {e['yue']}")
open('ctx.txt','w').write('\n'.join(out))
print(len(out))
