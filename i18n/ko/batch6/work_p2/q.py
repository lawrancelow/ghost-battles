import json,sys
z=json.load(open('zh2ko.json'))
for term in sys.argv[1:]:
    hits=[(k,v) for k,v in z.items() if term in k]
    hits.sort(key=lambda kv:len(kv[0]))
    print('==',term,len(hits))
    for k,v in hits[:4]: print('  ',k[:50],'=>',v[0][0][:90])
