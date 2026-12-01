import json,sys
B='/home/claude/ghost-battles/i18n/'
D={}
for f in ['names_ghost','names_item']:
    D.update(json.load(open(B+'en/batch1/'+f+'.json')))
q=json.load(open(B+'en/batch2/quest.json'))
qi=json.load(open(B+'batch2/in_quest.json'))
for x in qi:
    if x['key'] in q: D.setdefault(x['zh'],q[x['key']])
for t in sys.argv[1:]:
    hits=[(k,v) for k,v in D.items() if t in k]
    hits.sort(key=lambda kv:len(kv[0]))
    print('##',t)
    for k,v in hits[:6]: print('  ',k[:60],'=>',v[:140])
