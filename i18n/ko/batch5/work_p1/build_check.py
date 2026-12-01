import json,re,glob,sys
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch5/in_1.json'))
tr={}
for f in sorted(glob.glob(B+'ko/batch5/work_p1/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, ('dup',i)
        tr[i]=t
out={}
err=[]
KEEP={698,699,700,701,702,703,704}   # codex LIST[].reg = REG 查表鍵，照原文
CJK_OK={109,285,293,300,305,318,334,346,375,398,399,723,634,295,337}|KEEP
for i,x in enumerate(src):
    if i not in tr: err.append(('missing',i)); continue
    t=tr[i]
    if not t.strip(): err.append(('empty',i))
    if i in KEEP and t!=x['zh']: err.append(('keep_changed',i))
    out[x['key']]=t
    z=x['zh']
    for pat in [r'%[sd]',r'\{[^}]*\}',r'\[/?[a-z]+[^\]]*\]',r'\\n']:
        a=re.findall(pat,z); b=re.findall(pat,t)
        if sorted(a)!=sorted(b): err.append(('ph',i,a,b))
    if i not in CJK_OK and re.search('[\u4e00-\u9fff\u3040-\u30fa\u30fc-\u30ff]',t): err.append(('cjk',i,t))
    if '\t' in t: err.append(('tab',i))
    dz=re.findall(r'\d+(?:\.\d+)?',z); dk=re.findall(r'\d+(?:\.\d+)?',t)
    if sorted(dz)!=sorted(dk): print('NUM?',i,dz,dk,'|',z[:40],'|',t[:60])
    if t.count('(')!=t.count(')') or t.count('‘')!=t.count('’') or t.count('《')!=t.count('》'): err.append(('bracket',i,t))
    if re.search(r"['\"]",t): err.append(('ascii_quote',i,t))
extra=set(tr)-set(range(len(src)))
if extra: err.append(('extra',sorted(extra)))
print('src',len(src),'tr',len(tr),'out',len(out))
for e in err: print('ERR',e)
if not err:
    json.dump(out,open(B+'ko/batch5/data_p1.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('WROTE data_p1.json PASS')
