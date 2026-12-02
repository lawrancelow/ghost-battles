#!/usr/bin/env python3
"""標題主掣無字底板（程序組第二期 A 組）：由 btn_cont2（黃牌「加班」木板）抹走「繼續遊戲」四字 → assets/spr/btn_blank2.webp
外語時標題畫面用呢塊板＋程序疊譯文（ui/title/title_view.gd）；繁中／粵語照用原圖。
用法：python3 art_blank.py <btn_cont2 原圖> <輸出 png>（再轉 webp：見 PROG2_A_REPORT）
做法：匾內米白字＋深色描邊做遮罩 → OpenCV inpaint → 借右邊冇字位嘅蠟筆紋理（高頻）鋪返
"""
import cv2, numpy as np, sys
from PIL import Image
src, out = sys.argv[1], sys.argv[2]
im = np.array(Image.open(src).convert('RGBA'))
rgb = im[:,:,:3].copy(); a = im[:,:,3]
h, w = a.shape
hsv = cv2.cvtColor(rgb, cv2.COLOR_RGB2HSV)
x0, x1, y0, y1 = int(w*0.205), int(w*0.925), int(h*0.17), int(h*0.83)
m = np.zeros((h, w), np.uint8)
roi = hsv[y0:y1, x0:x1]
cream = (roi[:,:,2] > 170) & (roi[:,:,1] < 90)
dark = roi[:,:,2] < 70
m[y0:y1, x0:x1] = ((cream | dark) * 255).astype(np.uint8)
m = cv2.dilate(m, np.ones((5,5),np.uint8), iterations=2)
m[:, :x0] = 0; m[:, x1:] = 0; m[:y0] = 0; m[y1:] = 0
res = cv2.inpaint(rgb, m, 7, cv2.INPAINT_TELEA)
# 加返紙筆紋理：用原圖冇字位嘅高頻噪聲
noise = rgb.astype(np.float32) - cv2.GaussianBlur(rgb, (0,0), 2).astype(np.float32)
clean_noise = noise.copy(); 
# 由右邊冇字嘅板面借紋理（循環平鋪）
pat = noise[int(h*0.3):int(h*0.7), int(w*0.86):int(w*0.92)]
ph, pw = pat.shape[:2]
tile = np.tile(pat, (h//ph+2, w//pw+2, 1))[:h, :w]
mm = (cv2.GaussianBlur(m, (0,0), 2) / 255.0)[:,:,None]
res = np.clip(res.astype(np.float32) + tile * mm * 0.9, 0, 255).astype(np.uint8)
outim = np.dstack([res, a])
Image.fromarray(outim).save(out)
Image.fromarray(m).save(out + '.mask.png')
