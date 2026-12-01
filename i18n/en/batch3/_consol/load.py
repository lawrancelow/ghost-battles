import json,re,sys
B='/home/claude/ghost-battles/i18n'
rows=[]
for i in range(1,5):
    src=json.load(open(f'{B}/batch3/in_{i}.json'))
    tr=json.load(open(f'{B}/en/batch3/story_p{i}.json'))
    for n,s in enumerate(src):
        rows.append(dict(part=i,idx=n,key=s['key'],zh=s['zh'],yue=s.get('yue',''),sp=s.get('speaker',''),flags=s.get('flags',[]),en=tr[s['key']]))
def grep(pat,field='en',flags=re.I):
    r=re.compile(pat,flags)
    return [x for x in rows if r.search(x[field])]
def show(xs,lim=200):
    for x in xs[:lim]: print(f"p{x['part']}#{x['idx']} {x['key']} [{x['sp']}] {x['zh'][:80]!r}\n    -> {x['en'][:220]!r}")
