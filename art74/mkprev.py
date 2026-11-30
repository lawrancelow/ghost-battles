from PIL import Image, ImageDraw, ImageFont
F='/usr/share/fonts/opentype/noto/NotoSansCJK-Bold.ttc'
f=lambda s:ImageFont.truetype(F,s,index=2)  # HK? index guess
BG=(38,28,48)
def fit(im,w,h):
    im=im.copy(); im.thumbnail((w,h),Image.LANCZOS); return im
def chk(W,H,c1=(70,60,80),c2=(90,80,100),s=24):
    im=Image.new('RGB',(W,H),c1); d=ImageDraw.Draw(im)
    for y in range(0,H,s):
        for x in range(0,W,s):
            if (x//s+y//s)%2: d.rectangle((x,y,x+s-1,y+s-1),fill=c2)
    return im.convert('RGBA')
def save(im,n): im.convert('RGB').save(f'/home/claude/meeting/vil2/review/img/{n}.jpg',quality=86); im.convert('RGB').save(f'preview/{n}.jpg',quality=86)
# standees
for k,s in [('a','cut_hui_full_a.png'),('b','cut_hui_full_b.png')]:
    c=chk(1000,800); st=Image.open(s)
    big=fit(st,600,760); c.alpha_composite(big,(40,20))
    # in-scene small, dark bg
    d=ImageDraw.Draw(c); d.rectangle((680,20,980,780),fill=(30,22,40,255))
    sm=fit(st,260,520); c.alpha_composite(sm,(830-sm.width//2,760-sm.height))
    d.text((690,30),'劇情立繪示意',font=f(22),fill=(230,220,200))
    save(c,f'r11_hui_stand_{k}')
# avatars + toast + dialog
def avprev(keys,name,lines):
    c=Image.new('RGBA',(1000,760),BG+(255,)); d=ImageDraw.Draw(c)
    for i,k in enumerate(keys):
        a=Image.open(f'cut_{k}_s.png'); c.alpha_composite(a,(20+i*330,-40))
        d.text((150+i*330,300),k,font=f(20),fill=(200,190,170))
    # toast
    d.rounded_rectangle((40,350,640,430),18,fill=(20,14,28,235),outline=(214,164,58),width=3)
    a=Image.open(f'cut_{keys[0]}_s.png').resize((150,150)); c.alpha_composite(a,(20,315))
    d.text((165,362),'紙紮輝',font=f(24),fill=(240,200,110)); d.text((165,394),lines[0],font=f(22),fill=(235,230,220))
    # dialog box
    d.rounded_rectangle((40,470,960,730),22,fill=(28,20,36,245),outline=(214,164,58),width=4)
    a=Image.open(f'cut_{keys[-1] if len(keys)>1 else keys[0]}_s.png').resize((260,260)); c.alpha_composite(a,(30,430))
    d.rounded_rectangle((280,488,420,526),10,fill=(120,40,40)); d.text((298,490),'紙紮輝',font=f(24),fill=(255,230,180))
    y=545
    for ln in lines[1:]:
        d.text((290,y),ln,font=f(26),fill=(240,235,225)); y+=44
    return c
save(avprev(['hui_a','hui_b'],'',["收貨！包你賣到好價錢～","哎呀，又係你阿媽買嘅嗰隻紙公仔？","嘖，做工咁粗，收你兩個冥幣算俾面啦。"]),'r11_hui_avatar')
# expressions grid
keys=['hui_smirk','hui_sell','hui_disgust','hui_awk','hui_money','hui_pity']
zh=['奸笑','推銷','嫌棄','尷尬','見錢','扮可憐']
c=Image.new('RGBA',(1200,820),BG+(255,)); d=ImageDraw.Draw(c)
for i,k in enumerate(keys):
    x=(i%3)*400; y=(i//3)*410
    b=fit(Image.open(f'cut_{k}_bust.png'),250,300); c.alpha_composite(b,(x+15,y+40+300-b.height))
    a=Image.open(f'cut_{k}_s.png').resize((200,200)); c.alpha_composite(a,(x+210,y+120))
    d.text((x+20,y+8),f'{k}  {zh[i]}',font=f(24),fill=(240,200,110))
save(c,'r11_hui_expr')
# CGs
for k,src in [('m','raw/cg_hui_meet_v1.png'),('f','raw/cg_hui_meet_f_v1.png')]:
    save(fit(Image.open(src).convert('RGBA'),1200,900),f'r11_hui_cg_{k}')
# layers breakdown
for k,d0,af in [('m','cg_layers/cg_hui_meet','afu.png'),('f','cg_layers/cg_hui_meet_f','afuf.png')]:
    c=Image.new('RGBA',(1400,560),BG+(255,)); d=ImageDraw.Draw(c)
    parts=[('bg.png','背景'),(af,'主角'),('xiaozhi.png','小紙'),('hui.png','輝哥＋煙')]
    for i,(p,t) in enumerate(parts):
        im=Image.open(f'{d0}/{p}').convert('RGBA'); cb=chk(330,470,s=16); th=fit(im,320,460)
        cb.alpha_composite(th,((330-th.width)//2,(470-th.height)//2)); c.alpha_composite(cb,(15+i*345,60))
        d.text((25+i*345,15),f'{p}  {t}',font=f(22),fill=(240,200,110))
    save(c,f'r11_hui_layers_{k}')
print('done')
