import json,glob,os
os.chdir('/home/claude/ghost-battles/i18n')
d=json.load(open('batch5/in_3.json'))
t={}
for f in sorted(glob.glob('en/batch5/work_p3/chunks/c*.json')):
    for k,v in json.load(open(f)).items(): t[int(k)]=v
out={}
for i,e in enumerate(d):
    if i in t: out[e['key']]=t[i]
json.dump(out,open('en/batch5/data_p3.json','w'),ensure_ascii=False,indent=1)
print(len(out),len(d))
