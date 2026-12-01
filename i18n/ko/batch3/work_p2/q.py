#!/usr/bin/env python3
# 查已定譯名：python3 q.py 詞1 詞2 ...
import json,sys
B='/home/claude/ghost-battles/i18n/'
ko={}
for f in ['ko/batch1/names_ghost.json','ko/batch1/names_item.json']:
    ko.update(json.load(open(B+f)))
src=json.load(open(B+'batch2/in_quest.json')); q=json.load(open(B+'ko/batch2/quest.json'))
for t in sys.argv[1:]:
    print('==',t)
    for k,v in ko.items():
        if t in k: print('  N',k,'=>',v)
    n=0
    for x in src:
        if t in x['zh'] and x['key'] in q:
            print('  Q',x['zh'][:70].replace('\n','/'),'=>',q[x['key']][:110].replace('\n','/')); n+=1
            if n>=4: break
