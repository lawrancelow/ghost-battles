import json,sys,os
P='/home/claude/ghost-battles/i18n/ja/batch3/work/tr.json'
tr=json.load(open(P)) if os.path.exists(P) else {}
n=0
for line in sys.stdin.read().split('\n'):
    line=line.rstrip()
    if not line.strip(): continue
    i,t=line.split('\t',1) if '\t' in line else line.split(' ',1)
    tr[str(int(i))]=t.strip(); n+=1
json.dump(tr,open(P,'w'),ensure_ascii=False,indent=0)
print('added',n,'total',len(tr))
