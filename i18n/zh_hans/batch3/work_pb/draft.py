import json,re,opencc
cc=opencc.OpenCC('t2s')
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_b.json'))
RULES=[('通膨','通胀'),('侦测','检测'),('资讯','信息'),('影片','视频'),('网路','网络'),('程式','程序'),('软体','软件'),('萤幕','屏幕'),('品质','质量'),('宵夜','夜宵'),('讯息','消息'),('预设','默认'),('储存','保存'),('点选','点击'),('载入','加载'),('帐号','账号'),('帐户','账户'),('认证商户','认证商家'),('吓人培训班','吓人训练班'),('透过','通过'),('榴梿','榴莲'),('栋笃笑','脱口秀'),('𫆏','聻'),('收帐','收账'),('身分','身份'),('牠','它'),('纪录','记录'),('算帐','算账'),('欠帐','欠账'),('帐单','账单'),('赊帐','赊账'),('认帐','认账'),('揹','背'),('喔','哦'),('里头','里头')]
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
out=[]
for n,i in enumerate(d):
    t=cc.convert(i['zh'])
    for a,b in RULES: t=t.replace(a,b)
    t=re.sub(r'著(?!名|作|称|述|者|录|书)','着',t)
    for a,b in PUNC: t=t.replace(a,b)
    out.append({'n':n,'key':i['key'],'zh':i['zh'],'yue':i['yue'],'sp':i['speaker'],'fl':i['flags'],'d':t,'at':[r['at'].replace('data/','') for r in i['refs']]})
json.dump(out,open('draft.json','w'),ensure_ascii=False,indent=0)
