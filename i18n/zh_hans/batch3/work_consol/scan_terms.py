import json,sys
parts={'1':'in_1','2':'in_2','3':'in_3','4':'in_4','b':'in_b'}
B='/home/claude/ghost-battles/i18n/'
rows=[]
for p,f in parts.items():
  inp=json.load(open(B+f'batch3/{f}.json')); o=json.load(open(B+f'zh_hans/batch3/story_p{p}.json'))
  for x in inp:
    if 'dict_key' in x['flags'] or 'internal_cmp' in x['flags']: continue
    rows.append((p,x['key'],x['zh'],o[x['key']]))
# (zh term, expected zh_hans term)
pairs=[('冥鏹','冥镪'),('地庫','地库'),('東主有事','东主有事'),('東主有喜','东主有喜'),('uncle','安哥'),('冷氣','冷气'),('棟篤笑','脱口秀'),('嚇人訓練班','吓人训练班'),('認證商戶','认证商家'),('打工仔','打工仔'),('萬字','万字'),('青檸','青柠'),('塗壁','涂壁'),('沖涼房','浴室'),('分組報告','小组报告'),('自修室','自习室'),('機率','概率'),('鬼揞眼','鬼揞眼'),('鬼食泥','鬼食泥'),('拍膊頭鬼','拍膊头鬼'),('搭的士鬼','搭的士鬼'),('收到','收到'),('福報','福报'),('長臂凍青檸茶','长臂冻青柠茶'),('PTPTN','PTPTN'),('尾牙','年会'),('影印機','复印机'),('影印','复印'),('Kapre','Kapre'),('聶小倩','聂小倩'),('三更嬸','三更婶'),('總裁辦','总裁办'),('夜冷村','夜冷村'),('冥牌坊','冥牌坊'),('地府集團','地府集团'),('陰司審批官','阴司审批官'),('投胎辦事處','投胎办事处'),('紙紮大屋','纸扎大屋'),('紙紮跑車','纸扎跑车'),('紙紮手機','纸扎手机'),('大排檔','大排档'),('檔','档'),('攤','摊'),('安娣','安娣'),('甘榜','甘榜'),('五腳基','五脚基'),('組屋','组屋'),('巴剎','巴刹'),('Mamak','Mamak'),('嘛嘛','嘛嘛')]
bad=0
for zt,et in pairs:
  hits=[r for r in rows if zt in r[2]]
  miss=[r for r in hits if et not in r[3]]
  print(f'{zt}->{et}: {len(hits)} hits, {len(miss)} miss')
  for r in miss[:12]: print('    p%s %s | %s || %s'%(r[0],r[1],r[2][:50],r[3][:60]))
# banned outputs
ban=['空调','店主有事','地下室碳粉','彩票','栋笃','公车','地毡','整条村','这条村','那条村','大叔','学贷','冲凉','晾衫','内核','进程','商户','啱','佢','嘅','咗','冇','係','喺','嚟','攞','睇','唔']
for b in ban:
  h=[r for r in rows if b in r[3]]
  if h:
    print('BAN',b,len(h))
    for r in h[:15]: print('    p%s %s | %s || %s'%(r[0],r[1],r[2][:40],r[3][:70]))
