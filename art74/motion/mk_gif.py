import math, random
from PIL import Image, ImageDraw, ImageFilter
random.seed(3)
H=Image.open('/home/claude/meeting/art74/cut_hui_full_b.png').convert('RGBA')
def place(canvas,img,cx,by,sc,sy=1.0,alpha=1.0,rot=0):
    w,h=int(img.width*sc),int(img.height*sc*sy)
    im=img.resize((w,h),Image.LANCZOS)
    if rot: im=im.rotate(rot,resample=Image.BICUBIC,expand=True)
    if alpha<1:
        a=im.split()[3].point(lambda v:int(v*alpha)); im.putalpha(a)
    canvas.alpha_composite(im,(int(cx-im.width/2),int(by-im.height)))
def smoke(canvas,cx,cy,t,n=26,R=150,seed=1):
    rnd=random.Random(seed); lay=Image.new('RGBA',canvas.size,(0,0,0,0)); d=ImageDraw.Draw(lay)
    for i in range(n):
        ang=rnd.uniform(0,6.283); sp=rnd.uniform(0.4,1.0); r0=rnd.uniform(18,40)
        rr=R*sp*min(1,t*1.6); x=cx+math.cos(ang)*rr; y=cy+math.sin(ang)*rr*0.7-t*60*sp
        a=int(200*max(0,1-t)**1.2); r=r0*(1+t*1.5)
        g=rnd.randint(200,235); d.ellipse((x-r,y-r,x+r,y+r),fill=(g,g-8,g+6,a))
        if i%3==0:  # 紙灰碎片
            px=x+rnd.uniform(-30,30); py=y+rnd.uniform(-30,30)+t*40
            d.polygon([(px,py),(px+10,py+3),(px+6,py+10)],fill=(200,170,90,a))
    canvas.alpha_composite(lay.filter(ImageFilter.GaussianBlur(3)))
W,Hh=420,560; frames=[]
# idle 2.4s @ 12fps
for f in range(29):
    t=f/29; c=Image.new('RGBA',(W,Hh),(46,34,58,255))
    fl=math.sin(t*6.283)*6; br=1+0.015*math.sin(t*6.283*2)
    place(c,H,W/2,Hh-20+fl,0.36,br,1.0,math.sin(t*6.283)*1.2)
    frames.append(c.convert('P',palette=Image.ADAPTIVE))
frames[0].save('/home/claude/meeting/art74/motion/hui_idle.gif',save_all=True,append_images=frames[1:],duration=83,loop=0,disposal=2)
# appear 1.6s then idle 1s
fr=[]
for f in range(32):
    t=f/20; c=Image.new('RGBA',(W,Hh),(46,34,58,255))
    if t<0.25: pass
    else:
        k=min(1,(t-0.25)/0.45); ease=1-(1-k)**3; sc=0.36*(0.55+0.45*ease+0.06*math.sin(k*3.14)); 
        place(c,H,W/2,Hh-20,sc,1.0,min(1,k*1.5))
    smoke(c,W/2,Hh*0.62,min(1,t/1.1),seed=7)
    fr.append(c.convert('P',palette=Image.ADAPTIVE))
fr[0].save('/home/claude/meeting/art74/motion/hui_appear.gif',save_all=True,append_images=fr[1:],duration=60,loop=0,disposal=2)
print('ok')
