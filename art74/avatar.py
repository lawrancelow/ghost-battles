import sys, numpy as np
from PIL import Image, ImageDraw, ImageFilter
def avatar(src, dst, S=384):
    b = Image.open(src).convert('RGBA')
    cx, cy, R = S//2, S//2, int(S*0.167)  # 對齊 kpi_boss_chen_s：圓心(192,192) R≈64
    # scale bust: width -> 2.05R
    sc = (2.3*R)/b.width; b = b.resize((int(b.width*sc), int(b.height*sc)), Image.LANCZOS)
    out = Image.new('RGBA', (S, S), (0,0,0,0))
    # disc
    disc = Image.new('RGBA', (S, S), (0,0,0,0)); d = ImageDraw.Draw(disc)
    for i in range(R, 0, -1):
        t = i/R; col = (int(70+30*t), int(40+20*t), int(90+30*t), 255)
        d.ellipse((cx-i, cy-i, cx+i, cy+i), fill=col)
    out.alpha_composite(disc)
    # bust placed so bottom of bust at circle bottom
    bx = cx - b.width//2; by = cy + R - b.height + int(b.height*0.10)
    layer = Image.new('RGBA', (S, S), (0,0,0,0)); layer.alpha_composite(b, (bx, by))
    m = Image.new('L', (S, S), 0); md = ImageDraw.Draw(m)
    md.ellipse((cx-R+3, cy-R+3, cx+R-3, cy+R-3), fill=255); md.rectangle((0, 0, S, cy-int(R*0.35)), fill=255)
    la = np.asarray(layer).copy(); la[...,3] = (la[...,3].astype(int)*np.asarray(m)//255).astype(np.uint8)
    out.alpha_composite(Image.fromarray(la))
    # gold ring (only lower part visible over bust? draw full ring under head: draw ring then re-composite head part above ring top half)
    ring = Image.new('RGBA', (S, S), (0,0,0,0)); rd = ImageDraw.Draw(ring)
    rd.ellipse((cx-R, cy-R, cx+R, cy+R), outline=(214,164,58,255), width=5)
    rd.ellipse((cx-R-3, cy-R-3, cx+R+3, cy+R+3), outline=(90,50,30,255), width=2)
    out.alpha_composite(ring)
    # head over ring top half
    top = Image.new('L', (S, S), 0); ImageDraw.Draw(top).rectangle((0, 0, S, cy-int(R*0.35)), fill=255)
    la2 = np.asarray(layer).copy(); la2[...,3] = (la2[...,3].astype(int)*np.asarray(top)//255).astype(np.uint8)
    out.alpha_composite(Image.fromarray(la2))
    out.save(dst)
for k in sys.argv[1:]:
    avatar(f'cut_{k}_bust.png', f'cut_{k}_s.png')
