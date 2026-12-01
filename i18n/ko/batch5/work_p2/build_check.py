import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch5/in_2.json'))
tr={}
for f in sorted(glob.glob(B+'ko/batch5/work_p2/t_*.tsv')):
    for ln in open(f):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1); i=int(i)
        assert i not in tr,('dup',i); tr[i]=t
out={}; err=0
for i,x in enumerate(d):
    t=tr.get(i)
    if not t or not t.strip(): print('MISSING',i); err+=1; continue
    out[x['key']]=t
extra=set(tr)-set(range(len(d)))
if extra: print('EXTRA',extra); err+=1
ph=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for i,x in enumerate(d):
    t=tr.get(i,'')
    a=ph.findall(x['zh']); b=ph.findall(t)
    if a!=b: print('PH',i,a,b); err+=1
    # CJK residue (allow hanja in parentheses after hangul)
    cj=re.findall(r'[一-鿿]+',t)
    allowed=re.findall(r'\(([一-鿿]+)\)',t)
    bad=[c for c in cj if c not in allowed]
    if bad: print('CJK',i,bad); err+=1
    if re.search(r"['\"]",t): print('ASCIIQ',i); err+=1
    if '『' in t or '「' in t: print('BRK',i); err+=1
    if t.count('(')!=t.count(')'): print('PAREN',i); err+=1
json.dump(out,open(B+'ko/batch5/data_p2.json','w'),ensure_ascii=False,indent=1)
print('in',len(d),'out',len(out),'err',err)
