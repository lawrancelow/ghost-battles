import json
src={}
for fn in ['source/strings_story.json','source/strings_fem.json']:
    d=json.load(open(fn))
    for it in d['items']: src[it['key']]=it
inp=json.load(open('batch3/in_1.json'))
out=[]
miss=0
for i,x in enumerate(inp):
    s=src.get(x['key'])
    if not s: miss+=1
    out.append(dict(i=i,key=x['key'],zh=x['zh'],yue=x['yue'],sp=x['speaker'],flags=x['flags'],draft=(s or {}).get('zh_hans_draft',''),refs=[r['at'] for r in x['refs']][:2],ctx=[r.get('ctx','') for r in x['refs']][:1]))
json.dump(out,open('zh_hans/batch3/work/p1_table.json','w'),ensure_ascii=False,indent=0)
print(len(out),'miss',miss, sum(1 for o in out if o['zh']==o['draft']))
