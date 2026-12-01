#!/usr/bin/env python3
"""韓文第二批（任務文字）組裝＋核對。
用法：python3 check_ko_b2.py build   # 由 tr_*.tsv 組出 quest.json，再核對
      python3 check_ko_b2.py         # 只核對現有 quest.json
核對項：條數、漏譯、多出、空值、%s/%d 次序、{x} 具名佔位符、[tag]、\\n 行數、
（舞台指示）括號組數、殘留漢字（容許「聻」）、同一 key 重覆。
"""
import json, re, sys, glob, os, collections

BASE = os.path.dirname(os.path.abspath(__file__))
I18N = os.path.abspath(os.path.join(BASE, '..', '..', '..'))
IN = os.path.join(I18N, 'batch2', 'in_quest.json')
OUT = os.path.join(I18N, 'ko', 'batch2', 'quest.json')

src = json.load(open(IN, encoding='utf-8'))

def build():
    tr = {}
    for f in sorted(glob.glob(os.path.join(BASE, 'tr_*.tsv'))):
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
        if i in tr:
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
    for x in src:
        k, zh = x['key'], x['zh']
        t = ko.get(k)
        if t is None:
            continue
        if PRINTF.findall(zh) != PRINTF.findall(t):
            probs['%s/%d 不一致（含次序）'].append(k)
        if sorted(NAMED.findall(zh)) != sorted(NAMED.findall(t)):
            probs['{x} 具名佔位符不一致'].append(k)
        if TAG.findall(zh) != TAG.findall(t):
            probs['[tag] 不一致'].append(k)
        if zh.count('\n') != t.count('\n') or zh.count('\\n') != t.count('\\n'):
            probs['\\n 行數不一致'].append(k)
        t_paren = t.replace('(聻)', '')  # 漢字注音「점(聻)」唔算舞台指示
        if len(OPEN_PAREN.findall(zh)) != len(OPEN_PAREN.findall(t_paren)):
            probs['括號／舞台指示組數不一致'].append(k)
        han = [c for c in HAN.findall(t) if c != '聻']
        if han:
            probs['殘留漢字'].append(f'{k}:{"".join(han)}')
        if t != t.strip() or '  ' in t:
            probs['首尾空格／雙空格'].append(k)
    lines = []
    lines.append(f'- 原文條數：{len(src)}（唯一 key {len(set(keys))}，重覆 key {len(dup)}）')
    lines.append(f'- 譯文條數：{len(ko)}')
    lines.append(f'- 漏譯：{len(missing)}　多出：{len(extra)}　空值：{len(empty)}')
    names = ['%s/%d 不一致（含次序）', '{x} 具名佔位符不一致', '[tag] 不一致', '\\n 行數不一致',
             '括號／舞台指示組數不一致', '殘留漢字', '首尾空格／雙空格']
    for n in names:
        v = probs.get(n, [])
        lines.append(f'- {n}：{len(v)}' + (f'　{v[:10]}' if v else ''))
    n_pf = sum(len(PRINTF.findall(x['zh'])) for x in src)
    n_nl = sum(x['zh'].count('\n') for x in src)
    n_pa = sum(len(OPEN_PAREN.findall(x['zh'])) for x in src)
    lines.append(f'- 覆蓋：%s/%d 佔位符 {n_pf} 個、換行 {n_nl} 個、括號組 {n_pa} 組，逐條比對')
    ok = not (missing or extra or empty or dup or any(probs.values()))
    lines.append(f'- 結論：{"PASS（0 漏 0 空，佔位符逐條一致）" if ok else "FAIL"}')
    print('\n'.join(lines))
    return ok, lines

if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'build':
        build()
    ok, _ = check()
    sys.exit(0 if ok else 1)
