# 出框頭像：畫布 384×440，圓框固定（圓心 192,248，R 64，同 kpi_boss_chen_s 圓大小），頭頂／頭側超出圓框
import sys, numpy as np
from PIL import Image, ImageDraw
W, H = 384, 440
CX, CY, R = 192, 248, 64
def avatar(src, dst, sc_w=2.55, head_out=42, neck=-0.25):
    b = Image.open(src).convert('RGBA'); b = b.crop(b.getbbox())
    sc = (sc_w*R)/b.width; b = b.resize((int(b.width*sc), int(b.height*sc)), Image.LANCZOS)
    out = Image.new('RGBA', (W, H), (0,0,0,0))
    disc = Image.new('RGBA', (W, H), (0,0,0,0)); d = ImageDraw.Draw(disc)
    for i in range(R, 0, -1):
        t = i/R; d.ellipse((CX-i, CY-i, CX+i, CY+i), fill=(int(70+30*t), int(40+20*t), int(90+30*t), 255))
    out.alpha_composite(disc)
    bx = CX - b.width//2; by = (CY - R - head_out)   # 頭頂超出圓框 head_out px
    layer = Image.new('RGBA', (W, H), (0,0,0,0)); layer.alpha_composite(b, (bx, by))
    la = np.asarray(layer)
    # 圓內（身體）
    m = Image.new('L', (W, H), 0); ImageDraw.Draw(m).ellipse((CX-R+3, CY-R+3, CX+R-3, CY+R-3), fill=255)
    a1 = la.copy(); a1[...,3] = (a1[...,3].astype(int)*np.asarray(m)//255).astype(np.uint8)
    out.alpha_composite(Image.fromarray(a1))
    ring = Image.new('RGBA', (W, H), (0,0,0,0)); rd = ImageDraw.Draw(ring)
    rd.ellipse((CX-R, CY-R, CX+R, CY+R), outline=(214,164,58,255), width=5)
    rd.ellipse((CX-R-3, CY-R-3, CX+R+3, CY+R+3), outline=(90,50,30,255), width=2)
    out.alpha_composite(ring)
    # 出框：圓心以上 0.15R 嘅頭部（連頭側）畫喺框之上；肩膊以下仍喺框內
    top = Image.new('L', (W, H), 0); td = ImageDraw.Draw(top)
    td.rectangle((0, 0, W, CY-int(R*0.25)), fill=255); td.rectangle((CX-R-34, 0, CX+R+34, CY+int(R*0.12)), fill=255)   # 頭頂全部出框；頭側（耳、腮）出框到頸位，手唔出
    a2 = la.copy(); a2[...,3] = (a2[...,3].astype(int)*np.asarray(top)//255).astype(np.uint8)
    out.alpha_composite(Image.fromarray(a2))
    out.save(dst)
    return out.getbbox()
if __name__ == '__main__':
    for k in sys.argv[1:]:
        print(k, avatar(f'cut_{k}_bust.png', f'cut_{k}_s2.png'))
