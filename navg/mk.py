import numpy as np, json, sys
from PIL import Image
import colorsys
FR={1:(19,165,494,612),2:(200,166,674,612)}
def on_ver(src,dst,FRV):
    im=Image.open(src).convert('RGBA'); a=np.asarray(im).astype(np.float32)/255
    rgb=a[...,:3]; mx=rgb.max(-1); mn=rgb.min(-1); d=mx-mn+1e-6
    r,g,b=rgb[...,0],rgb[...,1],rgb[...,2]
    h=np.where(mx==r,((g-b)/d)%6,np.where(mx==g,(b-r)/d+2,(r-g)/d+4))*60
    s=d/(mx+1e-6); v=mx
    gx=(g-np.maximum(r,b))*255
    W=np.clip((gx-1)/7.0,0,1)
    x0,y0,x1,y1=FRV; yy,xx=np.mgrid[0:a.shape[0],0:a.shape[1]]
    W=W*((xx>x0+4)&(xx<x1-4)&(yy>y0+4)&(yy<y1-4))
    from PIL import ImageFilter
    W=np.asarray(Image.fromarray((W*255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(5))).astype(np.float32)/255
    W=np.clip(W*1.25,0,1)
    green=np.zeros_like(W,bool)
    bronze=(h>=15)&(h<=55)&(s>0.25)
    h2=np.where(green,8.0,h); s2=np.where(green,np.clip(s*1.6,0,0.85),s); v2=np.where(green,np.clip(v*1.55,0,1),v)
    v2=np.where(bronze,np.clip(v*1.18,0,1),v2); s2=np.where(bronze,np.clip(s*1.05,0,1),s2)
    # hsv->rgb
    c=v2*s2; x=c*(1-np.abs((h2/60)%2-1)); m=v2-c
    i=(h2//60).astype(int)%6
    R=np.choose(i,[c,x,0*c,0*c,x,c]); G=np.choose(i,[x,c,c,x,0*c,0*c]); B=np.choose(i,[0*c,0*c,x,c,c,x])
    out=np.dstack([R+m,G+m,B+m,a[...,3]])
    L=0.3*r+0.59*g+0.11*b
    tint=np.dstack([np.clip(L*3.0,0,1),np.clip(L*1.35,0,1),np.clip(L*0.8,0,1)])
    out[...,:3]=out[...,:3]*(1-W[...,None])+tint*W[...,None]
    Image.fromarray((out*255).clip(0,255).astype(np.uint8),'RGBA').save(dst)
def export(v,outdir):
    x0,y0,x1,y1=FR[v]; k=207.0/(x1-x0)
    for suf,src in [('',f'cut_v{v}.png'),('_on',f'cut_v{v}_on.png')]:
        im=Image.open(src); im=im.crop((0,0,im.width,y1+3)); im=im.resize((round(im.width*k),round(im.height*k)),Image.LANCZOS)
        im.save(f'{outdir}/nav_ghost{suf}.webp',lossless=False,quality=92)
    W,H=Image.open(f'cut_v{v}.png').size
    print(json.dumps({'frame':[x0/W,y0/H,(x1-x0)/W,(y1-y0)/H]}))
if __name__=='__main__':
    v=int(sys.argv[1]); on_ver(f'cut_v{v}.png',f'cut_v{v}_on.png',FR[v])
    import os; os.makedirs(f'v{v}',exist_ok=True); export(v,f'v{v}')
