import json,re,opencc,collections
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_3.json'))
o=json.load(open(B+'zh_hans/batch5/data_p3.json'))
cc=opencc.OpenCC('t2s')
keys=[x['key'] for x in inp]
print('in',len(inp),'out',len(o),'missing',len(set(keys)-set(o)),'extra',len(set(o)-set(keys)),'empty',sum(1 for v in o.values() if not v.strip()),'order_ok',list(o)==keys)
bad=0
PH=re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
for x in inp:
    t=o[x['key']]; z=x['zh']
    if PH.findall(z)!=PH.findall(t): print('PH',x['key'],z,t); bad+=1
    for a,b in [('（','）'),('〔','〕'),('《','》')]:
        if (z.count(a),z.count(b))!=(t.count(a),t.count(b)): print('BR',a,x['key'],z,'||',t); bad+=1
    if z.count('「')+z.count('『')!=t.count('“')+t.count('‘'): print('Q',x['key'],z,'||',t)
    if re.search('[「」『』・]',t): print('PUNC',x['key'],t); bad+=1
    if t.count('“')!=t.count('”'): print('QPAIR',x['key'],t); bad+=1
    s=cc.convert(t)
    if s!=t and s.replace('𫆏','聻')!=t: print('TRAD',x['key'],t,'->',s); bad+=1
    la=re.findall(r'[A-Za-z][A-Za-z\'\-]*',z); lb=re.findall(r'[A-Za-z][A-Za-z\'\-]*',t)
    if la!=lb: print('LATIN',x['key'],la,lb)
    nz=re.findall(r'\d+',z); nt=re.findall(r'\d+',t)
    if nz!=nt: print('NUM',x['key'],z,'||',t); bad+=1
    if re.search(r'[+−\-×%]',z) and [c for c in z if c in '+−-×%']!=[c for c in t if c in '+−-×%']: print('OPS',x['key'],z,t); bad+=1
m=collections.defaultdict(set)
for x in inp: m[x['zh']].add(o[x['key']])
print('dup-diff',sum(1 for v in m.values() if len(v)>1))
yue=re.compile('[咗嘅唔冇喇緊咁嗰啲哋佢睇畀攞揾𠮶谂掂]|执返|搞掂|呢[张个度]|点整|返[去嚟]|钟意|天光|嗌|啱')
tw=re.compile('空调|摊档|整条村|喔|讯息|萤幕|影印|伺服器|宵夜|榴梿|网路|影片|计程车|品质|履历|薪水|礼拜|钟头|塑胶|钢镚|群组|便当|部落|网咖|跳电|搥|著|牠|揹|窰|枱|𫆏|帐|单口喜剧')
for x in inp:
    t=o[x['key']]
    if yue.search(t): print('YUE',x['key'],t)
    if tw.search(t): print('TW',x['key'],t)
print('bad',bad)
