import json,re,collections
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch3/in_2.json')); tr=json.load(open(B+'ja/batch3/story_p2.json'))
keys=[x['key'] for x in src]
res={}
res['輸入條數']=len(src); res['輸出條數']=len(tr)
res['漏譯']=[k for k in keys if k not in tr]
res['多出key']=[k for k in tr if k not in set(keys)]
res['空值']=[k for k in keys if not str(tr.get(k,'')).strip()]
def ph(s):
    return {'pct':re.findall(r'%[sd]',s),'named':sorted(re.findall(r'\{[^}]*\}',s)),'tag':re.findall(r'\[/?[a-z]+[^\]]*\]',s),'nl':s.count('\n'),
            'paren':s.count('（')+s.count('(') , 'pipe':s.count('|')}
bad=[]
for x in src:
    a,b=ph(x['zh']),ph(tr[x['key']])
    for f in ['pct','named','tag','nl','pipe']:
        if a[f]!=b[f]: bad.append((x['key'],f,a[f],b[f]))
    if a['paren']!=b['paren']: bad.append((x['key'],'舞台指示括號數',a['paren'],b['paren']))
res['佔位符／換行／括號不一致']=bad
# 內部鍵：原文照留
keep=[x['key'] for x in src if set(x['flags'])&{'internal_cmp','dict_key'}]
res['內部鍵未照原文']=[k for k in keep if tr[k]!=next(y['zh'] for y in src if y['key']==k)]
# 繁中／粵字殘留（日文合法漢字除外：只查明顯中文專用字）
cn=re.compile(r'[們嗎啲嘅咗喺冇唔佢哋咁嘢說會對從讓與喔哦檔攤龐黃錢壽寶爐殭鬆麼裡著]')
res['中文／粵字殘留']=[(x['key'],tr[x['key']]) for x in src if cn.search(tr[x['key']]) and x['key'] not in keep]
# 舊譯／違反定案
rules=[('黄社長','黄総→黄会長'),('龐社長','龐→膨社長'),('まんじゅう','包子→中華まん'),('ニーハオ','禁止'),('アル。','禁止'),('寿まん','壽包→桃まん'),('；','全形分號')]
res['定案違反']=[(x['key'],r) for x in src for w,r in rules if w in tr[x['key']]]
res['半形!?']=[x['key'] for x in src if re.search(r'[!?]',tr[x['key']])]
for k,v in res.items():
    ok='OK' if (v==[] or (k.endswith('條數') and v==len(src))) else ''
    print(f'- {k}：{v if not isinstance(v,list) else (v[:20] if v else [])} {ok}')
