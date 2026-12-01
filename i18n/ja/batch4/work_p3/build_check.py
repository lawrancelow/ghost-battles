import json,re,glob,collections,sys
B='/home/claude/ghost-battles/i18n'
d=json.load(open(f'{B}/batch4/in_3.json'))
tr={}
for f in sorted(glob.glob(f'{B}/ja/batch4/work_p3/tr/c*.tsv')):
    for l in open(f):
        l=l.rstrip('\n')
        if not l: continue
        i,t=l.split('\t',1); i=int(i)
        assert i not in tr, ('dup idx',i)
        tr[i]=t
out={}
prob=[]
for i,r in enumerate(d):
    t=tr.get(i,'')
    if 'internal_cmp' in r['flags'] or 'dict_key' in r['flags']:
        if t!=r['zh']: prob.append((i,'internal kept?',t))
    if not t.strip(): prob.append((i,'empty',''))
    ph=lambda s: sorted(re.findall(r'\{[A-Za-z_]+\}|%[sd]|\[/?\w+\]|\\n',s))
    if ph(r['zh'])!=ph(t): prob.append((i,'placeholder',r['zh'],t))
    if '\n' in r['zh'] or '\n' in t:
        if r['zh'].count('\n')!=t.count('\n'): prob.append((i,'newline'))
    # parentheses stage direction count
    if r['zh'].count('（')!=t.count('（'): prob.append((i,'paren',r['zh'],t))
    # leftover traditional-only / zh specific chars
    if re.search(r'[們這個嗎呢吧啦喔佢嘅咗唔喺]',t) and 'internal_cmp' not in r['flags']: prob.append((i,'zh residue',t))
    out[r['key']]=t
print('in',len(d),'out',len(out),'tr idx',len(tr))
for p in prob: print(p)
# same-group duplicate check
grp=collections.defaultdict(list)
for i,r in enumerate(d):
    for ref in r['refs']:
        p=ref['at'].split(':',1)[1]
        m=re.match(r'(\.CHAT_DATA\.(?:arch|enter)\.\w+\[\d+\]|\.CHAT_DATA\.feud\.[\w:]+|\.CHAT_DATA\.gen\[\d+\]|\.CHAT_DATA\.named\.\w+)',p)
        g=m.group(1) if m else p
        grp[g].append(i)
for g,ix in grp.items():
    seen={}
    for i in set(ix):
        t=out[d[i]['key']]
        seen.setdefault(t,set()).add(d[i]['zh'])
    for t,zs in seen.items():
        if len(zs)>1:
            # allowed if all are pair variants (same line [0]/[1]) - report anyway for eyeball
            pass
# list duplicates where the same JA appears for different line slots (not [0]/[1] of same slot)
slot=collections.defaultdict(set)
for i,r in enumerate(d):
    for ref in r['refs']:
        p=ref['at'].split(':',1)[1]
        s=re.sub(r'\]\[\d+\]$',']',p)  # strip pair index
        slot[(out[r['key']])].add(s)
bad=[(t,sorted(s)) for t,s in slot.items() if len(s)>1]
print('JA text used in >1 slot:',len(bad))
for t,s in bad: print(' ',t,'|',s)
json.dump(out,open(f'{B}/ja/batch4/chatter_p3.json','w'),ensure_ascii=False,indent=1)
