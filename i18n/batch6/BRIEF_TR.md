# 第六批（介面 ui，6588 條、8.5 萬字）翻譯說明（統籌 2026-12-02）

做法、要求、輸出格式全部照 /home/claude/ghost-battles/i18n/batch3/BRIEF_TR.md（讀全文），以下係唔同嘅地方：
- 輸入：`batch6/in_<N>.json`（N＝1–6，按 .gd 檔排序）。內容係 .gd 程式寫死嘅介面字：按鈕、標題、提示、彈窗、教學、系統訊息，夾部分對白。refs 指向 /home/claude/wt/int/godot/ 嘅 .gd 檔同行號——**介面字一定要去 refs 睇程式上下文**（係按鈕？標題？拼接？有冇長度限制？）。
- 輸出：`<語言>/batch6/ui_p<N>.json`、`notes_p<N>.md`；工作檔 `<語言>/batch6/work_p<N>/`。
- DECISIONS 共 33 條照守。**必須先讀**同語言 glossary.md（全部節，尤其第三至五批定咗嘅介面詞：職級、狀態名、應對標籤、裝備格、品級、樓層、嚇退、回陽間等——「等 UI 批定」嘅詞，以 glossary 已有建議為準，冇就由你定並喺 notes 列明）、style.md、batch3–5 CONSOLIDATE.md。
- **concat_fragment（約 886 條）**：係程式拼接嘅半句碎片。照碎片譯，但要睇 refs 程式碼搵出成句點拼，令拼出嚟喺目標語言通順（英文注意空格、單複數；日韓注意助詞語序）；拼唔通嘅喺 notes 列「建議改整句模板」清單（含 .gd 行號同建議模板）。
- 介面字要短：按鈕、標籤盡量同中文長度相若；英文按鈕用 Title Case 或句首大寫，跟 style。
- 簡中（zh_hans）：第一批已有 zh_hans/batch1/ui.json（以繁中原文做 key）。今次只譯 `batch6/in_zh_hans_delta.json`（ui.json 未覆蓋嘅新句），輸出 `zh_hans/batch6/ui_delta.json`（key＝in 嘅 key）。
