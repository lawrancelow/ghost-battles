# 白底去背：由邊界 flood 白色（近白低彩度）＋ 柔邊；保留煙尾（較灰）
import sys, numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage
src, dst = sys.argv[1], sys.argv[2]
thr = int(sys.argv[3]) if len(sys.argv) > 3 else 236
im = Image.open(src).convert('RGB'); a = np.asarray(im).astype(np.int16)
mn = a.min(2); mx = a.max(2)
white = (mn >= thr) & ((mx - mn) <= 14)
lab, n = ndimage.label(white)
edge = set(np.unique(np.concatenate([lab[0], lab[-1], lab[:, 0], lab[:, -1]]))) - {0}
bg = np.isin(lab, list(edge))
bg = ndimage.binary_opening(bg, iterations=1)
bg[:3,:]=True; bg[-3:,:]=True; bg[:,:3]=True; bg[:,-3:]=True
alpha = (~bg).astype(np.float32)
# soft edge: pixels near bg get alpha by darkness
d = ndimage.distance_transform_edt(~bg)
soft = np.clip((255 - mn) / (255 - thr + 1e-6), 0, 1)
alpha = np.where(d <= 2, np.minimum(1, np.maximum(alpha * soft, 0)), alpha)
out = np.dstack([a.astype(np.uint8), (alpha * 255).astype(np.uint8)])
o = Image.fromarray(out, 'RGBA')
m = (alpha*255>8); ys,xs=np.where(m); pad=8
bb=(max(0,xs.min()-pad),max(0,ys.min()-pad),min(o.width,xs.max()+pad+1),min(o.height,ys.max()+pad+1)); o = o.crop(bb)
o.save(dst); print(dst, o.size)
