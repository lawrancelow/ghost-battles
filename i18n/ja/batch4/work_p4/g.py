import json,sys,glob
pairs=[]
for n in ['1','2','3','4','b']:
    o=json.load(open(f'/home/claude/ghost-battles/i18n/ja/batch3/story_p{n}.json'))
    for x in json.load(open(f'/home/claude/ghost-battles/i18n/batch3/in_{n}.json')):
        pairs.append((x['zh'],o.get(x['key'],'')))
o=json.load(open('/home/claude/ghost-battles/i18n/ja/batch2/quest.json'))
for x in json.load(open('/home/claude/ghost-battles/i18n/batch2/in_quest.json')):
    pairs.append((x['zh'],o.get(x['key'],'')))
import os
for n in range(1,7):
    p=f'/home/claude/ghost-battles/i18n/ja/batch4/chatter_p{n}.json'
    if os.path.exists(p):
        o=json.load(open(p))
        for x in json.load(open(f'/home/claude/ghost-battles/i18n/batch4/in_{n}.json')):
            if x['key'] in o: pairs.append((x['zh'],o[x['key']]))
lim=int(sys.argv[2]) if len(sys.argv)>2 else 6
c=0
for z,j in pairs:
    if sys.argv[1] in z:
        print(z,'=>',j); c+=1
        if c>=lim: break
