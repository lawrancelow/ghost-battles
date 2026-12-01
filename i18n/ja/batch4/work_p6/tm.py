import json,glob
tm={}
def add(zh,ja,src):
    if zh and ja and zh not in tm: tm[zh]=(ja,src)
for f in ['ja/batch1/names_ghost.json','ja/batch1/names_item.json']:
    for k,v in json.load(open(f)).items(): add(k,v,f.split('/')[-1])
zhmap={}
for f in glob.glob('source/strings_*.json'):
    s=json.load(open(f))
    for it in s.get('items',[]): zhmap[it['key']]=it['zh_hant']
for f in glob.glob('batch3/in_*.json'):
    for r in json.load(open(f)): zhmap.setdefault(r['key'],r['zh'])
for f in ['ja/batch2/quest.json']+sorted(glob.glob('ja/batch3/story_p?.json'))+['ja/batch3/story_pb.json']:
    for k,v in json.load(open(f)).items():
        if k in zhmap: add(zhmap[k],v,f.split('/')[-1])
json.dump(tm,open('ja/batch4/work_p6/tm.json','w'),ensure_ascii=False)
print(len(tm),len(zhmap))
