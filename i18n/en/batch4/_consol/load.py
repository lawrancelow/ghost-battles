import json
B='/home/claude/ghost-battles/i18n/'
PARTS=[('b4p%d'%i,B+'batch4/in_%d.json'%i,B+'en/batch4/chatter_p%d.json'%i) for i in range(1,7)]
PARTS+=[('b3p%d'%i,B+'batch3/in_%d.json'%i,B+'en/batch3/story_p%d.json'%i) for i in range(1,5)]
PARTS+=[('b3pb',B+'batch3/in_b.json',B+'en/batch3/story_pb.json')]
PARTS+=[('b2',B+'batch2/in_quest.json',B+'en/batch2/quest.json')]
def load():
    rows=[]; trs={}
    for name,i,o in PARTS:
        src=json.load(open(i)); tr=json.load(open(o)); trs[name]=(o,tr)
        for n,e in enumerate(src):
            rows.append(dict(part=name,idx=n,key=e['key'],zh=e['zh'],yue=e.get('yue',''),spk=e.get('speaker',''),flags=e.get('flags',[]),refs=e.get('refs',[]),en=tr[e['key']]))
    b1={}
    for f in ['names_ghost','names_item']:
        d=json.load(open(B+'en/batch1/%s.json'%f))
        for k,v in d.items(): b1[k]=v
    return rows,trs,b1
