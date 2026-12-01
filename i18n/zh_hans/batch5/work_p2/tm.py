import json,glob,difflib
B='/home/claude/ghost-battles/i18n/'
tm={}
for f in ['batch1/ui.json','batch1/names_item.json','batch1/names_ghost.json']:
    for k,v in json.load(open(B+'zh_hans/'+f)).items(): tm.setdefault(k,v)
pairs=[('batch2/in_quest.json','zh_hans/batch2/quest.json')]
for i in range(1,5): pairs.append((f'batch3/in_{i}.json',f'zh_hans/batch3/story_p{i}.json'))
pairs.append(('batch3/in_b.json','zh_hans/batch3/story_pb.json'))
for i in range(1,7): pairs.append((f'batch4/in_{i}.json',f'zh_hans/batch4/chatter_p{i}.json'))
for a,b in pairs:
    o=json.load(open(B+b))
    for x in json.load(open(B+a)):
        if x['key'] in o: tm.setdefault(x['zh'],o[x['key']])
json.dump(tm,open('tm.json','w'),ensure_ascii=False)
d=json.load(open(B+'batch5/in_2.json'))
hit={}
keys=list(tm)
for i,x in enumerate(d):
    if x['zh'] in tm: hit[x['key']]=tm[x['zh']]; print('EXACT',i,tm[x['zh']])
json.dump(hit,open('tm_hits.json','w'),ensure_ascii=False,indent=0)
print(len(hit))
