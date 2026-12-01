import json,re
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_5.json'))
cd=json.load(open('/home/claude/wt/int/godot/data/nat/chatter_data.json'))['CHAT_DATA']['named']
at2n={}
for n,i in enumerate(d):
    for r in i['refs']: at2n[r['at'].split(':',1)[1]]=n
groups=[]
for p in at2n:
    m=re.match(r'\.CHAT_DATA\.named\.(\w+)',p)
    if not m: continue
    g=m.group(1)
    if g not in groups: groups.append(g)
sib={}
with open('ctx_full.txt','w') as f:
  for g in groups:
    f.write(f'## {g}\n')
    for li,line in enumerate(cd[g]):
        if isinstance(line,dict): f.write(f'[{li}] DICT {line}\n'); continue
        if isinstance(line,str): line=[line]
        ns=[at2n.get(f'.CHAT_DATA.named.{g}[{li}][{s}]') for s in range(len(line))]
        if len(line)==1: ns=[at2n.get(f'.CHAT_DATA.named.{g}[{li}]')]
        tag=line[2] if len(line)>2 else ''
        f.write(f'[{li}] {tag}\n')
        for s,t in enumerate(line[:2]):
            f.write(f'   {s} #{ns[s]}  {t}\n')
        if len(line)>=2 and ns[0] is not None and ns[1] is not None and ns[0]!=ns[1]: sib.setdefault(ns[0],set()).add(ns[1])
s2={k:list(v)[0] for k,v in sib.items() if len(v)==1}
print(len(sib),len(s2),len(groups))
json.dump(s2,open('sib.json','w'))
