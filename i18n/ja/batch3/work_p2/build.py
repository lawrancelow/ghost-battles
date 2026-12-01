import json,glob,os
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_2.json'))
tr={}
for f in sorted(glob.glob(B+'ja/batch3/work_p2/t[A-Z].tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i); assert i not in tr,('dup',i); tr[i]=t.replace('\\n','\n')
out={}
for i,x in enumerate(d):
    out[x['key']]=tr[i]
json.dump(out,open(B+'ja/batch3/story_p2.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(d),len(tr),len(out))
