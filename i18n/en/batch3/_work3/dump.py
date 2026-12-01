import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_3.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a,min(b,len(d))):
    x=d[i]; r=x['refs'][0]['at'].replace('data/nat/','').replace('.json:','|')
    fl=','.join(f for f in x['flags'] if f!='yue_only')
    print(f"{i}\t{r}\t{x['speaker']}\t{fl}\t{x['zh']}")
