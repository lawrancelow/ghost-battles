import json
B='/home/claude/ghost-battles/i18n/'
m={}
for n,o in [('1','p1'),('2','p2'),('3','p3'),('4','p4'),('b','pb')]:
    ins=json.load(open(B+f'batch3/in_{n}.json')); tr=json.load(open(B+f'ja/batch3/story_{o}.json'))
    for e in ins: m.setdefault(e['zh'],set()).add(tr.get(e['key'],''))
for f in ['ja/batch1/names_ghost.json','ja/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): m.setdefault(k,set()).add(v)
# quest: keys hashed; use batch2 input?
import glob,os
d=json.load(open(B+'batch4/in_1.json'))
out={}
for i,e in enumerate(d):
    if e['zh'] in m: out[i]=sorted(m[e['zh']])
json.dump(out,open('exact.json','w'),ensure_ascii=False,indent=0)
for i,v in out.items(): print(i,d[i]['zh'],'=>',v)
