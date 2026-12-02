import json, opencc, re, difflib
W='/home/claude/ghost-battles/i18n/'
cc = opencc.OpenCC('t2s')
d = json.load(open(W+'batch6/in_zh_hans_delta.json'))
u = json.load(open(W+'zh_hans/batch1/ui.json'))
ukeys=list(u.keys())
def mech(s):
    s=cc.convert(s)
    # quotes: 「」→“” 『』→‘’
    s=s.replace('「','“').replace('」','”').replace('『','‘').replace('』','’')
    s=s.replace('・','·')
    s=re.sub(r'著(?!名|作|称|者|述)', '着', s)
    s=s.replace('伺服器','服务器')
    s=re.sub(r'帐(?!篷|幕|子)', '账', s)
    return s
out = {x['key']: mech(x['zh']) for x in d}
json.dump(out, open(W+'zh_hans/batch6/work/base_mech.json','w'), ensure_ascii=False, indent=1)
with open(W+'zh_hans/batch6/work/review.txt','w') as f:
    for i,x in enumerate(d):
        z=x['zh']
        best=difflib.get_close_matches(z, ukeys, n=1, cutoff=0.55) if len(z)>3 else []
        f.write(f"#{i} {x['key'][3:]} {','.join(x['flags'])}\n Z: {z!r}\n S: {out[x['key']]!r}\n")
        if x['yue'] and x['yue']!=z: f.write(f" Y: {x['yue']}\n")
        if best: f.write(f" U: {best[0]!r} => {u[best[0]]!r}\n")
        for r in x['refs'][:2]:
            f.write(f"  @{r['at']} | {r['ctx'][:150]}\n")
