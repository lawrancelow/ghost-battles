#!/usr/bin/env python3
# 查已譯：python3 q.py 詞1 詞2 ...（先精確，後包含）
import json,sys,glob
B='/home/claude/ghost-battles/i18n/'
pairs=[]
for k,v in json.load(open(B+'ko/batch1/names_ghost.json')).items(): pairs.append(('N',k,v))
for k,v in json.load(open(B+'ko/batch1/names_item.json')).items(): pairs.append(('I',k,v))
q=json.load(open(B+'ko/batch2/quest.json'))
for x in json.load(open(B+'batch2/in_quest.json')):
    if x['key'] in q: pairs.append(('Q',x['zh'],q[x['key']]))
for p in ['1','2','3','4','b']:
    t=json.load(open(B+f'ko/batch3/story_p{p}.json'))
    for x in json.load(open(B+f'batch3/in_{p}.json')):
        if x['key'] in t: pairs.append(('S'+p,x['zh'],t[x['key']]))
for f in sorted(glob.glob(B+'ko/batch4/chatter_p*.json')):
    t=json.load(open(f)); n=f.split('_p')[-1][0]
    try:
        for x in json.load(open(B+f'batch4/in_{n}.json')):
            if x['key'] in t: pairs.append(('C'+n,x['zh'],t[x['key']]))
    except Exception: pass
lim=int(__import__('os').environ.get('LIM','6'))
for t in sys.argv[1:]:
    print('==',t)
    ex=[p for p in pairs if p[1]==t]
    for p in ex[:3]: print('  =',p[0],p[2][:150].replace('\n','/'))
    n=0
    for p in pairs:
        if t in p[1] and p[1]!=t:
            print('  ',p[0],p[1][:60].replace('\n','/'),'=>',p[2][:140].replace('\n','/')); n+=1
            if n>=lim: break
