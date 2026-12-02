import json,glob,re,sys
IN='/home/claude/ghost-battles/i18n/batch6/in_4.json'
OUT='/home/claude/ghost-battles/i18n/ja/batch6/ui_p4.json'
d=json.load(open(IN))
tr={}
def unesc(s): return s.replace('\\n','\n').replace('\\t','\t').replace('\\u3000','\u3000')
for f in sorted(glob.glob('/home/claude/ghost-battles/i18n/ja/batch6/work_p4/t*.txt')):
    for ln,line in enumerate(open(f,encoding='utf-8').read().split('\n'),1):
        if not line.strip() or line.startswith('//'): continue
        parts=line.split('\t')
        i=int(parts[0]); mode=parts[1]
        if mode=='=':
            assert len(parts)==3,(f,ln)
            tr[i]=unesc(parts[2])
        elif mode=='R':
            assert len(parts)==4,(f,ln,parts)
            cur=tr.get(i,d[i]['zh'])
            old,new=unesc(parts[2]),unesc(parts[3])
            assert old in cur,(f,ln,i,old)
            tr[i]=cur.replace(old,new)
        elif mode=='K':  # keep original
            tr[i]=d[i]['zh']
        else: raise Exception((f,ln))
out={}
miss=[]
for i,e in enumerate(d):
    if i in tr: out[e['key']]=tr[i]
    else: miss.append(i)
if '--partial' in sys.argv or not miss:
    json.dump(out,open(OUT,'w'),ensure_ascii=False,indent=1)
print('done',len(out),'/',len(d),'missing',len(miss), miss[:20])
