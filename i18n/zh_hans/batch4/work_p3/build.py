import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch4/work_p3/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
inp=json.load(open(B+'batch4/in_3.json'))
sib={int(k):v for k,v in json.load(open(W+'sib.json')).items()}
G=[('「','“'),('」','”'),('『','‘'),('』','’'),('牠','它'),('妳','你'),('榴梿','榴莲'),('帐','账'),('宵夜','夜宵'),('价钱牌','价签'),('想像','想象'),('网路','网络'),('便当','饭盒'),('铜板','硬币'),
   ('塑胶','塑料'),('钮扣','纽扣'),('蒸气','蒸汽'),('公分','厘米'),('跳电','跳闸'),('煞不住','刹不住'),('报导','报道'),('履历','简历'),('缴','交'),('萤幕','屏幕'),('礼拜','星期'),('赶尸人','赶尸匠'),('工作天','工作日'),('喔','哦'),('部落客','博主'),('team building','团建'),('薪水','工资'),('钟头','小时'),('早安','早上好')]
def tr(n):
    if 'dict_key' in inp[n]['flags'] or 'internal_cmp' in inp[n]['flags']: return inp[n]['zh']
    t=OV.get(n)
    if t is None:
        t=d[n]['d']
        for a,b in G: t=t.replace(a,b)
        t=re.sub(r'著(?![名作])','着',t)
    return t
out={}
for n,i in enumerate(d):
    out[i['key']]=tr(sib[n]) if (n in sib and n not in OV) else tr(n)
json.dump(out,open(B+'zh_hans/batch4/chatter_p3.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV),'sib',len(sib))
