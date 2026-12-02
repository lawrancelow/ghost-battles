import json,sys
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch6/in_3.json'))
prior=json.load(open('prior.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
W=int(sys.argv[3]) if len(sys.argv)>3 else 150
for i in range(a,min(b,len(d))):
    e=d[i]
    s=f"#{i} {e['zh']!r}"
    if e['yue'] and e['yue']!=e['zh']: s+=f"  yue={e['yue']!r}"
    if e['flags']: s+=f"  F={','.join(e['flags'])}"
    if e['zh'] in prior: s+=f"  PRIOR={prior[e['zh']][0]!r}"
    print(s)
    seen=set()
    for r in e['refs']:
        if r['ctx'] in seen: continue
        seen.add(r['ctx'])
        print('   ',r['at'],'|',r['ctx'][:W].replace('\n',' '))
        if len(seen)>=(2 if 'concat_fragment' in e['flags'] else 1): break
