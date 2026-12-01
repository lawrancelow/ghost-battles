import json,sys
P=json.load(open('/home/claude/ghost-battles/i18n/en/batch5/work_p3/prior.json'))
for w in sys.argv[1:]:
    hits=[(z,e,s) for z,(e,s) in P.items() if w in z]
    hits.sort(key=lambda h:len(h[0]))
    print('==',w,len(hits))
    for z,e,s in hits[:6]: print('  ',z[:60],'=>',e[:140],s)
