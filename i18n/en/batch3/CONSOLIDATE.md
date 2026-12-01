# 英文第三批 跨 part 統一記錄（CONSOLIDATE）— 2026-12-02

範圍：`en/batch3/story_p1–p4.json`（4235 條），對照 batch1（names_ghost／names_item）、batch2（quest）、glossary v3、DECISIONS 1–30、review_p1–p4「交統籌」同 notes_p1–p4 新定譯名。
備份：`story_p1–p4_before_consolidate.json`、`../glossary_before_consolidate.md`。改動腳本同完整 diff：`_consol/apply.py`、`_consol/changes.json`。冇重跑譯者 build 腳本。

## 總結
- 改動 **46 條**（p1 4、p2 10、p3 14、p4 18）；key 次序不變；佔位符（%s/%d、{x}、[標籤]、\n）逐條同改前一致。
- 四個 part 核對腳本重跑：條數 1058／1059／1059／1059 不變，**錯誤 0、空 0**（p2 提示 5、p3 提示 10，全部係已人手核對嘅刪備註括號差）。
- 同一中文原文喺四個 part 嘅異譯：統一前 31 組 → **統一後 0 組**。
- 要老闆拍板：**0 項**。

## 統籌清單落實
| 項目 | 結果 |
|---|---|
| 陰司好好系統＝Netherworld Nice System | p2 `story.f86318aa92` 由 Feel-Good 改；p1 #323、p4 #574／#579 已係。全庫 Feel-Good／Wellbeing＝0 |
| 鬼門＝the Ghost Gate | p1 `story.924b999658` Gates of Hell 改 the Ghost Gate；p4 鬼門關／鬼門開已係。全庫 "Gates of Hell"＝0（「地獄」比喻句照用小寫 hell，屬正常） |
| 陰間新聞台＝Underworld News | p1 `story.8123bb98b5`（標題）、`story.924b999658`（主播）由 Underworld News Network 改；p2、p4 已係 |
| 拍膊頭鬼「喂，兄弟」＝buddy | p3 `story.058f76cca6` "Hey, bro." 改；p4 `story.ba870db116` 同句一併統一為 "Hey, buddy. (Tap) ...Huh, your lamp went out." 全庫 bro 只剩 Bryan（同 gym bro 形容詞） |
| 收到＝Copy that | 四個 part 回覆義全部已係 Copy that（審稿已改）；收件義（got it mom、received a complaint、Instructions received 等）照留。另 p4 黃總「這次照抄」由 "Copy that word for word" 改 "copy it word for word"，免同口頭禪撞 |
| 福報＝privilege | 全部已係（p1 ×4、p2、p3）；blessed＝0 |
| 午夜怪談熱線＝Midnight Ghost Stories Hotline | 全部已係（p3／p4 審稿已改）；Story／Spooky＝0 |
| 橫死路口＝Fatal Crossroads | 全部已係；Untimely Death Crossroads＝0（「橫死組／橫死新鬼」係敵群／雜兵名，照留 Untimely-Death） |
| 新鬼名以 part 2 圖鑑名為準 | 腳本逐個圖鑑名掃 p1／p3／p4：p3 鎌鼬 lore "the kamaitachi" → Kamaitachi、p3 殭屍分級 "White-haired jiangshi" → White-Haired Jiangshi；其餘小寫用法係泛指民間概念（ghost fire 磷火、fox-spirit tales、ghost walls），照留 |

## 其他跨 part 統一（腳本掃出／review 交統籌）
- 陰陽通關署：p2 Yin-Yang Customs Office → **Underworld Border Control**（跟 p1「· Rockbottom Branch」）。
- 黃泉路：p4 the road to the Yellow Springs → **the Road to the Underworld**（跟 p1）。
- 頭七：p2 白無常 "On the seventh night" → **On the Seventh Day**（跟 p1 棟篤笑解釋句）。
- 夜冷村村長：p1 #928 village chief → Village Chief（同女主版同句、glossary 一致）。
- 腳軟：p3 三處 weak at the knees → **weak in the knees**（p4 七處已用，美式較通行）。
- 木乃伊 lore（p3 `story.41d385f04c`）：「本作取舊戲院怪獸片裏…形象」屬 D30 造型備註，刪（p3 審稿列「視乎中文組」，按 D30「美術／造型備註一律刪」處理）。
- Krasue lore（p2 `story.86a05a0e38`）：美術說明已喺審稿後刪走，但 check_story_p2.py 未加白名單，重跑會報 1 錯；已加入 PAREN_OK（非譯文改動）。
- 同一中文原文異譯 31 組（新鬼招募台詞 p1↔p2、p2↔p3、p3↔p4 重複出現、媽媽訊息、牛頭台詞等）：每組揀一個版本全 part 跟。揀法：大多跟較早 part；本官句跟 "alongside this official"（老殭第三人稱規矩）；紙紮車跟 p4 "brand-new ride. No road tax"（較自然、大馬 road tax）；牛頭「鬼差上班」跟 p1 "Ghost bailiff… horn you out"（單數＋牛角梗）。

## 改動明細（46 條）
| part | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| p1 #35 | `story.0645ae79b8` | 本官跳了兩百年，今天准你跟著本官一起跳。 | This official has hopped for two hundred years. Today, you are permitted to hop alongside him. | This official has hopped for two hundred years. Today, you are permitted to hop alongside this official. | 同一中文原文跨 part 統一（跟 p2 story.a69e445a21） |
| p1 #112 | `story.8123bb98b5` | 陰間新聞台 | Underworld News Network | Underworld News | 統籌：陰間新聞台統一 Underworld News |
| p1 #113 | `story.924b999658` | 陰間新聞台，晚上好。農曆七月將近，鬼門預計準時開放。 | Good evening, this is Underworld News Network. With the seventh lunar month approaching, the Gates of Hell are expected to open on schedule. | Good evening, this is Underworld News. With the seventh lunar month approaching, the Ghost Gate is expected to open on schedule. | 統籌：鬼門＝the Ghost Gate（Hell 只用喺 Hell Money）；陰間新聞台＝Underworld News |
| p1 #928 | `story.3de7a81528` | 我現在白天在集團做業務拓展，晚上兼隔壁夜冷村村長。你剛打贏槐林邊那群遊魂？厲害！我幫你報上去了。 | These days I do business development at the Group by day, and by night I'm village chief of Bargain Bin Village next door. You just beat that pack of Wandering Souls at the Edge of the Pagoda Tree Grove? Awesome! I already reported it upstairs for you. | These days I do business development at the Group by day, and by night I'm Village Chief of Bargain Bin Village next door. You just beat that pack of Wandering Souls at the Edge of the Pagoda Tree Grove? Awesome! I already reported it upstairs for you. | Village Chief 大寫（glossary A；同女主版 fem.3850f735a2） |
| p2 #16 | `story.6a1ab81b33` | 叮！檢測到親想開拓陽間供應鏈！很符合本系統的價值觀呢親～不過跨界貿易要拿許可，請親自到陰陽通關署申請。 | Ding! The System detects that you want to expand your supply chain into the living world, dear! That's so aligned with our values~ However, cross-realm trade requires a permit. Please apply in person at the Yin-Yang Customs Office. | Ding! The System detects that you want to expand your supply chain into the living world, dear! That's so aligned with our values~ However, cross-realm trade requires a permit. Please apply in person at Underworld Border Control. | 陰陽通關署：跟 p1 #882「Underworld Border Control · Rockbottom Branch」統一 |
| p2 #140 | `story.f86318aa92` | 叮。【陰司好好系統】溫馨提示：今天已經下班。明天見，親。 | Ding. 【Netherworld Feel-Good System】 friendly reminder: you're off the clock for today. See you tomorrow, dear. | Ding. 【Netherworld Nice System】 friendly reminder: you're off the clock for today. See you tomorrow, dear. | 統籌：陰司好好系統全 part＝Netherworld Nice System（跟 p1 定義句、p4） |
| p2 #199 | `story.247c71d36c` | 頭七讓你回家看一眼，這是規定。看完了嗎？ | On the seventh night, you get to come home for one last look. That's the rule. Done looking? | On the Seventh Day, you get to come home for one last look. That's the rule. Done looking? | 頭七：跟 p1 棟篤笑 the Seventh Day 統一 |
| p2 #563 | `story.fdda0f1fb2` | 少爺，紙紮的也要上班，你說打誰，我就打誰。 | Young Master, paper dolls have to work too. Tell me who to hit, and I'll hit them. | Young Master, even paper girls have to work. Point me at someone and I'll hit them. | 同一中文原文跨 part 統一（跟 p1 story.197c57de5d） |
| p2 #564 | `story.7da4b04b9c` | 包子！有包子就跟你！沒有包子……也先跟著！ | Buns! Got buns, I'm with you! No buns... I'm still with you, for now! | Buns! Got buns, I'm yours! No buns... I'll tag along anyway! | 同一中文原文跨 part 統一（跟 p1 story.7adf7977a5） |
| p2 #565 | `story.92f918bbe9` | 老闆，摸一下，就摸一下而已，村裡的東西我保證不碰。 | Boss, just one touch, only one. I promise I won't touch anything in the village. | Boss, just one touch. Just one. I promise I won't lay a finger on anything in the village. | 同一中文原文跨 part 統一（跟 p1 story.4e60dc272e） |
| p2 #568 | `story.ac3b1fa224` | 有沒有請人？我跳得很快的，不信你看著！ | You hiring? I hop really fast. Don't believe me? Watch! | You hiring? I hop real fast. Don't believe me? Watch! | 同一中文原文跨 part 統一（跟 p1 story.4a99ae9bbf） |
| p2 #569 | `story.6fb3be8b85` | 快點快點，咬完這口我還要回去泡醋！ | Hurry, hurry! After this bite I have to go back and soak in vinegar! | Hurry, hurry! One more bite and I've got to get home and soak in vinegar! | 同一中文原文跨 part 統一（跟 p1 story.e76a7d499c） |
| p2 #570 | `story.912dc0b0cc` | 年輕人，打完才喝，喝完就不記得痛了。 | Young one, drink after the fight. Once you drink, you won't remember the pain. | Young man, fight first, drink after. Once you drink, you won't remember it hurt. | 同一中文原文跨 part 統一（跟 p1 story.7e64e5068c） |
| p2 #572 | `story.ec284e3d19` | 哎喲……我的腰啊，你們站開一點，我要下來了。 | Oh my... my back. Stand clear, everyone, I'm coming down. | Ow... my back... Stand back a bit, everyone. I'm coming down. | 同一中文原文跨 part 統一（跟 p1 story.540a5657ce） |
| p3 #764 | `story.41d385f04c` | 古埃及以香料、麻布處理遺體的木乃伊；本作取舊戲院怪獸片裏「紮滿繃帶、一跛一跛」的形象。 | The mummy: a body preserved by the ancient Egyptians with spices and linen. This game borrows the "bandaged head to toe, limping along" look from old cinema monster movies. | The mummy: a body preserved by the ancient Egyptians with spices and linen. | DECISIONS 24／30：lore 造型說明（本作取…形象）刪 |
| p3 #805 | `story.dd02af839d` | 鬼差上班，沒預約一律排隊，插隊的我頂他出去。 | Ghost runners on duty. No appointment, get in line. Cut in and I'll headbutt you out. | Ghost bailiff on duty. No appointment, get in line. Cut in line and I'll horn you out the door. | 同一中文原文跨 part 統一（跟 p1 story.8b13bc9fc3） |
| p3 #855 | `story.9ff2e69b65` | 吹哨攔截：身邊敵人全都要跟他登記，衝過來的馬上腳軟。 | Blows his whistle and intercepts: every nearby enemy has to register with him first. Anyone charging in goes weak at the knees. | Blows his whistle and intercepts: every nearby enemy has to register with him first. Anyone charging in goes weak in the knees. | 腳軟狀態統一 weak in the knees（美式較通行；p4 7 處已用） |
| p3 #893 | `story.036c94454a` | 你們村的包子，我一口就吃光；連蒸籠都不留給你。 | Your village's buns? I'll finish them in one bite. I won't even leave you the steamer. | Your village's buns? I'd finish them in one bite. I wouldn't even leave you the steamer. | 同一中文原文跨 part 統一（跟 p2 story.88b0a92ecc） |
| p3 #894 | `story.dab2d5716b` | 你在我頭頂上蓋房子，有沒有問過我？ | You're building houses on top of my head. Did you ever ask me? | You're building houses on top of my head. Did you ask me first? | 同一中文原文跨 part 統一（跟 p2 story.a94b387163） |
| p3 #897 | `story.0c125114a7` | 你們那個 Penanggal 要泡醋？我不用，我自己會發光。 | That Penanggal of yours has to soak in vinegar? Not me. I glow all by myself. | Your Penanggal has to soak in vinegar? Not me. I glow on my own. | 同一中文原文跨 part 統一（跟 p2 story.9f7f2d58c9） |
| p3 #898 | `story.b952262715` | 我們是一個大家庭；所以今晚，你們全家一起加班。 | We're one big family here. So tonight, your whole family works overtime. | We are one big family. So tonight, your whole family works overtime. | 同一中文原文跨 part 統一（跟 p2 story.13cb91e70c） |
| p3 #899 | `story.d6fc98040f` | 你們村最出名的是包子？我只喝酒，不吃包子。 | Your village is famous for its buns? I only drink. I don't do buns. | Your village is famous for buns? I only drink. I don't eat buns. | 同一中文原文跨 part 統一（跟 p2 story.1bdd09dacd） |
| p3 #911 | `story.6386927713` | 老殭與 Pocong 同時在場：一齊跳，全場腳軟。 | Old Jiangshi and Pocong both on the field: they hop together, and every enemy goes weak at the knees. | Old Jiangshi and Pocong both on the field: they hop together, and every enemy goes weak in the knees. | 腳軟狀態統一 weak in the knees（美式較通行；p4 7 處已用） |
| p3 #917 | `story.6066611cf8` | 牛頭頂、馬面踏：前排一行敵人嚇彈起再腳軟。 | Ox-Head butts, Horse-Face stomps: the enemy front row leaps in fright, then goes weak at the knees. | Ox-Head butts, Horse-Face stomps: the enemy front row leaps in fright, then goes weak in the knees. | 腳軟狀態統一 weak in the knees（美式較通行；p4 7 處已用） |
| p3 #925 | `story.80b6dabc1e` | 民間殭屍分級：白毛殭屍→旱魃，老殭是七品官殭 | Folk jiangshi ranks: White-haired jiangshi -> Hanba. Old Jiangshi is a seventh-rank official jiangshi | Folk jiangshi ranks: White-Haired Jiangshi -> Hanba. Old Jiangshi is a seventh-rank official jiangshi | 新鬼名跟 part 2 圖鑑名 White-Haired Jiangshi |
| p3 #1007 | `story.bedbd05a31` | 燒下來就是新車，不用牌照費，不用加油。 | Burned down brand new. No license fee, no gas. | Burn it down and it's a brand-new ride. No road tax, no gas. | 同一中文原文跨 part 統一（跟 p4 story.4d4ee7eb5a） |
| p3 #1023 | `story.058f76cca6` | 喂，兄弟。（拍）……咦，你的燈滅了喔。 | Hey, bro. (Pat) ...Huh, your lamp went out. | Hey, buddy. (Tap) ...Huh, your lamp went out. | 統籌：拍膊頭鬼「兄弟」＝buddy（Bro 留畀 Bryan）；同 p4 同句統一 |
| p3 #1034 | `story.d598f748f8` | 日本甲信越等地傳說：旋風中的「鎌鼬」三隻一組，一隻推倒人、一隻用鐮刀般的爪割開皮肉、一隻敷藥，所以傷口很深卻不痛也不流血。 | A legend from the Hida region of Gifu Prefecture, Japan: the kamaitachi travel the whirlwind in threes. One knocks you down, one slices your skin open, and one applies medicine, so the wound is deep but neither hurts nor bleeds. | A legend from the Hida region of Gifu Prefecture, Japan: the Kamaitachi travel the whirlwind in threes. One knocks you down, one slices your skin open, and one applies medicine, so the wound is deep but neither hurts nor bleeds. | 新鬼名跟 part 2 圖鑑名 Kamaitachi（同 p4 Ushi-oni／Nekomata 處理） |
| p4 #101 | `story.1b9f8fa5d1` | 一年只上一天班，今天就是那天，快點搞定他們。 | I work one day a year. Today's the day, so let's wrap this up. | One day of work a year, and today's the day. Let's wrap these guys up fast. | 同一中文原文跨 part 統一（跟 p3 story.e638292e0e） |
| p4 #102 | `story.d4abc943eb` | 我吐口氣你就有樓住，不過不包產權。 | One breath from me and you've got a place to live. Title deed not included. | One breath from me and you've got a building to live in. Title deed not included. | 同一中文原文跨 part 統一（跟 p3 story.ba034b18df） |
| p4 #103 | `story.f6ab0bb9bb` | 打完我來收拾殘局，地上那些我全包了。 | After the fight, I'll handle the cleanup. Everything on the floor is mine. | When the fighting's done, I'll clean up. Everything on the floor, I've got it covered. | 同一中文原文跨 part 統一（跟 p3 story.bd12189134） |
| p4 #104 | `story.6825b1b9bb` | 幫我把骨頭送回家鄉，我就幫你把人找回來。 | Help me send my bones home, and I'll help you bring your people back. | Take my bones home for me, and I'll bring your people back for you. | 同一中文原文跨 part 統一（跟 p3 story.ebcf0d4422） |
| p4 #106 | `story.083976d430` | 我的頭出去逛逛街，身體留下來幫你看著。 | My head's going out for a stroll. The body stays here to keep an eye on things for you. | My head's going out to walk around town. My body'll stay here and keep an eye on things for you. | 同一中文原文跨 part 統一（跟 p3 story.b9c2427c2d） |
| p4 #108 | `story.b0036bb53a` | 嗚嚕嗚嚕……我說「謝謝收留」啊，你聽不懂嗎？ | Mrrbl mrrbl... I said "thanks for having me." Can't you understand? | Mrrbl mrrbl... I said "thanks for having me." You didn't get that? | 同一中文原文跨 part 統一（跟 p3 story.c6a98561a0） |
| p4 #109 | `story.ba870db116` | 喂，兄弟。（拍）……咦，你的燈滅了喔。 | Hey, buddy. (tap) ...Oh. Your lamp went out. | Hey, buddy. (Tap) ...Huh, your lamp went out. | 同句跨 part 統一（p3 story.058f76cca6） |
| p4 #110 | `story.14146db295` | 師傅，去前面那裡，不用找錢。 | Driver, up ahead there. Keep the change. | Driver, just up ahead. Keep the change. | 同一中文原文跨 part 統一（跟 p3 story.076828060b） |
| p4 #111 | `story.cccc7ceced` | 來，請你吃雞腿，吃完我帶你進山走走。 | Here, have a drumstick. After you eat, I'll take you for a walk in the hills. | Come, my treat, chicken drumsticks. After that, I'll take you for a walk in the hills. | 同一中文原文跨 part 統一（跟 p3 story.e9ffd28f84） |
| p4 #112 | `story.73aa1a93f4` | 我們三兄弟，推、砍、擦藥，一條龍服務。 | Us three brothers: push, slash, patch you up. Full service. | Us three brothers: push, slash, ointment. One-stop service. | 同一中文原文跨 part 統一（跟 p3 story.aacdc55de0） |
| p4 #113 | `story.2e0b1dc506` | 前面沒路了，要過就敲一下我的腳，敲對位置才行。 | No way through. If you want past, tap my feet. Gotta hit the right spot. | No road ahead. If you want past, tap my feet. And it has to be the right spot. | 同一中文原文跨 part 統一（跟 p3 story.d9749538fb） |
| p4 #114 | `story.1ff628634e` | 越髒我越開心，你們盡情把它弄亂。 | The dirtier, the happier I am. Go ahead, make a mess. | The dirtier the better. Go ahead, make a mess. | 同一中文原文跨 part 統一（跟 p3 story.e29ab81ac1） |
| p4 #115 | `story.bd0eb65637` | 睡醒不知道自己在哪？不用謝，是我弄的。 | Woke up not knowing where you are? No need to thank me. That was me. | Woke up and don't know where you are? Don't thank me. That was my doing. | 同一中文原文跨 part 統一（跟 p3 story.270b101f27） |
| p4 #116 | `story.fc488aa9c1` | 我這一百多對眼睛，誰躲起來我都看得到。 | With my hundred-plus pairs of eyes, nobody hides from me. | A hundred-odd pairs of eyes. Whoever's hiding, I can see them. | 同一中文原文跨 part 統一（跟 p3 story.6551ce92b3） |
| p4 #117 | `story.40932528d6` | 先照一下吧，照完你就知道自己是什麼東西。 | Take a look first. Then you'll know what you really are. | Have a look first. After that, you'll know what you really are. | 同一中文原文跨 part 統一（跟 p3 story.98b8dc4174） |
| p4 #207 | `story.6bd3494937` | 不行了不行了！奈何橋塞到黃泉路去了！ | This is bad, this is bad! The line for Naihe Bridge is backed up all the way down the road to the Yellow Springs! | This is bad, this is bad! The line for Naihe Bridge is backed up all the way down the Road to the Underworld! | 黃泉路：跟 p1 #86 The Road to the Underworld（地府一律 Underworld） |
| p4 #557 | `story.b71018c8fb` | 好！這次照抄！第五頁「經驗教訓」呢？ | Good! Copy that word for word! And page five, "Lessons Learned"? | Good! This time, copy it word for word! And page five, "Lessons Learned"? | 「收到」＝Copy that 已係口頭禪；黃總「照抄」唔好寫成 "Copy that"，免誤讀（p4 審稿建議） |
| p4 #701 | `story.441bcbb88e` | 21:15\|還有，你的學債信寄回家了，我一起燒下去給你了 | 21:15\|Also, your student loan letter came to the house. I burned it down to you with everything else | 21:15\|Also, your student loan letter came to the house. I burned it down to you with the rest | 同一中文原文跨 part 統一（跟 p1 story.e524d44c48） |

## glossary.md（v4）
- C 表：三更嬸「待」→ **Auntie Midnight**（D27）。
- 新增 **H 節「第三批新定譯名」**：H1 系統／機構／地點、H2 人物／稱呼／口頭禪、H3 新鬼圖鑑名（part 2 codex）、H4 物品／梗／戰鬥術語；每項列「勿用」舊譯（Feel-Good／Wellbeing、Underworld News Network、Gates of Hell、Spooky、Noted／Got it、blessed、Hey, bro（非 Bryan）、Untimely Death Crossroads、Yin-Yang Customs Office、Yellow Springs、worker ghost、the Brain、tiffin carrier、Pallbearer 等）。

## 交中文組
1. 底本開發備註同 D24／D30 一齊刪：STORY_BIBLE ×7（p2 龐總、p3 ×5、地府流程 LINK）、Jembalang「原擬 Orang Minyak」、犼「出處待核對」、龐總「立繪暫代圖」、Krasue「本作不畫內臟」、Teke Teke 造型、畫皮「老闆短劇」、Kapre 煙斗、審批官「不寫成神」、年獸「本作如實註明」、紙紮手機／紙紮車／搭的士鬼「不畫品牌車款」、Manananggal「斷口以煙霧收口」、**木乃伊「本作取…形象」（本次新刪，請確認）**。
2. 底本過時（重抽時跟現行檔）：Kapre 雪茄、聶小倩「朽骨想遷葬」、鎌鼬、塗壁、垢嘗、牛鬼「一堆蜘蛛腳」、Hantu Bonceng lore、Mae Nak 青檸各句。
3. fem 線：女主仍寫「少爺」「陳大福」「福哥／員工證／二十三樓」，英文已按 D30 寫 Miss、照譯 Chan Tai Fook／Brother Fook；中文如要改，英文跟改。
4. p1 講者欄「唧……唧唧。」（`story.2c768c79c5`）疑抽字錯位。

## 交程序組
1. dict_key／internal_cmp 照留中文（p1 45 條、p2 趕屍匠／靈／煞／凡、p4 遊魂阿強、p3 `mech:召喚` 未標 flag）；顯示名建議：趕屍匠 Corpse Driver、遊魂阿強 Ah Keung the Wanderer、靈／煞／凡 Spirit／Fiend／Common（未定）、機制／嚇法標籤見 notes_p1 第 5 點。
2. `{少爺}` 具名佔位符（p2）英文版要替換 Young Master／Miss；tavern 姓名碎片（林 Lam／明 Ming）拼接要加空格、英文次序。
3. 頭像單字（黃 W、組 G、升 L、診 W、街 N）、交接便條 overlay 英文長度、手機訊息 emoji 字型。
4. 化寶爐建築名 Joss Furnace（Title Case）vs 台詞 joss furnace；desc 內「+25% damage」如確認唔經 % 格式化可加返 damage（p3 #944）。
5. batch1 `names_ghost.json` 仍有「長臂凍檸茶＝Long-Arm Iced Lemon Tea」舊條，合併以 Lime 為準。

## 未改（判斷後保留）
- p1 賒帳簿 IOU ledger／tab book、p2 teacher／professor 等純 part 內措辭建議：唔屬跨 part，留畀譯者下輪。
- p3 搭的士鬼 lore「冥紙」joss money vs 標題 Hell Money：意思冇錯，未改。
- 「地獄」作比喻（已經熬過地獄、收錢要入地獄）用小寫 hell：唔係地府專名，唔受「Hell 只留畀 Hell Money」限制。
