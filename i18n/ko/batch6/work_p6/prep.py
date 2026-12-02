import json,sys,collections
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch5/work_cons')
import corpus
C=corpus.load()
lk=collections.defaultdict(collections.Counter)
for t,p,k,zh,yue,ko,r in C: lk[zh][ko]+=1
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
out={}
for i,r in enumerate(d):
    if r['zh'] in lk: out[i]=lk[r['zh']].most_common()
json.dump({str(k):v for k,v in out.items()},open('prior.json','w'),ensure_ascii=False,indent=0)
print(len(out))
for i,v in list(out.items())[:400]: print(i,d[i]['zh'],'=>',v)
