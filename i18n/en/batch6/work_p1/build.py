import json,glob,runpy
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch6/in_1.json'))
T={}
for f in sorted(glob.glob('chunks/c*.py')):
    d=runpy.run_path(f)['T']
    for k in d:
        if k in T: print('dup idx',k,f)
    T.update(d)
miss=[i for i in range(len(src)) if i not in T]
extra=[i for i in T if i>=len(src)]
print('missing',miss[:50],len(miss),'extra',extra)
out={e['key']:T[i] for i,e in enumerate(src) if i in T}
json.dump(out,open(B+'en/batch6/ui_p1.json','w'),ensure_ascii=False,indent=1)
print(len(out))
