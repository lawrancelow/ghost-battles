import json, math, random
from PIL import Image
P='parts/b/'; info=json.load(open('/tmp/pb.json')); eb=json.load(open('/tmp/eb.json'))['eye_box']
rod=[0.33,0.94]
_a=Image.open(P+'abacus.png').convert('RGBA')
if _a.size==(733,1396):
    AB=_a.getbbox(); _a.crop(AB).save(P+'abacus.png'); json.dump(AB,open(P+'.abbox','w'))
AB=json.load(open(P+'.abbox'))
rig={
 "base":"cut_hui_full_b.png","canvas":[733,1396],
 "note":"各件同一畫布座標（左上原點，px）；疊起來與 cut_hui_full_b.png 逐像素相同。z 小在下。身體層的算盤位置是透明的，手指在身體層，所以算盤／算珠放在身體下面。",
 "parts":[
  {"id":"abacus","file":"abacus.png","x":AB[0],"y":AB[1],"z":1,"note":"算盤框＋桿＋不動的珠；會動的 5 粒原位已補成桿／空隙"},
  *[{"id":b["id"],"file":b["file"],"x":b["x"],"y":b["y"],"z":2,"group":"bead","dir":b["dir"]} for b in info["beads"]],
  {"id":"body","file":"body.png","x":0,"y":0,"z":3,"note":"去算盤身體（手、金鏈保留）"},
  {"id":"eyes","file":"eye_open.png","alt":"eye_squint.png","x":eb[0],"y":eb[1],"z":4}
 ],
 "bead_generic":"bead.png",
 "pivot":{"feet":[0.5,1.0],"note":"呼吸／浮動／搖擺沿用 motion/hui_motion.json，整組一起做（所有件同一變換）"},
 "anim":{
  "bead_flick":{"every_sec":[1.5,3.0],"count":[1,3],"axis":rod,"dist_px":[6,10],"move_sec":0.08,"hold_sec":[0.5,0.9],"return_sec":0.1,
     "dir_note":"dir=+1 上珠向下撥向橫樑，dir=-1 下珠向上推向橫樑；位移 = axis × dist × dir"},
  "squint":{"every_sec":[4,7],"hold_sec":[0.6,1.0],"swap":"eyes.file→eyes.alt"},
  "blink":{"every_sec":[2.5,4.0],"dur_sec":0.12,"swap":"eyes.file→eyes.alt","note":"普通眨眼借用瞇眼圖"}
 },
 "preview":"parts/b/rig_preview.gif"
}
json.dump(rig,open(P+'rig.json','w'),ensure_ascii=False,indent=1)
# 預覽
L={p['id']:Image.open(P+p['file']).convert('RGBA') for p in rig['parts']}
sq=Image.open(P+'eye_squint.png').convert('RGBA')
FPS=10; T=8.0; N=int(FPS*T); rnd=random.Random(5)
flicks=[]; t=0.6
while t<T-1.2:
    ids=rnd.sample([b['id'] for b in info['beads']],rnd.randint(1,3)); flicks.append((t,ids,rnd.uniform(6,10),rnd.uniform(0.5,0.9))); t+=rnd.uniform(1.5,3.0)
squints=[(2.2,0.8),(6.0,0.7)]; blinks=[(0.9,0.12),(4.4,0.12)]
def off(id_,t):
    for t0,ids,d,h in flicks:
        if id_ in ids and t0<=t<t0+0.08+h+0.1:
            u=t-t0; k=min(1,u/0.08) if u<0.08+h else max(0,1-(u-0.08-h)/0.1); return d*k
    return 0
bd={b['id']:b for b in info['beads']}
frames=[]
for f in range(N):
    t=f/FPS; c=Image.new('RGBA',(733,1396),(46,34,58,255))
    c.alpha_composite(L['abacus'],(AB[0],AB[1]))
    for b in info['beads']:
        d=off(b['id'],t)*b['dir']; c.alpha_composite(L[b['id']],(int(round(b['x']+rod[0]*d)),int(round(b['y']+rod[1]*d))))
    c.alpha_composite(L['body'])
    sqon=any(a<=t<a+h for a,h in squints+blinks)
    c.alpha_composite(sq if sqon else L['eyes'],(eb[0],eb[1]))
    fl=math.sin(t/2.4*6.283)*6
    out=Image.new('RGBA',(340,400),(46,34,58,255))
    s=c.crop((20,60,733,900)).resize((300,353),Image.LANCZOS)  # 上半身特寫
    out.alpha_composite(s,(20,int(24+fl*0.6)))
    frames.append(out.convert('RGB').convert('P',palette=Image.ADAPTIVE))
frames[0].save(P+'rig_preview.gif',save_all=True,append_images=frames[1:],duration=int(1000/FPS),loop=0)
# 對齊檢查
c=Image.new('RGBA',(733,1396),(0,0,0,0)); c.alpha_composite(L['abacus'],(AB[0],AB[1]))
for b in info['beads']: c.alpha_composite(L[b['id']],(b['x'],b['y']))
c.alpha_composite(L['body']); c.alpha_composite(L['eyes'],(eb[0],eb[1]))
import numpy as np
def pm(x): x=x.astype(float); return x[...,:3]*x[...,3:]/255
o=pm(np.array(Image.open('cut_hui_full_b.png').convert('RGBA'))); n=pm(np.array(c))
print('align maxdiff',np.abs(o-n).max(),'mean',np.abs(o-n).mean(), 'frames',N, len(flicks))
