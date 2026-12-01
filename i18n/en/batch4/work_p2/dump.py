import json,sys
sys.path.insert(0,'.')
from names import en
G='/home/claude/wt/int/godot/data/nat/'
inp=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_2.json'))
bd=json.load(open(G+'bonds_data.json'))
out=[]
for i,e in enumerate(inp):
    at=e['refs'][0]['at'].split(':',1)[1]
    hdr=''
    if 'BOND_FEUDS[' in at:
        n=int(at.split('BOND_FEUDS[')[1].split(']')[0]); f=bd['BOND_FEUDS'][n]
        hdr=f"[F{n} {f['id']} A={en(f['a'])} B={en(f['b'])} x={f['x']}]"
    elif 'BOND_RECRUIT.' in at:
        k=at.split('BOND_RECRUIT.')[1].split('.')[0]; hdr=f"[R {k} new={en(k)}]"
    out.append(f"{i}\t{e['key']}\t{at}\t{hdr}\t{e['speaker']}\t{e['zh']}\t|{e['yue']}\t{'+%d'%(len(e['refs'])-1) if len(e['refs'])>1 else ''}")
open('dump.txt','w').write('\n'.join(out))
