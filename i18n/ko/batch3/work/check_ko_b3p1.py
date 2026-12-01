#!/usr/bin/env python3
"""韓文第三批 part 1（story_p1.json）組裝＋核對。
用法：python3 check_ko_b3p1.py build   # 由 p1_*.tsv 組出 story_p1.json，再核對
      python3 check_ko_b3p1.py         # 只核對
dict_key／internal_cmp：照 BRIEF 原文照留（輸出中文），唔計殘留漢字。
核對：條數、漏譯、多出、空值、%s/%d 次序、{x}、[tag]、\\n 行數、括號組數、
殘留漢字（容許注音「聻」）、首尾空格、同場景兩角色同句。
"""
import json, re, sys, glob, os, collections

BASE = os.path.dirname(os.path.abspath(__file__))
I18N = os.path.abspath(os.path.join(BASE, '..', '..', '..'))
IN = os.path.join(I18N, 'batch3', 'in_1.json')
OUT = os.path.join(I18N, 'ko', 'batch3', 'story_p1.json')
src = json.load(open(IN, encoding='utf-8'))
KEEP = {'dict_key', 'internal_cmp'}

def keep(x):
    return bool(KEEP & set(x.get('flags') or []))

def build():
    tr = {}
    for f in sorted(glob.glob(os.path.join(BASE, 'p1_*.tsv'))):
        for ln in open(f, encoding='utf-8'):
            ln = ln.rstrip('\n')
            if not ln.strip():
                continue
            i, t = ln.split('\t', 1)
            i = int(i)
            if i in tr:
                sys.exit(f'重覆 index {i}（{f}）')
            tr[i] = t.replace('\\n', '\n')
    out = {}
    for i, x in enumerate(src):
        if keep(x):
            out[x['key']] = x['zh']
        elif i in tr:
            out[x['key']] = tr[i]
    json.dump(out, open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(f'已組出 {len(out)} 條 → {OUT}')

PRINTF = re.compile(r'%(?:\d+\$)?[sd]')
NAMED = re.compile(r'\{[A-Za-z_][A-Za-z0-9_]*\}')
TAG = re.compile(r'\[/?[a-z]+(?:=[^\]]*)?\]')
HAN = re.compile(r'[一-鿿㐀-䶿]')
OPEN_PAREN = re.compile(r'[（(]')

def check():
    ko = json.load(open(OUT, encoding='utf-8'))
    keys = [x['key'] for x in src]
    probs = collections.defaultdict(list)
    dup = [k for k, c in collections.Counter(keys).items() if c > 1]
    missing = [k for k in keys if k not in ko]
    extra = [k for k in ko if k not in set(keys)]
    empty = [k for k in keys if k in ko and not str(ko[k]).strip()]
    kept = [x['key'] for x in src if keep(x)]
    for x in src:
        k, zh = x['key'], x['zh']
        t = ko.get(k)
        if t is None:
            continue
        if keep(x):
            if t != zh:
                probs['內部鍵未照原文'].append(k)
            continue
        if PRINTF.findall(zh) != PRINTF.findall(t):
            probs['%s/%d 不一致（含次序）'].append(k)
        if sorted(NAMED.findall(zh)) != sorted(NAMED.findall(t)):
            probs['{x} 具名佔位符不一致'].append(k)
        if TAG.findall(zh) != TAG.findall(t):
            probs['[tag] 不一致'].append(k)
        if zh.count('\n') != t.count('\n'):
            probs['\\n 行數不一致'].append(k)
        if zh.count('|') != t.count('|'):
            probs['時間戳「|」不一致'].append(k)
        t_paren = t.replace('(聻)', '')
        if len(OPEN_PAREN.findall(zh)) != len(OPEN_PAREN.findall(t_paren)):
            probs['括號／舞台指示組數不一致'].append(k)
        han = [c for c in HAN.findall(t) if c != '聻']
        if han:
            probs['殘留漢字'].append(f'{k}:{"".join(han)}')
        if t != t.strip() or '  ' in t:
            probs['首尾空格／雙空格'].append(k)
    # 同一場景唔同角色講同一句
    scene = collections.defaultdict(list)
    for x in src:
        if keep(x) or not x['refs']:
            continue
        at = x['refs'][0]['at']
        m = re.match(r'(.*?)\.lines\[', at)
        if m and x['speaker']:
            scene[m.group(1)].append((x['speaker'], ko.get(x['key'])))
    for sc, lst in scene.items():
        seen = {}
        for sp, t in lst:
            if t in seen and seen[t] != sp:
                probs['同場景兩角色同句'].append(f'{sc}:{t}')
            seen.setdefault(t, sp)
    lines = [f'- 原文條數：{len(src)}（唯一 key {len(set(keys))}，重覆 key {len(dup)}）',
             f'- 譯文條數：{len(ko)}（其中 dict_key/internal_cmp 照原文 {len(kept)} 條）',
             f'- 漏譯：{len(missing)}　多出：{len(extra)}　空值：{len(empty)}']
    names = ['內部鍵未照原文', '%s/%d 不一致（含次序）', '{x} 具名佔位符不一致', '[tag] 不一致',
             '\\n 行數不一致', '時間戳「|」不一致', '括號／舞台指示組數不一致', '殘留漢字',
             '首尾空格／雙空格', '同場景兩角色同句']
    for n in names:
        v = probs.get(n, [])
        lines.append(f'- {n}：{len(v)}' + (f'　{v[:10]}' if v else ''))
    n_pf = sum(len(PRINTF.findall(x['zh'])) for x in src)
    n_pa = sum(len(OPEN_PAREN.findall(x['zh'])) for x in src if not keep(x))
    lines.append(f'- 覆蓋：%s/%d 佔位符 {n_pf} 個、括號組 {n_pa} 組，逐條比對')
    ok = not (missing or extra or empty or dup or any(probs.values()))
    lines.append(f'- 結論：{"PASS" if ok else "FAIL"}')
    print('\n'.join(lines))
    return ok

if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'build':
        build()
    sys.exit(0 if check() else 1)
