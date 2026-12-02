# 第八批 B 獨立審稿：新整句模板（統籌 2026-12-02）
你係獨立審稿，唔係譯者。審 `<語言>/batch8/tpl.json`（原文 `batch8/in_tpl.json`，譯者要求 `batch8/BRIEF_TPL.md`，譯者筆記 notes_tpl.md）。
1. 逐條：意思、佔位符（數量、名稱、次序可調但要齊）、語序自然、同 glossary／DECISIONS（39 條）／前幾批已審譯名一致；睇 refs 同 note 確認顯示位置（按鈕闊度、單字位）。
2. 亂葬崗專用 key：重跑 `/home/claude/wt/i18n_c/godot/tools/tests/gy_fair_check.py`（注入本批譯文）或等效窮舉，0 錯、0 撞字先算過。
3. 女主版 `@f` 條：檢查稱呼（Miss／お嬢さま／아가씨 等）、代名詞。
4. 直接改 tpl.json（先備份 tpl_before_review.json），條數不變、0 空。
5. 輸出 `<語言>/batch8/review_tpl.md`（中文）：改動（前→後→理由）、要入 glossary 嘅新譯名、交程序組事項。
中文回覆統籌。唔好用 Fable，唔好 git commit。
