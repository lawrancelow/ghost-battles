import json,sys,re
B='/home/claude/wt/int/godot/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_1.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
cache={}
for i,e in enumerate(d[a:b],a):
    out=[]
    for r in e['refs']:
        f,_,ln=r['at'].rpartition(':')
        if not f.endswith('.gd') or not ln.isdigit(): continue
        if f not in cache:
            try: cache[f]=open(B+f).read().split('\n')
            except: cache[f]=[]
        L=cache[f]; n=int(ln)-1; name=''
        for j in range(n,-1,-1):
            if j<len(L) and L[j].lstrip().startswith(('func ','static func ')):
                name=L[j].strip()[:60]; break
        out.append(f.split('/')[-1]+':'+name)
    print(i,repr(e['zh']),'|',' ; '.join(out))
