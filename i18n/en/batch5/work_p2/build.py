import json,glob
src=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_2.json'))
tr={}
for f in sorted(glob.glob('chunks/*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1); i=int(i)
        assert i not in tr, ('dup idx',i); tr[i]=t
missing=[i for i in range(len(src)) if i not in tr]
assert not missing, missing
out={e['key']:tr[i] for i,e in enumerate(src)}
json.dump(out,open('/home/claude/ghost-battles/i18n/en/batch5/data_p2.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('written',len(out))
