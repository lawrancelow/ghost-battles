#!/usr/bin/env python3
# 按遊戲檔次序輸出 part2 條目＋上下文
import json,re,sys
B='/home/claude/ghost-battles/i18n/'
G='/home/claude/wt/int/godot/'
d=json.load(open(B+'batch4/in_2.json'))
z2i={}
for i,r in enumerate(d): z2i.setdefault(r['zh'],i)
names=json.load(open(B+'ko/batch1/names_ghost.json'))
seen=set();out=[]
def walk(o,p,depth=0):
    if isinstance(o,dict):
        for k,v in o.items(): walk(v,p+'.'+k,depth+1)
    elif isinstance(o,list):
        # line tuple [spk, yue, zh, ...]
        if len(o)>=3 and all(isinstance(x,str) for x in o[:3]) and len(o[0])<12 and not re.search(r'[，。！？]',o[0]):
            sp,yue,zh=o[0],o[1],o[2]
            if zh in z2i: out.append(f'{z2i[zh]:4d}| {sp}| {zh}'); seen.add(z2i[zh])
            else: out.append(f'    | {sp}| ({zh})')
            return
        if len(o)>=2 and isinstance(o[0],str) and isinstance(o[1],str) and len(o)<=4 and (re.search(r'[一-鿿]',o[0])):
            zh=o[1]
            if zh in z2i: out.append(f'{z2i[zh]:4d}| {p}| {zh}'+('  #'+str(o[2:]) if len(o)>2 else '')); seen.add(z2i[zh])
            else: out.append(f'    | {p}| ({zh})')
            return
        for i,v in enumerate(o): walk(v,p+f'[{i}]',depth+1)
    elif isinstance(o,str):
        if o in z2i: out.append(f'{z2i[o]:4d}| {p}| {o}'); seen.add(z2i[o])
for f,root in [('data/nat/bonds_data.json',None),('data/nat/chatter_data.json','arch')]:
    j=json.load(open(G+f))
    if f.endswith('bonds_data.json'):
        for n,fe in enumerate(j['BOND_FEUDS']):
            out.append(f'==== FEUD[{n}] {fe.get("id")} A={fe.get("a")} B={fe.get("b")} x={fe.get("x")}')
            walk(fe,f'F{n}')
        for k,v in j['BOND_RECRUIT'].items():
            out.append(f'==== RECRUIT {k} f={v.get("f")}')
            walk(v,'R.'+k)
    else:
        for a in ['egui','shuigui']:
            for n,per in enumerate(j['CHAT_DATA']['arch'][a]):
                out.append(f'==== ARCH {a}[{n}] {per.get("id")} {per.get("label")}')
                walk(per,f'{a}{n}')
rest=[i for i in range(len(d)) if i not in seen]
out.append('==== REST')
for i in rest: out.append(f'{i:4d}| {d[i]["speaker"]}| {d[i]["zh"]}  @{[x["at"] for x in d[i]["refs"]]}')
open(sys.argv[1],'w').write('\n'.join(out))
print(len(seen),len(rest))
