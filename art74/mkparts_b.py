# B 款分件：body / abacus / bead / eye_open / eye_squint（程序法，像素對齊 cut_hui_full_b.png）
import numpy as np, cv2, json
from PIL import Image, ImageDraw
src = Image.open('cut_hui_full_b.png').convert('RGBA'); W,H = src.size
A = np.array(src)
# 1 算盤多邊形
poly = [(442,672),(694,584),(730,762),(420,866)]
m = Image.new('L',(W,H),0); ImageDraw.Draw(m).polygon(poly,fill=255); ab = np.array(m)>0
# 2 手：多邊形內的膚色 → 最大連通塊 → 擴張含輪廓線
rgb = A[...,:3].astype(int); r,g,b = rgb[...,0],rgb[...,1],rgb[...,2]
skin = (r>175)&(g>135)&(b>115)&(r-b>8)&ab
n,lab,st,_ = cv2.connectedComponentsWithStats(skin.astype(np.uint8),8)
hand = np.zeros_like(skin)
for i in range(1,n):
    if st[i,4] > 400: hand |= lab==i
hand = cv2.morphologyEx(hand.astype(np.uint8),cv2.MORPH_CLOSE,np.ones((15,15),np.uint8))
hand = cv2.dilate(hand,np.ones((9,9),np.uint8))>0
abm = ab & ~hand
body = A.copy(); body[abm,3] = 0
abac = A.copy(); abac[~abm,3] = 0
# 3 算珠：橢圓裁出，原位修補
beads = [  # 中心, 方向 +1 向下(上珠落向樑) / -1 向上(下珠推向樑)
 ('b1',(545,675),+1),('b2',(582,665),+1),('b3',(618,647),+1),
 ('b4',(550,742),-1),('b5',(587,728),-1)]
bw,bh = 34,24
holes = np.zeros((H,W),np.uint8); inst=[]
for name,(cx,cy),d in beads:
    em = Image.new('L',(W,H),0); ImageDraw.Draw(em).ellipse((cx-bw//2,cy-bh//2,cx+bw//2,cy+bh//2),fill=255)
    e = (np.array(em)>0)&abm
    piece = A.copy(); piece[~e,3]=0
    x0,y0 = cx-bw//2-2, cy-bh//2-2
    Image.fromarray(piece).crop((x0,y0,x0+bw+4,y0+bh+4)).save(f'parts/b/bead_{name}.png')
    holes |= e.astype(np.uint8)
    inst.append({'id':name,'file':f'bead_{name}.png','x':x0,'y':y0,'dir':d})
bgr = cv2.cvtColor(A[...,:3].astype(np.uint8),cv2.COLOR_RGB2BGR)
fill = cv2.inpaint(bgr,cv2.dilate(holes,np.ones((3,3),np.uint8)),7,cv2.INPAINT_TELEA)
fill = cv2.cvtColor(fill,cv2.COLOR_BGR2RGB)
hm = cv2.dilate(holes,np.ones((3,3),np.uint8))>0
abac[hm,:3] = fill[hm]; abac[hm&abm,3]=255
Image.fromarray(body).save('parts/b/body.png')
Image.fromarray(abac).save('parts/b/abacus.png')
# 通用單粒珠
Image.open('parts/b/bead_b2.png').save('parts/b/bead.png')
# 4 眼睛：開眼直接裁；瞇眼用程序畫（上弧線眼）
EB=(185,215,560,320)  # 眼部方框（含 4px 邊）
eye_open = src.crop(EB); eye_open.save('parts/b/eye_open.png')
json.dump({'poly':poly,'beads':inst,'eye_box':EB},open('/tmp/pb.json','w'))
print(inst)
