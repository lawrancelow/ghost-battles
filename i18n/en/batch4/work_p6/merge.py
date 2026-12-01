import json,glob,collections
IN='/home/claude/ghost-battles/i18n/batch4/in_6.json'
OUT='/home/claude/ghost-battles/i18n/en/batch4/chatter_p6.json'
d=json.load(open(IN))
tr={}
for f in sorted(glob.glob('/home/claude/ghost-battles/i18n/en/batch4/work_p6/c*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, ('dup idx',i)
        tr[i]=t
out={}
for i,x in enumerate(d):
    if i in tr: out[x['key']]=tr[i]
json.dump(out,open(OUT,'w'),ensure_ascii=False,indent=1)
print('wrote',len(out),'of',len(d))
