import json,sys
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch6/in_1.json')); P=json.load(open('prior.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i,e in enumerate(d[a:b],a):
    pr=P.get(e['zh'])
    print(f"#{i} {e['key']} {'/'.join(e['flags'])} {('SPK='+e['speaker']) if e['speaker'] else ''}")
    print("  ZH:",repr(e['zh']))
    if e['yue']: print("  YUE:",repr(e['yue']))
    if pr: print("  PRIOR:",repr(pr[0]),pr[1])
    for r in e['refs']:
        print("  @",r['at'],'|',r.get('ctx','')[:160])
