# 英文第三批 part 1（劇情 story）譯註 — 2026-12-02

輸入：`batch3/in_1.json`（1058 條，全部 `story.*`，本 part 冇 fem 條）。輸出：`en/batch3/story_p1.json`（{key: 英文}）。
做法：分 8 段（約 130–150 條一段）逐條譯，譯稿在 `_work/tr_*.tsv`（行號＝in_1.json 次序），`_work/build.py` 合併；`check_story_p1.py`（由 batch2/check_quest.py 改路徑）核對。

## 核對結果（`python3 en/batch3/check_story_p1.py`）
```
來源條數： 1058
譯文條數： 1058
照原文保留（dict_key／internal_cmp）： 45
錯誤： 0
提示： 0
```
檢查項目同第二批：0 漏、0 空、無多出 key；%s/%d、{x}、[標籤]、\n、（舞台指示）括號數逐條一致（本 part 原文其實冇 %、{}、[]、\n）；殘留中文＝0（【】係 style §6 准用，已豁免）；非 ASCII 只有 — · ~ 【】；DECISIONS 7 禁用詞 0 命中。反向測試（刪條、清空、加中文、加 é）全部捉到。
- 唯一豁免：`story.ae4efd0584`（序章系統第一句）"One (1) qualified worker soul" 多一個括號——pilot r1 審稿已採用嘅寫法，刻意保留。
- 另用腳本查：阿福台詞冇驚嘆號（引述別人說話除外）；系統每句最多一個 "~"；同一中文原文冇兩種譯法；冇宗教禁用詞。

## 沿用已定譯名（跟 glossary／batch1／batch2）
Ah Fook、Chan Tai Fook、Paige、Boss Wong（黃總）、Boss Pong（龐總）、Ms. Sinn（冼小姐，本 part 只做講者，譯文內冇出現名）、Officer Stamp（蓋 Sir）、Sister Ceiling、Bryan、Bargain Bin Village、Old Jiangshi、Hungry Ghost King、Tiger's Thrall、Ji（聻，對白用；圖鑑名 The Ghost of a Dead Ghost）、Ex-Girlfriend Ghost（「哦」＝"k."）、Sold Ghost、Sublet Landlady、Dockhand Ghost、Old Uncle Ghost、Millstone Ghost、Rubber-Tapper Ghost、Kasa-obake、Kuchisake-onna、Hannya（只做講者）、Rockbottom Village、Summoning Altar、Bun Shop、Coffin Shop、Sticky Rice Paddy、Mass Graves、Old Brick Kiln、Old Rubber Estate、Misty Valley、Crate Mountain、old flats、Firefly Bay 一帶、Ghost Street Night Market、Pagoda Tree（槐）、Pagoda Tree Ruins、Old Southern Road、Kampung Night Road、Paper iFon、joss furnace、Hell Money、good reviews、【Netherworld KPI System】、Living-Dead Trade Permit、Scare School、等級技能名（Arm of a Qilin、Beloved by the Dead、Dabbles in Management、Broke the Treadmill、The Golden Touch、Natural Leader、Warehouse Mindset、Ghost Festival Feast、Trust Your Ghosts、Combo Skill）、Fortune at First Sight／Peace Under Heaven、lift、aircon、car park、pantry、break room、line（唔用 queue）。

## 新定譯名（請補 glossary）
| 中文 | 英文 | 位置／備註 |
|---|---|---|
| 陰司好好系統（系統重啟後新名） | **【Netherworld Nice System】** | #323；對 KPI 系統，「好好」＝nice |
| 黃總口頭禪「福報」 | **privilege**（"What a privilege!"） | #299、#302、#379、#446；style 禁 blessed，改用職場套話 "It's a privilege"，前後四處統一 |
| KPI 轉型顧問 | KPI Transformation Consultant | #270、#271、#300、#431 |
| 地府集團人力資源部 | Underworld Group HR Department | 跟 pilot |
| 陰間新聞台 | Underworld News Network | #112 |
| 午夜怪談熱線 FM 4.44 | Midnight Ghost Stories Hotline FM 4.44 | #205 |
| 黃泉路 | The Road to the Underworld | #86（「地府一律 Underworld」） |
| 陰間入職處 | Underworld Onboarding Office | #346 |
| 陰陽通關署・落魄分署 | Underworld Border Control · Rockbottom Branch | #882 |
| 投胎辦事處／投胎辦職員 | Reincarnation Office | #940 |
| 總裁辦／總裁辦公室 | Office of the CEO | #874、#1044 |
| 營運總監（龐總） | Director of Operations | #917 |
| 集團業務總監（Bryan 升職） | Director of Business | #1048 |
| 業務拓展 | business development | #928 |
| 落魄村村民群 | Rockbottom Village Residents（群組名） | #133 |
| 落魄村優化小組 | Rockbottom Village Optimization Task Force | #563 |
| 奈何橋 | the Naihe Bridge | #429 |
| 頭七 | the Seventh Day | 棟篤笑 #473、#475、#477，第一次出現有一句解釋 |
| 為虎作倀（倀鬼稱號） | Leads Prey to the Tiger | #574；對白 #372 寫 "the guy who leads people to the tiger" |
| 合體技名 勾魂索命／一跳又一跳 | Here to Take Your Soul／Hop After Hop | #567、#568 |
| 橫死路口 | Untimely Death Crossroads | #592 |
| 香蕉樹下（章節名） | Under the Banana Tree | #585 |
| 媽媽燒來的傭人（場景名） | The Maid Mom Sent Down | #439（跟 batch1 小紙稱號 Paper Maid Mom Sent Down） |
| 打工人／打工鬼（棟篤笑） | wage slave／wage ghost | #466、#467；batch1「打工鬼＝Temp Ghost」係鬼名，棟篤笑嘅自嘲用 wage ghost，兩者唔同 |
| 窰工鬼／收據鬼／雜貨店伯／婆婆鬼／榴槤鬼／漁夫鬼／擺渡鬼／售票員鬼／客棧掌櫃鬼／宵夜檔老闆／總部員工鬼 | （只做講者，譯文內稱 the kiln ghost 等普通描述） | 講者標籤唔喺本 part 譯；如要講者英文名：Kiln Ghost／Receipt Ghost／Sundry Shop Uncle／Granny Ghost／Durian Ghost／Fisherman Ghost／Ferryman Ghost／Ticket Ghost／Innkeeper Ghost／Supper Stall Owner／HQ Staff Ghost（建議） |
| 萬字（4D 彩票） | 4D draw／lottery company | #385、#386（大馬 4D，直接用） |
| 問米 | spirit medium | #902、#903 |
| Tap 'n Gone、ApaKhabar、Tumpang | 原文照留 | 遊戲內虛構品牌 |

## 換梗／處理方法
1. **死而後已**（#98、#100、#302）：跟 pilot——"right up until their dying breath" → "And you've already had yours, dear! So nothing can stop you now~"。本批序章任務改咗「砍三棵槐樹」，譯文跟本批原文（chop down three pagoda trees），唔係 pilot 嗰版（清雜物）。
2. **人話／鬼話**（#325–326）：「你終於說了一句人話」「是鬼話呢」→ "You finally sound like a human being." / "Ghost being, dear."（human being → ghost being）。
3. **包吃→包洗**（#493–494 餓鬼王棟篤笑）：「包吃」＝meals included；笑位改成合約細字 "meals included, dishes included. As in, you wash them."
4. **掏心掏肺**（#553 Penanggal 送外賣好評）：→ "really puts her heart and guts into it"（字面＝內臟，配飛頭拖腸）。
5. **你泡腳我泡肝**（#554）：直譯成立 "You go home and soak your feet. I go home and soak my liver."
6. **「好！這個肯拼」**（#355、#469）：→ "Good! This one's hungry."（hungry＝有衝勁，對死人有反差）。
7. **人生態度也換**（#78）、**已讀不回**（#81）：直譯，"Leave me on read"。阿福回覆「好」譯小寫 "ok"，旁白 #85 "he forgot the period after 'ok.'"（句號梗成立）。
8. **「哦」**：一律 "k."（跟統籌 12-02）。#806 "replying 'k'" 句尾因為已有引號，冇再加句號。
9. **陳在**（#645）：碑上「陳」旁邊加「在」字＝「陳（某）在這裡／有人記得」→ 'there is one more word now: "here."'
10. **888 好意頭**（#905–906）：直譯加半句 "an auspicious number"，介紹文化。
11. **聻**（#46 鬼怕聻）："thinks a Ji is coming (ghosts fear the Ji, the ghost of a dead ghost)"——保留括號（原文有「（鬼之畏聻）」）。
12. 老殭自稱「本官」：一律 "this official" 第三人稱（"This official has hopped for two hundred years…"，"As does this official."），配古腔 "I know not"、"Granted"、"Much obliged"。
13. 黑白無常帽字（#284–285）：用 glossary 定譯加引號，"Whatever's written on our hats, that's the rule."
14. 媽媽紙條、Pontianak、苦力鬼、蓋 Sir 女兒等溫情位：照 style §1 收斂，冇加形容詞。

## 難處理／要統籌留意
1. **#651 `story.2c768c79c5`（quests.json side[5].end.lines[1][1]）講者欄＝「唧……唧唧。」**：講者同內容一樣，似係抽字時錯位（應該係蟋蟀弟弟講嘅台詞）。譯文 "Chirp... chirp chirp."；請程序組睇講者欄要唔要修。
2. **#1028 手冊第 666 條**：中文 666 係「順」，英文讀者會聯想「獸數」（魔鬼）。喺陰間 HR 手冊入面反而好笑，照留 "Article 666"；如老闆覺得踩宗教線可改 Article 444（四＝死）。**請拍板**。
3. **#74 `story.6f96741c25`（prologue_chat.av[0]）＝「黃」**：頭像字，譯 "W"（Wong）。未有 dict_key flag，但如程序用嚟做 key 請講。
4. **#12、#135、#381、#463、#569、#587**：internal_cmp（紙紮、群、媽、阿福、名、龐總），照原文。#381「媽」係 xo_ch2 場景標題兼程序比對用，英文介面如要顯示請程序另外 map 去 "Mom"。
5. **dict_key 標籤（#1–#11）**：abil.json 嚇法標籤（定驚、拉落地、破殼、斬召喚、範圍、停回血、現形、遠程、收屍變、吸血治療），照 brief 留中文。如介面要顯示，建議英文：Calm／Pull Down／Shell Break／Cut Summons／Area／Stop Regen／Reveal／Ranged／Finisher Transform／Lifesteal Heal；機制名（#18–30 飛、隱、殼、再生、散骨、召喚、反傷、嚇氣光環、霸體、屍變、突襲、迷魂、分身）建議：Flying／Invisible／Shell／Regen／Bone Scatter／Summon／Thorns／Fear Aura／Unstoppable／Corpse Rise／Ambush／Charm／Clone；系統類（屍、魂、妖、厲、使、官、橫）建議：Corpse／Soul／Demon／Vengeful／Familiar／Official／Untimely。只供程序組做顯示對照，唔寫入 story_p1.json。
6. **#45–72 鬼怕乜（why）**：格式「怕X：原因」保留，譯 "Fears X: …" / "Unfazed by X: …"；X 用 Light／Shadows／Blowing／Paper／Funny faces／Strange sounds／Cold／Phones。如 UI 已有嚇法按鈕英文名，請統籌對一對（我冇見到 batch1 有呢組按鈕名）。
7. yue_only flag 29 條：粵／中同一句，譯同一句（都係手機訊息或 why 條）。
8. **#79 nasi lemak／叁巴**：nasi lemak 照留，叁巴＝sambal（大馬英文通用）。
9. **#631、#634、#1052 餓鬼王大宅**：跟 batch2 用 manor、triple the market price。
10. **#757**：媽燒嘅三層飯盒譯 "lunch box"（跟 batch2），餓鬼王嗰個 batch1 物品名係 Tiffin，兩者唔同物件，冇衝突。

## 內部鍵清單（dict_key／internal_cmp，照原文留中文，共 45 條）
| # | key | 原文 | flags | 位置 |
|---|---|---|---|---|
| #0 | `story.e439bbc9ac` | 屍 | dict_key | data/abil.json:.SCARE.laojiang.sys |
| #1 | `story.e3d18f8ad9` | 定驚 | dict_key | data/abil.json:.SCARE.laojiang.tags[0] |
| #2 | `story.5620a990d2` | 拉落地 | dict_key | data/abil.json:.SCARE.n30_dongsi.tags[0] |
| #3 | `story.cc8c565e58` | 破殼 | dict_key | data/abil.json:.SCARE.n30_dongsi.tags[1] |
| #4 | `story.6f4de42266` | 斬召喚 | dict_key | data/abil.json:.SCARE.n30_dongsi.tags[2] |
| #5 | `story.9c84223500` | 範圍 | dict_key | data/abil.json:.SCARE.n30_gashadokuro.tags[0] |
| #6 | `story.1ddd0db289` | 停回血 | dict_key | data/abil.json:.SCARE.n30_hanba.tags[1] |
| #7 | `story.4dfbe628e4` | 現形 | dict_key | data/abil.json:.SCARE.n30_hanba.tags[2] |
| #8 | `story.7bff284d3a` | 遠程 | dict_key | data/abil.json:.SCARE.n30_jerangkung.tags[0] |
| #9 | `story.b390efd219` | 收屍變 | dict_key | data/abil.json:.SCARE.nw_mummy.tags[1] |
| #10 | `story.65867f280c` | 魂 | dict_key | data/abil.json:.SCARE.afu.sys |
| #11 | `story.eba13a0626` | 吸血治療 | dict_key | data/abil.json:.SCARE.eguiking.tags[2] |
| #12 | `story.aba49bc32b` | 紙紮 | dict_key,internal_cmp | data/abil.json:.SCARE.n30_chochin.sys |
| #13 | `story.f5eabe7d0e` | 妖 | dict_key | data/abil.json:.SCARE.n30_aswang.sys |
| #14 | `story.e53fddc961` | 厲 | dict_key | data/abil.json:.SCARE.n30_banshee.sys |
| #15 | `story.f6901ca318` | 使 | dict_key | data/abil.json:.SCARE.n30_changgui.sys |
| #16 | `story.966c12621f` | 官 | dict_key | data/abil.json:.SCARE.baiwu.sys |
| #17 | `story.e5d7aafe46` | 橫 | dict_key | data/abil.json:.SCARE.n30_chehuo.sys |
| #18 | `story.9cedb8bebc` | 飛 | dict_key | data/abil.json:.MECH.飛.n |
| #19 | `story.097a13811e` | 隱 | dict_key | data/abil.json:.MECH.隱.n |
| #20 | `story.558d0513ec` | 殼 | dict_key | data/abil.json:.MECH.殼.n |
| #21 | `story.66a340bcb2` | 再生 | dict_key | data/abil.json:.MECH.再生.n |
| #22 | `story.a4e98ecbaf` | 散骨 | dict_key | data/abil.json:.MECH.散骨.n |
| #23 | `story.af56d186b0` | 召喚 | dict_key | data/abil.json:.MECH.召喚.n |
| #24 | `story.a92a75f7a7` | 反傷 | dict_key | data/abil.json:.MECH.反傷.n |
| #25 | `story.c59ed9e362` | 嚇氣光環 | dict_key | data/abil.json:.MECH.嚇氣光環.n |
| #26 | `story.9814810cd3` | 霸體 | dict_key | data/abil.json:.MECH.霸體.n |
| #27 | `story.08e99a2255` | 屍變 | dict_key | data/abil.json:.MECH.屍變.n |
| #28 | `story.eddc5c69dd` | 突襲 | dict_key | data/abil.json:.MECH.突襲.n |
| #29 | `story.41e73163c1` | 迷魂 | dict_key | data/abil.json:.MECH.迷魂.n |
| #30 | `story.325fbb847f` | 分身 | dict_key | data/abil.json:.MECH.分身.n |
| #73 | `story.d1c2e66ede` | 黃總 | dict_key | data/core.json:.SCENES.prologue_chat.title |
| #135 | `story.2a867dcff6` | 群 | internal_cmp | data/core.json:.SCENES.ch2_intro.av[0] |
| #381 | `story.378b3f3d82` | 媽 | internal_cmp | data/core.json:.SCENES.xo_ch2.title |
| #463 | `story.ab644415ce` | 阿福 | dict_key,internal_cmp | data/core.json:.STANDUP[0].who |
| #484 | `story.a4095332c9` | 餓鬼王 | dict_key | data/core.json:.STANDUP[2].who |
| #505 | `story.73cc0d6cb0` | 天花姐 | dict_key | data/core.json:.STANDUP[4].who |
| #569 | `story.81d4aecdad` | 名 | dict_key,internal_cmp | data/core.json:.GHOSTS.xiaozhi.q |
| #570 | `story.0036b6ddd1` | 老殭 | dict_key | data/core.json:.GHOSTS.laojiang.name |
| #571 | `story.bc0307f9e2` | 窮鬼 | dict_key | data/core.json:.GHOSTS.n30_qionggui.name |
| #572 | `story.90d64c6ca7` | 孤寒鬼 | dict_key | data/core.json:.GHOSTS.n30_guhangui.name |
| #578 | `story.ec516b87c0` | 笑死鬼 | dict_key | data/core.json:.GHOSTS.n30_xiaosi.name |
| #580 | `story.23ab603962` | 車禍鬼 | dict_key | data/core.json:.GHOSTS.n30_chehuo.name |
| #583 | `story.21febf34c8` | 牛頭 | dict_key | data/core.json:.ENEMY_T.niutou[2] |
| #587 | `story.6b66b2327d` | 龐總 | dict_key,internal_cmp | data/market_lines.json:.praise.5.who |

碎片清單（concat_fragment）：本 part 冇。
