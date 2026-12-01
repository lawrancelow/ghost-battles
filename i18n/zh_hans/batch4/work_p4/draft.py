import json,re,opencc,glob
B='/home/claude/ghost-battles/i18n/'
cc=opencc.OpenCC('t2s')
d=json.load(open(B+'batch4/in_4.json'))
RULES=[('通膨','通胀'),('侦测','检测'),('资讯','信息'),('影片','视频'),('网路','网络'),('程式','程序'),('软体','软件'),('萤幕','屏幕'),('品质','质量'),('宵夜','夜宵'),('讯息','消息'),('预设','默认'),('储存','保存'),('点选','点击'),('载入','加载'),('帐号','账号'),('帐户','账户'),('认证商户','认证商家'),('吓人培训班','吓人训练班'),('透过','通过'),('榴梿','榴莲'),('栋笃笑','脱口秀'),('𫆏','聻'),('收帐','收账'),('身分','身份'),('牠','它'),('纪录','记录'),('算帐','算账'),('欠帐','欠账'),('帐单','账单'),('赊帐','赊账'),('认帐','认账'),('揹','背'),('喔','哦'),('妳','你'),('机率','概率'),('想像','想象'),('整条村','整个村'),('这条村','这个村'),('煞车','刹车'),('自修室','自习室'),('分组报告','小组报告'),('公车','公交'),('影印机','复印机'),('劈哩啪啦','噼里啪啦'),('冰箱','冰箱'),('摀','捂'),('小黄瓜','黄瓜'),('哈啾','阿嚏'),('钟头','小时'),('薪水','工资'),('洗发精','洗发水'),('群组','群'),('跳电','跳闸'),('滑手机','刷手机'),('网咖','网吧'),('公分','厘米')]
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
# reuse from batch3
reuse={}
for p in ['p1','p2','p3','p4','pb']:
    src=B+('batch3/in_b.json' if p=='pb' else f'batch3/in_{p[1]}.json')
    tr=json.load(open(B+f'zh_hans/batch3/story_{p}.json'))
    for x in json.load(open(src)):
        if x['key'] in tr: reuse.setdefault(x['zh'],tr[x['key']])
out=[]
for n,i in enumerate(d):
    t=cc.convert(i['zh'])
    for a,b in RULES: t=t.replace(a,b)
    t=re.sub(r'著(?!名|作|称|述|者|录|书)','着',t)
    for a,b in PUNC: t=t.replace(a,b)
    r=reuse.get(i['zh'])
    out.append({'n':n,'key':i['key'],'zh':i['zh'],'d':t,'reuse':r})
json.dump(out,open('draft.json','w'),ensure_ascii=False,indent=0)
print(sum(1 for o in out if o['reuse']), sum(1 for o in out if o['reuse'] and o['reuse']!=o['d']))
