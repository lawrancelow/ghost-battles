import json,re
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch6/in_5.json'))
out=json.load(open(B+'en/batch6/ui_p5.json'))
err=0;warn=0
print('in',len(inp),'out',len(out))
if len(inp)!=len(out) or set(e['key'] for e in inp)!=set(out): err+=1; print('COUNT/KEY MISMATCH')
ph=re.compile(r'%%|%0?\d*[sd]|\{[^}]*\}|\\n|\n')
tag=re.compile(r'<[^>]+>')
def norm_tag(t): return re.sub(r'title="[^"]*"','title=""',t)
ws=' 　'
for i,r in enumerate(inp):
    k=r['key']; t=out.get(k); z=r['zh']
    if not t or not t.strip(): err+=1; print('EMPTY',i,k); continue
    a=ph.findall(z); b=ph.findall(t)
    pa=[x for x in a if x.startswith('%')]; pb=[x for x in b if x.startswith('%')]
    if pa!=pb: err+=1; print('PH%',i,pa,pb)
    if sorted(x for x in a if x.startswith('{'))!=sorted(x for x in b if x.startswith('{')): err+=1; print('PH{}',i,a,b)
    if a.count('\n')!=b.count('\n') or a.count('\\n')!=b.count('\\n'): err+=1; print('NL',i)
    if [norm_tag(x) for x in tag.findall(z)]!=[norm_tag(x) for x in tag.findall(t)]: err+=1; print('TAG',i,tag.findall(z),tag.findall(t))
    if re.search(r'[　-鿿＀-￯]',t.replace('【','').replace('】','')): err+=1; print('CJK',i,t)
    bad=[c for c in t if ord(c)>127 and c not in '—·~【】']
    if bad: err+=1; print('NONASCII',i,bad,t)
    if 'concat_fragment' in r['flags']:
        if (z[:1] in ws) != (t[:1]==' '): warn+=1; print('W lead-space',i,repr(z[:6]),repr(t[:12]))
        if (z[-1:] in ws) != (t[-1:]==' '): warn+=1; print('W trail-space',i,repr(z[-6:]),repr(t[-12:]))
    if '  ' in t and not re.search(r'<|%|Best|^ {2}',t): pass
for bw in ['queue','rubbish','colour','Young man','Hell Bank','blessed','Gates of Hell','knocked up','Bro ','takeaway']:
    for k,v in out.items():
        if bw in v and not (bw=='Bro ' ): err+=1; print('BANNED',bw,k,v)
print('errors',err,'warnings',warn)
