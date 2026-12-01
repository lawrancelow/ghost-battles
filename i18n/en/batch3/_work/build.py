import json,glob
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_1.json'))
T={}
for f in sorted(glob.glob(B+'en/batch3/_work/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i); assert i not in T,i; T[i]=t
out={}
for i,x in enumerate(d):
    t=T.get(i)
    if t is None: print('MISSING',i); continue
    if t=='=':
        assert ('dict_key' in x['flags'] or 'internal_cmp' in x['flags']), (i,x['zh'])
        t=x['zh']
    out[x['key']]=t
json.dump(out,open(B+'en/batch3/story_p1.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(d),len(out))
