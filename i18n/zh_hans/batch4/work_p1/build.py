import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch4/work_p1/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
G=[('「','“'),('」','”'),('『','‘'),('』','’'),('牠','它'),('妳','你'),('榴梿','榴莲'),('帐','账'),('宵夜','夜宵'),('价钱牌','价签'),('想像','想象'),('打卡纪录','打卡记录'),('网路','网络'),('便当','饭盒'),('哈啾','阿嚏'),('铜板','硬币')]
out={}
for i in d:
    n=i['n']
    if 'dict_key' in i['fl'] or 'internal_cmp' in i['fl']:
        out[i['key']]=i['zh']; continue
    t=OV.get(n)
    if t is None:
        t=i['d']
        for a,b in G: t=t.replace(a,b)
        t=re.sub(r'著(?![名作])','着',t)
    out[i['key']]=t
import os
os.makedirs(B+'zh_hans/batch4',exist_ok=True)
json.dump(out,open(B+'zh_hans/batch4/chatter_p1.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV))
