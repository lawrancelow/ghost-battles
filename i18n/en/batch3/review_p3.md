# 英文第三批 part 3（劇情 story）獨立審稿記錄 — 2026-12-02

範圍：`batch3/in_3.json` 1059 條（甘榜夜路後段、南下古道、河口蕉園、橫死路口、地府集團；newghost／newghost2 新鬼稱號、特性、lore、台詞、技能、組合、雜兵），譯文 `en/batch3/story_p3.json`。逐條對照 zh／speaker／上下文睇晒；另用腳本：(1) 按 refs 對比遊戲現行檔 `/home/claude/wt/int/godot/data/`（揾出底本過時 18 處）；(2) 對 batch1 names、batch2、part 1／2 共用譯名；(3) 系統 dear、阿福驚嘆號、同句異譯。

## 總評
- 審過 1059 條：**必改 35 條（已直接改入 story_p3.json）**，建議 8 條（未改），要老闆拍板 0 項。
- 整體質素高：角色聲線（系統 dear~、阿福 deadpan 冇驚嘆號、小紙 Young Master、老殭 this official、車禍鬼「三點跟進」）穩定；溫情位（Mae Nak、TBD 船票、2:47 錶、聻 004719）收得克制；古籍引文譯得準。必改分佈：**DECISIONS 24/26 lore 開發備註／美術說明未刪 13 條**、**DECISIONS 25/26 底本過時未跟現行檔 11 條**（Kapre、聶小倩、鎌鼬、塗壁、垢嘗；Kapre lore 兩類都計，合共 23 條）、共用譯名 5 條、D22「收到」2 條、錯譯／唔自然 5 條（TBD 標題、漂來的椰子、貨要準時到、停車格兩句）。
- 備份：`story_p3_before_review.json`（改前原檔）。key 次序不變，diff 正好 35 行。

## DECISIONS 18–29 落實情況
- 18／5 青檸：#256、#264、#271、#286、#289、#297 全部 lime（Long-Arm Iced Lime Tea／iced lime tea），同現行檔（已改「青檸」）一致，無需改。
- 21：本 part 無餓鬼王喉嚨句。
- 22：「福報」#148 已係 privilege；**「收到」#552、#560 改 Copy that**。
- 24：lore 開發備註 **13 條已刪**（見必改表：STORY_BIBLE ×5、本作不畫品牌／車款 ×3、Teke Teke 造型、畫皮「老闆短劇」、Kapre 煙斗、審批官「不寫成神」、年獸「本作如實註明」）。
- 25／26：現行檔 18 處過時中，6 處青檸譯者已跟；**Kapre 5 條、聶小倩 2 條、鎌鼬 1、塗壁 2、垢嘗 1 共 11 條譯者跟咗舊底本，已改跟現行檔**；Kapre lore 譯者自加嘅 "(Drawn here with a smoking pipe; no brands shown.)" 已刪。Kapre 台詞 #757／#880「先坐下抽口煙」現行檔未改，照留 "have a smoke"（雪茄亦係 smoke，唔衝突）。
- 27：橫死路口＝Fatal Crossroads（本 part 全部已係）；抬棺鬼本 part 只做講者、台詞冇直呼，無 Pallbearer 殘留，跟 Coffin-Bearer Ghost（講者標籤由程序組／part 2 處理）。總裁辦、三更嬸、Bryan 兄弟本 part 冇出現。
- 29：遊戲正式名本 part 無涉及。

## 必改（已改入 story_p3.json）
| # | key | 原文（底本） | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 133 | `story.8049415108` | 偵測到高級殭屍一名，品級：七品！親，打倒他，這張地圖的目標就完成了。 | High-ranking jiangshi detected. Rank: Seventh Grade! Dear, defeat him and this map's goal is complete~ | High-ranking jiangshi detected. Rank: Seventh! Dear, defeat him and this map's goal is complete~ | 七品譯法統一：標題 #129 Seventh Rank、#895 seventh rank、batch1「7th Rank」；"Seventh Grade" 似學校年級 |
| 245 | `story.7b8d390e3b` | 午夜怪談熱線，FM 4.44。現在是河口路況報告時間。 | Midnight Ghost Story Hotline, FM 4.44. Time for the estuary traffic report. | Midnight Ghost Stories Hotline, FM 4.44. Time for the estuary traffic report. | 節目名跟 part 1（已審）：Midnight Ghost Stories Hotline |
| 290 | `story.e46a2e2594` | 待定 | To Be Decided | To Be Determined | TBD 通行全寫係 To Be Determined；標題同 #294 阿福寫嘅 "TBD" 要對得上 |
| 319 | `story.d97bac363b` | 漂來的椰子 | Driftwood Coconuts | Coconuts Adrift | driftwood 係浮木，唔係形容詞「漂來的」；椰子唔係木 |
| 353 | `story.762721895e` | 午夜怪談熱線，插播一首點唱。 | Midnight Ghost Story Hotline. We interrupt for a song request. | Midnight Ghost Stories Hotline. We interrupt for a song request. | 同上 |
| 372 | `story.2fc3c5262b` | 貨要準時到！公司說風浪再大都要開船！全體回崗位！ | The cargo arrives on schedule! The company says we sail no matter how rough the sea! All hands, back to your stations! | The cargo must arrive on schedule! The company says we sail no matter how rough the sea! All hands, back to your stations! | 「貨要準時到」係命令；舊譯 arrives 似陳述句，同後面 "sail no matter how rough" 語氣唔夾 |
| 381 | `story.ef17b9a422` | 午夜怪談熱線，河口路況更新：紅樹林深處、沉船灘的四個王全部被打倒，河口蕉園正式解放。 | Midnight Ghost Story Hotline, estuary traffic update: all four bosses of the Deep Mangroves and Shipwreck Beach are down. The Estuary Banana Grove is officially liberated. | Midnight Ghost Stories Hotline, estuary traffic update: all four bosses of the Deep Mangroves and Shipwreck Beach are down. The Estuary Banana Grove is officially liberated. | 同上 |
| 400 | `story.5b9fa0594b` | 地點：舊墳場停車場。事主：一名自拍時退後一步的男子。狀態：仍在補拍。 | Location: Old Graveyard Car Park. Party involved: a man who took one step back while taking a selfie. Status: still retaking it. | Location: Old Cemetery Car Park. Party involved: a man who took one step back while taking a selfie. Status: still retaking it. | batch1 地圖名：野外區 舊墳場停車場＝Old Cemetery Car Park |
| 487 | `story.585d2ffeca` | 少爺，這些車位……一格一個。 | Young Master, these parking bays... one per space. | Young Master, these parking bays... one in each. | "parking bays... one per space" 重複兼讀唔明；原意「一格一個（墳）」 |
| 488 | `story.708616d155` | 以前也是一格一個。 | It was one per space before too. | It was one in each before, too. | 同上，對應改 |
| 552 | `story.bf291af7c0` | 回覆他：「已收到。今晚開攤，不用填表。」 | Reply: "Received. Opening tonight. No forms required." | Reply: "Copy that. Opening tonight. No forms required." | DECISIONS 22「收到」＝Copy that（全批統一；阿福用上司口頭禪反過來回總部，呼應第 6 章「不收到」梗） |
| 560 | `story.e7543a9b7e` | ……收到，親。 | ...Noted, dear. | ...Copy that, dear. | DECISIONS 22：「收到」＝Copy that（舊譯 Noted） |
| 712 | `story.22a64704d6` | 日本都市傳說「テケテケ」：被列車撞成兩截的女子，用手肘在地上爬行，發出「テケテケ」聲（1970–80 年代流傳）。本作畫成年女子、腰下以煙霧收口。 | Teke Teke, a Japanese urban legend: a woman cut in two by a train who drags herself along the ground on her elbows, making a "teke-teke" sound (circulated in the 1970s and '80s). Drawn here as an adult woman whose body trails off into smoke below the waist. | Teke Teke, a Japanese urban legend: a woman cut in two by a train who drags herself along the ground on her elbows, making a "teke-teke" sound (circulated in the 1970s and '80s). | DECISIONS 24/26：「本作畫成年女子、腰下以煙霧收口」係美術說明，刪 |
| 732 | `story.d72cef89dd` | 清代蒲松齡《聊齋志異·畫皮》：青面獠牙的厲鬼把人皮鋪在榻上，執彩筆描畫，披上便化作美女。本作造型與老闆的《畫皮》短劇刻意區分。 | "The Painted Skin," from Pu Songling's Qing-dynasty Strange Tales from a Chinese Studio: a blue-faced, fanged demon spreads a human skin on a couch, paints it with a colored brush, then puts it on and becomes a beautiful woman. This character's design is deliberately distinct from the boss's own "Painted Skin" short drama series. | "The Painted Skin," from Pu Songling's Qing-dynasty Strange Tales from a Chinese Studio: a blue-faced, fanged demon spreads a human skin on a couch, paints it with a colored brush, then puts it on and becomes a beautiful woman. | DECISIONS 24：「本作造型與老闆的《畫皮》短劇刻意區分」係開發備註（仲提到老闆），刪 |
| 754 | `story.248db7a755` | 樹頂食大煙 | Smoking Up in the Treetop | Treetop Cigar Break | DECISIONS 25/26：現行檔已改「樹頂食雪茄」；跟 batch1 Kapre 物品 Treetop Cigar Smoke／A Puff of Cigar |
| 755 | `story.0571069bcc` | 整天坐在樹頂抽煙斗，叫他下來得等他抽完。 | Sits up in a tree smoking all day. Want him to come down? Wait till he finishes his smoke. | Sits up in a tree puffing a big cigar all day. Want him to come down? Wait till he finishes it. | DECISIONS 25/26：現行檔已改「食大雪茄」（底本仍寫煙斗） |
| 756 | `story.8efa981d88` | 菲律賓民間 Kapre：住在大樹上、渾身黑毛的高大巨怪，愛抽大煙（本作畫成煙斗冒煙，不畫任何品牌）。 | Kapre of Philippine folklore: a towering, hairy black giant who lives in big trees and loves smoking huge cigars. (Drawn here with a smoking pipe; no brands shown.) | Kapre of Philippine folklore: a towering, hairy black giant who lives in big trees, a huge cigar forever in hand. | DECISIONS 26：刪譯者加嘅「(Drawn here with a smoking pipe; no brands shown.)」美術說明；內容跟現行檔「手上長年一支大雪茄」 |
| 768 | `story.5ba27f4076` | 港式紙紮祭品：清明、掃墓時燒給先人的紙紮手機（本作不寫任何品牌）；第 2 章媽媽燒下來的，就是這一部。 | A Hong Kong-style paper offering: paper phones burned for ancestors at Qingming and grave-sweeping (no brands named in this game). The one Mom burns in Chapter 2 is this very phone. | A Hong Kong-style paper offering: paper phones burned for ancestors when sweeping graves at Qingming. The one Mom burns in Chapter 2 is this very phone. | DECISIONS 24/26：刪「（本作不寫任何品牌）」；順手將「清明、掃墓時」寫順 |
| 772 | `story.23d8b58d96` | 港式紙紮祭品：燒給先人代步的紙紮車（本作不畫真實車款）；第 5 章媽媽燒下來的「紙紮跑車」。 | A Hong Kong-style paper offering: paper cars burned so ancestors can get around (no real car models drawn in this game). The "paper sports car" Mom burns in Chapter 5. | A Hong Kong-style paper offering: paper cars burned so ancestors can get around. The "paper sports car" Mom burns in Chapter 5 is one of these. | DECISIONS 24/26：刪「（本作不畫真實車款）」；尾句補完整 |
| 776 | `story.a46eddf93f` | 本作原創（STORY_BIBLE 支線角色）：地府集團物流部，負責把陽間家屬燒下來的紙紮、衣物送到收件鬼手上。 | Original to this game (STORY_BIBLE side character): Underworld Group Logistics Department, responsible for delivering the paper offerings and clothes burned by families in the living world to the ghosts they're addressed to. | Original to this game: Underworld Group Logistics Department, responsible for delivering the paper offerings and clothes burned by families in the living world to the ghosts they're addressed to. | DECISIONS 24：刪內部文件名「STORY_BIBLE 支線角色」（同 part 2 #417 處理一致） |
| 784 | `story.bf7e6f4a17` | 民間地府傳說裏掌簿冊、審案的文官；本作把地府寫成公司，這個位叫「集團審批部・陰司審批官」，只寫成公務員，不寫成神。 | In folk Underworld legend, the civil official who keeps the registers and tries cases. Since this game writes the Underworld as a company, the post is called "Group Approvals Department · Netherworld Approvals Officer," written strictly as a civil servant, never as a god. | In folk Underworld legend, the civil official who keeps the registers and tries cases. Since this game writes the Underworld as a company, the post is called "Group Approvals Department · Netherworld Approvals Officer." | DECISIONS 24：「只寫成公務員，不寫成神」係寫作守則（避宗教），唔係玩家內容，刪 |
| 788 | `story.6f6640ccb2` | 本作原創（STORY_BIBLE 支線角色）：地府「投胎辦事處」的櫃位職員，投胎要攞籌、填表、輪候。 | Original to this game (STORY_BIBLE side character): a counter clerk at the Underworld "Reincarnation Office." To be reborn, you take a number, fill out forms, and wait your turn. | Original to this game: a counter clerk at the Underworld "Reincarnation Office." To be reborn, you take a number, fill out forms, and wait your turn. | 同上 |
| 792 | `story.11f67c0a15` | 本作原創（STORY_BIBLE 夜冷村員工①）：隔壁夜冷村的閘口保安，最要緊的就是「登記」。 | Original to this game (STORY_BIBLE, Bargain Bin Village Staff #1): the gate guard at neighboring Bargain Bin Village. Nothing matters more to him than "registration." | Original to this game: the gate guard at neighboring Bargain Bin Village. Nothing matters more to him than "registration." | 同上（STORY_BIBLE 夜冷村員工①） |
| 796 | `story.059dfb9447` | 本作原創（STORY_BIBLE 夜冷村員工②）：夜冷村的推銷員，專向新鬼推銷墓地、紙紮套餐。 | Original to this game (STORY_BIBLE, Bargain Bin Village Staff #2): Bargain Bin Village's salesman, who pitches burial plots and paper-offering packages to new ghosts. | Original to this game: Bargain Bin Village's salesman, who pitches burial plots and paper-offering packages to new ghosts. | 同上（STORY_BIBLE 夜冷村員工②） |
| 836 | `story.a0920bbf5f` | 大煙圈 | Giant Smoke Ring | Cigar Smoke Ring | DECISIONS 25/26：現行檔技能名「雪茄煙圈」 |
| 837 | `story.d69bbb808f` | 噴出一個大煙圈罩住隊友，圈裡的不怕迷魂；圈外的敵人吸煙吸到咳嗽。 | Blows a giant smoke ring over his allies. Inside the ring, they're immune to charm. Enemies outside breathe in the smoke and start coughing. | Blows a cigar smoke ring over his allies. Inside the ring, they're immune to charm. Enemies outside breathe in the smoke and start coughing. | DECISIONS 25/26：現行檔「噴一個雪茄煙圈」 |
| 919 | `story.ebe97c0a07` | 地府流程：審批完先到投胎輪候（STORY_BIBLE 地府公司化） | Underworld process: get approved, then join the reincarnation waiting list (STORY_BIBLE: the Underworld as a corporation) | Underworld process: get approved, then join the reincarnation waiting list | DECISIONS 24：刪「（STORY_BIBLE 地府公司化）」內部備註 |
| 990 | `story.3cc0cd0229` | 民間過年傳說：「年」是頭生獨角的猛獸，每到除夕出來害人畜，怕紅色、火光和爆竹聲，於是有貼揮春、燒爆竹「過年」的習俗。此說屬近代流行版本，古籍未見，本作如實註明。 | Folk New Year legend: the "Nian" is a fierce one-horned beast that comes out every New Year's Eve to harm people and livestock. It fears the color red, firelight and the bang of firecrackers, hence the customs of hanging red couplets and setting off firecrackers to "pass the Nian." This is a popular modern version not found in ancient texts, and the game says so plainly. | Folk New Year legend: the "Nian" is a fierce one-horned beast that comes out every New Year's Eve to harm people and livestock. It fears the color red, firelight and the bang of firecrackers, hence the customs of hanging red couplets and setting off firecrackers to "pass the Nian." This is a popular modern version not found in ancient texts. | DECISIONS 24：「本作如實註明」係製作方自述，刪；「近代流行版本、古籍未見」係玩家資訊，保留 |
| 1000 | `story.d42730337e` | 骨灰想返鄉 | Her Bones Want to Go Home | Bones Awaiting Reburial | DECISIONS 25/26＋老闆已定稱號「朽骨想遷葬」（現行檔已改）；舊譯 Go Home 冇咗「遷葬」 |
| 1001 | `story.630ee7c507` | 被人逼著做事做了很多年，最大心願是有人幫她撿骨送回家鄉。 | Forced to do others' bidding for years. Her greatest wish is for someone to gather her bones and take them back to her hometown. | Forced to do others' bidding for years. Her greatest wish is for someone to gather her bones and rebury them. | DECISIONS 25：現行檔「幫手收骨遷葬」（底本「送回家鄉」） |
| 1026 | `story.c18e8d3add` | 香港都市傳說：的士司機深夜載客往墳場一帶，翌日點算車資，才發現收到的鈔票變成了冥鏹。（本作不畫任何真實車款、車行標誌或車牌。） | Hong Kong urban legend: a taxi driver takes a late-night fare out near a cemetery, and when he counts the takings the next day, the banknotes have turned into Hell Money. (No real car models, taxi company logos or license plates are drawn in this game.) | Hong Kong urban legend: a taxi driver takes a late-night fare out near a cemetery, and when he counts the takings the next day, the banknotes have turned into Hell Money. | DECISIONS 24/26：刪「（本作不畫任何真實車款、車行標誌或車牌。）」美術說明 |
| 1034 | `story.d598f748f8` | 日本甲信越等地傳說：旋風中的「鎌鼬」三隻一組，一隻推倒人、一隻用鐮刀般的爪割開皮肉、一隻敷藥，所以傷口很深卻不痛也不流血。 | A legend from Koshinetsu and other regions of Japan: the "kamaitachi" travel the whirlwind in threes. One knocks you down, one slices your skin with sickle-like claws, and one applies medicine, so the wound is deep but neither hurts nor bleeds. | A legend from the Hida region of Gifu Prefecture, Japan: the kamaitachi travel the whirlwind in threes. One knocks you down, one slices your skin open, and one applies medicine, so the wound is deep but neither hurts nor bleeds. | DECISIONS 25：現行檔改為「岐阜縣飛驒一帶」、刪「鐮刀般的爪」；譯者跟咗舊底本 |
| 1037 | `story.5cd31548ab` | 站在路中間不動；你要過，就得懂得敲他的腳。 | Stands in the middle of the road and won't budge. If you want past, you have to know to tap his feet. | Stands in the middle of the road and won't budge. If you want past, you have to know to sweep a stick along his base. | DECISIONS 25：現行檔「要識用棍掃佢牆腳」（底本「敲他的腳」） |
| 1038 | `story.b80f36fc72` | 日本九州（筑前、豐前一帶）傳說：夜行時前面忽然出現一道看不見的牆，左右都繞不過；柳田國男《妖怪談義》記載，用棍子敲牆腳，牆就會消失。 | A legend from Kyushu (around Chikuzen and Buzen): walking at night, an invisible wall suddenly appears in front of you, impossible to go around left or right. Yanagita Kunio's Yokai Dangi records that knocking a stick at the foot of the wall makes it vanish. | A legend from Kyushu (around Chikuzen and Buzen): walking at night, an invisible wall suddenly appears in front of you, impossible to go around left or right. Yanagita Kunio's "Yokai Meii" (1938, later collected in Yokai Dangi) records that sweeping a stick along the foot of the wall makes it vanish (hitting it higher up does nothing). | DECISIONS 25：現行檔改出處為〈妖怪名彙〉（1938，後收入《妖怪談義》）、「掃牆腳」、補「（打上面就冇用）」 |
| 1041 | `story.8c23827fb9` | 越髒越開心；全村最受歡迎的員工，因為他肯洗廁所。 | The dirtier it is, the happier he is. Most popular employee in the village, because he'll clean the toilets. | The dirtier it is, the happier he is. Most popular employee in the village, because he'll clean the bathrooms. | DECISIONS 25：現行檔「洗沖涼房」（底本「洗廁所」）；同標題 Bathroom Cleaning Specialist 一致 |

## 建議（未改）
| # | key | 原文 | 現譯 | 建議 | 理由 |
|---|---|---|---|---|---|
| 806 | `story.4632477557` | 陰間入職處・審核組 | Underworld Onboarding Office · Vetting | …· Vetting Desk | 同 #802「· Take-a-Number Desk」並列，結構對稱較好 |
| 871／721 | `story.dbb592ba1d` 等 | 我的骨頭比你老闆的嘴還硬 | My bones are harder than your boss is stubborn. | My bones are harder than your boss's excuses. | 「嘴硬」＝死不認錯；現譯文法對但讀落拗口 |
| 944 | `story.97880b9ecd` | 對「隱」「分身」「屍變」敵人傷害 +25% | deal +25% to Stealth, Clone and Reanimating enemies | +25% damage vs. Stealth, Clone and Reanimating enemies | 現譯冇 damage 字；譯者避「% d」係怕程式當佔位符，如程序組確認 desc 唔經 % 格式化就可加返 |
| 1023 | `story.058f76cca6` | 喂，兄弟。（拍） | Hey, bro. (Pat) | Hey, pal. (Pat) | D27 Bro／bros 係 Bryan 專屬口頭禪；拍膊頭鬼用 pal 免撞 |
| 764 | `story.41d385f04c` | 本作取舊戲院怪獸片裏「紮滿繃帶、一跛一跛」的形象 | This game borrows the … look from old cinema monster movies. | 視乎中文組：如當美術說明刪，英文跟刪 | 似角色設計出處（同牛頭「本作寫成大堂職員」同類，屬可留），但帶「形象」字眼近 D26 美術說明，未動 |
| 1025 | `story.d9d6ef8e34` | 收到的是冥紙 | paid in joss money | paid in Hell Money | 標題 #1024 用 Hell Money，同一隻鬼統一較順；joss money 意思冇錯 |
| 384 | `story.c6f716224d` | 吃完宵夜再走 | We'll leave after supper. | （不改） | 美國人 supper≈晚飯，但 batch1「路口宵夜攤＝Crossroads Supper Stall」已定，保持一致 |
| 425 | `story.6c0378767f` | 升（聊天群組頭像字） | L | （不改） | 單字頭像，請程序組睇寬度；譯者已報 |

## 要老闆拍板
- 無。譯者 notes 提嘅拍板項已按 DECISIONS 處理：Kapre 雪茄（D18/25/26，跟現行檔、刪煙斗美術說明）、聶小倩稱號（跟現行檔「朽骨想遷葬」）、橫死路口 Fatal Crossroads（D27）、抬棺鬼 Coffin-Bearer Ghost（D27，取代譯者建議 Pallbearer）。

## 俾統籌／程序組／中文組（非本 part 改動）
1. **part 1 不一致（已審，但同 DECISIONS 27 衝突）**：part 1 有一條「橫死路口」譯 **Untimely Death Crossroads**，D27 定 Fatal Crossroads，請統籌改 part 1。
2. **part 2 #414 Krasue lore**「(In this game, no organs are drawn…)」屬 D26 美術說明，part 2 審稿當時未刪，建議跟本 part 一致刪走。
3. **part 4（未審）**：多處「收到」譯 Noted（Kelvin 群組、系統年度統計、女主版「回收到」），同 D22 Copy that 唔一致，提醒 part 4 審稿。
4. 本 part 改節目名跟 part 1：**Midnight Ghost Stories Hotline**（part 3 原用 Story）。
5. `story.56defea6d0`＝`mech:召喚`：技能目標選擇器，照原文留中文（腳本白名單）；建議程序組下次抽字標 internal_cmp。
6. 中文組：底本同類開發備註（STORY_BIBLE ×5、本作不畫品牌／車款／車牌、Teke Teke 造型、畫皮「老闆短劇」、審批官「不寫成神」、年獸「本作如實註明」）建議同 D24 一齊刪；重抽底本時記得 Kapre、聶小倩、鎌鼬、塗壁、垢嘗已改。
7. batch1 `names_ghost.json` 仍有「長臂凍檸茶＝Long-Arm Iced Lemon Tea」舊條（names_item 已係 Lime），合併時以 Lime 為準。
8. glossary 建議補：午夜怪談熱線 FM 4.44＝Midnight Ghost Stories Hotline；陳先生（DJ 稱阿福）＝Mr. Chan；X 分村＝X Branch Village；嚇氣＝Fear；霸體＝Unstoppable；腳軟＝weak at the knees；斬殺＝finish off／execute。

## 機械核對（改後重跑 `python3 en/batch3/check_story_p3.py`）
```
來源條數： 1059
譯文條數： 1059
錯誤： 0
提示： 10
  [提] 括號數不同（已人手核對：刪備註／跟現行檔） 10
```
- 0 漏、0 空、無多出 key；%s/%d、{x}、[標籤]、\n 逐條一致；CJK 殘留 0（`mech:召喚` 白名單除外）；非 ASCII 只有 — · ~；DECISIONS 7 禁用詞 0。
- 腳本改動：加 PAREN_OK（10 個 key：刪備註或跟現行檔致括號數同底本唔同，已人手核對）；OK_ISE 補 `disguises`（原誤報）。
- 補充掃描：系統凡有「親」嘅句都有 dear 且每句 ≤ 1；阿福台詞 0 驚嘆號；同一中文原句 0 異譯。
