import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch5/work_p4/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
out={}
for x in d:
    if 'dict_key' in x['fl'] or 'internal_cmp' in x['fl']:
        out[x['key']]=x['zh']; continue
    out[x['key']]=OV.get(x['n'],x['g'])
import os
json.dump(out,open(B+'zh_hans/batch5/data_p4.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV))
