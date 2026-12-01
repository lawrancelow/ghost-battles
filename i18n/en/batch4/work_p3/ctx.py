import json,re,sys
B='/home/claude/ghost-battles/i18n/'
ref2={}
for i in range(1,7):
    for x in json.load(open(B+f'batch4/in_{i}.json')):
        for r in x['refs']:
            ref2[r['at']]=(i,x['key'],x['zh'])
cd=json.load(open('/home/claude/wt/int/godot/data/nat/chatter_data.json'))['CHAT_DATA']
mine=json.load(open(B+'batch4/in_3.json'))
groups=[]
for x in mine:
    for r in x['refs']:
        m=re.match(r'data/nat/chatter_data.json:\.CHAT_DATA\.(\w+)\.([^\[\.]+)\[(\d+)\]',r['at'])
        if m: 
            g=m.groups()
            if g not in groups: groups.append(g)
P='data/nat/chatter_data.json:.CHAT_DATA.'
for sec,name,idx in groups:
    idx=int(idx)
    if sec in('feud','enter','arch'):
        grp=cd[sec][name][idx]
        base=f'{P}{sec}.{name}[{idx}]'
    elif sec=='gen':
        continue
    else: # named
        grp=None
    if sec=='named':
        lines=cd['named'][name]; base=f'{P}named.{name}'
        print('== named',name)
        for j,l in enumerate(lines):
            for k,v in enumerate(l):
                p=f'{base}[{j}][{k}]' if True else ''
                t=ref2.get(p) or ref2.get(f'{base}[{j}]')
                print(f'  [{j}][{k}]',t[0] if t else '-',v)
        continue
    print('==',sec,name,idx, {k:v for k,v in grp.items() if k!='lines'})
    for j,l in enumerate(grp['lines']):
        if sec=='arch':
            p=f'{base}.lines[{j}]'
            t=ref2.get(p+'[1]') or ref2.get(p)
            print(f'  [{j}]',t[0] if t else '-',l)
        else:
            t=ref2.get(f'{base}.lines[{j}]')
            print(f'  [{j}]',t[0] if t else '-',l[0],l[-1])
# gen whole
for gi,g in enumerate(cd['gen']):
    print('== gen',gi)
    for j,l in enumerate(g['lines']):
        t=ref2.get(f'{P}gen[{gi}].lines[{j}]')
        print(f'  [{j}]',t[0] if t else '-',l[0],l[-1])
