# 第四批收尾：跨 part 統一＋glossary（統籌 2026-12-02）

四個 part 已各自翻譯同獨立審稿。你負責一種語言嘅**跨 part 統一**：令 chatter_p1–p6 之間、同 batch1／batch2 之間叫法一致，再補 glossary。

## 讀
DECISIONS_20261201.md（30 條）、`<語言>/glossary.md`、`style.md`、`<語言>/batch4/review_p1..p6.md`（每份「交統籌」「建議」節）、notes_p1..p6.md（新定譯名）。

## 做
1. 逐項處理 review 入面「交統籌／跨 part」事項（下面有統籌列嘅清單，要全部做；review 入面仲有其他跨 part 事項，你判斷後一併處理）。
2. 寫腳本掃描：同一中文原文（zh）喺 6 個 part 入面唔同譯法 → 統一；重要專名（鬼名、地名、系統名、角色稱呼、口頭禪）跨 part 用法一致。
3. glossary.md 補齊第三批新定譯名（各 part notes／review 列出嘅），已廢譯法標明「勿用」。
4. 改之前備份（加 _before_consolidate）；改完每個 part 跑返該 part 嘅核對腳本，條數不變、0 空、佔位符一致。
5. 唔好重跑譯者 build 腳本（會蓋走審稿改動）。

## 輸出
`<語言>/batch4/CONSOLIDATE.md`（中文）：改咗乜、仲有乜要中文組／程序組處理。中文回覆統籌：改咗幾多條、核對結果、有冇真係要老闆拍板（盡量 0）。唔好用 Fable，唔好 git commit。

補充（第四批）：除咗第四批 6 個 part 之間統一，仲要同第三批（batch3/story_*.json）、batch1／2 一致；如發現第三批有同第四批定案衝突嘅舊譯，按 DECISIONS 改第三批（備份）。glossary 加「第四批」一節，style.md 自稱表補齊。粵／普雙槽 key 用同一譯文係正常。
