#!/usr/bin/env python3
"""第三批 part4 韓文：合併 tr_*.tsv → story_p4.json，並核對。
用法：python3 build_check_p4.py"""
import json, re, glob, collections, os
B = '/home/claude/ghost-battles/i18n/'
W = B + 'ko/batch3/work_p4/'
src = json.load(open(B + 'batch3/in_4.json', encoding='utf-8'))
tr = {}
for f in sorted(glob.glob(W + 'tr_*.tsv')):
    for ln in open(f, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln.strip(): continue
        i, t = ln.split('\t', 1)
        i = int(i)
        if i in tr: print('重覆 idx', i, f)
        tr[i] = t
out = {}
for i, x in enumerate(src):
    if i in tr: out[x['key']] = tr[i]
json.dump(out, open(B + 'ko/batch3/story_p4.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

PCT = re.compile(r'%[-+ #0]*\d*(?:\.\d+)?[sdif]')
NAMED = re.compile(r'\{[A-Za-z_][A-Za-z0-9_]*\}')
TAG = re.compile(r'\[/?[a-z_]+(?:=[^\]]*)?\]')
HAN = re.compile(r'[぀-ヿ㐀-鿿豈-﫿＀-￯]')   # 漢字、假名、全形
ALLOW_HAN = {'聻'}   # DECISIONS 17：점(聻)
# 括號組數白名單：圖鑑 lore／說明文字嘅原名、注解括號（非舞台指示），見 notes_p4.md §5
PAREN_OK = {15, 23, 35, 39, 141, 669, 686}
errs = collections.defaultdict(list); warns = collections.defaultdict(list)
keys = [x['key'] for x in src]
print('輸入條數', len(src), '唯一 key', len(set(keys)), '輸出條數', len(out))
for i, x in enumerate(src):
    k, zh = x['key'], x['zh']
    t = out.get(k)
    if t is None: errs['漏譯'].append(i); continue
    if not t.strip(): errs['空值'].append(i); continue
    if 'internal_cmp' in x['flags'] or 'dict_key' in x['flags']:
        if t != zh: errs['內部鍵未照留'].append(i)
        continue
    if PCT.findall(zh) != PCT.findall(t): errs['%佔位符'].append(i)
    if sorted(NAMED.findall(zh)) != sorted(NAMED.findall(t)): errs['{x}佔位符'].append(i)
    if TAG.findall(zh) != TAG.findall(t): errs['[標籤]'].append(i)
    if zh.count('\n') != t.count('\n'): errs['\\n 數'].append(i)
    zp = zh.count('（') + zh.count('(')
    tp = t.count('(') - t.count('(聻)')
    if zp != tp and i not in PAREN_OK: errs['括號（舞台指示）組數'].append((i, zp, tp))
    if t.count('(') != t.count(')'): errs['括號不平衡'].append(i)
    bad = [c for c in HAN.findall(t) if c not in ALLOW_HAN]
    if bad: errs['殘留漢字／假名／全形'].append((i, ''.join(bad)))
    if '|' in zh and zh.split('|')[0] != t.split('|')[0]: errs['時間前綴 xx:xx|'].append(i)
    if t != t.strip() or '  ' in t: warns['首尾／雙空格'].append(i)
    for bw in ['쪽지가 메모', '도련님']:
        pass
    if x['key'].startswith('fem.') and '도련님' in t: errs['女主版出現「도련님」'].append(i)
    if '진 회장' in t: errs['陳總應為진 사장님'].append(i)
# 同一中文原文 → 是否同譯（只提示）
by = collections.defaultdict(set)
for x in src: by[x['zh']].add(out.get(x['key']))
diff = [z for z, s in by.items() if len(s) > 1]
print('== 錯誤 ==')
for k, v in errs.items(): print(f'{k}: {len(v)}  {v[:20]}')
if not errs: print('0 錯誤')
print('== 提示 ==')
for k, v in warns.items(): print(f'{k}: {len(v)}  {v[:20]}')
print('同一中文原文不同譯法：', len(diff), diff[:10])
