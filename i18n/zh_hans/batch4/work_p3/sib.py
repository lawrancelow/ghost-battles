import json,re
B='/home/claude/ghost-battles/i18n/'
G='/home/claude/wt/int/godot/'
d=json.load(open(B+'batch4/in_3.json'))
files={}
def get(at):
    f,p=at.split(':',1)
    if f not in files: files[f]=json.load(open(G+f))
    o=files[f]
    for tok in re.findall(r'\.([^.\[]+)|\[(\d+)\]',p):
        o=o[tok[0]] if tok[0] else o[int(tok[1])]
    return o
at2n={}
for n,i in enumerate(d):
    for r in i['refs']: at2n[r['at']]=n
sib={}
for n,i in enumerate(d):
    targets=set()
    ok=True
    for r in i['refs']:
        at=r['at']; m=re.match(r'(.*)\[(\d+)\]$',at)
        if not m: ok=False;break
        par=get(m.group(1)); k=int(m.group(2))
        y=1 if (len(par)>=3 and isinstance(par[0],str) and len(par[0])<=8 and not re.search(r'[，。！？…]',par[0]) and isinstance(par[1],str) and isinstance(par[2],str) and par[0]!=par[1]) else 0
        if k!=y or not (len(par)>y+1 and isinstance(par[y+1],str)): ok=False;break
        zat=m.group(1)+f'[{y+1}]'
        if zat not in at2n: ok=False;break
        targets.add(at2n[zat])
    if ok and len(targets)==1 and list(targets)[0]!=n: sib[n]=list(targets)[0]
json.dump(sib,open('sib.json','w'))
print(len(sib))
