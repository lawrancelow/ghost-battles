import json,glob
B='/home/claude/ghost-battles/i18n/'
tm={}
for f in ['names_ghost','names_item','ui']:
    for k,v in json.load(open(B+f'zh_hans/batch1/{f}.json')).items(): tm.setdefault(k,v)
q=json.load(open(B+'zh_hans/batch2/quest.json'))
for i in json.load(open(B+'batch2/in_quest.json')):
    if i['key'] in q: tm.setdefault(i['zh'],q[i['key']])
for b,pre,parts in [(3,'story',['1','2','3','4','b']),(4,'chatter',['1','2','3','4','5','6'])]:
    for p in parts:
        o=json.load(open(B+f'zh_hans/batch{b}/{pre}_p{p}.json'))
        for i in json.load(open(B+f'batch{b}/in_{p}.json')):
            if i['key'] in o: tm.setdefault(i['zh'],o[i['key']])
json.dump(tm,open('tm.json','w'),ensure_ascii=False)
print(len(tm))
