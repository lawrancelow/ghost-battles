import json,glob,os,re
B='/home/claude/ghost-battles/i18n/'
src={}
for f in glob.glob(B+'source/strings_*.json'):
    d=json.load(open(f))
    for k,v in d.items():
        if isinstance(v,dict) and 'zh_hant' in v: src[k]=v
ja={}
files=['ja/batch1/names_ghost.json','ja/batch1/names_item.json','ja/batch2/quest.json']+sorted(glob.glob(B+'ja/batch3/story_p?.json'))+sorted(glob.glob(B+'ja/batch4/chatter_p?.json'))+sorted(glob.glob(B+'ja/batch5/data_p?.json'))+sorted(glob.glob(B+'ja/batch6/ui_p?.json'))+['ja/batch7/delta.json']
for f in files:
    p=f if f.startswith('/') else B+f
    d=json.load(open(p))
    for k,v in d.items():
        if isinstance(v,str): ja[k]=(v,os.path.basename(p))
inp=json.load(open(B+'batch8/in_dictkey_ja.json'))
json.dump({'n_src':len(src),'n_ja':len(ja)},open('/dev/stdout','w'));print()
for i,x in enumerate(inp):
    z=x['zh_hant']
    exact=set()
    for k,v in src.items():
        if v['zh_hant']==z and k in ja and k!=x['key']: exact.add(ja[k][0])
    own=ja.get(x['key'])
    print(i,z,'| own:',own,'| same-zh:',list(exact)[:5])
