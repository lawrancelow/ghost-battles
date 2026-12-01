import json,glob
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_2.json'))
T={}
for f in sorted(glob.glob(B+'en/batch3/_work_p2/tr/t*.txt')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in T,(i,f)
        T[i]=t.replace('\\n','\n')
out={}
miss=[i for i in range(len(d)) if i not in T]
assert not miss,miss[:20]
for i,x in enumerate(d): out[x['key']]=T[i]
assert len(out)==len(d)
json.dump(out,open(B+'en/batch3/story_p2.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('written',len(out))
