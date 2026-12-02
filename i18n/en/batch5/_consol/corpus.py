import json,glob,re
R='/home/claude/ghost-battles/i18n/'
def load():
    zh={}  # key->zh
    for f in glob.glob(R+'batch3/in_*.json')+glob.glob(R+'batch4/in_*.json')+glob.glob(R+'batch5/in_*.json'):
        if 'in_all' in f: continue
        for e in json.load(open(f)): zh[e['key']]=e['zh']
    for f in ['strings_quest.json','strings_story.json','strings_chatter.json','strings_data.json']:
        d=json.load(open(R+'source/'+f))
        for k,v in d.items():
            if isinstance(v,dict) and 'zh_hant' in v: zh.setdefault(k,v['zh_hant'])
    files={}
    for i in range(1,5): files[f'b5p{i}']=R+f'en/batch5/data_p{i}.json'
    for p in ['p1','p2','p3','p4','pb']: files['b3'+p]=R+f'en/batch3/story_{p}.json'
    for i in range(1,7): files[f'b4p{i}']=R+f'en/batch4/chatter_p{i}.json'
    files['b2']=R+'en/batch2/quest.json'
    files['b1item']=R+'en/batch1/names_item.json'
    files['b1ghost']=R+'en/batch1/names_ghost.json'
    tr={n:json.load(open(f)) for n,f in files.items()}
    return zh,tr,files
