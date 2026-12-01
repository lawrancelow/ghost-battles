import json,glob
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_3.json'))
tr={}
for f in sorted(glob.glob(B+'en/batch3/_work3/c*.tsv')):
    for l in open(f,encoding='utf-8'):
        l=l.rstrip('\n')
        if not l: continue
        i,t=l.split('\t',1)
        i=int(i)
        assert i not in tr, (f,i)
        tr[i]=t.replace('\\n','\n')
out={}
for i,x in enumerate(d):
    if i in tr: out[x['key']]=tr[i]
json.dump(out,open(B+'en/batch3/story_p3.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('written',len(out),'of',len(d))
