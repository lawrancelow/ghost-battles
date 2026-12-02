import json,importlib.util,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch6/in_5.json'))
T={}
for n in 'abcde':
    spec=importlib.util.spec_from_file_location('m'+n,B+f'en/batch6/work_p5/tr_{n}.py'); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    for k,v in m.T.items():
        assert k not in T,k
        T[k]=v
missing=[i for i in range(len(inp)) if i not in T]
print('missing idx',missing)
out={e['key']:T[i] for i,e in enumerate(inp) if i in T}
json.dump(out,open(B+'en/batch6/ui_p5.json','w'),ensure_ascii=False,indent=1)
print('wrote',len(out))
