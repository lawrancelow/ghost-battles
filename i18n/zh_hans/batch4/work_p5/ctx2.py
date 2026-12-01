import json,re
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_5.json'))
dr=json.load(open('draft.json'))
cd=json.load(open('/home/claude/wt/int/godot/data/nat/chatter_data.json'))['CHAT_DATA']['named']
at2n={}
for n,i in enumerate(d):
    for r in i['refs']: at2n[r['at'].split(':',1)[1]]=n
groups=[]
for p in at2n:
    m=re.match(r'\.CHAT_DATA\.named\.(\w+)',p)
    if m and m.group(1) not in groups: groups.append(m.group(1))
sib={};seen=set()
with open('view.txt','w') as f:
  for g in groups:
    f.write(f'## {g}\n')
    for li,line in enumerate(cd[g]):
        P=f'.CHAT_DATA.named.{g}[{li}]'
        if isinstance(line,str): line=[line]
        tag=line[2] if len(line)>2 else ''
        n1=at2n.get(P); n0=at2n.get(P+'[0]'); nz=at2n.get(P+'[1]')
        if n1 is not None:
            f.write(f'{n1}\t{tag}\t{dr[n1]["d"]}\t｜粤:{line[0] if len(line)>1 else ""}\n'); seen.add(n1)
        else:
            if nz is not None: f.write(f'{nz}\t{tag}\t{dr[nz]["d"]}\t｜粤:{line[0]}\n'); seen.add(nz)
            if n0 is not None and n0!=nz:
                f.write(f'  {n0}\t(粤槽)\t{dr[n0]["d"]}\n'); seen.add(n0)
                if nz is not None: sib[n0]=nz
            if n0 is None and nz is None: f.write(f'-\t{tag}\t{line[-1] if len(line)<3 else line[1]}\n')
print(len(seen),len(sib),[n for n in range(len(d)) if n not in seen])
json.dump(sib,open('sib.json','w'))
