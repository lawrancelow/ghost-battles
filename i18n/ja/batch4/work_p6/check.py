import json,re,collections
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_6.json')); o=json.load(open(B+'ja/batch4/chatter_p6.json'))
probs=[]
print('條數 in/out',len(d),len(o), '一致' if len(d)==len(o) and all(r['key'] in o for r in d) else '不一致')
ph=re.compile(r'%[sd]|\{[a-zA-Z_]+\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for r in d:
    t=o.get(r['key'],'')
    if not t.strip(): probs.append(('空',r['key']))
    a=ph.findall(r['zh']); b=ph.findall(t)
    if [x for x in a if x.startswith('%')]!=[x for x in b if x.startswith('%')] or sorted(a)!=sorted(b): probs.append(('佔位符',r['key'],a,b))
    pa=r['zh'].count('（'); pb=t.count('（')
    if pa!=pb: probs.append(('（）數',r['key'],r['zh'],t))
    if set(r['flags'])&{'dict_key','internal_cmp'} and t!=r['zh']: probs.append(('內部鍵被改',r['key']))
    if re.search(r'[們這說還麼裡]',t): probs.append(('繁中殘留',r['key'],t))
ban=['ふふふ','HP','優等生','鬼差','学生ローン','バフ','デバフ','果報','冥ブランド','社長室','おどかしゲージ','腰が抜け','瀕死','後衛','紙紮屋','数字くじ','三更ママ','冥街夜市']
for k,t in o.items():
    for w in ban:
        if w in t: probs.append(('勿用詞',w,k,t))
# 同一組（同一父路徑）不同講者同句
grp=collections.defaultdict(list)
for r in d:
    at=r['refs'][0]['at']; parent=re.sub(r'\[\d+\](\[\d+\])*$','',at.split(':',1)[1])
    m=re.match(r'(.*?\.(?:pair|PRES_\w+|promote|taunt|crisis\w*|issue|redeem|renew)\[\d+\])',at.split(':',1)[1])
    grp[(at.split(':')[0], m.group(1) if m else parent)].append(r)
dup=0
for g,rs in grp.items():
    seen={}
    for r in rs:
        base=re.sub(r'\[\d+\]$','',r['refs'][0]['at'])  # 去掉 yue/zh 變體下標
        t=o[r['key']]
        if t in seen and seen[t]!=base and r['zh'] not in ('嗯。','……對。'):
            dup+=1; probs.append(('同組同句',g[1],t))
        seen.setdefault(t,base)
print('同組重複',dup)
for p in probs: print(p)
print('問題總數',len(probs))
