import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_2.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
prev=None
for i in range(a,min(b,len(d))):
    x=d[i]; at=x['refs'][0]['at']
    loc=at.split(':')[0].replace('data/','')+':'+at.split(':')[1][:40]
    f=','.join(x['flags'])
    if loc.split('[')[0]!=prev: print('---',loc); prev=loc.split('[')[0]
    s=f"{i}|{x['speaker']}|{x['zh']}"
    if f: s+=f"  <{f}>"
    if 'yue_only' in x['flags'] or x['zh']=='' : s+=f"  YUE:{x['yue']}"
    print(s)
