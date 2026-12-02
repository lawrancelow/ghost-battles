import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_3.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a,min(b,len(d))):
    x=d[i]
    fl=','.join(x['flags'])
    print(f"#{i} {x['key']} [{fl}] {x.get('speaker','')}\n  ZH: {x['zh']!r}")
    if x['yue']!=x['zh']: print(f"  YUE: {x['yue']!r}")
    for r in x["refs"][:1]:
        print(f"  @{r['at']}: {r['ctx'][:200]}")
