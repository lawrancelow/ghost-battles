import json,glob,difflib,os
os.chdir('/home/claude/ghost-battles/i18n')
src={}  # key->(zh,yue,refs)
for f in glob.glob('source_v1_20261130/strings_*.json')+glob.glob('source/strings_*.json'):
    d=json.load(open(f))
    for e in d.get('items',[]):
        src[e['key']]=e
ja={}
for f in glob.glob('ja/batch*/*.json'):
    if 'before' in f: continue
    d=json.load(open(f))
    for k,v in d.items():
        if isinstance(v,str): ja[k]=v
# map zh->ja
zh2ja={}
for k,v in ja.items():
    if k in src: zh2ja[src[k]['zh_hant']]=v; 
    else: zh2ja[k]=v
refidx={}
for k,e in src.items():
    for r in e.get('refs',[]): refidx.setdefault(r['at'],[]).append(k)
delta=json.load(open('batch7/in_delta.json'))
zhs=list(zh2ja)
for i,e in enumerate(delta):
    out=[]
    for r in e['refs']:
        for k in refidx.get(r['at'],[]):
            if k!=e['key']:
                z=src[k]['zh_hant']; out.append(('REF',z,ja.get(k) or zh2ja.get(z)))
    m=difflib.get_close_matches(e['zh_hant'],zhs,n=2,cutoff=0.5)
    for z in m: out.append(('SIM',z,zh2ja[z]))
    if e['yue']:
        for z in difflib.get_close_matches(e['yue'],zhs,n=1,cutoff=0.6): out.append(('SIMY',z,zh2ja[z]))
    print(i,e['zh_hant']); 
    seen=set()
    for o in out:
        if o[1] in seen: continue
        seen.add(o[1]); print('   ',o)
