import json,glob,runpy
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_3.json'))
t={}
for f in sorted(glob.glob('/home/claude/ghost-battles/i18n/en/batch6/work_p3/chunks/c*.py')):
    T=runpy.run_path(f)['T']
    for k,v in T.items():
        assert k not in t, ('dup idx',k,f)
        t[k]=v
out={}
miss=[i for i in range(len(d)) if i not in t]
print('missing idx',miss)
for i,e in enumerate(d):
    if i in t: out[e['key']]=t[i]
json.dump(out,open('/home/claude/ghost-battles/i18n/en/batch6/ui_p3.json','w'),ensure_ascii=False,indent=1)
print(len(out),len(d))
