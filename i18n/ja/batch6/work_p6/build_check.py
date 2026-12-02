import json,glob,re,collections
R='/home/claude/ghost-battles/i18n/'
d=json.load(open(R+'batch6/in_6.json'))
tr={}
for f in sorted(glob.glob('tr_*.tsv')):
    for ln in open(f,encoding='utf-8').read().split('\n'):
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, ('dup',i)
        tr[i]=t
prob=[]
out={}
for i,e in enumerate(d):
    if i not in tr: prob.append(('missing',i,e['zh'])); continue
    t=tr[i]
    zh=e['zh']
    if '\n' in zh: t=t.replace('\\n','\n')
    if t.strip()=='' : prob.append(('empty',i))
    out[e['key']]=t
    # placeholders
    def ph(s):
        return sorted(re.findall(r'%\.?\d*[dsf%]|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|</?b>|\n',s))
    if 'internal_cmp' in e['flags'] or 'dict_key' in e['flags']:
        if t!=zh: prob.append(('intern changed',i,zh,t))
        continue
    pz,pt=ph(zh),ph(t)
    if pz!=pt: prob.append(('ph',i,zh,t,pz,pt))
    # order of %-placeholders
    oz=re.findall(r'%\.?\d*[dsf]',zh); ot=re.findall(r'%\.?\d*[dsf]',t)
    if oz!=ot: prob.append(('ph-order',i,zh,t))
    bad=re.findall(r'[們這裡麼說個嘅咗喺唔冇啲嚟佢哋囉喇呀咩點樣邊乜睇撳揀嗰畀俾緊晒]',t)
    if bad and i not in (1307,1335,1112,949,955,960,961,1246,1317,1318,1319): prob.append(('cjk',i,t,bad))
    # trailing/leading pieces: frag check full-width parens balance
    for a,b in ['（）','「」','『』','【】']:
        if zh.count(a)-zh.count(b)!=t.count(a)-t.count(b): prob.append(('paren',a,i,zh,t))
print('in',len(d),'tr',len(tr),'out',len(out))
for p in prob: print(p)
# same-zh different translations
g=collections.defaultdict(set)
for i,e in enumerate(d): g[e['zh']].add(out.get(e['key']))
json.dump(out,open(R+'ja/batch6/ui_p6.json','w'),ensure_ascii=False,indent=1)
print('problems',len(prob))
