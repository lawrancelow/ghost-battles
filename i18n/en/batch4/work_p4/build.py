import json,glob,re
d=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_4.json'))
tr={}
for f in sorted(glob.glob('tr/c*.txt')):
    for line in open(f,encoding='utf-8'):
        line=line.rstrip('\n')
        if not line.strip(): continue
        i,t=line.split('\t',1); i=int(i)
        assert i not in tr, i
        if t=='^': t=tr[i-1]
        tr[i]=t
out={}
for i,x in enumerate(d):
    out[x['key']]=tr.get(i,'')
json.dump(out,open('../chatter_p4.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(out), 'missing', [i for i in range(len(d)) if i not in tr])
