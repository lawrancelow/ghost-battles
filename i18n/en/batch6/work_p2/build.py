import json,glob,re
IN='/home/claude/ghost-battles/i18n/batch6/in_2.json'
OUT='/home/claude/ghost-battles/i18n/en/batch6/ui_p2.json'
d=json.load(open(IN))
tr={}
for f in sorted(glob.glob('/home/claude/ghost-battles/i18n/en/batch6/work_p2/chunks/*.tsv')):
    for ln in open(f,encoding='utf-8').read().split('\n'):
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, i
        tr[i]=t.replace('\\n','\n')
out={}
for i,x in enumerate(d):
    out[x['key']]=tr[i]
json.dump(out,open(OUT,'w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(out))
