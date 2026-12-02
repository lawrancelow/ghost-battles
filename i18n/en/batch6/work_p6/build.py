import json,glob,runpy
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
T={}
for f in sorted(glob.glob('tr/c*.py')):
    t=runpy.run_path(f)['T']
    for k in t:
        assert k not in T, (f,k)
    T.update(t)
missing=[i for i in range(len(d)) if i not in T]
print('entries',len(d),'translated',len(T),'missing',missing[:20])
out={x['key']:T[i] for i,x in enumerate(d) if i in T}
import os
os.makedirs('/home/claude/ghost-battles/i18n/en/batch6',exist_ok=True)
json.dump(out,open('/home/claude/ghost-battles/i18n/en/batch6/ui_p6.json','w'),ensure_ascii=False,indent=1)
print('written',len(out))
