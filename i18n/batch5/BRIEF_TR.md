# 第五批（遊戲資料說明 data，3080 條、4.9 萬字）翻譯說明（統籌 2026-12-02）

做法、要求、輸出格式全部照 /home/claude/ghost-battles/i18n/batch3/BRIEF_TR.md（讀全文），以下係唔同嘅地方：
- 輸入：`batch5/in_<N>.json`（N＝1–4）。內容係遊戲資料：技能／建築／裝備／據點／塔防／巡邏／軍團／嚇人任務／化寶爐等嘅名稱、說明、效果文字，夾少量台詞。
- 輸出：`<語言>/batch5/data_p<N>.json`、`notes_p<N>.md`；工作檔放 `<語言>/batch5/work_p<N>/`。
- DECISIONS_20261201.md 共 32 條全部照守。**必須先讀**同語言 glossary.md（第三、四批新節）、style.md、batch3／batch4 CONSOLIDATE.md；名詞（鬼名、建築、物品、戰鬥術語、狀態效果、資源名）一律跟已定譯名，可 grep `<語言>/batch1–4/*.json` 搵已有譯法。
- 說明文字要準確對應數值同機制（例：+20%、每 10 分鐘、冷卻），唔好意譯走樣；介面長度要短。
- flags overlay_text＝疊喺圖上嘅字，要極短。yue_only 嘅 zh 欄係粵語，用書面意思譯。
