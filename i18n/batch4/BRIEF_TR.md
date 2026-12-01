# 第四批（閒聊、吐槽 chatter，6008 條、10.5 萬字）翻譯說明（統籌 2026-12-02）

做法、要求、輸出格式全部照 /home/claude/ghost-battles/i18n/batch3/BRIEF_TR.md（讀全文），以下係唔同嘅地方：
- 輸入：`batch4/in_<N>.json`（N＝1–6，按遊戲檔案排序：chatter_data、bonds_data、taunts、core、market_lines、tavern、presence 等）。
- 輸出：`<語言>/batch4/chatter_p<N>.json`、`notes_p<N>.md`；工作檔放 `<語言>/batch4/work_p<N>/`（唔好同其他 part 共用目錄）。
- DECISIONS_20261201.md 已有 31 條，全部照守。
- **必須先讀同語言已審定嘅第三批**：`<語言>/batch3/CONSOLIDATE.md`、`glossary.md`（第三批新節）、`style.md`（角色自稱表等）。同一隻鬼／角色嘅口吻、口頭禪、稱呼要同劇情一致；可以用 grep 查 `<語言>/batch3/story_*.json` 同 batch1/2 搵已有譯法。
- 閒聊係大量短句：同一場景／同一組（refs 同一個 key 底下）唔好兩個角色講同一句；每組語氣要有變化，唔好機械重複句式。
