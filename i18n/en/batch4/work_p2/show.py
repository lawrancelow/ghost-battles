import sys,json,re
G='/home/claude/wt/int/godot/data/nat/'
J={'bonds_data':json.load(open(G+'bonds_data.json')),'chatter_data':json.load(open(G+'chatter_data.json'))}
def resolve(f,path):
    o=J[f]
    for tok in re.findall(r'\.([^.\[]+)|\[(\d+)\]',path):
        o=o[tok[0]] if tok[0] else o[int(tok[1])]
    return o
a,b=int(sys.argv[1]),int(sys.argv[2])
L=open('dump.txt').read().split('\n')
inp=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_2.json'))
prev=None
for l in L[a:b]:
    i,k,at,h,sp,zh,yue,more=l.split('\t')
    if h!=prev: print('##',h); prev=h
    e=inp[int(i)]; f=e['refs'][0]['at'].split(':')[0].split('/')[-1][:-5]
    m=re.match(r'(.*)\[(\d)\]$',at)
    if not sp and m and m.group(2) in '12':
        try:
            par=resolve(f,m.group(1)); 
            if isinstance(par,list) and isinstance(par[0],str) and len(par)>=3: sp='%s~'%par[0]
        except Exception as ex: pass
    at=at.replace('.BOND_FEUDS','F').replace('.BOND_RECRUIT.','R.').replace('.CHAT_DATA.','C.')
    print(i,at,sp or '-',zh,yue if yue!='|' else '',more)
