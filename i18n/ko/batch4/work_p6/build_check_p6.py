#!/usr/bin/env python3
"""第四批 part6 韓文：合併 tr_*.tsv → chatter_p6.json，並核對。用法：python3 build_check_p6.py"""
import json, re, glob, collections
B = '/home/claude/ghost-battles/i18n/'
W = B + 'ko/batch4/work_p6/'
src = json.load(open(B + 'batch4/in_6.json', encoding='utf-8'))
tr = {}
for f in sorted(glob.glob(W + 'tr_*.tsv')):
    for ln in open(f, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln.strip(): continue
        i, t = ln.split('\t', 1); i = int(i)
        if i in tr: print('重覆 idx', i, f)
        tr[i] = t
out = {}
for i, x in enumerate(src):
    if i in tr: out[x['key']] = tr[i]
json.dump(out, open(B + 'ko/batch4/chatter_p6.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
PCT = re.compile(r'%[-+ #0]*\d*(?:\.\d+)?[sdif]')
NAMED = re.compile(r'\{[A-Za-z_][A-Za-z0-9_]*\}')
TAG = re.compile(r'\[/?[a-z_]+(?:=[^\]]*)?\]')
HAN = re.compile(r'[぀-ヿ㐀-鿿豈-﫿＀-￯]')
errs = collections.defaultdict(list); warns = collections.defaultdict(list)
print('輸入條數', len(src), '唯一 key', len({x["key"] for x in src}), '輸出條數', len(out), 'tsv 行數', len(tr))
for i, x in enumerate(src):
    k, zh = x['key'], x['zh']; t = out.get(k)
    if t is None: errs['漏譯'].append(i); continue
    if not t.strip(): errs['空值'].append(i); continue
    if 'internal_cmp' in x['flags'] or 'dict_key' in x['flags']:
        if t != zh: errs['內部鍵未照留'].append(i)
        continue
    if PCT.findall(zh) != PCT.findall(t): errs['%佔位符'].append(i)
    if NAMED.findall(zh) != NAMED.findall(t): errs['{x}佔位符（含次序）'].append(i)
    if TAG.findall(zh) != TAG.findall(t): errs['[標籤]'].append(i)
    if zh.count('\n') != t.count('\n'): errs['\\n 數'].append(i)
    zp = zh.count('（') + zh.count('(')
    tp = t.count('(')
    if zp != tp: errs['括號組數'].append((i, zp, tp))
    if t.count('(') != t.count(')'): errs['括號不平衡'].append(i)
    bad = HAN.findall(t)
    if bad: errs['殘留漢字／假名／全形'].append((i, ''.join(bad)))
    if t != t.strip() or '  ' in t: warns['首尾／雙空格'].append(i)
    for bw in ['진 회장', '나하교', '텐구', '샹시', '파사르', '돌의자', '저승사자', '입사 심사관', '히히히', '‘황천길 한 잔’', '종이 저택', '알겠습니다', '흑형']:
        if bw in t: errs['勿用詞 ' + bw].append(i)
    if re.search(r'[A-Za-z]', t):
        warns['含拉丁字母（人手確認：品牌諧仿／縮寫／鬼母語）'].append((i, ''.join(re.findall(r'[A-Za-z][A-Za-z.\' ]*', t))))
    if len(t) > 60 and '\n' not in t: warns['>60 字（交 autowrap）'].append(i)
# 同一組（refs 同一 key 前綴）兩個講者同一句
grp = collections.defaultdict(list)
for i, x in enumerate(src):
    at = x['refs'][0]['at']
    g = re.sub(r'(\[\d+\])+$', '', at.split(':', 1)[-1])
    g = re.sub(r'\.lines$', '', g)
    grp[g].append(i)
dup = []
for g, ids in grp.items():
    seen = {}
    for i in ids:
        t = out.get(src[i]['key'])
        # 同一句嘅 yue／zh 兩版（[n][0]/[n][1] 或 [n][1]/[n][2]）同譯係正常
        p = re.sub(r'\[\d+\]$', '', src[i]['refs'][0]['at'])
        if t in seen and seen[t] != p: dup.append((g, seen[t], p, t[:30]))
        seen.setdefault(t, p)
print('== 錯誤 ==')
for k, v in errs.items(): print(f'{k}: {len(v)}  {v[:30]}')
if not errs: print('0 錯誤')
print('== 提示 ==')
for k, v in warns.items(): print(f'{k}: {len(v)}  {v[:40]}')
print('同組不同位置同一譯文：', len(dup))
for d in dup[:40]: print('  ', d)
