import json,sys
c=json.load(open('corpus.json'))
for t in sys.argv[1:]:
    hits=[(k,v[0][0],v[0][1]) for k,v in c.items() if t in k]
    hits.sort(key=lambda x:len(x[0]))
    print('==',t,len(hits))
    for h in hits[:4]: print('  ',h[0][:60],'=>',h[1][:90],h[2])
