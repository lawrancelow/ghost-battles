import json,glob
B='/home/claude/ghost-battles/i18n/'
zh2ko={}
def add(z,k,src): zh2ko.setdefault(z,[]).append((k,src))
for f in ['ko/batch1/names_ghost.json','ko/batch1/names_item.json']:
    for z,k in json.load(open(B+f)).items(): add(z,k,f.split('/')[-1])
def addb(inf,outs,tag):
    keyz={}
    for f in inf:
        for x in json.load(open(B+f)): keyz[x['key']]=x['zh']
    for f in outs:
        for kk,v in json.load(open(B+f)).items():
            if kk in keyz: add(keyz[kk],v,tag)
addb(['batch2/in_quest.json'],['ko/batch2/quest.json'],'b2')
addb(['batch3/in_%s.json'%s for s in '1234b'],['ko/batch3/story_p%s.json'%s for s in '1234b'],'b3')
addb(['batch4/in_%d.json'%i for i in range(1,7)],['ko/batch4/chatter_p%d.json'%i for i in range(1,7)],'b4')
addb(['batch5/in_%d.json'%i for i in range(1,5)],['ko/batch5/data_p%d.json'%i for i in range(1,5)],'b5')
json.dump(zh2ko,open('zh2ko.json','w'),ensure_ascii=False)
d=json.load(open(B+'batch6/in_2.json'))
hit=[(i,x['zh'],zh2ko[x['zh']]) for i,x in enumerate(d) if x['zh'] in zh2ko]
print(len(zh2ko),'hits',len(hit))
with open('hits.txt','w') as f:
    for i,z,v in hit: f.write('%d\t%s\t%s\n'%(i,z,' || '.join(sorted(set(a for a,b in v)))))
