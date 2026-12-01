import json,re,opencc,collections
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch3/in_2.json'))
out=json.load(open(B+'zh_hans/batch3/story_p2.json'))
cc=opencc.OpenCC('t2s')
err=[]
keys=[i['key'] for i in inp]
print('输入条数',len(inp),'输出条数',len(out),'唯一key',len(set(keys)))
miss=[k for k in keys if k not in out]; extra=[k for k in out if k not in set(keys)]
empty=[k for k in keys if k in out and not out[k].strip()]
print('漏',len(miss),'多',len(extra),'空',len(empty))
PH=re.compile(r'%[sd]|%\.\d+f|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\n')
ph=0;par=0;punc=0;trad=0
for i in inp:
  z=i['zh'];t=out.get(i['key'],'')
  if PH.findall(z)!=PH.findall(t): ph+=1;print('PH',i['key'],z,'|',t)
  for a,b in ['（）','()']:
    if z.count(a)!=t.count(a) or z.count(b)!=t.count(b): par+=1;print('PAR',i['key'],z,'|',t)
  if 'dict_key' in i['flags'] or 'internal_cmp' in i['flags']:
    if t!=z: print('DICTKEY changed',i['key'])
    continue
  if re.search('[「」『』・]',t): punc+=1;print('PUNC',t)
  t2=t.replace('{少爺}','')
  if cc.convert(t2)!=t2 and t2.replace('聻','')==cc.convert(t).replace('𫆏',''): pass
  elif cc.convert(t2)!=t2: trad+=1;print('TRAD',i['key'],t,'|',cc.convert(t))
  if len(t)>len(z)*1.25+3: print('LONG',i['key'],z,'|',t)
# same source -> same translation
m=collections.defaultdict(set)
for i in inp: m[i['zh']].add(out[i['key']])
inc=[k for k,v in m.items() if len(v)>1]
print('佔位符不一致',ph,'括號不一致',par,'「」・殘留',punc,'繁體殘留',trad,'同原文不同譯',len(inc))
dk=[(i['key'],i['zh']) for i in inp if set(i['flags'])&{'dict_key','internal_cmp','concat_fragment'}]
print('特殊旗標',dk)
