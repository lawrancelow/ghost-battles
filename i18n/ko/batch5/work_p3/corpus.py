import json,glob,os
B='/home/claude/ghost-battles/i18n/'
pairs={}
def add(zh,ko,src):
    if zh and ko: pairs.setdefault(zh,[]).append((ko,src))
for f in ['ko/batch1/names_ghost.json','ko/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): add(k,v,f.split('/')[-1])
# batch2
q=json.load(open(B+'ko/batch2/quest.json')); inp=json.load(open(B+'batch2/in_quest.json'))
for x in inp: add(x['zh'],q.get(x['key']),'b2')
for n in '1234':
    o=json.load(open(B+f'ko/batch3/story_p{n}.json'))
    for x in json.load(open(B+f'batch3/in_{n}.json')): add(x['zh'],o.get(x['key']),'b3p'+n)
o=json.load(open(B+'ko/batch3/story_pb.json'))
for x in json.load(open(B+'batch3/in_b.json')): add(x['zh'],o.get(x['key']),'b3pb')
for n in '123456':
    o=json.load(open(B+f'ko/batch4/chatter_p{n}.json'))
    for x in json.load(open(B+f'batch4/in_{n}.json')): add(x['zh'],o.get(x['key']),'b4p'+n)
json.dump(pairs,open(B+'ko/batch5/work_p3/corpus.json','w'),ensure_ascii=False)
print(len(pairs))
