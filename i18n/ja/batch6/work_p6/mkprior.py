import json,glob
R='/home/claude/ghost-battles/i18n/'
zh2ja={}
def add(z,j,src):
    zh2ja.setdefault(z,[]).append((j,src))
for f in ['ja/batch1/names_item.json','ja/batch1/names_ghost.json']:
    for k,v in json.load(open(R+f)).items(): add(k,v,f)
pairs=[('batch2/in_quest.json','ja/batch2/quest.json')]
for b,o in [('batch3','story'),('batch4','chatter'),('batch5','data')]:
    for inf in sorted(glob.glob(R+b+'/in_*.json')):
        n=inf.split('in_')[1].split('.')[0]
        if n=='all': continue
        of=R+f'ja/{b}/{o}_p{n}.json'
        pairs.append((inf[len(R):],of[len(R):]))
for inf,of in pairs:
    try:
        I=json.load(open(R+inf)); O=json.load(open(R+of))
    except Exception as ex: print('skip',inf,of,ex); continue
    if isinstance(I,dict): I=I.get('items',I)
    for e in I:
        if e['key'] in O:
            add(e['zh'],O[e['key']],of)
            if e.get('yue'): add(e['yue'],O[e['key']],of)
json.dump(zh2ja,open('prior.json','w'),ensure_ascii=False)
d=json.load(open(R+'batch6/in_6.json'))
hit=0
for i,e in enumerate(d):
    if e['zh'] in zh2ja:
        hit+=1
print(len(zh2ja),'hits',hit)
