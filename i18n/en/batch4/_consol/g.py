import sys,re;sys.path.insert(0,'/home/claude/ghost-battles/i18n/en/batch4/_consol')
from load import load
rows,trs,b1=load()
pat=re.compile(sys.argv[1]); zp=re.compile(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2] else None
for r in rows:
    if pat.search(r['en']) and (zp is None or zp.search(r['zh'])):
        print(r['part'],r['idx'],r['key'],'|',r['zh'][:70],'|',r['en'][:200])
if '-b1' in sys.argv:
    for k,v in b1.items():
        if pat.search(v): print('b1',k,'|',v)
