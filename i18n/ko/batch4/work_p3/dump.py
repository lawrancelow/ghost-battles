import json,re
d=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_3.json'))
for i,x in enumerate(d):
    p=x['refs'][0]['at'].split(':',1)[1].replace('.CHAT_DATA.','')
    print(f"{i}\t{p}\t{x['speaker']}\t{x['zh']}\t||{x['yue']}"+("\t#"+",".join(x['flags']) if x['flags'] else ''))
