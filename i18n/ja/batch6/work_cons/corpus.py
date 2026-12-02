import json,glob,os
B='/home/claude/ghost-battles/i18n/'
FILES=['ja/batch1/names_item.json','ja/batch1/names_ghost.json','ja/batch2/quest.json','ja/batch2/quest_f.json']+\
 ['ja/batch3/story_p%s.json'%x for x in ['1','2','3','4','b']]+['ja/batch4/chatter_p%d.json'%i for i in range(1,7)]+\
 ['ja/batch5/data_p%d.json'%i for i in range(1,5)]+['ja/batch6/ui_p%d.json'%i for i in range(1,7)]
def zhmap():
    m={}
    for f in glob.glob(B+'source/strings_*.json'):
        d=json.load(open(f))
        for x in d.get('items',[]): m[x['key']]=x.get('zh_hant','')
    for f in glob.glob(B+'batch*/in_*.json'):
        try: d=json.load(open(f))
        except Exception: continue
        if isinstance(d,list):
            for x in d:
                if isinstance(x,dict) and 'key' in x: m[x['key']]=x.get('zh',m.get(x['key'],''))
    return m
def load():
    m=zhmap(); rows=[]
    for f in FILES:
        d=json.load(open(B+f))
        for k,v in d.items():
            zh=m.get(k, k if 'batch1' in f else '')
            rows.append((f.replace('ja/',''),k,zh,v))
    return rows
