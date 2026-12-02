import json,glob,os
B='/home/claude/ghost-battles/i18n/'
tm={}
def add(zh,ja,src):
    if zh and ja: tm.setdefault(zh,[]).append((ja,src))
for f in ['ja/batch1/names_ghost.json','ja/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): add(k,v,f.split('/')[-1])
srcmap={}
for f in ['batch2/in_quest.json']+sorted(glob.glob(B+'batch3/in_[1-4b].json'))+sorted(glob.glob(B+'batch4/in_*.json'))+sorted(glob.glob(B+'batch5/in_*.json')):
    f=f.replace(B,'')
    if not os.path.exists(B+f): continue
    for x in json.load(open(B+f)): srcmap[x['key']]=x['zh']
for f in ['ja/batch2/quest.json','ja/batch2/quest_f.json']+sorted(glob.glob(B+'ja/batch3/story_p[1-4b].json'))+sorted(glob.glob(B+'ja/batch4/chatter_p[1-6].json'))+sorted(glob.glob(B+'ja/batch5/data_p[1-4].json')):
    f=f.replace(B,'')
    for k,v in json.load(open(B+f)).items():
        z=srcmap.get(k.split('@')[0])
        if z: add(z,v,f.split('/')[-2]+'/'+f.split('/')[-1])
json.dump(tm,open('tm.json','w'),ensure_ascii=False)
print(len(tm))
