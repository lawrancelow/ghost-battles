import json,re,opencc
cc=opencc.OpenCC('t2s')
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch3/in_2.json'))
src={}
for f in ['strings_story.json','strings_fem.json']:
    for e in json.load(open(B+'source/'+f))['items']: src[e['key']]=e.get('zh_hans_draft')
RULES=[('传送中','发送中'),('通膨','通胀'),('侦测','检测'),('资讯','信息'),('影片','视频'),('网路','网络'),('程式','程序'),('软体','软件'),('萤幕','屏幕'),('品质','质量'),('宵夜','夜宵'),('讯息','消息'),('预设','默认'),('储存','保存'),('点选','点击'),('载入','加载'),('设定','设置'),('帐号','账号'),('帐户','账户'),('认证商户','认证商家'),('吓人培训班','吓人训练班'),('透过','通过'),('榴梿','榴莲'),('保全','保安'),('卡到阴','撞邪'),('栋笃笑','脱口秀'),('牠','它'),('身分','身份'),('收帐','收账'),('空调','冷气')]
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
out=[]
for n,i in enumerate(d):
    t=cc.convert(i['zh'])
    for a,b in RULES: t=t.replace(a,b)
    t=re.sub(r'著(?!名|作|称|述|者|录|书)','着',t)
    t=t.replace('𫆏','聻')
    for a,b in PUNC: t=t.replace(a,b)
    out.append({'n':n,'key':i['key'],'sp':i['speaker'],'zh':i['zh'],'yue':i['yue'],'d':t,'src':src.get(i['key']),'fl':i['flags'],'at':i['refs'][0]['at'] if i['refs'] else ''})
json.dump(out,open('draft.json','w'),ensure_ascii=False,indent=0)
diff=[o for o in out if o['src'] and o['src']!=o['d']]
print(len(out),'diff vs src draft',len(diff))
for o in diff: print(o['n'],'|',o['d'],'|',o['src'])
