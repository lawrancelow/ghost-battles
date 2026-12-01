import json,re,sys
B='/home/claude/ghost-battles/i18n/'
G='/home/claude/wt/int/godot/'
d=json.load(open('draft.json')); inp=json.load(open(B+'batch4/in_4.json'))
sib={int(k):v for k,v in json.load(open('sib.json')).items()}
n30=json.load(open(G+'data/n30_data.json'))['GHOSTS']
order={}
def walk(o,p):
    if isinstance(o,dict):
        for k,v in o.items(): walk(v,p+'.'+k)
    elif isinstance(o,list):
        for i,v in enumerate(o): walk(v,p+f'[{i}]')
    else: order.setdefault(p,len(order))
cd=json.load(open(G+'data/nat/chatter_data.json')); walk(cd,'')
rows=sorted(range(len(inp)),key=lambda n:order.get(inp[n]['refs'][0]['at'].split(':')[1],1e9))
json.dump(rows,open('order.json','w'))
last=None
a,b=int(sys.argv[1]),int(sys.argv[2])
for pos,n in enumerate(rows):
    if not(a<=pos<b) or n in sib: continue
    at=inp[n]['refs'][0]['at'].split(':')[1]
    g=re.search(r'named\.(\w+)',at).group(1)
    if g!=last:
        nm=n30.get(g,{}).get('name','') if g.startswith('n30') else ''
        print('==',g,nm); last=g
    # yue partner
    y=[k for k,v in sib.items() if v==n]
    yz=' 〔Y:'+inp[y[0]]['zh']+'〕' if y and inp[y[0]]['zh']!=inp[n]['zh'] else ''
    sp=''
    m=re.match(r'(.*)\[(\d+)\]$',at)
    print(f"{n}: {d[n]['d']}{yz}{' +'+str(len(inp[n]['refs'])-1) if len(inp[n]['refs'])>1 else ''}")
