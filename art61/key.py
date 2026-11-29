# 綠幕去背：#00FF00 → 透明，邊緣去綠溢色，裁到內容
import sys, numpy as np
from PIL import Image, ImageFilter
def key(src, dst, pad=8):
    im = np.asarray(Image.open(src).convert('RGB')).astype(np.float32)
    r, g, b = im[..., 0], im[..., 1], im[..., 2]
    # 綠度：g 比 r、b 嘅較大者高幾多
    gx = g - np.maximum(r, b)
    a = 1.0 - np.clip((gx - 40) / 90.0, 0, 1)        # gx<40 全不透明；>130 全透明
    # 去溢色：g 唔高過 max(r,b)+少少
    g2 = np.minimum(g, np.maximum(r, b) + 10)
    out = np.dstack([r, g2, b, a * 255]).clip(0, 255).astype(np.uint8)
    o = Image.fromarray(out, 'RGBA')
    al = o.split()[3].filter(ImageFilter.MinFilter(3))  # 收邊 1px 去綠邊
    o.putalpha(al)
    bb = o.getbbox()
    if bb:
        x0, y0, x1, y1 = bb; o = o.crop((max(0, x0 - pad), max(0, y0 - pad), min(o.width, x1 + pad), min(o.height, y1 + pad)))
    o.save(dst); print(dst, o.size)
if __name__ == '__main__':
    key(sys.argv[1], sys.argv[2])
