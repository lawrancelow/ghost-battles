import json,sys,re
d=json.load(open('draft.json')); inp=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_2.json'))
order=json.load(open('order.json'))
exec(open('sib.py').read().split('at2n={}')[0].replace("d=json.load(open(B+'batch4/in_2.json'))",''))
ctx={}
cur=None
for line in open('ctx.txt'):
    if line.startswith('#'):
        n=int(line[1:].split()[0]); cur=n; ctx[n]=line
a,b=int(sys.argv[1]),int(sys.argv[2])
last=''
sib=json.load(open('sib.json'))
for pos in range(a,min(b,len(order))):
    n=order[pos]; i=inp[n]; o=d[n]
    if str(n) in sib: continue
    m=re.search(r'\[[a-z_0-9]+ A=.*?\]|\[新=.*?\]',ctx[n]); h=m.group(0) if m else ''
    at=i['refs'][0]['at'].split(':')[1]
    grp=re.sub(r'\.lines.*|\[\d+\]\[\d+\]$','',at)
    if grp+h!=last: print('==',grp,h); last=grp+h
    sp=i['speaker']
    m2=re.match(r'(.*)\[(\d+)\]$',i['refs'][0]['at'])
    if not sp and m2:
        par=get(m2.group(1))
        if isinstance(par,list) and len(par)>=3 and isinstance(par[0],str) and len(par[0])<=8: sp=par[0]
    y=f"  〈{i['yue']}〉" if i['yue'] and len(sys.argv)>3 else ''
    rr=f"  R:{o['reuse']}" if o['reuse'] and o['reuse']!=o['d'] else ''
    print(f"{pos}/#{n} {sp}: {o['d']}{y}{rr}{' FL'+str(i['flags']) if i['flags'] else ''}{' +'+str(len(i['refs'])-1) if len(i['refs'])>1 else ''}")
