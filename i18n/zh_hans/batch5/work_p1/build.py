import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch5/work_p1/'
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
G=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·'),('牠','它'),('妳','你'),('榴梿','榴莲'),('管帐','管账'),('宵夜','夜宵'),('想像','想象'),('𫆏','聻'),('脚软','腿软'),('整条村','整个村'),('摀','捂'),('搥','捶'),('钮扣','纽扣'),('纪录','记录'),('手掣','手柄'),('栋笃笑','脱口秀'),('打机','打游戏'),('冷到','冷得'),('震到','震得'),('薪水','工资'),('回纹针','回形针'),('撢','掸'),('揹','背')]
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
json.dump(out,open(B+'zh_hans/batch5/data_p1.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV))
