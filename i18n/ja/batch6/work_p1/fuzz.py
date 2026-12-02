import json,difflib
tm=json.load(open('tm.json'))
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_1.json'))
keys=[k for k in tm if len(k)>=4]
out={}
for i,x in enumerate(d):
    z=x['zh']
    if len(z)<4: continue
    best=[]
    for k in keys:
        if abs(len(k)-len(z))>max(3,len(z)*0.3): continue
        sm=difflib.SequenceMatcher(None,z,k)
        if sm.real_quick_ratio()<0.7 or sm.quick_ratio()<0.7: continue
        r=sm.ratio()
        if r>=0.7: best.append((r,k))
    best.sort(reverse=True)
    if best: out[i]=[(round(r,2),k,tm[k][0][0],tm[k][0][1]) for r,k in best[:2]]
json.dump(out,open('fuzz.json','w'),ensure_ascii=False,indent=0)
print(len(out))
