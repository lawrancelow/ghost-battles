import json,glob,os,sys
B='/home/claude/ghost-battles/i18n/'
src={}
for f in glob.glob(B+'source/strings_*.json'):
    for v in json.load(open(f))['items']: src[v['key']]=v
ja={}
files=['ja/batch1/names_ghost.json','ja/batch1/names_item.json','ja/batch2/quest.json']+sorted(glob.glob(B+'ja/batch3/story_p?.json'))+sorted(glob.glob(B+'ja/batch4/chatter_p?.json'))+sorted(glob.glob(B+'ja/batch5/data_p?.json'))+sorted(glob.glob(B+'ja/batch6/ui_p?.json'))+['ja/batch7/delta.json']
for f in files:
    p=f if f.startswith('/') else B+f
    for k,v in json.load(open(p)).items():
        if isinstance(v,str): ja[k]=v
maxlen=int(sys.argv[2]) if len(sys.argv)>2 else 30
n=0
for k,v in src.items():
    z=v['zh_hant']
    if sys.argv[1] in z and len(z)<=maxlen and k in ja and ja[k]!=z:
        print(k,'|',z.replace('\n',' '),'=>',ja[k].replace('\n',' ')); n+=1
        if n>=int(sys.argv[3] if len(sys.argv)>3 else 12): break
