import json,glob,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
T={}
for f in sorted(glob.glob('t_*.tsv')):
    for l in open(f,encoding='utf-8').read().split('\n'):
        if not l: continue
        i,t=l.split('\t',1); i=int(i)
        assert i not in T, ('dup',i)
        t=t.replace('\\\\n','\x00').replace('\\n','\n').replace('\x00','\\n')
        T[i]=t
miss=[i for i in range(len(d)) if i not in T]; extra=[i for i in T if i>=len(d)]
assert not miss and not extra,(miss[:10],extra)
out={r['key']:T[i] for i,r in enumerate(d)}
json.dump(out,open('/home/claude/ghost-battles/i18n/ko/batch6/ui_p6.json','w'),ensure_ascii=False,indent=1)
print('built',len(out))
