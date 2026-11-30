# 去淡白描邊：外緣 1px 淺色毛邊去掉；外輪廓帶（距邊 ≤ BAND px）內的淺色紙紋點改成附近的深褐輪廓色
import sys, numpy as np
from PIL import Image
from scipy import ndimage
BAND=7
for p in sys.argv[1:]:
    a=np.asarray(Image.open(p).convert('RGBA')).astype(float)
    al=a[...,3]>20; d=ndimage.distance_transform_edt(al)
    rgb=a[...,:3]; lum=rgb@[0.3,0.59,0.11]
    band=al&(d<=BAND)
    light0=band&(lum>120)
    frac=ndimage.uniform_filter(light0.astype(float),7)
    light=light0&(frac<0.45)   # 只改輪廓帶裡零星的淺色紙紋點，大片淺色（如鬼尾）保留
    good=band&~light
    # 用附近非淺色輪廓像素的顏色填（最近鄰）
    idx=ndimage.distance_transform_edt(~good,return_distances=False,return_indices=True)
    fill=rgb[idx[0],idx[1]]
    rgb2=np.where(light[...,None],fill,rgb)
    alpha=a[...,3].copy()
    alpha[al&(d<=1.0)]*=0.35   # 削最外 1px
    out=np.dstack([rgb2,alpha]).clip(0,255).astype(np.uint8)
    Image.fromarray(out,'RGBA').save(p)
    print(p, int(light.sum()))
