import json,glob
I='/home/claude/ghost-battles/i18n/'
d=json.load(open(I+'batch5/in_4.json'))
tr={}
for f in sorted(glob.glob(I+'en/batch5/work_p4/tr/*.tsv')):
    for l in open(f,encoding='utf-8'):
        l=l.rstrip('\n')
        if not l: continue
        i,t=l.split('\t',1); i=int(i)
        assert i not in tr, i
        tr[i]=t
miss=[i for i in range(len(d)) if i not in tr]
print('missing',len(miss),miss[:20])
out={x['key']:tr.get(i,'') for i,x in enumerate(d)}
json.dump(out,open(I+'en/batch5/data_p4.json','w'),ensure_ascii=False,indent=1)
print('written',len(out))
