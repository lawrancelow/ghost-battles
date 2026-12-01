# merge tr_*.tsv (idx \t ja) into data_p2.json, keyed by in_2 order
import json,glob,sys
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch5/in_2.json'))
tr={}
for f in sorted(glob.glob(B+'ja/batch5/work_p2/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip() or ln.startswith('#'): continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr: print('DUP',i,f)
        tr[i]=t.replace('\\n','\n')
out={}
for i,x in enumerate(src):
    if i in tr: out[x['key']]=tr[i]
json.dump(out,open(B+'ja/batch5/data_p2.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('done',len(out),'/',len(src))
