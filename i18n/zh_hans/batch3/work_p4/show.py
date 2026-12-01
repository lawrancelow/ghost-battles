import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/zh_hans/batch3/work_p4/draft.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in d[a:b]:
    at=i['at'].replace('data/nat/','').replace('.json:','').replace('data/','')
    f=''.join(x[0] for x in i['fl'])
    print(f"{i['n']}|{i['sp']}|{at[:40]}|{f}| {i['d']}")
