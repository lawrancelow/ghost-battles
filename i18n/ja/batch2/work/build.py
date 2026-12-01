import json,re,sys
sys.path.insert(0,'.')
from tr1 import T
for f in ['tr2.tsv','tr3.tsv','tr4.tsv']:
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1); i=int(i)
        assert i not in T, i
        T[i]=t.replace('\\n','\n')
d=json.load(open('/home/claude/ghost-battles/i18n/batch2/in_quest.json'))
CJK=r'[\u3000-\u30ff\u4e00-\u9fff\uff00-\uffef]'
out={}
for i,x in enumerate(d):
    t=T.get(i)
    if t is None: continue
    # 數字同日文之間唔要半形空格
    t=re.sub(rf'(?<={CJK}) (?=\d)','',t); t=re.sub(rf'(?<=\d) (?={CJK})','',t)
    t=re.sub(r'章(\d)',r'章 \1',t); t=t.replace('%d 枚目','%d枚目')
    out[x['key']]=t
json.dump(out,open('../quest.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(T),len(out),[i for i in range(780) if i not in T])
