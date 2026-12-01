import json,re,glob,opencc,sys
cc=opencc.OpenCC('tw2sp'); ct=opencc.OpenCC('t2s')
T=json.load(open('p1_table.json'))
RULES=[('通膨','通胀'),('侦测','检测'),('资讯','信息'),('影片','视频'),('网路','网络'),('程式','程序'),('软体','软件'),('萤幕','屏幕'),('品质','质量'),('宵夜','夜宵'),('温书','复习'),('追数','催债'),('计算机','计算器'),('讯息','消息'),('预设','默认'),('点选','点击'),('载入','加载'),('设定','设置'),('帐号','账号'),('认证商户','认证商家'),('吓人培训班','吓人训练班'),('透过','通过'),('打机','打游戏'),('撳','点击'),('揿','点击'),('空调','冷气'),('𫆏','聻'),('牠','它'),('电邮','邮件'),('锯木枱','锯木台')]
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
ZHE=re.compile(r'著(?!名|作|称|述|者|录|书)')
def base(z):
    t=cc.convert(z)
    for a,b in RULES: t=t.replace(a,b)
    if not re.search('帐篷|蚊帐|帐幕',t): t=t.replace('帐','账')
    t=t.replace('集成到','整合到').replace('即日起禁用','即日起停用').replace('这是进程','这是程序').replace('支持！','支援！').replace('糯米支持','糯米支援').replace('（翻文件）','（翻档案）').replace('一份文档','一份文件').replace('回阳间添加','回阳间新增')
    if ZHE.search(t) and not re.search('显著|土著|原著|名著|卓著',t): t=ZHE.sub('着',t)
    if '『' in t and '「' not in t: t=t.replace('『','“').replace('』','”')
    for a,b in PUNC: t=t.replace(a,b)
    t=t.replace('纪录','记录')
    return t
ov={}
for f in sorted(glob.glob('ov_p1_*.tsv')):
    for ln in open(f,encoding='utf-8'):
        ln=ln.rstrip('\n')
        if not ln or ln.startswith('#'): continue
        i,t=ln.split('\t',1); ov[int(i)]=t.replace('⏎','\n')
out={};kind={}
for o in T:
    if set(o['flags'])&{'dict_key','internal_cmp'}:
        out[o['key']]=o['zh']; kind[o['i']]='keep'; continue
    if o['i'] in ov: out[o['key']]=ov[o['i']]; kind[o['i']]='manual'
    else: out[o['key']]=base(o['zh']); kind[o['i']]='base'
json.dump(out,open('../story_p1.json','w'),ensure_ascii=False,indent=1)
import collections;print(len(out),collections.Counter(kind.values()))
if len(sys.argv)>2:
    a,b=int(sys.argv[1]),int(sys.argv[2])
    for o in T[a:b]:
        if kind[o['i']]=='keep': continue
        print(f"#{o['i']} [{o['sp']}] {','.join(o['flags'])} @{o['refs'][0] if o['refs'] else ''}")
        print("  Z:",o['zh'].replace('\n','⏎'))
        if o['yue'] and o['yue']!=o['zh']: print("  Y:",o['yue'].replace('\n','⏎'))
        print("  B:",out[o['key']].replace('\n','⏎'))
