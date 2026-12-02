import json,glob
R='/home/claude/ghost-battles/i18n/'
def load():
    zh={}; meta={}
    for f in sorted(glob.glob(R+'batch6/in_[1-6].json')):
        for e in json.load(open(f)): zh[e['key']]=e['zh']; meta[e['key']]=e
    for f in glob.glob(R+'batch3/in_*.json')+glob.glob(R+'batch4/in_*.json')+glob.glob(R+'batch5/in_*.json'):
        if 'in_all' in f: continue
        for e in json.load(open(f)): zh.setdefault(e['key'],e['zh'])
    for f in ['strings_quest.json','strings_story.json','strings_chatter.json','strings_data.json','strings_fem.json']:
        try: d=json.load(open(R+'source/'+f))
        except Exception: continue
        it=d['items'] if isinstance(d,dict) and 'items' in d else d
        if isinstance(it,dict): it=[dict(v,key=k) for k,v in it.items() if isinstance(v,dict)]
        for v in it:
            if isinstance(v,dict) and 'zh_hant' in v: zh.setdefault(v['key'],v['zh_hant'])
    files={}
    for i in range(1,7): files[f'b6p{i}']=R+f'en/batch6/ui_p{i}.json'
    for i in range(1,5): files[f'b5p{i}']=R+f'en/batch5/data_p{i}.json'
    for p in ['p1','p2','p3','p4','pb']: files['b3'+p]=R+f'en/batch3/story_{p}.json'
    for i in range(1,7): files[f'b4p{i}']=R+f'en/batch4/chatter_p{i}.json'
    files['b2']=R+'en/batch2/quest.json'
    files['b1item']=R+'en/batch1/names_item.json'
    files['b1ghost']=R+'en/batch1/names_ghost.json'
    tr={n:json.load(open(f)) for n,f in files.items()}
    return zh,tr,files,meta
