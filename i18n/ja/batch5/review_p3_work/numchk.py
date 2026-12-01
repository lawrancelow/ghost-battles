import json,re
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch5/in_3.json')); o=json.load(open(B+'ja/batch5/data_p3.json'))
D={'零':0,'〇':0,'一':1,'二':2,'兩':2,'两':2,'三':3,'四':4,'五':5,'六':6,'七':7,'八':8,'九':9}
U={'十':10,'百':100,'千':1000,'萬':10000,'万':10000}
def cn(s):
    tot=0;sec=0;num=0
    for c in s:
        if c in D: num=D[c]
        elif c in U:
            u=U[c]
            if u==10000: tot+=(sec+num)*u; sec=0
            else: sec+=(num or 1)*u
            num=0
    return tot+sec+num
pat=re.compile(r'[0-9]+(?:\.[0-9]+)?|[零〇一二兩两三四五六七八九十百千萬万廿]+')
def nums(s):
    out=[]
    for m in pat.findall(s):
        if m[0].isdigit(): out.append(float(m))
        else:
            m=m.replace('廿','二十')
            if m in('一',): continue
            out.append(float(cn(m)))
    return sorted(x for x in out if x not in(1.0,))
for i,r in enumerate(d):
    a=nums(r['zh']); b=nums(o[r['key']])
    if a!=b: print(i,r['zh'],'|',o[r['key']],a,b)
