import json,re,sys,collections
src=json.load(open('/home/claude/ghost-battles/i18n/batch2/in_quest.json'))
tr=json.load(open(sys.argv[1] if len(sys.argv)>1 else '/home/claude/ghost-battles/i18n/ja/batch2/quest.json'))
res=collections.OrderedDict(); bad=[]
keys=[x['key'] for x in src]
res['原文條數']=len(src); res['譯文條數']=len(tr)
res['漏譯']=[k for k in keys if k not in tr]
res['多出key']=[k for k in tr if k not in set(keys)]
res['空值']=[k for k in keys if k in tr and not tr[k].strip()]
PH=re.compile(r'%[sd%]|\{[A-Za-z_0-9]+\}|\[/?[a-z]+[^\]]*\]|\n')
def ph(s): return PH.findall(s)
mis=[]
for x in src:
    t=tr.get(x['key'],'')
    a,b=ph(x['zh']),ph(t)
    # %s/%d 次序必須一致；具名 {x} 只比集合
    pos=[p for p in a if p.startswith('%') or p=='\n' or p.startswith('[')]
    pos2=[p for p in b if p.startswith('%') or p=='\n' or p.startswith('[')]
    named=sorted(p for p in a if p.startswith('{')); named2=sorted(p for p in b if p.startswith('{'))
    paren=(x['zh'].count('（'),x['zh'].count('）'))
    paren2=(t.count('（'),t.count('）'))
    if pos!=pos2 or named!=named2 or paren!=paren2:
        mis.append((x['key'],x['zh'][:30],pos,pos2,paren,paren2))
res['佔位符／括號不一致']=mis
# 殘留中文專用字／粵字
ZH=set('們這說嗎麼裡嘅咗嚟冇喺唔啲嘢佢哋睇攞俾聽琴揀瞓攰')  # 「個」「係」係日文常用字，唔計
res['殘留中文或粵字']=[(k,c) for k in keys for c in tr.get(k,'') if c in ZH]
res['半形!?()（公式條除外）']=[k for k,x in zip(keys,src) if re.search(r'[!?()]',tr.get(k,'')) and not re.search(r'[()]',x['zh'])]
# 定譯檢查
rules={'龐':'膨社長','ホウ社長':None,'まんじゅう':None,'饅頭':None,'Bryan':None}
res['舊譯殘留']=[(k,w) for k in keys for w in ['ホウ社長','まんじゅう','饅頭','Bryan','龐社長','（チャン）','（ウォン）'] if w in tr.get(k,'')]
res['陳總→陳社長']=[(x['key'],'陳社長' in tr[x['key']]) for x in src if '陳總' in x['zh']]
res['黃總→黄会長']=[(x['key'],'黄会長' in tr[x['key']]) for x in src if '黃總' in x['zh']]
res['龐總→膨社長']=[(x['key'],'膨社長' in tr[x['key']]) for x in src if '龐總' in x['zh']]
res['包子→中華まん']=[(x['key'],'中華まん' in tr[x['key']]) for x in src if '包子' in x['zh']]
lines=[]
for k,v in res.items():
    ok = (v==[] ) or isinstance(v,int) or (isinstance(v,list) and v and isinstance(v[0],tuple) and len(v[0])==2 and all(isinstance(z[1],bool) for z in v) and all(z[1] for z in v))
    lines.append(f'- {k}：{v if not isinstance(v,list) or len(v)<=12 else str(v[:12])+"…"}  {"OK" if ok else "✘"}')

print('\n'.join(lines))
open('/tmp/ja_b2_check.txt','w').write('\n'.join(lines))
