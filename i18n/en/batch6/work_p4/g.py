# 查詞：python3 g.py 詞1 詞2 ... 列出全庫含該中文嘅已譯句（zh -> en）
import sys,json
sys.path.insert(0,'/home/claude/ghost-battles/i18n/en/batch5/_consol')
from corpus import load
zh,tr,files=load()
pairs=[]
for n,d in tr.items():
    for k,v in d.items():
        z = k if n.startswith('b1') else zh.get(k,'')
        pairs.append((n,z,v))
lim=int(__import__('os').environ.get('LIM','8'))
for w in sys.argv[1:]:
    hits=[p for p in pairs if w in p[1]]
    hits.sort(key=lambda p:len(p[1]))
    print(f'=== {w} ({len(hits)})')
    for n,z,v in hits[:lim]: print(f'  [{n}] {z[:80]} => {str(v)[:160]}')
