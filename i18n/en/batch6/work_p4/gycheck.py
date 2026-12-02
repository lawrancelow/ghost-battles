# 亂葬崗碑文「一字不差」校驗：中文同英文嘅包含關係要一致（所有碎片 × 所有碑文）
import json,re,sys
R='/home/claude/ghost-battles/i18n/'
src=open('/home/claude/wt/int/godot/native/graveyard.gd',encoding='utf-8').read()
d=json.load(open(R+'batch6/in_4.json')); o=json.load(open(R+'en/batch6/ui_p4.json'))
z2e={e['zh']:o.get(e['key']) for e in d}
# 外部（其他 part）碎片假定譯法
EXT={'下一位':'Next, Please','好評':'Reviews'}  # 審稿 12-02：改用實際共用 key 譯法（batch1 names_item 下一位＝Next, Please；batch6 p6 main.gd:481 好評＝Reviews）
jobs=re.findall(r'"([^"]+)": \{"ep": \[\["([^"]+)", \[([^\]]*)\]\], \["([^"]+)", \[([^\]]*)\]\]\]',src)
eps=[];frags=[]
for j,e1,k1,e2,k2 in jobs:
    for e,k in ((e1,k1),(e2,k2)):
        eps.append((j,e)); 
        for q in re.findall(r'"([^"]+)"',k): frags.append((j,q))
def en(z): return z2e.get(z) or EXT.get(z)
bad=0
for j,e in eps:
    E=en(e)
    if not E: print('NO EN ep',e); bad+=1; continue
    for jq,q in frags:
        Q=en(q)
        if not Q: print('NO EN frag',q); bad+=1; continue
        zin = q in e; ein = Q in E; ein_ci = Q.lower() in E.lower()
        if zin != ein or zin != ein_ci:
            print(f'MISMATCH [{j}] "{e}"/"{E}"  frag[{jq}] "{q}"/"{Q}"  zh={zin} en={ein} ci={ein_ci}'); bad+=1
print('epitaphs',len(eps),'frags',len(frags),'pairs',len(eps)*len(frags),'bad',bad)
# 碑文唯一（英文）
print('unique EN eps', len(set(en(e) for _,e in eps))==len(eps))
