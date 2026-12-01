#!/usr/bin/env python3
# Merge tr_*.txt (key|||ko) into story_pb.json and run checks.
import json, glob, re, sys
I = '/home/claude/ghost-battles/i18n'
W = f'{I}/ko/batch3/work_pb'
inb = json.load(open(f'{I}/batch3/in_b.json'))
order = [e['key'] for e in inb]
src = {e['key']: e for e in inb}
tr = {}
dup = []
for f in sorted(glob.glob(f'{W}/tr_*.txt')):
    for n, line in enumerate(open(f, encoding='utf-8'), 1):
        line = line.rstrip('\n')
        if not line.strip():
            continue
        if '|||' not in line:
            print('BADLINE', f, n, line[:60]); continue
        k, v = line.split('|||', 1)
        k = k.strip()
        if k in tr:
            dup.append(k)
        tr[k] = v
extra = [k for k in tr if k not in src]
missing = [k for k in order if k not in tr]
empty = [k for k in order if k in tr and not tr[k].strip()]
out = {k: tr[k] for k in order if k in tr}
json.dump(out, open(f'{I}/ko/batch3/story_pb.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(f'input={len(order)} translated={len(out)} missing={len(missing)} empty={len(empty)} extra={len(extra)} dup={len(dup)}')
if extra: print('EXTRA', extra[:10])
if dup: print('DUP', dup[:10])

# placeholder check
PH = re.compile(r'%[sd]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
def ph(s):
    return PH.findall(s)
bad_ph = []
for k in out:
    z = src[k]['zh']
    a, b = ph(z), ph(out[k])
    named_a = sorted(x for x in a if x.startswith('{'))
    named_b = sorted(x for x in b if x.startswith('{'))
    pos_a = [x for x in a if not x.startswith('{')]
    pos_b = [x for x in b if not x.startswith('{')]
    if named_a != named_b or pos_a != pos_b:
        bad_ph.append((k, a, b))
print('placeholder mismatch:', len(bad_ph))
for x in bad_ph[:20]: print('  ', x)

# stage directions / bracket count: （ ） in zh -> ( ) in ko; 〔〕 kept
bad_br = []
for k in out:
    z, t = src[k]['zh'], out[k]
    if z.count('（') + z.count('(') != t.count('(') + t.count('（'):
        bad_br.append((k, 'paren'))
    if z.count('〔') != t.count('〔'):
        bad_br.append((k, '〔'))
print('bracket mismatch:', len(bad_br))
for x in bad_br[:30]: print('  ', x, src[x[0]]['zh'][:50], '=>', out[x[0]][:60])

# CJK residue (exclude dict_key/internal and allowed native-language originals)
HAN = re.compile(r'[一-鿿぀-ヿ]')
allow = set()
for k in out:
    fl = src[k]['flags']
    if 'dict_key' in fl or 'internal_cmp' in fl:
        allow.add(k)
cjk = []
for k in out:
    if k in allow: continue
    t = out[k]
    # strip allowed segments: text before 〔 (native original), hanja in 점(聻)-type parentheses
    t2 = re.sub(r'^[^〔]*〔', '〔', t) if '〔' in t else t
    t2 = re.sub(r'\([一-鿿]{1,4}\)', '', t2)
    t2 = re.sub(r'[一-鿿]{1,4}\([가-힣 ]+\)', '', t2)
    if HAN.search(t2):
        cjk.append(k)
print('CJK residue (non-exempt):', len(cjk))
for k in cjk[:30]: print('  ', k, out[k][:80])
# untranslated (identical to zh) non-exempt
same = [k for k in out if out[k] == src[k]['zh'] and k not in allow]
print('identical to zh (non-exempt):', len(same), same[:10])
# ASCII quotes
aq = [k for k in out if re.search(r"(^|\s)'|'(\s|$)|\"", re.sub(r'^[^〔]*〔', '', out[k])) and k not in allow]
print('ASCII quotes:', len(aq), aq[:10])
# banned terms
banned = ['나하교', '텐구', '샹시', '파사르', '돌의자', '캠프 철수', '황천길 한 잔', '『', '』', '「', '」', 'Skeat', '입사 심사관', '토리야마', '머리 없는 기수', '담뱃대', '저승사자', '저승 차사', '알겠습니다', '선풍기', '종이 저택', '진 회장', '어머']
for b in banned:
    hits = [k for k in out if b in out[k] and k not in allow]
    if hits: print('BANNED', b, hits[:5])
if '--missing' in sys.argv:
    for k in missing: print('MISSING', k, src[k]['zh'][:60])
