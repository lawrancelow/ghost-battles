import json,re,glob,collections,sys
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_5.json'))
rows=collections.OrderedDict()
for e in d:
  for r in e['refs']:
    m=re.match(r'.*named\.(\w+)\[(\d+)\](?:\[(\d+)\])?$',r['at'])
    if not m: continue
    rows.setdefault(f"@{m.group(1)}#{m.group(2)}",set()).add(e['key'])
tr={}
for f in sorted(glob.glob(B+'ko/batch4/work_p5/t_*.tsv')):
  for ln in open(f,encoding='utf-8'):
    ln=ln.rstrip('\n')
    if not ln: continue
    a,b=ln.split('\t'); assert a not in tr,a; tr[a]=b.strip()
miss=[r for r in rows if r not in tr]; extra=[r for r in tr if r not in rows]
print('rows',len(rows),'tr',len(tr),'miss',miss,'extra',extra)
out={}; conflict=0
for r,ks in rows.items():
  for k in ks:
    if k in out and out[k]!=tr[r]: conflict+=1; print('CONFLICT',k,out[k],'|',tr[r])
    out[k]=tr[r]
res={e['key']:out.get(e['key'],'') for e in d}
json.dump(res,open(B+'ko/batch4/chatter_p5.json','w'),ensure_ascii=False,indent=1)
# checks
err=0
ph=re.compile(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n')
for e in d:
  t=res[e['key']]
  if not t.strip(): print('EMPTY',e['key']); err+=1
  a=ph.findall(e['zh']); b=ph.findall(t)
  if sorted(a)!=sorted(b): print('PH',e['key'],a,b); err+=1
  if re.search(r'[一-鿿]',re.sub(r'[가-힣]\([一-鿿]\)','',t)):
    cj=re.findall(r'[一-鿿]+',t); print('CJK',e['key'],cj,t)
  if re.search(r"['\"]",t): print('ASCIIQ',e['key'],t); err+=1
  if re.search(r'[「」『』]',t): print('BRK',e['key'],t); err+=1
  lat=re.findall(r'[A-Za-z][A-Za-z\-]*',t)
  if lat: print('LATIN',e['key'],lat)
  # paren count
  for o,c in ['()','（）']:
    pass
  if t.count('(')!=t.count(')'): print('PAREN',e['key'],t); err+=1
# dup korean across different rows
inv=collections.defaultdict(list)
for r,t in tr.items(): inv[t].append(r)
for t,rs in inv.items():
  if len(rs)>1: print('DUPKO',rs,t)
print('entries',len(d),'out',len(res),'nonempty',sum(1 for v in res.values() if v.strip()),'errors',err,'conflicts',conflict)
