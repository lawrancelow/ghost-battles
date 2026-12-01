import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/zh_hans/batch3/work_pb/draft.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in d[a:b]:
    at=i['at'][0] if i['at'] else ''
    at=at.replace('story_v2.json:.scenes.','')
    print('%d [%s] %s%s\n   %s'%(i['n'],i['sp'],at,(' FL'+str(i['fl'])) if i['fl'] else '',i['d']))
