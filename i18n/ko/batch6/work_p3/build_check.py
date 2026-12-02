import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch6/in_3.json'))
tr={}
for f in sorted(glob.glob(B+'ko/batch6/work_p3/tr_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr: print('DUP',i,f)
        tr[i]=t.replace('\\n','\n')
out={}; err=0
ph=re.compile(r'%(?:\.\d+)?[sdf%]|%0\d+d|\{[a-zA-Z_]+\}|\[/?(?:b|color|font_size|center|bgcolor)[^\]]*\]|</?[a-z0-9]+[^>]*>|\n')
han=re.compile(r'[\u4e00-\u9fff\u3400-\u4dbf]')
keep=[]
for i,x in enumerate(inp):
    if i not in tr: print('MISSING',i); err+=1; continue
    t=tr[i]
    if t=='' : print('EMPTY',i); err+=1
    fl=x['flags']
    if 'internal_cmp' in fl or 'dict_key' in fl:
        if t!=x['zh']: print('KEEP-MISMATCH',i,x['zh'],t); err+=1
        keep.append(i)
    a=[re.sub(r'aria-label="[^"]*"','',p) for p in ph.findall(x['zh'])]; b=[re.sub(r'aria-label="[^"]*"','',p) for p in ph.findall(t)]
    # %-placeholders order must match exactly
    pa=[p for p in a if p.startswith('%')]; pb=[p for p in b if p.startswith('%')]
    if pa!=pb: print('PH%',i,pa,pb,repr(x['zh'][:60])); err+=1
    if sorted(a)!=sorted(b): print('PHtag',i,a,b); err+=1
    if han.search(t) and i not in keep:
        print('HAN',i,t[:60])
    out[x['key']]=t
extra=set(tr)-set(range(len(inp)))
if extra: print('EXTRA',extra); err+=1
print('count',len(out),'/',len(inp),'errors',err,'keep',len(keep))
# ascii quotes check
for k,v in out.items():
    if re.search(r'(?<![=\w])"(?!\w+=)|\'',re.sub(r'<[^>]*>','',v)): print('ASCIIQ',k,v[:60])
if '--write' in sys.argv:
    json.dump(out,open(B+'ko/batch6/ui_p3.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('written')
