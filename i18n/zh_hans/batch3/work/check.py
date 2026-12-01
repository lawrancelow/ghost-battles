import json,re,opencc
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch3/in_3.json'));out=json.load(open(B+'zh_hans/batch3/story_p3.json'))
keys=[i['key'] for i in inp]
print('输入',len(inp),'输出',len(out),'缺',len(set(keys)-set(out)),'多',len(set(out)-set(keys)),'空',sum(1 for k in keys if not str(out.get(k,'')).strip()))
PH=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
bad=0
for i in inp:
    t=out[i['key']]
    a=PH.findall(i['zh']);b=PH.findall(t)
    if [x for x in a if x.startswith('%')]!=[x for x in b if x.startswith('%')] or sorted(a)!=sorted(b): bad+=1;print('占位符',i['key'],a,b)
    if i['zh'].count('（')!=t.count('（') or i['zh'].count('）')!=t.count('）'): bad+=1;print('括号',i['key'],i['zh'],t)
print('占位符/括号不一致',bad)
t2s=opencc.OpenCC('t2s')
trad=[(k,v) for k,v in out.items() if t2s.convert(v)!=v and v!='mech:召喚']
print('繁体残留',len(trad),trad[:5])
yue=re.compile('嘅|咗|唔|係|佢|喺|冇|啲|嘢|乜|睇|揾|搵|嚟|俾|畀|噉|嗰|𠮶|攞|企|掟|仲|落雨|食大|耶|齁|喔|揹|牠|「|」|・|㓥|执笠|帐')
r=[(k,v) for k,v in out.items() if yue.search(v)]
for k,v in r: print('疑似粤语/旧标点',k,v)
