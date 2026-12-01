import json,sys
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_1.json'))
T={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    T.update(json.load(open(B+f)))
try:
    fx=json.load(open(B+'en/review/review_b1_fix.json'));T.update(fx)
except: pass
q=json.load(open(B+'en/batch2/quest.json'))
for x in json.load(open(B+'batch2/in_quest.json')):
    if len(x['zh'])<=12 and x['key'] in q: T.setdefault(x['zh'],q[x['key']])
terms=sorted([k for k in T if len(k)>=2],key=len,reverse=True)
a,b=int(sys.argv[1]),int(sys.argv[2])
for i,x in enumerate(d[a:b],a):
    refs=';'.join(r['at'].replace('data/','')+('|'+r['ctx'][:50] if r.get('ctx') else '') for r in x['refs'][:1])
    fl=','.join(x['flags'])
    zh=x['zh'];hits=[];s=zh
    for t in terms:
        if t in s: hits.append(f"{t}={T[t]}"); s=s.replace(t,'\0')
        if len(hits)>=5: break
    print(f"#{i} [{x['speaker']}] {fl} <{refs}>\n  zh: {zh}" + (f"\n  yue: {x['yue']}" if x['yue'] and x['yue']!=zh else '') + (f"\n  T: {' | '.join(hits)}" if hits else ''))
