import json,re,opencc
exec(open('ov.py').read())
d=json.load(open('draft.json'))
out={}
for n,i in enumerate(d):
    out[i['key']]=OV.get(n,i['d'])
json.dump(out,open('../quest.json','w'),ensure_ascii=False,indent=1)
