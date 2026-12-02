import json,sys
m=json.load(open('prior.json'))
n=int(sys.argv[2]) if len(sys.argv)>2 else 8
for t in sys.argv[1].split(','):
    hits=[(k,v) for k,v in m.items() if t in k]
    hits.sort(key=lambda kv:len(kv[0]))
    print(f'== {t} ({len(hits)})')
    for k,v in hits[:n]: print('  ',k[:70].replace('\n','⏎'),'=>',str(v)[:140].replace('\n','⏎'))
