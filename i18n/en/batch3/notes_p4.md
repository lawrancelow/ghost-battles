# 英文第三批 part 4 譯註 — 2026-12-02

輸入：`batch3/in_4.json`（1059 條：story 702、fem 357）。輸出：`en/batch3/story_p4.json`（{key: 英文}，次序同輸入）。
來源分佈：nat/skits.json 387、fem.json 357、nat/newghost2.json 143、nat/standup.json 120、nat/phone.json 47、play.json 4、presence_data.json 1。
做法：分六段譯（`_work_p4/tr/c01–c06.py`，按 index），`_work_p4/build.py` 合併；`check_p4.py` 核對（沿用 batch2/check_quest.py 再加檢查）。

## 核對結果（`python3 check_p4.py`）
```
來源條數： 1059
譯文條數： 1059
錯誤： 0
提示： 0
```
檢查項目：0 漏、0 空、無多出 key；`%s/%d` 次序數量、`{x}`、`[標籤]`、`\n` 數一致；括號（舞台指示／註）數一致且平衡；「hh:mm|」群組訊息前綴同時間值一致；CJK（中日韓、全形）殘留＝0（【】除外）；非 ASCII 只准 — · ~ 【】同原文本身有嘅 emoji；emoji 同原文逐條一致；dict_key／internal_cmp 照原文；DECISIONS 7 禁用詞（queue、rubbish、grey、elevator、takeaway 等）、英式 -ise 拼寫＝0；同一中文原文冇出現兩種譯法。核對腳本做過反向測試（刪條、刪括號、加 é／中文、刪時間前綴、改內部鍵、刪 emoji），全部捉到。
另外人手覆核：阿福台詞冇驚嘆號（style §2）；系統台詞每句最多一個 dear、句尾 ~。

## 內部鍵／碎片清單
- dict_key（1 條）：`story.c1bfdda80a`「遊魂阿強」（standup.json SU_BITS[1]、[8] 嘅 heckle `h` 欄，程序當字典 key），**照原文留中文**。顯示名請程序組用 Ah Keung the Wanderer（glossary）。
- internal_cmp：0。concat_fragment：0。
- yue_only（171 條）／fem 成對條目（粵、中兩句）：英文譯同一意思，個別按原文細微差別分開寫。

## 新定譯名（請補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 天花姐 | Sister Ceiling | 跟 batch2 |
| 陰司好好系統 | Netherworld Wellbeing System | 「好好」＝福利腔；同 Netherworld KPI System 成對 |
| 午夜怪談熱線 FM 4.44 | Midnight Spooky Hotline, FM 4.44 | |
| 地府銀行 | Underworld Bank | |
| 陰間新聞台 | Underworld News | |
| 生死簿 | Book of Life and Death | 通行譯法 |
| 奈何橋／黃泉路 | Naihe Bridge／the road to the Yellow Springs | |
| 鬼門關（七月鬼門開） | the Ghost Gate | |
| 歌台 | getai | 星馬英文通用借詞 |
| 萬字 | 4D | 大馬英文通行講法 |
| 托夢 | Dream Visit | skit 標題 |
| 收到（回覆老闆／群組） | "Noted" | 全 part 統一 |
| 「好」（阿福最後回覆） | "OK" | 全 part 統一 |
| 回「哦」 | "k." | 跟 batch2 #620 |
| 狼性 | wolf spirit | |
| 殺豬盤 | pig-butchering | 英文詐騙通行詞 |
| 打工鬼 | worker ghost | |
| 打工鬼年度報告 | Overworked Ghost: Year in Review | 仿 Spotify Wrapped |
| 學霸（女主） | the Brain | 同學叫佢；Bryan 叫「同學」仍跟 batch2 用 Scholar |
| 過勞死學霸（女主稱號） | Studied to Death | 對應男主 Worked to Death |
| 後生女／小姑娘（叫女主） | young lady | 男主版「後生仔」建議 young man |
| 福哥（fem 二十三樓場景） | Brother Fook | 見下「拍板」3 |
| KPI 轉型顧問 | KPI Transformation Consultant | |
| 陳大富（男主版）／陳家偉（女主版） | Chan Tai Fu／Chan Ka Wai | 福／富只差一個字母，保住撞名梗 |
| 保險經紀 阿明 | Insurance Agent Ah Ming | |
| 房東 Mr. Lim／外賣 Abang Ali／FitLife 健身中心 | Landlord Mr. Lim／Delivery: Abang Ali／FitLife Gym | |
| 康健診所（頭像「診」） | WellCare Clinic（頭像 W） | 頭像單字母 |
| 落魄村街坊群（頭像「街」） | Rockbottom Village Neighbors（頭像 N） | |
| 付喪神 | Tsukumogami | |
| 山海經 | Classic of Mountains and Seas | |
| 嚇氣 | Fear（大寫當數值名） | 跟 batch1「削嚇氣＝Fear Drain」 |
| 腳軟（狀態） | weak in the knees | 請程序組同戰鬥 UI 狀態名對齊 |
| 鎌鼬等新鬼技能名 | Omen Fire（譌火）、Devour the Upright（食直者）、Head Out（頭飛出去）、Hands Over Eyes（揞眼）、Shoulder Tap、Where To?（去邊度）、Have a Drumstick、Triple Gust、Wall Up、Lick Clean、Pillow Flip、Hundred Eyes、True Reflection、Venom Horns、Corpse Puppeteer、Tiger Shift、Fireball Somersault、Hitch a Ride、Banana Shade、Night Dive、Anthill、Golden Club、Flying Saucers（飛碗飛碟） | 見 story_p4.json |

**跨 part 提醒**：新鬼本名（畢方、窮奇、牛鬼、貓又、人面犬等 codex 名）喺 part 2／3，本 part 只喺 lore 文提到。本 part 用法：Bifang、Qiongqi、ushi-oni、nekomata、Harimau Jadian、Banaspati、Hantu Bonceng、Nang Tani、Manananggal、Nuno sa Punso、Dokkaebi、Poltergeist、Kasa-obake、Chochin-obake、Ungaikyo、Pontianak。請統籌對齊。

## 換梗／處理方法
1. 飛碗飛碟 → **Flying Saucers**（碟＝saucer，雙關成立）；頭飛出去 → **Head Out**。
2. 凶宅「有一點小故事」（#585–586）→ listing 寫 "comes with a bit of history"；下一句 "Excuse me, I'm a whole person. Not a bit of history."
3. 「三年都冇鬼 apply」（#448）→ "not a ghost of an applicant"（英文 not a ghost of a chance 嘅變奏）。
4. 「死而後已」（#633–634）→ "Serve with all your strength, and stop only at death" → "you may stop only once the boss is dead"（style §4 例）。
5. 生死簿 down 機「我們本身就已經『關』了」（#233）→ "We've already been switched off for good."
6. 草船借箭／空城計：用通行英文名 Borrowing Arrows with Straw Boats、Empty Fort Strategy，半句交代典故。
7. 裂口女「還好啦」→ "Eh, so-so"（前後三次一致，收尾反轉照用）。
8. 一見生財／天下太平 → 跟 batch1 帽字 Fortune at First Sight／Peace Under Heaven。
9. 三折 → "seventy percent off"；七折 → "thirty percent off"。
10. 0247 → 7420「倒過來了」→ "you said it backward"。
11. 姑婆語錄「一日之計在於晨」→ "The early bird gets the worm"。
12. 怕老婆會發達（女主版「聽媽媽話會發達」）→ "Mind your mom and good things come. Mind your mom and you'll strike it rich."
13. 腸粉「半碗」→ half a plate of chee cheong fun（英文講法；保留大馬叫法）。
14. 大馬詞照留：kampung、teh tarik、EPF Account 3、PERKESO、Bank Negara、LRT、IC、saman、RM、aunty、Alamak、sayang、Merdeka 118、Tumpang（遊戲內 Grab 戲仿，標題寫 "Tumpang: Underworld Ride-Share"）。
15. lore 入面嘅韓文／日文原字（도깨비방망이、씨름、徒然草原句）因字型只准 ASCII，改羅馬字＋英文意思；徒然草第 89 段原句譯成英文引文。

## 難處理（最難三句）
1. `story.f72c5b6605`／`story.2978d76687`（#633–634）死而後已：中文靠「誰死」歧義，英文要先把名句譯成可拆開嘅形式，第二句先能反轉。
2. `story.edb3107330` 一系列（#585–586）「有一點小故事」：「故事」＝鬧鬼委婉語，英文用 history 兼顧「屋有歷史」同「我係人唔係故事」。
3. `story.ca0f6edbe6`（#233）「我們本身就已經『關』了」：熄機／死雙關，英文用 switched off for good。

## 要老闆／統籌拍板
1. **fem 線小紙叫女主「少爺」**：`fem.d5d7ccc714`–`fem.28997cd6a9`（#836–841）、`fem.de53c36c50`–`fem.2b6d5a8792`（#901–906）原文係「少爺」，但 #1040 係「大小姐」。英文按 style 一律寫 **Miss**。建議中文原文改「大小姐」。
2. **女主名**：fem.json 女主版仍寫「陳大福」（#702、#703、#770、#771、#774、#834、#835、#1048 等），英文照譯 Chan Tai Fook／Ms. Chan。如女主要用陳嘉慧，請中文原文同改。
3. **fem 二十三樓辦公室場景**（#952–961：福哥的舊訊息、福哥的生日蛋糕（辦公室）、員工證、寫字樓・二十三樓）：女主係大學生，原文仍叫「福哥」同提員工證，似未改完。英文照譯 Brother Fook／staff ID；請中文組確認。
4. **餓鬼王「我的喉嚨細過針」**（`story.28e180e846`，#292）同老闆已定「餓鬼王唔用喉細如針」似有衝突。英文照原文譯（narrower than a needle）；如要改，請先改中文原文。
5. **emoji**（👍👋😊💪🌸，手機／群組訊息）：原文有，英文照留。style 規定 ASCII，請程序組確認手機介面有 emoji 字型。
6. 數字寫法：對白用英文字（three thousand two hundred eighty-four、two forty-seven），手機通知／介面用阿拉伯數字（4,200、3 years and 2 months、300 MB），年份 1986 用數字；旁白時間「2:47 a.m.」用數字。如要全部統一，請拍板。
7. fem 版黃總係「KPI 轉型顧問」兼「寫系統嘅人」（#766–769、#1000–1002），英文照原文；請確認同其他 part 嘅黃總身分一致。
