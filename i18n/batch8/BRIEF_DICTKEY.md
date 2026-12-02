# 第八批 A：dict_key／internal_cmp 顯示譯名（統籌 2026-12-02）

程序第一、二期已經做到：flags 有 dict_key／internal_cmp 嘅字串，程式內部比較照用中文，**只喺顯示層換成譯文**。所以呢批要照常翻譯，唔會壞程式。之前譯者照留中文（避免壞邏輯），而家要補返。

輸入：`batch8/in_dictkey_<語言>.json`（每條有 key、zh_hant、yue、refs、flags、cur＝現時譯文或空）。

## 要求
- 讀 DECISIONS（38 條）、`<語言>/glossary.md`、`style.md`。鬼名、講者名（小紙、龐總、牛頭…）、品級（凡／靈／煞…按 D34 六階）、職業、狀態（閒著等）、村長等，一律用 glossary 已定譯名；glossary 冇嘅新定並記低。
- 一條 key 可能同時係講者名同鬼名（例如「窮鬼」），睇 refs 決定，跟 glossary 鬼名。
- 單字 dict_key（凡、靈…）睇 refs：如果係品級代碼用品級全名嘅短稱。
- 簡中：同繁中只差字形嘅，出簡體；完全一樣可以照填。
- 只輸出呢批，唔好改其他批。

## 輸出
- `<語言>/batch8/dictkey.json`：`{key: 譯文}`，輸入每條都要有，0 空。
- `<語言>/batch8/notes_dictkey.md`（中文）：新定譯名、有疑問嘅條。
中文回覆統籌。唔好用 Fable，唔好 git commit。之後會有另一個 agent 獨立審稿。
