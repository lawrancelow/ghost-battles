import json,os,glob
R='/home/claude/ghost-battles/i18n'
J=R+'/ja'
FILES={
 'b4p1':J+'/batch4/chatter_p1.json','b4p2':J+'/batch4/chatter_p2.json','b4p3':J+'/batch4/chatter_p3.json',
 'b4p4':J+'/batch4/chatter_p4.json','b4p5':J+'/batch4/chatter_p5.json','b4p6':J+'/batch4/chatter_p6.json',
 'b3p1':J+'/batch3/story_p1.json','b3p2':J+'/batch3/story_p2.json','b3p3':J+'/batch3/story_p3.json',
 'b3p4':J+'/batch3/story_p4.json','b3pb':J+'/batch3/story_pb.json',
 'b2q':J+'/batch2/quest.json','b2f':J+'/batch2/quest_f.json',
 'b1i':J+'/batch1/names_item.json','b1g':J+'/batch1/names_ghost.json',
}
def load(n): return json.load(open(FILES[n],encoding='utf-8'))
def save(n,d):
    json.dump(d,open(FILES[n],'w',encoding='utf-8'),ensure_ascii=False,indent=1)
_src=None
def src():
    global _src
    if _src: return _src
    m={}
    for f in glob.glob(R+'/batch4/in_[0-9].json')+[R+'/batch3/in_all.json',R+'/batch3/in_b.json',R+'/batch2/in_quest.json']:
        try: d=json.load(open(f))
        except Exception: continue
        if isinstance(d,dict): d=d.get('items',[])
        for e in d:
            if isinstance(e,dict) and 'key' in e:
                m.setdefault(e['key'],e)
    for f in glob.glob(R+'/source/strings_*.json'):
        d=json.load(open(f))
        for e in d.get('items',[]):
            if e['key'] not in m:
                e=dict(e); e['zh']=e.get('zh_hant',''); m[e['key']]=e
    _src=m; return m
def zh(k):
    e=src().get(k); return (e.get('zh') or e.get('zh_hant','')) if e else None
