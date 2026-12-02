import json,re,sys
IN='/home/claude/ghost-battles/i18n/batch6/in_2.json'
OUT='/home/claude/ghost-battles/i18n/en/batch6/ui_p2.json'
d=json.load(open(IN)); o=json.load(open(OUT))
err=[];warn=[]
if len(d)!=len(o): err.append(f'count {len(d)} != {len(o)}')
PH=re.compile(r'%(?:\.\d+)?[sdf%]|\{[A-Za-z_]\w*\}')
TAG=re.compile(r'\[/?[a-z_]+(?:=[^\]]*)?\]|</?b>')
CJK=re.compile(r'[㐀-鿿　-〿＀-￯]')
for i,x in enumerate(d):
    k=x['key']; zh=x['zh']; t=o.get(k)
    if t is None: err.append(f'#{i} {k} missing'); continue
    if not t.strip(): err.append(f'#{i} {k} empty'); continue
    if 'dict_key' in x['flags'] or 'internal_cmp' in x['flags']:
        if t!=zh: err.append(f'#{i} dict_key changed')
        continue
    pz=PH.findall(zh); pt=PH.findall(t)
    if [p for p in pz if not p.startswith('{')]!=[p for p in pt if not p.startswith('{')]: err.append(f'#{i} placeholder {pz} vs {pt}: {t}')
    if sorted(p for p in pz if p.startswith('{'))!=sorted(p for p in pt if p.startswith('{')): err.append(f'#{i} named ph')
    if TAG.findall(zh)!=TAG.findall(t): err.append(f'#{i} tags {TAG.findall(zh)} vs {TAG.findall(t)}')
    if zh.count('\n')!=t.count('\n'): err.append(f'#{i} newline count')
    if CJK.search(t): err.append(f'#{i} CJK residue: {t}')
    for ch in set(t):
        if ord(ch)>127 and ch not in '—·' and ch not in zh: err.append(f'#{i} non-ASCII {ch!r}: {t}')
    if len(t)>max(60,len(zh)*6): warn.append(f'#{i} long ({len(zh)}->{len(t)})')
print('items',len(d),'out',len(o))
print('errors',len(err)); [print(' ',e) for e in err]
print('warnings',len(warn)); [print(' ',w) for w in warn[:30]]
