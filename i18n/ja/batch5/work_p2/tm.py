# build zh->ja translation memory from ja batch1-4
import json,glob,os
B='/home/claude/ghost-battles/i18n/'
tm={}
for f in ['ja/batch1/names_item.json','ja/batch1/names_ghost.json']:
    for k,v in json.load(open(B+f)).items(): tm.setdefault(k,v)
def load_in(paths):
    m={}
    for p in paths:
        for x in json.load(open(p)): m[x['key']]=x['zh']
    return m
src=load_in(glob.glob(B+'batch2/in_*.json')+glob.glob(B+'batch3/in_*.json')+glob.glob(B+'batch4/in_*.json'))
outs=['ja/batch2/quest.json','ja/batch2/quest_f.json']+[f for f in glob.glob(B+'ja/batch3/story_p*.json') if 'before' not in f]+[f for f in glob.glob(B+'ja/batch4/chatter_p*.json') if 'before' not in f]
for f in outs:
    f=f if f.startswith('/') else B+f
    for k,v in json.load(open(f)).items():
        z=src.get(k) or src.get(k.split('@')[0])
        if z and not k.endswith('@f'): tm.setdefault(z,v)
json.dump(tm,open(B+'ja/batch5/work_p2/tm.json','w'),ensure_ascii=False,indent=0)
print(len(tm))
