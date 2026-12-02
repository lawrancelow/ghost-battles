import json,re
from lib import *
PH=re.compile(r'\{[^}]*\}|%[sd]|\[/?\w+\]|\\n')
def chk(name,inlist=None):
    d=load(name); prob=0
    if inlist is not None:
        ink=[e['key'] for e in inlist]
        if len(ink)!=len(d): print(name,'COUNT',len(ink),len(d)); prob+=1
        if ink!=list(d.keys()): print(name,'ORDER'); prob+=1
    for k,v in d.items():
        if not v.strip(): print(name,k,'EMPTY'); prob+=1
        z=zh(k) or ''
        if sorted(PH.findall(z))!=sorted(PH.findall(v)): print(name,k,'PH',PH.findall(z),PH.findall(v)); prob+=1
        for a,b in ['「」','『』','【】']:
            if v.count(a)!=v.count(b): print(name,k,'PAIR',a+b,v[:60]); prob+=1
    return len(d),prob
for n in [1,2,3,4]:
    inl=json.load(open(f'{R}/batch5/in_{n}.json'))
    print(f'b5p{n}',chk(f'b5p{n}',inl))
for n in ['b4p3','b4p6','b3p1','b3p3','b3pb','b2q','b1i']:
    print(n,chk(n))
