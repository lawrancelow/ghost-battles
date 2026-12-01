import json,glob
d=json.load(open('batch4/in_1.json'))
t={}
for f in sorted(glob.glob('en/batch4/work_p1/chunks/c*.json')):
    for k,v in json.load(open(f)).items(): t[int(k)]=v
out={}
for i,e in enumerate(d):
    if i in t: out[e['key']]=t[i]
json.dump(out,open('en/batch4/chatter_p1.json','w'),ensure_ascii=False,indent=1)
print(len(out),len(d))
