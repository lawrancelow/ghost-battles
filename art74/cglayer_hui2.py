# 只換輝哥層：顏色取 Gemini 改圖 v2，遮罩取 Gemini 白底隔離圖；阿福／小紙層不動
import sys, json, numpy as np, os
from PIL import Image
from scipy import ndimage
v2,iso,out,rawout=sys.argv[1:5]
W,H=1448,1086
O=np.asarray(Image.open(v2).convert('RGB').resize((W,H),Image.LANCZOS))
a=np.asarray(Image.open(iso).convert('RGB').resize((W,H),Image.LANCZOS)).astype(int)
mn=a.min(2); sat=a.max(2)-mn
white=(mn>=228)&(sat<=18)
lab,_=ndimage.label(white); bl=set(np.unique(np.r_[lab[0],lab[-1],lab[:,0],lab[:,-1]]))-{0}
bg=np.isin(lab,list(bl))
fg=~bg
fg[:, :600]=False                      # 只要右邊的輝哥
lab2,n=ndimage.label(fg); sz=ndimage.sum(fg,lab2,range(1,n+1))
fg=np.isin(lab2,[i+1 for i,s in enumerate(sz) if s>800])
fg=ndimage.binary_fill_holes(fg)
fg=ndimage.binary_erosion(fg,iterations=2)   # 收 2px，避免帶到 v2 的背景
al=ndimage.gaussian_filter(fg.astype(float),1.0)
rgba=np.dstack([O,(al*255).astype(np.uint8)])
ys,xs=np.where(al>0.02); x0,y0,x1,y1=xs.min(),ys.min(),xs.max()+1,ys.max()+1
Image.fromarray(rgba,'RGBA').crop((x0,y0,x1,y1)).save(f'{out}/hui.png')
L=json.load(open(f'{out}/layout.json'))
for e in L:
    if e['img']=='hui.png':
        e['px']=[int(x0),int(y0),int(x1),int(y1)]; e['x']=round((x0+x1)/2/W,5); e['y']=round((y0+y1)/2/H,5); e['h']=round((y1-y0)/H,5)
json.dump(L,open(f'{out}/layout.json','w'),indent=1)
# 合成 = 新 raw v2
C=Image.open(f'{out}/bg.png').convert('RGBA').resize((W,H))
for e in sorted(L,key=lambda e:{'hui.png':9}.get(e['img'],1)):
    C.alpha_composite(Image.open(f"{out}/{e['img']}").convert('RGBA'),(e['px'][0],e['px'][1]))
C.convert('RGB').save(rawout)
# chars_inplace 也更新
CI=Image.new('RGBA',(W,H),(0,0,0,0))
for e in sorted(L,key=lambda e:{'hui.png':9}.get(e['img'],1)):
    CI.alpha_composite(Image.open(f"{out}/{e['img']}").convert('RGBA'),(e['px'][0],e['px'][1]))
CI.save(f'{out}/chars_inplace.png')
print([e['px'] for e in L])
