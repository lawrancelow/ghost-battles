from PIL import Image, ImageDraw, ImageFont
import shutil, sys
exec(open('mkprev.py').read().split('# standees')[0])   # 共用 f/fit/chk/save/BG
R='/home/claude/meeting/vil2/review/img/'
def av(k,s=1.0):
    a=Image.open(f'cut_{k}_s.png').convert('RGBA'); return a if s==1 else a.resize((int(384*s),int(440*s)),Image.LANCZOS)
# 圓框圓心在頭像圖 (192,248)，半徑 64
def put(c,k,s,cx,cy):  # 讓圓心落在 (cx,cy)
    a=av(k,s); c.alpha_composite(a,(int(cx-192*s),int(cy-248*s)))
if 'avatar' in sys.argv:
    keys=['hui_b','hui_smirk','hui_sell','hui_disgust','hui_awk','hui_money','hui_pity']
    zh=['B 原款','奸笑','推銷','嫌棄','尷尬','見錢','扮可憐']
    c=Image.new('RGBA',(1200,900),BG+(255,)); d=ImageDraw.Draw(c)
    for i,k in enumerate(keys):
        cx=95+i*168; put(c,k,1.05,cx,175); d.text((cx-60,255),f'{zh[i]}',font=f(20),fill=(240,200,110))
    # 提示條（頭像圓框坐在條內，頭頂衝出條外）
    d.rounded_rectangle((40,400,760,480),18,fill=(20,14,28,240),outline=(214,164,58),width=3)
    put(c,'hui_money',0.62,95,440)
    d.text((150,410),'紙紮輝',font=f(24),fill=(240,200,110)); d.text((150,442),'收貨！包你賣到好價錢～',font=f(22),fill=(235,230,220))
    # 對白框
    d.rounded_rectangle((40,590,1160,860),22,fill=(28,20,36,245),outline=(214,164,58),width=4)
    put(c,'hui_smirk',1.55,165,690)
    d.rounded_rectangle((290,608,430,646),10,fill=(120,40,40)); d.text((308,610),'紙紮輝',font=f(24),fill=(255,230,180))
    y=665
    for ln in ['哎呀，又係你阿媽買嘅嗰隻紙公仔？','嘖，做工咁粗，收你兩個冥幣算俾面啦。']:
        d.text((300,y),ln,font=f(28),fill=(240,235,225)); y+=48
    d.text((800,410),'頭頂、兩側出框；身在框內',font=f(20),fill=(180,170,190))
    save(c,'r11_hui_avatar')
if 'cg' in sys.argv:
    for k,src,lay in [('m','raw/cg_hui_meet_v2.png','cg_layers/cg_hui_meet'),('f','raw/cg_hui_meet_f_v2.png','cg_layers/cg_hui_meet_f')]:
        try: im=Image.open(src).convert('RGBA')
        except FileNotFoundError: continue
        c=Image.new('RGBA',(1200,1080),BG+(255,)); d=ImageDraw.Draw(c)
        c.alpha_composite(fit(im,1200,900),(0,0))
        old=fit(Image.open(src.replace('_v2','_v1')).convert('RGBA'),300,170); c.alpha_composite(old,(20,905))
        d.text((330,910),'← 舊版（獠牙、瘦）',font=f(20),fill=(200,190,170))
        h=Image.open(f'{lay}/hui.png').convert('RGBA'); cb=chk(220,170,s=12); th=fit(h,210,165); cb.alpha_composite(th,((220-th.width)//2,(170-th.height)//2)); c.alpha_composite(cb,(960,905))
        d.text((760,910),'新輝哥層（去背）→',font=f(20),fill=(200,190,170))
        save(c,f'r11_hui_cg_v2_{k}')
if 'rig' in sys.argv:
    shutil.copy('parts/b/rig_preview.gif',R+'r11_hui_rig.gif'); shutil.copy('parts/b/rig_preview.gif','preview/r11_hui_rig.gif')
print('ok')
