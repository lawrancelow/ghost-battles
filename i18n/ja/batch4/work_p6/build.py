import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_6.json'))
tr={}
for f in sorted(glob.glob(B+'ja/batch4/work_p6/t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1); i=int(i)
        if i in tr: print('DUP idx',i,f)
        tr[i]=t
out={}
miss=[]
for i,r in enumerate(d):
    if i not in tr: miss.append(i); continue
    out[r['key']]=tr[i]
print('entries',len(d),'translated',len(out),'missing',len(miss),miss[:20])
if not miss:
    json.dump(out,open(B+'ja/batch4/chatter_p6.json','w'),ensure_ascii=False,indent=1)
    print('written')
