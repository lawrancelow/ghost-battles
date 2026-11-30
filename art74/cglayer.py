import sys, json, numpy as np
from PIL import Image
from scipy import ndimage
src,iso,out=sys.argv[1],sys.argv[2],sys.argv[3]
import os; os.makedirs(out,exist_ok=True)
O=Image.open(src).convert('RGB'); W,H=O.size
I=Image.open(iso).convert('RGB').crop((269,54,1159,722)).resize((W,H),Image.LANCZOS)
a=np.asarray(I).astype(int); mn=a.min(2); sat=a.max(2)-mn
white=(mn>=236)&(sat<=14)
lab,_=ndimage.label(white); bl=set(np.unique(np.r_[lab[0],lab[-1],lab[:,0],lab[:,-1]]))-{0}
bg=np.isin(lab,list(bl))
al=np.where(bg,0.0,1.0)
soft=np.clip((252-mn)/45,0.25,1); soft=np.where((sat>26)|(mn<190),1.0,soft)
al=np.where(bg,0,soft)
al=ndimage.gaussian_filter(al,0.7)
o=np.asarray(O); rgba=np.dstack([o,(al*255).astype(np.uint8)])
full=Image.fromarray(rgba,'RGBA'); full.save(f'{out}/chars_inplace.png')
L=json.load(open('/tmp/layout_m.json'))
names={'afu.png':sys.argv[4] if len(sys.argv)>4 else 'afu.png'}
lay=[]
for e in L:
    x0,y0,x1,y1=e['px']; m=np.zeros((H,W),bool); m[y0:y1,x0:x1]=True
    if e['img']=='hui.png': m[525:1016,620:930]=False  # 扣走小紙，避免重複
    r=rgba.copy(); r[~m,3]=0
    nm=names.get(e['img'],e['img']); Image.fromarray(r,'RGBA').crop((x0,y0,x1,y1)).save(f'{out}/{nm}')
    d=dict(e); d['img']=nm; lay.append(d)
json.dump(lay,open(f'{out}/layout.json','w'),indent=1)
Image.open('cg_hui_meet_bg.png').save(f'{out}/bg.png')
# check composite
B=Image.open(f'{out}/bg.png').convert('RGBA').resize((W,H)); B.alpha_composite(full); B.convert('RGB').save(f'/tmp/chk_{os.path.basename(out)}.jpg',quality=85)
# alignment check: diff of original vs iso in char areas
print('align mean diff', np.abs(o.astype(int)-a)[~bg].mean())
