# 如有人重跑譯者 build（會蓋走統一改動），跑呢個按 changes.json 重放：只改「現值＝舊譯」嘅條目。
import json
from lib import *
log=json.load(open(__file__.rsplit('/',1)[0]+'/changes.json',encoding='utf-8'))
cache={}
for c in log:
    d=cache.setdefault(c['file'],load(c['file']))
    cur=d.get(c['key'])
    if cur==c['old']: d[c['key']]=c['new']; print('REAPPLIED',c['file'],c['key'])
    elif cur==c['new']: pass
    else: print('CHECK MANUALLY',c['file'],c['key'],cur)
for f,d in cache.items(): save(f,d)
