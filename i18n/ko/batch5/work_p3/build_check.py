import json,glob,re,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_3.json'))
m={}
for p in sorted(glob.glob(B+'ko/batch5/work_p3/t_*.tsv')):
    for l in open(p).read().split('\n'):
        if not l: continue
        i,t=l.split('\t',1)
        i=int(i)
        if i in m: print('DUP idx',i,p)
        m[i]=t
errs=[]
missing=[i for i in range(len(inp)) if i not in m]
extra=[i for i in m if i>=len(inp)]
empty=[i for i,t in m.items() if not t.strip()]
def ph(s):
    return sorted(re.findall(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n',s))
phbad=[]
for i,x in enumerate(inp):
    if i in m and ph(x['zh'])!=ph(m[i]): phbad.append((i,ph(x['zh']),ph(m[i])))
cjk=[(i,t) for i,t in m.items() if re.search(r'[一-鿿]',t.replace('聻',''))]
ascii_q=[(i,t) for i,t in m.items() if re.search(r"['\"]",t)]
nums=[]
for i,x in enumerate(inp):
    if i in m:
        a=re.findall(r'\d+',x['zh']); b=re.findall(r'\d+',m[i].replace(',',''))
        if sorted(a)!=sorted(b): nums.append((i,x['zh'],m[i]))
print('in',len(inp),'out',len(m),'missing',missing[:20],'extra',extra,'empty',empty)
print('placeholder mismatch',phbad)
print('CJK residue',cjk)
print('ASCII quotes',ascii_q)
print('number mismatch',len(nums))
for n in nums: print('  ',n)
if '--write' in sys.argv and not missing and not extra and not empty and not phbad and not cjk:
    out={x['key']:m[i] for i,x in enumerate(inp)}
    json.dump(out,open(B+'ko/batch5/data_p3.json','w'),ensure_ascii=False,indent=1)
    print('WROTE',len(out))
