# 獨立核對：條數、key 次序、0 空、佔位符（同中文原文＋同改前）一致
import json,re,collections
R='/home/claude/ghost-battles/i18n/'
PH=[r'%[-+0-9.]*[sdf%]',r'\{[^}]*\}',r'\[/?[a-z_]+[^\]]*\]',r'<[^>]+>',r'\n',r'\\n']
def phs(s): return [tuple(re.findall(p,s)) for p in PH]
jobs=[(f'batch6/in_{i}.json',f'ko/batch6/ui_p{i}.json',f'ko/batch6/ui_p{i}_before_consolidate.json') for i in range(1,7)]
jobs+=[('batch2/in_quest.json','ko/batch2/quest.json','ko/batch2/quest_before_consolidate_b6.json'),
 ('batch3/in_2.json','ko/batch3/story_p2.json','ko/batch3/story_p2_before_consolidate_b6.json'),
 ('batch3/in_4.json','ko/batch3/story_p4.json','ko/batch3/story_p4_before_consolidate_b6.json'),
 ('batch4/in_6.json','ko/batch4/chatter_p6.json','ko/batch4/chatter_p6_before_consolidate_b6.json'),
 ('batch5/in_1.json','ko/batch5/data_p1.json','ko/batch5/data_p1_before_consolidate_b6.json'),
 ('batch5/in_2.json','ko/batch5/data_p2.json','ko/batch5/data_p2_before_consolidate_b6.json'),
 (None,'ko/batch1/names_item.json','ko/batch1/names_item_before_consolidate_b6.json')]
tot=0
for src,cur,bef in jobs:
    c=json.load(open(R+cur)); b=json.load(open(R+bef))
    zh={e['key']:e['zh'] for e in json.load(open(R+src))} if src else {k:k for k in c}
    err=[]
    if list(c)!=list(b): err.append('key 次序／集合變咗')
    if len(c)!=len(zh): err.append(f'條數 {len(c)}≠原文 {len(zh)}')
    ch=[k for k in c if c[k]!=b.get(k)]
    for k in ch:
        if not c[k].strip(): err.append(('空',k))
        if phs(c[k])!=phs(b[k]): err.append(('佔位符同改前唔同',k))
        z=zh.get(k,'')
        for p in PH[:2]:
            if sorted(re.findall(p,z))!=sorted(re.findall(p,c[k])) and src: err.append(('佔位符同原文唔同',k,p))
    empt=[k for k in c if not str(c[k]).strip()]
    tot+=len(ch)
    print(f'{cur}: {len(c)} 條（改前 {len(b)}）改 {len(ch)} 條  空 {len(empt)}  錯 {len(err)}', err[:5])
print('合共改', tot, '條')
