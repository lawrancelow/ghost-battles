# 英文第五批 part 3 譯註（data_p3.json，879 條）— 2026-12-02

範圍：legion.json（18）、maps.json（75）、outpost.json（398：市集客人台詞、搗亂孤魂、地圖目標、拔營句、STRINGS）、patrol.json（246：陣營、裝備名／說明、地標名、會議、時段、地頭名）、play.json（90）、scare_ops.json（47）、roles.json（4）、patrol_ghosts.json（1）。
工作檔：`work_p3/chunks/c01–c06.json`（index→譯文）、`work_p3/build.py`（合併）、`work_p3/prior.json`＋`g.py`（第一至四批已譯對照查詢）；核對：`check_p3.py`。

## 核對結果
- 條數 879＝輸入 879，key 次序一致，0 空。
- 佔位符：本 part 原文冇 %s／%d／{x}／[標籤]／\n，逐條比對 0 差。
- CJK 殘留 0；非 ASCII 只有 — 同 ·（原文「×2」改 ASCII「x2」，「−30%」改 ASCII 減號「-30%」）。
- 數字逐條比對：只差 8 條，全部係中文數字（一・…六・章名、九點、三點、二十三樓），已人手核對。
- 同一英文句出現喺唔同客人／唔同位置：0（只有 yue／普通話兩個變體 key 用同一英文）。
- 長句提示 3 條（地圖介紹、遊魂台詞、白無常台詞），屬對白／介紹，唔係介面字，保留。

## 名稱跟 batch1（照用，冇另譯）
- 市集貨品、攤位名全部跟 batch1 names_item（Sighing Steamer、Patched Paper Shirt Stall、Dry-Well Tofu Pudding、Self-Turning Millstone、Brick-Kiln Coffin-Board Bed、Coffin-Home Second-Hand Boards、Long-Arm Iced Lime Tea、The Delivery That Never Stops、Photocopy-Paper Suits、Frosted Forms Room… 等）。凍青檸茶＝Iced Lime Tea（D18）。
- 鬼名、地名跟 glossary：Millstone Ghost、Ex-Girlfriend Ghost（「哦」＝"k."）、Car-Crash Ghost、Coffin-Bearer Ghost、Mass Graves、Broken Bridge Crossing、Coffin Home、Old Brick Kiln、Old Flats、Boss Wong's Driver、Fatal Crossroads、Night Market、Banana Plantation（香蕉園）等。
- 章名格式跟 batch2「Ch. N · 名」：Ch. 1 · Hungry Ghosts Steal the Buns … Ch. 6 · Underworld Group（名跟 batch1）。

## 新定譯名（建議補 glossary §J）
| 中文 | 英文 | 備註 |
|---|---|---|
| 地頭王（hint 句） | turf boss | 對 b2「地頭＝turf」 |
| 頭目／軍團王／肉盾（軍團 role） | Boss／Legion King／Tank | |
| 拔營／分村 | Break Camp／branch village | 拔營按鈕 Break Camp；「留下成為分村」Stays as a branch village |
| 收銀箱 | Cash Box | 跟 b3／b4 cash box |
| 地圖目標格式 | Upgrade "X" to Lv N／Unlock "X"／Hire N workers at "X"／Sell N X／Defeat the main-quest boss: X | 跟 b2「Reach Lv N」 |
| 陣營素材 饞念／懶念／怨念 | Craving／Sloth／Grudge | 陣營名（怨靈系等）喺其他 part，請統籌對齊 |
| 裝備欄 掛繩／武器 | Lanyard／Weapon | |
| 掛繩裝備 實習生證…總監證 | Intern ID／Full-Time Staff ID／Team Lead ID／Supervisor ID／Manager ID／Director ID | 跟 b1「Staff ID Lanyard」 |
| 衣服／武器 18 件 | Old Shirt … Five-Star Bathrobe；Pointy Stapler … Lie-Flat Mattress | 三層鐵飯盒＝Three-Tier Lunch Box（Tiffin 留畀餓鬼王專屬物）；金飯碗＝Golden Rice Bowl（同白無常物件同字）；星級廚袍＝Star Chef's Robe（唔用 Michelin） |
| 時段說明（PH） | 遊魂＝Wandering Souls；凶鬼＝Fierce ghosts；收編＝Recruit；掉落＝Drops | |
| 牽絆字（BOND_LINES） | Bad fit／Squabbling／Natural fit!／No night shifts／In sync | |
| 拍檔名（PAIRS） | Impermanence duo／Paper Duo／Hop Squad／Master and apprentice／Nanyang sisters | 黑白配唔寫 Black and White pair（D32 精神） |
| 屍毒／二手煙／控場／破法 | Corpse Poison／Secondhand Smoke／Crowd Control／Spellbreaker | roles 其他 SUB 喺別 part，請統籌對齊 |
| 嚇人情報名 | Brother Fook's Old Messages、Bubble Tea Shop Order、Boss Chan's Messages、Rumors from the Gossip Group、Master Lee's Instructions、Mom's Soup … | 阿福哥＝Brother Fook（跟 b3） |
| 董事會秘書 | Board Secretary | |
| 《幽明錄》 | Youminglu | 跟 b3 |
| 國家銀行（patrol_ghosts 長高句） | the central bank | 唔寫 Bank Negara，免外國玩家唔明 |

## 處理說明
- 「收到」：客人收貨嘅「收到了／收貨」唔係回覆上司，照普通英文（Got it／Goods received／All set），同一張圖內避開重複開頭；陳總回 Master Lee「收到大師！」＝Copy that, Master!（D22）；牛頭／馬面「收妥」＝Received.（公務腔）。
- 白骨精自稱「人家」＝a girl（"A girl just wants to…"），保留嗲聲。
- 黑無常（CUSTOMERS[32]）全部極短句、冇感嘆號；白無常（CUSTOMERS[9]）官腔話多。
- 車禍鬼「跟進」官腔＝follow-up items／one follow-up point（跟 b3）。包租婆「我說第二次！」＝Don't make me say it twice!（跟 b4 天賦名）。
- 聻（CUSTOMERS[43]「鬼也怕聻」）＝a ghost's ghost（對 glossary The Ghost of a Dead Ghost）。
- 講價句各圖結尾刻意唔同（Cut me a deal／Knock a bit off／Go easy on the price…），因為 TEMPERS 通用講價句「Cut me a deal」會同場出現。
- yue／普通話兩個變體 key（如 WISH[1]／[2]、lines[x][0]／[1]）意思一樣就用同一英文。

## 交統籌／中文組／程序組
1. **TEMPERS.caught[1] 兩個變體意思唔同**：粵語「唔好報串！」抽出嘅繁中寫「別報警！」（data.key 813），普通話版寫「別囂張！」（814）。英文照各自底本譯：Don't call the cops!／Don't get cocky!。英文模式只會顯示一個，請中文組確認原意，英文跟改。
2. **STRINGS.boost_x2**（收益 ×2）：mv_scene.gd `_boost_btn` 開咗 boost 會 `label.substr(0, 2)` 截頭兩字再加倒數；英文 "Income x2" 會變 "In 1:23"。現時 market 模式唔畫呢粒掣，但如重開，程序組要改截字邏輯。
3. **STRINGS.per_sec**（每秒）：搵唔到用法，暫譯 "per sec"；如係貼喺數字後面（例 "120/s"），程序組可改短版 "/s"。
4. **STRINGS.level**（級）＝"Lv"：如程序係「N 級」語序，英文要變「Lv N」，請程序組照語序拼。
5. 地圖目標入面攤位名用 batch1 英文名加直引號；如程序組係由攤位資料動態填名，請確認英文版用 batch1 名。

## 要老闆拍板
無。
