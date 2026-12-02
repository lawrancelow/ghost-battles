# 第六批收尾：介面跨 part 統一＋glossary（統籌 2026-12-02）

六個 part（ui_p1–p6）已各自翻譯同獨立審稿。你負責一種語言嘅**跨 part 統一**：令 ui_p1–p6 之間、同 batch1／batch2（介面舊譯）、第三至五批叫法一致，再補 glossary。

## 讀
DECISIONS_20261201.md（34 條，最高權威）、`<語言>/glossary.md`、`style.md`、`<語言>/batch6/review_p1..p6.md`（每份「交統籌」「建議」節）、notes_p1..p6.md（新定譯名）。

## 做
1. 逐項處理 review 入面「交統籌／跨 part」事項（下面統籌清單要全部做；review 入面其他跨 part 事項，你判斷後一併處理）。
2. 寫腳本掃描：同一中文原文（zh）喺 6 個 part 入面唔同譯法 → 統一；重要專名（系統名、按鈕名、品級、狀態、鬼名、地名、貨幣、玩法名）跨 part、跨批一致。介面字要顧及長度同拼接（睇 refs）。
3. glossary.md 加「第六批（介面）」一節，補齊新定譯名，已廢譯法標明「勿用」。
4. 改之前備份（加 _before_consolidate）；改完每個 part 跑返核對：條數不變、0 空、佔位符（%s %d {x} \n 等）同原文一致。亂葬崗碑文改過就用譯者 gycheck 腳本重驗包含關係。
5. 唔好重跑譯者 build 腳本（會蓋走審稿改動）；你嘅改動寫成 batch6/consolidate_apply.py 方便重放。
6. 如 batch1／第三至五批有同 DECISIONS 34 衝突嘅舊譯（例如英文陽間站崗→Living-World Sentry、回陽間、樓裡有鬼、鬼力、品級名），按 DECISIONS 改返（備份）。

## 統籌清單（第六批）
- 日：回陽間統一（按鈕／標題 この世へ，句子 この世へ行く；回陰間 あの世へ戻る）；陰氣＝陰の気；樓裡有鬼＝このビル、出る；鬼力＝霊力；品級六階＋下位／中位／上位。
- 韓：招降＝영입；回陽間＝이승 나들이；樓裡有鬼＝귀신 들린 건물；鬼力＝귀력；絕品＝극품；品級六階＋하급／중급／상급。
- 英："All" 同 "All\nItems" 等同一原文唔同譯法要統一（按 refs 判斷係咪真係同一按鈕）；Living-World Sentry（batch1 都改）；Back to the Living World（窄位 To the Living）；Haunted Building；Ghost Power；品級六階；Confused／Charmed。
- 簡中：ui_delta 同 batch1/ui.json 用詞一致；檔／攤跟原文（DECISIONS 19）。
- 同音姓（英 Wong、韓 양）唔好自己改，已交程序組。

## 輸出
`<語言>/batch6/CONSOLIDATE.md`（中文）：改咗乜、仲有乜要程序組處理。中文回覆統籌：改咗幾多條、核對結果、有冇真係要老闆拍板（盡量 0）。唔好用 Fable，唔好 git commit。

## 審稿後補充（DECISIONS 35–36）
- 先讀晒 6 份 review_p*.md 嘅「交統籌／跨 part」節，DECISIONS 36 已裁定嘅照做，其餘你判斷。
- 各審稿員講某 part 仲未改嘅 D34 舊譯（Patrol、Ghost in the Building、幽霊ビル、この建物、이승 보초、빌딩 귀신、건물 속 귀신、영역 等）全部清走，包括 batch1 names_item、第三至五批。
- 改工作檔（work_p*/）同 json 要一致，否則重跑 build 會蓋走；最穩陣係改完 json 再用你自己 consolidate_apply.py 記錄。
- 亂葬崗依賴鎖（D36）：改完必跑 batch6/work_p4 嘅 gycheck，0 不符先算完成。
