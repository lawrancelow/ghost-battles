import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_2.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a,min(b,len(d))):
    x=d[i]
    fl=','.join(x['flags'])
    print(f"### {i} {x['key']} [{fl}] zh={x['zh']!r}" + (f" yue={x['yue']!r}" if x['yue'] and x['yue']!=x['zh'] else '')+(f" spk={x['speaker']}" if x['speaker'] else ''))
    for r in x['refs']:
        print('   @',r['at'].replace('game/',''),'|',r.get("ctx","")[:150])
