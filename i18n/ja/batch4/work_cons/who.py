import lib,sys,re
pat=re.compile(sys.argv[1]); only=sys.argv[2] if len(sys.argv)>2 else None
S=lib.src()
for n in lib.FILES:
    if n.startswith('b1'): continue
    d=lib.load(n)
    for k,v in d.items():
        e=S.get(k)
        if not e: continue
        refs=' '.join(r['at'] for r in e.get('refs',[]))
        if pat.search(refs) and (not only or re.search(only,v)):
            m=pat.search(refs).group(0)
            print(n,k,m,'|',(e.get('zh') or e.get('zh_hant'))[:40],'|',v)
