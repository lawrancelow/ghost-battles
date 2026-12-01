import json,re,sys
sys.path.insert(0,'.')
from ov1 import OV as A
from ov2 import OV as B
from ov3 import OV as C
from ov4 import OV as D
OV={**A,**B,**C,**D}
d=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_2.json'))
dr=json.load(open('draft.json'))
def auto(s):
    for a,b in [('「','“'),('」','”'),('『','‘'),('』','’'),('著','着'),('帐','账'),('牠','它'),('揹','背'),('・','·')]:
        s=s.replace(a,b)
    return s
out={}
for i,x in enumerate(d):
    out[x['key']]=OV.get(i, auto(dr[x['key']]))
json.dump(out,open('../data_p2.json','w'),ensure_ascii=False,indent=1)
print(len(out),len(OV))
