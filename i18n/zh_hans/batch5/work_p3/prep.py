import json,glob,opencc,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch5/work_p3/'
cc=opencc.OpenCC('t2s')
prior={}
for f in ['names_ghost','names_item','ui']:
    for k,v in json.load(open(B+f'zh_hans/batch1/{f}.json')).items(): prior.setdefault(k,v)
pairs=[('batch2/in_quest.json','zh_hans/batch2/quest.json')]
for p in range(1,5): pairs.append((f'batch3/in_{p}.json',f'zh_hans/batch3/story_p{p}.json'))
pairs.append(('batch3/in_b.json','zh_hans/batch3/story_pb.json'))
for p in range(1,7): pairs.append((f'batch4/in_{p}.json',f'zh_hans/batch4/chatter_p{p}.json'))
for a,b in pairs:
    i=json.load(open(B+a)); o=json.load(open(B+b))
    for x in i:
        if x['key'] in o: prior.setdefault(x['zh'],o[x['key']])
json.dump(prior,open(W+'prior.json','w'),ensure_ascii=False)
inp=json.load(open(B+'batch5/in_3.json'))
draft=[]
for n,x in enumerate(inp):
    d=cc.convert(x['zh']).replace('「','“').replace('」','”').replace('『','‘').replace('』','’').replace('・','·')
    draft.append({'n':n,'key':x['key'],'d':d,'p':prior.get(x['zh'])})
json.dump(draft,open(W+'draft.json','w'),ensure_ascii=False,indent=0)
# dump view
with open(W+'view.txt','w') as f:
    for n,x in enumerate(inp):
        r=x['refs'][0]['at'].split(':',1)
        f.write(f"#{n} [{r[0].split('/')[-1]}{r[1][:60]}]{'+'+str(len(x['refs'])-1) if len(x['refs'])>1 else ''} {x['flags'] or ''}\n Z:{x['zh']}\n")
        if x['yue']: f.write(f" Y:{x['yue']}\n")
        if x['speaker']: f.write(f" S:{x['speaker']}\n")
        f.write(f" D:{draft[n]['d']}\n")
        if draft[n]['p'] is not None: f.write(f" P:{draft[n]['p']}\n")
print(len(prior),sum(1 for d in draft if d['p'] is not None))
