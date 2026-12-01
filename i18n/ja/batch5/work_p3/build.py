import json,re,collections,sys
B='/home/claude/ghost-battles/i18n/'
T={}
for n in 'abcd':
    ns={}; exec(open(f'tr_{n}.py').read(),ns); 
    for k,v in ns['T'].items():
        assert k not in T,k; T[k]=v
T[832]='アフク兄さんの昔のメッセージ'
T[488]='最大Lvまで'
d=json.load(open(B+'batch5/in_3.json'))
missing=[i for i in range(len(d)) if i not in T]; extra=[k for k in T if k>=len(d)]
out={r['key']:T[i] for i,r in enumerate(d) if i in T}
json.dump(out,open(B+'ja/batch5/data_p3.json','w'),ensure_ascii=False,indent=1)
print('n_in',len(d),'n_out',len(out),'missing',missing,'extra',extra)
