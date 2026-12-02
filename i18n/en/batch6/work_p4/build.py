# 讀 chunks/*.txt → ui_p4.json
# 格式：@@idx 然後下一行起係譯文（可多行，保留真換行）；@@idx R 則下面每行「中文=>英文」對原文逐個 replace
import json,glob,re,sys
R='/home/claude/ghost-battles/i18n/'
d=json.load(open(R+'batch6/in_4.json'))
out={}
for f in sorted(glob.glob(R+'en/batch6/work_p4/chunks/*.txt')):
    txt=open(f,encoding='utf-8').read()
    parts=re.split(r'^@@(\d+)( R)?[ \t]*\n',txt,flags=re.M)
    for i in range(1,len(parts),3):
        idx=int(parts[i]); rep=parts[i+1]; body=parts[i+2]
        if body.endswith('\n'): body=body[:-1]
        z=d[idx]['zh']
        if rep:
            t=z
            for line in body.split('\n'):
                if not line.strip(): continue
                a,b=line.split('=>',1)
                a=a.replace('\\n','\n'); b=b.replace('\\n','\n')
                if a not in t: sys.exit(f'R miss {idx}: {a!r}')
                t=t.replace(a,b)
            out[d[idx]['key']]=t.replace('␠',' ')
        else:
            out[d[idx]['key']]=body.replace('\\u3000','\u3000').replace('␠',' ')
res={e['key']:out[e['key']] for e in d if e['key'] in out}
json.dump(res,open(R+'en/batch6/ui_p4.json','w'),ensure_ascii=False,indent=1)
print('done',len(res),'/',len(d))
missing=[i for i,e in enumerate(d) if e['key'] not in out]
print('missing idx:',missing[:30], '...' if len(missing)>30 else '')
