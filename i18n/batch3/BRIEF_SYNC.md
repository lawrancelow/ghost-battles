# 跨批同步（統籌 2026-12-02）

你負責一種語言（en／ja／ko）嘅**跨批同步**：令第一批（batch1）同第二批（batch2）全部符合 DECISIONS_20261201.md 17 條，並處理第二批審稿留低嘅建議。

## 讀
- DECISIONS_20261201.md 全文（最優先）、REVIEW_BRIEF_b1.md。
- `<語言>/batch1/*.json`、`<語言>/batch2/quest.json`、`<語言>/batch2/review_b2.md`（審稿嘅「建議」「跨批同步」「拍板」節）、`<語言>/review/` 入面第一批審稿。
- `<語言>/glossary.md`。

## 做
1. batch1、batch2 所有同 DECISIONS 不符嘅譯法改正（例：英 Paper Mansion／Paper Takeout／Ghost Street Night Market: Back Alley／lime；日 膨社長／中華まん／ライム／黄会長（黃總所有出現）／陳社長；韓 진 사장님／황 대표님／카키 리마＋首次解釋／라임／기업개／점(聻)）。
2. review_b2.md 嘅「建議」：你判斷明顯更好就套用，有疑問就唔改；寫清楚邊啲套咗、邊啲冇。
3. glossary.md 補上 DECISIONS 11–17 同兩批新定譯名。
4. **只限日文**：DECISIONS 15——補女主版阿福招募對白。先喺 ja/batch2/review_b2.md、ja/batch2/notes.md §4-1 同 refs 搵出係邊啲條（約 130 條），寫成女主版（女主＝私＋平敘，阿福對女主嘅稱呼照 style），輸出 `ja/batch2/quest_f.json`：{key: 女主版譯文}，同時喺 notes 寫明程序點樣揀用（例如 key 加 @f）。
5. 每個改過嘅 json 改之前備份（加 _before_sync 後綴）。改完跑核對：條數不變、0 空、佔位符一致。

## 輸出
- 改好嘅檔案原位覆蓋；`<語言>/SYNC_20261202.md`（中文）：改咗幾多條、逐類列出、未套用嘅建議同原因。

## 規矩
中文溝通，唔好用 Fable。做完用中文回覆：改咗幾多條、核對結果、有冇要老闆拍板。
