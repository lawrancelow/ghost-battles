#!/usr/bin/env python3
"""英文第四批跨 part 統一（統籌 12-02）。每次由備份重做，可重跑。
備份：batch4 chatter_pX_before_consolidate.json；batch3 story_pX_before_b4consolidate.json；batch2 quest_before_b4consolidate.json
輸出：改後 json（保持 key 次序）＋ changes.json"""
import json, os, re, shutil, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from load import PARTS

def bak_path(name, out):
    if name.startswith('b4'):
        return out.replace('.json', '_before_consolidate.json')
    return out.replace('.json', '_before_b4consolidate.json')

data = {}
for name, src, out in PARTS:
    bp = bak_path(name, out)
    if not os.path.exists(bp):
        shutil.copyfile(out, bp)
    data[name] = (out, json.load(open(bp, encoding='utf-8')), json.load(open(src, encoding='utf-8')))

zh = {}; where = {}
for name, (out, tr, src) in data.items():
    for e in src:
        zh[e['key']] = e['zh']; where[e['key']] = name

changes = []
def setv(key, new, why):
    name = where[key]; tr = data[name][1]
    old = tr[key]
    if old == new: return
    tr[key] = new
    changes.append(dict(part=name, key=key, zh=zh[key], old=old, new=new, why=why))

def sub(key, a, b, why, count=None):
    tr = data[where[key]][1]
    assert a in tr[key], (key, a, tr[key])
    setv(key, tr[key].replace(a, b) if count is None else tr[key].replace(a, b, count), why)

def full(key, old, new, why):
    tr = data[where[key]][1]
    assert tr[key] == old, (key, tr[key])
    setv(key, new, why)

# ---------- 1. 統籌清單 ----------
W = '統籌：Pontianak 笑聲統一 Hee hee hee（"Ho ho ho" 係聖誕老人）'
for k in ['fem.00dbed631e', 'fem.f6de9f20bb']:
    sub(k, 'Ho ho ho.', 'Hee hee hee.', W)

W = 'D32：黑白無常唔用膚色字單獨作標籤；（白）（黑）講者標註改全名'
for k, v in data['b4p6'][1].items():
    if zh.get(k, '').endswith('（白）') and v.endswith('(White)'):
        sub(k, '(White)', '(White Impermanence)', W)
    if zh.get(k, '').endswith('（黑）') and v.endswith('(Black)'):
        sub(k, '(Black)', '(Black Impermanence)', W)
full('chatter.d501ebde0b', '(One white, one black, standing behind the turnstile)',
     '(One in white, one in black, standing behind the turnstile)', 'D32：「一白一黑」講衫色，唔好讀成膚色')

W = '香蕉園＝Banana Plantation（batch1 建築名；統籌全庫統一）'
full('chatter.f8aadbefd0', "Night's fallen. The banana grove is my stage.", "Night's fallen. The Banana Plantation is my stage.", W)
full('chatter.bfb1c4287b', 'The banana plantation is mine!', 'The Banana Plantation is mine!', W)
full('chatter.916cfc64c8', 'There are no durian trees in the banana plantation.', 'There are no durian trees in the Banana Plantation.', W)
full('quest.1d0d59ccf5', "Page 4\nBanana plantation:\nNothing happened tonight.\n(Don't ask)", "Page 4\nBanana Plantation:\nNothing happened tonight.\n(Don't ask)", W)
W = '蕉園＝Banana Grove（batch1 資源區名，河口蕉園＝Estuary Banana Grove；作地名大寫，同香蕉園 Banana Plantation 係兩個地方）'
sub('story.78491254ac', 'in the estuary banana grove', 'in the Estuary Banana Grove', W)
sub('story.588516a557', 'in the banana grove', 'in the Banana Grove', W)
sub('story.b7adb984f9', 'reclaimed the banana grove', 'reclaimed the Banana Grove', W)
sub('story.3b90ddca8e', 'toward the banana grove', 'toward the Banana Grove', W)

W = '建築名跟 batch1（作村內建築專名時大寫）'
sub('chatter.111db11491', 'the coffin shop', 'the Coffin Shop', W)
sub('story.37412fc520', 'the wok is in the bun shop, and the bun shop has no roof', 'the wok is in the Bun Shop, and the Bun Shop has no roof', W)
sub('story.1804d35459', "the bun shop's inventory", "the Bun Shop's inventory", W)

# 倉庫 Warehouse（村內建築）；排除：郵局倉庫、泛指「擴倉」
EXC = {'story.80638d446c', 'story.0befe50066', 'fem.9e19d035ff'}
for name, (out, tr, src) in data.items():
    for k, v in tr.items():
        z = zh.get(k, '')
        if k in EXC: continue
        if '倉庫' in z and re.search(r'\bwarehouse', v):
            setv(k, re.sub(r'\bwarehouse', 'Warehouse', v), '倉庫＝Warehouse（batch1 建築名，村內建築作專名大寫）')
        if '倉' in z and '倉庫' not in z and re.search(r'\bwarehouse', v) and k not in EXC:
            setv(k, re.sub(r'\bwarehouse', 'Warehouse', v), '倉庫＝Warehouse（batch1 建築名，村內建築作專名大寫）')
# 糯米田 Sticky Rice Paddy
for name, (out, tr, src) in data.items():
    for k, v in tr.items():
        if '糯米田' in zh.get(k, '') and re.search(r'[Ss]ticky rice paddy', v):
            setv(k, re.sub(r'[Ss]ticky rice paddy', 'Sticky Rice Paddy', v), '糯米田＝Sticky Rice Paddy（batch1 建築名，作專名大寫）')
# 夜市（遊戲內夜市地點）Night Market；排除泛指「以前這裡也有夜市」
EXC = {'story.671769a230'}
for name, (out, tr, src) in data.items():
    for k, v in tr.items():
        z = zh.get(k, '')
        if k in EXC or '冥街夜市' in z: continue
        if '夜市' in z and 'night market' in v:
            setv(k, v.replace('night market', 'Night Market'), '夜市＝Night Market（batch1 地名／D13，作專名大寫）')
# 化寶爐 Joss Furnace（村內建築）；排除：銀行手續費（泛指所有化寶爐）、向外國鬼解釋概念句
EXC = {'story.d57bb8377a', 'story.d5366a4672'}
for name, (out, tr, src) in data.items():
    for k, v in tr.items():
        if k in EXC: continue
        if '化寶爐' in zh.get(k, '') and 'joss furnace' in v:
            setv(k, v.replace('joss furnace', 'Joss Furnace'), '化寶爐作村內建築名＝Joss Furnace（同 batch2 解鎖句；泛指先細楷）')
# 殭屍兵 Jiangshi Soldier（batch1 兵種名）
for name, (out, tr, src) in data.items():
    for k, v in tr.items():
        if '殭屍兵' in zh.get(k, '') and re.search(r'jiangshi soldier', v):
            setv(k, v.replace('jiangshi soldier', 'Jiangshi Soldier'), '殭屍兵＝Jiangshi Soldier（batch1 兵種名，跟 a Hungry Ghost／an Imp 一樣大寫；審稿 p3 建議 2）')
W = 'Village Chief 大寫（glossary A；同男主版 chatter.2aebe1b00b）'
sub('fem.fa10560b64', 'Being village chief', 'Being Village Chief', W)
sub('fem.886c97be65', 'Being village chief', 'Being Village Chief', W)

# 年輕人 → Young one（女主都會見到）
W = '統籌：「年輕人」唔分性別，Young man → Young one（女主版都會見到；全庫統一）'
SKIP = {'story.7d3bc0889f', 'story.10750b9c34'}  # 第三人稱講某個男客／男仔，唔係稱呼
for name, (out, tr, src) in data.items():
    for k, v in tr.items():
        if k in SKIP: continue
        if '年輕人' not in zh.get(k, ''): continue
        n = v.replace('Young man,', 'Young one,').replace('young man,', 'young one,').replace('young man.', 'young one.')
        n = n.replace('calling me young man?', 'calling me "young one"?').replace('calls Ah Fook "young man."', 'calls Ah Fook "young one."')
        if n != v: setv(k, n, W)

full('chatter.9aaea9177f', "I'm an expert shoe-shiner. I used to polish the tiger's claws. Now I polish Boss Pong's shoes.",
     "I'm a world-class bootlicker. I used to polish the tiger's claws. Now I polish Boss Pong's shoes.", '統籌：倀鬼「擦鞋」（粵語＝拍馬屁）＝bootlicker（審稿 p4 建議 3）')
full('chatter.743470b5c1', 'This longevity bun belongs in the Underworld Michelgrim Guide!', 'This longevity bun belongs in the Michelgrim Guide!',
     'D32／統籌：遊戲內指南名統一 Michelgrim Guide（同 chatter.ffd29b45bc）')

# ---------- 2. 其他跨 part ----------
W = '保安阿伯／保安伯伯＝Security Uncle（glossary C；同粵版 chatter.0bf77bd650）'
full('chatter.16ab679b24', 'Last night that old security guard told his daughter, "Something\'s weird at the office tonight." He remembers me.',
     'Last night, Security Uncle told his daughter, "Something\'s weird at the office tonight." He remembers me.', W)
sub('fem.c3915a0482', 'Last night that old security guard told', 'Last night, Security Uncle told', W)
sub('fem.b4215e9822', 'Last night that old security guard told', 'Last night, Security Uncle told', W)
full('story.3b2a6b6c08', 'The coconut-grating shack is open! Coconut milk goes into the Banana-Leaf Sticky Rice Rolls, and you can smell them from the other shore.',
     'The Coconut-Grating Hut is open! Coconut milk goes into the Banana-Leaf Sticky Rice Rolls, and you can smell them from the other shore.', '刨椰寮＝Coconut-Grating Hut（batch3 p2 建築名；batch4 p6 已跟）')
full('chatter.c2921bac8d', 'The words on my hat are a misprint, you know. It was supposed to say "Collected at First Sight."',
     'The words on my hat are a misprint, you know. It was supposed to say "Reaped at First Sight."', '白無常帽「一見就收」跨 part 統一（跟 part 3 chatter.b7d8426c7b Reaped at First Sight）')
full('chatter.7f0701cd99', 'Chirp-chirp-chirp-chirp!', 'Chirp chirp chirp chirp!', 'Pelesit「唧」寫法統一（全庫 Chirp chirp，唔加連字號）')
W = '紙紮車牌：driving test 會讀成筆試，撞下一句 written test（審稿 p4 建議 4）'
full('chatter.078da35245', "I'm taking my paper driving test.", "I'm going for my paper-car license.", W)
full('chatter.5008b95424', "I'm taking my paper driving test.", "I'm going for my paper-car license.", W)

# ---------- 寫出 ----------
for name, (out, tr, src) in data.items():
    assert [e['key'] for e in src] == list(tr.keys()), name
    with open(out, 'w', encoding='utf-8') as f:
        json.dump(tr, f, ensure_ascii=False, indent=1)
json.dump(changes, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'changes.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
from collections import Counter
print(len(changes), Counter(c['part'] for c in changes))
