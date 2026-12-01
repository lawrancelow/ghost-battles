# 英文第三批 part 3（劇情）譯註 — 2026-12-02

輸入：`batch3/in_3.json`（1059 條）。輸出：`en/batch3/story_p3.json`（{key: 英文}，1059 條）。
範圍：`mv_story.json` MAPS[1] beat 10 起至 MAPS[5] 完（甘榜夜路後段、南下古道、河口蕉園、橫死路口、地府集團），加 `newghost.json`／`newghost2.json` 新鬼稱號、特性、出處、台詞、技能、組合（LINK）、雜兵（FOD）。
做法：分 6 段（每段約 150–200 條）寫入 `_work3/c01–c06.tsv`（行號＝in_3.json 索引），`_work3/build.py` 合併。

## 核對結果（`python3 en/batch3/check_story_p3.py`，由 en/batch2/check_quest.py 改路徑）
```
來源條數： 1059
譯文條數： 1059
錯誤： 0
提示： 1
  [提] DECISIONS 用詞 1 ['story.5bd461fdd5', 'disguises']   ← 誤報（-ise 規則），disguise 係正常英文字
```
檢查項：0 漏、0 空、無多出 key；%s/%d、{x}、[標籤]、\n 數逐條一致；括號（舞台指示）數一致且平衡；殘留中文／全形 0（內部鍵除外，見下）；非 ASCII 只有 — ·；DECISIONS 7 禁用詞 0 命中（queue 已改 line／numbered tickets）。
另外：避免咗「20% damage」「8% shield」呢類「% d」「% s」組合（腳本會當成佔位符，程式如用 % 格式化會出事），已改寫語序。

## 內部鍵／碎片清單
- **`story.56defea6d0`（#885，newghost ABIL.nw_kuaidi.act.tg.sel）＝`mech:召喚`**：flags 冇標，但呢個係技能目標選擇器（揀「召喚」機制嘅敵人），譯咗會令程式搵唔到目標。**照原文留中文**，腳本已白名單。請程序組確認，並建議下次抽字時標 internal_cmp。
- 本 part 冇 internal_cmp／dict_key／concat_fragment flag；yue_only 154 條照中文意思譯（同一句粵／中兩欄，英文用同一句）。
- `.av[0]`（#425 聊天群組頭像字「升」＝升降機）譯 **L**（Lift）。單字頭像，請程序組睇吓寬度。
- 聊天格式 `23:01|…` 嘅時間同 `|` 原樣保留。

## 新定譯名（請補 glossary；同其他 part 要對齊）
| 中文 | 英文 | 備註 |
|---|---|---|
| 抬棺鬼 | （講者標籤我冇譯，台詞內冇直呼） | 建議 **Pallbearer Ghost**，統籌同其他 part 定 |
| 橫死路口（地圖名） | **Fatal Crossroads** | batch1/2 未見英文；in_1、in_2 都有出現，**要統一** |
| 出殯巡遊・過勞鬼市集 | **Funeral Procession · Overworked Ghost Market** | UI 字串（strings_ui）都有，要同步 |
| 古道分村／蕉園分村／路口分村 | Old Road / Banana Grove / Crossroads **Branch Village** | |
| 午夜怪談熱線 FM 4.44 | **Midnight Ghost Story Hotline, FM 4.44** | DJ 節目名 |
| 頂樓茶園（通告內） | Rooftop Tea Garden | 資源區正式名＝Rooftop Meng Po Tea Garden（batch2） |
| 膠片房／搓繩棚／紙寮／刨椰寮 | rubber-sheet shed / rope-twisting shed / paper mill / coconut-grating shack | 描述性小寫 |
| 破篾棚 | **Split-Bamboo Shed** | |
| 陳先生（DJ 稱阿福） | **Mr. Chan** | 跟 batch2 陳大福＝Chan Tai Fook |
| Mae Nak 丈夫 Mak | **Mak** | 傳說原名 |
| 聻 | **Ji**（跟 batch1） | 「鬼死後的鬼」 |
| 聊齋志異 | Strange Tales from a Chinese Studio（短稱 Liaozhai） | |
| 主席（地府集團） | the Chairman | |
| 黃總 | Boss Wong（跟 DECISIONS 10） | 第 5 章「黃總請客」 |
| 嚇氣 | **Fear**（跟 batch1「削嚇氣＝Fear Drain」） | 技能描述用 |
| 殼／腳軟／斬殺／屍變／霸體／隱／分身／迷魂 | shield / weak at the knees / finish off・execute / reanimated / Unstoppable / Stealth / Clone / charm | 戰鬥術語，batch1 未有正式表，建議統一入 glossary |
| 牛頭／馬面稱號 | Underworld Onboarding Office · Take-a-Number Desk／· Vetting | |
| 新鬼稱號（title）| 見譯文；太長嘅已縮短（如 Courier, Head in Hand） | 新鬼 name 欄唔喺本 part |

## 換梗／處理
1. **船票「待定」（#294–296）**：阿福喺船票「回程」格寫「待定」兩字 → 英文寫 **"TBD"**（three letters），小紙問 "what does TBD mean?"，保留「未有船≠回唔到去」嘅收尾。
2. **系統「福報」（#148）**：馬雲「996 是福報」梗，英文避宗教字（blessing），譯 "What a privilege to work like that~"。
3. **「東主有事」（#591／596）**：香港舖頭告示，英文用 "Closed for personal reasons. Taking the night off."。
4. **「執笠／倒閉」（#375–376）**：粵／中雙標題同一意思 → "Gone Bust"。
5. **倀鬼「鑽石級分享會」「上線」（#187–194）**：直銷梗直譯 Diamond-tier opportunity seminar／upline，系統反駁 "The System HAS an upline"。
6. **聻員工編號 〇〇四七一九** → 004719。
7. **兩點四十七分** → "2:47"（標題同對白）；「兩塊錢一小時」→ two ringgit（大馬背景）。
8. **「濕手插插蘇」**（LINK 名）→ "Wet Hands, Live Socket"。
9. **鬼食泥**、**鬼揞眼**：粵語俗語用粵拼＋英文解釋（"gwai am ngaan, a ghost covering your eyes"），藉此介紹文化。
10. テケテケ（日文擬聲）英文寫 "Teke-teke..."（字型只限 ASCII）。人面犬「放っておいてくれ」→ "Hottoite kure" (leave me alone)。
11. 古籍引文（博物志、玄中記、山海經、神異經、史記、國語、周禮、搜神記）全部譯出引文意思，書名用通行英文或拼音（Classic of Mountains and Seas、Records of the Grand Historian、Soushenji 等）。
12. 箭嘴 → 改 "->"、× 改 "x"、− 改 "-"、1970–80 改 "1970s and '80s"（字型限制）。

## 跟 DECISIONS／已定規矩
- **DECISIONS 5（青檸）**：Mae Nak 一段（#256 特產、#264 長臂凍青檸茶、#271 檸檬掉到高腳屋底、#286／289／297 櫃檯「凍檸茶，去糖」）全部係長臂梗 → **lime**（Long-Arm Iced Lime Tea、iced lime tea）。#256「本區特產：檸檬」都用 limes，跟 batch2「伸手執檸檬＝Reaching for a Lime」一致。**中文原文呢幾句仍寫「檸檬／凍檸茶」，建議中文組同步改青檸。**
- DECISIONS 7：lift、car park、flats、aircon、line、trash、Hawker 等照用；美式拼寫；sidewalk（#409）。
- DECISIONS 12：紙紮外賣＝Paper Takeout（#410）。DECISIONS 13：Ghost Street Night Market（#545／554）。DECISIONS 11：Paper Mansion。
- 「Hantu Raya」「Hantu Jerangkung」「Pocong」「Toyol」「Aswang」「Shanxiao」「Tiger's Thrall」「Nopperabo」「Kasa-obake」「Yuki-onna」「Kuchisake-onna」照 glossary。

## 拿不準／要老闆或統籌拍板
1. **Kapre（#754–757、#836–837、#880）**：老闆已定「Kapre 食雪茄（唔係大煙）」，但新鬼 lore 原文寫「愛抽大煙（本作畫成煙斗冒煙）」、trait 寫「抽煙斗」。英文 lore 寫 **"loves smoking huge cigars. (Drawn here with a smoking pipe; no brands shown.)"**，trait／台詞只講 smoke，唔講大煙。**建議中文 lore「大煙」改「雪茄」；煙斗造型同傳說唔一致，要唔要改畫成雪茄請老闆定。**
2. **聶小倩稱號（#1000）**：原文「骨灰想返鄉」，但老闆已定稱號＝「朽骨想遷葬」。英文譯 "Her Bones Want to Go Home"（跟定案意思：骨，唔係骨灰）。**中文原文要唔要改返定案字眼請確認。**
3. **橫死路口英文名 Fatal Crossroads**：in_1、in_2 都有，其他 part 譯者可能另譯，審稿時要統一。
4. **`mech:召喚` 內部選擇器**（見上）：請程序組確認唔使譯。
5. 抬棺鬼英文名（建議 Pallbearer Ghost）、出殯巡遊名同其他 part 對齊。

## 最難三句
1. #294–296「待定」：中文兩個字做收尾，英文要找一個既係表格用語、又可以帶出「仲有希望」嘅字 → TBD。
2. #998 魍魎 lore：一句入面疊《國語》《周禮》鄭玄注三重出處，要譯得準又讀得落。
3. #148 系統「這種精神，很有福報」：要保留諷刺 996 嘅刺，又唔可以用宗教字。
