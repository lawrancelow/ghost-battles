import json,sys
from tm import load
tm=load(); m={}
for z,j,f in tm: m.setdefault(z,[]).append((j,f))
d=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_4.json'))
n=0
for i,e in enumerate(d):
    if e['zh'] in m:
        n+=1; print(i,e['zh'],'=>',m[e['zh']][:3])
print('hits',n)
