import json,re,opencc
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_1.json'))
out=json.load(open(B+'zh_hans/batch5/data_p1.json'))
cc=opencc.OpenCC('t2s')
PH=re.compile(r'%[0-9.]*[sdf]|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n|<[^>]+>|\d+(?:\.\d+)?%?')
keys=[x['key'] for x in inp]
miss=[k for k in keys if k not in out]; extra=[k for k in out if k not in set(keys)]
empty=[k for k in keys if k in out and not out[k].strip()]
ph=[];paren=[];trad=[];quote=[];flag=[];yue=[];ban=[]
YUE=re.compile('[唔嘅咗喺佢嗰𠮶冇啲係嚟畀攞揸睇]|返棺|一啖|成日|食唔')
BAN=['空调','摊档','打机','钢镚','冻柠檬茶','群组','赊账本','整条村','自修室','脚软','栋笃笑','宵夜','网路','影片','计算机']
for x in inp:
    k=x['key'];t=out.get(k,'')
    if 'dict_key' in x['flags'] or 'internal_cmp' in x['flags']:
        if t!=x['zh']: flag.append(k)
        continue
    a=sorted(PH.findall(x['zh']));b=sorted(PH.findall(t))
    if a!=b: ph.append((k,x['zh'],t))
    if x['zh'].count('（')!=t.count('（'): paren.append((k,x['zh'],t))
    if cc.convert(t)!=t: trad.append((k,t))
    if re.search('[「」『』・]',t): quote.append(k)
    if YUE.search(t): yue.append((k,t))
    for w in BAN:
        if w in t: ban.append((k,w,t))
print('条数',len(inp),len(out),'漏',len(miss),'多',len(extra),'空',len(empty))
print('占位符/数字不一致',len(ph)); [print(' ',p) for p in ph]
print('括号数不一致',len(paren),paren[:5])
print('繁体残留',len(trad),trad[:5]); print('直角引号/日式间隔号残留',len(quote))
print('粤语字残留',len(yue),yue); print('禁用词',len(ban),ban); print('内部键被改',len(flag))
