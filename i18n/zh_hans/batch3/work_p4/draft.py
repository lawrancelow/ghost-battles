import json,re,opencc
cc=opencc.OpenCC('tw2sp')
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_4.json'))
src={}
for f in ['strings_story.json','strings_fem.json']:
    for i in json.load(open(B+'source/'+f))['items']: src[i['key']]=i
RULES=[('通膨','通胀'),('侦测','检测'),('资讯','信息'),('影片','视频'),('网路','网络'),('程式','程序'),('软体','软件'),('萤幕','屏幕'),('品质','质量'),('宵夜','夜宵'),('讯息','消息'),('预设','默认'),('储存','保存'),('点选','点击'),('载入','加载'),('设定','设置'),('帐号','账号'),('帐户','账户'),('认证商户','认证商家'),('吓人培训班','吓人训练班'),('透过','通过'),('空调','冷气'),('榴梿','榴莲'),('保全','保安'),('栋笃笑','脱口秀'),('𫆏','聻')]
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
out=[];nd=0
for n,i in enumerate(d):
    t=cc.convert(i['zh'])
    for a,b in RULES: t=t.replace(a,b)
    t=re.sub(r'著(?!名|作|称|述|者|录|书)','着',t)
    for a,b in PUNC: t=t.replace(a,b)
    s=src.get(i['key'],{})
    dr=s.get('zh_hans_draft')
    if dr is not None and dr!=t: nd+=1
    out.append({'n':n,'key':i['key'],'zh':i['zh'],'yue':i['yue'],'sp':i['speaker'],'fl':i['flags'],'d':t,'sd':dr,'at':i['refs'][0]['at'] if i['refs'] else '','ctx':i['refs'][0].get('ctx','') if i['refs'] else ''})
json.dump(out,open(B+'zh_hans/batch3/work_p4/draft.json','w'),ensure_ascii=False,indent=0)
print(len(out),'diff vs src draft',nd)
