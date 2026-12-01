import json,sys
G=json.load(open('ja/batch1/names_ghost.json'));I=json.load(open('ja/batch1/names_item.json'))
Q=json.load(open('ja/batch2/quest.json'));src=json.load(open('batch2/in_quest.json'))
for t in sys.argv[1:]:
    out=[]
    for D in (G,I):
        for k,v in D.items():
            if t in k: out.append(f'  N {k} → {v}')
    n=0
    for x in src:
        if t in x['zh'] and n<3: out.append(f"  Q {x['zh'][:50]} → {Q[x['key']][:70]}"); n+=1
    print('##',t); print('\n'.join(out[:8]))
