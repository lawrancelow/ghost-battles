import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_1.json'))
tr={}
for f in sorted(glob.glob(B+'ja/batch5/work_p1/tr/t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr: print('DUP idx',i)
        tr[i]=t
out={}
prob=0
for i,x in enumerate(inp):
    t=tr.get(i)
    if t is None or not t.strip(): print('MISSING',i,x['zh']); prob+=1; continue
    out[x['key']]=t
# placeholders
def ph(s): return re.findall(r'%[sd]|\{[^}]*\}|\[/?\w+\]|\\n',s)
for i,x in enumerate(inp):
    t=tr.get(i,'')
    if ph(x['zh'])!=ph(t): print('PH',i,ph(x['zh']),ph(t)); prob+=1
    # parens count
    for a,b in [('（','）'),('「','」'),('『','』'),('【','】')]:
        if t.count(a)!=t.count(b): print('UNBAL',i,a,t); prob+=1
    if x['zh'].count('（')!=t.count('（') and i not in ():
        print('PARENS?',i,x['zh'].count('（'),t.count('（'),'|',x['zh'][:40],'|',t[:50])
    # numbers
    nz=re.findall(r'\d+(?:\.\d+)?',x['zh']); nt=re.findall(r'\d+(?:\.\d+)?',t)
    if sorted(nz)!=sorted(nt): print('NUM',i,nz,nt,'|',t[:60])
    if '\n' in t or '\t' in t: print('CTRL',i); prob+=1
    if re.search(r'[A-Za-z]',x['zh']) and not re.search(r'[A-Za-z]',t): print('LATINLOST',i,x['zh'][:40],t[:40])
# Simplified/Trad chinese residue rough check: chars not typical in Japanese
trad=set('們這個說時麼還來為們會對過嗎沒點們間裡後麼開關係從說話讓們給')
for i,t in tr.items():
    r=[c for c in t if c in trad]
    if r: print('ZHRES?',i,''.join(r),t[:50])
# dup translations among different source strings
inv={}
for i,t in tr.items(): inv.setdefault(t,[]).append(i)
for t,l in inv.items():
    if len(l)>1 and len(set(inp[j]['zh'] for j in l))>1: print('SAME-JA',l,t[:40])
print('count',len(out),'input',len(inp),'problems',prob)
json.dump(out,open(B+'ja/batch5/data_p1.json','w'),ensure_ascii=False,indent=1)
