# 英文第五批 part 1 譯註（data，754 條）— 2026-12-02

輸出：`en/batch5/data_p1.json`（754 條，key 次序同 in_1.json）。工作檔：`work_p1/`（chunks/c00–c03.py 譯文、build.py、mkmap.py 舊譯對照、g.py 查詞）。核對：`check_p1.py`。

## 核對結果
- 條數 754＝754、0 漏 0 空、key 次序一致；佔位符逐條一致（本 part 冇 %s／{x}）；CJK 殘留 0（除下面 7 條查表鍵）；非 ASCII 只有 — · ~ 【】。
- 提示 3 條：兩條括號數差（MECH 屍變「（once）」係補意思；Nopperabo lore 刪咗日文假名括號，因英文字型冇假名）；一條重複（`st_c6_diaosheng.how[0]` yue_only 同 `[1]` 同義，譯同一句）。
- 已掃勿用詞（glossary 勿用欄＋英式拼寫）＝0。

## 未標 flag 但照留中文（請程序組確認）
`nat/codex.json:.LIST[N].reg` 7 條（#698–704：韓、他、泰、馬、歐、日、意）係 `soul_codex.gd:317` 用嚟查 `REG` 字典嘅 key，譯咗會查唔到，所以**照留中文**；顯示文字喺 `.REG.*`（#705–711）已譯（China／Japan／Europe／Korea／Malay/Indonesia／Thailand/Philippines/India／Original Accident Ghosts）。另 `.REG.他`（其他）唔喺本 part。

## 新定譯名（建議補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 屬性 力／智／武 | **Strength／Intelligence／Might** | 「力量型」= Strength-type（跟 batch2）；「智力型」= Intelligence-type；「武力」= Might |
| 嚇功 | **Scare**（Scare Lv，跟 batch2） | 練嚇功＝train their Scare |
| 陰氣 | yin energy | 跟 batch4 |
| 巡陰 | Night Patrol | 跟 batch2 |
| 追擊 | **follow-up strike**（「對腳軟目標追擊」＝follow-up strike on weak-kneed targets；「對嚇彈起目標追擊」＝follow-up strike on targets leaping in fright） | 技能說明統一句式 |
| 嚇退 | frighten back／fright knockback（霸體說明） | 跟 batch3「fright knockback」 |
| 嚇彈起 | leap in fright／fright leap | 跟 glossary H4 |
| 洩氣 | deflate（wilt and deflate／laugh until they deflate） | 新 |
| 能量（敵我技能能量） | energy；削能量＝drain energy；開場能量＝starting energy | 新；同「嚇氣 Fear」分開（TAGS 削＝Fear Drain 照 batch1） |
| 機制警告 MECH | 再生 Regen／分身 clones／反傷 reflect…damage（thorns）／召喚 minion／嚇氣光環 Fear Aura／屍變 rises again／散骨 bone-scatter minions／殼 Shell／突襲 ambush／迷魂 charm／隱 invisible·stealthed／霸體 Unstoppable／飛 Airborne·flyers | 跟 batch3 notes_p1 第 5 點建議 |
| 我方 | our（our Fear gain）／allies | |
| 裝備品級 良／精／絕 | **Fine／Superior／Legendary** | 凡、名唔喺本 part；建議 凡 Common、名 Famous（交統籌對齊其他 part） |
| 魔王（counter camps gang） | Demon King | |
| 番鬼（N30 地區） | "Foreign ghosts"（加引號，表示係俗稱） | |
| 地區 REG | China／Japan／Europe／Korea／Malay/Indonesia／Thailand/Philippines/India／Original Accident Ghosts | |
| 序章／第N章／支線／尾聲（場景標題） | Prologue／Chapter N／Side Story／Epilogue，用「 · 」分隔 | 標題沿用 batch2／3 譯名；尾聲「假條」跟舊譯 The Sick Note |
| 市集考核 | Market Inspection N | |
| 拔營 | breaking camp | |
| 繡球 | embroidered ball | |
| 鋼叉（夜叉） | steel trident | |
| 雜鬼名 NICKS | 粵拼：Ah Keung、Ah Bun、Ah Kuen、Ah Hou、Ah Lin、Ah Lung、Ah Ling、Ah Fatt、Ah Fai、Ah Ying、Ah Tak、Ah Kit、Ah Kwai、Ah Sau、Ah Chun、Ah Wah、Ah Mui、Ah Ben、Ah Choi、Ah Hei、Ah Wong | 豪＝Hou、發＝Fatt 跟 glossary I2；阿旺＝Ah Wong 同黃總 Boss Wong 同拼法，但係唔同名、唔同格式，應該唔會混 |
| 材料（mat 欄） | 「＋」→「 + 」，材料名 Title Case 跟 batch1：Bamboo Strips、Bamboo Paper、Rice Straw、Well Water、Coconut-Shell Charcoal、Toner Powder、Newspaper Pulp、Paper Clothes、Sigh Buns、Plain Buns、Raw Rubber、Straw Rope、Straw Sandals、Banana Leaves、Coconut Milk；新：Pagoda Blossoms、Incense Ash、Mirror Shards、Plastic Buttons、Plastic Rope、Brass Bells、Cinnabar、Tea Ink、Peachwood、Bamboo Leaves、Banana Stems、Banana-Leaf Dye、Salted Eggs、Gold Foil Paper、Tofu Pudding | 青檸＝Lime（D5／D18） |
| 加班是福（金匾 overlay） | OVERTIME IS A PRIVILEGE | D22 |
| 奈河一杯（酒館木匾 overlay） | ONE FOR THE NAIHE | glossary H1 |

## 換梗／難處理
1. **#109 化寶爐…「槐」字拆開＝木＋鬼**：英文唔可以出漢字（字型／CJK 規定），改寫成 "In Chinese, the pagoda tree's name is literally "wood" plus "ghost."" 保留拆字梗。
2. **#539–540 賭鬼「花！」「字！」**（擲銅錢兩面）→ Heads!／Tails!
3. **#285、293、300、318、334、375「本作把這句俗語變成一隻真的鬼」**：屬玩家內容（介紹文化），照譯 "This game turns it into an actual ghost."；「本作原創：」照 batch3 譯 "Original to this game:"。
4. **#315 Hantu Jerangkung lore 尾句「散骨、裝骨等情節是本作演繹」**：按 D31（「本作據此演繹」屬團隊備註）**刪走**，請中文組確認底本一齊刪。
5. **#309（Hantu Galah）、#395（前女友鬼）、#401（二房東）lore 引用「黑色靈異脫口秀 KS08／KS111／KS115」**：照譯 "From the dark supernatural stand-up KS08, "Don't Look Up": …"，保留 KS 編號。**要拍板**：KS 編號係老闆短片系列內部編號，玩家睇唔明；如屬團隊備註（D24），可刪走 "KS08" 只留節目名，或成句刪。#690 係 Hantu Galah 另一份短版 lore（冇 KS 段），已照譯。
6. **#401 二房東自動回覆「收到」**：跟 D22／D30 譯 "Copy that"。文良港＝Setapak；每間五百＝RM500；有事 ApaKhabar（跟 batch3 app 名）。
7. **#295 Gashadokuro lore**：刪咗括號內日文「がしゃどくろ」（字型冇假名），改寫成 "the Gashadokuro"；「並非古籍記載」係考據說明，保留 "Not found in classical texts."。#337 Nopperabo 同樣刪假名。
8. **#332 Mae Nak**：「青檸」＝lime（D5）。
9. **#86、#87 overlay_text** 已用 glossary 定譯，長度 23／17 字元；如圖上位唔夠，備選 "OT IS A PRIVILEGE"。
10. **#164 小鬼「叫我前輩吧」**→ "Call me your elder."（「年輕人」＝Young one，glossary I2）。
11. **#130 「每天的包子分成十份，每個時辰吃一份」**：時辰按 glossary 換小時 → "eat one every two hours"（保留原文「十份」，唔改數）。
12. **#743 區域經理雙排扣外套「多三成說服力，少三成良心」**：裝備說明用數字 "30% more persuasive and 30% less conscientious"。
13. **#454 白無常技能「順便生財」**→ "fortune comes his way"（呼應帽字 Fortune at First Sight）。
14. **#502 討債鬼「紅油一潑」**：照字面 red paint（大馬／香港大耳窿淋紅油），冇加解釋。
15. **#56、#396 前女友鬼「哦」**＝"k."（G3）；#517「我有講錯嗎？」＝"Am I wrong?"（跟 batch1 天賦 Am I Wrong?）。
16. **#555 冒失鬼加入「新成員加入」橫額**＝NEW MEMBER JOINED（D31）。
17. **#61 `ENEMY.huang.why[2]`「不怕電話」**：主語 huang 應係黃總，用 "his"。

## 拿不準／交統籌
- 第 5 點 KS 編號去留（要老闆拍板）。
- 裝備品級 凡／名 嘅英文要同處理 GRADE_N[0]／[3] 嗰個 part 對齊（我建議 Common／Famous）。
- 「能量」我用 energy、「洩氣」用 deflate，係新詞；如其他 part 有唔同譯法，統籌統一時以一個為準。
