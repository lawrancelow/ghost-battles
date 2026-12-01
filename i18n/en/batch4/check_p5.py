import json,re,collections,sys
base='/home/claude/ghost-battles/i18n/'
inp=json.load(open(base+'batch4/in_5.json'))
out=json.load(open(base+'en/batch4/chatter_p5.json'))
err=0
print('in',len(inp),'out',len(out))
if len(inp)!=len(out): err+=1; print('COUNT MISMATCH')
ph=re.compile(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n')
for r in inp:
    k=r['key']; t=out.get(k)
    if not t or not t.strip(): err+=1; print('EMPTY',k); continue
    a=ph.findall(r['zh']); b=ph.findall(t)
    if sorted(a)!=sorted(b): err+=1; print('PH',k,a,b)
    if re.search(r'[　-鿿＀-￯]',t): err+=1; print('CJK',k,t)
    bad=[c for c in t if ord(c)>127 and c not in '—·~']
    if bad: err+=1; print('NONASCII',k,bad,t)
    if '\n' in r['zh'] and '\n' not in t: err+=1
# same line said by different ghosts (same text, different group)
by=collections.defaultdict(set)
for r in inp:
    g=re.search(r'named\.(\w+)',r['refs'][0]['at']).group(1)
    by[out[r['key']]].add(g)
dups={t:g for t,g in by.items() if len(g)>1}
print('cross-ghost identical lines:',len(dups))
for t,g in dups.items(): print('  ',g,t)
print('errors',err)
