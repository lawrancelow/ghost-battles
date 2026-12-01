# 第三批（劇情 story＋女主版句 fem）翻譯說明（統籌 2026-12-02）

你係《過勞鬼大作戰》某一種語言嘅**譯者**，負責第三批其中一份（part）。之後會有另一個人獨立審稿。

## 背景、老闆已定規矩
1. 先讀 /home/claude/ghost-battles/i18n/REVIEW_BRIEF_b1.md 嘅「遊戲背景」「老闆已定」兩節（全部照守）。
2. **再讀 /home/claude/ghost-battles/i18n/DECISIONS_20261201.md 全文（12-01 同 12-02 定案共 17 條，優先於 glossary／style 舊寫法）。**

## 你要讀
1. `<語言>/glossary.md`、`<語言>/style.md`：術語、文風（必須跟）。
2. 已審定譯名：`<語言>/batch1/names_ghost.json`、`names_item.json`（簡中另有 `ui.json`）；第二批任務譯文 `<語言>/batch2/quest.json`（同一件事、同一個人嘅叫法要同佢一致）。鬼名、物品名、地名、介面詞一律跟呢度，唔好自己另譯。
3. 輸入：`batch3/in_<N>.json`（N＝你負責嘅 part），每條 {key, zh（中文底本，以呢個為準）, yue（粵語原句，睇語氣用）, speaker（講者，可能空）, flags, refs}。refs 係遊戲檔案位置（/home/claude/wt/int/godot/ 入面），**劇情要睇上下文**：講者係邊個、前後句講乜，唔明就去 refs 查原檔（story_v2.json、nat/*.json 等）。
4. fem 類（key 以 fem. 開頭）係女主版整句，refs 的 ctx 有男主原句可對照；女主講嘢要用女主口吻（日文：私＋平敘；韓文照 style）。

## 要求
- 意思、語氣、笑點齊；似目標語言母語遊戲劇本，唔似機翻。每個角色口吻前後一致（阿福、小紙、輝哥、龐總、HR 等，style.md 有寫就照寫）。
- 諧音梗、粵語梗換成目標語言類似效果嘅笑話；能流暢直譯就直譯。
- 佔位符（%s、%d、{x}、[b]、[color]、\n、（舞台指示））一個唔少、次序同原句一致（只有具名佔位符 {x} 可以因語序調位；%s／%d 唔准調次序）。
- flags：internal_cmp／dict_key 係程式內部用，**照原文留低唔譯**（輸出原中文），喺 notes 列出；concat_fragment 照碎片譯，喺 notes 列出。
- 簡中：內地規範簡體同用詞；唔好殘留粵語、港台詞；但 DECISIONS 2–4（冷氣、檔、打工仔）照留。

## 做法（份量大，要分段寫入，唔好一次過）
- 每次處理約 150 條，即刻寫入／合併到輸出檔，直到全部完成；中途斷咗都可以接續。
- 完成後寫一個簡單核對腳本（或沿用 en/batch2/check_quest.py 改路徑）：條數＝輸入條數、0 漏 0 空、佔位符逐條一致、CJK 殘留（非中日文語言）＝0。

## 輸出（`/home/claude/ghost-battles/i18n/<語言>/batch3/`）
- `story_p<N>.json`：{key: 譯文}，條數同 in_<N>.json 一樣。
- `notes_p<N>.md`（中文）：新定譯名（要補 glossary）、換梗、難處理、內部鍵／碎片清單、拿不準要老闆拍板的地方。

## 規矩
同統籌溝通一律用中文。唔好用任何 Fable 模型。做完用中文回覆：條數、核對結果、最難三句、要拍板的事（如有）。

## 補譯 batch3b（12-02 追加）
抽字底本 12-02 重抽（source/ 已更新，舊底本在 source_v1_20261130/）。新增未譯的 943 條（主要係 story_v2.json 新加嘅名鬼劇情、女主版場景 *_f、core.json 新鬼名同台詞）放喺 `batch3/in_b.json`。做法同上，輸出 `<語言>/batch3/story_pb.json` 同 `notes_pb.md`。**必須先讀同語言已審定嘅 story_p1–p4.json、CONSOLIDATE.md、glossary.md（第三批新節）**，同一人物、同一梗、男女版同場景要同已譯部分一致（女主版場景 *_f 要對照男主版譯文）。
