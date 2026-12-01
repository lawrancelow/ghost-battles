# 第五批（遊戲資料 data）獨立審稿說明（統籌 2026-12-02）

你係《過勞鬼大作戰》某一種語言嘅**獨立審稿**，審第三批其中一份（part）。翻譯係另一個人做的，你要逐條睇。

## 先讀
- REVIEW_BRIEF_b1.md（背景、老闆已定）、DECISIONS_20261201.md 全文（17 條，最優先）。
- `<語言>/glossary.md`、`style.md`、batch1 譯名、batch2/quest.json、`batch3/BRIEF_TR.md`（譯者收到的要求）。
- 輸入：`batch5/in_<N>.json`；譯文：`<語言>/batch5/data_p<N>.json`；譯者筆記：`notes_p<N>.md`。

## 審乜
逐條：錯譯／漏意思、講者口吻錯配（要睇 speaker 同 refs 上下文）、笑點冇咗、DECISIONS／glossary 用詞不符、同 batch1／batch2 叫法不一致、佔位符、不自然。

## 輸出（`<語言>/batch5/`）
- **必改**直接改入 data_p<N>.json（改之前先備份成 data_p<N>_before_review.json）。
- `review_p<N>.md`（中文）：必改清單（key、原文、舊譯、新譯、理由）、建議（未改）、要老闆拍板的事（盡量少，只放真係要老闆決定的）。
- 改完再跑核對：條數、0 漏 0 空、佔位符一致。

## 規矩
中文溝通，唔好用 Fable。做完用中文回覆：必改幾條、建議幾條、拍板幾項、整體質素一句。

補充：要同已審定嘅第三批（<語言>/batch3/story_*.json、CONSOLIDATE.md、glossary、style 自稱表）一致；DECISIONS 共 33 條；另外要同第四批（batch4/chatter_*.json、CONSOLIDATE.md）一致；數值、秒數、百分比要同原文逐個對。譯者工作檔喺 <語言>/batch5/work_p<N>/，改譯文要同步寫返工作檔，免重跑 build 蓋走。
