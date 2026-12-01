import json,glob,sys,re
B='/home/claude/ghost-battles/i18n/zh_hans/'
fs=glob.glob(B+'batch1/*.json')+[B+'batch2/quest.json']+sorted(glob.glob(B+'batch3/story_p?.json'))+[B+'batch3/story_pb.json']+glob.glob(B+'batch4/chatter_p[12].json')
vals=[]
for f in fs:
    if 'before' in f: continue
    try: d=json.load(open(f))
    except: continue
    if isinstance(d,dict):
        for k,v in d.items(): vals.append((f.split('/')[-1],k,v if isinstance(v,str) else json.dumps(v,ensure_ascii=False)))
for t in sys.argv[1:]:
    hits=[(f,k,v) for f,k,v in vals if t in v or t in k]
    print('==',t,len(hits))
    for f,k,v in hits[:5]: print('  ',f,k[:30],'|',v[:90])
