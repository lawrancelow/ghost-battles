#!/usr/bin/env python3
"""Dato' 金匾（cg_dato_plaque）外語版（程序組第二期 A 組）

原圖「拿督」兩字雕喺匾上（老闆退回咗程序疊字，用美術線 v3 圖）。外語玩家睇唔明，所以出按語言嘅變體圖：
抹走匾面金字（inpaint＋借返木紋）→ 用 Noto Serif CJK Black（SIL OFL）以同一種鎏金浮雕效果寫譯文。
譯文跟語言表 image.5bf6a3ef86「拿督」（glossary 定譯：英 Dato'／日 ダト／韓 다토；簡中同繁中一樣「拿督」，唔使出圖）。
輸出 assets/spr/cg_dato_plaque@<loc>.webp；遊戲 Spr.key_for() 外語時有 <key>@<loc> 就用（core/spr_impl.gd）。
用法：python3 art_dato.py（先跑 build_tables.py）
"""
import os, json, numpy as np, cv2
from PIL import Image, ImageDraw, ImageFont, ImageFilter
from fontTools.ttLib import TTCollection
HERE = os.path.dirname(os.path.abspath(__file__)); GODOT = os.path.abspath(os.path.join(HERE, '..', '..'))
SRC = os.path.join(GODOT, 'assets', 'spr', 'cg_dato_plaque.webp')
NOTO = '/usr/share/fonts/opentype/noto/NotoSerifCJK-Black.ttc'
FACE = {'en': 0, 'ja': 0, 'ko': 1}   # .ttc：JP KR SC TC HK
X0, Y0, X1, Y1 = 474, 499, 728, 626   # 匾面（木）內框，原圖 1024×768

def blank(im):
    """抹走匾面金字（連雕刻陰影）：木紋係橫紋，逐行用同一行冇字嘅木紋補（高頻），顏色深淺跟 inpaint（低頻）"""
    rgb = np.array(im.convert('RGB')); h, w = rgb.shape[:2]
    hsv = cv2.cvtColor(rgb, cv2.COLOR_RGB2HSV)
    m = np.zeros((h, w), np.uint8)
    roi = hsv[Y0:Y1, X0:X1]
    gold = (roi[:, :, 0] > 8) & (roi[:, :, 0] < 42) & (roi[:, :, 1] > 60) & (roi[:, :, 2] > 95)
    m[Y0:Y1, X0:X1] = gold * 255
    m = cv2.dilate(m, np.ones((7, 7), np.uint8), iterations=3)   # 連字邊嘅雕刻陰影
    m[:Y0 + 2] = 0; m[Y1 - 2:] = 0; m[:, :X0 + 2] = 0; m[:, X1 - 2:] = 0
    bx = np.zeros((h, w), bool); bx[Y0:Y0 + 12, 600:660] = True   # 鬚（上方中間偏右）唔好郁
    m[bx & (hsv[:, :, 2] < 95)] = 0
    low = cv2.inpaint(rgb, m, 11, cv2.INPAINT_TELEA).astype(np.float32)
    low = cv2.GaussianBlur(low, (0, 0), 5)
    hf = rgb.astype(np.float32) - cv2.GaussianBlur(rgb.astype(np.float32), (0, 0), 5)
    out = rgb.astype(np.float32).copy()
    rng = np.random.default_rng(7)
    oks = {y: [x for x in range(X0 + 4, X1 - 4) if m[y, x] == 0] for y in range(Y0, Y1)}
    for y in range(Y0, Y1):
        sy = min((yy for yy in oks if len(oks[yy]) >= 80), key=lambda yy: abs(yy - y), default=None)   # 呢行冇字位太少：借最近一行
        if sy is None: continue
        row_ok = oks[sy] if len(oks[y]) < 80 else oks[y]
        if len(oks[y]) < 80: sy2 = sy
        else: sy2 = y
        k = int(rng.integers(len(row_ok)))   # 每行隨機起點，唔好出斜紋
        for x in range(X0, X1):
            if m[y, x]:
                out[y, x] = low[y, x] + hf[sy2, row_ok[k % len(row_ok)]]
                k += 1
    mm = cv2.GaussianBlur(m.astype(np.float32) / 255.0, (0, 0), 1.2)[:, :, None]
    res = rgb.astype(np.float32) * (1 - mm) + out * mm
    return Image.fromarray(np.clip(res, 0, 255).astype(np.uint8))

def emboss(base, text, loc):
    W, H = X1 - X0, Y1 - Y0
    fnt = None
    for sz in range(110, 20, -2):
        f = ImageFont.truetype(NOTO, sz, index=FACE[loc])
        bb = f.getbbox(text)
        if bb[2] - bb[0] <= W * 0.80 and bb[3] - bb[1] <= H * 0.62: fnt = f; break
    bb = fnt.getbbox(text); tw, th = bb[2] - bb[0], bb[3] - bb[1]
    ox = X0 + (W - tw) // 2 - bb[0]; oy = Y0 + (H - th) // 2 - bb[1]
    S = 4   # 超取樣
    big = Image.new('L', (base.width * S, base.height * S), 0)
    fb = ImageFont.truetype(NOTO, fnt.size * S, index=FACE[loc])
    ImageDraw.Draw(big).text((ox * S, oy * S), text, font=fb, fill=255)
    mask = big.resize(base.size, Image.LANCZOS)
    m = np.array(mask).astype(np.float32) / 255.0
    out = np.array(base).astype(np.float32)
    # 陰影（右下、深啡）
    sh = np.roll(np.roll(cv2.GaussianBlur(m, (0, 0), 1.6), 3, 0), 3, 1)
    out = out * (1 - sh[:, :, None] * 0.75) + np.array([40, 14, 8]) * sh[:, :, None] * 0.75
    # 金色漸變（上亮下深）＋左上高光
    ys = np.linspace(0, 1, base.height)[:, None, None]
    g_top = np.array([255, 226, 120]); g_bot = np.array([214, 150, 38])
    rel = np.clip((ys * base.height - (oy + bb[1])) / max(th, 1), 0, 1)
    gold = g_top * (1 - rel) + g_bot * rel
    hi = np.clip(m - np.roll(np.roll(m, 2, 0), 2, 1), 0, 1)
    gold = gold + hi[:, :, None] * 60
    out = out * (1 - m[:, :, None]) + gold * m[:, :, None]
    # 金邊（深金描邊）
    edge = np.clip(cv2.dilate(m, np.ones((3, 3), np.uint8)) - m, 0, 1)
    out = out * (1 - edge[:, :, None] * 0.8) + np.array([120, 70, 18]) * edge[:, :, None] * 0.8
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8))

def main():
    tab = os.path.join(HERE, 'tables')
    idx = json.load(open(os.path.join(tab, 'index.json'), encoding='utf-8'))
    k = idx['zh'].get('拿督')
    src = Image.open(SRC)
    alpha = src.convert('RGBA').split()[3] if src.mode == 'RGBA' else None
    b = blank(src)
    man_p = os.path.join(GODOT, 'assets', 'spr_manifest.json')
    man = json.load(open(man_p, encoding='utf-8'))
    for loc in FACE:
        t = json.load(open(os.path.join(tab, loc + '.json'), encoding='utf-8')).get(k)
        if not t: print('缺譯', loc); continue
        im = emboss(b, t, loc)
        out = os.path.join(GODOT, 'assets', 'spr', 'cg_dato_plaque@%s.webp' % loc)
        im.save(out, 'WEBP', quality=88, method=6)
        man['cg_dato_plaque@' + loc] = 'res://assets/spr/cg_dato_plaque@%s.webp' % loc
        print(loc, t, os.path.getsize(out))
    json.dump(man, open(man_p, 'w', encoding='utf-8'), ensure_ascii=False, separators=(',', ':'))

if __name__ == '__main__':
    main()
