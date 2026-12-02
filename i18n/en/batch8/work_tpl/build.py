import json, re, os
B = '/home/claude/ghost-battles/i18n'
d = json.load(open(B + '/batch8/in_tpl.json'))
cur = json.load(open(B + '/en/batch8/work_tpl/fem_cur.json'))
T = {
 # A ctx
 'ctx.toggle_off': 'Off', 'ctx.toggle_on': 'On',
 'ctx.speed_slow': 'Slow', 'ctx.speed_mid': 'Normal', 'ctx.speed_fast': 'Fast', 'ctx.speed_instant': 'Instant',
 'ctx.fear_tag': 'Weak', 'ctx.nofear_tag': 'Unfazed', 'ctx.idle_tag': 'Idle', 'ctx.level_tag': 'Level',
 'ctx.daily_tag': 'Underworld Life', 'ctx.scare_stat': 'Scare',
 # boot
 'ui.2978e9cd48': 'Downloading language pack',
 'ui.4348ffb604': 'Download failed. Check your connection.',
 'ui.4d0b4688c7': 'Cancel',
 'ui.48651bb876': 'Use 繁體中文 for now',
 'ui.212649829e': "This language isn't available in this version.",
 'ui.f32493c943': '  ~%s',
 'image.5bf6a3ef86': "Dato'",
 # C graveyard surnames
 '亂葬崗〔姓〕陳': 'Chan', '亂葬崗〔姓〕林': 'Lam', '亂葬崗〔姓〕黃': 'Wong', '亂葬崗〔姓〕李': 'Lee',
 '亂葬崗〔姓〕張': 'Cheung', '亂葬崗〔姓〕王': 'Ong', '亂葬崗〔姓〕吳': 'Ng', '亂葬崗〔姓〕劉': 'Lau',
 '亂葬崗〔姓〕蔡': 'Choi', '亂葬崗〔姓〕楊': 'Yeung', '亂葬崗〔姓〕鄭': 'Cheng', '亂葬崗〔姓〕何': 'Hoh',
 '亂葬崗〔姓〕謝': 'Tse', '亂葬崗〔姓〕羅': 'Law', '亂葬崗〔姓〕梁': 'Leung', '亂葬崗〔姓〕周': 'Chow',
 '亂葬崗〔姓〕許': 'Hui', '亂葬崗〔姓〕曾': 'Tsang', '亂葬崗〔姓〕蕭': 'Siew', '亂葬崗〔姓〕郭': 'Kwok',
 # jobs
 '亂葬崗〔職業〕會計': 'Accountant', '亂葬崗〔職業〕保安': 'Security Guard', '亂葬崗〔職業〕外賣員': 'Delivery Rider',
 '亂葬崗〔職業〕補習老師': 'Tutor', '亂葬崗〔職業〕茶室頭手': 'Kopitiam Barista', '亂葬崗〔職業〕地產經紀': 'Property Agent',
 '亂葬崗〔職業〕夜班護士': 'Night-Shift Nurse', '亂葬崗〔職業〕羅里司機': 'Lorry Driver', '亂葬崗〔職業〕收銀員': 'Cashier',
 '亂葬崗〔職業〕銀行櫃員': 'Bank Teller', '亂葬崗〔職業〕文員': 'Office Clerk', '亂葬崗〔職業〕網約車司機': 'E-hailing Driver',
 '亂葬崗〔職業〕小販': 'Hawker', '亂葬崗〔職業〕人事專員': 'HR Officer',
 # offerings
 '亂葬崗〔祭品〕榴槤': 'a durian', '亂葬崗〔祭品〕麻將牌': 'mahjong tiles',
 '亂葬崗〔祭品〕一封沒拆的公司信': 'an unopened company letter', '亂葬崗〔祭品〕老花眼鏡': 'reading glasses',
 '亂葬崗〔祭品〕麥芽飲品罐': 'a can of malt drink', '亂葬崗〔祭品〕椰漿飯': 'a packet of nasi lemak',
 '亂葬崗〔祭品〕計算機': 'a calculator', '亂葬崗〔祭品〕粉筆': 'chalk', '亂葬崗〔祭品〕安全帽': 'a safety helmet',
 '亂葬崗〔祭品〕一串鑰匙': 'a bunch of keys', '亂葬崗〔祭品〕舊手機': 'an old phone', '亂葬崗〔祭品〕萬字票': 'a 4D ticket',
 '亂葬崗〔祭品〕紅包': 'a red packet', '亂葬崗〔祭品〕藍白拖鞋': 'blue-and-white slippers',
 # decades
 '亂葬崗〔年代〕二': 'twenties', '亂葬崗〔年代〕三': 'thirties', '亂葬崗〔年代〕四': 'forties', '亂葬崗〔年代〕五': 'fifties',
 '亂葬崗〔年代〕六': 'sixties', '亂葬崗〔年代〕七': 'seventies', '亂葬崗〔年代〕八': 'eighties',
 '發現：{name}怕{word}！': 'Found: {name} is scared of {word}!',
 # D
 '%s 的手機': "%s's Phone", '%s 的電腦': "%s's Computer", '傳訊息給 %s': 'Message to %s',
 '冷卻 %d 秒': 'Cooldown %ds', '[b]%s[/b] 怕 %s': '[b]%s[/b] fears %s',
 '品質・藍': 'Blue', '品質・紫': 'Purple', '品質・名': 'Famous', '品質・主': 'Lead', '品質・綠': 'Green',
}
# 女主版：要改嘅句（主角代名詞／稱呼）
FEM = {
 'chatter.5ad4c3a266': 'So the villagers thought Ah Fook skipped work, and Ms. Sinn gave her a warning. Sorry.',
 'chatter.7d68dd0080': 'So the villagers thought Ah Fook skipped work, and Ms. Sinn gave her a warning. Sorry.',
 'chatter.8cd25ce936': 'Ah Fook receives a letter. The envelope reads "CONFIDENTIAL: ADDRESSEE ONLY." Before she can open it, Boss Pong is already floating behind her.',
 'chatter.e6cc85dd7c': 'Ah Fook looks down at her hands. She can see the floor. Through her own hands.',
 'quest.16eca93c2b': 'Page 2\nAh Fook:\nMy good-mornings\nshe never answered:\n1,024 total.\nI don\'t keep score.',
 'story.07704fd502': '0247: the time Ah Fook drew her last breath',
 'story.128be495ce': 'The security guard walks straight toward Ah Fook—and straight through her, without missing a step.',
 'story.2fe6e02e20': 'Ah Fook presses her hand to the time clock. Ji lays his hand on top of Ah Fook\'s. "Beep."',
 'story.3665fdcf66': 'Ah Fook! Scholar!',
 'story.6ae7b385e3': 'Later I moved to Rockbottom Village. Ah Fook gave me a whole banana plantation as compensation, with a land title. I asked her where the title was. She said, "Burned it for you. It\'s paper."',
 'story.90c208dcd2': 'Because Miss added a few tears while she was making them.',
 'story.deec3ab298': 'The moment Ah Fook steps into the dream, she finds Mom, in her own dream... also watching a livestream.',
 'ui.1fcaf4ab26': '{n}, Ah Fook said in private that you\'re the most replaceable ghost in the village. Her exact words: "Any old ghost will do."',
 'ui.47fc3206f7': 'Ah Fook steps in: her knees CAN bend, so she has to hold herself back.',
 'ui.8ce7624406': 'The Kappa isn\'t around, so Ah Fook swims with a dish of water on her head.',
 'ui.a05810c3bb': 'Sister Ceiling isn\'t around, so Ah Fook hangs upside down (her tie dangling).',
 'ui.e4e1063ece': 'The Hanged Ghost isn\'t around, so Ah Fook steps in with her necktie.',
 'chatter.a7f6963004': 'Gave Ah Fook her wallet back on the way in.',
 'ui.30a08650e8': 'Ah Fook drives for the layup herself. Bryan waits under the hoop the whole game. Nobody passes to him.',
 'ui.fb23eb155c': 'Ah Fook fills out forms for three days and three nights. On the third form she discovers it needs the original of the first, and the original is attached to the third.',
}
out = {}; kinds = {}
for e in d:
    i = e['id']
    if e.get('kind') == 'fem':
        if i in FEM: v = FEM[i]; kinds[i] = 'changed'
        else:
            v = cur[i]
            v2 = v.replace('Young Master', 'Miss')
            kinds[i] = 'miss' if v2 != v else 'same'
            v = v2
        out[i] = v
    else:
        out[i] = T[i]
assert len(out) == len(d) == 228 and all(out.values())
# 檢查
for e in d:
    v = out[e['id']]
    if e.get('kind') == 'fem': z = cur[e['id']]
    else: z = e['zh_hant']
    ph = lambda s: sorted(re.findall(r'%[sd]|\{[A-Za-z]+\}|\[/?b\]', s))
    if ph(z) != ph(v): print('PH', e['id'], z, v)
    bad = [c for c in v if ord(c) > 126 and c not in '—·~【】\n' and not ('一' <= c <= '鿿')]
    if bad: print('NONASCII', e['id'], bad)
    if e.get('kind') == 'fem' and re.search(r'Young Master', v): print('YM', e['id'])
json.dump(out, open(B + '/en/batch8/tpl.json', 'w'), ensure_ascii=False, indent=1)
import collections
print(collections.Counter(kinds.values()))
json.dump(kinds, open(B + '/en/batch8/work_tpl/fem_kinds.json', 'w'), ensure_ascii=False, indent=1)
