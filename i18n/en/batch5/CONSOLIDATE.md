# 英文第五批跨 part 統一（data p1–p4）— 統籌 2026-12-02

依據：BRIEF_CONSOLIDATE.md、DECISIONS 1–33、glossary v5、style v3、review_p1–p4、notes_p1–p4、batch1／2／3／4 現行譯文。全程冇用 Fable、冇 git commit、冇重跑譯者 build 腳本。

## 總結
- 共改 **47 條**：第五批 32 條（p1 5、p2 7、p3 10、p4 10），第三批 14 條（story_p1 5、p3 3、p4 5、pb 1），第一批 1 條（names_item「三層洋樓（一間）」）。
- 審稿已改嘅必改（p1 7、p2 8、p3 10、p4 14）核對過仍然生效。
- **要老闆拍板：0 項。**
- 備份：`data_p1..p4_before_consolidate.json`；`batch3/story_p1/p3/p4/pb_before_b5consolidate.json`；`batch1/names_item_before_b5consolidate.json`；`glossary_before_b5consolidate.md`、`style_before_b5consolidate.md`。
- 腳本：`en/batch5/_consol/`（corpus.py 全庫載入、scan.py 同中文異譯、names.py 專名對照、banned.py 勿用詞、apply.py 改動＋changes.json 記錄）。

## 統籌清單逐項
| 項目 | 結果 |
|---|---|
| 遊魂兵＝Wandering Soul troops（大寫專名） | p3 遊魂兵客人句改 "one of the Wandering Soul troops"；p4 已係 Wandering Soul troops；街道裝置「遊魂飄蕩」Drifting Souls→Wandering Souls Adrift；第三批 6 處細楷 wandering soul(s) 改大寫。全庫細楷殘留 0 |
| staff ID | 第五批已全部 staff ID；第三批 staff badge／staff pass／work pass／company ID 4 處統一 staff ID。殘留 0 |
| 老大＝the boss | p2 審稿已改 3 條；另 p2 弟弟信「哥：」Big Brother: → Brother:（同樣避 Orwell）。Big Brother 只剩 batch1 鬼名「大佬鬼 Big Brother Ghost」（唔係老大，照舊） |
| 嚇彈起＝leap in fright | 全庫（batch1–5 交付檔）**knocked up 殘留＝0**（只剩審稿前備份 tsv） |
| Tiffin／Manor／Coconut Shell 跟 batch1 | 餓鬼王專屬飯盒說明＝a tiffin（審稿已改）；巡陰普通武器「三層鐵飯盒」保持 Three-Tier Lunch Box（唔係餓鬼王物，Tiffin 專屬）；第三批「餓鬼王大宅」細楷 manor 3 條改 Manor；Coconut Shell Mountain／Coconut Shell 材料一致 |
| 應對標籤 Sap/Steady/Pierce/Seal/Sweep/Break/Pull/Heal | 只喺 p2 軍團提示出現，9 條全部一致；寫入 glossary J1。batch1「削嚇氣＝Fear Drain」係技能名，唔同嘢，照舊 |
| 三層洋樓＝Paper Three-Story Villa | batch1 DECO 名 Three-Story Mansion (One Unit) → **Paper Three-Story Villa (One Unit)**；p2 物品名已係；信件句內 "a three-story villa" 屬描述，細楷 |
| caught[1] 兩槽 Don't call the cops | p3 兩個 key（別報警／別囂張）都係 "Don't call the cops! I'll pay, I'll pay!"（審稿已改），Don't get cocky 殘留 0 |
| 裝備品級 Common/Fine/Superior/Famous/Legendary | 第五批只有 良／精／絕（Fine／Superior／Legendary）；凡／名喺 UI 批，glossary 定 Common／Famous |
| 能量 energy 同 Fear 分開 | 第五批 21 處 energy 全部細楷且冇同 Fear 混；p2 套裝「開場能量 +30」 "+30 Energy at start" → "+30 starting energy"（同 p1／p4 一致）|

## 其他跨 part／跨批處理
- 全庫掃描「同一中文、唔同英文」：第五批 0 條（譯者用 prior 對照）；專名對照（batch1 名＋第五批短名 vs 全部第五批句子）逐個睇過，餘下差異都係語境合理（例：安全帽 helmet、董事會 board meeting）。
- 共用字串「自己就是因為電話死的」（橫死類／水鬼等多隻共用）：p1 同第三批一齊 him → them。
- 勿用詞／英式拼寫掃描（glossary 勿用欄、D7）：第五批 0。
- 審稿「建議」採納 27 條（見下表，標「建議」）；未採納：p1 建議 1（霸體狀態名大寫，等 UI 狀態名）、3（imp 泛指細楷可接受）、4（過勞營業冇介面正名）；p2 建議 2（交程序組）、6、7；p3 #732 保留短版；p4 #836 保留 hometown。

## 改動明細
| 檔 | key | 舊 | 新 | 理由 |
|---|---|---|---|---|
| data_p2 | `data.3c14f4fea1` | Big Brother: | Brother: | 「哥」信件稱呼避 Orwell Big Brother（同「老大」the boss 同一原則） |
| data_p3 | `data.245176acde` | I'll be a Wandering Soul soldier. | I'll be one of the Wandering Soul troops. | 遊魂兵＝Wandering Soul troops（統籌） |
| data_p4 | `data.3f0e804d40` | Drifting Souls | Wandering Souls Adrift | 遊魂＝Wandering Soul 專名一致（裝置名） |
| batch3 story_p1 | `story.a320ae7197` | wandering souls fear the light | Wandering Souls fear the light | I1 大寫 |
| batch3 story_p3 | `story.25b6805ddb` | occupied by wandering souls | occupied by Wandering Souls | I1 大寫 |
| batch3 story_p3 | `story.0cc9d2b689` | a wandering soul hanging | a Wandering Soul hanging | I1 大寫 |
| batch3 story_p4 | `story.d0d4e67a6b` | a wandering soul in the audience | a Wandering Soul in the audience | I1 大寫 |
| batch3 story_p4 | `fem.3850f735a2` | gang of wandering souls | gang of Wandering Souls | I1 大寫 |
| batch3 story_p4 | `fem.c8f19cc3d9` | gang of wandering souls | gang of Wandering Souls | I1 大寫 |
| batch3 story_p3 | `story.81d36c4efc` | My staff badge only | My staff ID only | 員工證／工牌＝staff ID |
| batch3 story_p4 | `story.277dc33899` | my company staff pass | my company staff ID | 員工證＝staff ID |
| batch3 story_p4 | `fem.7f903a2f7c` | Brother Fook's work pass | Brother Fook's staff ID | 工作證＝staff ID（同組 fem.d49c289709 一致） |
| batch3 story_pb | `story.34c7ef45ee` | That's how my company ID photo came out too. | That's how my staff ID photo came out too. | 員工證＝staff ID |
| batch3 story_p1 | `story.373f9f351a` | I'm the accountant for the Hungry Ghost King's manor. Five hundred years of the manor's books | I'm the accountant for the Hungry Ghost King's Manor. Five hundred years of the Manor's books | 餓鬼王大宅＝Hungry Ghost King's Manor（專名大寫，跟 b5p3 地頭名） |
| batch3 story_p1 | `story.deb53a12a8` | Every year the manor bought | Every year the Manor bought | 同上 |
| batch3 story_p1 | `story.8d4b644aff` | The Hungry Ghost King's manor bought | The Hungry Ghost King's Manor bought | 同上 |
| batch1 names_item | `三層洋樓（一間）` | Three-Story Mansion (One Unit) | Paper Three-Story Villa (One Unit) | 三層洋樓＝Paper Three-Story Villa 統一（避同 Paper Mansion 撞） |
| data_p2 | `data.0c6947ffad` | +30 Energy at start | +30 starting energy | 能量＝energy（細楷，同 p1／p4「starting energy」一致；同 Fear 分開） |
| data_p1 | `data.edbc2982af` | A phone is what killed him | A phone is what killed them | 橫死類共用字串，用 them（p1 審稿建議 7） |
| batch3 story_p1 | `story.4d5f7cb5c4` | a phone is what killed him | a phone is what killed them | 共用於 shuigui／n30_wutou／n30_zipai 三隻，用 them |
| data_p1 | `data.537e14607a` | A yokai, the Gashadokuro, that only spread in Japan's Showa era (the 1960s): | The Gashadokuro, a yokai that only spread in Japan's Showa era (the 1960s): | p1 建議 2 |
| data_p1 | `data.8210bf2a9d` | Even a minute late won't rub off. | Clock in a minute late and it never rubs off. | p1 建議 5 |
| data_p1 | `data.2937a8a053` | 30% less conscientious | 30% less conscience | p1 建議 6 |
| data_p1 | `data.feaf9afa06` | in the 36-degree heat | in the 36-degree Celsius heat | p1 建議 8（美國讀者會當華氏） |
| data_p2 | `data.d754408459` | Forty years of morning exercise in the park with Auntie. | A morning-exercise auntie swung it in the park for forty years. | p2 建議 1 |
| data_p2 | `data.0fb2b872c8` | two takeouts | two takeout orders | p2 建議 3 |
| data_p2 | `data.4a06718c94` | and fast burst ghosts. | and ghosts with fast burst damage. | p2 建議 4 |
| data_p2 | `data.7962202574` | You lot up there | You folks up there | p2 建議 5（英式） |
| data_p2 | `data.b9cab77408` | You lot up there | You folks up there | p2 建議 5（英式） |
| data_p3 | `data.c3bda2217a` | I'm cold enough already. | I'm already ice. | p3 建議 |
| data_p3 | `data.afa158aa9f` | he never makes it out of town either | he never finds his way out either | p3 建議 |
| data_p3 | `data.3f0ebd13cb` | I'll go away... a little bit away. | I'll move along... a little. | p3 建議 |
| data_p3 | `data.40d3be28d6` | "There's only one set of prints. One foot." | "There's only one footprint." | p3 建議（山魈單腳） |
| data_p3 | `data.a804c26702` | Give me the neighbor price | Give me the neighborhood discount | p3 建議 |
| data_p3 | `data.4fe0db80bc` | I'll go get money from the water... | I'll dive down for the money... | p3 建議 |
| data_p3 | `data.0c1b1e4245` | the moment it touches a wick | the moment they touch a wick | p3 建議 |
| data_p3 | `data.5655f6a4b9` | a dark figure in your room | a dark figure in your office | p3 建議（同 #872 office 一致） |
| data_p3 | `data.d885326754` | Portraits of Past Directors | Portraits of Past Board Members | p3 建議（Director 已係職級） |
| data_p4 | `data.e3eac11456` | Can't get in here yet | Can't get in here until it is | p4 建議 |
| data_p4 | `data.9cf53a479b` | What haven't I seen | What haven't I seen? | p4 建議 |
| data_p4 | `data.aad6f2d988` | ties up the whole floor! | ties up everyone on the floor! | p4 建議（成層人） |
| data_p4 | `data.d3fb6f13e7` | move 20%-plus slower | move just over 20% slower | p4 建議 |
| data_p4 | `data.14284d6966` | In the storeroom there | In the stockroom there | p4 建議（倉庫 Stockroom／雜物房 Storeroom 分開） |
| data_p4 | `data.8b379408a5` | I'm used to solid wood. | I'm used to sleeping on solid wood. | p4 建議 |
| data_p4 | `data.ccaaab10ac` | I'm used to solid wood. | I'm used to sleeping on solid wood. | p4 建議（普通話版同步） |
| data_p4 | `data.a7504a7f26` | this flat was her whole life | this place was her whole life | p4 建議（店屋唔係組屋） |
| data_p4 | `data.dd3e768463` | Cut it into small pieces. | Cut it into smaller pieces. | p4 建議 |

## 核對（改後重跑各 part 核對腳本）
- check_p1：754＝754，errors 0，warnings 3（同審稿後一樣）。
- check_p2：437＝437，errors 0，warnings 31（同審稿後一樣，粵／普同句同譯）。
- check_p3：879＝879，errors 0，warnings 3（長句提示）。
- check_p4：1010＝1010，errors 0（warnings 為粵／普同譯、yue_only，同審稿後一樣）。
- 第三批：check_story_p1 1058、check_story_p3 1059、check_p4 1059、check_story_pb 943，全部錯誤 0。
- batch1 names_item：1642 條，只改 1 條。
- 全部：0 空、佔位符一致、CJK 殘留只有查表鍵。

## glossary／style
- glossary.md 升 v6，加「J. 第五批新定譯名」（J1 戰鬥系統、J2 兵種地點物品、J3 人物稱呼固定句），已廢譯法標「勿用」。
- style.md 升 v4，§9 自稱表補：紙紮大官／官員殭屍 this official、本將軍 this general、本王 this prince、朕 We／Our、白骨精 a girl、手下叫「老大」the boss、陳總、保安阿伯、二房東、牛頭馬面「收妥」Received.

## ⚠ 工作檔注意
- 本輪只改 `data_p1..p4.json`（同第三批 story_*.json、batch1 names_item.json），**冇同步 work_p*/chunks**。各 part 嘅 build.py 再跑會蓋走本輪 32 條改動——**唔好重跑 build**，合併以 json 為準。

## 交中文組
1. play TEMPERS.caught[1]：粵「唔好報串」應係「唔好報差」，普通話「別囂張」應係「別報警」（英文已兩槽統一 Don't call the cops）。
2. Hantu Jerangkung lore「散骨、裝骨等情節是本作演繹」：各語言已刪（D33），底本一齊刪。
3. p2：十幾條 GHOSTS trait／say 嘅 zh 欄仍係粵語，要補書面版。
4. p2 #392 餓死鬼頭目「多叫一隻餓鬼」：如召喚嘅係餓死鬼小兵，中文都應寫「餓死鬼」；英文暫譯 Hungry Ghost，確認後跟改（Starving Ghost）。

## 交程序組
1. 應對標籤、裝備品級（凡 Common／名 Famous）、戰鬥狀態名（root／silence／flee in fear／taunt／leap in fright／weak in the knees）UI 批照 glossary J1 用；MECH 霸體警告狀態名大小寫跟介面對齊。
2. yinbing look／gear_slot、zones look.name 確認唔顯示（D33）；樓層名按語言生成。
3. codex LIST[].reg 7 條照留中文（查表鍵）。
4. joss bj01 女主版信燒「紙紮螢光筆」但冇女主版 item → 建議加 Paper Highlighter。
5. 信件 DB.N() 換玩家名要配英文字串（Ah Fook／Chan Tai Fook）。
6. outpost STRINGS：boost_x2 截頭兩字會變 "In"；per_sec 用法；level 語序（Lv N）；地圖目標攤位名如動態填要用 batch1 英文名。
7. overlay_text「OVERTIME IS A PRIVILEGE」23 字元，圖位唔夠用備選 "OT IS A PRIVILEGE"。
