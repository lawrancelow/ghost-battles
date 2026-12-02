import json,re,sys,importlib.util
R0='/home/claude/ghost-battles/i18n'
d=json.load(open(f'{R0}/batch6/in_5.json'))
T={};RR={}
for f in ['t1','t2','t3','t4']:
    spec=importlib.util.spec_from_file_location(f,f'{R0}/ko/batch6/work_p5/{f}.py'); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    T.update(m.T); RR.update(getattr(m,'R',{}))
out={}; err=[]
for i,x in enumerate(d):
    if i in T: v=T[i]
    elif i in RR:
        v=x['zh']
        for a,b in RR[i]:
            if a not in v: err.append(f'{i} replace-miss {a!r}')
            v=v.replace(a,b)
    else: err.append(f'{i} missing'); continue
    out[x['key']]=v
json.dump(out,open(f'{R0}/ko/batch6/ui_p5.json','w'),ensure_ascii=False,indent=1)
print('\n'.join(err)); print(len(out),len(d))
