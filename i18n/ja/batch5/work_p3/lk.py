# build zh->ja lookup from existing ja translations; usage: python3 lk.py term [term...]
import json,glob,sys,os
B='/home/claude/ghost-battles/i18n/'
cache=B+'ja/batch5/work_p3/zh2ja.json'
if not os.path.exists(cache):
    k2zh={}
    for f in glob.glob(B+'source/strings_*.json'):
        d=json.load(open(f))
        if isinstance(d,dict) and 'items' in d:
            for it in d['items']:
                k2zh[it['key']]=it['zh_hant']
                if it.get('yue'): k2zh.setdefault(it['key']+'#y',it['yue'])
    # also batch3/4 inputs
    for f in glob.glob(B+'batch[34]/in_*.json'):
        for it in json.load(open(f)): k2zh.setdefault(it['key'],it['zh'])
    pairs=[]
    for f in sorted(glob.glob(B+'ja/batch[1-4]/*.json')):
        if 'before' in f: continue
        d=json.load(open(f))
        for k,v in d.items():
            base=k.split('@')[0]
            zh=k2zh.get(base, k if 'batch1' in f else None)
            if zh: pairs.append([zh,v,os.path.basename(f)])
    json.dump(pairs,open(cache,'w'),ensure_ascii=False)
pairs=json.load(open(cache))
for t in sys.argv[1:]:
    n=0
    for zh,v,f in pairs:
        if t in zh:
            print(f'[{f}] {zh} => {v}'[:300]); n+=1
            if n>=int(os.environ.get('N','8')): break
    print('---')
