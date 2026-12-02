import json,glob
m={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    m.update(json.load(open(f)))
src={}
for f in ['batch3/in_all.json','batch3/in_b.json']+sorted(glob.glob('batch4/in_?.json'))+sorted(glob.glob('batch5/in_?.json')):
    try:
        for e in json.load(open(f)): src[e['key']]=e['zh']
    except Exception as ex: print('skip',f,ex)
for e in json.load(open('source/strings_quest.json'))['items']: src[e['key']]=e['zh_hant']
files=sorted(glob.glob('en/batch3/story_p?.json'))+['en/batch3/story_pb.json']+sorted(glob.glob('en/batch4/chatter_p?.json'))+sorted(glob.glob('en/batch5/data_p?.json'))+['en/batch2/quest.json']
for f in files:
    for k,v in json.load(open(f)).items():
        if k in src: m[src[k]]=v
json.dump(m,open('en/batch6/work_p3/prior.json','w'),ensure_ascii=False)
d=json.load(open('batch6/in_3.json'))
hit=[(i,e) for i,e in enumerate(d) if e['zh'] in m]
print(len(m),'hits',len(hit))
for i,e in hit: print(i,e['zh'],'=>',m[e['zh']])
