import json, re
B = '/home/claude/ghost-battles/i18n/ja/'
PH = re.compile(r'%[sd%]|\{[A-Za-z_0-9]+\}|\[/?[a-z]+[^\]]*\]|\n')
def ph(s): return [p for p in PH.findall(s)]
def paren(s): return (s.count('（'), s.count('）'))
lines = []
ok_all = True
for f in ['batch1/names_ghost', 'batch1/names_item', 'batch2/quest']:
    a = json.load(open(B + f + '_before_sync.json', encoding='utf-8'))
    b = json.load(open(B + f + '.json', encoding='utf-8'))
    same_keys = list(a) == list(b)
    empty = [k for k, v in b.items() if not v.strip()]
    phbad = [k for k in a if ph(a[k]) != ph(b[k]) or (paren(a[k]) != paren(b[k]) and not (f.startswith('batch1') and paren(b[k]) == paren(k)))]  # batch1 key＝繁中原文：括號數同原文一致就算 OK（去咗讀音括號）
    changed = sum(1 for k in a if a[k] != b[k])
    ok = same_keys and not empty and not phbad
    ok_all &= ok
    lines.append(f'- {f}.json：條數 {len(a)}→{len(b)}（key 次序同內容{"一致" if same_keys else "唔一致"}）；改動 {changed} 條；空值 {len(empty)}；佔位符／全形括號不一致 {len(phbad)} {phbad}  {"OK" if ok else "✘"}')
# batch2 再跑譯者原 check.py 嘅原文對照
src = {x['key']: x for x in json.load(open('/home/claude/ghost-battles/i18n/batch2/in_quest.json', encoding='utf-8'))}
q = json.load(open(B + 'batch2/quest.json', encoding='utf-8'))
fq = json.load(open(B + 'batch2/quest_f.json', encoding='utf-8'))
bad = []
for k, v in fq.items():
    if k not in src: bad.append((k, 'key 唔喺原文'))
    elif not v.strip(): bad.append((k, '空'))
    elif ph(v) != ph(src[k]['zh']) or paren(v) != paren(src[k]['zh']): bad.append((k, '佔位符／括號'))
    elif re.search(r'[!?()]', v): bad.append((k, '半形標點'))
ok = not bad
ok_all &= ok
lines.append(f'- batch2/quest_f.json：{len(fq)} 條；key 全部喺 quest.json：{all(k in q for k in fq)}；問題 {bad}  {"OK" if ok else "✘"}')
# 定譯殘留（兩批）
res = []
for f in ['batch1/names_ghost', 'batch1/names_item', 'batch2/quest', 'batch2/quest_f']:
    d = json.load(open(B + f + '.json', encoding='utf-8'))
    for k, v in d.items():
        for w in ['龐社長', 'ホウ社長', 'まんじゅう', '饅頭', '黄社長', '陳（チャン）社長', 'アイスレモンティー', '甘さ控えめ', '社員手帳', '冥ブランド館', '携行台', '苦力', '唐装']:
            if w in v:
                if w == 'アイスレモンティー' and ('長臂' not in k): continue  # 普通凍檸茶照舊檸檬
                if w == '苦力' and k == '碼頭苦力鬼': continue
                res.append((f, k, w))
ok_all &= not res
lines.append(f'- 舊譯殘留（龐社長／ホウ社長／まんじゅう／饅頭／黄社長／陳（チャン）社長／長臂レモン／甘さ控えめ／社員手帳／冥ブランド館／携行台／苦力／唐装）：{res if res else 0}  {"OK" if not res else "✘"}')
print('\n'.join(lines)); print('ALL OK' if ok_all else 'HAS PROBLEMS')
open(B + 'sync_work/check_result.txt', 'w', encoding='utf-8').write('\n'.join(lines))
