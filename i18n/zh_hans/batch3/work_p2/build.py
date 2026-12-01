import json
B='/home/claude/ghost-battles/i18n/'
exec(open(B+'zh_hans/batch3/work_p2/ov.py').read())
d=json.load(open(B+'zh_hans/batch3/work_p2/draft.json'))
out={i['key']:OV.get(i['n'],i['d']) for i in d}
json.dump(out,open(B+'zh_hans/batch3/story_p2.json','w'),ensure_ascii=False,indent=1)
print(len(out))
