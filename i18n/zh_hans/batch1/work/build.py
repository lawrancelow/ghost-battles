import json,re,collections,opencc
cc=opencc.OpenCC('t2s')
SRC='/home/claude/i18n/source/'
canto=json.load(open('canto_list.json'))
tr=[]
for f in ['c000','c160','c330','c500','c680','c830']:
    tr+=open(f'tr/{f}.txt',encoding='utf-8').read().rstrip('\n').split('\n')
assert len(tr)==len(canto),(len(tr),len(canto))
manual={c['k']:t.replace('⏎','\n') for c,t in zip(canto,tr)}
FX=json.load(open('fix_all.json'))
ZHE=re.compile(r'著(?!名|作|称|述|者|录|书)')
# 地區／用詞規則（OpenCC 之後）：(舊, 新, 類別)
RULES=[('通膨','通胀','地区词'),('侦测','检测','地区词'),('资讯','信息','地区词'),('影片','视频','地区词'),('网路','网络','地区词'),
('程式','程序','地区词'),('软体','软件','地区词'),('萤幕','屏幕','地区词'),('品质','质量','地区词'),('宵夜','夜宵','地区词'),
('温书','复习','港台动词'),('追帐','催债','港台动词'),('追数','催债','港台动词'),('价钱牌','价签','商业用语'),('当场付','现结','商业用语'),
('计算机','计算器','同形异义'),('讯息','消息','地区词'),('预设','默认','地区词'),('储存','保存','地区词'),('点选','点击','UI动词'),
('载入','加载','地区词'),('设定','设置','地区词'),('帐号','账号','地区词'),('帐户','账户','地区词'),('帐','账','规范字'),
('认证商户','认证商家','术语'),('吓人培训班','吓人训练班','术语'),('寮国','老挝','地区词'),('滑鼠','鼠标','地区词'),('透过','通过','地区词'),
('回馈','反馈','地区词'),('视窗','窗口','地区词'),('全屏幕','全屏','地区词'),('讯号','信号','地区词'),('伺服器','服务器','地区词'),('搜寻','搜索','地区词'),('解析度','分辨率','地区词'),('影印','复印','地区词'),('打机','打游戏','粤语残留'),('拣头像','选头像','粤语残留'),('即时','实时','地区词'),('资料未有','数据还没有','粤语残留'),('资料还没有','数据还没有','地区词'),('网络摄像机','网络摄像头','地区词'),('撳','点击','粤语残留'),('揿','点击','粤语残留')]
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
PH=re.compile(r'%[0-9.]*[sdf%]|\{[a-z_]+\}|\[/?[a-z]+[^\]]*\]|<[^>]+>')
out={};stat=collections.Counter();cat=collections.Counter();issues=[];rulehits=collections.defaultdict(list)
for fn,name in [('strings_names_ghost.json','names_ghost'),('strings_names_item.json','names_item'),('strings_ui.json','ui')]:
    res={}
    for i in json.load(open(SRC+fn))['items']:
        src=i['zh_hant']
        if i['key'] in manual:
            t=manual[i['key']]; kind='manual_yue'
        elif src in FX:
            t=FX[src]; kind='manual_fix'
        else:
            t=i['zh_hans_draft']; t0=t
            for a,b,c in RULES:
                if a in t and not (a=='帐' and ('账' in t)):
                    if a=='帐' and re.search('帐篷|蚊帐|帐幕',t): continue
                    t=t.replace(a,b); cat[c]+=1; rulehits[c].append((src,b))
            kind='rule' if t!=t0 else 'opencc'
        if ZHE.search(t) and not re.search('显著|土著|原著|名著|卓著',t):
            t=ZHE.sub('着',t); cat['著→着']+=1
        t2=t
        for a,b in PUNC: t2=t2.replace(a,b)
        if t2!=t: cat['标点']+=1
        t=t2
        # 殘留繁體
        if cc.convert(t)!=t:
            issues.append(('残留繁体',fn,src,t,cc.convert(t))); t=cc.convert(t); cat['残留繁体修正']+=1
        # 佔位符一致
        a=sorted(PH.findall(src)); b=sorted(PH.findall(t))
        if a!=b: issues.append(('占位符不一致',fn,src,t,str(a)+' vs '+str(b)))
        if i['zh_hant'] in res and res[i['zh_hant']]!=t: issues.append(('同原文两译',fn,src,res[src],t))
        res[src]=t; stat[(name,kind)]+=1
    out[name]=res
json.dump({'out':out},open('build_out.json','w'),ensure_ascii=False)
for k,v in sorted(stat.items()): print(k,v)
print(dict(cat)); print('issues',len(issues))
for x in issues[:40]: print(x)
json.dump({k:v[:200] for k,v in rulehits.items()},open('rulehits.json','w'),ensure_ascii=False,indent=0)
