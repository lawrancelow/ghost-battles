import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
prior=json.load(open('prior.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i,x in enumerate(d[a:b],a):
    fl=','.join(f[:4] for f in x['flags'])
    refs=' | '.join(r['at'].replace('native/','n/').replace('ui/','u/')+' '+r["ctx"][:150] for r in x["refs"][:1])
    p=prior.get(x['zh'])
    print(f"#{i} [{fl}] {x['zh']!r}"+(f" PRIOR={p!r}" if p else '')+(f" yue={x['yue']!r}" if x['yue'] and x['yue']!=x['zh'] else ''))
    print('   ',refs)
