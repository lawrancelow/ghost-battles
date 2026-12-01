import json,sys
B='/home/claude/ghost-battles/i18n/'
D={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    D.update(json.load(open(B+f)))
q=json.load(open(B+'en/batch2/quest.json'))
for x in json.load(open(B+'batch2/in_quest.json')):
    if x['key'] in q: D[x['zh']]=q[x['key']]
for t in sys.argv[1:]:
    hits=[(k,v) for k,v in D.items() if t in k]
    hits.sort(key=lambda kv:len(kv[0]))
    print('##',t,len(hits))
    for k,v in hits[:8]: print('  ',k[:60],'=>',v[:120])
