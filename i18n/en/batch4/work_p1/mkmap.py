import json,glob
m={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    m.update(json.load(open(f)))
q=json.load(open('en/batch2/quest.json'))
print('quest sample',list(q.items())[:2])
src={}
for f in ['batch3/in_all.json','batch3/in_b.json']:
    for e in json.load(open(f)): src[e['key']]=e['zh']
try:
    for e in json.load(open('source/strings_quest.json'))['items']: src[e['key']]=e['zh_hant']
except Exception as ex: print(ex)
for f in sorted(glob.glob('en/batch3/story_p?.json'))+['en/batch3/story_pb.json']:
    for k,v in json.load(open(f)).items():
        if k in src: m[src[k]]=v
for k,v in q.items():
    if k in src: m[src[k]]=v
    else: m[k]=v
json.dump(m,open('en/batch4/work_p1/prior.json','w'),ensure_ascii=False)
d=json.load(open('batch4/in_1.json'))
hit=[e for e in d if e['zh'] in m]
print(len(m),'hits',len(hit))
for e in hit: print(e['key'],e['zh'],'=>',m[e['zh']])
