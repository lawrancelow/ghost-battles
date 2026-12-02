import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
W=int(sys.argv[3]) if len(sys.argv)>3 else 170
last=set()
for i in range(a,min(b,len(d))):
    r=d[i]; rs=[]
    for x in r['refs']:
        t=(x['at'].replace('native/','n/').replace('ui/',''),x.get('ctx','').strip())
        if t not in rs: rs.append(t)
    fl=','.join(f[:3] for f in r['flags'])
    y=f" Y={r['yue']}" if r['yue'] and r['yue']!=r['zh'] else ''
    print(f"#{i}[{fl}] {r['zh']!r}{y}")
    for at,ctx in rs[:2]:
        if ctx in last: print(f"   @{at} ^"); continue
        print(f"   @{at}: {ctx[:W]}")
    last={c for _,c in rs}
