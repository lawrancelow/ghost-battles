import numpy as np, cv2, json
from PIL import Image
src=Image.open('cut_hui_full_b.png').convert('RGBA'); A=np.array(src)
EYES={'L':{'box':(258,340,452,410),'ell':((355,374),(92,30),-3),'arc':[(268,386),(310,364),(355,356),(400,358),(444,374)]},
      'R':{'box':(484,268,600,346),'ell':((540,308),(54,30),-18),'arc':[(490,336),(515,312),(545,296),(572,290),(598,298)]}}
bgr=cv2.cvtColor(A[...,:3],cv2.COLOR_RGB2BGR)
mask=np.zeros(A.shape[:2],np.uint8)
POLY={'L':[(258,372),(296,350),(360,340),(446,342),(454,362),(425,390),(340,404),(270,400)],
      'R':[(483,322),(515,288),(560,270),(600,274),(604,300),(578,328),(530,344),(486,348)]}
for p in POLY.values(): cv2.fillPoly(mask,[np.array(p,np.int32)],255)
out=bgr.copy()
SHIFT={'L':(0,-150),'R':(-40,-135)}   # 從臉頰取皮膚紋理（Poisson 融合）
for k,p in POLY.items():
    mk=np.zeros(A.shape[:2],np.uint8); cv2.fillPoly(mk,[np.array(p,np.int32)],255); mk=cv2.dilate(mk,np.ones((5,5),np.uint8))
    dx,dy=SHIFT[k]; srcimg=np.roll(np.roll(bgr,-dy,axis=0),-dx,axis=1)
    ys,xs=np.where(mk>0); c=(int((xs.min()+xs.max())/2),int((ys.min()+ys.max())/2))
    out=cv2.seamlessClone(srcimg,out,mk,c,cv2.NORMAL_CLONE)
for e in EYES.values():
    (p0,pm,p2)=e['arc'][0],e['arc'][2],e['arc'][4]
    t=np.linspace(0,1,40)[:,None]; P=(1-t)**2*np.array(p0)+2*(1-t)*t*(2*np.array(pm)-(np.array(p0)+np.array(p2))/2)+t**2*np.array(p2)
    for i in range(len(P)-1):
        w=int(2+5*np.sin(np.pi*i/(len(P)-1)))
        cv2.line(out,tuple(P[i].astype(int)),tuple(P[i+1].astype(int)),(28,40,70),w,cv2.LINE_AA)
    # 眼尾笑紋
    x,y=e['arc'][0]; cv2.line(out,(x,y),(x-8,y+8),(40,60,95),3,cv2.LINE_AA)
o=np.dstack([cv2.cvtColor(out,cv2.COLOR_BGR2RGB),A[...,3]])
full=Image.fromarray(o)
# 眼睛分件：兩眼合一框
x0=min(e['box'][0] for e in EYES.values()); y0=min(e['box'][1] for e in EYES.values())
x1=max(e['box'][2] for e in EYES.values()); y1=max(e['box'][3] for e in EYES.values())
BOX=(x0,y0,x1,y1)
src.crop(BOX).save('parts/b/eye_open.png'); full.crop(BOX).save('parts/b/eye_squint.png')
json.dump({'eye_box':BOX},open('/tmp/eb.json','w')); print(BOX)
