import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch4/work_p5/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
sib={int(k):v for k,v in json.load(open(W+'sib.json')).items()}
G=[('「','“'),('」','”'),('『','‘'),('』','’'),('牠','它'),('妳','你'),('榴梿','榴莲'),('帐','账'),('宵夜','夜宵'),('价钱牌','价签'),('想像','想象'),('网路','网络'),('便当','饭盒'),('哈啾','阿嚏'),('铜板','硬币'),('钟头','小时'),('打机猝死鬼','打游戏猝死鬼'),('萤光','荧光'),('薪水','工资')]
def tr(n):
    i=d[n]
    t=OV.get(n)
    if t is None:
        t=i['d']
        for a,b in G: t=t.replace(a,b)
        t=re.sub(r'著(?![名作])','着',t)
    return t
out={}
for i in d:
    n=i['n']
    if 'dict_key' in i['fl'] or 'internal_cmp' in i['fl']:
        out[i['key']]=i['zh']; continue
    out[i['key']]=tr(sib[n]) if n in sib else tr(n)
json.dump(out,open(B+'zh_hans/batch4/chatter_p5.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV),'sib',len(sib))
