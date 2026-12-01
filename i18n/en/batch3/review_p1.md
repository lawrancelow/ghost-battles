# 英文第三批 part 1（劇情 story）獨立審稿記錄 — 2026-12-02

範圍：`batch3/in_1.json` 1058 條（全部 story.*，冇 fem 條），譯文 `en/batch3/story_p1.json`。逐條對照 zh／speaker／refs 審閱，另用腳本掃 DECISIONS 用詞、系統 dear 次數、阿福驚嘆號、同遊戲現行檔對比。

## 總評
- 審過 1058 條：**必改 18 條（已直接改入 story_p1.json）**，建議 4 條（未改），要老闆拍板 0 項。
- 整體質素高：角色口吻（系統 dear~、阿福 deadpan、小紙、老殭第三人稱「this official」、蓋 Sir、冼小姐）穩定，溫情位收得好，換梗（ghost being、meals included/dishes included、heart and guts、soak my liver、k.）自然；必改以 DECISIONS 22「收到」同 Bryan 口頭禪統一為主，真正錯譯只有一兩句。
- 備份：`story_p1_before_review.json`（改前原檔）。

## 必改（已改）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 80 | `story.a2015ad392` | 02:46\|好的黃總，收到。 | 02:46\|Noted, Boss Wong. | 02:46\|Okay, Boss Wong. Copy that. | DECISIONS 22：「收到」＝Copy that（原譯 Noted） |
| 142 | `story.2a31bcb94d` | 親，根據馬來民間傳說，Toyol 是被人養來偷錢的小鬼。偵測到附近甘榜有 Toyol 出沒！被偷的冥幣，會從親的績效扣除哦～ | Dear, according to Malay folklore, a Toyol is an imp people raise to steal money. A Toyol has been detected in a nearby kampung! Stolen Hell Money will be deducted from your performance, dear~ | Dear, according to Malay folklore, a Toyol is an imp people raise to steal money. A Toyol has been detected in a nearby kampung! Stolen Hell Money will be deducted from your performance~ | style §2：系統每句最多一個 dear；原譯頭尾各一個 dear |
| 331 | `story.0b43aec01c` | 那天晚上，落魄村第一次全村放假。槐樹沒人砍，包子沒人包。 | That night, for the first time, all of Rockbottom Village has the day off. No one chops the pagoda trees. No one makes the buns. | That night, for the first time, all of Rockbottom Village takes the night off. No one chops the pagoda trees. No one makes the buns. | 「那天晚上」配 "has the day off" 自相矛盾；改 takes the night off |
| 559 | `story.f95fbf6730` | （黃總在台下拿出手機，打了「收到」，又刪掉了） | (In the audience, Boss Wong takes out his phone, types "Noted," then deletes it) | (In the audience, Boss Wong takes out his phone, types "Copy that," then deletes it) | DECISIONS 22：「收到」＝Copy that；同 #80、#565 呼應 |
| 565 | `story.0f14d11630` | 我看著那個訊息。以前我每天晚上都是這樣，手在發抖，馬上回「收到」。 | I looked at that message. That used to be me every night—hands shaking, typing "Noted" right away. | I looked at that message. That used to be me every night—hands shaking, typing "Copy that" right away. | DECISIONS 22：「收到」＝Copy that；同 #80、#559 呼應 |
| 598 | `story.457f733986` | 謝謝老闆！你是第一個肯借錢給我的……第三十七個人。 | Thank you, Boss! You're the first person willing to lend me money... the thirty-seventh first. | Thank you, Boss! You're the first person ever willing to lend me money... well, the thirty-seventh. | 原譯 "the thirty-seventh first" 讀唔明，笑點（講完「第一個」再改口「第三十七個」）冇咗 |
| 607 | `story.3ac4e2a61a` | 叮！恭喜親：員工之間的債務已整合到管理層。這叫「債務重組」呢親～ | Ding! Congratulations, dear: debts between employees have been consolidated into management. This is called "debt restructuring," dear~ | Ding! Congratulations, dear: debts between employees have been consolidated into management. This is called "debt restructuring"~ | style §2：同上，一句兩個 dear，刪句尾嗰個 |
| 879 | `story.dbbda19cdb` | 你不怕總裁辦？ | You're not scared of the CEO's Office? | You're not scared of the Office of the CEO? | 總裁辦前句（#874）同 notes 新定譯名都係 Office of the CEO，呢句寫成 CEO's Office，統一 |
| 885 | `story.58d80b8503` | （蓋印）我還沒問完。姓名、死因、死了多久、為什麼要回陽間、回去會不會不回來。一次回答。 | (Stamp) I'm not done. Name, cause of death, how long you've been dead, why you want to go back up, whether you'll fail to come back down. All at once. | (Stamp) I'm not done. Name, cause of death, how long you've been dead, why you want to go back up, and whether you'll actually come back down. All at once. | "whether you'll fail to come back down" 唔自然；原意「回去會不會不回來」，同下句阿福答「會回來」對得上 |
| 925 | `story.3665fdcf66` | 阿福！兄弟！ | Ah Fook! My man! | Ah Fook! Bro! | Bryan 口頭禪「兄弟」：part 2 已用 Bro（"Bro, I've applied..."），p1 本來 My man／Ah Fook／man／brothers 四種寫法，口吻散、同 p2 唔一致；統一 Bro／bros |
| 930 | `story.d953fcaf36` | 報說是我們兩村合作的成果。功勞一人一半，兄弟嘛。 | Reported it as a joint achievement of our two villages. Fifty-fifty on the credit. We're brothers, right? | Reported it as a joint achievement of our two villages. Fifty-fifty on the credit. We're bros, right? | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 972 | `story.404c5f6ad4` | 兄弟！聽說你倉庫被偷？我特地帶了束花來慰問。 | Ah Fook! Heard your warehouse got robbed? I brought flowers to cheer you up. | Bro! Heard your warehouse got robbed? I brought flowers to cheer you up. | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 987 | `story.578a0a007a` | 兄弟！聽說你要打殭屍？我來支援！ | Ah Fook! Heard you're fighting jiangshi? I'm here for backup! | Bro! Heard you're fighting jiangshi? I'm here for backup! | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 994 | `story.5efb124981` | 不買也沒關係！你打贏了，記得報告寫上「得到夜冷村糯米支援」。兄弟嘛！ | No pressure if you don't buy! Just remember, when you win, put "with sticky rice support from Bargain Bin Village" in your report. We're brothers! | No pressure if you don't buy! Just remember, when you win, put "with sticky rice support from Bargain Bin Village" in your report. We're bros! | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 1033 | `story.fe98e5f8a4` | 兄弟！我聽說你解開了 Pocong 的結？ | Ah Fook! I heard you untied the Pocong's knot? | Bro! I heard you untied the Pocong's knot? | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 1038 | `story.3d15faa2ff` | ……兄弟，我突然想起，夜冷村今晚要打球。 | ...Ah Fook, I just remembered—Bargain Bin Village has a basketball game tonight. | ...Bro, I just remembered—Bargain Bin Village has a basketball game tonight. | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 1048 | `story.9def07208d` | 兄弟！你也來總部？我剛升職，現在是集團業務總監！ | Ah Fook! You're at HQ too? I just got promoted. I'm now the Group's Director of Business! | Bro! You're at HQ too? I just got promoted. I'm now the Group's Director of Business! | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |
| 1053 | `story.4e7273b423` | ……這些是舊帳，兄弟，舊帳來的。 | ...Those are old accounts, man. Old accounts. | ...Those are old accounts, bro. Old accounts. | Bryan 口頭禪「兄弟」：同 #925，統一 Bro／bros（跟 part 2） |

## 已按 DECISIONS 核對、唔使改
- **D22 福報＝privilege**：#299 "What a privilege!"、#302、#379、#446 已全部用 privilege，冇 blessed。✔
- **D22 Article 666**：#1028 "Handbook Article 666" 照留。✔（譯者 notes 難處理 #2 嘅拍板項按 D22 結案）
- **D22 收到＝Copy that 嘅適用範圍**：只改「收到」作「知悉／遵命」回覆嘅三句（#80、#559、#565）。以下三句「收到」係「收件／收到東西」本義，**唔套 Copy that**：#382–383 媽問「部手機收到未？」／阿福「收到喇媽」＝"did you get the phone?"／"got it mom"（真係收到電話）；#923 系統「已收到上級指示」＝"Instructions from management received"；#1026 冼小姐「我收到投訴」＝"I've received a complaint"。
- **D21 餓鬼王「喉嚨細得像針」**：#120 "A throat as thin as a needle" 照底本譯。✔（技能名「細喉搶食」唔喺本 part）
- **D24 lore 開發備註**：本 part 全文掃過（原擬／待核對／暫代／已換掉／出處／立繪），**冇**開發備註，唔使刪。
- **D25 底本過時**：用 refs 對比 /home/claude/wt/int/godot/data/ 現行檔，差異 105 處全部係現行檔改咗粵語寫法（意思一樣）或 dict_key 標籤縮寫（#1–11，內部鍵照留中文，程序組事）；冇內容改動影響英譯。
- **D7 美式／大馬詞**：lift、aircon、car park、line、trash、lost-and-found（#836）全部合規；腳本禁用詞 0 命中。
- 已定譯名（Boss Wong／Boss Pong／Ms. Sinn／Officer Stamp／Sister Ceiling／Bargain Bin Village／Wandering Souls／Edge of the Pagoda Tree Grove／Old Jiangshi／Ji／k. 等）同 glossary、batch1、batch2 一致。
- 內部鍵 45 條（dict_key／internal_cmp）照原文中文保留。✔

## 建議（未改）
| # | key | 原文 | 現譯 | 建議 | 理由 |
|---|---|---|---|---|---|
| 663 | `story.d5825c802a` | （翻開賒帳簿最後一頁，寫下一行字） | (Opens the IOU ledger to the last page and writes a line) | (Opens the tab book to the last page and writes a line) | #657 阿福叫佢做 "tab book"，同一本簿呢句變 IOU ledger；統一較順，但 IOU ledger 意思冇錯 |
| 122 | `story.24a0e07ab3` | ……兄弟。 | ...Brother. | （不改） | 餓鬼王對阿福「兄弟」用 Brother，同 Bryan 嘅 Bro 分開係好事（一個真心、一個虛偽），建議寫入 glossary：餓鬼王＝Brother、Bryan＝Bro |
| 582 | `story.7857366195` | 化寶爐 | Joss Furnace | Joss Furnace（不改） | 建築名用 Title Case，台詞內 glossary 用小寫 joss furnace；兩者並存合理，提醒程序組 UI 用呢個大寫版 |
| 651 | `story.2c768c79c5` | 唧……唧唧。 | Chirp... chirp chirp. | （不改） | 講者欄＝「唧……唧唧。」似抽字錯位（應係蟋蟀弟弟），譯者已報；屬程序組事項 |

## 要老闆拍板
- 無。譯者 notes 提嘅拍板項（福報譯法、Article 666）已按 DECISIONS 22 處理。

## glossary 建議補充（由統籌決定是否寫入）
- 收到（回覆上司）＝**Copy that**（D22；本義「收件」照普通英文 get／receive）。
- Bryan 口頭禪「兄弟」＝**Bro**（p1、p2 統一）；餓鬼王叫阿福「兄弟」＝**Brother**。
- 譯者 notes「新定譯名」表（Netherworld Nice System、Office of the CEO、Reincarnation Office、Underworld Border Control · Rockbottom Branch 等）審過無問題，可照收。

## 機械核對（改後）
```
python3 en/batch3/check_story_p1.py
來源條數： 1058
譯文條數： 1058
照原文保留（dict_key／internal_cmp）： 45
錯誤： 0
提示： 0
```
- 0 漏、0 空、無多出 key；佔位符／括號／換行逐條一致；非 ASCII 只有 — · ~ 【】；改動前後 key 次序不變，差異正好 18 條。
- 補充掃描：系統台詞每句 dear ≤ 1（改後）；阿福台詞冇驚嘆號（#355、#469、#532 嘅 ! 係引述老闆／媽媽，合規）；「親」嘅系統句全部有 dear。
