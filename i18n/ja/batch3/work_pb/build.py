import json,glob,collections
R='/home/claude/ghost-battles/i18n/'
d=json.load(open(R+'batch3/in_b.json'))
tr={}
dup=collections.Counter()
for f in sorted(glob.glob('t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr and tr[i]!=t: dup[i]+=1; print('DUP-DIFF',f,i,'\n  ',tr[i],'\n  ',t)
        tr[i]=t
out={}
for i,x in enumerate(d):
    if i in tr: out[x['key']]=tr[i]
json.dump(out,open(R+'ja/batch3/story_pb.json','w'),ensure_ascii=False,indent=1)
miss=[i for i in range(len(d)) if i not in tr]
print('done',len(out),'/',len(d),'missing',len(miss), miss[:30])
