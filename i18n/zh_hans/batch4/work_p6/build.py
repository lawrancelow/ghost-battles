import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch4/work_p6/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
sib={int(a):b for a,b in json.load(open(W+'sib.json')).items()}
G=[('「','“'),('」','”'),('『','‘'),('』','’'),('牠','它'),('妳','你'),('榴梿','榴莲'),('帐','账'),('宵夜','夜宵'),('价钱牌','价签'),('想像','想象'),('网路','网络'),('便当','饭盒'),('铜板','硬币'),('摀','捂'),('喔','哦'),('栋笃笑','脱口秀'),('・','·')]
def base(i):
    n=i['n']
    if n in OV: return OV[n]
    t=i['d']
    for a,b in G: t=t.replace(a,b)
    return re.sub(r'著(?![名作])','着',t)
fin={}
for i in d: fin[i['n']]=base(i)
out={}
for i in d:
    n=i['n']
    if 'dict_key' in i['fl'] or 'internal_cmp' in i['fl']:
        out[i['key']]=i['zh']; continue
    t=fin[sib[n]] if (n in sib and n not in OV) else fin[n]
    out[i['key']]=t
json.dump(out,open(B+'zh_hans/batch4/chatter_p6.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV),'sib',len(sib))
