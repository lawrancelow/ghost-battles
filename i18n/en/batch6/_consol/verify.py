import json,re,importlib.util,collections
spec=importlib.util.spec_from_file_location('ca','/home/claude/ghost-battles/i18n/en/batch6/consolidate_apply.py'); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
PH=re.compile(r'%(?:\.\d+)?[sd%f]|%0\d+d|\{[A-Za-z_]\w*\}|\\n|\n|<[^>]+>|\[/?[a-z_]+(?:=[^\]]*)?\]')
bad=0
for p in m.F:
    a=json.load(open(m.bk(p))); b=json.load(open(m.F[p]))
    assert list(a)==list(b),p
    empt=[k for k,v in b.items() if not str(v).strip()]
    ch=[k for k in a if a[k]!=b[k]]
    ph=[k for k in ch if collections.Counter(PH.findall(a[k]))!=collections.Counter(PH.findall(b[k]))]
    zhph=[]
    if re.fullmatch(r'p\d',p):
        src={e['key']:e['zh'] for e in json.load(open(m.R+f'batch6/in_{p[1]}.json'))}
        for k in ch:
            pz=[x for x in PH.findall(src[k]) if x.startswith('%') or x.startswith('{')]
            pe=[x for x in PH.findall(b[k]) if x.startswith('%') or x.startswith('{')]
            if pz!=pe: zhph.append(k)
    bad+=len(empt)+len(ph)+len(zhph)
    print(f'{p:7} n={len(b)}(=備份{len(a)}) changed={len(ch)} empty={len(empt)} ph_diff={len(ph)} ph_vs_zh={len(zhph)}')
print('BAD',bad)
