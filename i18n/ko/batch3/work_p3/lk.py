import json,sys
I='/home/claude/ghost-battles/i18n/'
pairs={}
for f in ['ko/batch1/names_ghost.json','ko/batch1/names_item.json']:
    pairs.update(json.load(open(I+f)))
q=json.load(open(I+'ko/batch2/quest.json'))
src=json.load(open(I+'batch2/in_quest.json'))
for x in src:
    if x['key'] in q: pairs[x['zh']]=q[x['key']]
for t in sys.argv[1:]:
    n=0
    for k,v in pairs.items():
        if t in k:
            print(f'{k} => {v}'[:300]); n+=1
            if n>12: break
    print('---')
