import json,sys
sys.path.insert(0,'/home/claude/ghost-battles/i18n/en/batch2/_work')
from new_tr import NEW, FIX
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch2/in_quest.json'))
tr={}
for f in ['tr_a.tsv','tr_b.tsv']:
    for line in open(B+'en/batch2/_work/'+f,encoding='utf-8'):
        line=line.rstrip('\n')
        if line: i,t=line.split('\t',1); tr[int(i)]=t
tr.update(FIX); tr.update(NEW)
out={}
for i,x in enumerate(d):
    out[x['key']]=tr[i].replace('\\n','\n')
json.dump(out,open(B+'en/batch2/quest.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(out))
