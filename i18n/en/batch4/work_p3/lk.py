import json,sys
P=json.load(open('/home/claude/ghost-battles/i18n/en/batch4/work_p3/zh_en.json'))
for q in sys.argv[1:]:
    hits=[(z,e) for z,e in P if q in z]
    hits.sort(key=lambda t:len(t[0]))
    print('##',q,len(hits))
    for z,e in hits[:6]: print('  ',z[:60],'=>',e[:140])
