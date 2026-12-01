import json,glob,collections
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch4/in_3.json'))
tr={}
for f in sorted(glob.glob(B+'en/batch4/work_p3/tr_*.tsv')):
    for l in open(f,encoding='utf-8'):
        l=l.rstrip('\n')
        if not l: continue
        i,t=l.split('\t',1); i=int(i)
        assert i not in tr, i
        tr[i]=t
out=collections.OrderedDict()
for i,x in enumerate(inp):
    if i in tr: out[x['key']]=tr[i]
json.dump(out,open(B+'en/batch4/chatter_p3.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(out),'/',len(inp))
