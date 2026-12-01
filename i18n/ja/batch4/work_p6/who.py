import json,glob,sys
pat=sys.argv[1]; n=int(sys.argv[2]) if len(sys.argv)>2 else 15
ja={}
for f in ['ja/batch2/quest.json']+sorted(glob.glob('ja/batch3/story_p*.json')):
    if 'before' in f: continue
    ja.update(json.load(open(f)))
for f in glob.glob('ja/batch4/*/chatter_p*.json'): pass
items=[]
for f in glob.glob('batch3/in_*.json'):
    if 'all' in f: continue
    items+=json.load(open(f))
items+=json.load(open('source/strings_quest.json'))['items']
c=0
for r in items:
    if any(pat in x['at'] for x in r['refs']) and r['key'] in ja:
        print(r.get('zh',r.get('zh_hant'))[:60],'=>',ja[r['key']][:90]); c+=1
        if c>=n: break
