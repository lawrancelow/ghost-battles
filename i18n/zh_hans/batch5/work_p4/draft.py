import json,opencc
B='/home/claude/ghost-battles/i18n/'
cc=opencc.OpenCC('t2s')
tm=json.load(open('tm.json'))
d=json.load(open(B+'batch5/in_4.json'))
out=[]
for n,i in enumerate(d):
    out.append(dict(n=n,key=i['key'],zh=i['zh'],yue=i['yue'],fl=i['flags'],at=i['refs'][0]['at'] if i['refs'] else '',ctx=i['refs'][0].get('ctx','') if i['refs'] else '',d=cc.convert(i['zh']),tm=tm.get(i['zh'])))
json.dump(out,open('draft.json','w'),ensure_ascii=False,indent=0)
print(sum(1 for x in out if x['tm']))
