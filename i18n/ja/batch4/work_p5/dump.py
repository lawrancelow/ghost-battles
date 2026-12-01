import json,re,collections
d=json.load(open('batch4/in_5.json'))
src=json.load(open('/home/claude/wt/int/godot/data/nat/chatter_data.json'))['CHAT_DATA']
groups=collections.OrderedDict(); other=[]
for it in d:
    for r in it['refs']:
        m=re.match(r'data/nat/chatter_data.json:\.CHAT_DATA\.named\.(\w+)\[(\d+)\](?:\[(\d)\])?$',r['at'])
        if m:
            groups.setdefault(m.group(1),{}).setdefault(int(m.group(2)),{})[int(m.group(3) or 9)]=it['key']
        else: other.append((it['key'],it['zh'],r))
for o in other: print('OTHER',o)
for g,lines in groups.items():
    print('=====',g,len(src['named'][g]))
    for i,line in enumerate(src['named'][g]):
        ks=lines.get(i,{})
        mark=''.join(str(x) for x in sorted(ks)) or '--'
        if isinstance(line,list): print(f'{i:2d} {mark} {line[0]} ｜ {line[1]}')
        else: print(f'{i:2d} {mark} {line}')
