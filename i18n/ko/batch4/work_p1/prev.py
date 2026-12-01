import json,glob
m={}
def add(zh,ko,src):
    if zh and ko and zh!=ko: m.setdefault(zh,[]).append((ko,src))
for f in ['ko/batch1/names_ghost.json','ko/batch1/names_item.json']:
    for k,v in json.load(open(f)).items(): add(k,v,f.split('/')[-1])
q=json.load(open('batch2/in_quest.json')); qk=json.load(open('ko/batch2/quest.json'))
for e in q: add(e['zh'],qk.get(e['key']),'quest')
for n,src in [('1','story_p1'),('2','story_p2'),('3','story_p3'),('4','story_p4'),('b','story_pb')]:
    ins=json.load(open(f'batch3/in_{n}.json')); out=json.load(open(f'ko/batch3/{src}.json'))
    for e in ins: add(e['zh'],out.get(e['key']),src)
json.dump(m,open('ko/batch4/work_p1/prev_map.json','w'),ensure_ascii=False)
d=json.load(open('batch4/in_1.json'))
hit=0
for i,e in enumerate(d):
    if e['zh'] in m:
        hit+=1; print(i,e['key'],e['zh'],'=>',m[e['zh']][:2])
print('hits',hit)
