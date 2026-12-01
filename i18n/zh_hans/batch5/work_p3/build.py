import json,re,os
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch5/work_p3/'
OV={}
for k in range(1,10):
    if os.path.exists(W+f'ov{k}.py'): exec(open(W+f'ov{k}.py').read())
d=json.load(open(W+'draft.json'))
inp=json.load(open(B+'batch5/in_3.json'))
G=[('牠','它'),('妳','你'),('揹','背'),('窰','窑'),('枱','台'),('榴梿','榴莲'),('帐','账'),('宵夜','夜宵'),('伺服器','服务器'),('影印','复印'),('萤幕','屏幕'),
   ('讯息','消息'),('纪录','记录'),('喔','哦'),('𫆏','聻'),('整条村','整个村'),('整条甘榜','整个甘榜'),('雷射','激光'),('半个钟头','半个小时')]
def fix(t):
    for a,b in G: t=t.replace(a,b)
    t=re.sub(r'著(?![名作称])','着',t)
    return t
out={}
for n,i in enumerate(d):
    t=OV.get(n)
    if t is None: t=i['d']
    out[i['key']]=fix(t)
os.makedirs(B+'zh_hans/batch5',exist_ok=True)
json.dump(out,open(B+'zh_hans/batch5/data_p3.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV))
