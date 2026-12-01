import json,os
R='/home/claude/ghost-battles/i18n'
def load():
    C=[]  # (tag, path, key, zh, yue, ko)
    for i in range(1,7):
        src={e['key']:e for e in json.load(open(f'{R}/batch4/in_{i}.json'))}
        p=f'{R}/ko/batch4/chatter_p{i}.json'; d=json.load(open(p))
        for k,v in d.items(): C.append((f'b4p{i}',p,k,src[k]['zh'],src[k].get('yue',''),v))
    for t,inf in [('1','in_1'),('2','in_2'),('3','in_3'),('4','in_4'),('b','in_b')]:
        src={e['key']:e for e in json.load(open(f'{R}/batch3/{inf}.json'))}
        p=f'{R}/ko/batch3/story_p{t}.json'; d=json.load(open(p))
        for k,v in d.items(): C.append((f'b3p{t}',p,k,src[k]['zh'] if k in src else '?',src.get(k,{}).get('yue',''),v))
    src={e['key']:e for e in json.load(open(f'{R}/batch2/in_quest.json'))}
    p=f'{R}/ko/batch2/quest.json'; d=json.load(open(p))
    for k,v in d.items(): C.append(('b2',p,k,src[k]['zh'] if k in src else '?','',v))
    for n in ['names_item','names_ghost']:
        p=f'{R}/ko/batch1/{n}.json'; d=json.load(open(p))
        for k,v in d.items(): C.append(('b1'+n[6:],p,k,k,'',v))
    return C
