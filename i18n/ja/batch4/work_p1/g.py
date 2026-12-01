import json,sys,os
B='/home/claude/ghost-battles/i18n/'
pairs=[]
for n,o in [('1','p1'),('2','p2'),('3','p3'),('4','p4'),('b','pb')]:
    ins=json.load(open(B+f'batch3/in_{n}.json')); tr=json.load(open(B+f'ja/batch3/story_{o}.json'))
    for e in ins: pairs.append((e['zh'],tr.get(e['key'],''),o))
for f in ['ja/batch1/names_ghost.json','ja/batch1/names_item.json','ja/batch2/quest.json']:
    for k,v in json.load(open(B+f)).items(): pairs.append((k,v,f.split('/')[-1]))
q=sys.argv[1]; lim=int(sys.argv[2]) if len(sys.argv)>2 else 12
c=0
for z,j,o in pairs:
    if q in z or q in j:
        print(f'[{o}] {z}\n    => {j}'); c+=1
        if c>=lim: break
