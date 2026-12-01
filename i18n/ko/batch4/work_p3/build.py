import json,glob,re,sys
IN='/home/claude/ghost-battles/i18n/batch4/in_3.json'
OUT='/home/claude/ghost-battles/i18n/ko/batch4/chatter_p3.json'
d=json.load(open(IN))
T={}
for f in sorted(glob.glob('/home/claude/ghost-battles/i18n/ko/batch4/work_p3/t_*.txt')):
    for l in open(f,encoding='utf-8'):
        l=l.rstrip('\n')
        if not l: continue
        i,t=l.split('\t',1); i=int(i)
        assert i not in T,('dup',i); T[i]=t
out={}
for i,e in enumerate(d):
    if 'internal_cmp' in e['flags'] or 'dict_key' in e['flags']: out[e['key']]=e['zh']; continue
    out[e['key']]=T.get(i,'')
if len(sys.argv)>1 and sys.argv[1]=='build':
    json.dump(out,open(OUT,'w'),ensure_ascii=False,indent=1)
# checks
err=0
ph=re.compile(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n|\n')
def phs(s): return ph.findall(s)
for i,e in enumerate(d):
    k=e['key']; z=e['zh']; t=out[k]
    if not t: print('EMPTY',i,z); err+=1; continue
    if 'internal_cmp' in e['flags']: continue
    a=phs(z); b=phs(t)
    if sorted(a)!=sorted(b): print('PH',i,a,b,t); err+=1
    pa=[x for x in a if not x.startswith('{')]; pb=[x for x in b if not x.startswith('{')]
    if pa!=pb: print('PHORDER',i); err+=1
    cj=re.findall(r'[一-鿿㐀-䶿]',t)
    if cj: print('CJK',i,t); err+=1
    if re.search(r'[A-Za-z]',t):
        print('LATIN',i,t)
    if '「' in t or '」' in t or '『' in t or '"' in t or "'" in t: print('QUOTE',i,t); err+=1
    if '  ' in t: print('SPACE',i,t); err+=1
    # paren count
    for o,c in ['()','（）']:
        if z.count(o)+z.count('（' if o=='(' else '')!=0: pass
print('entries',len(d),'translated',sum(1 for v in out.values() if v),'missing idx',[i for i in range(len(d)) if i not in T and not d[i]['flags']][:20],'extra',[i for i in T if i>=len(d) or d[i]['flags']])
print('ERR',err)
