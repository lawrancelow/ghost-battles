import json,re,opencc
cc=opencc.OpenCC('tw2sp')
exec(open('ov.py').read())
d=json.load(open('draft.json'));LZ=json.load(open('langzh.json'))
PUNC=[('「','“'),('」','”'),('『','‘'),('』','’'),('・','·')]
def fix(t):
    t=re.sub(r'著(?!名|作|称|述|者|录|书)','着',t)
    for a,b in PUNC+POST: t=t.replace(a,b)
    return t
out={};src={}
for n,i in enumerate(d):
    if n in OV: t=OV[n];src[n]='ov'
    else:
        t=i['d'];src[n]='d'
        for s in (i['zh'],i['yue']):
            if s in LZ: t=fix(cc.convert(LZ[s]));src[n]='lz';break
    out[n]=fix(t)
if __name__=='__main__':
    res={d[n]['key']:out[n] for n in out}
    json.dump(res,open('../story_p3.json','w'),ensure_ascii=False,indent=1)
    print(len(res))
