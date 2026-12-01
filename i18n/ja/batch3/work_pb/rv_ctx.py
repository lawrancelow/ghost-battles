import json,re,glob
R='/home/claude/ghost-battles/i18n/'
B='/home/claude/wt/int/godot/'
d=json.load(open(R+'batch3/in_b.json'))
newkeys={x['key'] for x in d}
idx={x['key']:i for i,x in enumerate(d)}
# text->key
byt={}; zhof={}
for f in glob.glob(R+'source/strings_*.json'):
    j=json.load(open(f))
    for it in j.get('items',[]):
        zhof[it['key']]=it['zh_hant']
        for t in (it['zh_hant'],it.get('yue') or ''):
            if t: byt.setdefault(t,it['key'])
for x in d:
    for t in (x['zh'],x['yue']):
        if t: byt.setdefault(t,x['key'])
TR=json.load(open(R+'ja/batch3/story_pb.json'))
JA={}
for f in glob.glob(R+'ja/batch3/story_p[1-4].json')+[R+'ja/batch2/quest.json',R+'ja/batch2/quest_f.json']:
    JA.update(json.load(open(f)))
NM={}
for f in [R+'ja/batch1/names_ghost.json',R+'ja/batch1/names_item.json']: NM.update(json.load(open(f)))
def ja_of(t):
    k=byt.get(t)
    if k in newkeys: return k,'#%d '%idx[k]+TR[k]
    if k and k in JA: return k,JA[k]
    if t in NM: return None,'[名]'+NM[t]
    return k,'?'
S=json.load(open(B+'data/story_v2.json'))['scenes']
out=[];done=set()
def scene(name):
    sc=S[name]; out.append(f"\n=== {name} style={sc.get('style')} title={sc.get('title','')} ghost={sc.get('ghost','')}")
    if 'gag' in sc:
        k,j=ja_of(sc['gag']); out.append(f"  gag: {sc['gag']} || {j}")
    for li,l in enumerate(sc.get('lines',[])):
        k,j=ja_of(l[1])
        zh=zhof.get(k,'') if k else ''
        if k in newkeys: zh=d[idx[k]]['zh']
        out.append(f"  L{li} [{l[0]}] {l[1]}\n      zh={zh} || {j}")
for x in d:
    for r in x['refs']:
        m=re.match(r'data/story_v2.json:\.scenes\.(\w+)',r['at'])
        if m and m.group(1) not in done:
            n=m.group(1); done.add(n)
            base=n[:-2] if n.endswith('_f') else n
            if n.endswith('_f') and base in S and base not in done:
                done.add(base); scene(base)
            scene(n)
            if not n.endswith('_f') and n+'_f' in S and n+'_f' not in done:
                done.add(n+'_f'); scene(n+'_f')
out.append('\n\n#### NON-SCENE')
for i,x in enumerate(d):
    if not any('story_v2.json:.scenes' in r['at'] for r in x['refs']):
        out.append(f"#{i} {x['key']} [{x['speaker']}] {x['flags']} zh={x['zh']} || JA={TR[x['key']]} | yue={x['yue']} | refs={[r['at'] for r in x['refs']]}")
open(R+'ja/batch3/work_pb/rv_ctx.txt','w').write('\n'.join(out))
print(len(out))
