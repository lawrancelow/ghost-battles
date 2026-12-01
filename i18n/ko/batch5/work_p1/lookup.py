import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
zh2ko={}
def add(z,k,src):
    zh2ko.setdefault(z,[]).append((k,src))
for f in ['ko/batch1/names_ghost.json','ko/batch1/names_item.json']:
    for z,k in json.load(open(B+f)).items(): add(z,k,f.split('/')[-1])
def addb(inf,outs,tag):
    keyz={}
    for f in inf:
        for x in json.load(open(B+f)): keyz[x['key']]=x['zh']
    for f in outs:
        for kk,v in json.load(open(B+f)).items():
            if kk in keyz: add(keyz[kk],v,tag+':'+f.split('/')[-1])
addb(['batch2/in_quest.json'],['ko/batch2/quest.json'],'b2')
addb(['batch3/in_1.json','batch3/in_2.json','batch3/in_3.json','batch3/in_4.json','batch3/in_b.json'],sorted(glob.glob(B+'ko/batch3/story_p?.json'))and['ko/batch3/story_p%s.json'%s for s in '1234b'],'b3')
addb(['batch4/in_%d.json'%i for i in range(1,7)],['ko/batch4/chatter_p%d.json'%i for i in range(1,7)],'b4')
json.dump(zh2ko,open(B+'ko/batch5/work_p1/zh2ko.json','w'),ensure_ascii=False)
d=json.load(open(B+'batch5/in_1.json'))
hit=[x for x in d if x['zh'] in zh2ko]
print(len(zh2ko),'hits',len(hit),'/',len(d))
