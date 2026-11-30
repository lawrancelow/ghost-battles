#!/usr/bin/env python3
"""按語言切可商用字型子集（Noto CJK SC/JP/KR、Source Sans 3，全部 OFL）→ fonts/l10n/<lang>/<檔>.otf.bin
.otf.bin 唔會被 Godot 匯入；主包唔帶，玩家揀語言先下載（遊戲內 DB.l10n_font）。
用法：mk_fonts.py <godot 目錄> <i18n 根目錄>
"""
import sys, os, json, glob, subprocess, tempfile
from fontTools.ttLib import TTCollection, TTFont
from fontTools import subset
G, R = sys.argv[1], sys.argv[2]
N = "/usr/share/fonts/opentype/noto/"
SS3 = "/usr/share/fonts/truetype/google-fonts/ofl/sourcesans3/SourceSans3[wght].ttf"
FACE = {k: v for k, v in {"ja": 0, "ko": 1, "zh_Hans": 2}.items() if len(sys.argv) < 4 or k in sys.argv[3].split(",")}
FILES = {"sans_r": ("NotoSansCJK-Regular.ttc", 400), "sans_b": ("NotoSansCJK-Bold.ttc", 700), "sans_k": ("NotoSansCJK-Black.ttc", 900),
         "serif_b": ("NotoSerifCJK-Bold.ttc", 700), "serif_k": ("NotoSerifCJK-Black.ttc", 900)}

def rng(a, b): return {chr(c) for c in range(a, b + 1)}
COMMON = rng(0x20, 0x7E) | rng(0xA0, 0x17F) | rng(0x2000, 0x206F) | rng(0x2190, 0x21FF) | rng(0x2460, 0x24FF) | rng(0x25A0, 0x25FF) | rng(0x2600, 0x266F) | rng(0x3000, 0x303F) | rng(0xFF01, 0xFF65) | rng(0xFFE0, 0xFFEE) | rng(0x2150, 0x218F)

def pilot_chars(code):
    s = set()
    for p in glob.glob(os.path.join(R, code, "pilot", "*.md")) + glob.glob(os.path.join(R, code, "*.md")):
        s |= set(open(p, encoding="utf-8").read())
    return s

def han(s): return {c for c in s if 0x3400 <= ord(c) <= 0x9FFF or 0xF900 <= ord(c) <= 0xFAFF}

def charset(lang):
    s = set(COMMON)
    tbl = os.path.join(G, "data/i18n/%s.json" % lang)
    if os.path.exists(tbl): s |= set(open(tbl, encoding="utf-8").read())
    if lang == "zh_Hans":
        s |= pilot_chars("zh_hans")
        for p in glob.glob(os.path.join(R, "source", "strings_*.json")):
            for e in json.load(open(p, encoding="utf-8")).get("items", []):
                s |= set(e.get("zh_hans_draft") or "")
    elif lang == "ja":
        s |= pilot_chars("ja") | rng(0x3040, 0x30FF) | rng(0x31F0, 0x31FF) | rng(0xFF65, 0xFF9F)
        for c in range(0x4E00, 0x9FA0):   # JIS 第一水準漢字（Shift_JIS 0x889F–0x9872，常用字全包）；第二水準靠語言表實際用字補
            try:
                b = chr(c).encode("shift_jis")
                if 0x889F <= (b[0] << 8 | b[1]) <= 0x9872: s.add(chr(c))
            except Exception: pass
    elif lang == "ko":
        s |= pilot_chars("ko") | rng(0x3130, 0x318F)
        for c in range(0xAC00, 0xD7A4):   # KS X 1001 常用 2350 個韓文音節
            try:
                b = chr(c).encode("euc_kr")
                if len(b) == 2 and b[0] >= 0xB0 and b[1] >= 0xA1: s.add(chr(c))   # 只要 KS X 1001 本體（唔要 CP949 擴充）
            except Exception: pass
        s |= {c for c in pilot_chars("ko") if 0xAC00 <= ord(c) <= 0xD7A3}
    return s

def sub(src_font, chars, out):
    opt = subset.Options(); opt.layout_features = ["*"]; opt.name_IDs = ["*"]; opt.notdef_outline = True; opt.glyph_names = False
    opt.drop_tables += ["DSIG"]
    ss = subset.Subsetter(opt); ss.populate(unicodes=[ord(c) for c in chars]); ss.subset(src_font)
    src_font.save(out)

def main():
    rep = {}
    for lang, face in FACE.items():
        d = os.path.join(G, "fonts/l10n", lang); os.makedirs(d, exist_ok=True)
        cs = charset(lang); rep[lang] = {"chars": len(cs)}
        for k, (ttc, _w) in FILES.items():
            f = TTCollection(N + ttc).fonts[face]
            out = os.path.join(d, k + ".otf.bin"); sub(f, cs, out)
            rep[lang][k] = os.path.getsize(out)
    # 英文：Source Sans 3 按字重定格，再切子集（拉丁＋標點）
    from fontTools.varLib import instancer
    d = os.path.join(G, "fonts/l10n/en"); os.makedirs(d, exist_ok=True)
    cs = COMMON | set(open(os.path.join(G, "data/i18n/en.json"), encoding="utf-8").read())
    cs = {c for c in cs if ord(c) < 0x3000}
    rep["en"] = {"chars": len(cs)}
    for k, w in [("sans_r", 400), ("sans_b", 700), ("sans_k", 900)]:
        vf = TTFont(SS3); f = instancer.instantiateVariableFont(vf, {"wght": w})
        out = os.path.join(d, k + ".otf.bin"); sub(f, cs, out); rep["en"][k] = os.path.getsize(out)
    print(json.dumps(rep, indent=1))
main()
