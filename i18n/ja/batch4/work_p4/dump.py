import json,re,glob
d=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_4.json'))
cd=json.load(open('/home/claude/wt/int/godot/data/nat/chatter_data.json'))['CHAT_DATA']
# existing translations from batch3
prev={}
for f in sorted(glob.glob('/home/claude/ghost-battles/i18n/batch3/in_*.json')):
    n=f.split('in_')[1].split('.')[0]
    try: o=json.load(open(f'/home/claude/ghost-battles/i18n/ja/batch3/story_p{n}.json'))
    except Exception: continue
    for x in json.load(open(f)):
        if x['key'] in o: prev.setdefault(x['zh'],o[x['key']])
out=[]
for i,e in enumerate(d):
    r=e['refs'][0]['at'].split(':',1)[1]
    m=re.match(r'\.CHAT_DATA\.(\w+)\.(\w+)\[(\d+)\](?:\[(\d+)\])?',r)
    sec,g,idx,sub=m.groups()
    item=cd[sec][g][int(idx)]
    tag=item[2] if isinstance(item,list) and len(item)>2 else ''
    p=prev.get(e['zh'],'')
    out.append(f"{i}\t{e['key']}\t{g}[{idx}]{'.'+sub if sub else ''}\t{tag}\t{e['zh']}" + (f"\tPREV={p}" if p else '') + (f"\tREFS={len(e['refs'])}" if len(e['refs'])>1 else ''))
open('dump.tsv','w').write('\n'.join(out))
print(len(out), sum('PREV=' in x for x in out))
