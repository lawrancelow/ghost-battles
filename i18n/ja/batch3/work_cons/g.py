import json,re,sys
B='/home/claude/ghost-battles/i18n/'
rows=[]
for p in range(1,5):
    d=json.load(open(B+f'batch3/in_{p}.json'))
    o=json.load(open(B+f'ja/batch3/story_p{p}.json'))
    for i,x in enumerate(d):
        rows.append((p,i,x,o[x['key']]))
def show(r,full=False):
    p,i,x,t=r
    print(f"p{p}#{i} {x['key']} [{x['speaker']}] {','.join(x['flags'])}\n   zh: {x['zh'][:200]}\n   ja: {t[:300]}")
if __name__=='__main__':
    mode=sys.argv[1]; pat=sys.argv[2]
    for r in rows:
        s = r[3] if mode=='ja' else r[2]['zh']+'\n'+r[2].get('yue','')
        if re.search(pat,s): show(r)
