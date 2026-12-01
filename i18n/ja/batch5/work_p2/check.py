import json,re,collections
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch5/in_2.json'))
out=json.load(open(B+'ja/batch5/data_p2.json'))
prob=0
print('count',len(out),'==',len(src), 'order_ok', list(out)==[x['key'] for x in src])
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for x in src:
    t=out.get(x['key'],'')
    if not t.strip(): print('EMPTY',x['key']); prob+=1; continue
    a=ph.findall(x['zh']); b=ph.findall(t)
    if sorted(a)!=sorted(b): print('PH',x['key'],a,b); prob+=1
    # numbers
    na=re.findall(r'\d+',x['zh']); nb=re.findall(r'\d+',t)
    if [n for n in na if n not in nb]: print('NUM',x['key'],na,nb,x['zh'][:40])
    # bracket pairs
    for o,c in ['「」','『』','（）']:
        if t.count(o)!=t.count(c): print('PAIR',o,x['key'],t[:50]); prob+=1
    # simplified/trad residue chars typical of Chinese only
    if re.search(r'[們這個說還沒會為讓從麼對裡們啲嘅咗喺佢冇嚟]',t): print('ZH?',x['key'],t[:60])
    if '本作' in t: print('本作',x['key'])
# duplicate lines across different zh
inv=collections.defaultdict(set)
for x in src: inv[out[x['key']]].add(x['zh'])
for t,z in inv.items():
    if len(z)>1: print('SAME-JA diff-zh:',t[:40],'|',' / '.join(list(z))[:120])
print('problems',prob)
