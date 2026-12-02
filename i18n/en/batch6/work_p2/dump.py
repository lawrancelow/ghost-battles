import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_2.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
w=int(sys.argv[3]) if len(sys.argv)>3 else 220
for i in range(a,min(b,len(d))):
    x=d[i]
    s=f"#{i} {x['key'][3:]} [{','.join(x['flags'])}] ZH:{x['zh']!r}"
    if x['yue'] and x['yue']!=x['zh']: s+=f" YUE:{x['yue']!r}"
    print(s)
    for r in x['refs'][:2]:
        print('   @',r['at'].replace('game/',''),'|',r.get('ctx','').strip()[:w])
