import json,glob,re,sys,collections
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch6/in_3.json'))
tr={}
for f in sorted(glob.glob('t*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln: continue
        i,t=ln.split('\t',1)
        i=int(i)
        assert i not in tr, ('dup',i,f)
        tr[i]=t.replace('\\n','\n')
out={}; probs=[]
KEEP={'dict_key','internal_cmp'}
KEEP_OVERRIDE={'ui.6fa8d03860'}  # 統籌 12-02 DECISIONS 36：不怕＝平気（顯示用；程序比較請用原文）
for i,e in enumerate(d):
    if i not in tr: probs.append(('missing',i,e['zh'])); continue
    t=tr[i]
    if KEEP & set(e['flags']):
        if t!=e['zh'] and e['key'] not in KEEP_OVERRIDE: probs.append(('keep-zh',i,e['zh'],t))
    out[e['key']]=t
    if not t.strip(): probs.append(('empty',i))
    ph=lambda s: re.findall(r'%[-0-9.]*[sdf%]',s)
    if ph(e['zh'])!=ph(t): probs.append(('ph',i,e['zh'],t))
    for pat in [r'\{[a-zA-Z_0-9]*\}',r'\[/?[a-z_]+[^\]]*\]',r'<[^>]+>']:
        a=sorted(re.findall(pat,e['zh'])); b=sorted(re.findall(pat,t))
        if a!=b and i!=1158: probs.append(('tag',i,a,b))
    if e['zh'].count('\n')!=t.count('\n'): probs.append(('nl',i))
    if e['zh'].startswith('\u3000')!=t.startswith('\u3000'): probs.append(('lead-ideo-space',i))
    if not (KEEP & set(e['flags'])):
        bad=re.findall(r'[們說麼嗎為與對從沒讓應喺嘅咗唔佢哋冇嚟啲麽吗这说么们为对从让应裡]|這(?!い)',t)
        if bad: probs.append(('zh-residue',i,''.join(bad),t))
    for a,b in [('「','」'),('『','』'),('【','】'),('（','）')]:
        if t.count(a)!=t.count(b) and e['zh'].count(a)==e['zh'].count(b): probs.append(('pair',i,a,t))
    if re.search(r'[!?]',t) and not re.search(r'[!?]',e['zh']): probs.append(('halfwidth',i,t))
print('in',len(d),'out',len(out),'tr',len(tr))
for p in probs: print(p)
if '--write' in sys.argv and not [p for p in probs if p[0] in('missing','ph','tag','nl','empty','keep-zh')]:
    json.dump(out,open(B+'ja/batch6/ui_p3.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('written')
