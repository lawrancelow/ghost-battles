#!/usr/bin/env python3
"""韓文第三批 part2 組裝＋核對。
python3 check_p2.py build  # 由 tr_*.txt（idx|譯文）組出 story_p2.json 再核對
python3 check_p2.py        # 只核對
"""
import json, re, sys, glob, os, collections
BASE = os.path.dirname(os.path.abspath(__file__))
I18N = '/home/claude/ghost-battles/i18n'
IN = f'{I18N}/batch3/in_2.json'
OUT = f'{I18N}/ko/batch3/story_p2.json'
src = json.load(open(IN, encoding='utf-8'))
KEEP = {'internal_cmp', 'dict_key'}

def build():
    tr = {}
    for f in sorted(glob.glob(os.path.join(BASE, 'tr_*.txt'))):
        for ln in open(f, encoding='utf-8'):
            ln = ln.rstrip('\n')
            if not ln.strip(): continue
            i, t = ln.split('|', 1)
            i = int(i)
            if i in tr: sys.exit(f'重覆 index {i}（{f}）')
            tr[i] = t.replace('\\n', '\n')
    out = {}
    for i, x in enumerate(src):
        if set(x['flags']) & KEEP:
            out[x['key']] = x['zh']   # 內部鍵照原文留低
        elif i in tr:
            out[x['key']] = tr[i]
    json.dump(out, open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(f'已組出 {len(out)} 條 → {OUT}；未譯 index：{[i for i,x in enumerate(src) if x["key"] not in out][:30]}')

PRINTF = re.compile(r'%(?:\d+\$)?[sd]')
NAMED = re.compile(r'\{[^{}\s]+\}')
TAG = re.compile(r'\[/?[a-z_]+(?:=[^\]]*)?\]')
HAN = re.compile(r'[一-鿿㐀-䶿]')
OPEN_PAREN = re.compile(r'[（(]')

def check():
    ko = json.load(open(OUT, encoding='utf-8'))
    keys = [x['key'] for x in src]
    probs = collections.defaultdict(list)
    missing = [k for k in keys if k not in ko]
    extra = [k for k in ko if k not in set(keys)]
    empty = [k for k in keys if k in ko and not str(ko[k]).strip()]
    for i, x in enumerate(src):
        k, zh = x['key'], x['zh']
        t = ko.get(k)
        if t is None: continue
        keep = bool(set(x['flags']) & KEEP)
        if PRINTF.findall(zh) != PRINTF.findall(t): probs['%s/%d 不一致（含次序）'].append(i)
        if sorted(NAMED.findall(zh)) != sorted(NAMED.findall(t)): probs['{x} 具名佔位符不一致'].append(i)
        if TAG.findall(zh) != TAG.findall(t): probs['[tag] 不一致'].append(i)
        if zh.count('\n') != t.count('\n') or zh.count('\\n') != t.count('\\n'): probs['\\n 行數不一致'].append(i)
        tp = t.replace('(聻)', '')
        # 408/414/417：審稿按 DECISIONS 24/30 刪走 lore 開發備註（括號），預期唔同
        if i not in (408, 414, 417) and len(OPEN_PAREN.findall(zh)) != len(OPEN_PAREN.findall(tp)): probs['括號／舞台指示組數不一致'].append(i)
        if not keep:
            han = [c for c in HAN.findall(NAMED.sub('', t)) if c != '聻']
            if han: probs['殘留漢字'].append(f'{i}:{"".join(han)}')
            if t == zh and HAN.search(zh): probs['同原文（未譯）'].append(i)
        if t != t.strip() or '  ' in t: probs['首尾空格／雙空格'].append(i)
    print(f'- 原文條數：{len(src)}（唯一 key {len(set(keys))}）')
    print(f'- 譯文條數：{len(ko)}')
    print(f'- 漏譯：{len(missing)}　多出：{len(extra)}　空值：{len(empty)}')
    for n in ['%s/%d 不一致（含次序）', '{x} 具名佔位符不一致', '[tag] 不一致', '\\n 行數不一致',
              '括號／舞台指示組數不一致', '殘留漢字', '同原文（未譯）', '首尾空格／雙空格']:
        v = probs.get(n, [])
        print(f'- {n}：{len(v)}' + (f'　{v[:20]}' if v else ''))
    kept = [i for i, x in enumerate(src) if set(x['flags']) & KEEP]
    print(f'- 內部鍵照原文留低：{len(kept)} 條 {kept}')
    ok = not (missing or extra or empty or any(probs.values()))
    print('結論：' + ('PASS' if ok else 'FAIL'))

if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'build': build()
    check()
