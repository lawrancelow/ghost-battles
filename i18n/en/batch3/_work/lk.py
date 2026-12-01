import json,sys
B='/home/claude/ghost-battles/i18n/'
T={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']: T.update(json.load(open(B+f)))
T.update(json.load(open(B+'en/review/review_b1_fix.json')))
q=json.load(open(B+'en/batch2/quest.json'))
Q=[(x['zh'],q.get(x['key'],'')) for x in json.load(open(B+'batch2/in_quest.json'))]
for w in sys.argv[1:]:
    ex=T.get(w)
    hits=[(k,v) for k,v in T.items() if w in k and k!=w][:4]
    qh=[(a[:40],b[:90]) for a,b in Q if w in a][:3]
    print(f"== {w}: {ex}\n   N:{hits}\n   Q:{qh}")
