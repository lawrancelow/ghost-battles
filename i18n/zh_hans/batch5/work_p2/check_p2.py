import json,re,opencc
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch5/in_2.json')); o=json.load(open(B+'zh_hans/batch5/data_p2.json'))
t2s=opencc.OpenCC('t2s')
keys=[x['key'] for x in d]
print('count',len(d),len(o),'missing',len(set(keys)-set(o)),'extra',len(set(o)-set(keys)),'order_ok',keys==list(o))
print('empty',sum(1 for k in o if not o[k].strip()))
ph=re.compile(r'%[sd%]|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n')
bad=0
for x in d:
    a=ph.findall(x['zh']); b=ph.findall(o[x['key']])
    if a!=b: bad+=1; print('PH',x['key'],a,b)
print('placeholder_mismatch',bad)
trad=[(k,o[k]) for k in o if t2s.convert(o[k])!=o[k]]
print('traditional_residue',len(trad)); [print('  ',k,v) for k,v in trad]
q=[k for k in o if re.search('[「」『』]',o[k])]; print('corner_quotes',len(q))
can=re.compile('[佢嘅冇咗啲喺嚟嗰唔噉揸掟睇攞𠮶]')
c=[(k,o[k]) for k in o if can.search(o[k]) and k!='data.'] ; print('canto_chars',len(c)); [print('  ',v) for k,v in c]
nums=0
for x in d:
    a=re.findall(r'\d+',x['zh']); b=re.findall(r'\d+',o[x['key']])
    if a!=b: nums+=1; print('NUM',x['key'],a,b)
print('number_mismatch',nums)
