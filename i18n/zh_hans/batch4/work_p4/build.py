import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch4/work_p4/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
sib={int(k):v for k,v in json.load(open(W+'sib.json')).items()}
inp=json.load(open(B+'batch4/in_4.json'))
out={}
def tr(n):
    i=d[n]
    if 'dict_key' in inp[n]['flags'] or 'internal_cmp' in inp[n]['flags']: return inp[n]['zh']
    return OV.get(n,i['d'])
for n,i in enumerate(d):
    out[i['key']]=tr(sib[n]) if (n in sib and n not in OV) else tr(n)
import os
os.makedirs(B+'zh_hans/batch4',exist_ok=True)
json.dump(out,open(B+'zh_hans/batch4/chatter_p4.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV),'sib',len(sib))
