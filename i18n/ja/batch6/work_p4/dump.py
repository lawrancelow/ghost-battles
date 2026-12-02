import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_4.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i,e in enumerate(d[a:b],a):
    fl=','.join(e['flags'])
    print(f"#{i} [{fl}] {e['zh']!r}" + (f"  yue={e['yue']!r}" if e['yue'] else ''))
    for r in e['refs'][:2]:
        print(f"    @{r['at']}: {r.get('ctx','')[:230]}")
