import json,re,sys
inp=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
out=json.load(open('/home/claude/ghost-battles/i18n/en/batch6/ui_p6.json'))
err=[];warn=[]
if len(inp)!=len(out): err.append(f'count {len(inp)} vs {len(out)}')
PH=re.compile(r'%(?:\.\d)?[sdf%]|\{[^}]*\}|\[/?[a-z_]+(?:=[^\]]*)?\]|<\/?b>|\\n|\n')
CJK=re.compile(r'[㐀-鿿豈-﫿\U00020000-\U0002ffff　-〿＀-￯]')
ALLOWED=set('—·~【】×')
for i,x in enumerate(inp):
    k=x['key'];z=x['zh'];t=out.get(k)
    if t is None: err.append(f'#{i} missing');continue
    if not t.strip() and z.strip(): err.append(f'#{i} empty')
    internal='internal_cmp' in x['flags'] or z.startswith('{主角')
    pz=PH.findall(z);pt=PH.findall(t)
    if pz!=pt and not internal: err.append(f'#{i} placeholder {pz} vs {pt}: {t!r}')
    if not internal and CJK.search(t.replace('【','').replace('】','')): err.append(f'#{i} CJK residue: {t!r}')
    if not internal:
        srcnon=set(c for c in z if ord(c)>127)
        bad=[c for c in t if ord(c)>127 and c not in ALLOWED and c not in srcnon]
        if bad: err.append(f'#{i} non-ASCII {bad}: {t!r}')
    if 'concat_fragment' in x['flags']:
        if z[:1]==' ' and t[:1]!=' ': warn.append(f'#{i} leading space lost: {z!r} -> {t!r}')
        if z[-1:]==' ' and t[-1:]!=' ': warn.append(f'#{i} trailing space lost: {z!r} -> {t!r}')
    if len(t)>max(40,len(z)*4): warn.append(f'#{i} long ({len(z)}->{len(t)})')
print('inputs',len(inp),'outputs',len(out))
print('errors',len(err));[print(' ',e) for e in err]
print('warnings',len(warn));[print(' ',w) for w in warn]
