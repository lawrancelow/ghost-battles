import json,re,collections
I='/home/claude/ghost-battles/i18n/'
inp=json.load(open(I+'batch4/in_2.json'))
out=json.load(open(I+'ja/batch4/chatter_p2.json'))
print('count',len(inp),len(out),'keys match',[r['key'] for r in inp]==list(out))
emp=[k for k,v in out.items() if not v.strip()]; print('empty',len(emp))
ph=re.compile(r'\{[A-Za-z_]+\}|%[sd]|\\n|\[/?\w+\]')
bad=0
for r in inp:
    z=r['zh']; j=out[r['key']]
    if ph.findall(z)!=ph.findall(j): bad+=1; print('PH',r['key'],z,'|',j)
    if z.count('（')!=j.count('（'): print('PAREN',r['key'],z,'|',j)
print('placeholder mismatch',bad)
zhonly=re.compile(r'[們這說個嗎呢嘅喺咗佢冇啲唔係嚟睇揀攞嘢裡麼為們邊點會過來對著還]')
for k,v in out.items():
    m=zhonly.findall(v)
    if m: print('CJK?',k,m,v)
ban=['ふふふ','果報','鬼差','HP','バフ','デバフ','瀕死','優等生','冥街夜市','社長室','おどかしゲージ','三更ママ','冥ブランド','学生ローン','紙紮屋','腰が抜け','である','なのだ']
for k,v in out.items():
    for b in ban:
        if b in v: print('BAN',b,k,v)
# 阿福 lines gender check
spk={r['key']:r['speaker'] for r in inp}
g=re.compile(r'俺|お前|おまえ|私|わたし|僕|ぼく|だろ|ぜ|わよ|のよ|かしら|だぞ')
for k,v in out.items():
    if spk[k]=='阿福' and g.search(v): print('AFU',k,v)
# duplicates within same scene group
grp=collections.defaultdict(list)
for r in inp:
    for ref in r['refs']:
        a=ref['at']; m=re.match(r'(.*?\.(?:s[12](?:\.[abx])?|end\.\w+|lines|BOND_RECRUIT\.\w+))',a)
        g2=re.sub(r'\[\d+\](\[\d+\])?$','',a)
        grp[g2].append(r['key'])
for g2,ks in grp.items():
    c=collections.Counter(out[k] for k in set(ks))
    for t,n in c.items():
        if n>1: print('SAMEGRP',g2,n,t)
