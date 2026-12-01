import json,re
G='/home/claude/wt/int/godot/data/'
ng=json.load(open('prior.json'))
idn={}
d=json.load(open(G+'n30_data.json'))
for k,v in d['GHOSTS'].items(): idn[k]=v.get('name')
txt=open(G+'core.json').read()
for m in re.finditer(r'"(\w+)":\{"name":"([^"]+)","title"',txt):
    idn.setdefault(m.group(1),m.group(2))
def en(i):
    z=idn.get(i,i); return f"{z}={ng.get(z,'?')}"
