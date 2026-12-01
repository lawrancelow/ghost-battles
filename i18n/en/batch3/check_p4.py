#!/usr/bin/env python3
"""第三批 part 4 英譯核對：條數、漏譯、空值、佔位符逐條一致、字型字元、CJK 殘留、DECISIONS 用詞。
沿用 en/batch2/check_quest.py；新增：dict_key／internal_cmp 必須照原文；emoji 只准原文有嘅；同一原文多種譯法提示。
用法：python3 check_p4.py [in_4.json] [story_p4.json]"""
import json, re, sys, collections
B = '/home/claude/ghost-battles/i18n/'
IN = sys.argv[1] if len(sys.argv) > 1 else B + 'batch3/in_4.json'
OUT = sys.argv[2] if len(sys.argv) > 2 else B + 'en/batch3/story_p4.json'
src = json.load(open(IN, encoding='utf-8'))
tr = json.load(open(OUT, encoding='utf-8'))

PCT = re.compile(r'%[-+#0]*\d*(?:\.\d+)?[sdif]')
NAMED = re.compile(r'\{[A-Za-z_][A-Za-z0-9_]*\}')
TAG = re.compile(r'\[/?[a-z_]+(?:=[^\]]*)?\]')
CJK = re.compile(r'[㐀-鿿豈-﫿　-〿＀-￯가-힯぀-ヿ]')
EMOJI = re.compile(r'[\U0001F000-\U0001FFFF☀-➿]')
ALLOWED_NONASCII = set('—·~【】')
BANNED = {r'\bqueue': 'line', r'\brubbish': 'trash', r'\bbonnet': 'hood', r'\bloo\b': 'bathroom',
          r'\bsweets\b': 'candy', r'\brota\b': 'schedule', r'lost property': 'lost item',
          r'plant room': 'machine room', r'set square': 'triangle ruler', r'\bgrey': 'gray',
          r'colour': 'color', r'centre': 'center', r'favourite': 'favorite', r'\bhonour': 'honor',
          r'neighbour': 'neighbor', r'\belevator': 'lift', r'\btakeaway': 'takeout',
          r'\blemon\b': 'lime？（長臂梗才用 lime）', r'\bmiss sin\b': 'Ms. Seen', r'\bbrother ceiling': 'Sister Ceiling'}
# 審稿 12-02：跟遊戲現行檔（DECISIONS 25）致括號數同底本唔同，已人手核對
PAREN_OK = {'story.6ddeae6417'}
PIPE = re.compile(r'^\d\d:\d\d\|')   # 群組訊息「時間|內容」格式

errs = collections.defaultdict(list); warns = collections.defaultdict(list)
keys = [x['key'] for x in src]
if len(keys) != len(set(keys)): errs['重複 key'].append(len(keys) - len(set(keys)))
for k in keys:
    if k not in tr: errs['漏譯'].append(k)
for k in tr:
    if k not in set(keys): errs['多出 key'].append(k)
by_zh = collections.defaultdict(set)
for x in src:
    k, zh, fl = x['key'], x['zh'], x['flags']
    en = tr.get(k)
    if en is None: continue
    if not isinstance(en, str) or not en.strip(): errs['空值'].append(k); continue
    if 'dict_key' in fl or 'internal_cmp' in fl:
        if en != zh: errs['內部鍵未照原文'].append(k)
        continue
    by_zh[zh].add(en)
    if PCT.findall(zh) != PCT.findall(en): errs['%佔位符（次序／數量）'].append((k, PCT.findall(zh), PCT.findall(en)))
    if sorted(NAMED.findall(zh)) != sorted(NAMED.findall(en)): errs['{具名}佔位符'].append(k)
    if TAG.findall(zh) != TAG.findall(en): errs['[標籤]'].append(k)
    if zh.count('\n') != en.count('\n'): errs['換行 \\n 數'].append((k, zh.count('\n'), en.count('\n')))
    if '\\n' in en and '\\n' not in zh: errs['殘留字面 \\n'].append(k)
    pz = zh.count('（') + zh.count('(')
    if pz != en.count('(') and k not in PAREN_OK: errs['括號（舞台指示）數'].append((k, pz, en.count('(')))
    if en.count('(') != en.count(')'): errs['括號不平衡'].append(k)
    if bool(PIPE.match(zh)) != bool(PIPE.match(en)): errs['「時間|」前綴'].append(k)
    if PIPE.match(zh) and zh.split('|')[0] != en.split('|')[0]: errs['「時間|」數值'].append(k)
    if CJK.search(''.join(c for c in en if c not in ALLOWED_NONASCII)): errs['殘留中日韓／全形字元'].append((k, en[:40]))
    ez, ee = EMOJI.findall(zh), EMOJI.findall(en)
    if ez != ee: errs['emoji 與原文不一致'].append((k, ez, ee))
    bad = sorted({c for c in en if ord(c) > 127 and c not in ALLOWED_NONASCII and not EMOJI.match(c)})
    if bad: errs['字型缺字（非 ASCII）'].append((k, bad))
    if '【' in en and '【' not in zh: warns['新增【】'].append(k)
    if en != en.strip(): warns['前後空格'].append(k)
    if re.search(r'[A-Za-z]{3,}!{2,}|\?\?', en): warns['連續標點'].append(k)
    low = en.lower()
    for pat, sug in BANNED.items():
        for m in re.finditer(pat, low):
            warns['DECISIONS 用詞'].append((k, m.group(0), sug))
    for m in re.finditer(r'\b\w+is(e|ed|es|ing)\b', low):
        w = m.group(0)
        if w.endswith(('ise', 'ised', 'ises', 'ising')) and w not in {
            'otherwise', 'advertise', 'advise', 'arise', 'compromise', 'despise', 'devise', 'exercise', 'expertise',
            'franchise', 'improvise', 'merchandise', 'precise', 'premise', 'promise', 'revise', 'supervise', 'surprise',
            'enterprise', 'concise', 'praise', 'wise', 'noise', 'rise', 'raise', 'cruise', 'disguise', 'paradise',
            'likewise', 'clockwise', 'promised', 'surprised', 'raised', 'revised', 'revising', 'rising', 'raising',
            'promises', 'praised', 'raises', 'arises', 'exercises', 'advised', 'premises', 'surprises', 'noises', 'rises'}:
            warns['英式 -ise 拼寫？'].append((k, w))
multi = {z: v for z, v in by_zh.items() if len(v) > 1}
if multi: warns['同一原文多種譯法'] = [(z[:20], len(v)) for z, v in multi.items()]

print('來源條數：', len(src))
print('譯文條數：', len(tr))
print('錯誤：', sum(len(v) for v in errs.values()))
for t, v in errs.items(): print('  [錯]', t, len(v), v[:10])
print('提示：', sum(len(v) for v in warns.values()))
for t, v in warns.items(): print('  [提]', t, len(v), v[:12])
sys.exit(1 if errs else 0)
