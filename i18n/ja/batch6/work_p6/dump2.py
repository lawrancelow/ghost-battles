import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
last=set()
for i,e in enumerate(d[a:b],a):
    fl=','.join(f[:6] for f in e['flags'])
    print(f"#{i} [{fl}] {e['zh']!r}" + (f" yue={e['yue']!r}" if e['yue'] else '') + (f" sp={e['speaker']}" if e['speaker'] else ''))
    cur=set()
    for x in e['refs'][:3]:
        s=f"{x['at']}: {x['ctx'][:230]}"
        cur.add(s)
        if s not in last: print('    '+s)
    last=cur
