#!/usr/bin/env python3
"""多語言字型子集（程序組第一期）。全部係 Noto Sans/Serif CJK（SIL OFL 1.1，可商用）。

用法：python3 build_fonts.py [--godot <godot 目錄>] [--noto <Noto CJK .ttc 目錄>]
先跑 build_tables.py（要用 report/charset_<loc>.txt）。
輸出 fonts/i18n/<loc>/<角色>.woff2（loc＝zh_Hans／ja／ko；角色同現有繁中字型一樣五個：sans_r／sans_b／sans_k／serif_b／serif_k），
另外 fonts/i18n/latin/<角色>.woff2（英文主字型：ASCII＋“” ‘’ é ō — 等，缺字退繁中）、fonts/i18n/langnames/<角色>.woff2（設置面板六個語言名用字；繁中字型後備）。
WOFF2（Godot 4.3 直接匯入）比 OTF 細約三成；匯入後 .fontdata 照樣保持壓縮。
"""
import os, sys, json
from fontTools.ttLib import TTCollection
from fontTools import subset

HERE = os.path.dirname(os.path.abspath(__file__))
def arg(n, d=None):
    return sys.argv[sys.argv.index(n) + 1] if n in sys.argv else d
GODOT = os.path.abspath(arg('--godot', os.path.join(HERE, '..', '..')))
NOTO = arg('--noto', '/usr/share/fonts/opentype/noto')
REP = os.path.join(HERE, 'report')
OUT = os.path.join(GODOT, 'fonts', 'i18n')

REGION = {'ja': 0, 'ko': 1, 'zh_Hans': 2}   # .ttc 入面次序：JP KR SC TC HK
ROLES = {'sans_r': 'NotoSansCJK-Regular.ttc', 'sans_b': 'NotoSansCJK-Bold.ttc', 'sans_k': 'NotoSansCJK-Black.ttc',
         'serif_b': 'NotoSerifCJK-Bold.ttc', 'serif_k': 'NotoSerifCJK-Black.ttc'}
LANG_NAMES = '简体中文繁體中文粵語English日本語한국어'
BASE = ''.join(chr(c) for c in range(0x20, 0x7f)) + LANG_NAMES + '　、。，．！？：；（）「」『』【】《》〈〉〔〕…—–‘’“”·・ー～〜％＋－／＝｜♪★☆●○◎■□▲△▼▽◆◇←→↑↓×÷°'
LATIN = ''.join(chr(c) for c in list(range(0xa0, 0x180)) + list(range(0x2010, 0x2028))) + '™€'


def sub(ttc, idx, text, out):
    f = TTCollection(os.path.join(NOTO, ttc)).fonts[idx]
    o = subset.Options(); o.hinting = False; o.notdef_outline = True; o.name_IDs = ['*']; o.ignore_missing_unicodes = True
    s = subset.Subsetter(o); s.populate(text=text); s.subset(f)
    f.flavor = 'woff2'
    os.makedirs(os.path.dirname(out), exist_ok=True)
    f.save(out)
    n = len(f.getBestCmap())
    return os.path.getsize(out), n


def main():
    sizes = {}
    for loc, idx in REGION.items():
        cs = open(os.path.join(REP, 'charset_%s.txt' % loc), encoding='utf-8').read()
        text = ''.join(sorted(set(cs + BASE)))
        for role, ttc in ROLES.items():
            p = os.path.join(OUT, loc, role + '.woff2')
            sizes[os.path.relpath(p, GODOT)] = sub(ttc, idx, text, p)
    # 英文：拉丁補字（取日本地區版：“”‘’ 係比例寬，唔係全形）
    en = open(os.path.join(REP, 'charset_en.txt'), encoding='utf-8').read()
    lt = ''.join(sorted(set(c for c in en + LATIN + BASE[:95] if 0x20 <= ord(c) < 0x2e80)))   # 英文主字型：ASCII＋拉丁補字＋標點
    for role, ttc in ROLES.items():
        p = os.path.join(OUT, 'latin', role + '.woff2')
        sizes[os.path.relpath(p, GODOT)] = sub(ttc, 0, lt, p)
    for role, ttc in ROLES.items():   # 每個粗幼一份，設置面板粗體掣都唔會變幼
        p = os.path.join(OUT, 'langnames', role + '.woff2')
        sizes[os.path.relpath(p, GODOT)] = sub(ttc, 1, LANG_NAMES, p)
    tot = 0
    for k, (b, n) in sorted(sizes.items()):
        print('%-34s %9d bytes  %5d 字' % (k, b, n)); tot += b
    print('合共 %d bytes（%.2f MB）' % (tot, tot / 1048576))
    json.dump({k: {'bytes': b, 'glyphs_cmap': n} for k, (b, n) in sizes.items()}, open(os.path.join(REP, 'fonts.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
