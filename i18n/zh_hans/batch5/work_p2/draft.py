import json,opencc
cc=opencc.OpenCC('t2s')
d=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_2.json'))
out={x['key']:cc.convert(x['zh']) for x in d}
json.dump(out,open('draft.json','w'),ensure_ascii=False,indent=0)
with open('ctx.txt','w') as f:
  for i,x in enumerate(d):
    f.write(f"#{i} {x['refs'][0]['at'].split(':',1)[1] if x['refs'] else ''} {'+'+str(len(x['refs'])-1) if len(x['refs'])>1 else ''} {x['flags'] or ''}\n  {out[x['key']]}\n")
