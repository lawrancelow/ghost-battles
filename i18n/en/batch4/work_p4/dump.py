import json,re,sys
d=json.load(open('batch4/in_4.json'))
src=json.load(open('/home/claude/wt/int/godot/data/nat/chatter_data.json'))['CHAT_DATA']
out=[]
for i,x in enumerate(d):
    at=x['refs'][0]['at']
    m=re.search(r'named\.(\w+)\[(\d+)\](?:\[(\d+)\])?',at)
    g,a,b=m.group(1),int(m.group(2)),m.group(3)
    item=src['named'][g][a]
    tag=''
    if isinstance(item,list) and len(item)>2: tag=item[2]
    out.append((i,x['key'],g,a,b,tag,x['zh'],x['yue']))
for o in out[int(sys.argv[1]):int(sys.argv[2])]:
    i,k,g,a,b,tag,zh,yue=o
    print(f"{i}|{g}[{a}]{'' if b is None else '['+b+']'}|{tag}|{zh}" + (f"  ⟨{yue}⟩" if yue and False else ''))
