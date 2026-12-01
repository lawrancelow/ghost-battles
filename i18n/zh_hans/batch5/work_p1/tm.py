import json,glob
B='/home/claude/ghost-battles/i18n/'
TM={}
for f in ['names_ghost','names_item','ui']:
    d=json.load(open(B+f'zh_hans/batch1/{f}.json'))
    for k,v in d.items(): TM.setdefault(k,v)
q=json.load(open(B+'zh_hans/batch2/quest.json'))
try:
    qi=json.load(open(B+'batch2/in_quest.json'))
    if isinstance(qi,list):
        for x in qi:
            if x['key'] in q: TM.setdefault(x['zh'],q[x['key']])
    else:
        for k,v in q.items(): TM.setdefault(k,v)
except Exception as e: print('q',e)
for b,parts in [('batch3',['1','2','3','4','b']),('batch4',['1','2','3','4','5','6'])]:
    for p in parts:
        inp=json.load(open(B+f'{b}/in_{p}.json'))
        fn={'batch3':f'story_p{p}','batch4':f'chatter_p{p}'}[b]
        o=json.load(open(B+f'zh_hans/{b}/{fn}.json'))
        for x in inp:
            if x['key'] in o: TM.setdefault(x['zh'],o[x['key']])
json.dump(TM,open(B+'zh_hans/batch5/work_p1/tm.json','w'),ensure_ascii=False)
print(len(TM))
