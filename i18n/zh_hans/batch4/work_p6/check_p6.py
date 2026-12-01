import json,re,opencc
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch4/in_6.json'))
out=json.load(open(B+'zh_hans/batch4/chatter_p6.json'))
cc=opencc.OpenCC('t2s')
PH=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n|<[^>]+>')
keys=[x['key'] for x in inp]
miss=[k for k in keys if k not in out]; extra=[k for k in out if k not in set(keys)]
empty=[k for k in keys if k in out and not out[k].strip()]
ph=[];paren=[];trad=[];quote=[];flag=[]
for x in inp:
    k=x['key'];t=out.get(k,'')
    if 'dict_key' in x['flags'] or 'internal_cmp' in x['flags']:
        if t!=x['zh']: flag.append(k)
        continue
    if PH.findall(x['zh'])!=PH.findall(t): ph.append((k,x['zh'],t))
    if x['zh'].count('（')!=t.count('（'): paren.append((k,x['zh'],t))
    if cc.convert(t)!=t: trad.append((k,t))
    if re.search('[「」『』]',t): quote.append(k)
print('条数',len(inp),len(out),'漏',len(miss),'多',len(extra),'空',len(empty))
print('占位符不一致',len(ph),ph[:5]); print('舞台括号数不一致',len(paren),paren[:5])
print('繁体残留',len(trad),trad[:5]); print('直角引号残留',len(quote)); print('内部键被改',len(flag))
