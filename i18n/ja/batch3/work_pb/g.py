import json,glob,sys
R='/home/claude/ghost-battles/i18n/'
JA={}
for f in glob.glob(R+'ja/batch3/story_p[1-4].json')+[R+'ja/batch2/quest.json',R+'ja/batch2/quest_f.json']: JA.update(json.load(open(f)))
ZH={}
for f in glob.glob(R+'source/strings_*.json'):
    for it in json.load(open(f)).get('items',[]): ZH[it['key']]=it['zh_hant']
q=sys.argv[1]; n=int(sys.argv[2]) if len(sys.argv)>2 else 8
c=0
for k,v in JA.items():
    z=ZH.get(k,'')
    if q in v or q in z:
        print(z[:70],'||',v[:90]); c+=1
        if c>=n: break
