# 第八批 B：程序組新整句模板（統籌 2026-12-02）
程序第二期將拼接碎片改成整句模板，並為一字多義、亂葬崗等開咗專用 key。輸入 `batch8/in_tpl.json`（228 條，A/C/D 組；B 組之後另批）。每條：id（交貨用嘅鍵）、zh_hant、yue、refs、note（用途、佔位符意思、舊碎片譯法、有時有 proposed 建議譯法／暫譯）。
## 要求
- 讀 DECISIONS（39 條）、glossary、style。佔位符（%s %d {name} 等）數量同名稱必須保留；語序按該語言自然。
- note 有「語境標記」（例如「亂葬崗〔姓〕」）唔好譯出嚟，只譯標記後面嘅字。
- **亂葬崗專用 key**：20 姓、14 職業、14 祭品、7 年代，每組譯出嚟必須互不相同（大細楷都唔可以撞）；碑文包含關係要同中文一致。譯完必須跑 `godot/tools/tests/gy_fair_check.py`（喺 /home/claude/wt/i18n_c，睇檔頭用法）或自己寫等效窮舉，0 錯先交。
- proposed／暫譯只係參考，同 glossary 衝突以 glossary 為準。
- 簡中：地道普通話。
## 輸出
`<語言>/batch8/tpl.json`（{id: 譯文}，輸入條數齊、0 空）＋ `notes_tpl.md`（中文：新定譯名、亂葬崗驗證結果、疑問）。中文回覆統籌。唔好用 Fable，唔好 git commit。之後另一個 agent 獨立審稿。
