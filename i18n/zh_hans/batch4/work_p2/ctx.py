import json,re,opencc,collections
B='/home/claude/ghost-battles/i18n/'
G='/home/claude/wt/int/godot/'
cc=opencc.OpenCC('t2s')
d=json.load(open(B+'batch4/in_2.json'))
n30=json.load(open(G+'data/n30_data.json'))['GHOSTS']
NAMES={'xiaozhi':'小紙','eguiking':'餓鬼王','toyol':'Toyol','laojiang':'老殭','pontianak':'Pontianak','pocong':'Pocong','penanggal':'Penanggal','mengpo':'孟婆','baiwu':'白無常','heiwu':'黑無常','tianhua':'天花姐','hr':'冼小姐'}
def nm(g):
    if g in NAMES: return NAMES[g]
    if g in n30: return n30[g].get('name',g)
    return g
# file order
order={}
def walk(o,p,f):
    if isinstance(o,dict):
        for k,v in o.items(): walk(v,p+'.'+k,f)
    elif isinstance(o,list):
        for i,v in enumerate(o): walk(v,p+f'[{i}]',f)
    else:
        order.setdefault(f+':'+p,len(order))
for f in ['data/nat/chatter_data.json','data/nat/bonds_data.json']:
    walk(json.load(open(G+f)),'',f)
bd=json.load(open(G+'data/nat/bonds_data.json'))
def info(at):
    m=re.search(r'BOND_FEUDS\[(\d+)\]',at)
    if m:
        F=bd['BOND_FEUDS'][int(m.group(1))]; return f"[{F['id']} A={nm(F['a'])} B={nm(F['b'])} x={nm(F.get('x',''))}]"
    m=re.search(r'BOND_RECRUIT\.(\w+)',at)
    if m:
        R=bd['BOND_RECRUIT'][m.group(1)]; return f"[新={nm(m.group(1))} R={'/'.join(nm(x) for x in R.get('r',[]))}]"
    return ''
rows=[]
for n,i in enumerate(d):
    at=i['refs'][0]['at']
    rows.append((order.get(at,10**9+n),n,i))
rows.sort()
json.dump([n for _,n,_ in rows],open('order.json','w'))
with open('ctx.txt','w') as f:
    for o,n,i in rows:
        ats=' | '.join(r['at'].replace('data/nat/','').replace('.json:','') for r in i['refs'])
        f.write(f"#{n} {ats} {info(i['refs'][0]['at'])} sp={i['speaker']} fl={i['flags']}\n  zh: {i['zh']}\n  yue: {i['yue']}\n")
