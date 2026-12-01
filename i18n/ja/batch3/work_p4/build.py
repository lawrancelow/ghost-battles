import json,glob,re,sys,os
W='/home/claude/ghost-battles/i18n/ja/batch3/work_p4/'
d=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_4.json'))
tr={}
for f in sorted(glob.glob(W+'t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        if i in tr: print('DUP idx',i,f)
        tr[i]=t.replace('\\n','\n')
# '=N' copies translation of index N
for i,t in list(tr.items()):
    if t.startswith('=') and t[1:].isdigit(): tr[i]=tr[int(t[1:])]
# internal keys keep original
for i,x in enumerate(d):
    if set(x['flags'])&{'internal_cmp','dict_key'}: tr[i]=x['zh']
# same zh (non-fem) -> same translation as first occurrence
first={}
for i,x in enumerate(d):
    if i not in tr: continue
    if x['key'].startswith('fem.'): continue
    if x['zh'] in first: tr[i]=tr[first[x['zh']]]
    else: first[x['zh']]=i
out={}
for i,x in enumerate(d):
    if i in tr: out[x['key']]=tr[i]
os.makedirs('/home/claude/ghost-battles/i18n/ja/batch3',exist_ok=True)
json.dump(out,open('/home/claude/ghost-battles/i18n/ja/batch3/story_p4.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print('written',len(out),'/',len(d))
