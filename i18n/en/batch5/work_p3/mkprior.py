import json,glob,os
os.chdir('/home/claude/ghost-battles/i18n')
P={}
def add(z,e,src):
    if z and e and z not in P: P[z]=(e,src)
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    for z,e in json.load(open(f)).items(): add(z,e,'b1')
def keyed(inp,outs,src):
    zh={}
    for f in inp:
        for x in json.load(open(f)): zh[x['key']]=x.get('zh') or x.get('src') or ''
    for f in outs:
        for k,e in json.load(open(f)).items(): add(zh.get(k,''),e,src)
keyed(['batch2/in_quest.json'],['en/batch2/quest.json'],'b2')
keyed(glob.glob('batch3/in_[1-4b].json'),glob.glob('en/batch3/story_p[1-4b].json'),'b3')
keyed(glob.glob('batch4/in_[1-6].json'),glob.glob('en/batch4/chatter_p[1-6].json'),'b4')
# other batch5 parts already done?
for n in '124':
    f=f'en/batch5/data_p{n}.json'
    if os.path.exists(f): keyed([f'batch5/in_{n}.json'],[f],'b5p'+n)
json.dump(P,open('en/batch5/work_p3/prior.json','w'),ensure_ascii=False)
print(len(P))
