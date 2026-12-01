# usage: python3 look.py 詞 [詞...]  -> 列出 batch2/3 已譯例句
import json,glob,sys
src={}
for f in glob.glob('/home/claude/ghost-battles/i18n/batch3/in_*.json')+glob.glob('/home/claude/ghost-battles/i18n/batch2/in*.json'):
    try:
        for x in json.load(open(f)): src[x['key']]=x['zh']
    except Exception as e: pass
tr={}
for f in glob.glob('/home/claude/ghost-battles/i18n/en/batch3/story_p*.json')+['/home/claude/ghost-battles/i18n/en/batch3/story_pb.json','/home/claude/ghost-battles/i18n/en/batch2/quest.json']:
    if 'before' in f: continue
    tr.update(json.load(open(f)))
for f in glob.glob('/home/claude/ghost-battles/i18n/en/batch4/*/chatter_p*.json')+glob.glob('/home/claude/ghost-battles/i18n/en/batch4/chatter_p*.json'):
    tr.update(json.load(open(f)))
for f in glob.glob('/home/claude/ghost-battles/i18n/batch4/in_*.json'):
    for x in json.load(open(f)): src.setdefault(x['key'],x['zh'])
n=int(sys.argv[1]) if sys.argv[1].isdigit() else 6
for w in sys.argv[1:]:
    if w.isdigit(): continue
    c=0
    for k,z in src.items():
        if w in z and k in tr:
            print(f'[{w}] {z[:70]}  =>  {tr[k][:160]}'); c+=1
            if c>=n: break
    print('---')
