import json,sys
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch5/work_cons')
from corpus import load
C=load()
z={}
for t,p,k,zh,yue,ko,r in C: z.setdefault(zh,[]).append((t,ko))
json.dump(z,open('zh2ko.json','w'),ensure_ascii=False)
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_4.json'))
with open('exact.txt','w') as f:
  n=0
  for i,x in enumerate(d):
    if x['zh'] in z:
      n+=1; f.write(f"{i}\t{x['zh']}\t{' || '.join(sorted(set(k for t,k in z[x['zh']])))[:300]}\n")
print(n)
with open('compact.txt','w') as f:
  for i,x in enumerate(d):
    fl=','.join(x['flags'])
    f.write(f"#{i} [{fl}] {x['zh']}\n")
    for r in x['refs'][:2]:
      f.write(f"   @{r['at']}: {r.get('ctx','')[:220]}\n")
