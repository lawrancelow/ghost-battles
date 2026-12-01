import json, collections
B = '/home/claude/ghost-battles/i18n/ja/'
log = collections.defaultdict(list)

def load(p): return json.load(open(B + p, encoding='utf-8'))
def save(p, d): json.dump(d, open(B + p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

def setv(d, k, new, cat, f):
    old = d[k]
    if old != new:
        d[k] = new
        log[cat].append((f, k, old, new))

# ---------- batch1 ----------
for f in ['batch1/names_ghost.json', 'batch1/names_item.json']:
    d = load(f)
    for k in list(d):
        v = d[k]
        # D8 包子＝中華まん
        if 'まんじゅう' in v or '饅頭' in v:
            setv(d, k, d[k].replace('まんじゅう', '中華まん').replace('饅頭', '中華まん'), 'D8 包子→中華まん', f)
        # D8/D14 龐總＝膨社長
        if '龐社長' in d[k]:
            setv(d, k, d[k].replace('龐社長', '膨社長'), 'D8/D14 龐總→膨社長', f)
        # D14 黃總＝黄会長
        if '黃總' in k and '黄社長' in d[k]:
            setv(d, k, d[k].replace('黄社長', '黄会長'), 'D14 黃總→黄会長', f)
        # D14 陳總＝陳社長（去字串內讀音）
        if '陳總' in k and '陳（チャン）社長' in d[k]:
            setv(d, k, d[k].replace('陳（チャン）社長', '陳社長'), 'D14 陳總→陳社長', f)
    if f.endswith('names_item.json'):
        # D5 長臂凍青檸茶
        setv(d, '長臂凍檸茶', '長い腕のアイスライムティー', 'D5 長臂凍青檸茶→ライム', f)
        # review_b2 S11（兩批同步）
        setv(d, '孟婆湯（去糖少冰）', '孟婆スープ（砂糖抜き・氷少なめ）', 'b2建議 S11 去糖→砂糖抜き', f)
        # review_b2 ④／review_b1 S23
        setv(d, '等船的苦力', '船を待つ荷役', 'b2建議④ 苦力→荷役', f)
    save(f, d)

# ---------- batch2 ----------
f = 'batch2/quest.json'
d = load(f)
setv(d, 'quest.3b7603bb3c', '最上階へ。黄会長に会う', 'D14 黃總→黄会長', f)
S = {
 'quest.7fd14cf6db': ('S1', 'なぜ「デイリー」任務と言うかご存じですか？毎日やって、やがて「日課」になるまでやるからです。'),
 'quest.e2112dd6de': ('S2', '書類は一式三部、任務は一式四件。'),
 'quest.99e7de8ab6': ('S3', '村の入口の雑貨屋で、店主の銭壺がなくなった。'),
 'quest.308814c199': ('S4', d['quest.308814c199'].replace('唐装', 'チャイナ服')),
 'quest.bf0149d303': ('S5', '……じゃあ、あんたは茶、わしは酒。杯は交わしても、胃は交わさんってことで。'),
 'quest.b38e408f35': ('S6', 'まずはなぞなぞだ。洗えば洗うほど汚くなるものは何？'),
 'quest.a6db292240': ('S7', d['quest.a6db292240'].replace('塩漬け魚の大逆転', '塩漬け魚の起死回生')),
 'quest.3bd1b172d8': ('S8', d['quest.3bd1b172d8'].replace('仕事上がりに浸かりすぎた', '仕事上がりに頭を浸けすぎた')),
 'quest.21ac0b8ae0': ('S9', d['quest.21ac0b8ae0'].replace('ひと太刀で', 'ナタのひと振りで')),
 'quest.4f0384406e': ('S10', d['quest.4f0384406e'].replace('次の刻まで', '次のシフトまで')),
 'quest.8f31676b44': ('S11', d['quest.8f31676b44'].replace('甘さ控えめとは', '砂糖抜きとは')),
 'quest.7295f4278f': ('S11', d['quest.7295f4278f'].replace('甘さ控えめ', '砂糖抜き')),
 'quest.35f4b42343': ('S13', d['quest.35f4b42343'].replace('冥ブランド館', '冥品館')),
 'quest.c9ccc22585': ('S14', '移動作業台'),
}
for k, (tag, new) in S.items():
    setv(d, k, new, 'b2建議 ' + tag, f)
for k in list(d):
    if '社員手帳' in d[k]:
        setv(d, k, d[k].replace('社員手帳', '就業規則'), 'b2建議 S12 社員手帳→就業規則', f)
save(f, d)

out = []
n = 0
for cat, items in log.items():
    out.append(f'## {cat}（{len(items)} 條）')
    for fn, k, o, nw in items:
        out.append(f'- {fn}｜{k}｜{o} → {nw}')
        n += 1
out.insert(0, f'總改動：{n} 條')
open(B + 'sync_work/changes.md', 'w', encoding='utf-8').write('\n'.join(out))
print('\n'.join(out))
