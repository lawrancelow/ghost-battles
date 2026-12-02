import json,collections,sys
B='/home/claude/ghost-battles/i18n/'
rows=[]
for p in range(1,7):
    inp=json.load(open(B+'batch6/in_%d.json'%p)); out=json.load(open(B+'ja/batch6/ui_p%d.json'%p))
    for i,x in enumerate(inp):
        rows.append((p,i,x['key'],x['zh'],out[x['key']],x['flags'],x['refs'][0]['at'] if x['refs'] else ''))
by=collections.defaultdict(list)
for r in rows: by[r[3]].append(r)
n=0
for zh,L in by.items():
    ts=set(r[4] for r in L)
    if len(ts)>1:
        n+=1
        print('##',repr(zh))
        for r in L: print('   p%d #%d %s [%s] %s'%(r[0],r[1],repr(r[4]),','.join(f for f in r[5] if f in('concat_fragment','dict_key','internal_cmp')),r[6]))
print('conflicts',n,file=sys.stderr)
