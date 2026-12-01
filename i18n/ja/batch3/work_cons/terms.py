from g import rows
import re,collections,sys
terms=sys.argv[1].split(',')
ja_cands=sys.argv[2].split(',')
for z in terms:
    print('=====',z)
    c=collections.Counter()
    for p,i,x,t in rows:
        if z in x['zh']:
            hits=[j for j in ja_cands if j in t]
            c[(p,tuple(hits))]+=1
    for k,v in sorted(c.items()): print('  ',k,v)
