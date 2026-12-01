# 英文第四批 part 1 獨立審稿（chatter_p1）— 2026-12-02

範圍：`batch4/in_1.json` 848 條（core.json CHATTER／GHOSTS.say／PRAISE_*／WIN・LOSE_QUIPS、market_fun、market_lines、bonds_data BOND_FEUDS[0]）。
對照：DECISIONS 1–32、en/glossary.md v4（A–H 節）、style.md、batch1 names_item／names_ghost、batch3 story_*（CONSOLIDATE）、同批其他 part 已用叫法（Old White／Old Black）。
遊戲現行檔核對：`/home/claude/wt/int/godot/data/nat/bonds_data.json` BOND_FEUDS[0]。

## 總評
- 逐條審 848 條：**必改 13 條（已改入）**、建議 6 條（未改）、要老闆拍板 **0 項**。
- 整體質素高：笑點大多放句尾、角色聲線穩（系統 dear＋~、阿福 deadpan、老殭第三人稱 this official、小紙 Young Master／Madam）、市集物品名 100% 跟 batch1、DECISIONS（Copy that、privilege、Michelgrim、Long-Arm Iced Lime Tea／普通凍檸茶 lemon、line、trash、aircon、Ms. Sinn、Boss Wong／Boss Pong、Bro 只畀 Bryan）全部守住。問題集中喺少量用字（英式／歧義字）、一個數字、一處性別代名詞。
- 備份：`chatter_p1_before_review.json`、`work_p1/chunks_before_review/`。工作檔 `work_p1/chunks/c01–c04.json` 已同步，重跑 `build.py` 產出同改後檔完全一致。

## 必改（已改入 chatter_p1.json 同工作檔）
| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 12 | `chatter.4e88695e63` | 小黑今天又遲到了，我幫他打了卡。別告訴冼小姐。 | Black was late again today, so I clocked in for him. | Old Black was late again today, so I clocked in for him. … | D32：黑白無常互稱避開膚色歧義，用 Old Black／Old White；"Black was late again" 會被讀成講黑人。同 part 3／4／6 一致 |
| 29 | `chatter.f41ee41491` | 小白又說我臉色難看。… | White says I look terrible again. … | Old White says I look terrible again. … | 同上（D32；同 p4、p6 Old White） |
| 606 | `chatter.bbfc3f20f1` | 一隻殭屍踩住了另一隻的辮子… | …steps on another's queue… | …steps on another's braid… | D7 統一 line 唔用 queue；市集排隊場景同一檔大量用 line，queue（辮）會被誤讀成「隊」 |
| 607 | `chatter.b0f39784b0` | 我來。（把辮子抽出來）… | (Pulls the queue free) | (Pulls the braid free) | 同上 |
| 633 | `chatter.e2241f7634` | 他是屍隊，不是衣架。… | He's a corpse convoy, not a coat rack. | He's a convoy corpse, not a coat rack. | 一隻殭屍唔係「一隊」，舊譯邏輯錯；新譯押頭韻 |
| 652 | `chatter.5f145c5d05` | 水鬼…：「我走水路排的。」 | "I queued by water." | "I lined up by water." | D7：line，唔用 queue |
| 677 | `chatter.d1e9fbc943` | 送貨有單。你沒有單… | …a docket. You don't have a docket… | …an order slip. You don't have a slip… | docket 係英／澳用法，美式讀者會聯想法院案件表（D7 方案 B 精神） |
| 710 | `chatter.322be21a71` | 錶停了，帳沒停。現在就是付錢的時候。 | Now is time to pay. | It's time to pay. Now. | 原句漏冠詞、唔通順；改後笑點落句尾 |
| 752 | `chatter.3f00122ce7` | …另外九份，請九位與會者親自來領。 | The other nine, the other nine attendees can come collect in person. | As for the other nine, the other nine attendees can come collect them in person. | 舊譯句法斷裂（主題前置無承接、collect 缺賓語） |
| 775 | `chatter.39a2fcf8e0` | …還便宜兩毛… | Two cents cheaper. | Twenty cents cheaper. | 錯譯：兩毛＝兩角＝0.20 |
| 779 | `chatter.80887d02ab` | 各位街坊！… | Neighbors, all! | Neighbors, one and all! | "Neighbors, all!" 唔自然 |
| 836 | `chatter.d26f5164f1` | 他在哪裡，我就不在哪裡。（雪女講旱魃） | Wherever he is, I'm not. | Wherever she is, I'm not there. | 遊戲現行檔 BOND_FEUDS[0] 雪女／旱魃互稱「她」（粵語欄「佢」中性，[1] 欄係轉寫）；[1]／[2] 兩欄按語言模式各自顯示，英文唔可以一欄 he 一欄 she。838 旱魃講雪女寫 him 更明顯錯 |
| 838 | `chatter.00868f9d53` | 他在哪裡，我就要在哪裡——跟他搶。（旱魃講雪女） | Wherever he is, that's where I'll be. To fight him for it. | Wherever she is, I'll be there too. To fight her for it. | 同上；雪女係女，必須 she。措辭同 837／839 略分，保持核對腳本 0 重複 |

## 建議（未改，留畀統籌／譯者）
1. #39 孟婆「一千年沒放假」A thousand years without a holiday → without a day off（holiday 偏英式「放假」，美式讀成「節日」，唔算錯）。
2. #518 「五百年前的帳，利息比包還貴」Five centuries of interest costs more than the bun → …than a bun（場景冇特定包，the 指代不明）。
3. #546 「伸手的那位，手先留下」your hand stays here first → As for the one reaching in, leave the hand（first 生硬）。
4. #661 「錢泡了水也是錢，我認得」I'd know → I can still tell（I'd know 似巡邏自己泡過水）。
5. #835 「全村第一台冷氣機」air conditioner：可考慮跟 #141／#162 用 aircon（D7 保留大馬詞）；而家都啱。
6. #90 「村裡有網路嗎？」The village has Wi-Fi? → Does the village have Wi-Fi?（口語升調亦可接受）。

## 核對過、確認無問題（重點）
- 旱魃性別：現行檔定「她」，譯者 #111 已用中性寫法（重複名字），無衝突；#143 旱魃講水鬼 him（水鬼男）正確。譯者 notes「拍板 1」可銷：跟現行檔即可，唔使交老闆。
- Michelgrim（#466、#491、#495）＝D32 定案，譯者 notes「拍板 2」已解決。
- 「收到」＝Copy that（#0、#333、#729）；#730 用 copy 動詞做梗成立。#747「已閱」＝Noted 係另一個詞（批閱），唔受 H2「Noted 勿用於收到」影響。
- 「福報」＝privilege（#447、#453）；Long-Arm Iced Lime Tea（#643，D5／D18）；旱魃凍檸茶＝iced lemon tea（#141、#424，非 Mae Nak 梗）。
- 市集物品名逐個對 batch1 names_item：Sigh Bun、Steamer Shield、Padded Paper Jacket、Scared-of-the-Dark Lantern、Pagoda-Wood Club、Second-Hand Coffin Board Shield、Sweet Rice Wine、Ink-Line Cord、Brass Bell Earrings、One-Legged Straw Sandal、Old Road Travel Pack、Missing Person Notice at the Post Station、Red Shoe Buckles、Paper Kebaya、Salted Fish on the Dish、Underwater Inflatable Ring、Banana Fritters、White Flower Hair Clip、Car-Hood Popcorn、Grave-Finder Sachet、Thorn Fence、Clock-Off Vinegar、Flying-Head Neck Collar、Broken-Glass Jar、Stopped Watch、Overtime Bento、Duty-Room Overtime Lamp、One-Legged Paper Trousers、Meng Po Soup Lite、Top-Floor Coffin-Board Recliner 等全部一致；Duckson／Neckflip／GoyangGoyang 同 batch3 一致。
- D32：全 part 無 bro／Blackie／Michelin；新鬼 {N} 佔位符本 part 無。
- dict_key 4 條（孟婆、小紙、旁白、冼小姐）照留中文，正確。

## 要老闆拍板
無。

## 改後核對（check_p1.py 重跑）
- 條數 848＝848；漏 0、空 0、多出 0；key 次序不變。
- 佔位符／（舞台指示）括號數逐條一致；CJK 殘留 0（dict_key 除外）；非 ASCII 0。
- 同組重複 0、全 part 重複 0（errors 0、warnings 0）。
- `work_p1/build.py` 重跑產出與改後 chatter_p1.json 逐字相同。
