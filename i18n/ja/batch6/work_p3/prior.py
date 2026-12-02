import json,glob,os
B='/home/claude/ghost-battles/i18n/'
prior={}
def add(zh,ja,src):
    if zh and ja and zh not in prior: prior[zh]=(ja,src)
for f in ['ja/batch1/names_ghost.json','ja/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): add(k,v,f.split('/')[-1])
# batch2
q=json.load(open(B+'ja/batch2/quest.json'))
iq=json.load(open(B+'batch2/in_quest.json'))
iq=iq if isinstance(iq,list) else list(iq.values())
for e in iq:
    if e['key'] in q: add(e['zh'],q[e['key']],'quest')
for b,pat,outs in [('batch3','in_*.json','story_p%s.json'),('batch4','in_*.json','chatter_p%s.json'),('batch5','in_*.json','data_p%s.json')]:
    for fi in sorted(glob.glob(B+b+'/'+pat)):
        n=os.path.basename(fi)[3:-5]
        if n=='all': continue
        fo=B+'ja/'+b+'/'+(outs%n)
        if not os.path.exists(fo): continue
        o=json.load(open(fo))
        for e in json.load(open(fi)):
            if e['key'] in o: add(e['zh'],o[e['key']],b+'p'+n)
json.dump(prior,open(B+'ja/batch6/work_p3/prior.json','w'),ensure_ascii=False)
print(len(prior))
