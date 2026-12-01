"""第四批跨 part 統一（日文）補丁重放：如果日後有人重跑譯者 build 腳本蓋走咗統一改動，跑呢個就會按 changes.json 補返。
只改「現值＝舊譯」嘅條目；現值已＝新譯就跳過；兩樣都唔係就列出（要人手睇）。用法：python3 reapply.py [--dry]"""
import lib,json,sys
dry='--dry' in sys.argv
log=json.load(open(__file__.rsplit('/',1)[0]+'/changes.json'))
data={};n=0;odd=[]
for e in log:
    d=data.setdefault(e['file'],lib.load(e['file'])); cur=d.get(e['key'])
    if cur==e['new']: continue
    if cur==e['old']: d[e['key']]=e['new']; n+=1
    else: odd.append((e['file'],e['key'],cur))
if not dry:
    for f,d in data.items(): lib.save(f,d)
print('reapplied',n,'odd',len(odd))
for o in odd: print('ODD',o)
