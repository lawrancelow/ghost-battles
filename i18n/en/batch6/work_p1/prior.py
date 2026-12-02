import json,glob,os
B='/home/claude/ghost-battles/i18n/'
m={}
def add(zh,en,src):
    if zh and en and zh not in m: m[zh]=(en,src)
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): add(k,v,f)
pairs=[('batch2/in*.json','en/batch2/quest.json')]
def load_in(pattern):
    out={}
    for f in glob.glob(B+pattern):
        d=json.load(open(f))
        if isinstance(d,dict): d=list(d.values()) if d and isinstance(next(iter(d.values())),dict) else []
        for e in d:
            if isinstance(e,dict) and 'key' in e: out[e['key']]=e.get('zh')
    return out
for bi,outs in [('batch3',['en/batch3/story_p%s.json'%x for x in ['1','2','3','4','b']]),('batch4',['en/batch4/chatter_p%d.json'%i for i in range(1,7)]),('batch5',['en/batch5/data_p%d.json'%i for i in range(1,5)])]:
    zh=load_in(bi+'/in_*.json')
    for o in outs:
        for k,v in json.load(open(B+o)).items():
            if k in zh: add(zh[k],v,o)
# batch2
import glob
for f in glob.glob(B+'batch2/*.json'):
    try: d=json.load(open(f))
    except: continue
    if isinstance(d,list):
        q=json.load(open(B+'en/batch2/quest.json'))
        for e in d:
            if isinstance(e,dict) and e.get('key') in q: add(e.get('zh'),q[e['key']],'b2')
json.dump(m,open(B+'en/batch6/work_p1/prior.json','w'),ensure_ascii=False)
print(len(m))
