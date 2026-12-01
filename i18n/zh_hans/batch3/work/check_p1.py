import json,re,opencc,sys
cc=opencc.OpenCC('t2s')
inp=json.load(open('/home/claude/ghost-battles/i18n/batch3/in_1.json'))
out=json.load(open('/home/claude/ghost-battles/i18n/zh_hans/batch3/story_p1.json'))
PH=re.compile(r'%[0-9.]*[sdf%]|\{[a-zA-Z_0-9]+\}|\[/?[a-z]+[^\]]*\]|<[^>]+>|\n|\|')
err=0
keys=[x['key'] for x in inp]
print('输入',len(inp),'输出',len(out),'多余',len(set(out)-set(keys)),'缺',len(set(keys)-set(out)))
for x in inp:
    k=x['key'];t=out.get(k)
    if not t or not t.strip(): print('空',k);err+=1;continue
    if set(x['flags'])&{'dict_key','internal_cmp'}:
        if t!=x['zh']: print('内部键被改',k);err+=1
        continue
    a=PH.findall(x['zh']);b=PH.findall(t)
    if a!=b: print('占位符',k,a,b);err+=1
    for o,c in [('（','）'),('(',')'),('【','】'),('《','》')]:
        if x['zh'].count(o)!=t.count(o) or x['zh'].count(c)!=t.count(c): print('括号',o,k,x['zh'][:40],'|',t[:40]);err+=1
    if cc.convert(t)!=t and '聻' not in t: print('残留繁体',k,t);err+=1
    if re.search('[「」『』・]',t): print('旧标点',k,t);err+=1
    if t.count('“')!=t.count('”'): print('引号不配对',k,t);err+=1
print('错误',err)
