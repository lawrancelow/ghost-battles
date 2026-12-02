import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_3.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a,min(b,len(d))):
    e=d[i]
    fl=','.join(f for f in e['flags'] if f!='placeholder')
    y=e['yue'] if e['yue'] and e['yue']!=e['zh'] else ''
    print(f"#{i} [{fl}] {e['zh']!r}" + (f"  yue={y!r}" if y else ''))
    for r in e['refs'][:2]:
        print(f"    @{r['at']}: {r.get('ctx','')[:230]}")
