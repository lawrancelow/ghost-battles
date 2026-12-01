#!/usr/bin/env python3
"""第四批 part 6（閒聊 chatter）英譯核對：條數、漏譯、空值、佔位符逐條一致、字型字元、DECISIONS 用詞。
用法：python3 check_chatter_p6.py [in_6.json] [chatter_p6.json]"""
import json, re, sys, collections
B = '/home/claude/ghost-battles/i18n/'
IN = sys.argv[1] if len(sys.argv) > 1 else B + 'batch4/in_6.json'
OUT = sys.argv[2] if len(sys.argv) > 2 else B + 'en/batch4/chatter_p6.json'
src = json.load(open(IN, encoding='utf-8'))
tr = json.load(open(OUT, encoding='utf-8'))

PCT = re.compile(r'%[-+ #0]*\d*(?:\.\d+)?[sdif]')      # %s %d %5.1f ...
NAMED = re.compile(r'\{[^{}\s]+\}')                    # {x}、{少爺}（中文具名佔位符亦計）
TAG = re.compile(r'\[/?[a-z_]+(?:=[^\]]*)?\]')          # [b] [/b] [color=..]
CJK = re.compile(r'[㐀-鿿豈-﫿　-〿＀-￯]')
ALLOWED_NONASCII = set('—·~【】')                       # style §6：字型已確認有
BANNED = {  # DECISIONS 7：英文方案 B
    r'\bqueue': 'line', r'\brubbish': 'trash', r'\bbonnet': 'hood', r'\bloo\b': 'bathroom',
    r'\bsweets\b': 'candy', r'\brota\b': 'schedule', r'lost property': 'lost item',
    r'plant room': 'machine room', r'set square': 'triangle ruler', r'\bgrey': 'gray',
    r'colour': 'color', r'centre': 'center', r'favourite': 'favorite', r'\bhonour': 'honor',
    r'neighbour': 'neighbor', r'\b\w+ise[ds]?\b(?<!\bwise)(?<!rise)(?<!noise)(?<!raise)': None,
    r'\belevator': 'lift（DECISIONS 7 保留大馬詞）', r'棟篤笑': '脫口秀', r'stand-?up comedy show': None,
}
OK_ISE = {'otherwise', 'advertise', 'advise', 'arise', 'compromise', 'despise', 'devise', 'exercise', 'expertise',
          'franchise', 'improvise', 'merchandise', 'precise', 'premise', 'promise', 'revise', 'supervise', 'surprise',
          'televise', 'enterprise', 'concise', 'praise', 'praised', 'promised', 'surprised', 'exercised', 'wise',
          'noise', 'rise', 'raise', 'raised', 'cruise', 'disguise', 'disguised', 'bruise', 'bruised', 'poise', 'paradise',
          'demise', 'chemise', 'treatise', 'reprise', 'sunrise', 'likewise', 'clockwise', 'circumcise', 'excise',
          'incise', 'apprise', 'comprise', 'surmise', 'tortoise', 'porpoise', 'turquoise', 'anise', 'valise',
          'guise', 'guises', 'promises', 'praises', 'surprises', 'exercises', 'raises', 'rises', 'noises'}

PAREN_OK = {'story.77a64dad7c', 'story.3d0fe27de3', 'story.9dc53a862e', 'story.811bf92654', 'story.88bade2b00',  # 〔（擬聲／舞台說明）〕雙層括號，英文併成一層
            'story.91154f36bf'}  # Kapre lore「（本作不畫任何品牌）」按 D30 刪
def parens_zh(s): return s.count('（') + s.count('(') + s.count('〔')  # 〔家鄉話字幕〕英文用 ( ) 表示
def parens_en(s): return s.count('(')

errs = collections.defaultdict(list); warns = collections.defaultdict(list)
keys = [x['key'] for x in src]
if len(keys) != len(set(keys)): errs['重複 key'].append(len(keys) - len(set(keys)))
missing = [k for k in keys if k not in tr]
extra = [k for k in tr if k not in set(keys)]
for k in missing: errs['漏譯'].append(k)
for k in extra: errs['多出 key'].append(k)
for x in src:
    k, zh = x['key'], x['zh']
    en = tr.get(k)
    if en is None: continue
    if not isinstance(en, str) or not en.strip(): errs['空值'].append(k); continue
    if set(x.get('flags', [])) & {'internal_cmp', 'dict_key'}:
        if en != zh: errs['內部鍵未照原文'].append(k)
        continue
    if PCT.findall(zh) != PCT.findall(en): errs['%佔位符（次序／數量）'].append((k, PCT.findall(zh), PCT.findall(en)))
    if sorted(NAMED.findall(zh)) != sorted(NAMED.findall(en)): errs['{具名}佔位符'].append(k)
    if TAG.findall(zh) != TAG.findall(en): errs['[標籤]'].append(k)
    if zh.count('\n') != en.count('\n'): errs['換行 \\n 數'].append((k, zh.count('\n'), en.count('\n')))
    if '\\n' in en: errs['殘留字面 \\n'].append(k)
    if parens_zh(zh) != parens_en(en):
        if k in PAREN_OK: warns['括號數不同（已人手核對：圖鑑 lore 書名／年份括號）'].append(k)
        else: errs['括號（舞台指示）數'].append((k, parens_zh(zh), parens_en(en)))
    if en.count('(') != en.count(')'): errs['括號不平衡'].append(k)
    if CJK.search(NAMED.sub('', en).replace('【', '').replace('】', '')): errs['殘留中文／全形字元'].append((k, en))
    if '~~' in en or en.count('dear') > 2: warns['系統 dear/~ 過多'].append(k)
    bad = sorted({c for c in NAMED.sub('', en) if ord(c) > 127 and c not in ALLOWED_NONASCII})
    if bad: errs['字型缺字（非 ASCII）'].append((k, bad))
    if en != en.strip(' ') and not en.endswith(': '): warns['前後空格'].append(k)
    if en.endswith(': '): warns['尾隨空格（拼接位，刻意保留）'].append(k)
    low = en.lower()
    for pat, sug in BANNED.items():
        for m in re.finditer(pat, low if not re.search('[一-鿿]', pat) else en):
            w = m.group(0)
            if 'ise' in pat:
                if w in OK_ISE: continue
            warns['DECISIONS 用詞'].append((k, w, sug))

print('來源條數：', len(src))
print('譯文條數：', len(tr))
print('錯誤：', sum(len(v) for v in errs.values()))
for t, v in errs.items(): print('  [錯]', t, len(v), v[:10])
print('提示：', sum(len(v) for v in warns.values()))
for t, v in warns.items(): print('  [提]', t, len(v), v[:10])

# 第四批追加：同一組（refs 第一個位置去掉最後索引）內唔同 slot 撞句
def grp(at):
    at = at.split(':', 1)[1] if ':' in at else at
    return re.sub(r'(\[\d+\])+$', '', re.sub(r'\.lines\[\d+\]\[?\d*\]?$', '', at))
seen = collections.defaultdict(dict)
dups = []
for x in src:
    at = x['refs'][0]['at']
    full = at.split(':', 1)[1]
    slot = re.match(r'^(.*?\[\d+\])', full[::-1])  # not used
    g = grp(at)
    # slot = 去掉最尾 [0]/[1] 語言變體索引後嘅完整路徑
    s = re.sub(r'\[[0-2]\]$', '', full) if re.search(r'\]\[[0-2]\]$', full) else full
    en = tr.get(x['key'])
    if en is None or set(x.get('flags', [])) & {'internal_cmp', 'dict_key'}: continue
    if 'NAME.' in full: continue
    d = seen[g]
    if en in d and d[en] != s: dups.append((g, en, d[en], s))
    d.setdefault(en, s)
print('同組撞句：', len(dups))
for t in dups[:40]: print('  ', t)

sys.exit(1 if errs or dups else 0)
