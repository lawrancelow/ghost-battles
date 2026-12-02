# 简中乱葬岗包含关系校验（仿 en/batch6/work_p4/gycheck.py）：职业名、碑文、关键词
import json,re,glob
R='/home/claude/ghost-battles/i18n/'
src=open('/home/claude/wt/int/godot/native/graveyard.gd',encoding='utf-8').read()
jobs=re.findall(r'"([^"]+)": \{"ep": \[\["([^"]+)", \[([^\]]*)\]\], \["([^"]+)", \[([^\]]*)\]\]\]',src)
z2k={}
for f in ['batch6/in_4.json','batch6/in_zh_hans_delta.json']:
    for e in json.load(open(R+f)): z2k.setdefault(e['zh'],e['key'])
for e in json.load(open(R+'source/strings_ui.json'))['items']:
    z2k.setdefault(e['zh_hant'],e['key'])
    if e.get('yue'): z2k.setdefault(e['yue'],e['key'])
tr={}
for f in ['zh_hans/batch1/ui.json','zh_hans/batch1/names_item.json','zh_hans/batch6/ui_delta.json']+sorted(glob.glob(R+'zh_hans/batch[2-5]/*_p?.json'))+[R+'zh_hans/batch7/'+x for x in __import__('os').listdir(R+'zh_hans/batch7') if x.endswith('.json') and 'before' not in x]:
    tr.update(json.load(open(f if f.startswith('/') else R+f)))
b8=json.load(open(R+'zh_hans/batch8/dictkey.json'))
b8z={e['zh_hant']:b8[e['key']] for e in json.load(open(R+'batch8/in_dictkey_zh_hans.json'))}
def T(z):
    if z in b8z: return b8z[z]
    if z in tr: return tr[z]
    k=z2k.get(z); return tr.get(k) if k else None
items=[]
for j,e1,k1,e2,k2 in jobs:
    items.append(('job',j))
    for e,k in ((e1,k1),(e2,k2)):
        items.append(('ep',e))
        for q in re.findall(r'"([^"]+)"',k): items.append(('frag',q))
bad=0;miss=set()
for _,a in items:
    if T(a) is None: miss.add(a)
for ta,a in items:
    for tb,b in items:
        if a==b or a in miss or b in miss: continue
        if (a in b)!=(T(a) in T(b)): print('MISMATCH',ta,a,T(a),'|',tb,b,T(b)); bad+=1
print('missing',sorted(miss))
jn=[j[0] for j in jobs]; print('jobs',[(j,T(j)) for j in jn])
print('items',len(items),'bad',bad)
