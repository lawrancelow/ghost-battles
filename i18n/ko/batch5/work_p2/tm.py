# build key->zh from source + key->ko from ko outputs; produce zh->ko TM
import json,glob,sys
src={}
for f in glob.glob('source/strings_*.json'):
    d=json.load(open(f))
    items=d if isinstance(d,list) else d.get('strings',d.get('items',[]))
    if isinstance(items,dict): items=[dict(key=k,**v) if isinstance(v,dict) else {'key':k,'zh':v} for k,v in items.items()]
    for x in items:
        if isinstance(x,dict) and 'key' in x: src[x['key']]=x.get('zh') or x.get('zh_hant')
for f in glob.glob('batch*/in_*.json'):
    for x in json.load(open(f)): src.setdefault(x['key'],x['zh'])
tm={}
files=['ko/batch1/names_ghost.json','ko/batch1/names_item.json','ko/batch2/quest.json']+sorted(glob.glob('ko/batch3/story_p?.json'))+sorted(glob.glob('ko/batch4/chatter_p?.json'))
for f in files:
    d=json.load(open(f))
    for k,v in d.items():
        z=src.get(k,k)
        if z: tm.setdefault(z,v)
json.dump(tm,open('ko/batch5/work_p2/tm.json','w'),ensure_ascii=False)
print(len(src),len(tm))
