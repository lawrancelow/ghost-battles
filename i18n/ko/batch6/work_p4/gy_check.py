# 亂葬崗推理公平性：碑文關鍵字喺韓文仍然「是子串⇔中文是子串」
import json,re
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch6/in_4.json')); out=json.load(open(B+'ko/batch6/ui_p4.json'))
z2k={x['zh']:out[x['key']] for x in src}
z2k.setdefault('好評','별점')   # 好評 喺 part 6（ui.97892f24c7），glossary 定 별점
z2k.setdefault('下一位','다음 분')   # batch1 names_item 已譯
g=open('/home/claude/wt/int/godot/native/graveyard.gd',encoding='utf-8').read()
jobs={}
for m in re.finditer(r'^\t"([^"]+)": \{"ep": (\[\[.*?\]\]), "last"',g,re.M):
    jobs[m.group(1)]=json.loads(m.group(2))
print('jobs',len(jobs))
err=0; eps=[]
for j,E in jobs.items():
    for e,keys in E:
        ek=z2k[e]; eps.append(ek)
        for q in keys:
            assert q in e
            if z2k[q] not in ek: print('KEY NOT IN EP',j,q,z2k[q],'|',ek); err+=1
for j,E in jobs.items():
    for e,_ in E:
        for j2,E2 in jobs.items():
            if j2==j: continue
            for _,keys in E2:
                for q in keys:
                    a=q in e; b=z2k[q] in z2k[e]
                    if a!=b: print('MISMATCH',j,e,'<-',j2,q,z2k[q],a,b); err+=1
if len(set(eps))!=len(eps): print('dup ep'); err+=1
# 所有關鍵字兩兩唔可以互為子串而中文唔係（quote clue 唔受影響，但防萬一）
print('graveyard check errors:',err)
