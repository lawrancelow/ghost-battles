import json,opencc
B='/home/claude/ghost-battles/i18n/'
cc=opencc.OpenCC('t2s')
d=json.load(open(B+'batch4/in_1.json'))
out=[]
for n,x in enumerate(d):
    out.append({'n':n,'key':x['key'],'zh':x['zh'],'d':cc.convert(x['zh']),'sp':x['speaker'],'fl':x['flags'],'ref':x['refs'][0]['at'].split(':',1)[1] if x['refs'] else '','nref':len(x['refs'])})
json.dump(out,open('draft.json','w'),ensure_ascii=False,indent=0)
with open('ctx.txt','w') as f:
    for i in out:
        f.write(f"{i['n']}\t{i['ref']}{'(+%d)'%(i['nref']-1) if i['nref']>1 else ''}\t{i['sp']}\t{','.join(i['fl'])}\t{i['d']}\n")
