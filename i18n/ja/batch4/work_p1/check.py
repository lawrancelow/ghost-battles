import json,re,collections
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_1.json')); tr=json.load(open(B+'ja/batch4/chatter_p1.json'))
prob=[]
print('count in/out',len(d),len(tr), 'keys same order', [e['key'] for e in d]==list(tr.keys()))
ph=re.compile(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n|\n')
for e in d:
    t=tr.get(e['key'])
    if not t or not t.strip(): prob.append(('empty',e['key']));continue
    if ph.findall(e['zh'])!=ph.findall(t): prob.append(('ph',e['key'],e['zh'],t))
    # paren count
    for a,b in [('（','）')]:
        if e['zh'].count(a)!=t.count(a) or e['zh'].count(b)!=t.count(b): prob.append(('paren',e['key'],e['zh'],t))
    if 'dict_key' in e['flags'] or 'internal_cmp' in e['flags']:
        if t!=e['zh']: prob.append(('flagkey',e['key']))
        continue
    # residual chinese-only chars
    bad=re.findall(r'[們說來為嗎啊裡麼對與從讓將]',t)
    if bad: prob.append(('cjk',e['key'],bad,t))
    if re.search(r'[!?()]',t): prob.append(('halfwidth',e['key'],t))
    for w in ['冼小姐','ふふふ','冥街','HP','バフ','デバフ','果報','龐','黄社長','まんじゅう','饅頭','冥ブランド','あの世ニュース','苦力','鬼差','優等生','学生ローン','腰が抜け','紙紮屋']:
        if w in t: prob.append(('banned',w,e['key'],t))
# same-group duplicates
grp=collections.defaultdict(list)
for e in d:
    for r in e['refs']:
        g=re.sub(r'\[\d+\].*$','',r['at'])
        g=re.sub(r'\.(ev|pat)(\[\d+\])?$','',g)
        grp[g].append(e)
for g,es in grp.items():
    seen=collections.defaultdict(set)
    for e in es: seen[tr[e['key']]].add(e['zh'])
    for t,zs in seen.items():
        if len(zs)>1:
            # 粵／普兩個顯示版本（同一槽位 [0]/[1] 或 [1]/[2]）譯文相同屬正常
            paths=set()
            for e in es:
                if tr[e['key']]==t:
                    for r in e['refs']: paths.add(re.sub(r'\[\d+\]$','',r['at']))
            if len(paths)==1: continue
            prob.append(('dup-in-group',g,t,zs))
# global identical translations for different zh
gl=collections.defaultdict(set)
for e in d: gl[tr[e['key']]].add(e['zh'])
dups=[(t,z) for t,z in gl.items() if len(z)>1]
print('global same-ja different-zh:',len(dups))
for t,z in dups: print('  ',t,'<=',z)
print('problems',len(prob))
for p in prob: print(p)
