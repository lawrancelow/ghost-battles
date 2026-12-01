import json,re,opencc
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_4.json'));o=json.load(open(B+'zh_hans/batch3/story_p4.json'))
cc=opencc.OpenCC('t2s')
print('输入',len(d),'输出',len(o))
keys=[i['key'] for i in d]
print('漏',len([k for k in keys if k not in o]),'多',len([k for k in o if k not in set(keys)]),'空',len([k for k in keys if not str(o.get(k,'')).strip()]))
PH=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
pm=0;par=0;trad=0;punc=0
for i in d:
    t=o[i['key']];z=i['zh']
    if PH.findall(z)!=PH.findall(t): pm+=1;print('佔位符不一致',i['key'],z,t)
    if (z.count('（'),z.count('）'))!=(t.count('（'),t.count('）')) and not ('dict_key' in i['flags']):
        # 允许注释括号增加
        par+=1;print('括号数不同',i['key'],t[:50])
    if 'dict_key' in i['flags'] or 'internal_cmp' in i['flags']: continue
    s=t.replace('聻','')
    if cc.convert(s)!=s: trad+=1;print('繁体残留',i['key'],t)
    if re.search('[「」『』・]',t): punc+=1;print('标点残留',i['key'],t)
    if '|' in z and z.split('|')[0]!=t.split('|')[0]: print('时间前缀不一致',i['key'])
print('佔位符不一致',pm,'括号数不同',par,'繁体残留',trad,'「」・残留',punc)
