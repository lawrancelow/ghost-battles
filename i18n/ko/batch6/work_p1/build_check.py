import json,re,glob,sys
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch6/in_1.json'))
tr={}
for f in sorted(glob.glob(B+'ko/batch6/work_p1/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, ('dup',i,f)
        tr[i]=t.replace('<NL>','\n')
out={}; err=[]
KEEP={i for i,x in enumerate(src) if set(x['flags'])&{'dict_key','internal_cmp'}}|{32,1095}
for i,x in enumerate(src):
    if i not in tr: err.append(('missing',i)); continue
    t=tr[i]
    if not t.strip(): err.append(('empty',i))
    if i in KEEP and t!=x['zh']: err.append(('keep_changed',i))
    out[x['key']]=t
    z=x['zh']
    for pat in [r'%[-+0-9.]*[sdf]',r'\{[^}]*\}',r'\[/?[a-z_]+[^\]]*\]',r'</?b>',r'\n',r'%%']:
        a=re.findall(pat,z); b=re.findall(pat,t)
        if pat.startswith('%[') :
            if a!=b: err.append(('ph_order',i,a,b))
        elif sorted(a)!=sorted(b): err.append(('ph',i,a,b))
    if i not in KEEP and re.search('[一-鿿぀-ヺー-ヿ]',t): err.append(('cjk',i,t))
    if '\t' in t: err.append(('tab',i))
    if t.count('(')!=t.count(')') or t.count('‘')!=t.count('’') or t.count('“')!=t.count('”') or t.count('【')!=t.count('】'): 
        # fragments with open paren allowed
        if not ('concat' in ' '.join(x['flags']) or z.endswith('（') or z.startswith('（少產')): err.append(('bracket',i,t))
    if re.search(r"['\"]",t) and not re.search(r"['\"]",z): err.append(('ascii_quote',i,t))
    dz=re.findall(r'\d+(?:\.\d+)?',z); dk=re.findall(r'\d+(?:\.\d+)?',t)
    if sorted(dz)!=sorted(dk) and i not in KEEP: print('NUM?',i,dz,dk,'|',z[:40],'|',t[:60])
extra=set(tr)-set(range(len(src)))
if extra: err.append(('extra',sorted(extra)))
print('src',len(src),'tr',len(tr),'out',len(out),'keep',len(KEEP))
for e in err: print('ERR',e)
if not err and len(out)==len(src):
    json.dump(out,open(B+'ko/batch6/ui_p1.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('WROTE ui_p1.json PASS')
