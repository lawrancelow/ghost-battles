import json,sys
tm=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/work_p1/tm.json'))
for term in sys.argv[1:]:
    n=0
    print('==',term)
    hits=[(z,v) for z,v in tm.items() if term in z]
    hits.sort(key=lambda x:len(x[0]))
    for z,v in hits[:int(__import__('os').environ.get('N','6'))]:
        print('  ',z[:70],'=>',v[0][0][:90],'|',v[0][1])
