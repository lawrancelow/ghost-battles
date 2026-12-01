# 英文第五批 part 3 獨立審稿（data_p3.json，879 條）— 2026-12-02

範圍：legion／maps／outpost（市集客人、搗亂孤魂、地圖目標、拔營句、STRINGS）／patrol（陣營、裝備、地標、會議、時段、地頭）／play／scare_ops／roles／patrol_ghosts。
做法：879 條逐條睇（對照 zh、yue、refs；市集客人身份查遊戲現行檔 outpost.json CUSTOMERS[].art；名詞對 glossary v5、batch1–4 譯文、batch5 part 1／2／4 同類詞）。
備份：`data_p3_before_review.json`、`work_p3/chunks_before_review/`。必改已同步寫入 `work_p3/chunks/c*.json`，並用 `build.py` 重建，結果同 data_p3.json 一致。

**總評**：質素高。市集客人台詞聲線同各鬼身份配得好（黑無常極短句、白骨精「a girl」、前女友鬼 "k." 同 "more than one letter"、二房東 "Don't make me say it twice!"），batch1 攤位名、貨品名、章名全部對得上，數值同百分比逐個啱。必改 10 條（6 個問題），多數係名詞一致性。

## 必改（已改入 data_p3.json 同工作檔）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 552 | data（patrol GEAR.UNIQUE.m0_eq.d） | 餓鬼王刻了名的飯盒。三層，沒有一層裝滿過。 | A lunch box engraved with the Hungry Ghost King's name… | A **tiffin** engraved with the Hungry Ghost King's name. Three tiers, and not one of them has ever been full. | 呢條係 batch1 物品「餓鬼王的三層鐵飯盒＝Hungry Ghost King's Three-Tier Tiffin」嘅說明；glossary H4 定咗 Tiffin 留畀餓鬼王專屬物。說明要同物品名一致 |
| 567 | LMNAME[0][14] | 大宅後廚 | Mansion Back Kitchen | Manor Back Kitchen | 同一張圖嘅「餓鬼王大宅」譯 Hungry Ghost King's Manor；Mansion 會同 D11 紙紮大屋 Paper Mansion 撞 |
| 594 | LMNAME[1][6] | 椰殼山 | Coconut Husk Mountain | Coconut Shell Mountain | 殼＝shell（husk 係外層纖維）；同貨品 Coconut-Shell Charcoal 一致 |
| 709 | TNAME[1][7] | 水稻田邊 | Paddy's Edge | Edge of the Rice Paddy | "Paddy's" 讀落似人名所有格，而 Paddy 係英文對愛爾蘭人嘅蔑稱；同 #31 "the edge of the rice paddy" 一致 |
| 177 | CUSTOMERS[24].lines[1]（牛頭） | 我的角不是拿來插隊的，是它自己長出來的。 | My horns aren't for cutting in line… | My horns aren't for **butting** in line. They just grew that way. | 原文「角」×「插隊」有雙關，舊譯笑點冇咗；butt in（插隊）＋角 butt（頂）正好對應 |
| 83／84／85／86 | MAPS[5].hg.story[0][1/2]、[1][1/2] | 骨頭上掛著一張張職員證／員工證；（拿起一張張職員證…） | Staff badges… / staff badges | Staff IDs… / staff IDs | 全庫主流譯 staff ID（batch1–5 共 28 處），part 1／4 同第六章嘅職員證都係 staff ID，裝備亦係 Intern ID…Director ID |
| 814 | play TEMPERS.caught[1][1] | 別囂張！我給、我給！ | Don't get cocky! I'll pay, I'll pay! | Don't call the cops! I'll pay, I'll pay! | 譯者已標出兩個變體意思唔同。粵語原句「唔好報串」應係「唔好報**差**」（粵語＝報警）嘅錯字，普通話版「別囂張」係誤讀「串」；語境係走數被捉，「別報警」先通。英文兩個變體統一，免英文模式抽到普通話 key 時意思走樣。**請中文組確認底本改「唔好報差／別報警」** |

## 建議（未改，留畀統籌取捨）

| # | 原文 | 現譯 | 建議 | 理由 |
|---|---|---|---|---|
| 316 | 下次見我就是遊魂兵 | …I'll be a Wandering Soul soldier. | 同 part 4「wandering soul troops」對齊 | 遊魂兵係 UI 兵種名（strings_ui 有獨立條目），請統籌同 UI 批一齊定一個譯法 |
| 732 | 黑白無常值班室 | Impermanence Duty Room | Black and White Impermanence Duty Room（或保留短版） | glossary 正式名係 the Black and White Impermanence；地頭名如嫌長可保留現譯 |
| 294 | 孟婆湯去冰，謝謝，我自己就是冰。 | …I'm cold enough already. | Hold the ice, please. I'm already ice. | 原句「我自己就是冰」更直接更好笑 |
| 100 | 他也走不出去，那我就不用出去 | he never makes it out of town either | he never finds his way out either | "out of town" 係加出嚟嘅 |
| 364 | 我自己走開……走開一點點 | I'll go away... a little bit away. | I'll move along... a little. | 現譯唔順 |
| 405 | 只有一隻腳印耶。 | There's only one set of prints. One foot. | There's only one footprint. | 原文係一隻腳印（山魈單腳），現譯「set」同「one foot」重疊 |
| 756 | 給個街坊價吧 | Give me the neighbor price | Give me the neighborhood discount | 更自然 |
| 779 | 我下水拿錢…… | I'll go get money from the water... | I'll dive down for the money... | 更自然 |
| 806 | 怕火，碰到燈芯就縮手 | Pulls back the moment it touches a wick | Pulls back the moment they touch a wick | 主語係員工鬼，"it" 易誤讀成燈 |
| 868 | 我看到你房裡有個黑影 | a dark figure in your room | …in your office | 同 #872「陳總的房＝Boss Chan's office」一致 |
| 657 | 歷任董事油畫 | Portraits of Past Directors | Portraits of Past Board Members | Director 已用作職級（Director ID、Director's Suit），避免混淆 |

## 要老闆拍板
無（DECISIONS 33 條已覆蓋；#814 屬底本錯字，交中文組確認即可）。

## 其他確認（無需改）
- 「收到」：客人收貨句（Got it／All set／Goods received）唔係回覆上司，唔受 D22 限；陳總回 Master Lee「收到大師！」＝Copy that, Master!（D22 ✓）；牛頭／馬面「收妥」＝Received.（公務腔 ✓）。
- 凍青檸茶＝Iced Lime Tea、長臂凍青檸茶＝Long-Arm Iced Lime Tea（D5／D18 ✓）；棟篤笑＝stand-up（D1 ✓）；Lost Item Box、bathroom、trash、line、car park、lift、flats（D7 ✓）；Fatal Crossroads、Coffin-Bearer Ghost（D27 ✓）；Ms. Sinn、Boss Pong／Wong／Chan 分得清（D10 ✓）；Pelesit "Chirp" + (Meaning: …)（glossary I3 ✓）。
- "burned down"（燒落嚟）同 batch3／4 用法一致。
- 國家銀行句（#737）出自 Hantu Galah KS08（樓價／利率梗），"the central bank…grow a little taller…Thirty-five years straight" 意思同梗都保留。
- 本 part 冇 D24／D31／D33 類團隊備註，亦冇 KS 出處句。
- 譯者筆記交程序組 4 項（boost_x2 截字、per_sec、level 語序、目標攤位名動態填）照轉，無異議。

## 核對（改後重跑 check_p3.py）
- 條數 879＝輸入 879，key 次序一致，0 漏 0 空。
- 佔位符：本 part 原文冇佔位符，0 差。CJK 殘留 0；非 ASCII 只有 — ·。
- 數字：只差 8 條，全部係中文數字（章名一・…六・、九點、三點、二十三樓），已人手核對正確。百分比（−30%、+20%、±10% 等）逐條對過。
- 改動條數＝10（同必改表一致）；工作檔 chunks 已同步，build.py 重建結果同 data_p3.json 相同。
