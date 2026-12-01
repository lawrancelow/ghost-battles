import json,glob,os
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_1.json'))
tr={}
for f in sorted(glob.glob(os.path.dirname(os.path.abspath(__file__))+'/t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln.strip(): continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr,('dup',i,f)
        tr[i]=t
out={};keep=[];missing=[]
for i,x in enumerate(d):
    fl=x['flags']
    if 'dict_key' in fl or 'internal_cmp' in fl:
        if i in tr: print('NOTE: translated keep-flag item',i,x['zh'],tr[i])
        out[x['key']]=x['zh']; keep.append(i); continue
    if i not in tr: missing.append(i); continue
    out[x['key']]=tr[i]
extra=[i for i in tr if i>=len(d)]
print('missing',missing,'extra',extra,'kept',len(keep))
os.makedirs(B+'ja/batch3',exist_ok=True)
json.dump(out,open(B+'ja/batch3/story_p1.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(len(out),len(d))
