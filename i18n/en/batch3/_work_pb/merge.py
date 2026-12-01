import json,glob,os
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch3/in_b.json'))
keys=[x['key'] for x in src]
tr={}
for f in sorted(glob.glob(B+'en/batch3/_work_pb/c*.json')):
    d=json.load(open(f))
    for k,v in d.items():
        if k not in set(keys): print('UNKNOWN',f,k)
        if k in tr and tr[k]!=v: print('DUP-DIFF',f,k)
        tr[k]=v
out={k:tr[k] for k in keys if k in tr}
json.dump(out,open(B+'en/batch3/story_pb.json','w'),ensure_ascii=False,indent=1)
print('done',len(out),'/',len(keys))
