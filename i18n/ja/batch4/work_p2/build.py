import json,re,glob
I='/home/claude/ghost-battles/i18n/'
lid=json.load(open('lid.json'))
tr={}
for f in sorted(glob.glob('t*.txt')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        k,v=ln.split('|',1)
        assert k not in tr,('dup',k); tr[k]=v
miss=[k for k in lid if k not in tr]; extra=[k for k in tr if k not in lid]
print('L total',len(lid),'tr',len(tr),'miss',miss[:20],'extra',extra[:20])
k2j={}
for L,keys in lid.items():
    for k in keys: k2j[k]=tr.get(L,'')
inp=json.load(open(I+'batch4/in_2.json'))
out={r['key']:k2j.get(r['key'],'') for r in inp}
json.dump(out,open(I+'ja/batch4/chatter_p2.json','w'),ensure_ascii=False,indent=1)
print('written',len(out))
