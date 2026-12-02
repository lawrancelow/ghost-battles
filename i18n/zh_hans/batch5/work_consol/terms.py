import json,glob,collections,re
B='/home/claude/ghost-battles/i18n/'
rows=[]
for i in range(1,5):
    inp=json.load(open(B+f'batch5/in_{i}.json')); o=json.load(open(B+f'zh_hans/batch5/data_p{i}.json'))
    for x in inp:
        if set(x['flags'])&{'dict_key','internal_cmp'}: continue
        rows.append((i,x['key'],x['zh'],o[x['key']],x['refs'][0]['at'] if x['refs'] else ''))
NG=json.load(open(B+'zh_hans/batch1/names_ghost.json'))
NI=json.load(open(B+'zh_hans/batch1/names_item.json'))
names={}
for d in (NG,NI):
    for k,v in d.items():
        if isinstance(v,str) and len(k)>=3 and not re.search(r'[A-Za-z%{0-9]',k): names[k]=v
cnt=collections.Counter(); ex=collections.defaultdict(list)
for r in rows:
    for t,s in names.items():
        if t in r[2] and s not in r[3]:
            cnt[(t,s)]+=1; ex[(t,s)].append(r)
print('== names')
for (t,s),c in cnt.most_common():
    print(f'{t}->{s} miss {c}')
    for e in ex[(t,s)][:5]: print('    p%d %s | %s || %s'%(e[0],e[1],e[2][:50],e[3][:60]))
pairs=[('腳軟','腿软'),('冷氣','冷气'),('棟篤笑','脱口秀'),('青檸','青柠'),('收到','收到'),('福報','福报'),('影印','复印'),('三更嬸','三更婶'),('總裁辦','总裁办'),('冥牌坊','冥牌坊'),('地府集團','地府集团'),('大排檔','大排档'),('檔','档'),('攤','摊'),('甘榜','甘榜'),('五腳基','五脚基'),('組屋','组屋'),('巴剎','巴刹'),('嚇彈起','吓弹起'),('怕意','恐惧值'),('穿崩','露馅'),('穿幫','露馅'),('自修室','自习室'),('群組','群'),('便當','饭盒'),('賒','赊账簿'),('告示板','告示板'),('銅錢','枚'),('紅油','红油漆'),('地庫','地库'),('冥鏹','冥镪'),('吸返血','吸血'),('吸血','吸血'),('回血','回血'),('巴士','巴士'),('公車','公交'),('拉茶','拉茶'),('teh tarik','拉茶'),('孟婆','孟婆'),('老殭','老僵'),('小紙','小纸'),('取號','取号'),('拿號','取号'),('uncle','安哥'),('Uncle','安哥'),('薪水','工资'),('履歷','简历'),('鐘頭','小时'),('禮拜','星期'),('湯匙','勺子'),('冥其林','冥其林'),('米其林','米其林'),('唐伯','唐伯'),('存在感','存在感'),('淡化','淡化'),('嚇氣','吓气'),('黃總','黄总'),('龐總','庞总'),('陳總','陈总'),('Bryan','Bryan'),('冼小姐','冼小姐'),('一指點金','一指点金'),('化寶爐','化宝炉'),('喉嚨','喉咙'),('收數','收账'),('追數','催债'),('花紅','花红'),('Kapre','雪茄'),('凍檸','柠'),('擔挑','扁担'),('地下','地下'),('樓','楼'),('號碼牌','号码牌'),('串流','流媒体'),('吃到飽','吃到饱')]
print('== terms')
for zt,et in pairs:
    hits=[r for r in rows if zt in r[2]]
    miss=[r for r in hits if et not in r[3]]
    print(f'{zt}->{et}: {len(hits)} hits, {len(miss)} miss')
    for r in miss[:10]: print('    p%d %s | %s || %s'%(r[0],r[1],r[2][:55],r[3][:65]))
ban=['空调','脚软','店主有事','栋笃','公车','地毡','整条村','这条村','大叔','学贷','冲凉','晾衫','内核','商户','群组','便当','钢镚','冻柠檬茶','赊账本','啱','佢','嘅','咗','冇','係','喺','嚟','攞','睇','唔','咁','乜','嘢','薪水','钟头','礼拜','汤匙','履历','串流','滑手机','按赞','外送','视讯','网路','软体','萤幕','资讯','影片','计程车','程式','品质','宵夜','打机','巴士']
print('== banned in output')
for b in ban:
    h=[r for r in rows if b in r[3]]
    if h:
        print('BAN',b,len(h))
        for r in h[:12]: print('    p%d %s | %s || %s | %s'%(r[0],r[1],r[2][:40],r[3][:60],r[4][-40:]))
