import json,re,glob
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch6/in_2.json'))
tr={}
for f in sorted(glob.glob(B+'ko/batch6/work_p2/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1); i=int(i)
        assert i not in tr,('dup',i); tr[i]=t
KEEP={i for i,x in enumerate(src) if 'dict_key' in x['flags'] or 'internal_cmp' in x['flags']}
CJK_OK=KEEP|{1200,1201}
out={}; err=[]
PH=[r'%%',r'%[-+ 0#]*\d*(?:\.\d+)?[sdif]',r'\{[^}]*\}',r'\[/?[a-z_]+[^\]]*\]',r'</?b>',r'\n']
for i,x in enumerate(src):
    if i not in tr: err.append(('missing',i)); continue
    t=tr[i]; z=x['zh']
    if '\n' in z and '\\n' not in z: t=t.replace('\\n','\n')
    if not t.strip(): err.append(('empty',i))
    if i in KEEP and t!=z: err.append(('keep_changed',i))
    out[x['key']]=t
    for pat in PH:
        a=re.findall(pat,z.replace('%%','')) if pat!=r'%%' else re.findall(pat,z)
        b=re.findall(pat,t.replace('%%','')) if pat!=r'%%' else re.findall(pat,t)
        if pat.startswith('%['):
            if a!=b: err.append(('ph_order',i,a,b))
        elif sorted(a)!=sorted(b): err.append(('ph',i,pat,a,b))
    if i not in CJK_OK and re.search('[\u3400-\u9fff\u3040-\u30fa\u30fc-\u30ff]',t): err.append(('cjk',i,t))
    if '\t' in t: err.append(('tab',i))
    if t.count('(')!=t.count(')') or t.count('‘')!=t.count('’') or t.count('《')!=t.count('》'): err.append(('bracket',i,t))
    if re.search(r"(?<![a-z])['\"](?![a-z])",re.sub(r'<[^>]*>|\[[^\]]*\]','',t)): err.append(('ascii_quote',i,t))
    if t.startswith(' ')!=z.startswith(' ') or t.startswith('　')!=z.startswith('　'): print('LEAD?',i,repr(z[:8]),repr(t[:8]))
extra=set(tr)-set(range(len(src)))
if extra: err.append(('extra',sorted(extra)))
print('src',len(src),'tr',len(tr),'out',len(out),'keep',len(KEEP))
for e in err: print('ERR',e)
if not err:
    json.dump(out,open(B+'ko/batch6/ui_p2.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('WROTE ui_p2.json PASS')
