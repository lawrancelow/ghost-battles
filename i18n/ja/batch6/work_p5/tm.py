import json,glob,sys
B='/home/claude/ghost-battles/i18n/'
pairs=[]
for f in ['ja/batch1/names_ghost.json','ja/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): pairs.append((k,v,f.split('/')[-1]))
srcmap={}
for f in ['batch2/in_quest.json']+sorted(glob.glob(B+'batch3/in_[1-4b].json'))+sorted(glob.glob(B+'batch4/in_*.json'))+sorted(glob.glob(B+'batch5/in_*.json')):
    f=f.replace(B,'')
    for x in json.load(open(B+f)): srcmap[x['key']]=x['zh']
outs=['ja/batch2/quest.json','ja/batch2/quest_f.json']+[x.replace(B,'') for x in sorted(glob.glob(B+'ja/batch3/story_p[1-4b].json'))+sorted(glob.glob(B+'ja/batch4/chatter_p[1-6].json'))+sorted(glob.glob(B+'ja/batch5/data_p[1-4].json'))]
for f in outs:
    for k,v in json.load(open(B+f)).items():
        z=srcmap.get(k.split('@')[0])
        if z: pairs.append((z,v,f.split('/')[-1]))
json.dump(pairs,open('tm.json','w'),ensure_ascii=False)
print(len(pairs))
